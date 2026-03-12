import 'dart:async';

import 'package:grpc/grpc.dart';

import 'generated/sofia.pbgrpc.dart';
import 'supabase_config.dart';

/// S.O.F.I.A. 2.0 gRPC client — VoiceService (TLS, x-api-key auth).
/// Use [checkAvailability] before a call, then [startCall] for bidirectional voice.
class SofiaClient {
  SofiaClient({
    this.host = 'sofia.heybotti.com',
    this.port = 50052,
    String? apiKey,
  }) : apiKey = apiKey ?? sofiaApiKey;

  final String host;
  final int port;
  final String apiKey;

  ClientChannel? _channel;
  VoiceServiceClient? _stub;

  VoiceServiceClient? get stub => _stub;

  bool get isConnected => _channel != null && _stub != null;

  CallOptions get _callOptions => CallOptions(
        metadata: apiKey.isNotEmpty ? {'x-api-key': apiKey} : null,
      );

  /// Connects to S.O.F.I.A. (TLS, optional x-api-key).
  void connect() {
    _channel = ClientChannel(
      host,
      port: port,
      options: const ChannelOptions(
        credentials: ChannelCredentials.secure(),
      ),
    );
    _stub = VoiceServiceClient(_channel!);
  }

  /// Disconnects and shuts down the channel.
  Future<void> disconnect() async {
    await _channel?.shutdown();
    _channel = null;
    _stub = null;
  }

  /// Check server health and capacity before starting a call.
  Future<AvailabilityResponse> checkAvailability({String clientIp = ''}) async {
    final s = _stub;
    if (s == null) {
      connect();
      _stub ??= VoiceServiceClient(_channel!);
    }
    final request = AvailabilityRequest()..clientIp = clientIp;
    return _stub!.checkAvailability(request, options: _callOptions);
  }

  /// Start a voice call: bidirectional stream. Send [CallRequest]s (init, audio, ping, …), receive [CallResponse]s.
  ResponseStream<CallResponse> startCall(Stream<CallRequest> request) {
    final s = _stub;
    if (s == null) {
      connect();
      _stub = VoiceServiceClient(_channel!);
    }
    return _stub!.startCall(request, options: _callOptions);
  }
}
