import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neon_testing/core/route/app_route.dart';
import '../../../core/service_class/network_caller/model/network_response.dart';
import '../../../core/service_class/network_caller/repository/network_caller.dart';
import '../../../core/utility/app_urls.dart';

class OtpVerificationController extends GetxController {
  final otpController = TextEditingController();
  var isLoading = false.obs;
  var email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is String) {
      email.value = Get.arguments;
    }
  }

  Future<void> verifyOtp() async {
    if (otpController.text.length < 6) {
      Get.snackbar(
        'Error',
        'Please enter the full 6-digit code',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    // Placeholder for OTP verification API
    // Replace with actual implementation
    Map<String, dynamic> body = {
      "email": email.value,
      "otp": otpController.text,
    };

    ResponseData response = await NetworkCaller().postRequest(
      AppUrls.verifyEmailUrl,
      body: body,
    );

    isLoading.value = false;

    if (response.isSuccess) {
      Get.snackbar(
        'Success',
        'OTP Verified Successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      // Navigate to HomeFlow
      Get.offAllNamed(AppRoute.home);
    } else {
      Get.snackbar(
        'Error',
        response.errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> resendOtp() async {
    isLoading.value = true;

    ResponseData response = await NetworkCaller().getRequest(
      "${AppUrls.verifyEmailUrl}/${email.value}",
    );

    isLoading.value = false;

    if (response.isSuccess) {
      Get.snackbar(
        'Success',
        'OTP Resent to ${email.value}',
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
    otpController.dispose();
    super.onClose();
  }
}
