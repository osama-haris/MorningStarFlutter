import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../models/token_storage.dart';
import '../../utils/Config.dart';
import 'auth_interceptor.dart';

export 'package:dio/dio.dart';

final _STATIC_API_PATHS=<String>[];
class DioClient {
  static late final Dio dio;

  static void init({
    required String baseUrl,
    required TokenStorage tokenStorage,
  }) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 120),
        receiveTimeout: const Duration(seconds: 120),
      ),
    );

    // 🔐 Auth + Refresh interceptor
    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        tokenStorage: tokenStorage,
        staticPaths: _STATIC_API_PATHS,
      ),
    );

    // 🐞 Debug logging
    if (kDebugMode) {
      dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
      ));
    }
  }
}
