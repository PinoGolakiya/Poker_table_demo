import 'package:flutter/material.dart';
import 'package:poker_table_demo/core/constants/app_images.dart';

class TableBackground extends StatelessWidget {
  final double width;

  const TableBackground({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppImages.tableCleanImage,
      width: width,
      fit: BoxFit.contain,
    );
  }
}
