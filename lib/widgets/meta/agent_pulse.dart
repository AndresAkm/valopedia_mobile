import 'package:flutter/material.dart';

import '../../data/meta_data.dart';
import '../../models/meta.dart';
import '../../theme/app_theme.dart';
import '../section_header.dart';
import 'meta_atoms.dart';

const List<({PulseTab id, String label, String caption})> _pulseTabs = [
  (
    id: PulseTab.winRate,
    label: 'Mayor win rate',
    caption: 'Los cinco agentes que convierten más rondas en victoria.',
  ),
  (
    id: PulseTab.pickRate,
    label: 'Más jugados',
    caption: 'El top de presencia en partidas clasificatorias.',
  ),
  (
    id: PulseTab.leastPicked,
    label: 'Menos jugados',
    caption: 'Los picks con menor presencia del parche.',
  ),
];

class AgentPulseSection extends StatefulWidget {
  const AgentPulseSection({
    super.key,
    required this.stats,
    required this.focusTier,
  });

  final Map<PulseTab, List<AgentStat>> stats;
  final TierId? focusTier;

  @override
  State<AgentPulseSection> createState() => _AgentPulseSectionState();
}

class _AgentPulseSectionState extends State<AgentPulseSection> {
  PulseTab _tab = PulseTab.winRate;

  @override
  Widget build(BuildContext context) {
    final active = _pulseTabs.firstWhere((item) => item.id == _tab);
    final rows = widget.stats[_tab] ?? const [];

    TierList? focusTier;
    if (widget.focusTier != null) {
      for (final tier in tierLists) {
        if (tier.id == widget.focusTier) {
          focusTier = tier;
          break;
        }
      }
    }

    final focusNames = focusTier == null
        ? const <String>{}
        : focusTier.agents.map((agent) => agent.name).toSet();
    final focusMatches = rows.where((row) => focusNames.contains(row.name)).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Pulso de agentes',
          eyebrow: 'SEC. 02 · Meta',
          lede:
              'Rankings de win rate, pick rate y ausencias del parche ${seasonMeta.patch}. Cambia de pestaña para leer cada cara del mismo meta.',
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.ink2.withValues(alpha: 0.6),
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            children: [
              for (final tab in _pulseTabs)
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _tab = tab.id),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: tab.id == _tab
                            ? AppColors.crimson.withValues(alpha: 0.16)
                            : Colors.transparent,
                        border: Border(
                          bottom: BorderSide(
                            color: tab.id == _tab
                                ? AppColors.crimson
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            tab.label,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: AppText.kicker(
                              size: 9.5,
                              color: tab.id == _tab
                                  ? AppColors.paper
                                  : AppColors.muted,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.stats[tab.id]!.length
                                .toString()
                                .padLeft(2, '0'),
                            style: AppText.display(
                              size: 15,
                              color: tab.id == _tab
                                  ? AppColors.crimson
                                  : AppColors.muted,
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
        const SizedBox(height: 12),
        Text(active.caption, style: AppText.body(size: 12.5)),
        const SizedBox(height: 6),
        Row(
          children: [
            if (focusTier != null)
              Expanded(
                child: Text(
                  focusMatches > 0
                      ? '${focusTier.label} · $focusMatches en foco'
                      : 'Sin picks de ${focusTier.label} aquí',
                  style: AppText.kicker(
                    size: 9.5,
                    color: AppColors.brass,
                    letterSpacing: 0.6,
                  ),
                ),
              )
            else
              const Spacer(),
            Text(
              'WR · PR · K/D',
              style: AppText.kicker(size: 9, letterSpacing: 1.2),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: AppColors.ink2.withValues(alpha: 0.4),
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++)
                _AgentPulseRow(
                  index: i + 1,
                  stat: rows[i],
                  isFocus: focusNames.contains(rows[i].name),
                  showDivider: i < rows.length - 1,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AgentPulseRow extends StatelessWidget {
  const _AgentPulseRow({
    required this.index,
    required this.stat,
    required this.isFocus,
    required this.showDivider,
  });

  final int index;
  final AgentStat stat;
  final bool isFocus;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final roleColor = AppColors.role(stat.role);
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 12, 10),
      decoration: BoxDecoration(
        color: isFocus ? AppColors.brass.withValues(alpha: 0.08) : null,
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.line))
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 20,
            child: Text(
              index.toString().padLeft(2, '0'),
              style: AppText.kicker(size: 10, color: AppColors.muted),
            ),
          ),
          AgentAvatar(name: stat.name, role: stat.role, size: 38),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        stat.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.display(size: 15, letterSpacing: 0.3),
                      ),
                    ),
                    if (isFocus)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Text(
                          'EN FOCO',
                          style: AppText.kicker(
                            size: 8,
                            color: AppColors.brass,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    TrendBadge(trend: stat.trend),
                  ],
                ),
                const SizedBox(height: 3),
                MetaRoleTag(role: stat.role),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _Metric(
                        label: 'WR',
                        value: formatPct(stat.winRate),
                        ratio: stat.winRate / 100,
                        color: roleColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _Metric(
                        label: 'PR',
                        value: formatPct(stat.pickRate),
                        ratio: stat.pickRate / 100,
                        color: AppColors.steel,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _Metric(
                        label: 'K/D',
                        value: formatKd(stat.kd),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    this.ratio,
    this.color = AppColors.muted,
  });

  final String label;
  final String value;
  final double? ratio;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: AppText.kicker(size: 8, letterSpacing: 1.0),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.display(size: 12, letterSpacing: 0.2),
              ),
            ),
          ],
        ),
        if (ratio != null) ...[
          const SizedBox(height: 4),
          MetaMeter(value: ratio! * 100, max: 100, color: color),
        ],
      ],
    );
  }
}
