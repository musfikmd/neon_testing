import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../splash_ and_ onbording_part/controller/distance_controller.dart';
import '../../auth_part/screen/signin_Screen.dart';
import '../../auth_part/screen/signup_Screen.dart';
import '../../auth_part/screen/contact.dart';

class HomeFlow2 extends StatelessWidget {
  HomeFlow2({super.key});

  final controller = Get.put(DistanceController());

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
                  right: 20.w,
                  top: 40.h,
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      cardColor: const Color(0x1AFFFFFF),
                    ),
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

                // Main Content (Distance Selection)
                Positioned(
                  left: 20.w,
                  top: 328.h,
                  child: SizedBox(
                    width: 335.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Choose Your Distance',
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
                          width: 307.w,
                          child: Text(
                            'Discover live music nearby, explore events, and connect with local venues!',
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

                        // Distance Range Label
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Distance Range',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              height: 1.56,
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),

                        // Custom Slider
                        Obx(() => SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 8.h,
                            activeTrackColor: const Color(0xFF90ACFF),
                            inactiveTrackColor: const Color(0xFFF2F3F6),
                            thumbColor: Colors.white,
                            overlayColor: const Color(0xFF90ACFF).withValues(alpha: 0.2),
                            thumbShape: RoundSliderThumbShape(
                              enabledThumbRadius: 8.r,
                              elevation: 0,
                              pressedElevation: 0,
                            ),
                            trackShape: const RoundedRectSliderTrackShape(),
                          ),
                          child: Container(
                            width: 335.w,
                            height: 16.h,
                            child: Slider(
                              value: controller.distance.value,
                              min: 0,
                              max: 5,
                              onChanged: (val) => controller.setDistance(val),
                            ),
                          ),
                        )),
                        
                        SizedBox(height: 12.h),

                        // Distance Labels
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            '0 miles',
                            '2 miles',
                            '3 miles',
                            '4 miles',
                            '5 miles'
                          ].map((text) => Text(
                            text,
                            style: TextStyle(
                              color: const Color(0xFFF8F9FB),
                              fontSize: 14.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              height: 1.43,
                            ),
                          )).toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Button
                Positioned(
                  left: 20.w,
                  top: 680.h,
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

                // Bottom Home Indicator
                Positioned(
                  left: 0,
                  bottom: 0,
                  child: Container(
                    width: 1.sw,
                    height: 34.h,
                    alignment: Alignment.topCenter,
                    padding: EdgeInsets.only(top: 13.h),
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
