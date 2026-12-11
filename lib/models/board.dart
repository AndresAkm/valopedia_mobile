import 'dart:math' as math;

import 'models.dart';

enum TokenKind { agent, ability, marker }

enum TacticalShapeType { smoke, wall, zone, cone, marker }

enum BoardTool { select, pencil, arrow, line, eraser }

extension BoardToolX on BoardTool {
  bool get isDrawing =>
      this == BoardTool.pencil ||
      this == BoardTool.arrow ||
      this == BoardTool.line;
}

enum BoardSide { ataque, defensa }

extension BoardSideX on BoardSide {
  String get label => switch (this) {
    BoardSide.ataque => 'Atacando',
    BoardSide.defensa => 'Defendiendo',
  };

  String get hex => switch (this) {
    BoardSide.ataque => '#ff4655',
    BoardSide.defensa => '#4c9aff',
  };
}

enum MarkerType { spike, caution, watching, support, mark, dead, anchor }

class Vec2 {
  const Vec2(this.x, this.y);

  final double x;
  final double y;

  Vec2 copyWith({double? x, double? y}) => Vec2(x ?? this.x, y ?? this.y);

  Map<String, dynamic> toJson() => {'x': x, 'y': y};

  factory Vec2.fromJson(Object? value) {
    if (value is Map) {
      final x = value['x'];
      final y = value['y'];
      if (x is num && y is num) return Vec2(x.toDouble(), y.toDouble());
    }
    return const Vec2(0, 0);
  }
}

class BoardToken {
  BoardToken({
    required this.id,
    required this.kind,
    required this.label,
    required this.pos,
    this.image,
    this.role,
    this.side,
    this.markerType,
    this.abilityShape,
    this.abilitySlot,
    this.abilityUuid,
    this.scaleMultiplier = 1,
    this.widthMultiplier = 1,
    this.color = '#ffffff',
    this.rotation = 0,
  });

  final String id;
  final TokenKind kind;
  final String label;
  final Vec2 pos;
  final String? image;
  final AgentRole? role;
  final BoardSide? side;
  final MarkerType? markerType;
  final TacticalShapeType? abilityShape;
  final String? abilitySlot;
  final String? abilityUuid;
  final double scaleMultiplier;
  final double widthMultiplier;
  final String color;
  final double rotation;

  BoardToken copyWith({
    Vec2? pos,
    double? rotation,
    TacticalShapeType? abilityShape,
    double? scaleMultiplier,
    double? widthMultiplier,
  }) => BoardToken(
    id: id,
    kind: kind,
    label: label,
    pos: pos ?? this.pos,
    image: image,
    role: role,
    side: side,
    markerType: markerType,
    abilityShape: abilityShape ?? this.abilityShape,
    abilitySlot: abilitySlot,
    abilityUuid: abilityUuid,
    scaleMultiplier: scaleMultiplier ?? this.scaleMultiplier,
    widthMultiplier: widthMultiplier ?? this.widthMultiplier,
    color: color,
    rotation: rotation ?? this.rotation,
  );

  double get xPercent => pos.x;
  double get yPercent => pos.y;

  Map<String, dynamic> toJson() => {
    'id': id,
    'kind': kind.name,
    'label': label,
    if (image != null) 'image': image,
    if (role != null) 'role': role!.label,
    if (side != null) 'side': side!.name,
    if (markerType != null) 'markerType': markerType!.name,
    if (abilityShape != null) 'abilityShape': abilityShape!.name,
    if (abilitySlot != null) 'abilitySlot': abilitySlot,
    if (abilitySlot != null) 'slot': abilitySlot,
    if (abilityUuid != null) 'abilityUuid': abilityUuid,
    if (kind == TokenKind.ability) 'scaleMultiplier': scaleMultiplier,
    if (kind == TokenKind.ability) 'widthMultiplier': widthMultiplier,
    'color': color,
    'pos': pos.toJson(),
    'rotation': rotation,
    'xPercent': xPercent,
    'yPercent': yPercent,
    'rotationDeg': rotation,
  };

  factory BoardToken.fromJson(Object? value) {
    final map = value is Map ? value : const {};
    final kindRaw = map['kind']?.toString() ?? 'marker';
    final kind = _enumByName(TokenKind.values, kindRaw) ?? TokenKind.marker;
    final pos = Vec2.fromJson(map['pos'] ?? map);
    final roleLabel = map['role']?.toString();
    final sideRaw = map['side']?.toString();
    final markerRaw = map['markerType']?.toString();
    return BoardToken(
      id: map['id']?.toString() ?? _generateId('t'),
      kind: kind,
      label: map['label']?.toString() ?? '',
      pos: pos,
      image: map['image']?.toString(),
      role: _roleByLabel(roleLabel),
      side: _enumByName(BoardSide.values, sideRaw),
      markerType: _enumByName(MarkerType.values, markerRaw),
      abilityShape: _enumByName(
        TacticalShapeType.values,
        map['abilityShape']?.toString(),
      ),
      abilitySlot:
          map['abilitySlot']?.toString() ?? map['slot']?.toString(),
      abilityUuid: map['abilityUuid']?.toString(),
      scaleMultiplier: (map['scaleMultiplier'] as num?)?.toDouble() ?? 1,
      widthMultiplier: (map['widthMultiplier'] as num?)?.toDouble() ?? 1,
      color: map['color']?.toString() ?? '#ffffff',
      rotation:
          (map['rotation'] as num?)?.toDouble() ??
          (map['rotationDeg'] as num?)?.toDouble() ??
          0,
    );
  }
}

