import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../widget/premiumplan.dart';

class DateController extends GetxController {
  var selectedDate = Rxn<DateTime>();
  var dateText = 'Select date'.obs;

  // Custom Calendar state
  var displayedMonth = DateTime.now().obs;

  void nextMonth() {
    displayedMonth.value = DateTime(
      displayedMonth.value.year,
      displayedMonth.value.month + 1,
    );
  }

  void previousMonth() {
    displayedMonth.value = DateTime(
      displayedMonth.value.year,
      displayedMonth.value.month - 1,
    );
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void confirmSelection() {
    if (selectedDate.value != null) {
      dateText.value = DateFormat('MMMM d, yyyy').format(selectedDate.value!);
      Get.back(); // Close bottom sheet
    }
  }

  void onNext() {
    if (selectedDate.value == null) {
      Get.snackbar(
        'Error',
        'Please select a date',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    // Navigate to Premium Plan View
    Get.to(() => const PremiumPlanPage());
  }

  List<DateTime> getDaysInMonth(DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0);
    final days = <DateTime>[];
    for (var i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(month.year, month.month, i));
    }
    return days;
  }

  int getFirstDayOffset(DateTime month) {
    return DateTime(month.year, month.month, 1).weekday % 7;
  }
}
