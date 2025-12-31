import 'package:flutter/material.dart';

class PlayerWidget extends StatelessWidget {
  final String name;
  final String balance;
  final String avatar;
  final double size;

  const PlayerWidget({
    super.key,
    required this.name,
    required this.balance,
    required this.avatar,
    this.size = 26,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: size,
          backgroundImage: AssetImage(avatar),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black.withAlpha(55),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            "$name  \$${balance}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
