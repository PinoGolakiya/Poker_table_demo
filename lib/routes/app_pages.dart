import 'package:get/get.dart';
import 'package:poker_table_demo/core/constants/app_strings.dart';

import '../modules/poker/view/poker_screen.dart';
import '../modules/splash/view/splash_screen.dart';

class Routes {
  static const splash = AppStrings.splashRoute;
  static const poker = AppStrings.pokerRoute;
}

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: Routes.poker,
      page: () => const PokerScreen(),
    ),
  ];
}
