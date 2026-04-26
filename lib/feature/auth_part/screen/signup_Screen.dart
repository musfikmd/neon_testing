import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/global_widget/custom_button.dart';
import '../../../core/global_widget/custom_text_field.dart';
import '../../../core/route/app_route.dart';
import '../controller/signup_controller.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final controller = Get.find<SignupController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4169E1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60.h),
              Text(
                'Sign Up',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24.sp,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  height: 1.33,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Create an account to start posting events!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFFF8F9FB),
                  fontSize: 14.sp,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.57,
                ),
              ),
              SizedBox(height: 40.h),
              CustomTextField(
                label: 'Full Name',
                hintText: 'Enter your full name',
                controller: controller.nameController,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                label: 'Email',
                hintText: 'Enter your email address',
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16.h),
              Obx(
                () => CustomTextField(
                  label: 'Password',
                  hintText: 'Enter your password',
                  isPassword: !controller.isPasswordVisible.value,
                  controller: controller.passwordController,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    onPressed: controller.togglePasswordVisibility,
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Obx(
                () => CustomTextField(
                  label: 'Confirm Password',
                  hintText: 'Confirm your password',
                  isPassword: !controller.isConfirmPasswordVisible.value,
                  controller: controller.confirmPasswordController,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isConfirmPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    onPressed: controller.toggleConfirmPasswordVisibility,
                  ),
                ),
              ),
              SizedBox(height: 32.h),
              Obx(() => CustomButton(
                    text: 'Sign Up',
                    isLoading: controller.isLoading.value,
                    onTap: controller.signup,
                  )),

              SizedBox(height: 32.h),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Already have an account ?',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 14.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                    TextSpan(
                      text: ' ',
                      style: TextStyle(
                        color: const Color(0xFF01E6E9),
                        fontSize: 14.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                    TextSpan(
                      text: 'Log In',
                      style: TextStyle(
                        color: const Color(0xFF01E6E9),
                        fontSize: 14.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                        height: 1.43,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.back();
                        },
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
