import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final zipCodeController = TextEditingController();

  void onNext() {
    if (zipCodeController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your zip code',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    // Navigate to next flow screen
    Get.toNamed('/HomeFlow2');
  }

  @override
  void onClose() {
    zipCodeController.dispose();
    super.onClose();
  }
}
