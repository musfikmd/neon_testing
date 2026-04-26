import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/helper/shared_prefarenses_helper.dart';
import '../../../core/service_class/network_caller/model/network_response.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utility/app_urls.dart';
import '../../../core/route/app_route.dart';

class SigninController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordVisible = false.obs;
  var isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> signin() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter email and password',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    Map<String, dynamic> body = {
      "email": emailController.text.trim(),
      "password": passwordController.text,
    };

    ResponseData response = await NetworkCaller().postRequest(
      AppUrls.loginUrl,
      body: body,
    );

    isLoading.value = false;

    if (response.isSuccess) {
      String? token = response.responseData['accessToken'];
      var userData = response.responseData['user'];

      if (token != null) {
        await SharedPreferencesHelper().setString("userToken", token);
      }

      if (userData != null) {
        await SharedPreferencesHelper().setString(
          "userName",
          userData['name'] ?? '',
        );
        await SharedPreferencesHelper().setString(
          "userEmail",
          userData['email'] ?? '',
        );
      }

      Get.snackbar(
        'Success',
        'Login Successful',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Navigate to HomeFlow
      Get.offAllNamed(AppRoute.home);
    } else {
      // Check if the error is about email verification
      if (response.errorMessage.toLowerCase().contains('verify') ||
          response.errorMessage.toLowerCase().contains('verification')) {
        Get.snackbar(
          'Verification Required',
          'Please verify your email to continue',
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
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
