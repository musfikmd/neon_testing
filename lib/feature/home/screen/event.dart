import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/event_controller.dart';
import 'venue.dart';
import 'details.dart';

class EventListView extends StatelessWidget {
  EventListView({super.key});

  final controller = Get.put(EventController());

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
                    SizedBox(height: 12.h),
                    // App Bar Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Icon(Icons.arrow_back, color: const Color(0xFF22242D), size: 24.sp),
                              ),
                              SizedBox(width: 24.w),
                              Expanded(
                                child: Text(
                                  'Event List',
                                  style: TextStyle(
                                    color: const Color(0xFF22242D),
                                    fontSize: 24.sp,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Custom Toggle Switch
                        GestureDetector(
                          onTap: () => Get.to(() => const VenueListView()),
                          child: Container(
                            width: 34.w,
                            height: 18.h,
                            decoration: BoxDecoration(
                              color: const Color(0xFF003FFF),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 3.w,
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
                    // List View and Filter Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'List View',
                          style: TextStyle(
                            color: const Color(0xFF22242D),
                            fontSize: 20.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        // Filter Popup Menu
                        PopupMenuButton<String>(
                          onSelected: controller.setFilter,
                          offset: Offset(0, 50.h),
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          color: Colors.white,
                          itemBuilder: (context) => [
                            _buildPopupItem('Events'),
                            _buildPopupItem('Music'),
                          ],
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'Filter',
                                  style: TextStyle(
                                    color: const Color(0xFF22242D),
                                    fontSize: 14.sp,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(Icons.tune, color: const Color(0xFF22242D), size: 16.sp),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ),

          // Event List Items
          Expanded(
            child: Obx(() {
              final events = controller.filteredEvents;
              return ListView.builder(
                padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 20.h),
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final event = events[index];
                  return _buildEventCard(
                    title: event['title']!,
                    location: event['location']!,
                    date: event['date']!,
                    tag: event['tag']!,
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _buildPopupItem(String value) {
    return PopupMenuItem<String>(
      value: value,
      child: Obx(() {
        final isSelected = controller.selectedFilter.value == value;
        return Center(
          child: Text(
            value,
            style: TextStyle(
              color: isSelected ? const Color(0xFF01E6E9) : const Color(0xFF22242D),
              fontSize: 14.sp,
              fontFamily: 'Inter',
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        );
      }),
    );
  }

  Widget _buildEventCard({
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
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                image: const DecorationImage(
                  image: NetworkImage("https://placehold.co/100x100"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 12.w),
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
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        tag,
                        style: TextStyle(
                          color: const Color(0xFF01E6E9),
                          fontSize: 16.sp,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          height: 1.5,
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
                  SizedBox(height: 8.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
