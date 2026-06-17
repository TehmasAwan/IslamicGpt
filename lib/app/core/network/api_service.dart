import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;
import 'package:islamicgpt/app/data/models/quran_model.dart';
import 'package:islamicgpt/app/data/models/hadith_model.dart';
import 'package:islamicgpt/app/data/models/dashboard_model.dart';
import 'package:islamicgpt/app/data/models/auth_models.dart';
import 'package:islamicgpt/app/core/config/app_config.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Base URL from AppConfig - see lib/app/core/config/app_config.dart
  static String get _baseUrl {
    if (kIsWeb) {
      return 'http://localhost:4565/api';
    }
    try {
      if (Platform.isAndroid) {
        // Use AppConfig for the base URL
        return AppConfig.baseUrl;
      }
    } catch (_) {}
    return 'http://localhost:4565/api';
  }

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
      headers: {'Content-Type': 'application/json'},
      validateStatus: (status) => status! < 500,
    ),
  );

  /// Helper to handle succeeded == true responses
  dynamic _handleResponse(Response response) {
    print('API Response [${response.requestOptions.path}]: ${response.data}');
    if (response.statusCode == 200 && response.data != null && response.data['succeeded'] == true) {
      // If endpoint returns data object, return it. Otherwise return the whole response map.
      return response.data['data'] ?? response.data;
    } else {
      final message = response.data?['message'] ?? 'API Error (${response.statusCode})';
      throw Exception(message);
    }
  }

  // --- AI / Chat Endpoints ---

  Future<Map<String, dynamic>> generateAiResponse({
    required String query,
    required String userId,
    required String sessionId,
  }) async {
    try {
      final response = await _dio.post('/generate', data: {'query': query, 'user_id': userId, 'session_id': sessionId});
      return _handleResponse(response);
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<List<dynamic>> getChatListings({required int userId}) async {
    try {
      final response = await _dio.get('/get-listing', queryParameters: {'user_id': userId});
      return _handleResponse(response);
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<List<dynamic>> getChatHistory({required int userId, required String sessionId}) async {
    try {
      final response = await _dio.get('/get-history', queryParameters: {'user_id': userId, 'session_id': sessionId});
      return _handleResponse(response);
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<bool> deleteSession({required String sessionId}) async {
    try {
      final response = await _dio.post('/delete-session', data: {'session_id': sessionId});
      return response.statusCode == 200 && response.data['succeeded'] == true;
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  // --- Quran Endpoints ---

  Future<List<Surah>> fetchSurahs() async {
    try {
      final response = await _dio.get('/quran/surahs');
      final List data = _handleResponse(response);
      return data.map((e) => Surah.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<List<Ayah>> fetchAyahs(int surahNumber) async {
    try {
      final response = await _dio.get('/quran/surah/$surahNumber');
      final List data = _handleResponse(response);
      return data.map((e) => Ayah.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  // --- Hadith Endpoints ---

  Future<List<HadithBook>> fetchHadithBooks() async {
    try {
      final response = await _dio.get('/hadith/books');
      final List data = _handleResponse(response);
      return data.map((e) => HadithBook.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<List<HadithChapter>> fetchHadithChapters(String bookName) async {
    try {
      final response = await _dio.get('/hadith/$bookName/chapters');
      final List data = _handleResponse(response);
      return data.map((e) => HadithChapter.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<List<Hadith>> fetchHadiths(String bookName, {int skip = 0, int limit = 50}) async {
    try {
      final response = await _dio.get('/hadith/$bookName', queryParameters: {'skip': skip, 'limit': limit});
      final List data = _handleResponse(response);
      return data.map((e) => Hadith.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  Future<List<Hadith>> fetchHadithsByChapter(
    String bookName,
    String chapterName, {
    int skip = 0,
    int limit = 50,
  }) async {
    try {
      final response = await _dio.get(
        '/hadith/$bookName/chapter/$chapterName',
        queryParameters: {'skip': skip, 'limit': limit},
      );
      final List data = _handleResponse(response);
      return data.map((e) => Hadith.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  // --- Dashboard Endpoints ---

  Future<DashboardData> fetchDashboardData() async {
    try {
      final response = await _dio.get('/fetch-ayah-hadith');
      final data = _handleResponse(response);
      return DashboardData.fromJson(data);
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  // --- Auth Endpoints ---

  Future<LoginResponse> login(String email, String password) async {
    try {
      print('Attempting login to: ${_dio.options.baseUrl}/login');
      final response = await _dio.post('/login', data: {'email': email, 'password': password});
      print('Login response status: ${response.statusCode}');
      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Login DioException: ${e.type} - ${e.message}');
      final errorMsg = e.response?.data?['message'] ?? e.message;
      throw Exception('Login error: $errorMsg');
    } catch (e) {
      print('Login generic error: $e');
      rethrow;
    }
  }

  Future<LoginResponse> signup(SignupRequest signupRequest) async {
    try {
      print('Attempting signup to: ${_dio.options.baseUrl}/signup');
      final response = await _dio.post('/signup', data: signupRequest.toJson());
      print('Signup response status: ${response.statusCode}');
      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      print('Signup DioException: ${e.type} - ${e.message}');
      final errorMsg = e.response?.data?['message'] ?? e.message;
      throw Exception('Signup error: $errorMsg');
    } catch (e) {
      print('Signup generic error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await _dio.post('/forgot-password', data: {'email': email});
      return _handleResponse(response);
    } on DioException catch (e) {
      final errorMsg = e.response?.data?['message'] ?? e.message;
      throw Exception('Forgot password error: $errorMsg');
    }
  }

  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    try {
      final response = await _dio.post('/verify-otp', data: {'email': email, 'otp': otp});
      return _handleResponse(response);
    } on DioException catch (e) {
      final errorMsg = e.response?.data?['message'] ?? e.message;
      throw Exception('OTP verification error: $errorMsg');
    }
  }

  Future<Map<String, dynamic>> resetPassword(String email, String newPassword) async {
    try {
      final response = await _dio.post('/reset-password', data: {'email': email, 'new_password': newPassword});
      return _handleResponse(response);
    } on DioException catch (e) {
      final errorMsg = e.response?.data?['message'] ?? e.message;
      throw Exception('Password reset error: $errorMsg');
    }
  }

  // --- Mosque Endpoints ---

  Future<List<dynamic>> fetchNearbyMosques(double latitude, double longitude) async {
    try {
      final response = await _dio.post('/nearby-mosques', data: {'latitude': latitude, 'longitude': longitude});
      return _handleResponse(response);
    } on DioException catch (e) {
      final errorMsg = e.response?.data?['message'] ?? e.message;
      throw Exception('Network error: $errorMsg');
    }
  }
}
