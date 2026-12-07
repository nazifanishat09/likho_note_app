import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../core/services/api_service.dart';
import '../core/services/secure_storage_service.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;
  final user = Rxn<UserModel>();

  Future<bool> login(String email, String password) async {
    isLoading.value = true;
    try {
      final response = await ApiService.instance.post(
        '/api/auth/login',
        data: {'email': email, 'password': password},
      );
      final data = _asMap(response.data);
      final payload = _asMap(data['data']);
      final token = _extractToken(response.data);
      if (token == null || token.isEmpty) {
        Get.snackbar('Login failed', 'Token was not returned by the server');
        return false;
      }
      await SecureStorageService.instance.write('auth_token', token);
      final userData = _asMap(payload['user'] ?? data['user']);
      if (userData.isNotEmpty) user.value = UserModel.fromJson(userData);
      await SecureStorageService.instance.write(
        'user_email',
        user.value?.email ?? email,
      );
      return true;
    } on DioException catch (error) {
      Get.snackbar('Login failed', _errorMessage(error));
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    isLoading.value = true;
    try {
      final response = await ApiService.instance.post(
        '/api/auth/register',
        data: {'name': name, 'email': email, 'password': password},
      );
      final data = _asMap(response.data);
      final payload = _asMap(data['data']);
      final token = _extractToken(response.data);
      if (token != null && token.isNotEmpty) {
        await SecureStorageService.instance.write('auth_token', token);
      }
      final userData = _asMap(payload['user'] ?? data['user']);
      if (userData.isNotEmpty) user.value = UserModel.fromJson(userData);
      return true;
    } on DioException catch (error) {
      Get.snackbar('Registration failed', _errorMessage(error));
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await SecureStorageService.instance.clear();
    user.value = null;
  }

  String _errorMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map) {
      return (data['message'] ?? data['error'] ?? 'Something went wrong')
          .toString();
    }
    return error.message ?? 'Unable to connect to the server';
  }

  Map<String, dynamic> _asMap(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};

  String? _extractToken(dynamic value) {
    if (value is! Map) return null;
    final map = Map<String, dynamic>.from(value);
    for (final key in [
      'token',
      'accessToken',
      'access_token',
      'jwt',
      'jwtToken',
    ]) {
      final candidate = map[key]?.toString().trim();
      if (candidate != null && candidate.isNotEmpty) {
        return candidate.replaceFirst(
          RegExp(r'^Bearer\s+', caseSensitive: false),
          '',
        );
      }
    }
    for (final key in ['data', 'result', 'auth', 'session']) {
      final nestedToken = _extractToken(map[key]);
      if (nestedToken != null) return nestedToken;
    }
    return null;
  }
}
