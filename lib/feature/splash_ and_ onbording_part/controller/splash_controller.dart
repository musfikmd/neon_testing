import 'package:get/get.dart';
import 'package:neon_testing/core/helper/shared_prefarenses_helper.dart';
import 'package:neon_testing/core/route/app_route.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 3));
    
    // Check if user is already logged in
    String? token = await SharedPreferencesHelper().getString("userToken");
    
    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(AppRoute.home);
    } else {
      Get.offAllNamed(AppRoute.signin);
    }
  }
}
