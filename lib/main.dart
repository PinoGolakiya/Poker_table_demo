import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poker_table_demo/core/constants/app_strings.dart';
import 'routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      getPages: AppPages.pages,
      initialRoute: Routes.splash,
    );
  }
}
