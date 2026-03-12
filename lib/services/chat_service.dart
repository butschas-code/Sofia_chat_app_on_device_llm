import 'dart:convert';

import 'package:dio/dio.dart';

import 'api_client.dart';

/// Response shape from HTTP chat API. Adjust keys if your server returns different fields.
class ChatResponse {
  ChatResponse({required this.reply});

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    final String reply = json['reply'] as String? ??
        json['message'] as String? ??
        json['content'] as String? ??
        json['text'] as String? ??
        _contentFromChunk(json) ??
        '';
    return ChatResponse(reply: reply);
  }

  final String reply;
}

/// Extracts content from a single chunk: choices[0].delta.content or choices[0].message.content.
String? _contentFromChunk(Map<String, dynamic> json) {
  final choices = json['choices'];
  if (choices == null || choices is! List || choices.isEmpty) return null;
  final first = choices.first;
  if (first is! Map<String, dynamic>) return null;
  final message = first['message'];
  if (message is Map<String, dynamic>) return message['content'] as String?;
  final delta = first['delta'];
  if (delta is Map<String, dynamic>) return delta['content'] as String?;
  return null;
}

/// Parses streaming response (newline-delimited "data: {...}" lines) into one reply string.
String _parseStreamingReply(String raw) {
  final buffer = StringBuffer();
  for (final line in raw.split(RegExp(r'\r?\n'))) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed == 'data: [DONE]') continue;
    if (!trimmed.startsWith('data: ')) continue;
    try {
      final json = jsonDecode(trimmed.substring(6)) as Map<String, dynamic>?;
      if (json == null) continue;
      final content = _contentFromChunk(json);
      if (content != null && content.isNotEmpty) buffer.write(content);
    } catch (_) {}
  }
  return buffer.toString().trim();
}

/// Sends chat messages to your LLM via HTTP (CHAT_BASE_URL/chat).
/// S.O.F.I.A. 2.0 voice uses [SofiaClient] (StartCall stream) separately.
class ChatService {
  ChatService._();

  static final ChatService _instance = ChatService._();

  static ChatService get instance => _instance;

  /// Sends the conversation to the LLM over HTTP.
  Future<String> sendMessage({
    required List<({String role, String text})> messages,
    String endpoint = '/chat',
    String language = 'EN',
  }) async {
    return _sendMessageHttp(messages: messages, endpoint: endpoint);
  }

  Future<String> _sendMessageHttp({
    required List<({String role, String text})> messages,
    String endpoint = '/chat',
  }) async {
    final dio = ApiClient.instance.dio;
    final baseUrl = ApiClient.baseUrl;
    final body = <String, dynamic>{
      'message': messages.isEmpty ? '' : messages.last.text,
      'messages': messages
          .map((m) => {'role': m.role, 'content': m.text})
          .toList(),
    };

    const connectTimeout = Duration(seconds: 15);
    const receiveTimeout = Duration(seconds: 90);

    try {
      final response = await dio.post<dynamic>(
        endpoint,
        data: body,
        options: Options(
          contentType: Headers.jsonContentType,
          responseType: ResponseType.json,
          connectTimeout: connectTimeout,
          receiveTimeout: receiveTimeout,
        ),
      );

      final data = response.data;
      if (data == null) throw Exception('Empty response from server');

      if (data is String) {
        final s = data;
        if (s.trim().isEmpty) return 'No response.';
        if (s.contains('data: ') && s.contains('"choices"')) {
          final parsed = _parseStreamingReply(s);
          return parsed.isEmpty ? s : parsed;
        }
        return s;
      }
      if (data is Map<String, dynamic>) return ChatResponse.fromJson(data).reply;
      throw Exception('Unexpected response type from server');
    } on DioException catch (e) {
      final url = (baseUrl.endsWith('/') ? baseUrl : '$baseUrl/') + endpoint.replaceFirst(RegExp(r'^/'), '');
      final cause = e.error?.toString() ?? e.message ?? e.type.name;
      if (e.type == DioExceptionType.connectionError) {
        throw Exception(
          'Cannot reach chat server at $url. $cause. '
          'Check CHAT_BASE_URL in config and that the server is running (use HTTPS or allow cleartext on Android).',
        );
      }
      if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.sendTimeout || e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Chat server timeout: $url — $cause');
      }
      if (e.response != null) {
        throw Exception('Chat server error ${e.response?.statusCode}: ${e.response?.data ?? cause}');
      }
      throw Exception('Chat request failed: $cause');
    }
  }
}
