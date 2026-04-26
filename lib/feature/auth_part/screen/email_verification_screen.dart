import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/email_verification_controller.dart';

class EmailVerificationScreen extends StatelessWidget {
  EmailVerificationScreen({super.key});

  final controller = Get.find<EmailVerificationController>();

  @override
  Widget build(BuildContext context) {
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
                // Top Status Bar Area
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

                // Back Button Area
                Positioned(
                  left: 20.w,
                  top: 56.h,
                  child: InkWell(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 24.w,
                      height: 24.h,
                      alignment: Alignment.center,
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                    ),
                  ),
                ),

                // Main Content
                Positioned(
                  left: 20.w,
                  top: 324.h,
                  child: SizedBox(
                    width: 1.sw - 40.w,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Email Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Email',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(horizontal: 12.w),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.4),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: TextField(
                                controller: controller.emailController,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontFamily: 'Inter',
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Enter your email',
                                  hintStyle: TextStyle(
                                    color: const Color(0xFF98A1B2),
                                    fontSize: 14.sp,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        SizedBox(height: 48.h),

                        // Button Section
                        Obx(() => InkWell(
                          onTap: controller.isLoading.value 
                              ? null 
                              : controller.sendVerificationCode,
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
                                      'Get Verification Code',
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
                        )),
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
