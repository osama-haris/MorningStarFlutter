import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:morningstar/routes/app_routes.dart';
import '../../models/token_storage.dart';
import '../../routes/navigation_service.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final TokenStorage tokenStorage;
  final List<String> staticPaths;

  bool _isRefreshing = false;
  // final List<void Function()> _retryQueue = [];
  final List<Future<void> Function()> _retryQueue = [];

  AuthInterceptor({
    required this.dio,
    required this.tokenStorage,
    this.staticPaths = const [],
  });

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    options.headers['Accept'] = 'application/json';

    if (!staticPaths.contains(options.path)) {
      final token = await tokenStorage.getAccessToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }



  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {

    print("❌ ERROR OCCURRED");
    print("Status Code: ${err.response?.statusCode}");
    print("Request Path: ${err.requestOptions.path}");

    // Only handle 401
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    print("🔐 401 detected — starting refresh token flow");
    // Only handle 401
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Avoid retrying refresh token endpoint!
    final path = err.requestOptions.uri.path;
    if (path == '/api/v1/auth/refresh-token') {
      return handler.next(err);
    }

    final requestOptions = err.requestOptions;

    // If already refreshing, queue up this request
    if (_isRefreshing) {

      print("⏳ Already refreshing — request added to queue");

      _retryQueue.add(() async {
        print("🔁 Retrying queued request");

        final newToken = await tokenStorage.getAccessToken();

        requestOptions.headers['Authorization'] =
        'Bearer $newToken';

        final response = await dio.fetch(requestOptions);

        handler.resolve(response);
      });

      return;
    }

    _isRefreshing = true;

    print("🚀 Refresh token API calling...");

    try {
      await _refreshToken();

      final newToken = await tokenStorage.getAccessToken();
      requestOptions.headers['Authorization'] = 'Bearer $newToken';

      // *Create a new RequestOptions clone for Dio to avoid deadlocks*
      final opts = Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
        responseType: requestOptions.responseType,
        contentType: requestOptions.contentType,
        extra: requestOptions.extra,
        followRedirects: requestOptions.followRedirects,
        validateStatus: requestOptions.validateStatus,
        receiveDataWhenStatusError: requestOptions.receiveDataWhenStatusError,
        receiveTimeout: requestOptions.receiveTimeout,
        sendTimeout: requestOptions.sendTimeout,
      );
      final response = await dio.request(
        requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: opts,
        cancelToken: requestOptions.cancelToken,
        onReceiveProgress: requestOptions.onReceiveProgress,
        onSendProgress: requestOptions.onSendProgress,
      );
      handler.resolve(response);

      // Retry queued requests
      for (final retry in _retryQueue) {
        await retry();
      }
      _retryQueue.clear();
    } catch (e) {
      await tokenStorage.clear();
      navigatorKey.currentState?.pushNamedAndRemoveUntil(
        AppRoutes.login,
            (route) => false,
      );
      handler.next(err);
    } finally {
      _isRefreshing = false;
    }
  }


  Future<String?> _refreshToken() async {

    print("🔄 Refresh token method called");

    final refreshToken = await tokenStorage.getRefreshToken();

    print("📌 Refresh Token: $refreshToken");

    if (refreshToken == null || refreshToken.isEmpty) {
      print("❌ No refresh token found");
      throw Exception('No refresh token found');
    }

    final refreshDio = Dio(
      BaseOptions(
        baseUrl: dio.options.baseUrl,
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    print("🌐 Calling Refresh API → /api/v1/auth/refresh-token");

    final response = await refreshDio.post(
      '/api/v1/auth/refresh-token',
      data: {
        'refresh_token': refreshToken,
      },
    );

    print("✅ Refresh Response: ${response.data}");

    final newAccessToken = response.data['access_token'];
    final newRefreshToken = response.data['refresh_token'];

    print("🆕 New Access Token: $newAccessToken");

    await tokenStorage.saveAccessToken(newAccessToken);
    await tokenStorage.saveRefreshToken(newRefreshToken);

    print("💾 Tokens Saved Successfully");

    return newAccessToken;
  }


}
