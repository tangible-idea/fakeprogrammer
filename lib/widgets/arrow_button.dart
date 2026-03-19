import 'package:flutter/material.dart';
import '../constants/colors.dart';

class ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const ArrowButton({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: active ? kGold.withAlpha(128) : Colors.white12,
          ),
          color: active ? kGold.withAlpha(26) : Colors.transparent,
        ),
        child: Icon(
          icon,
          color: active ? kGold : Colors.white24,
          size: 32,
        ),
      ),
    );
  }
}
