import 'dart:math' as math;
import 'dart:ui';

import '../models/board.dart';
import '../models/models.dart';

extension TacticalShapeTypeX on TacticalShapeType {
  String get label => switch (this) {
    TacticalShapeType.smoke => 'Humo',
    TacticalShapeType.wall => 'Muro',
    TacticalShapeType.zone => 'Zona',
    TacticalShapeType.cone => 'Cono',
    TacticalShapeType.marker => 'Marcador',
  };

  String get glyph => switch (this) {
    TacticalShapeType.smoke => '●',
    TacticalShapeType.wall => '▬',
    TacticalShapeType.zone => '◯',
    TacticalShapeType.cone => '◭',
    TacticalShapeType.marker => '◇',
  };
}

class AbilityShapeConfig {
  const AbilityShapeConfig({
    required this.shape,
    this.radiusMeters,
    this.lengthMeters,
    this.widthMeters,
    this.angleDeg,
    this.ringMeters,
    this.smokeIconRatio,
    this.color,
  });

  final TacticalShapeType shape;
  final double? radiusMeters;
  final double? lengthMeters;
  final double? widthMeters;
  final double? angleDeg;
  final double? ringMeters;
  final double? smokeIconRatio;
  final String? color;
}

const Map<TacticalShapeType, AbilityShapeConfig> _defaults = {
  TacticalShapeType.smoke: AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 4.5,
  ),
  TacticalShapeType.wall: AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 9,
    widthMeters: 0.9,
  ),
  TacticalShapeType.zone: AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 5,
  ),
  TacticalShapeType.cone: AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 12,
    angleDeg: 56,
  ),
  TacticalShapeType.marker: AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 0,
  ),
};

