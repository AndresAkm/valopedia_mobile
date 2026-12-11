import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/ability_shapes.dart';
import '../../data/board_data.dart';
import '../../models/board.dart';
import '../../theme/app_theme.dart';
import 'ability_projection.dart';
import 'board_glyphs.dart';
import 'step_transition.dart';

class BoardStage extends StatefulWidget {
  const BoardStage({
    super.key,
    required this.map,
    required this.tokens,
    required this.strokes,
    required this.draft,
    required this.tool,
    required this.drawColor,
    required this.strokeWidth,
    required this.selectedId,
    required this.onPlace,
    required this.onSelect,
    required this.onMove,
    required this.onDelete,
    required this.onDrawStart,
    required this.onDrawUpdate,
    required this.onDrawEnd,
    required this.onErase,
    this.transitionTokens,
    this.transitionStrokes,
  });

  final BoardMapOption map;
  final List<BoardToken> tokens;
  final List<BoardStroke> strokes;
  final List<Vec2> draft;
  final BoardTool tool;
  final String drawColor;
  final double strokeWidth;
  final String? selectedId;
  final ValueChanged<Vec2> onPlace;
  final ValueChanged<String?> onSelect;
  final void Function(String id, Vec2 pos) onMove;
  final ValueChanged<String> onDelete;
  final ValueChanged<Vec2> onDrawStart;
  final ValueChanged<Vec2> onDrawUpdate;
  final VoidCallback onDrawEnd;
  final ValueChanged<Vec2> onErase;
  final List<AnimatedTokenView>? transitionTokens;
  final List<StrokeView>? transitionStrokes;

  @override
  State<BoardStage> createState() => _BoardStageState();
}

class _BoardStageState extends State<BoardStage> {
  String? _dragId;
  Vec2? _dragPos;

  Vec2 _normalize(Offset local, Size size) => Vec2(
    (local.dx / size.width).clamp(0.0, 1.0).toDouble(),
    (local.dy / size.height).clamp(0.0, 1.0).toDouble(),
  );

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2261 / 1644,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final transitioning = widget.transitionTokens != null;
          final rendered =
              widget.transitionTokens ??
              [for (final token in widget.tokens) AnimatedTokenView(token: token)];
          final ordered = [
            ...rendered.where((v) => v.token.kind == TokenKind.ability),
            ...rendered.where((v) => v.token.kind == TokenKind.marker),
            ...rendered.where((v) => v.token.kind == TokenKind.agent),
          ];

          return ClipRect(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    widget.map.asset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) =>
                        Container(color: AppColors.ink3),
                  ),
                ),
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapUp: (details) {
                      final point = _normalize(details.localPosition, size);
                      if (widget.tool == BoardTool.select) {
                        widget.onPlace(point);
                      } else if (widget.tool == BoardTool.eraser) {
                        widget.onErase(point);
                      }
                    },
                    onPanStart: widget.tool.isDrawing
                        ? (details) => widget.onDrawStart(
                            _normalize(details.localPosition, size),
                          )
                        : null,
                    onPanUpdate: widget.tool.isDrawing
                        ? (details) => widget.onDrawUpdate(
                            _normalize(details.localPosition, size),
                          )
                        : null,
                    onPanEnd: widget.tool.isDrawing
                        ? (_) => widget.onDrawEnd()
                        : null,
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _StrokesPainter(
                        strokes: widget.strokes,
                        transitionStrokes: widget.transitionStrokes,
                        draft: widget.draft,
                        draftTool: widget.tool,
                        draftColor: widget.drawColor,
                        draftWidth: widget.strokeWidth,
                      ),
                    ),
                  ),
                ),
                for (final view in ordered)
                  _buildToken(view, size, transitioning),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildToken(
    AnimatedTokenView view,
    Size size,
    bool transitioning,
  ) {
    final token = view.token;
    final pos = _dragId == token.id && _dragPos != null
        ? _dragPos!
        : token.pos;
    final selected = token.id == widget.selectedId && !transitioning;
    final interactive = widget.tool == BoardTool.select && !transitioning;

    if (token.kind == TokenKind.ability) {
      final config = getAbilityShapeForToken(token);
      final geometry = abilityGeometry(
        config,
        size,
        scale: token.scaleMultiplier,
        widthMultiplier: token.widthMultiplier,
      );
      final boxSide = geometry.boundingRadius * 2 + 12;
      final content = _withTransition(
        AbilityProjection(
          token: token,
          config: config,
          geometry: geometry,
          boxSide: boxSide,
          selected: selected,
        ),
        view,
      );
      return Positioned(
        left: pos.x * size.width - boxSide / 2,
        top: pos.y * size.height - boxSide / 2,
        width: boxSide,
        height: boxSide,
        child: interactive
            ? _interactiveToken(
                content,
                token,
                size,
                deferToChild: true,
              )
            : IgnorePointer(child: content),
      );
    }

    final isAgent = token.kind == TokenKind.agent;
    final diameter = isAgent
        ? (size.width * 0.09).clamp(26.0, 48.0).toDouble()
        : (size.width * 0.07).clamp(20.0, 38.0).toDouble();
    final content = _withTransition(
      _TokenView(token: token, diameter: diameter, selected: selected),
      view,
    );

    return Positioned(
      left: pos.x * size.width - diameter / 2,
      top: pos.y * size.height - diameter / 2,
      width: diameter,
      height: diameter,
      child: interactive
          ? _interactiveToken(content, token, size)
          : IgnorePointer(child: content),
    );
  }

  Widget _withTransition(Widget child, AnimatedTokenView view) {
    var result = child;
    if (view.scale != 1) {
      result = Transform.scale(scale: view.scale, child: result);
    }
    if (view.opacity < 1) {
      result = Opacity(
        opacity: view.opacity.clamp(0.0, 1.0).toDouble(),
        child: result,
      );
    }
    return result;
  }

  Widget _interactiveToken(
    Widget child,
    BoardToken token,
    Size size, {
    bool deferToChild = false,
  }) {
    return GestureDetector(
      behavior: deferToChild
          ? HitTestBehavior.deferToChild
          : HitTestBehavior.opaque,
      onTap: () => widget.onSelect(token.id),
      onLongPress: () => widget.onDelete(token.id),
      onPanStart: (_) {
        setState(() {
          _dragId = token.id;
          _dragPos = token.pos;
        });
      },
      onPanUpdate: (details) {
        final current = _dragPos ?? token.pos;
        final next = Vec2(
          (current.x + details.delta.dx / size.width)
              .clamp(0.0, 1.0)
              .toDouble(),
          (current.y + details.delta.dy / size.height)
              .clamp(0.0, 1.0)
              .toDouble(),
        );
        setState(() => _dragPos = next);
        widget.onMove(token.id, next);
      },
      onPanEnd: (_) => _endDrag(),
      onPanCancel: _endDrag,
      child: child,
    );
  }

  void _endDrag() {
    setState(() {
      _dragId = null;
      _dragPos = null;
    });
  }
}

