import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/ability_shapes.dart';
import '../data/agents_data.dart';
import '../data/board_data.dart';
import '../models/board.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/board/board_glyphs.dart';
import '../widgets/board/board_stage.dart';
import '../widgets/board/step_transition.dart';

class BoardScreen extends StatefulWidget {
  const BoardScreen({super.key});

  @override
  State<BoardScreen> createState() => _BoardScreenState();
}

class _BoardScreenState extends State<BoardScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey _stageKey = GlobalKey();
  late final AnimationController _transitionController;
  List<AnimatedTokenView>? _transitionFrom;
  List<BoardToken>? _transitionTo;
  List<BoardStroke>? _transitionFromStrokes;
  List<BoardStroke>? _transitionToStrokes;

  BoardMapOption _map = boardMaps[3];
  BoardSide _agentSide = BoardSide.ataque;
  final List<_StepDraft> _steps = [
    _StepDraft(id: createBoardId('p'), name: 'Paso 1'),
  ];
  int _activeIndex = 0;
  String? _selectedId;
  Agent? _pendingAgent;
  MarkerPreset? _pendingMarker;
  _PendingAbility? _pendingAbility;
  AgentRole? _roleFilter;
  BoardTool _tool = BoardTool.select;
  String _drawColor = drawColors.first;
  double _strokeWidth = strokeWidths[1];
  final List<Vec2> _draft = [];
  bool _exporting = false;

  _StepDraft get _step => _steps[_activeIndex];

  List<BoardToken> get _tokens => _step.tokens;

  List<BoardStroke> get _strokes => _step.strokes;

  bool get _boardEmpty =>
      _steps.every((step) => step.tokens.isEmpty && step.strokes.isEmpty);

  BoardToken? get _selectedToken {
    for (final token in _tokens) {
      if (token.id == _selectedId) return token;
    }
    return null;
  }

  BoardToken? get _selectedAbility {
    final token = _selectedToken;
    return token != null && token.kind == TokenKind.ability ? token : null;
  }

  BoardToken? get _selectedAgentToken {
    final token = _selectedToken;
    return token != null && token.kind == TokenKind.agent ? token : null;
  }

  Agent? _agentNamed(String name) {
    for (final agent in agents) {
      if (agent.name == name) return agent;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _transitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    )
      ..addListener(() => setState(() {}))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            _transitionFrom = null;
            _transitionTo = null;
            _transitionFromStrokes = null;
            _transitionToStrokes = null;
          });
        }
      });
  }

  @override
  void dispose() {
    _transitionController.dispose();
    super.dispose();
  }

  void _place(Vec2 pos) {
    if (_transitionFrom != null) return;
    final pendingAbility = _pendingAbility;
    final agent = _pendingAgent;
    final marker = _pendingMarker;

    if (pendingAbility != null) {
      final config = getAbilityShapeConfig(
        pendingAbility.agentName,
        pendingAbility.abilityName,
      );
      setState(() {
        _tokens.add(
          BoardToken(
            id: createBoardId('a'),
            kind: TokenKind.ability,
            label: pendingAbility.abilityName,
            pos: pos,
            abilityShape: config.shape,
            abilitySlot: pendingAbility.slot,
            abilityUuid: pendingAbility.key,
            color: pendingAbility.color,
          ),
        );
        _pendingAbility = null;
      });
      return;
    }

    if (agent != null) {
      setState(() {
        _tokens.add(
          BoardToken(
            id: createBoardId('t'),
            kind: TokenKind.agent,
            label: agent.name,
            image: agent.asset,
            role: agent.role,
            side: _agentSide,
            pos: pos,
            color: _agentSide.hex,
          ),
        );
      });
      return;
    }

    if (marker != null) {
      if (marker.type == MarkerType.spike &&
          _tokens.any((token) => token.markerType == MarkerType.spike)) {
        _toast('La Spike ya está en el tablero');
        return;
      }
      setState(() {
        _tokens.add(
          BoardToken(
            id: createBoardId('t'),
            kind: TokenKind.marker,
            label: marker.label,
            markerType: marker.type,
            color: marker.color,
            pos: pos,
          ),
        );
        if (!marker.repeatable) _pendingMarker = null;
      });
      return;
    }

    if (_selectedId != null) setState(() => _selectedId = null);
  }

  void _moveToken(String id, Vec2 pos) {
    setState(() {
      final index = _tokens.indexWhere((token) => token.id == id);
      if (index >= 0) _tokens[index] = _tokens[index].copyWith(pos: pos);
    });
  }

  void _deleteToken(String id) {
    setState(() {
      _tokens.removeWhere((token) => token.id == id);
      if (_selectedId == id) _selectedId = null;
    });
  }

  void _updateToken(String id, BoardToken Function(BoardToken) update) {
    final index = _tokens.indexWhere((token) => token.id == id);
    if (index < 0) return;
    setState(() => _tokens[index] = update(_tokens[index]));
  }

  void _pickAbility(Agent agent, int index, BoardToken agentToken) {
    setState(() {
      _pendingAbility = _PendingAbility(
        agentName: agent.name,
        abilityName: agent.abilities[index].name,
        slot: abilitySlotForIndex(index),
        key: abilityKeyFor(agent.name, agent.abilities[index].name),
        color: agentToken.side?.hex ?? _agentSide.hex,
      );
      _pendingAgent = null;
      _pendingMarker = null;
      _tool = BoardTool.select;
    });
  }

  void _clearAll() {
    setState(() {
      _tokens.clear();
      _strokes.clear();
      _draft.clear();
      _selectedId = null;
    });
  }

  void _selectStep(int index) => _transitionToIndex(index);

  void _addStep() {
    final name = 'Paso ${_steps.length + 1}';
    _steps.add(_StepDraft(id: createBoardId('p'), name: name));
    _transitionToIndex(_steps.length - 1);
  }

  void _duplicateStep() {
    final source = _step;
    final name = 'Paso ${_steps.length + 1}';
    _steps.insert(
      _activeIndex + 1,
      _StepDraft(
        id: createBoardId('p'),
        name: name,
        tokens: List<BoardToken>.of(source.tokens),
        strokes: List<BoardStroke>.of(source.strokes),
      ),
    );
    _transitionToIndex(_activeIndex + 1);
  }

  void _deleteStep() {
    if (_steps.length <= 1) return;
    final fromTokens = [
      for (final token in _tokens) AnimatedTokenView(token: token),
    ];
    final fromStrokes = List<BoardStroke>.of(_strokes);
    final removeIndex = _activeIndex;
    setState(() {
      _steps.removeAt(removeIndex);
      _activeIndex = removeIndex.clamp(0, _steps.length - 1);
    });
    _runTransition(fromTokens, fromStrokes);
  }

  void _transitionToIndex(int nextIndex) {
    if (nextIndex == _activeIndex) return;
    final fromTokens = [
      for (final token in _tokens) AnimatedTokenView(token: token),
    ];
    final fromStrokes = List<BoardStroke>.of(_strokes);
    setState(() => _activeIndex = nextIndex);
    _runTransition(fromTokens, fromStrokes);
  }

  void _runTransition(
    List<AnimatedTokenView> fromTokens,
    List<BoardStroke> fromStrokes,
  ) {
    _transitionFrom = fromTokens;
    _transitionFromStrokes = fromStrokes;
    _transitionTo = List<BoardToken>.of(_tokens);
    _transitionToStrokes = List<BoardStroke>.of(_strokes);
    _selectedId = null;
    _draft.clear();
    _transitionController.forward(from: 0);
    setState(() {});
  }

  void _startDraw(Vec2 point) {
    setState(() {
      _draft
        ..clear()
        ..add(point);
    });
  }

  void _updateDraw(Vec2 point) {
    setState(() => _draft.add(point));
  }

  void _endDraw() {
    if (_draft.length < 2) {
      setState(_draft.clear);
      return;
    }
    final stroke = BoardStroke(
      id: createBoardId('s'),
      tool: _tool.name,
      color: _drawColor,
      width: _strokeWidth,
      points: List<Vec2>.of(_draft),
    );
    setState(() {
      _strokes.add(stroke);
      _draft.clear();
    });
  }

  void _eraseAt(Vec2 point) {
    const tolerance = 0.035;
    var removeIndex = -1;
    for (var i = 0; i < _strokes.length; i++) {
      final points = _strokes[i].points;
      if (points.isEmpty) continue;
      if (points.length == 1 &&
          _distance(point, points.first) <= tolerance) {
        removeIndex = i;
        break;
      }
      for (var j = 1; j < points.length; j++) {
        if (_distToSegment(point, points[j - 1], points[j]) <= tolerance) {
          removeIndex = i;
          break;
        }
      }
      if (removeIndex >= 0) break;
    }
    if (removeIndex >= 0) {
      setState(() => _strokes.removeAt(removeIndex));
    }
  }

  double _distance(Vec2 a, Vec2 b) {
    final dx = a.x - b.x;
    final dy = a.y - b.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  double _distToSegment(Vec2 p, Vec2 a, Vec2 b) {
    final dx = b.x - a.x;
    final dy = b.y - a.y;
    final lengthSquared = dx * dx + dy * dy;
    if (lengthSquared == 0) return _distance(p, a);
    final t =
        (((p.x - a.x) * dx + (p.y - a.y) * dy) / lengthSquared).clamp(0.0, 1.0);
    final cx = a.x + t * dx;
    final cy = a.y + t * dy;
    final ex = p.x - cx;
    final ey = p.y - cy;
    return math.sqrt(ex * ex + ey * ey);
  }

  String get _hint {
    final pending = _pendingAbility;
    if (pending != null) {
      return 'Toca el mapa para colocar ${pending.abilityName}';
    }
    if (_selectedAbility != null) {
      return 'Ajusta forma, gira o escala · mantén pulsado para eliminar';
    }
    return switch (_tool) {
      BoardTool.select =>
        'Toca el mapa para colocar · arrastra para mover · mantén pulsado para eliminar',
      BoardTool.eraser => 'Toca un trazo para borrarlo',
      _ => 'Dibuja sobre el mapa · elige color y grosor',
    };
  }

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.ink3,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _exportJson() async {
    if (_boardEmpty || _exporting) return;
    setState(() => _exporting = true);
    try {
      final exportedSteps = [
        for (final step in _steps)
          StrategyStep(
            id: step.id,
            name: step.name,
            agents: step.tokens
                .where((t) => t.kind == TokenKind.agent)
                .toList(),
            abilities: step.tokens
                .where((t) => t.kind == TokenKind.ability)
                .toList(),
            markers: step.tokens
                .where((t) => t.kind == TokenKind.marker)
                .toList(),
            drawings: List<BoardStroke>.of(step.strokes),
          ),
      ];
      final content = BoardContent(
        steps: exportedSteps,
        activeStepIndex: _activeIndex,
      );
      final payload = <String, dynamic>{
        'app': 'valopedia',
        'version': 1,
        'map': _map.name,
        'exportedAt': DateTime.now().toUtc().toIso8601String(),
        'content': content.toJson(),
      };
      final text = const JsonEncoder.withIndent('  ').convert(payload);
      final dir = await getTemporaryDirectory();
      final filename = exportFilename(_map.name, 'json');
      final file = File('${dir.path}/$filename');
      await file.writeAsString(text);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'application/json')],
          subject: filename,
        ),
      );
    } catch (error) {
      if (mounted) _toast('No se pudo exportar el JSON: $error');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _exportPng() async {
    if (_boardEmpty || _exporting) return;
    setState(() => _exporting = true);
    try {
      final boundary =
          _stageKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) {
        if (mounted) _toast('El tablero aún no está listo');
        return;
      }
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) {
        if (mounted) _toast('No se pudo generar el PNG');
        return;
      }
      final bytes = data.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final filename = exportFilename(_map.name, 'png');
      final file = File('${dir.path}/$filename');
      await file.writeAsBytes(bytes);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'image/png')],
          subject: filename,
        ),
      );
    } catch (error) {
      if (mounted) _toast('No se pudo exportar el PNG: $error');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final transitionT = easeInOutCubic(_transitionController.value);
    final transitioning = _transitionFrom != null && _transitionTo != null;
    final transitionTokens = transitioning
        ? interpolateTokens(_transitionFrom!, _transitionTo!, transitionT)
        : null;
    final transitionStrokes = transitioning
        ? [
            for (final stroke
                in _transitionFromStrokes ?? const <BoardStroke>[])
              StrokeView(stroke: stroke, opacity: 1 - transitionT),
            for (final stroke in _transitionToStrokes ?? const <BoardStroke>[])
              StrokeView(stroke: stroke, opacity: transitionT),
          ]
        : null;

    final filteredAgents = _roleFilter == null
        ? agents
        : agents.where((agent) => agent.role == _roleFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('TABLERO', style: AppText.display(size: 18, letterSpacing: 3)),
            const SizedBox(width: 8),
            Text(
              '${_tokens.length.toString().padLeft(2, '0')} tokens',
              style: AppText.kicker(size: 9, letterSpacing: 1.2),
            ),
          ],
        ),
        actions: [
          if (_selectedToken != null)
            IconButton(
              tooltip: 'Eliminar seleccionado',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _deleteToken(_selectedId!),
            ),
          IconButton(
            tooltip: 'Exportar JSON',
            icon: const Icon(Icons.code),
            onPressed: _boardEmpty || _exporting
                ? null
                : _exportJson,
          ),
          IconButton(
            tooltip: 'Exportar PNG',
            icon: _exporting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.image_outlined),
            onPressed: _boardEmpty || _exporting
                ? null
                : _exportPng,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          _buildMapSelector(),
          _buildSideBar(),
          _buildStepBar(),
          _buildToolBar(),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.ink,
                border: Border.all(color: AppColors.lineStrong),
                borderRadius: BorderRadius.circular(2),
              ),
              clipBehavior: Clip.antiAlias,
              child: RepaintBoundary(
                key: _stageKey,
                child: BoardStage(
                  map: _map,
                  tokens: _tokens,
                  strokes: _strokes,
                  draft: _draft,
                  tool: _tool,
                  drawColor: _drawColor,
                  strokeWidth: _strokeWidth,
                  selectedId: _selectedId,
                  onPlace: _place,
                  onSelect: (id) => setState(() => _selectedId = id),
                  onMove: _moveToken,
                  onDelete: _deleteToken,
                  onDrawStart: _startDraw,
                  onDrawUpdate: _updateDraw,
                  onDrawEnd: _endDraw,
                  onErase: _eraseAt,
                  transitionTokens: transitionTokens,
                  transitionStrokes: transitionStrokes,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(
              _hint,
              style: AppText.kicker(size: 8.5, letterSpacing: 0.6),
            ),
          ),
          _buildAbilityDock(),
          _buildAbilityPanel(),
          const SizedBox(height: 8),
          _buildAgentPalette(filteredAgents),
          _buildMarkerPalette(),
        ],
      ),
    );
  }

  Widget _buildMapSelector() {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: boardMaps.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final map = boardMaps[index];
          final active = map.name == _map.name;
          return _Pill(
            label: map.name,
            active: active,
            onTap: () => setState(() => _map = map),
          );
        },
      ),
    );
  }

  Widget _buildSideBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.line),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Row(
                children: [
                  for (final side in BoardSide.values)
                    Expanded(
                      child: InkWell(
                        onTap: () => setState(() => _agentSide = side),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: _agentSide == side
                                ? colorFromHex(side.hex).withValues(alpha: 0.18)
                                : Colors.transparent,
                            border: Border(
                              left: BorderSide(
                                color: side == BoardSide.values.first
                                    ? Colors.transparent
                                    : AppColors.line,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: colorFromHex(side.hex),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                side.label.toUpperCase(),
                                style: AppText.kicker(
                                  size: 9.5,
                                  color: _agentSide == side
                                      ? AppColors.paper
                                      : AppColors.muted,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: _tokens.isEmpty && _strokes.isEmpty
                ? null
                : _clearAll,
            icon: const Icon(Icons.layers_clear_outlined, size: 16),
            label: Text(
              'LIMPIAR',
              style: AppText.kicker(size: 9, letterSpacing: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _steps.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final active = index == _activeIndex;
                  return InkWell(
                    onTap: () => _selectStep(index),
                    borderRadius: BorderRadius.circular(2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: active
                            ? AppColors.crimson.withValues(alpha: 0.16)
                            : AppColors.ink2,
                        border: Border.all(
                          color: active ? AppColors.crimson : AppColors.line,
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Row(
                        children: [
                          Text(
                            '${index + 1}'.padLeft(2, '0'),
                            style: AppText.kicker(
                              size: 8,
                              color: active
                                  ? AppColors.coral
                                  : AppColors.muted,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _steps[index].name.toUpperCase(),
                            style: AppText.kicker(
                              size: 9,
                              color: active
                                  ? AppColors.paper
                                  : AppColors.muted,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 8),
          _StepAction(icon: Icons.add, onTap: _addStep),
          _StepAction(icon: Icons.copy_all_outlined, onTap: _duplicateStep),
          _StepAction(
            icon: Icons.delete_outline,
            onTap: _steps.length > 1 ? _deleteStep : null,
          ),
        ],
      ),
    );
  }

  Widget _buildToolBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 0; i < BoardTool.values.length; i++) ...[
                _ToolButton(
                  tool: BoardTool.values[i],
                  active: _tool == BoardTool.values[i],
                  onTap: () => setState(() => _tool = BoardTool.values[i]),
                ),
                if (i < BoardTool.values.length - 1) const SizedBox(width: 6),
              ],
            ],
          ),
          if (_tool.isDrawing) ...[
            const SizedBox(height: 10),
            SizedBox(
              height: 26,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: drawColors.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final color = drawColors[index];
                  return _ColorDot(
                    color: colorFromHex(color),
                    active: color == _drawColor,
                    onTap: () => setState(() => _drawColor = color),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (var i = 0; i < strokeWidths.length; i++) ...[
                  _WidthButton(
                    width: strokeWidths[i],
                    active: _strokeWidth == strokeWidths[i],
                    onTap: () => setState(() => _strokeWidth = strokeWidths[i]),
                  ),
                  if (i < strokeWidths.length - 1) const SizedBox(width: 8),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAbilityDock() {
    final agentToken = _selectedAgentToken;
    if (agentToken == null) return const SizedBox.shrink();
    final agent = _agentNamed(agentToken.label);
    if (agent == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'HABILIDADES · ${agent.name.toUpperCase()}',
                style: AppText.kicker(size: 9, letterSpacing: 1.2),
              ),
              const Spacer(),
              Text('Toca para colocar', style: AppText.kicker(size: 8)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < agent.abilities.length; i++)
                _AbilityButton(
                  slot: abilitySlotForIndex(i),
                  name: agent.abilities[i].name,
                  active:
                      _pendingAbility?.agentName == agent.name &&
                      _pendingAbility?.abilityName == agent.abilities[i].name,
                  onTap: () => _pickAbility(agent, i, agentToken),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAbilityPanel() {
    final token = _selectedAbility;
    if (token == null) return const SizedBox.shrink();
    final config = getAbilityShapeForToken(token);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'HABILIDAD · ${token.label.toUpperCase()}',
                  style: AppText.kicker(size: 9, letterSpacing: 1.2),
                ),
              ),
              Text('FORMA', style: AppText.kicker(size: 8)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final shape in TacticalShapeType.values)
                _ShapeButton(
                  shape: shape,
                  active: config.shape == shape,
                  onTap: () => _updateToken(
                    token.id,
                    (t) => t.copyWith(abilityShape: shape),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (config.shape == TacticalShapeType.wall ||
                  config.shape == TacticalShapeType.cone)
                _ActionChip(
                  icon: Icons.rotate_right,
                  label: 'Girar',
                  onTap: () => _updateToken(
                    token.id,
                    (t) => t.copyWith(rotation: (t.rotation + 15) % 360),
                  ),
                ),
              _ActionChip(
                icon: Icons.zoom_in,
                label: 'Escalar +',
                onTap: () => _updateToken(
                  token.id,
                  (t) => t.copyWith(
                    scaleMultiplier: (t.scaleMultiplier * 1.2)
                        .clamp(0.3, 6.0)
                        .toDouble(),
                  ),
                ),
              ),
              _ActionChip(
                icon: Icons.zoom_out,
                label: 'Escalar −',
                onTap: () => _updateToken(
                  token.id,
                  (t) => t.copyWith(
                    scaleMultiplier: (t.scaleMultiplier / 1.2)
                        .clamp(0.3, 6.0)
                        .toDouble(),
                  ),
                ),
              ),
              if (config.shape == TacticalShapeType.wall) ...[
                _ActionChip(
                  icon: Icons.swap_horiz,
                  label: 'Ancho +',
                  onTap: () => _updateToken(
                    token.id,
                    (t) => t.copyWith(
                      widthMultiplier: (t.widthMultiplier * 1.2)
                          .clamp(0.2, 6.0)
                          .toDouble(),
                    ),
                  ),
                ),
                _ActionChip(
                  icon: Icons.swap_vert,
                  label: 'Ancho −',
                  onTap: () => _updateToken(
                    token.id,
                    (t) => t.copyWith(
                      widthMultiplier: (t.widthMultiplier / 1.2)
                          .clamp(0.2, 6.0)
                          .toDouble(),
                    ),
                  ),
                ),
              ],
              _ActionChip(
                icon: Icons.delete_outline,
                label: 'Eliminar',
                onTap: () => _deleteToken(token.id),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAgentPalette(List<Agent> filteredAgents) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('AGENTES', style: AppText.kicker(size: 10)),
              const SizedBox(width: 8),
              Text(
                '${filteredAgents.length}',
                style: AppText.display(size: 12, color: AppColors.brass),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 30,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _Pill(
                  label: 'Todos',
                  active: _roleFilter == null,
                  onTap: () => setState(() => _roleFilter = null),
                ),
                for (final role in AgentRole.values) ...[
                  const SizedBox(width: 6),
                  _Pill(
                    label: role.label,
                    active: _roleFilter == role,
                    color: AppColors.role(role),
                    onTap: () => setState(() => _roleFilter = role),
                  ),
                ],
                const SizedBox(width: 16),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 82,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: filteredAgents.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final agent = filteredAgents[index];
                return _AgentChip(
                  agent: agent,
                  active: _pendingAgent?.name == agent.name,
                  onTap: () => setState(() {
                    _pendingAgent = agent;
                    _pendingMarker = null;
                    _pendingAbility = null;
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarkerPalette() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('MARCADORES', style: AppText.kicker(size: 10)),
          const SizedBox(height: 10),
          SizedBox(
            height: 74,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 16),
              itemCount: markerPresets.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final preset = markerPresets[index];
                return _MarkerChip(
                  preset: preset,
                  active: _pendingMarker?.type == preset.type,
                  onTap: () => setState(() {
                    _pendingMarker = preset;
                    _pendingAgent = null;
                    _pendingAbility = null;
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PendingAbility {
  const _PendingAbility({
    required this.agentName,
    required this.abilityName,
    required this.slot,
    required this.key,
    required this.color,
  });

  final String agentName;
  final String abilityName;
  final String slot;
  final String key;
  final String color;
}

class _AbilityButton extends StatelessWidget {
  const _AbilityButton({
    required this.slot,
    required this.name,
    required this.active,
    required this.onTap,
  });

  final String slot;
  final String name;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
        decoration: BoxDecoration(
          color: active
              ? AppColors.crimson.withValues(alpha: 0.18)
              : AppColors.ink2,
          border: Border.all(
            color: active ? AppColors.crimson : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 18,
              height: 18,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: active ? AppColors.coral : AppColors.lineStrong,
                ),
              ),
              child: Text(
                slot,
                style: AppText.kicker(
                  size: 9,
                  color: active ? AppColors.coral : AppColors.muted,
                ),
              ),
            ),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 110),
              child: Text(
                name.toUpperCase(),
                overflow: TextOverflow.ellipsis,
                style: AppText.kicker(
                  size: 8,
                  color: active ? AppColors.paper : AppColors.paperDim,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShapeButton extends StatelessWidget {
  const _ShapeButton({
    required this.shape,
    required this.active,
    required this.onTap,
  });

  final TacticalShapeType shape;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.brass.withValues(alpha: 0.18) : AppColors.ink2,
          border: Border.all(
            color: active ? AppColors.brass : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              shape.glyph,
              style: TextStyle(
                color: active ? AppColors.brass : AppColors.muted,
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              shape.label.toUpperCase(),
              style: AppText.kicker(
                size: 8,
                color: active ? AppColors.paper : AppColors.paperDim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.ink2,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: AppColors.paperDim),
            const SizedBox(width: 4),
            Text(label.toUpperCase(), style: AppText.kicker(size: 8)),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.active,
    required this.onTap,
    this.color,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? AppColors.brass;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active ? accent.withValues(alpha: 0.18) : AppColors.ink2,
          border: Border.all(
            color: active ? accent.withValues(alpha: 0.7) : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Text(
          label.toUpperCase(),
          style: AppText.kicker(
            size: 9,
            color: active ? AppColors.paper : AppColors.muted,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}

class _AgentChip extends StatelessWidget {
  const _AgentChip({
    required this.agent,
    required this.active,
    required this.onTap,
  });

  final Agent agent;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final roleColor = AppColors.role(agent.role);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        width: 60,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: active ? roleColor.withValues(alpha: 0.14) : AppColors.ink2,
          border: Border.all(
            color: active ? roleColor : AppColors.line,
            width: active ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Column(
          children: [
            Container(
              width: 42,
              height: 42,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.ink3,
                border: Border.all(color: roleColor.withValues(alpha: 0.6)),
              ),
              child: Image.asset(
                agent.asset,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => Icon(
                  Icons.person,
                  size: 18,
                  color: roleColor,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              agent.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.kicker(size: 8.5, color: AppColors.paperDim),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepDraft {
  _StepDraft({
    required this.id,
    required this.name,
    List<BoardToken>? tokens,
    List<BoardStroke>? strokes,
  }) : tokens = tokens ?? [],
       strokes = strokes ?? [];

  final String id;
  final String name;
  final List<BoardToken> tokens;
  final List<BoardStroke> strokes;
}

class _StepAction extends StatelessWidget {
  const _StepAction({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        width: 34,
        height: 34,
        margin: const EdgeInsets.only(left: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.ink2,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Icon(
          icon,
          size: 16,
          color: onTap != null ? AppColors.paperDim : AppColors.lineStrong,
        ),
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.tool,
    required this.active,
    required this.onTap,
  });

  final BoardTool tool;
  final bool active;
  final VoidCallback onTap;

  IconData get _icon => switch (tool) {
    BoardTool.select => Icons.near_me_outlined,
    BoardTool.pencil => Icons.edit_outlined,
    BoardTool.arrow => Icons.north_east,
    BoardTool.line => Icons.remove,
    BoardTool.eraser => Icons.cleaning_services_outlined,
  };

  String get _label => switch (tool) {
    BoardTool.select => 'Mover',
    BoardTool.pencil => 'Lápiz',
    BoardTool.arrow => 'Flecha',
    BoardTool.line => 'Línea',
    BoardTool.eraser => 'Goma',
  };

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        width: 44,
        height: 40,
        decoration: BoxDecoration(
          color: active
              ? AppColors.crimson.withValues(alpha: 0.16)
              : AppColors.ink2,
          border: Border.all(
            color: active ? AppColors.crimson : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _icon,
              size: 16,
              color: active ? AppColors.paper : AppColors.muted,
            ),
            const SizedBox(height: 2),
            Text(
              _label,
              style: AppText.kicker(
                size: 7.5,
                color: active ? AppColors.paper : AppColors.muted,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({
    required this.color,
    required this.active,
    required this.onTap,
  });

  final Color color;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: active ? AppColors.brass : AppColors.lineStrong,
            width: active ? 2.5 : 1,
          ),
        ),
      ),
    );
  }
}

class _WidthButton extends StatelessWidget {
  const _WidthButton({
    required this.width,
    required this.active,
    required this.onTap,
  });

  final double width;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        width: 40,
        height: 22,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active
              ? AppColors.brass.withValues(alpha: 0.16)
              : AppColors.ink2,
          border: Border.all(
            color: active ? AppColors.brass : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Container(
          width: 22,
          height: (width * 700).clamp(2.0, 8.0).toDouble(),
          color: AppColors.paper,
        ),
      ),
    );
  }
}

class _MarkerChip extends StatelessWidget {
  const _MarkerChip({
    required this.preset,
    required this.active,
    required this.onTap,
  });

  final MarkerPreset preset;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = colorFromHex(preset.color);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        width: 70,
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
        decoration: BoxDecoration(
          color: active ? color.withValues(alpha: 0.14) : AppColors.ink2,
          border: Border.all(
            color: active ? color : AppColors.line,
            width: active ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Column(
          children: [
            MarkerGlyph(type: preset.type, color: preset.color, size: 26),
            const SizedBox(height: 5),
            SizedBox(
              height: 20,
              child: Text(
                preset.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppText.kicker(
                  size: 8,
                  color: active ? AppColors.paper : AppColors.muted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
