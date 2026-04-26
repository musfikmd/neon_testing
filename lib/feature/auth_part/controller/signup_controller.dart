import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neon_testing/core/route/app_route.dart';
import '../../../core/service_class/network_caller/model/network_response.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utility/app_urls.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;
  var isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> signup() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill all fields',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    Map<String, dynamic> body = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text,
    };

    ResponseData response = await NetworkCaller().postRequest(
      AppUrls.registerUrl,
      body: body,
    );

    isLoading.value = false;

    if (response.isSuccess) {
      Get.snackbar(
        'Success',
        'Registration Successful',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      Get.toNamed(
        AppRoute.emailVerification,
        arguments: emailController.text.trim(),
      );
    } else if (response.statusCode == 412) {
      Get.toNamed(
        AppRoute.emailVerification,
        arguments: emailController.text.trim(),
      );
      Get.snackbar(
        'Error',
        response.errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } else {
      // If user already exists but is unverified, guide them to verification
      if (response.errorMessage.toLowerCase().contains('already exists') ||
          response.errorMessage.toLowerCase().contains('conflict') ||
          response.errorMessage.toLowerCase().contains('verified')) {
        Get.snackbar(
          'Account Exists',
          'This email is already registered. Please verify if you haven\'t.',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        Get.toNamed(
          AppRoute.emailVerification,
          arguments: emailController.text.trim(),
        );
      } else {
        Get.snackbar(
          'Error',
          response.errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
