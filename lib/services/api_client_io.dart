import 'package:dio/dio.dart';
import 'package:native_dio_adapter/native_dio_adapter.dart';

import 'api_client_platform.dart';

Dio createDio() {
  return Dio()
    ..httpClientAdapter = NativeAdapter()
    ..options.baseUrl = ApiClientPlatform.baseUrl
    ..options.connectTimeout = const Duration(seconds: 15)
    ..options.receiveTimeout = const Duration(seconds: 90)
    ..options.sendTimeout = const Duration(seconds: 30)
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Accept-Encoding'] = 'gzip, deflate, br';
          final apiKey = ApiClientPlatform.chatApiKey;
          if (apiKey != null && apiKey.isNotEmpty) {
            options.headers['x-api-key'] = apiKey;
          }
          return handler.next(options);
        },
      ),
    );
}
