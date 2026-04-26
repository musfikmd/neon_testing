import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../home/screen/details.dart';

class PremiumUserPage extends StatelessWidget {
  const PremiumUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for premium user view
    final List<Map<String, String>> premiumEvents = [
      {
        'title': 'Glastonbury Festival',
        'location': 'Daytona Beach',
        'date': '12/12/2024',
        'tag': 'Event',
      },
      {
        'title': 'Tomorrowland 2024',
        'location': 'Boom, Belgium',
        'date': '19/07/2024',
        'tag': 'Music',
      },
      {
        'title': 'Coachella Valley',
        'location': 'Indio, California',
        'date': '12/04/2024',
        'tag': 'Event',
      },
      {
        'title': 'Burning Man',
        'location': 'Black Rock City',
        'date': '25/08/2024',
        'tag': 'Music',
      },
      {
        'title': 'Lollapalooza',
        'location': 'Grant Park, Chicago',
        'date': '01/08/2024',
        'tag': 'Event',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF4169E1),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            height: 180.h,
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
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
                    ),
                    SizedBox(width: 24.w),
                    Text(
                      'Premium Events',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Event List Section
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
              itemCount: premiumEvents.length,
              itemBuilder: (context, index) {
                final event = premiumEvents[index];
                return _buildPremiumEventCard(
                  title: event['title']!,
                  location: event['location']!,
                  date: event['date']!,
                  tag: event['tag']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumEventCard({
    required String title,
    required String location,
    required String date,
    required String tag,
  }) {
    return GestureDetector(
      onTap: () => Get.to(() => EventDetailsView(
            title: title,
            location: location,
            date: date,
            tag: tag,
          )),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        width: 335.w,
        height: 116.h,
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: const Color(0x33F1F2F6), width: 1.w),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image
            Container(
              width: 72.w,
              height: 72.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                image: const DecorationImage(
                  image: NetworkImage("https://placehold.co/72x72"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 15.w),
            // Details
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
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
                            height: 1.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.20),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Text(
                          tag,
                          style: TextStyle(
                            color: const Color(0xFF01E6E9),
                            fontSize: 14.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Location
                      Row(
                        children: [
                          Icon(Icons.location_on, color: const Color(0xFFDFDFDF), size: 16.sp),
                          SizedBox(width: 4.w),
                          Text(
                            location,
                            style: TextStyle(
                              color: const Color(0xFFDFDFDF),
                              fontSize: 12.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                      // Date
                      Row(
                        children: [
                          Icon(Icons.calendar_today, color: const Color(0xFFDFDFDF), size: 14.sp),
                          SizedBox(width: 4.w),
                          Text(
                            date,
                            style: TextStyle(
                              color: const Color(0xFFDFDFDF),
                              fontSize: 12.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              height: 1.5,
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
      ),
    );
  }
}
