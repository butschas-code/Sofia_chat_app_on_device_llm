import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import 'voice_verification_service_impl_io.dart'
    if (dart.library.html) 'voice_verification_service_impl_web.dart' as impl;

/// Result of a voice verification request (NeMo / speaker verification backend).
class VoiceVerificationResult {
  const VoiceVerificationResult({
    required this.verified,
    this.message,
  });

  final bool verified;
  final String? message;

  factory VoiceVerificationResult.fromJson(Map<String, dynamic> json) {
    return VoiceVerificationResult(
      verified: json['verified'] as bool? ?? false,
      message: json['message'] as String?,
    );
  }
}

/// Records user voice and sends it to the backend for speaker verification (NeMo).
/// Backend must accept multipart "audio" and return { "verified": true/false }.
/// On web, returns "not supported"; use iOS/Android app.
class VoiceVerificationService {
  VoiceVerificationService._();

  static final VoiceVerificationService _instance = VoiceVerificationService._();
  static VoiceVerificationService get instance => _instance;

  final AudioRecorder _recorder = AudioRecorder();

  /// Request microphone permission. Returns true if granted.
  Future<bool> requestPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  /// Check if we have microphone permission.
  Future<bool> hasPermission() async {
    return await _recorder.hasPermission();
  }

  /// Record for [durationSeconds], then upload to voice verification endpoint.
  /// On web returns "only in app". Uses Supabase anon key and user token for backend.
  Future<VoiceVerificationResult> recordAndVerify({
    int durationSeconds = 4,
  }) async {
    if (kIsWeb) {
      return const VoiceVerificationResult(
        verified: false,
        message: 'Stimmverifizierung nur in der App (iOS/Android) verfügbar.',
      );
    }

    final hasMic = await _recorder.hasPermission();
    if (!hasMic) {
      final granted = await requestPermission();
      if (!granted) {
        return const VoiceVerificationResult(
          verified: false,
          message: 'Mikrofon-Berechtigung fehlt',
        );
      }
    }

    final dir = await getTemporaryDirectory();
    final path =
        '${dir.path}/voice_verify_${DateTime.now().millisecondsSinceEpoch}.m4a';

    try {
      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          sampleRate: 16000,
          numChannels: 1,
        ),
        path: path,
      );
    } catch (e) {
      return VoiceVerificationResult(
        verified: false,
        message: 'Aufnahme fehlgeschlagen: $e',
      );
    }

    await Future<void>.delayed(Duration(seconds: durationSeconds));

    String? recordedPath;
    try {
      recordedPath = await _recorder.stop();
    } catch (e) {
      return VoiceVerificationResult(
        verified: false,
        message: 'Stopp fehlgeschlagen: $e',
      );
    }

    if (recordedPath == null || recordedPath.isEmpty) {
      return const VoiceVerificationResult(
        verified: false,
        message: 'Keine Aufnahme',
      );
    }

    return impl.uploadAndVerifyPath(recordedPath);
  }

  void dispose() {
    _recorder.dispose();
  }
}
