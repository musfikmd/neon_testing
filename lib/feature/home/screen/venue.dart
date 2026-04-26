import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'event.dart';

class VenueListView extends StatelessWidget {
  const VenueListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4169E1),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32.r),
                bottomRight: Radius.circular(32.r),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status Bar Time
                    SizedBox(height: 12.h),
                    // App Bar Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => Get.back(),
                              child: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
                            ),
                            SizedBox(width: 24.w),
                            Text(
                              'Venue List',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24.sp,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        // Custom Toggle Switch (Right state)
                        GestureDetector(
                          onTap: () => Get.off(() => EventListView()),
                          child: Container(
                            width: 34.w,
                            height: 18.h,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  right: 2.w,
                                  top: 2.h,
                                  child: Container(
                                    width: 14.w,
                                    height: 14.w,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 48.h),
                    // Map View and Filter Row (placeholder/simplified as per figma)
                    Text(
                      'Map View',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ),

          // Content Section
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 20.h),
              child: Column(
                children: [
                  // Map Container
                  Stack(
                    children: [
                      Container(
                        width: 335.w,
                        height: 320.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          image: const DecorationImage(
                            image: NetworkImage("https://placehold.co/335x320"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Example Map Pin/Marker
                      Positioned(
                        left: 113.w,
                        top: 200.h,
                        child: Container(
                          width: 20.w,
                          height: 20.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFF01E6E9),
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFD9E3FF), width: 3.w),
                          ),
                        ),
                      ),
                      // Example Popup Card
                      Positioned(
                        left: 45.w,
                        top: 140.h,
                        child: _buildMapPopup(),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  // Venue List Items
                  _buildVenueCard(
                    title: 'Glastonbury Festival',
                    location: 'Daytona Beach',
                    date: '12/12/2024',
                    tag: 'Event',
                  ),
                  _buildVenueCard(
                    title: 'Tomorrowland',
                    location: 'Boom, Belgium',
                    date: '15/07/2024',
                    tag: 'Music',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPopup() {
    return Container(
      width: 285.w,
      height: 62.h,
      decoration: BoxDecoration(
        color: const Color(0xFF4169E1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            width: 62.w,
            height: 62.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                bottomLeft: Radius.circular(8.r),
              ),
              image: const DecorationImage(
                image: NetworkImage("https://placehold.co/62x62"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Glastonbury Festival',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.location_on, color: const Color(0xFFDFDFDF), size: 12.sp),
                    SizedBox(width: 4.w),
                    Text(
                      'Daytona Beach',
                      style: TextStyle(
                        color: const Color(0xFFDFDFDF),
                        fontSize: 10.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(Icons.calendar_today, color: const Color(0xFFDFDFDF), size: 12.sp),
                    SizedBox(width: 4.w),
                    Text(
                      '12/12/2024',
                      style: TextStyle(
                        color: const Color(0xFFDFDFDF),
                        fontSize: 10.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVenueCard({
    required String title,
    required String location,
    required String date,
    required String tag,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0x33F1F2F6), width: 1.w),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 72.w,
            height: 72.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              image: const DecorationImage(
                image: NetworkImage("https://placehold.co/72x72"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      tag,
                      style: TextStyle(
                        color: const Color(0xFF01E6E9),
                        fontSize: 14.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined, color: const Color(0xFFDFDFDF), size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          location,
                          style: TextStyle(
                            color: const Color(0xFFDFDFDF),
                            fontSize: 12.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, color: const Color(0xFFDFDFDF), size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          date,
                          style: TextStyle(
                            color: const Color(0xFFDFDFDF),
                            fontSize: 12.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
