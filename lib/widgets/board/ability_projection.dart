import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/ability_shapes.dart';
import '../../models/board.dart';
import 'board_glyphs.dart';

class AbilityProjection extends StatelessWidget {
  const AbilityProjection({
    super.key,
    required this.token,
    required this.config,
    required this.geometry,
    required this.boxSide,
    required this.selected,
  });

  final BoardToken token;
  final AbilityShapeConfig config;
  final AbilityGeometry geometry;
  final double boxSide;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: boxSide,
      height: boxSide,
      child: CustomPaint(
        painter: _AbilityPainter(
          token: token,
          config: config,
          geometry: geometry,
          boxSide: boxSide,
          selected: selected,
        ),
      ),
    );
  }
}

const Color _nodeFill = Color(0xFF0C0E11);
const Color _selectColor = Color(0xFFB98B4E);

class _AbilityPainter extends CustomPainter {
  const _AbilityPainter({
    required this.token,
    required this.config,
    required this.geometry,
    required this.boxSide,
    required this.selected,
  });

  final BoardToken token;
  final AbilityShapeConfig config;
  final AbilityGeometry geometry;
  final double boxSide;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final color = colorFromHex(token.color);
    final rotation = token.rotation * math.pi / 180;
    final outlineWidth = math.max(geometry.boundingRadius * 0.02, 1.4);
    final letter = token.abilitySlot ?? '?';

    switch (config.shape) {
      case TacticalShapeType.smoke:
      case TacticalShapeType.zone:
        final dashed = config.shape == TacticalShapeType.zone;
        final circle = Path()
          ..addOval(
            Rect.fromCircle(center: center, radius: geometry.radius),
          );
        canvas.drawPath(
          circle,
          Paint()
            ..color = color.withValues(alpha: dashed ? 0.14 : 0.3)
            ..style = PaintingStyle.fill,
        );
        final stroke = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(geometry.radius * 0.03, 1.6);
        if (dashed) {
          canvas.drawPath(
            _dashPath(
              circle,
              geometry.radius * 0.13,
              geometry.radius * 0.1,
            ),
            stroke,
          );
        } else {
          canvas.drawPath(circle, stroke);
        }
        _node(canvas, center, geometry.iconRadius, letter, color);
        break;
      case TacticalShapeType.wall:
        canvas.save();
        canvas.translate(center.dx, center.dy);
        canvas.rotate(rotation);
        final rect = Rect.fromCenter(
          center: Offset.zero,
          width: geometry.length,
          height: geometry.thickness,
        );
        canvas.drawRect(
          rect,
          Paint()
            ..color = color.withValues(alpha: 0.34)
            ..style = PaintingStyle.fill,
        );
        canvas.drawRect(
          rect,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(geometry.thickness * 0.12, 1.5),
        );
        _node(canvas, Offset.zero, geometry.iconRadius, letter, color);
        canvas.restore();
        break;
      case TacticalShapeType.cone:
        canvas.save();
        canvas.translate(center.dx, center.dy);
        canvas.rotate(rotation);
        final sector = _sectorPath(geometry.length, geometry.angleDeg);
        canvas.drawPath(
          sector,
          Paint()
            ..color = color.withValues(alpha: 0.22)
            ..style = PaintingStyle.fill,
        );
        canvas.drawPath(
          sector,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(geometry.length * 0.012, 1.5)
            ..strokeJoin = StrokeJoin.round,
        );
        _node(
          canvas,
          Offset(geometry.length * 0.55, 0),
          geometry.iconRadius,
          letter,
          color,
        );
        canvas.restore();
        break;
      case TacticalShapeType.marker:
        if (geometry.ring > 0) {
          final ring = Path()
            ..addOval(
              Rect.fromCircle(center: center, radius: geometry.ring),
            );
          canvas.drawPath(
            ring,
            Paint()
              ..color = color.withValues(alpha: 0.06)
              ..style = PaintingStyle.fill,
          );
          canvas.drawPath(
            _dashPath(ring, geometry.ring * 0.08, geometry.ring * 0.07),
            Paint()
              ..color = color.withValues(alpha: 0.75)
              ..style = PaintingStyle.stroke
              ..strokeWidth = math.max(geometry.ring * 0.015, 1),
          );
        }
        _node(canvas, center, geometry.iconRadius, letter, color);
        break;
    }

    if (selected) {
      final outline = Path()
        ..addOval(
          Rect.fromCircle(
            center: center,
            radius: geometry.boundingRadius + 3,
          ),
        );
      canvas.drawPath(
        _dashPath(
          outline,
          math.max(geometry.boundingRadius * 0.12, 4),
          math.max(geometry.boundingRadius * 0.08, 3),
        ),
        Paint()
          ..color = _selectColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = outlineWidth,
      );
    }
  }

  void _node(
    Canvas canvas,
    Offset center,
    double radius,
    String letter,
    Color color,
  ) {
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = _nodeFill
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(radius * 0.16, 1.5),
    );

    final text = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(
          color: color,
          fontSize: radius * 1.15,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(
      canvas,
      center - Offset(text.width / 2, text.height / 2),
    );
  }

  @override
  bool? hitTest(Offset position) {
    final center = Offset(boxSide / 2, boxSide / 2);
    final local = position - center;
    final pad = 8.0;

    switch (config.shape) {
      case TacticalShapeType.smoke:
      case TacticalShapeType.zone:
        return local.distance <= geometry.radius + pad;
      case TacticalShapeType.wall:
        final angle = -token.rotation * math.pi / 180;
        final x = local.dx * math.cos(angle) - local.dy * math.sin(angle);
        final y = local.dx * math.sin(angle) + local.dy * math.cos(angle);
        return x.abs() <= geometry.length / 2 + pad &&
            y.abs() <= geometry.thickness / 2 + pad;
      case TacticalShapeType.cone:
        final angle = -token.rotation * math.pi / 180;
        final x = local.dx * math.cos(angle) - local.dy * math.sin(angle);
        final y = local.dx * math.sin(angle) + local.dy * math.cos(angle);
        final distance = math.sqrt(x * x + y * y);
        if (distance > geometry.length + pad) return false;
        final half = geometry.angleDeg.clamp(6, 120) * math.pi / 360;
        return distance < 1 || math.atan2(y, x).abs() <= half + 0.08;
      case TacticalShapeType.marker:
        final radius = math.max(geometry.ring, geometry.iconRadius);
        return local.distance <= radius + pad;
    }
  }

  @override
  bool shouldRepaint(_AbilityPainter oldDelegate) => true;
}

Path _sectorPath(double length, double angleDeg) {
  final half = angleDeg.clamp(6, 120).toDouble() * math.pi / 360;
  final path = Path()..moveTo(0, 0);
  path.lineTo(length * math.cos(-half), length * math.sin(-half));
  path.arcTo(
    Rect.fromCircle(center: Offset.zero, radius: length),
    -half,
    2 * half,
    false,
  );
  path.close();
  return path;
}

Path _dashPath(Path source, double dash, double gap) {
  final dest = Path();
  for (final metric in source.computeMetrics()) {
    var distance = 0.0;
    while (distance < metric.length) {
      final next = math.min(distance + dash, metric.length);
      dest.addPath(metric.extractPath(distance, next), Offset.zero);
      distance = next + gap;
    }
  }
  return dest;
}
