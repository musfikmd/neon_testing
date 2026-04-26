import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../controller/otp_verification_controller.dart';

class OtpVerificationScreen extends StatelessWidget {
  OtpVerificationScreen({super.key});

  final controller = Get.find<OtpVerificationController>();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 44.w,
      height: 44.h,
      textStyle: TextStyle(
        fontSize: 20.sp,
        color: Colors.white,
        fontWeight: FontWeight.w500,
        fontFamily: 'Inter',
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(4.r),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF4169E1),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Container(
            width: 1.sw,
            height: 1.sh,
            decoration: const BoxDecoration(color: Color(0xFF4169E1)),
            child: Stack(
              children: [
                // Status Bar Area
                Positioned(
                  left: 0,
                  top: 0,
                  child: Container(
                    width: 1.sw,
                    height: 44.h,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.only(left: 30.w, top: 16.h),
                    child: Text(
                      '9:41',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                ),

                // Back Button
                Positioned(
                  left: 20.w,
                  top: 56.h,
                  child: InkWell(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                ),

                // Main Content
                Positioned(
                  left: 20.w,
                  top: 286.h,
                  child: SizedBox(
                    width: 1.sw - 40.w,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'A verification code has been sent to your email',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            height: 1.43,
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // Pinput Integration
                        Pinput(
                          length: 6,
                          controller: controller.otpController,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: defaultPinTheme.copyDecorationWith(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          submittedPinTheme: defaultPinTheme,
                          separatorBuilder: (index) => SizedBox(width: 12.w),
                          mainAxisAlignment: MainAxisAlignment.center,
                        ),

                        SizedBox(height: 48.h),

                        // Submit Button
                        Obx(
                          () => InkWell(
                            onTap: controller.isLoading.value
                                ? null
                                : controller.verifyOtp,
                            child: Container(
                              width: double.infinity,
                              height: 48.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(40.r),
                              ),
                              child: Center(
                                child: controller.isLoading.value
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          color: Color(0xFF4169E1),
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text(
                                        'Submit',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: const Color(0xFF22242D),
                                          fontSize: 18.sp,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w500,
                                          height: 1.56,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 16.h),

                        // Resend Code
                        InkWell(
                          onTap: () => controller.resendOtp(),
                          child: Text(
                            'Resend Code',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFF01E6E9),
                              fontSize: 14.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              height: 1.43,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Indicator
                Positioned(
                  left: 0,
                  bottom: 0,
                  child: Container(
                    width: 1.sw,
                    height: 34.h,
                    padding: EdgeInsets.only(top: 13.h),
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: 134.w,
                      height: 5.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3.r),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