class _TokenView extends StatelessWidget {
  const _TokenView({
    required this.token,
    required this.diameter,
    required this.selected,
  });

  final BoardToken token;
  final double diameter;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    if (token.kind == TokenKind.marker) {
      return Stack(
        alignment: Alignment.center,
        children: [
          if (selected)
            Container(
              width: diameter,
              height: diameter,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.brass.withValues(alpha: 0.18),
                border: Border.all(color: AppColors.brass, width: 1.5),
              ),
            ),
          MarkerGlyph(
            type: token.markerType ?? MarkerType.mark,
            color: token.color,
            size: diameter * 0.92,
          ),
        ],
      );
    }

    final sideColor = colorFromHex(token.side?.hex ?? '#ff4655');
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.ink,
        border: Border.all(
          color: selected ? AppColors.brass : sideColor,
          width: selected ? 2.5 : 2,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: AppColors.brass.withValues(alpha: 0.5),
                  blurRadius: 8,
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: Padding(
          padding: EdgeInsets.all(diameter * 0.05),
          child: ClipOval(
            child: Image.asset(
              token.image ?? '',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Center(
                child: Icon(
                  Icons.person,
                  size: diameter * 0.5,
                  color: sideColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StrokesPainter extends CustomPainter {
  const _StrokesPainter({
    required this.strokes,
    required this.transitionStrokes,
    required this.draft,
    required this.draftTool,
    required this.draftColor,
    required this.draftWidth,
  });

  final List<BoardStroke> strokes;
  final List<StrokeView>? transitionStrokes;
  final List<Vec2> draft;
  final BoardTool draftTool;
  final String draftColor;
  final double draftWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final visible =
        transitionStrokes ??
        [for (final stroke in strokes) StrokeView(stroke: stroke)];
    for (final view in visible) {
      if (view.opacity <= 0) continue;
      _paintStroke(
        canvas,
        size,
        view.stroke.tool,
        colorFromHex(view.stroke.color).withValues(alpha: view.opacity),
        view.stroke.width,
        view.stroke.points,
      );
    }
    if (draft.length >= 2) {
      _paintStroke(
        canvas,
        size,
        draftTool.name,
        colorFromHex(draftColor),
        draftWidth,
        draft,
      );
    }
  }

  void _paintStroke(
    Canvas canvas,
    Size size,
    String tool,
    Color color,
    double width,
    List<Vec2> points,
  ) {
    if (points.isEmpty) return;
    final pixels = [
      for (final point in points)
        Offset(point.x * size.width, point.y * size.height),
    ];
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = (width * size.shortestSide).clamp(1.0, 14.0).toDouble()
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    if (tool == 'pencil') {
      final path = Path()..moveTo(pixels.first.dx, pixels.first.dy);
      for (var i = 1; i < pixels.length; i++) {
        path.lineTo(pixels[i].dx, pixels[i].dy);
      }
      canvas.drawPath(path, paint);
      return;
    }

    final start = pixels.first;
    final end = pixels.last;
    canvas.drawLine(start, end, paint);

    if (tool == 'arrow') {
      final delta = end - start;
      if (delta.distance < 1) return;
      final angle = math.atan2(delta.dy, delta.dx);
      final head = (paint.strokeWidth * 4).clamp(8.0, 26.0).toDouble();
      final left =
          end - Offset(math.cos(angle - 0.5), math.sin(angle - 0.5)) * head;
      final right =
          end - Offset(math.cos(angle + 0.5), math.sin(angle + 0.5)) * head;
      canvas.drawLine(end, left, paint);
      canvas.drawLine(end, right, paint);
    }
  }

  @override
  bool shouldRepaint(_StrokesPainter oldDelegate) => true;
}
