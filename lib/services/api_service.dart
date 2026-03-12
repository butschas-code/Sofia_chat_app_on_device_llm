import 'package:dio/dio.dart';

/// Web-safe HTTP client using Dio with same-origin (relative) base URL.
/// No direct VPS IP or domain; no API keys. JSON only.
class ApiService {
  ApiService._();

  static final ApiService _instance = ApiService._();

  static ApiService get instance => _instance;

  static Dio _createDio() {
    return Dio(
      BaseOptions(
        baseUrl: '', // same-origin: requests go to current host (e.g. /chat)
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: <String, dynamic>{
          Headers.contentTypeHeader: Headers.jsonContentType,
        },
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      ),
    );
  }

  late final Dio _dio = _createDio();

  Dio get dio => _dio;

  /// POST to [path] with [data] as JSON. Returns parsed JSON.
  /// Use path '/chat' for chat endpoint. Base URL is same-origin (empty).
  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? data,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      path,
      data: data,
      options: Options(
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      ),
    );

    final result = response.data;
    if (result == null) {
      throw Exception('Empty response from server');
    }
    return result;
  }

  /// POST /chat with [body]. Returns parsed JSON response.
  Future<Map<String, dynamic>> postChat(Map<String, dynamic> body) async {
    return post('/chat', data: body);
  }
}
