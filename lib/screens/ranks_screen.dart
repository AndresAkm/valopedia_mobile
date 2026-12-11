import 'package:flutter/material.dart';

import '../data/ranks_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/section_header.dart';

String _fmt(double pct) => pct >= 1 ? pct.toStringAsFixed(1) : pct.toStringAsFixed(2);

RankTier _tierFor(String name) =>
    ranks.firstWhere((rank) => rank.name == name, orElse: () => ranks.first);

class RanksScreen extends StatefulWidget {
  const RanksScreen({super.key});

  @override
  State<RanksScreen> createState() => _RanksScreenState();
}

class _RanksScreenState extends State<RanksScreen> {
  RankRegion _region = rankRegions.first;

  @override
  Widget build(BuildContext context) {
    final summit = ranks.last;
    final lower = ranks.sublist(0, ranks.length - 1);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
        children: [
          FadeSlideIn(
            child: SectionHeader(
              title: 'Rangos',
              eyebrow: 'Archivo 04',
              lede:
                  'La escalera competitiva, de Hierro a Radiante, y cómo se '
                  'reparte la población entre niveles.',
              trailing: Text(
                ranks.length.toString().padLeft(2, '0'),
                style: AppText.display(
                  size: 30,
                  weight: FontWeight.w800,
                  color: AppColors.paper.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          for (var i = 0; i < lower.length; i++)
            FadeSlideIn(
              delay: Duration(milliseconds: i * 40),
              child: _RankCard(rank: lower[i]),
            ),
          FadeSlideIn(
            delay: const Duration(milliseconds: 360),
            child: _SummitCard(rank: summit),
          ),
          const SizedBox(height: 26),
          FadeSlideIn(child: _DistributionCard(region: _region, onRegion: (r) => setState(() => _region = r))),
        ],
      ),
    );
  }
}

class _RankCard extends StatelessWidget {
  const _RankCard({required this.rank});

  final RankTier rank;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
      decoration: BoxDecoration(
        color: AppColors.ink2,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 44,
            child: Image.asset(
              rank.icon,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Icon(
                Icons.military_tech_outlined,
                size: 22,
                color: AppColors.muted,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rank.name.toUpperCase(),
                  style: AppText.display(
                    size: 19,
                    weight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  rank.note,
                  style: AppText.body(size: 11, color: AppColors.muted, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < rank.subtiers; i++)
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.only(left: 3),
                      color: AppColors.paperDim.withValues(alpha: 0.45),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text('${rank.subtiers} DIVISIONES', style: AppText.kicker(size: 8)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummitCard extends StatelessWidget {
  const _SummitCard({required this.rank});

  final RankTier rank;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.brass.withValues(alpha: 0.18),
            AppColors.ink2,
          ],
        ),
        border: Border.all(color: AppColors.brass.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: Image.asset(
              rank.icon,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Icon(
                Icons.military_tech_rounded,
                size: 30,
                color: AppColors.brass,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LA CIMA',
                  style: AppText.kicker(size: 8.5, color: AppColors.brass),
                ),
                const SizedBox(height: 2),
                Text(
                  rank.name.toUpperCase(),
                  style: AppText.display(
                    size: 26,
                    weight: FontWeight.w800,
                    color: AppColors.brass,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  rank.note,
                  style: AppText.body(size: 11, color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DistributionCard extends StatelessWidget {
  const _DistributionCard({required this.region, required this.onRegion});

  final RankRegion region;
  final ValueChanged<RankRegion> onRegion;

  @override
  Widget build(BuildContext context) {
    final maxPct = rankOrder
        .map((name) => region.values[name] ?? 0)
        .reduce((a, b) => a > b ? a : b);
    final mostCommon = rankOrder.reduce(
      (best, name) => (region.values[name] ?? 0) > (region.values[best] ?? 0)
          ? name
          : best,
    );
    final immortalOrAbove =
        (region.values['Inmortal'] ?? 0) + (region.values['Radiante'] ?? 0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.ink2,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DISTRIBUCIÓN DE JUGADORES',
            style: AppText.display(size: 18, weight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            'Porcentaje de la población clasificatoria (V26 · Acto 6, datos no oficiales).',
            style: AppText.body(size: 11, color: AppColors.muted, height: 1.4),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
            decoration: const BoxDecoration(
              color: AppColors.ink,
              border: Border(
                left: BorderSide(color: AppColors.brass, width: 2),
              ),
            ),
            child: Wrap(
              spacing: 14,
              runSpacing: 6,
              children: [
                _SummaryBit(
                  label: 'Rank más común',
                  value: '$mostCommon · ${_fmt(region.values[mostCommon] ?? 0)}%',
                ),
                _SummaryBit(
                  label: 'Inmortal o superior',
                  value: '${_fmt(immortalOrAbove)}%',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              for (final r in rankRegions)
                _RegionChip(
                  label: r.label,
                  selected: r.id == region.id,
                  onTap: () => onRegion(r),
                ),
            ],
          ),
          const SizedBox(height: 14),
          for (final name in rankOrder) ...[
            _DistBar(
              rank: _tierFor(name),
              pct: region.values[name] ?? 0,
              maxPct: maxPct,
            ),
            if (name != rankOrder.last) const SizedBox(height: 7),
          ],
        ],
      ),
    );
  }
}

class _SummaryBit extends StatelessWidget {
  const _SummaryBit({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label.toUpperCase(), style: AppText.kicker(size: 8.5)),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppText.display(
            size: 15,
            weight: FontWeight.w700,
            color: AppColors.brass,
          ),
        ),
      ],
    );
  }
}

class _RegionChip extends StatelessWidget {
  const _RegionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.brass.withValues(alpha: 0.16)
              : AppColors.ink2,
          border: Border.all(
            color: selected ? AppColors.brass : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Text(
          label.toUpperCase(),
          style: AppText.kicker(
            size: 9.5,
            letterSpacing: 0.8,
            color: selected ? AppColors.paper : AppColors.muted,
          ),
        ),
      ),
    );
  }
}

class _DistBar extends StatelessWidget {
  const _DistBar({
    required this.rank,
    required this.pct,
    required this.maxPct,
  });

  final RankTier rank;
  final double pct;
  final double maxPct;

  @override
  Widget build(BuildContext context) {
    final ratio = maxPct == 0 ? 0.0 : (pct / maxPct).clamp(0.0, 1.0);

    return Row(
      children: [
        SizedBox(
          width: 26,
          height: 26,
          child: Image.asset(
            rank.icon,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 74,
          child: Text(
            rank.name.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.kicker(size: 9),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                height: 9,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const ColoredBox(color: AppColors.ink3),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: ratio),
                      duration: const Duration(milliseconds: 420),
                      curve: Curves.easeOutCubic,
                      builder: (context, v, _) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            width: constraints.maxWidth * v,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [AppColors.brass, Color(0xFFD9B077)],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 40,
          child: Text(
            '${_fmt(pct)}%',
            textAlign: TextAlign.right,
            style: AppText.body(
              size: 10.5,
              color: AppColors.paper,
              weight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
