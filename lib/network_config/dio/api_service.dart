import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:morningstar/widget/NoInternet.dart';

import '../../utils/Config.dart';
import 'api_exception.dart';
import 'api_response.dart';
import 'dio.dart';

enum ApiMethod { get, post, put, delete, patch }

class ApiService {
  final Dio _dio = DioClient.dio;

  Future<ApiResponse<T>> request<T>({
    required String path,
    ApiMethod method = ApiMethod.get,
    Map<String, dynamic>? queryParams,
    dynamic body,
    Map<String, dynamic>? headers,
    required T Function(dynamic json) parser,
    CancelToken? cancelToken,
    bool isFormData = false,
  }) async {
    try {
      // 👇👇👇
      print('API REQUEST DEBUG ===>');
      print('URL: $Config.BASE_URL $path');
      print('Method: ${_methodToString(method)}');
      print('Headers: ${headers ?? {}}');
      print('isFormData: $isFormData');
      if (queryParams != null) print('Query Params: $queryParams');
      print('BODY TYPE: ${body?.runtimeType}');
      if (body != null) {
        if (isFormData && body is FormData) {
          print('FORMDATA FIELDS:');
          body.fields.forEach((f) => print('    ${f.key}: ${f.value}'));
          body.files.forEach(
            (f) => print('    FILE: ${f.key} | ${f.value.filename}'),
          );
        } else {
          print('BODY DATA: $body');
        }
      }
      print('========================');

      final response = await _dio.request(
        path,
        data: body,
        queryParameters: queryParams,
        cancelToken: cancelToken,
        options: Options(
          method: _methodToString(method),
          headers: {
            ...headers ?? {},
            if (isFormData) 'Content-Type': 'multipart/form-data',
          },
        ),
      );

      // print("RAW SERVER JSON 🔥: ${response.data}");
      // print("RAW SERVER JSON 🔥: ${response.data}");
      print("RAW SERVER JSON 🔥 FULL:");
      printFullJson(response.data);

      return ApiResponse<T>.fromJson(
        response.data,
        parser: (json) => parser(json),
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  String _methodToString(ApiMethod method) {
    switch (method) {
      case ApiMethod.post:
        return 'POST';
      case ApiMethod.put:
        return 'PUT';
      case ApiMethod.delete:
        return 'DELETE';
      case ApiMethod.patch:
        return 'PATCH';
      case ApiMethod.get:
      default:
        return 'GET';
    }
  }

  Exception _handleDioError(DioException e) {
    if (e.response != null) {
      return ApiException(
        statusCode: e.response?.statusCode,
        message:
            e.response?.data?['message'] ??
            e.response?.statusMessage ??
            'Unknown server error',
      );
    }
    if (e.response?.statusCode == 522) {
      return ApiException(
        message: 'Server connection timeout. Please try again later.',
      );
    }
    if (e.response?.statusCode == 401) {
      return ApiException(message: 'Unauthorized. Please login again.');
    }
    if (e.type == DioExceptionType.connectionTimeout) {
      return ApiException(message: 'Connection timeout');
    }
    if (e.response?.headers.value('content-type')?.contains('text/html') ==
        true) {
      return ApiException(
        message: 'Server not responding. Please try again later.',
      );
    }

    if (e.type == DioExceptionType.receiveTimeout) {
      return ApiException(message: 'Receive timeout');
    }

    if (e.type == DioExceptionType.cancel) {
      return ApiException(message: 'Request cancelled');
    }
    return ApiException(message: 'Network error');
  }

  void printFullJson(dynamic jsonData) {
    const int chunkSize = 800;

    final String prettyJson = const JsonEncoder.withIndent(
      '  ',
    ).convert(jsonData);

    for (int i = 0; i < prettyJson.length; i += chunkSize) {
      print(
        prettyJson.substring(
          i,
          i + chunkSize > prettyJson.length ? prettyJson.length : i + chunkSize,
        ),
      );
    }
  }
}
