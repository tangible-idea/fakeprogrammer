import 'package:flutter/material.dart';
import '../constants/colors.dart';

class CounterRow extends StatelessWidget {
  final int count;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  const CounterRow({
    super.key,
    required this.count,
    this.onMinus,
    this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: kGold.withAlpha(102)),
        color: Colors.black.withAlpha(102),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _CtrlBtn(label: '−', onTap: onMinus),
          const SizedBox(width: 18),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, anim) => ScaleTransition(
              scale: anim,
              child: child,
            ),
            child: Text(
              '$count',
              key: ValueKey(count),
              style: const TextStyle(
                color: kGold,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 18),
          _CtrlBtn(label: '+', onTap: onPlus),
        ],
      ),
    );
  }
}

class _CtrlBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _CtrlBtn({required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: active ? kGold : kGold.withAlpha(64),
          ),
          color: Colors.transparent,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: active ? kGold : kGold.withAlpha(64),
              fontSize: 22,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}
