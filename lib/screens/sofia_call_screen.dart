import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../generated/sofia.pb.dart';
import '../sofia_client.dart';
import '../theme/app_theme.dart';

/// Full-screen S.O.F.I.A. voice call: mic stream → gRPC, play back server audio.
/// When [floatingOverlay] is true, shows a compact floating card over the chat instead of full screen.
class SofiaCallScreen extends StatefulWidget {
  const SofiaCallScreen({super.key, required this.onEnd, this.floatingOverlay = false});

  final VoidCallback onEnd;
  final bool floatingOverlay;

  @override
  State<SofiaCallScreen> createState() => _SofiaCallScreenState();
}

class _SofiaCallScreenState extends State<SofiaCallScreen> {
  final SofiaClient _client = SofiaClient();
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  String _status = 'Connecting…';
  String? _caption;
  bool _inCall = true;
  bool _isHangingUp = false;
  StreamSubscription<CallResponse>? _responseSub;
  StreamSubscription<Uint8List>? _micSub;
  StreamController<CallRequest>? _requestController;
  bool _stopChunkedRecording = false;
  bool _isRecording = false;
  String? _recordingPath;
  final List<int> _audioBuffer = [];
  final List<({Uint8List pcm, int sampleRate, int channels})> _playbackQueue = [];
  bool _playbackDraining = false;
  int _outSampleRate = 24000;
  int _outChannels = 1;
  static const int _wavHeaderLength = 44;

  @override
  void initState() {
    super.initState();
    _startCall();
  }

  @override
  void dispose() {
    _responseSub?.cancel();
    _micSub?.cancel();
    _requestController?.close();
    _requestController = null;
    _recorder.dispose();
    _player.dispose();
    _client.disconnect();
    super.dispose();
  }

  Future<void> _startCall() async {
    if (!mounted) return;
    setState(() => _status = 'Checking permission…');

    final mic = await Permission.microphone.request();
    if (!mic.isGranted) {
      if (!mounted) return;
      setState(() {
        _status = 'Microphone permission required';
        _inCall = false;
      });
      return;
    }

    setState(() => _status = 'Connecting…');

    _requestController = StreamController<CallRequest>();

    try {
      // Voice-chat style: speaker for playback, normal mic path (no "call" mode).
      final session = await AudioSession.instance;
      const voiceChatConfig = AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
        avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.defaultToSpeaker,
        avAudioSessionMode: AVAudioSessionMode.voiceChat,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.speech,
          usage: AndroidAudioUsage.media,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
      );
      await session.configure(voiceChatConfig);
      await session.setActive(true);
      if (Platform.isAndroid) {
        await AndroidAudioManager().setSpeakerphoneOn(true);
        await Future.delayed(const Duration(milliseconds: 300));
      }

      _client.connect();
      final responseStream = _client.startCall(_requestController!.stream);

      final init = CallInit()
        ..lang = 'DE'
        ..voiceId = 'sofia';
      _requestController!.add(CallRequest()..init = init);

      if (!mounted) return;
      setState(() => _status = 'Starting microphone…');

      if (!Platform.isAndroid) {
        const config = RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 16000,
          numChannels: 1,
        );
        final micStream = await _recorder.startStream(config);
        _micSub = micStream.listen(
          (Uint8List chunk) {
            if (_requestController == null || _requestController!.isClosed) return;
            final ac = AudioChunk()
              ..pcmData = chunk
              ..sampleRate = 16000
              ..channels = 1;
            _requestController!.add(CallRequest()..audio = ac);
          },
          onError: (e) {
            if (mounted) setState(() => _status = 'Mic error: $e');
          },
        );
      }

      if (!mounted) return;
      setState(() => _status = Platform.isAndroid ? 'Hold mic to talk' : 'In call');

