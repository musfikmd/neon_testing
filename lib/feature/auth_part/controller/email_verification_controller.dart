import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/service_class/network_caller/model/network_response.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utility/app_urls.dart';
import '../../../core/route/app_route.dart';

class EmailVerificationController extends GetxController {
  final emailController = TextEditingController();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is String) {
      emailController.text = Get.arguments;
    }
  }

  Future<void> sendVerificationCode() async {
    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your email',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    // Use the correct POST method and URL from AppUrls
    Map<String, dynamic> body = {"email": emailController.text.trim()};

    ResponseData response = await NetworkCaller().postRequest(
      AppUrls.sendOtpUrl,
      body: body,
    );

    isLoading.value = false;

    if (response.isSuccess) {
      // Navigate to OTP screen
      Get.toNamed(
        AppRoute.otpVerification,
        arguments: emailController.text.trim(),
      );
      Get.snackbar(
        'Success',
        'Verification code sent to ${emailController.text}',
        backgroundColor: Colors.green,
        colorText: Colors.white,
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

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
