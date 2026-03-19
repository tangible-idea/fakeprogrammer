import 'package:flutter/material.dart';

class FeltTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withAlpha(5)
      ..strokeWidth = 0.6;
    const spacing = 5.0;
    final diag = size.width + size.height;
    for (double d = 0; d < diag; d += spacing) {
      canvas.drawLine(Offset(d, 0), Offset(0, d), paint);
    }
    for (double d = 0; d < diag; d += spacing) {
      canvas.drawLine(Offset(size.width - d, 0), Offset(size.width, d), paint);
    }
  }

  @override
  bool shouldRepaint(FeltTexturePainter old) => false;
}
