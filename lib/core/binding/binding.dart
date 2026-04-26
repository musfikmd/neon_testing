import 'package:get/get.dart';
import '../../feature/auth_part/controller/signin_controller.dart';
import '../../feature/auth_part/controller/signup_controller.dart';
import '../../feature/auth_part/controller/email_verification_controller.dart';
import '../../feature/auth_part/controller/otp_verification_controller.dart';
import '../../feature/home/controller/home_controller.dart';
import '../../feature/splash_ and_ onbording_part/controller/distance_controller.dart';
import '../../feature/splash_ and_ onbording_part/controller/date_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SigninController(), fenix: true);
    Get.lazyPut(() => SignupController(), fenix: true);
    Get.lazyPut(() => EmailVerificationController(), fenix: true);
    Get.lazyPut(() => OtpVerificationController(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => DistanceController(), fenix: true);
    Get.lazyPut(() => DateController(), fenix: true);
  }
}