const Map<String, AbilityShapeConfig> abilityShapes = {
  'jett:cloudburst': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 4.2,
  ),
  'phoenix:hothands': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 3.6,
  ),
  'phoenix:curveball': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 52,
  ),
  'phoenix:blaze': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 9,
    widthMeters: 0.85,
  ),
  'raze:blastpack': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'raze:paintshells': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4.6,
  ),
  'raze:boombot': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 3,
  ),
  'raze:showstopper': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 5.6,
  ),
  'reyna:leer': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 48,
  ),
  'yoru:fracture': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 9,
    angleDeg: 46,
  ),
  'neon:relaybolt': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 3.6,
  ),
  'neon:fastlane': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 12,
    widthMeters: 0.7,
  ),
  'neon:overdrive': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 18,
    angleDeg: 14,
  ),
  'iso:undercut': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 12,
    angleDeg: 30,
  ),
  'iso:contingency': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 9,
    widthMeters: 0.9,
  ),
  'iso:killcontract': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 7,
  ),
  'waylay:saturate': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4.4,
  ),
  'waylay:convergentpaths': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 5,
  ),
  'hush:orbeflash': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 52,
  ),
  'hush:cinestesia': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'hush:suspension': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 5,
  ),
  'brimstone:incendiary': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'brimstone:skysmoke': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 5,
    smokeIconRatio: 2.4,
  ),
  'brimstone:stimbeacon': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4.4,
  ),
  'brimstone:orbitalstrike': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 6,
  ),
  'viper:poisoncloud': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 4.5,
    smokeIconRatio: 2.4,
  ),
  'viper:toxicscreen': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 12,
    widthMeters: 0.9,
  ),
  'viper:snakebite': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'omen:paranoia': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 11,
    angleDeg: 32,
  ),
  'omen:darkcover': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 5,
    smokeIconRatio: 2.4,
  ),
  'astra:novapulse': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4.5,
  ),
  'astra:nebula': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 4.5,
    smokeIconRatio: 2.45,
  ),
  'astra:gravitywell': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4.5,
  ),
  'astra:cosmicdivide': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 14,
    widthMeters: 0.8,
  ),
  'harbor:hightide': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 10,
    widthMeters: 1,
  ),
  'harbor:cove': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 5,
    smokeIconRatio: 2.4,
  ),
  'harbor:cascade': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'harbor:reckoning': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 14,
    widthMeters: 1,
  ),
  'clove:meddle': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'clove:ruse': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 4.5,
    smokeIconRatio: 2.4,
  ),
  'miks:camposonoro': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 4.5,
    smokeIconRatio: 2.4,
  ),
  'miks:pulsom': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'miks:frecuenciasismica': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 6,
  ),
  'sova:shockbolt': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 3.6,
  ),
  'sova:reconbolt': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 14,
    angleDeg: 24,
  ),
  'sova:owldrone': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 5,
  ),
  'breach:flashpoint': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 52,
  ),
  'breach:faultline': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 14,
    angleDeg: 18,
  ),
  'breach:aftershock': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 14,
    angleDeg: 16,
  ),
  'breach:rollingthunder': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 16,
    angleDeg: 46,
  ),
  'skye:trailblazer': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 35,
  ),
  'skye:guidinglight': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 52,
  ),
  'skye:regrowth': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4.5,
  ),
  'skye:seekers': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 4,
  ),
  'kayo:flashdrive': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 52,
  ),
  'kayo:zeropoint': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'kayo:fragment': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'kayo:nullcmd': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 7,
  ),
  'fade:seize': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'fade:haunt': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'fade:prowler': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 30,
  ),
  'fade:nightfall': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 8,
  ),
  'gekko:wingman': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 10,
    angleDeg: 28,
  ),
  'gekko:dizzy': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 9,
    angleDeg: 52,
  ),
  'gekko:moshpit': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 5,
  ),
  'gekko:thrash': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 12,
    angleDeg: 32,
  ),
  'tejo:specialdelivery': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'tejo:guidedsalvo': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 5,
  ),
  'tejo:stealthdrone': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 14,
    angleDeg: 20,
  ),
  'tejo:armageddon': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 7,
  ),
  'sage:sloworb': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'sage:barrierorb': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 9,
    widthMeters: 0.9,
  ),
  'cypher:cybercage': AbilityShapeConfig(
    shape: TacticalShapeType.smoke,
    radiusMeters: 3,
  ),
  'cypher:spycam': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 5,
  ),
  'killjoy:alarmbot': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 4,
  ),
  'killjoy:turret': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 6,
  ),
  'killjoy:nanoswarm': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'killjoy:lockdown': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 7,
  ),
  'deadlock:sonicsensor': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'deadlock:gravnet': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'deadlock:barriermesh': AbilityShapeConfig(
    shape: TacticalShapeType.wall,
    lengthMeters: 10,
    widthMeters: 0.8,
  ),
  'deadlock:annihilation': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 14,
    angleDeg: 18,
  ),
  'vyse:arcrose': AbilityShapeConfig(
    shape: TacticalShapeType.cone,
    lengthMeters: 9,
    angleDeg: 46,
  ),
  'vyse:razorvine': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'vyse:steelgarden': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 6,
  ),
  'veto:correa': AbilityShapeConfig(
    shape: TacticalShapeType.zone,
    radiusMeters: 4,
  ),
  'veto:interceptor': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 5,
  ),
  'veto:atajo': AbilityShapeConfig(
    shape: TacticalShapeType.marker,
    ringMeters: 5,
  ),
};

const List<String> abilitySlotLetters = ['C', 'Q', 'E', 'X'];

String abilitySlotForIndex(int index) => abilitySlotLetters[index
    .clamp(0, abilitySlotLetters.length - 1)
    .toInt()];

String abilitySlug(String value) {
  var v = value.toLowerCase();
  const replacements = {
    'á': 'a',
    'à': 'a',
    'ä': 'a',
    'â': 'a',
    'ã': 'a',
    'é': 'e',
    'è': 'e',
    'ë': 'e',
    'ê': 'e',
    'í': 'i',
    'ì': 'i',
    'ï': 'i',
    'î': 'i',
    'ó': 'o',
    'ò': 'o',
    'ö': 'o',
    'ô': 'o',
    'õ': 'o',
    'ú': 'u',
    'ù': 'u',
    'ü': 'u',
    'û': 'u',
    'ñ': 'n',
    'ç': 'c',
  };
  replacements.forEach((from, to) {
    v = v.replaceAll(from, to);
  });
  return v.replaceAll(RegExp(r'[^a-z0-9]'), '');
}

String abilityKeyFor(String agentName, String abilityName) =>
    '${slugify(agentName)}:${abilitySlug(abilityName)}';