      _responseSub = responseStream.listen(
        (CallResponse res) => _onResponse(res),
        onError: (e) {
          if (mounted) {
            setState(() {
              _status = 'Error: ${e.toString()}';
              _inCall = false;
            });
          }
        },
        onDone: () {
          if (mounted) setState(() => _inCall = false);
        },
        cancelOnError: false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _status = 'Failed to connect: ${e.toString()}';
        _inCall = false;
      });
    }
  }

  void _onResponse(CallResponse res) {
    if (!mounted) return;
    switch (res.whichPayload()) {
      case CallResponse_Payload.sessionReady:
        setState(() => _status = 'Connected');
        break;
      case CallResponse_Payload.audio:
        final ac = res.audio;
        if (ac.hasPcmData() && ac.pcmData.isNotEmpty) {
          if (ac.sampleRate > 0) _outSampleRate = ac.sampleRate;
          if (ac.channels > 0) _outChannels = ac.channels;
          _audioBuffer.addAll(ac.pcmData);
        }
        break;
      case CallResponse_Payload.sofiaSpeaking:
        setState(() => _caption = res.sofiaSpeaking.text);
        break;
      case CallResponse_Payload.sofiaDone:
        _playBufferedAudio();
        setState(() => _caption = null);
        break;
      case CallResponse_Payload.clearBuffer:
        _audioBuffer.clear();
        break;
      case CallResponse_Payload.error:
        setState(() => _status = res.error.message);
        break;
      case CallResponse_Payload.timeExceeded:
        setState(() => _status = res.timeExceeded.message);
        break;
      case CallResponse_Payload.serverOverloaded:
        setState(() => _status = 'Server busy');
        break;
      default:
        break;
    }
  }

  Future<void> _playBufferedAudio() async {
    if (_audioBuffer.isEmpty) return;
    final pcm = Uint8List.fromList(_audioBuffer);
    _audioBuffer.clear();
    _playbackQueue.add((pcm: pcm, sampleRate: _outSampleRate, channels: _outChannels));
    _drainPlaybackQueue();
  }

  Future<void> _drainPlaybackQueue() async {
    if (_playbackDraining || _playbackQueue.isEmpty || !mounted) return;
    _playbackDraining = true;
    while (_playbackQueue.isNotEmpty && mounted) {
      final item = _playbackQueue.removeAt(0);
      final wav = _wavHeader(item.pcm.length, item.sampleRate, item.channels);
      final tempDir = await _getTempDir();
      if (tempDir == null) break;
      final path = '${tempDir.path}/sofia_${DateTime.now().millisecondsSinceEpoch}.wav';
      final file = await _writeFile(path, <int>[...wav, ...item.pcm]);
      if (file == null) continue;
      try {
        await _player.setFilePath(file.path);
        await _player.play();
        await _player.processingStateStream
            .firstWhere((s) => s == ProcessingState.completed);
      } catch (e) {
        if (mounted) setState(() => _status = 'Playback: $e');
      }
      try { await File(path).delete(); } catch (_) {}
    }
    _playbackDraining = false;
  }

  List<int> _wavHeader(int pcmLength, int sampleRate, int channels) {
    final byteRate = sampleRate * channels * 2;
    final dataSize = pcmLength;
    final header = ByteData(44);
    header.setUint8(0, 0x52); header.setUint8(1, 0x49); header.setUint8(2, 0x46); header.setUint8(3, 0x46);
    header.setUint32(4, 36 + dataSize, Endian.little);
    header.setUint8(8, 0x57); header.setUint8(9, 0x41); header.setUint8(10, 0x56); header.setUint8(11, 0x45);
    header.setUint8(12, 0x66); header.setUint8(13, 0x6d); header.setUint8(14, 0x74); header.setUint8(15, 0x20);
    header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little);
    header.setUint16(22, channels, Endian.little);
    header.setUint32(24, sampleRate, Endian.little);
    header.setUint32(28, byteRate, Endian.little);
    header.setUint16(32, 2, Endian.little);
    header.setUint16(34, 16, Endian.little);
    header.setUint8(36, 0x64); header.setUint8(37, 0x61); header.setUint8(38, 0x74); header.setUint8(39, 0x61);
    header.setUint32(40, dataSize, Endian.little);
    return header.buffer.asUint8List().toList();
  }

  /// Android: start recording to file (push-to-talk).
  Future<void> _startPushToTalkRecording() async {
    if (_isRecording || _requestController == null || _requestController!.isClosed) return;
    final tempDir = await _getTempDir();
    if (tempDir == null) return;
    try {
      _recordingPath = '${tempDir.path}/sofia_ptt_${DateTime.now().millisecondsSinceEpoch}.wav';
      const config = RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      );
      await _recorder.start(config, path: _recordingPath!);
      if (mounted) setState(() {
        _isRecording = true;
        _status = 'Recording…';
      });
    } catch (e) {
      if (mounted) setState(() => _status = 'Mic: $e');
    }
  }

  /// Android: stop recording and send PCM to gRPC (push-to-talk).
  Future<void> _stopPushToTalkAndSend() async {
    if (!_isRecording) return;
    _isRecording = false;
    if (mounted) setState(() => _status = 'Hold mic to talk');
    try {
      final path = await _recorder.stop();
      _recordingPath = null;
      final file = File(path ?? '');
      if (!await file.exists()) return;
      final bytes = await file.readAsBytes();
      await file.delete();
      final pcmData = _extractPcmFromWav(bytes);
      if (pcmData != null && pcmData.isNotEmpty && _requestController != null && !_requestController!.isClosed) {
        final ac = AudioChunk()
          ..pcmData = pcmData
          ..sampleRate = 16000
          ..channels = 1;
        _requestController!.add(CallRequest()..audio = ac);
      }
    } catch (_) {}
  }

  /// Returns PCM bytes (16-bit LE) from WAV file, or null.
  Uint8List? _extractPcmFromWav(Uint8List bytes) {
    if (bytes.length < 44) return null;
    int dataOffset = 44;
    if (bytes.length >= 12 &&
        bytes[0] == 0x52 && bytes[1] == 0x49 && bytes[2] == 0x46 && bytes[3] == 0x46 &&
        bytes[8] == 0x57 && bytes[9] == 0x41 && bytes[10] == 0x56 && bytes[11] == 0x45) {
      int pos = 12;
      while (pos + 8 <= bytes.length) {
        final chunkId = String.fromCharCodes(bytes.sublist(pos, pos + 4));
        final chunkSize = ByteData.view(bytes.buffer, bytes.offsetInBytes + pos + 4, 4).getUint32(0, Endian.little);
        if (chunkId == 'data') {
          dataOffset = pos + 8;
          break;
        }
        pos += 8 + chunkSize;
      }
    }
    if (dataOffset >= bytes.length) return null;
    return Uint8List.sublistView(bytes, dataOffset);
  }

  Future<Directory?> _getTempDir() async {
    try {
      return await getTemporaryDirectory();
    } catch (_) {
      return null;
    }
  }

  Future<File?> _writeFile(String path, List<int> bytes) async {
    try {
      final file = File(path);
      await file.writeAsBytes(bytes);
      return file;
    } catch (_) {
      return null;
    }
  }

  Future<void> _hangUp() async {
    if (_isHangingUp) return;
    if (!_inCall) {
      widget.onEnd();
      return;
    }
    _isHangingUp = true;
    _stopChunkedRecording = true;
    _isRecording = false;
    _recordingPath = null;
    setState(() => _inCall = false);
    widget.onEnd();
    try {
      await _micSub?.cancel();
      _micSub = null;
      _requestController?.close();
      _requestController = null;
      await _responseSub?.cancel();
      _responseSub = null;
      try {
        await _recorder.stop();
      } catch (_) {}
      await _client.disconnect();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    if (widget.floatingOverlay) {
      return _buildFloatingOverlay(context);
    }
    return _buildFullScreen(context);
  }

  Widget _buildFloatingOverlay(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          Positioned.fill(child: Container(color: Colors.transparent)),
          Positioned(
            left: AppSpacing.space16,
            right: AppSpacing.space16,
            bottom: MediaQuery.paddingOf(context).bottom + AppSpacing.space16,
            child: Material(
              elevation: 8,
              borderRadius: AppRadius.all,
              color: AppColors.surface,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space20,
                  vertical: AppSpacing.space16,
                ),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.all,
                  border: Border.all(color: AppColors.border.withOpacity(0.6)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _status,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (Platform.isAndroid && _inCall)
                          Listener(
                            onPointerDown: (_) => _startPushToTalkRecording(),
                            onPointerUp: (_) => _stopPushToTalkAndSend(),
                            onPointerCancel: (_) => _stopPushToTalkAndSend(),
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _isRecording
                                    ? AppColors.error.withOpacity(0.2)
                                    : AppColors.teal.withOpacity(0.2),
                                border: Border.all(
                                  color: _isRecording ? AppColors.error : AppColors.teal,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                _isRecording ? Icons.mic : Icons.mic_none,
                                size: 28,
                                color: _isRecording ? AppColors.error : AppColors.teal,
                              ),
                            ),
                          ),
                        if (Platform.isAndroid && _inCall) const SizedBox(width: AppSpacing.space16),
                        GestureDetector(
                          onTap: () {
                            if (_isHangingUp) return;
                            if (_inCall) {
                              _hangUp();
                            } else {
                              widget.onEnd();
                            }
                          },
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.error.withOpacity(0.2),
                              border: Border.all(color: AppColors.error, width: 2),
                            ),
                            child: const Icon(Icons.call_end, size: 28, color: AppColors.error),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.space8),
                    Text(
                      Platform.isAndroid && _inCall
                          ? (_isRecording ? 'Release to send' : 'Hold to speak')
                          : 'End call',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.space24),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.space24),
              Text(
                'S.O.F.I.A.',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.space8),
              Text(
                _status,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),
              if (_caption != null && _caption!.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.space16),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.space12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppRadius.all,
                  ),
                  child: Text(
                    _caption!,
                    style: const TextStyle(color: AppColors.text, fontSize: 14),
                  ),
                ),
              ],
              const Spacer(),
              if (Platform.isAndroid && _inCall)
                Listener(
                  onPointerDown: (_) => _startPushToTalkRecording(),
                  onPointerUp: (_) => _stopPushToTalkAndSend(),
                  onPointerCancel: (_) => _stopPushToTalkAndSend(),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: AppSpacing.space16),
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _isRecording
                          ? AppColors.error.withOpacity(0.3)
                          : AppColors.teal.withOpacity(0.2),
                      border: Border.all(
                        color: _isRecording ? AppColors.error : AppColors.teal,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      _isRecording ? Icons.mic : Icons.mic_none,
                      size: 40,
                      color: _isRecording ? AppColors.error : AppColors.teal,
                    ),
                  ),
                ),
              if (Platform.isAndroid && _inCall)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.space8),
                  child: Text(
                    _isRecording ? 'Release to send' : 'Hold to talk',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                  ),
                ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (_isHangingUp) return;
                  if (_inCall) {
                    _hangUp();
                  } else {
                    widget.onEnd();
                  }
                },
                child: Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.error.withOpacity(0.2),
                    border: Border.all(color: AppColors.error, width: 3),
                  ),
                  child: const Icon(Icons.call_end, size: 48, color: AppColors.error),
                ),
              ),
              const SizedBox(height: AppSpacing.space16),
              Text(
                'End call',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: AppSpacing.space32),
            ],
          ),
        ),
      ),
    );
  }
}