class BoardStroke {
  const BoardStroke({
    required this.id,
    required this.tool,
    required this.color,
    required this.width,
    required this.points,
  });

  final String id;
  final String tool;
  final String color;
  final double width;
  final List<Vec2> points;

  Map<String, dynamic> toJson() => {
    'id': id,
    'tool': tool,
    'color': color,
    'width': width,
    'points': points.map((p) => p.toJson()).toList(),
  };

  factory BoardStroke.fromJson(Object? value) {
    final map = value is Map ? value : const {};
    final points = <Vec2>[];
    final raw = map['points'];
    if (raw is List) {
      for (final point in raw) {
        points.add(Vec2.fromJson(point));
      }
    }
    return BoardStroke(
      id: map['id']?.toString() ?? _generateId('s'),
      tool: map['tool']?.toString() ?? 'pencil',
      color: map['color']?.toString() ?? '#ede7db',
      width: (map['width'] as num?)?.toDouble() ?? 0.0075,
      points: points,
    );
  }
}

class StrategyStep {
  StrategyStep({
    required this.id,
    required this.name,
    this.tag,
    List<BoardToken>? agents,
    List<BoardToken>? abilities,
    List<BoardToken>? markers,
    List<BoardStroke>? drawings,
  }) : agents = agents ?? [],
       abilities = abilities ?? [],
       markers = markers ?? [],
       drawings = drawings ?? [];

  final String id;
  final String name;
  final String? tag;
  final List<BoardToken> agents;
  final List<BoardToken> abilities;
  final List<BoardToken> markers;
  final List<BoardStroke> drawings;

  List<BoardToken> get tokens => [...agents, ...abilities, ...markers];

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    if (tag != null) 'tag': tag,
    'agents': agents.map((t) => t.toJson()).toList(),
    'abilities': abilities.map((t) => t.toJson()).toList(),
    'markers': markers.map((t) => t.toJson()).toList(),
    'drawings': drawings.map((s) => s.toJson()).toList(),
  };

  factory StrategyStep.fromJson(Object? value, {required String fallbackName}) {
    final map = value is Map ? value : const {};
    List<BoardToken> tokensOf(String key) {
      final raw = map[key];
      if (raw is! List) return [];
      return raw.map(BoardToken.fromJson).toList();
    }

    final drawings = <BoardStroke>[];
    final rawDrawings = map['drawings'];
    if (rawDrawings is List) {
      for (final stroke in rawDrawings) {
        drawings.add(BoardStroke.fromJson(stroke));
      }
    }

    return StrategyStep(
      id: map['id']?.toString() ?? _generateId('p'),
      name: map['name']?.toString() ?? fallbackName,
      tag: map['tag']?.toString(),
      agents: tokensOf('agents'),
      abilities: tokensOf('abilities'),
      markers: tokensOf('markers'),
      drawings: drawings,
    );
  }
}

class BoardContent {
  BoardContent({
    required this.steps,
    this.activeStepIndex = 0,
    this.rotated = false,
  });

  final List<StrategyStep> steps;
  final int activeStepIndex;
  final bool rotated;

  StrategyStep get activeStep {
    if (steps.isEmpty) {
      return StrategyStep(id: _generateId('p'), name: 'Paso 1');
    }
    final index = activeStepIndex.clamp(0, steps.length - 1);
    return steps[index];
  }

  Map<String, dynamic> toJson() => {
    'steps': steps.map((s) => s.toJson()).toList(),
    'activeStepIndex': activeStepIndex,
    'rotated': rotated,
  };

  factory BoardContent.fromJson(Object? value) {
    final map = value is Map ? value : const {};
    final steps = <StrategyStep>[];
    final rawSteps = map['steps'];
    if (rawSteps is List) {
      for (final step in rawSteps) {
        steps.add(StrategyStep.fromJson(step, fallbackName: 'Paso 1'));
      }
    }
    if (steps.isEmpty) {
      steps.add(StrategyStep(id: _generateId('p'), name: 'Paso 1'));
    }
    return BoardContent(
      steps: steps,
      activeStepIndex: (map['activeStepIndex'] as num?)?.toInt() ?? 0,
      rotated: map['rotated'] == true,
    );
  }
}

int _counter = 0;

String _generateId(String prefix) {
  _counter += 1;
  final stamp = DateTime.now().microsecondsSinceEpoch;
  final rand = math.Random().nextInt(9999);
  return '$prefix$stamp$_counter$rand';
}

String createBoardId(String prefix) => _generateId(prefix);

T? _enumByName<T extends Enum>(List<T> values, String? name) {
  if (name == null) return null;
  for (final value in values) {
    if (value.name == name) return value;
  }
  return null;
}

AgentRole? _roleByLabel(String? label) {
  if (label == null) return null;
  for (final role in AgentRole.values) {
    if (role.label == label) return role;
  }
  return null;
}

String exportFilename(String mapName, String extension) {
  final slug = mapName
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');
  final date = DateTime.now().toIso8601String().substring(0, 10);
  return 'valopedia-${slug.isEmpty ? 'tablero' : slug}-$date.$extension';
}
