import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GridBackdrop extends StatelessWidget {
  const GridBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GridPainter(), child: child);
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = AppColors.paper.withValues(alpha: 0.035)
      ..strokeWidth = 1;

    const gap = 46.0;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    final rect = Offset.zero & size;
    final glow = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.crimson.withValues(alpha: 0.1),
          Colors.transparent,
        ],
        center: const Alignment(0.85, -0.9),
        radius: 1.5,
      ).createShader(rect);
    canvas.drawRect(rect, glow);
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) => false;
}
