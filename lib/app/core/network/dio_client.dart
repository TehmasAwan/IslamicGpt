import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:islamicgpt/app/core/config/app_config.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal();

  late final Dio _dio;
  bool _isInitialized = false;

  // Base URL from AppConfig - see lib/app/core/config/app_config.dart
  static String get _baseUrl {
    if (kIsWeb) {
      return 'http://localhost:4565/api';
    }
    try {
      if (Platform.isAndroid) {
        return AppConfig.baseUrl;
      }
    } catch (_) {}
    return 'http://localhost:4565/api';
  }

  void init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': 'application/json'},
        validateStatus: (status) => status! < 500,
      ),
    );

    // Add logging interceptor for debug builds
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true, logPrint: (obj) => debugPrint(obj.toString())),
      );
    }

    _isInitialized = true;
  }

  Dio get dio {
    if (!_isInitialized) {
      init();
    }
    return _dio;
  }

  // Helper methods for common HTTP operations
  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? queryParameters, Options? options}) async {
    if (!_isInitialized) init();
    return _dio.get<T>(path, queryParameters: queryParameters, options: options);
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!_isInitialized) init();
    return _dio.post<T>(path, data: data, queryParameters: queryParameters, options: options);
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!_isInitialized) init();
    return _dio.put<T>(path, data: data, queryParameters: queryParameters, options: options);
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (!_isInitialized) init();
    return _dio.delete<T>(path, data: data, queryParameters: queryParameters, options: options);
  }
}
