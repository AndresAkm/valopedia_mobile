import 'models.dart';

enum MetaTrend { up, down, flat }

extension MetaTrendX on MetaTrend {
  String get glyph => switch (this) {
    MetaTrend.up => '▲',
    MetaTrend.down => '▼',
    MetaTrend.flat => '—',
  };

  String get label => switch (this) {
    MetaTrend.up => 'Tendencia al alza',
    MetaTrend.down => 'Tendencia a la baja',
    MetaTrend.flat => 'Tendencia estable',
  };
}

enum SideBias { atk, def, even }

extension SideBiasX on SideBias {
  String get label => switch (this) {
    SideBias.atk => 'ATK',
    SideBias.def => 'DEF',
    SideBias.even => 'EQ',
  };
}

enum RankFilter { todos, alto, medios }

enum FocusFilter { resumen, soloq, coordinado }

enum PulseTab { winRate, pickRate, leastPicked }

enum TierId { soloq, coordinated }

extension TierIdX on TierId {
  String get label => switch (this) {
    TierId.soloq => 'SoloQ',
    TierId.coordinated => 'Coordinado / Premier',
  };
}

AgentRole roleFromLabel(String label) =>
    AgentRole.values.firstWhere((role) => role.label == label);

class RankFilterOption {
  const RankFilterOption({required this.id, required this.label, this.hint});

  final RankFilter id;
  final String label;
  final String? hint;
}

class FocusFilterOption {
  const FocusFilterOption({required this.id, required this.label});

  final FocusFilter id;
  final String label;
}

class SeasonInfo {
  const SeasonInfo({
    required this.season,
    required this.version,
    required this.act,
    required this.patch,
    required this.patchDate,
    required this.actStart,
    required this.reset,
    required this.next,
  });

  final String season;
  final String version;
  final String act;
  final String patch;
  final String patchDate;
  final String actStart;
  final String reset;
  final String next;
}

class SeasonHighlight {
  const SeasonHighlight({
    required this.id,
    required this.label,
    required this.value,
    required this.detail,
    required this.meta,
  });

  final String id;
  final String label;
  final String value;
  final String detail;
  final String meta;
}

class AgentStat {
  const AgentStat({
    required this.name,
    required this.role,
    required this.winRate,
    required this.pickRate,
    required this.kd,
    required this.trend,
  });

  final String name;
  final AgentRole role;
  final double winRate;
  final double pickRate;
  final double kd;
  final MetaTrend trend;
}

class CompSlot {
  const CompSlot({required this.role, required this.agents});

  final AgentRole role;
  final List<String> agents;
}

class MapMeta {
  const MapMeta({
    required this.name,
    required this.focus,
    required this.side,
    required this.sideNote,
    required this.dominantRole,
    required this.comp,
    required this.notes,
    required this.roundTips,
  });

  final String name;
  final String focus;
  final SideBias side;
  final String sideNote;
  final String dominantRole;
  final List<CompSlot> comp;
  final List<String> notes;
  final List<String> roundTips;
}

class TierAgent {
  const TierAgent({required this.name, required this.role});

  final String name;
  final AgentRole role;
}

class TierList {
  const TierList({
    required this.id,
    required this.label,
    required this.caption,
    required this.agents,
  });

  final TierId id;
  final String label;
  final String caption;
  final List<TierAgent> agents;
}

class SynergyGroup {
  const SynergyGroup({required this.role, required this.agents});

  final AgentRole role;
  final List<String> agents;
}

class Synergy {
  const Synergy({
    required this.id,
    required this.title,
    required this.note,
    required this.groups,
  });

  final String id;
  final String title;
  final String note;
  final List<SynergyGroup> groups;
}

class PatchNote {
  const PatchNote({
    required this.tag,
    required this.title,
    required this.body,
  });

  final String tag;
  final String title;
  final String body;
}

String formatPct(double value) =>
    '${value.toStringAsFixed(2).replaceAll('.', ',')}%';

String formatKd(double value) => value.toStringAsFixed(2).replaceAll('.', ',');
