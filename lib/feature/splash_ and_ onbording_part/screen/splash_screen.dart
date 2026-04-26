import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:neon_testing/feature/splash_%20and_%20onbording_part/controller/splash_controller.dart';
import 'package:neon_testing/core/utility/imagePath.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController _controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4169E1),
      body: Container(
        width: 1.sw,
        height: 1.sh,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(color: Color(0xFF4169E1)),
        child: Stack(
          children: [
            // Status Bar Area Simulation (as per user design)
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                width: 375.w,
                height: 44.h,
                clipBehavior: Clip.antiAlias,
                decoration: const ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(150),
                      bottomRight: Radius.circular(150),
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: SizedBox(
                        width: 375.w,
                        height: 44.h,
                        child: Stack(
                          children: [
                            Positioned(
                              left: 30.w,
                              top: 16.h,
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
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Logo Area
            Center(
              child: Container(
                width: 160.w,
                height: 160.w,
                decoration: ShapeDecoration(
                  image: const DecorationImage(
                    image: AssetImage(ImagePath.logo), // Using the logo from project constants
                    fit: BoxFit.cover,
                  ),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      width: 6,
                      color: Color(0xFF01E6E9),
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                // Fallback to placeholder if asset is missing (optional, but good for safety)
                child: Image.asset(
                  ImagePath.logo,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        shape: BoxShape.circle,
                        image: const DecorationImage(
                          image: NetworkImage("https://placehold.co/160x160"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
