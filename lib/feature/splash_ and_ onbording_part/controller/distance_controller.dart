import 'package:get/get.dart';

class DistanceController extends GetxController {
  var distance = 2.5.obs; // Initial value matching the 167/335 width in Figma

  void setDistance(double value) {
    distance.value = value;
  }

  void onNext() {
    // Navigate to next flow screen (Date selection)
    Get.toNamed('/DateSelect');
  }
}
