import 'package:dio/dio.dart';

// On web use default Dio; on iOS/Android use NativeAdapter for better performance.
import 'api_client_platform.dart';
import 'api_client_io.dart' if (dart.library.html) 'api_client_web.dart' as impl;

/// Singleton API client for the Contabo VPS backend.
class ApiClient {
  ApiClient._();

  static final ApiClient _instance = ApiClient._();

  static ApiClient get instance => _instance;

  Dio? _dio;

  Dio get dio {
    _dio ??= impl.createDio();
    return _dio!;
  }

  static String get baseUrl => ApiClientPlatform.baseUrl;
}
