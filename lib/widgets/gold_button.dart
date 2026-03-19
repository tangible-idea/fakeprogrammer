import 'package:flutter/material.dart';
import '../constants/colors.dart';

class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const GoldButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: kGold,
        foregroundColor: const Color(0xFF071407),
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        elevation: 10,
        shadowColor: kGold.withAlpha(102),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.3,
        ),
      ),
      child: Text(label),
    );
  }
}
