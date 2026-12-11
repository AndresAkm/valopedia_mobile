import 'dart:math' as math;

import '../../models/board.dart';

class AnimatedTokenView {
  const AnimatedTokenView({
    required this.token,
    this.opacity = 1,
    this.scale = 1,
  });

  final BoardToken token;
  final double opacity;
  final double scale;
}

class StrokeView {
  const StrokeView({required this.stroke, this.opacity = 1});

  final BoardStroke stroke;
  final double opacity;
}

double easeInOutCubic(double t) {
  if (t < 0.5) return 4 * t * t * t;
  return 1 - math.pow(-2 * t + 2, 3).toDouble() / 2;
}

double _lerp(double from, double to, double t) => from + (to - from) * t;

double _shortestDelta(double from, double to) {
  var delta = (to - from) % 360;
  if (delta > 180) delta -= 360;
  if (delta < -180) delta += 360;
  return delta;
}

List<AnimatedTokenView> interpolateTokens(
  List<AnimatedTokenView> from,
  List<BoardToken> to,
  double t,
) {
  final fromById = {for (final view in from) view.token.id: view};
  final seen = <String>{};
  final result = <AnimatedTokenView>[];

  for (final target in to) {
    seen.add(target.id);
    final source = fromById[target.id];

    if (source == null) {
      result.add(
        AnimatedTokenView(
          token: target,
          opacity: t,
          scale: 0.85 + 0.15 * t,
        ),
      );
      continue;
    }

    final pos = Vec2(
      _lerp(source.token.pos.x, target.pos.x, t),
      _lerp(source.token.pos.y, target.pos.y, t),
    );
    final rotation =
        source.token.rotation +
        _shortestDelta(source.token.rotation, target.rotation) * t;
    result.add(
      AnimatedTokenView(
        token: target.copyWith(
          pos: pos,
          rotation: rotation,
          scaleMultiplier: _lerp(
            source.token.scaleMultiplier,
            target.scaleMultiplier,
            t,
          ),
          widthMultiplier: _lerp(
            source.token.widthMultiplier,
            target.widthMultiplier,
            t,
          ),
        ),
        opacity: _lerp(source.opacity, 1, t),
        scale: _lerp(source.scale, 1, t),
      ),
    );
  }

  for (final source in from) {
    if (seen.contains(source.token.id)) continue;
    result.add(
      AnimatedTokenView(
        token: source.token,
        opacity: source.opacity * (1 - t),
        scale: source.scale,
      ),
    );
  }

  return result;
}
