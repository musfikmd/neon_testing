import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';

import '../../auth_part/screen/signin_Screen.dart';
import '../../auth_part/screen/signup_Screen.dart';
import '../../auth_part/screen/contact.dart';

class HomeFlow extends StatelessWidget {
  HomeFlow({super.key});

  final controller = Get.put(HomeController());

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
                // Top Right Menu Icon
                Positioned(
                  right: 10.w,
                  top: 40.h,
                  child: Theme(
                    data: Theme.of(
                      context,
                    ).copyWith(cardColor: const Color(0x1AFFFFFF)),
                    child: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'login') {
                          Get.to(() => SigninScreen());
                        } else if (value == 'register') {
                          Get.to(() => SignupScreen());
                        } else if (value == 'contact') {
                          Get.to(() => const ContactPage());
                        }
                      },
                      icon: Icon(Icons.menu, color: Colors.white, size: 24.sp),
                      offset: Offset(0, 40.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      color: const Color(0x1AFFFFFF),
                      itemBuilder: (context) => [
                        _buildPopupItem(
                          'login',
                          Icons.person_outline,
                          'SIGNIN',
                        ),
                        _buildPopupItem(
                          'register',
                          Icons.person_add_alt_1_outlined,
                          'REGISTER',
                        ),
                        _buildPopupItem(
                          'contact',
                          Icons.mail_outline,
                          'CONTACT',
                        ),
                      ],
                    ),
                  ),
                ),

                // Logo and Brand Name
                Positioned(
                  left: 0,
                  right: 0,
                  top: 116.h,
                  child: Column(
                    children: [
                      Container(
                        width: 80.w,
                        height: 80.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF01E6E9),
                            width: 2.w,
                          ),
                          image: const DecorationImage(
                            image: NetworkImage("https://placehold.co/80x80"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        'Neon Rover',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: const Color(0xFF01E6E9),
                          fontSize: 36.sp,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          height: 1.22,
                          letterSpacing: -0.72,
                        ),
                      ),
                    ],
                  ),
                ),

                // Main Content (Zip Code Input)
                Positioned(
                  left: 20.w,
                  top: 328.h,
                  child: SizedBox(
                    width: 335.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Enter Your Zip Code',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            height: 1.27,
                          ),
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          width: 275.w,
                          child: Text(
                            'Discover live music and other events in your area!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFFE8E8E8),
                              fontSize: 14.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              height: 1.43,
                            ),
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // Custom Zip Code Field
                        Container(
                          width: 335.w,
                          height: 48.h,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFFF8F9FB),
                              width: 1.w,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 32.w,
                                height: 32.w,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFBFCFC),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.search,
                                  size: 16.sp,
                                  color: const Color(0xFF4169E1),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: TextField(
                                  controller: controller.zipCodeController,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontFamily: 'Inter',
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Zip Code',
                                    hintStyle: TextStyle(
                                      color: const Color(0xFFF8F9FB),
                                      fontSize: 14.sp,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                    ),
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Button
                Positioned(
                  left: 20.w,
                  top: 688.h,
                  child: InkWell(
                    onTap: controller.onNext,
                    child: Container(
                      width: 335.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Center(
                        child: Text(
                          'Next',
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  PopupMenuItem<String> _buildPopupItem(
    String value,
    IconData icon,
    String text,
  ) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF01E6E9), size: 20.sp),
          SizedBox(width: 12.w),
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
