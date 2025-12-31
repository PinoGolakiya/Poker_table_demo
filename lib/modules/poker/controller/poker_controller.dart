import 'package:get/get.dart';

class PokerController extends GetxController {
  RxDouble sliderValue = 0.25.obs;

  void onSliderUpdate(double v) {
    sliderValue.value = v;
  }
}
