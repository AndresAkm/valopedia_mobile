import 'package:flutter/material.dart';

import '../../models/board.dart';

Color colorFromHex(String hex, {Color fallback = Colors.white}) {
  var value = hex.trim();
  if (value.startsWith('#')) value = value.substring(1);
  if (value.length == 3) {
    value = value.split('').map((char) => '$char$char').join();
  }
  if (value.length == 6) value = 'ff$value';
  final parsed = int.tryParse(value, radix: 16);
  if (parsed == null) return fallback;
  return Color(parsed);
}

class MarkerGlyph extends StatelessWidget {
  const MarkerGlyph({
    super.key,
    required this.type,
    required this.color,
    this.size = 24,
  });

  final MarkerType type;
  final String color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MarkerPainter(type: type, color: colorFromHex(color)),
      ),
    );
  }
}

class _MarkerPainter extends CustomPainter {
  const _MarkerPainter({required this.type, required this.color});

  final MarkerType type;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final y = size.height / 2;
    final r = size.shortestSide / 2;
    final k = r / 24;

    final fill = Paint()
      ..style = PaintingStyle.fill
      ..color = color;
    final dark = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = const Color(0xFF0C0E11);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;

    switch (type) {
      case MarkerType.spike:
        final path = Path()
          ..moveTo(x, y - r * 0.55)
          ..lineTo(x + r * 0.55, y)
          ..lineTo(x, y + r * 0.55)
          ..lineTo(x - r * 0.55, y)
          ..close();
        canvas.drawPath(path, fill);
        return;

      case MarkerType.caution:
        final triangle = Path()
          ..moveTo(x, y - 21 * k)
          ..lineTo(x + 21 * k, y + 15 * k)
          ..lineTo(x - 21 * k, y + 15 * k)
          ..close();
        canvas.drawPath(triangle, fill);
        canvas.drawPath(triangle, dark..strokeWidth = 2 * k);
        final white = Paint()..color = Colors.white;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(x, y - 1 * k),
              width: 8 * k,
              height: 14 * k,
            ),
            Radius.circular(2 * k),
          ),
          white,
        );
        canvas.drawCircle(Offset(x, y + 11 * k), 4 * k, white);
        return;

      case MarkerType.watching:
        final eye = Path()
          ..moveTo(x - 19 * k, y)
          ..cubicTo(
            x - 19 * k,
            y - 13 * k,
            x + 19 * k,
            y - 13 * k,
            x + 19 * k,
            y,
          )
          ..cubicTo(
            x + 19 * k,
            y + 13 * k,
            x - 19 * k,
            y + 13 * k,
            x - 19 * k,
            y,
          )
          ..close();
        canvas.drawPath(eye, line..strokeWidth = 5 * k);
        canvas.drawCircle(Offset(x, y), 7 * k, fill);
        return;

      case MarkerType.support:
        canvas.drawLine(
          Offset(x - 10 * k, y - 20 * k),
          Offset(x - 10 * k, y + 20 * k),
          line..strokeWidth = 5 * k,
        );
        final flag = Path()
          ..moveTo(x - 10 * k, y - 18 * k)
          ..lineTo(x + 18 * k, y - 8 * k)
          ..lineTo(x - 10 * k, y + 2 * k)
          ..close();
        canvas.drawPath(flag, fill);
        return;

      case MarkerType.dead:
        final len = 13 * k;
        final cross = Path()
          ..moveTo(x - len, y - len)
          ..lineTo(x + len, y + len)
          ..moveTo(x + len, y - len)
          ..lineTo(x - len, y + len);
        canvas.drawPath(cross, dark..strokeWidth = 10 * k);
        canvas.drawPath(cross, line..strokeWidth = 5.5 * k);
        return;

      case MarkerType.anchor:
        canvas.drawCircle(Offset(x, y - 15 * k), 4 * k, line..strokeWidth = 4.5 * k);
        canvas.drawLine(
          Offset(x, y - 11 * k),
          Offset(x, y + 16 * k),
          line,
        );
        canvas.drawLine(
          Offset(x - 9 * k, y - 7 * k),
          Offset(x + 9 * k, y - 7 * k),
          line,
        );
        final fluke = Path()
          ..moveTo(x - 13 * k, y + 5 * k)
          ..cubicTo(
            x - 13 * k,
            y + 14 * k,
            x - 7 * k,
            y + 18 * k,
            x,
            y + 18 * k,
          )
          ..cubicTo(
            x + 7 * k,
            y + 18 * k,
            x + 13 * k,
            y + 14 * k,
            x + 13 * k,
            y + 5 * k,
          );
        canvas.drawPath(fluke, line);
        final leftTip = Path()
          ..moveTo(x - 17 * k, y + 8 * k)
          ..lineTo(x - 13 * k, y + 5 * k)
          ..lineTo(x - 10 * k, y + 9 * k);
        canvas.drawPath(leftTip, line);
        final rightTip = Path()
          ..moveTo(x + 17 * k, y + 8 * k)
          ..lineTo(x + 13 * k, y + 5 * k)
          ..lineTo(x + 10 * k, y + 9 * k);
        canvas.drawPath(rightTip, line);
        return;

      case MarkerType.mark:
        canvas.drawCircle(Offset(x, y), 18 * k, line..strokeWidth = 5 * k);
        final hand = Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..color = color
          ..strokeWidth = 4.5 * k;
        canvas.drawLine(Offset(x, y), Offset(x, y - 11 * k), hand);
        canvas.drawLine(Offset(x, y), Offset(x + 9 * k, y), hand);
        return;
    }
  }

  @override
  bool shouldRepaint(_MarkerPainter oldDelegate) =>
      oldDelegate.type != type || oldDelegate.color != color;
}
