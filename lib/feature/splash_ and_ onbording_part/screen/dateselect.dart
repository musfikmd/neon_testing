import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controller/date_controller.dart';
import '../../auth_part/screen/signin_Screen.dart';
import '../../auth_part/screen/signup_Screen.dart';
import '../../auth_part/screen/contact.dart';

class DateSelect extends StatelessWidget {
  DateSelect({super.key});

  final controller = Get.put(DateController());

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

                // Main Content (Date Selection)
                Positioned(
                  left: 20.w,
                  top: 328.h,
                  child: SizedBox(
                    width: 335.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Select a Date',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            height: 1.27,
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Date Picker Field
                        InkWell(
                          onTap: () => _showCustomCalendar(context),
                          child: Container(
                            width: 335.w,
                            height: 48.h,
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.10),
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
                                    Icons.calendar_today,
                                    size: 16.sp,
                                    color: const Color(0xFF4169E1),
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Obx(
                                  () => Text(
                                    controller.dateText.value,
                                    style: TextStyle(
                                      color: const Color(0xFFF8F9FB),
                                      fontSize: 14.sp,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                      height: 1.43,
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showCustomCalendar(BuildContext context) {
    Get.bottomSheet(
      Container(
        height: 420.h,
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 16.h,
          bottom: 30.h,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF4169E1),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
        ),
        child: Column(
          children: [
            // Calendar Header
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: controller.previousMonth,
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  Text(
                    DateFormat(
                      'MMM yyyy',
                    ).format(controller.displayedMonth.value),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  IconButton(
                    onPressed: controller.nextMonth,
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),

            // Weekdays
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT']
                  .map(
                    (day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: TextStyle(
                            color: const Color(0xFFF8F9FB),
                            fontSize: 12.sp,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 16.h),

            // Calendar Grid
            Expanded(
              child: Obx(() {
                final days = controller.getDaysInMonth(
                  controller.displayedMonth.value,
                );
                final offset = controller.getFirstDayOffset(
                  controller.displayedMonth.value,
                );

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemCount: days.length + offset,
                  itemBuilder: (context, index) {
                    if (index < offset) return const SizedBox();

                    final date = days[index - offset];

                    return Obx(() {
                      final isSelected = controller.selectedDate.value != null &&
                          controller.selectedDate.value!.day == date.day &&
                          controller.selectedDate.value!.month == date.month &&
                          controller.selectedDate.value!.year == date.year;

                      return GestureDetector(
                        onTap: () => controller.selectDate(date),
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Center(
                            child: Text(
                              date.day.toString(),
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFF22242D)
                                    : Colors.white,
                                fontSize: 16.sp,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      );
                    });
                  },
                );
              }),
            ),

            // Confirm Button
            SizedBox(height: 12.h),
            InkWell(
              onTap: controller.confirmSelection,
              child: Container(
                width: double.infinity,
                height: 48.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Center(
                  child: Text(
                    'Confirm',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF22242D),
                      fontSize: 18.sp,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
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
