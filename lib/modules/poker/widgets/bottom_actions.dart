import 'package:flutter/material.dart';
import 'package:poker_table_demo/core/constants/app_strings.dart';

Widget bottomActions({
  required double sliderValue,
  required Function(double) onSliderChanged,
  required VoidCallback onRaiseTap,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      /// Raise Slider
      Slider(
        value: sliderValue,
        min: 0.0,
        max: 1.0,
        onChanged: onSliderChanged,
      ),

      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _actionButton(AppStrings.fold, Colors.red),
          const SizedBox(width: 12),
          _actionButton(AppStrings.call, Colors.blue),
          const SizedBox(width: 12),

          /// Raise Button
          GestureDetector(
            onTap: onRaiseTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 24,
              ),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10),
              ),
              child:  Text(
                AppStrings.raise.toUpperCase(),
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

Widget _actionButton(String text, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      text,
      style: const TextStyle(color: Colors.white),
    ),
  );
}
