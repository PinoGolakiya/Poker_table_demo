import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poker_table_demo/core/constants/app_images.dart';
import 'package:poker_table_demo/core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../controller/poker_controller.dart';
import '../widgets/player_widget.dart';
import '../widgets/table_background.dart';
import '../widgets/bottom_actions.dart';

class PokerScreen extends StatelessWidget {
  const PokerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(PokerController());

    final width = Responsive.w(context);
    final height = Responsive.h(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (_, constraints) {
          return Stack(
            children: [
              /// Center Poker Table
              Center(
                child: TableBackground(width: width * 0.90),
              ),

              /// Players Layout
              Positioned(
                top: height * 0.09,
                left: width * 0.40,
                child: const PlayerWidget(
                  name: AppStrings.userNameFirst,
                  balance: AppStrings.userNameFirstPrice,
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              Positioned(
                right: width * 0.06,
                top: height * 0.25,
                child: const PlayerWidget(
                  name: AppStrings.userNameSecond,
                  balance: AppStrings.userNameSecondPrice,
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              Positioned(
                right: width * 0.10,
                top: height * 0.55,
                child: const PlayerWidget(
                  name: AppStrings.userNameThird,
                  balance: AppStrings.userNameThirdPrice,
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              Positioned(
                bottom: height * 0.12,
                left: width * 0.25,
                child: const PlayerWidget(
                  name: AppStrings.userNameFore,
                  balance: AppStrings.userNameForePrice,
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              Positioned(
                bottom: height * 0.11,
                right: width * 0.25,
                child: const PlayerWidget(
                  name: AppStrings.userNameFive,
                  balance: AppStrings.userNameFivePrice,
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              /// Bottom Action Buttons & Slider
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Obx(() {
                  return bottomActions(
                    sliderValue: c.sliderValue.value,
                    onSliderChanged: c.onSliderUpdate,
                    onRaiseTap: () {
                      Get.snackbar(
                        AppStrings.raise,
                        "${AppStrings.playerRaised}${(c.sliderValue.value * 1000).round()}",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}
