import 'package:get/get.dart';
import 'package:neon_testing/feature/auth_part/screen/signin_Screen.dart';
import 'package:neon_testing/feature/auth_part/screen/signup_Screen.dart';
import 'package:neon_testing/feature/auth_part/screen/email_verification_screen.dart';
import 'package:neon_testing/feature/auth_part/screen/otp_verification_screen.dart';
import 'package:neon_testing/feature/home/screen/homeflow.dart';
import 'package:neon_testing/feature/home/screen/homeflow_2.dart';
import 'package:neon_testing/feature/splash_%20and_%20onbording_part/screen/dateselect.dart';
import 'package:neon_testing/feature/splash_%20and_%20onbording_part/screen/splash_screen.dart';

class AppRoute {
  static const String splash = '/';
  static const String signin = '/SigninScreen';
  static const String signup = '/SignupScreen';
  static const String emailVerification = '/EmailVerificationScreen';
  static const String otpVerification = '/OtpVerificationScreen';
  static const String home = '/HomeFlow';
  static const String homeFlow2 = '/HomeFlow2';
  static const String dateSelect = '/DateSelect';

  static final route = [
    GetPage(
      name: splash,
      page: () => SplashScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: signin,
      page: () => SigninScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: signup,
      page: () => SignupScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: emailVerification,
      page: () => EmailVerificationScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: otpVerification,
      page: () => OtpVerificationScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: home,
      page: () => HomeFlow(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: homeFlow2,
      page: () => HomeFlow2(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: dateSelect,
      page: () => DateSelect(),
      transition: Transition.rightToLeft,
    ),
  ];
}