AbilityShapeConfig _merge(
  TacticalShapeType shape,
  AbilityShapeConfig? entry,
) {
  final base = _defaults[shape]!;
  if (entry != null && entry.shape == shape) {
    return AbilityShapeConfig(
      shape: shape,
      radiusMeters: entry.radiusMeters ?? base.radiusMeters,
      lengthMeters: entry.lengthMeters ?? base.lengthMeters,
      widthMeters: entry.widthMeters ?? base.widthMeters,
      angleDeg: entry.angleDeg ?? base.angleDeg,
      ringMeters: entry.ringMeters ?? base.ringMeters,
      smokeIconRatio: entry.smokeIconRatio ?? base.smokeIconRatio,
      color: entry.color ?? base.color,
    );
  }
  return AbilityShapeConfig(
    shape: shape,
    radiusMeters: base.radiusMeters,
    lengthMeters: base.lengthMeters,
    widthMeters: base.widthMeters,
    angleDeg: base.angleDeg,
    ringMeters: base.ringMeters,
    smokeIconRatio: base.smokeIconRatio,
    color: entry?.color ?? base.color,
  );
}

AbilityShapeConfig getAbilityShapeConfig(
  String agentName,
  String abilityName,
) {
  final known = abilityShapes[abilityKeyFor(agentName, abilityName)];
  final shape = known?.shape ?? TacticalShapeType.marker;
  return _merge(shape, known);
}

AbilityShapeConfig getAbilityShapeForToken(BoardToken token) {
  final known = token.abilityUuid == null
      ? null
      : abilityShapes[token.abilityUuid];
  final shape = token.abilityShape ?? known?.shape ?? TacticalShapeType.marker;
  return _merge(shape, known);
}

const double metersToFractionFactor = 0.0074;

double metersToFraction(double meters) => meters * metersToFractionFactor;

class AbilityGeometry {
  const AbilityGeometry({
    this.radius = 0,
    this.length = 0,
    this.thickness = 0,
    this.angleDeg = 0,
    this.ring = 0,
    required this.iconRadius,
  });

  final double radius;
  final double length;
  final double thickness;
  final double angleDeg;
  final double ring;
  final double iconRadius;

  double get boundingRadius => math.max(
    math.max(radius, length),
    math.max(thickness / 2, math.max(ring, iconRadius)),
  );
}

AbilityGeometry abilityGeometry(
  AbilityShapeConfig config,
  Size size, {
  double scale = 1,
  double widthMultiplier = 1,
}) {
  final minDim = size.shortestSide;
  final width = size.width;
  double meter(double value) => metersToFraction(value) * width * scale;

  final baseIcon = math.min(
    math.max(minDim * 0.012, 6.0),
    minDim * 0.014 * 0.9,
  );

  switch (config.shape) {
    case TacticalShapeType.smoke:
      final radius = config.smokeIconRatio != null
          ? math.max(
              minDim * 0.014 * config.smokeIconRatio! * scale,
              minDim * 0.012,
            )
          : math.max(meter(config.radiusMeters ?? 4.5), minDim * 0.012);
      return AbilityGeometry(radius: radius, iconRadius: baseIcon);
    case TacticalShapeType.zone:
      final radius = math.max(meter(config.radiusMeters ?? 5), minDim * 0.012);
      return AbilityGeometry(radius: radius, iconRadius: baseIcon);
    case TacticalShapeType.wall:
      final length = math.max(meter(config.lengthMeters ?? 9), minDim * 0.025);
      final thickness = math.max(
        meter(config.widthMeters ?? 0.9) *
            widthMultiplier.clamp(0.2, 6.0),
        minDim * 0.012,
      );
      return AbilityGeometry(
        length: length,
        thickness: thickness,
        iconRadius: math.min(baseIcon, thickness * 0.9),
      );
    case TacticalShapeType.cone:
      final length = math.max(meter(config.lengthMeters ?? 12), minDim * 0.03);
      return AbilityGeometry(
        length: length,
        angleDeg: config.angleDeg ?? 56,
        iconRadius: baseIcon,
      );
    case TacticalShapeType.marker:
      final ring = meter(config.ringMeters ?? 0);
      final node = math.min(math.max(minDim * 0.012, 6.0), minDim * 0.014 * 0.9);
      return AbilityGeometry(ring: ring, iconRadius: node);
  }
}
