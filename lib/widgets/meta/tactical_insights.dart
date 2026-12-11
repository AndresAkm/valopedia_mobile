import 'package:flutter/material.dart';

import '../../models/meta.dart';
import '../../theme/app_theme.dart';
import '../section_header.dart';
import 'meta_atoms.dart';

class TacticalInsightsSection extends StatelessWidget {
  const TacticalInsightsSection({
    super.key,
    required this.tierLists,
    required this.synergies,
    required this.patchNotes,
    required this.recommended,
    required this.onSelectTier,
  });

  final List<TierList> tierLists;
  final List<Synergy> synergies;
  final List<PatchNote> patchNotes;
  final TierId? recommended;
  final ValueChanged<TierId> onSelectTier;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Insights tácticos',
          eyebrow: 'SEC. 03 · Meta',
          lede:
              'La letra pequeña del parche: qué cambia según el contexto, qué dúos sostienen las ejecuciones y qué conviene vigilar.',
        ),
        const SizedBox(height: 16),
        _InsightCard(
          index: '4.1',
          title: 'Tier list por contexto',
          caption: 'Elige una lectura para marcarla en el pulso de agentes.',
          child: Column(
            children: [
              for (final list in tierLists)
                _TierBlock(
                  list: list,
                  active: recommended == list.id,
                  onSelect: () => onSelectTier(list.id),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _InsightCard(
          index: '4.2',
          title: 'Sinergias y dúos clave',
          caption: 'Combinaciones que multiplican la utilidad del equipo.',
          child: Column(
            children: [
              for (var i = 0; i < synergies.length; i++) ...[
                _SynergyBlock(synergy: synergies[i]),
                if (i < synergies.length - 1) const SizedBox(height: 16),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        _InsightCard(
          index: '4.3',
          title: 'Notas del parche 13.11',
          caption: 'Cuatro puntos para leer la rotación.',
          child: Column(
            children: [
              for (var i = 0; i < patchNotes.length; i++)
                _PatchRow(
                  index: i + 1,
                  note: patchNotes[i],
                  showDivider: i < patchNotes.length - 1,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.index,
    required this.title,
    required this.caption,
    required this.child,
  });

  final String index;
  final String title;
  final String caption;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.ink2.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                index,
                style: AppText.display(
                  size: 18,
                  color: AppColors.brass,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppText.display(size: 17, letterSpacing: 0.3),
                    ),
                    const SizedBox(height: 3),
                    Text(caption, style: AppText.body(size: 12)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _TierBlock extends StatelessWidget {
  const _TierBlock({
    required this.list,
    required this.active,
    required this.onSelect,
  });

  final TierList list;
  final bool active;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: active ? AppColors.brass.withValues(alpha: 0.08) : null,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(
          color: active ? AppColors.brass.withValues(alpha: 0.6) : AppColors.line,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: onSelect,
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          list.label.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.display(size: 15, letterSpacing: 0.6),
                        ),
                      ),
                      if (active) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.brass,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            'EN FOCO',
                            style: AppText.kicker(
                              size: 8,
                              color: AppColors.ink,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              Icon(
                active ? Icons.radio_button_checked : Icons.radio_button_off,
                size: 16,
                color: active ? AppColors.brass : AppColors.muted,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(list.caption, style: AppText.body(size: 12)),
          const SizedBox(height: 10),
          for (var i = 0; i < list.agents.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 18,
                    child: Text(
                      '${i + 1}',
                      style: AppText.kicker(size: 10, color: AppColors.muted),
                    ),
                  ),
                  AgentAvatar(
                    name: list.agents[i].name,
                    role: list.agents[i].role,
                    size: 28,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      list.agents[i].name,
                      style: AppText.body(
                        size: 13,
                        weight: FontWeight.w600,
                        color: AppColors.paper,
                      ),
                    ),
                  ),
                  MetaRoleTag(role: list.agents[i].role),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SynergyBlock extends StatelessWidget {
  const _SynergyBlock({required this.synergy});

  final Synergy synergy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < synergy.groups.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                if (i > 0)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      '+',
                      style: AppText.display(size: 16, color: AppColors.muted),
                    ),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MetaRoleTag(role: synergy.groups[i].role),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          for (final agent in synergy.groups[i].agents)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: AgentAvatar(
                                name: agent,
                                role: synergy.groups[i].role,
                                size: 30,
                              ),
                            ),
                          Expanded(
                            child: Text(
                              synergy.groups[i].agents.join(' / '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.body(
                                size: 12,
                                color: AppColors.paperDim,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        Text(
          synergy.title,
          style: AppText.display(size: 15, letterSpacing: 0.3),
        ),
        const SizedBox(height: 4),
        Text(synergy.note, style: AppText.body(size: 12.5)),
      ],
    );
  }
}

class _PatchRow extends StatelessWidget {
  const _PatchRow({
    required this.index,
    required this.note,
    required this.showDivider,
  });

  final int index;
  final PatchNote note;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.line))
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            index.toString().padLeft(2, '0'),
            style: AppText.kicker(size: 10, color: AppColors.brass),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.tag.toUpperCase(),
                  style: AppText.kicker(
                    size: 8.5,
                    color: AppColors.muted,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  note.title,
                  style: AppText.display(size: 14, letterSpacing: 0.2),
                ),
                const SizedBox(height: 3),
                Text(
                  note.body,
                  style: AppText.body(size: 12, color: AppColors.paperDim),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
