import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:islamicgpt/app/core/network/api_service.dart';
import 'package:islamicgpt/app/data/models/auth_models.dart';
import 'package:islamicgpt/app/routes/app_pages.dart';

class AuthController extends GetxController {
  final ApiService _apiService = ApiService();
  final GetStorage _storage = GetStorage();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  final isLoading = false.obs;
  final isPasswordVisible = false.obs;
  final agreeToTerms = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleTerms(bool? value) {
    agreeToTerms.value = value ?? false;
  }

  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    isLoading.value = true;
    try {
      final response = await _apiService.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (response.succeeded && response.data != null) {
        await _storage.write('token', response.data!.accessToken);
        await _storage.write('user', response.data!.toJson());
        Get.offAllNamed(Routes.DASHBOARD);
      } else {
        Get.snackbar('Login Failed', response.message);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signup() async {
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    if (!agreeToTerms.value) {
      Get.snackbar('Error', 'Please agree to Terms & Conditions');
      return;
    }

    isLoading.value = true;
    try {
      final request = SignupRequest(
        firstname: firstNameController.text.trim(),
        lastname: lastNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final response = await _apiService.signup(request);

      if (response.succeeded && response.data != null) {
        await _storage.write('token', response.data!.accessToken);
        await _storage.write('user', response.data!.toJson());
        Get.snackbar('Success', 'Account created successfully');
        Get.offAllNamed(Routes.DASHBOARD);
      } else {
        Get.snackbar('Signup Failed', response.message);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    _storage.remove('token');
    _storage.remove('user');
    Get.offAllNamed(Routes.LOGIN);
  }

  bool get isLoggedIn => _storage.hasData('token');
}
