import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    /// 3-second timer then navigate
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(Routes.poker);
    });
  }
}
