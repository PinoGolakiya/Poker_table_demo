import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poker_table_demo/core/constants/app_colors.dart';
import 'package:poker_table_demo/core/constants/app_images.dart';
import 'package:poker_table_demo/core/constants/app_strings.dart';
import '../controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController()); // attach controller

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          /// Background Table Image
          Positioned.fill(
            child: Image.asset(
             AppImages.tableSampleImage,
              fit: BoxFit.contain,
            ),
          ),

          /// Center App Name
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                AppStrings.appName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black.withAlpha(7),
                      blurRadius: 10,
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
