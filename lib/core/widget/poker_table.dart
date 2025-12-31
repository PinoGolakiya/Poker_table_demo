import 'package:flutter/material.dart';
import 'package:poker_table_demo/core/constants/app_images.dart';
import 'package:poker_table_demo/core/constants/app_strings.dart';
import 'package:poker_table_demo/core/widget/player_avatar.dart';

class PokerTable extends StatelessWidget {
  const PokerTable({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tableWidth = constraints.maxWidth;
        final tableHeight = constraints.maxHeight;

        return SizedBox(
          height: tableHeight * 0.85,
          child: Stack(
            alignment: Alignment.center,
            children: [

              /// Table
              Image.asset(
                AppImages.tableSampleImage,
                fit: BoxFit.contain,
              ),

              /// Top Center
              Positioned(
                top: tableHeight * 0.06,
                child: const PlayerWidget(
                  name: AppStrings.userNameFirst,
                  amount: '\$${AppStrings.userNameFirstPrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),
              /// Top Left
              Positioned(
                top: tableHeight * 0.17,
                left: tableWidth * 0.09,
                child: const PlayerWidget(
                  name: AppStrings.userNameSix,
                  amount: '\$${AppStrings.userNameSixPrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              /// Top Right
              Positioned(
                top: tableHeight * 0.17,
                right: tableWidth * 0.05,
                child: const PlayerWidget(
                  name: AppStrings.userNameSeven,
                  amount: '\$${AppStrings.userNameSevenPrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),
              /// Left Center
              Positioned(
                left: tableWidth * 0.08,
                child: const PlayerWidget(
                  name: AppStrings.userNameSecond,
                  amount: '\$${AppStrings.userNameSecondPrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              /// Right Center
              Positioned(
                right: tableWidth * 0.02,
                child: const PlayerWidget(
                  name: AppStrings.userNameThird,
                  amount: '\$${AppStrings.userNameThirdPrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              /// Bottom Left
              Positioned(
                bottom: tableHeight * 0.15,
                left: tableWidth * 0.20,
                child: const PlayerWidget(
                  name: AppStrings.userNameFore,
                  amount: '\$${AppStrings.userNameForePrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),

              /// Bottom Right
              Positioned(
                bottom: tableHeight * 0.15,
                right: tableWidth * 0.10,
                child: const PlayerWidget(
                  name: AppStrings.userNameFive,
                  amount: '\$${AppStrings.userNameFivePrice}',
                  avatar: AppImages.playerMaleImage,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
