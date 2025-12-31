import 'package:flutter/material.dart';
import 'package:poker_table_demo/core/constants/app_colors.dart';

class PlayerWidget extends StatelessWidget {
  final String name;
  final String amount;
  final String avatar;

  const PlayerWidget({
    super.key,
    required this.name,
    required this.amount,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [

        /// Avatar
        CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage(avatar),
        ),

        const SizedBox(width: 6),

        /// Name & Cash (Rounded Horizontal)
        Container(
          padding: const EdgeInsets.only(top: 6,bottom: 6, left: 10,right: 20),
          decoration: BoxDecoration(
            color: Colors.black.withAlpha(20),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade700),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                amount,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
