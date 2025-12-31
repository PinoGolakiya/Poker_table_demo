import 'package:flutter/material.dart';
import '../core/widget/poker_table.dart';

class PokerTableScreen extends StatelessWidget {
  const PokerTableScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: PokerTable(
        ),
      ),
    );
  }
}
