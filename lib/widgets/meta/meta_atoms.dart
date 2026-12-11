import 'package:flutter/material.dart';

import '../../models/meta.dart';
import '../../models/models.dart';
import '../../theme/app_theme.dart';

String agentImagePath(String name) => 'assets/agents/${slugify(name)}.webp';

String mapImagePath(String name) => 'assets/maps/${slugify(name)}.webp';

Color sideColor(SideBias side) => switch (side) {
  SideBias.atk => AppColors.coral,
  SideBias.def => AppColors.steel,
  SideBias.even => AppColors.muted,
};

class AgentAvatar extends StatelessWidget {
  const AgentAvatar({
    super.key,
    required this.name,
    required this.role,
    this.size = 34,
  });

  final String name;
  final AgentRole role;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.role(role);
    final fallback = name
        .replaceAll(RegExp(r'[^A-Za-z]'), '')
        .padRight(2)
        .substring(0, 2)
        .toUpperCase();

    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.ink2,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Image.asset(
        agentImagePath(name),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stack) => Center(
          child: Text(
            fallback,
            style: AppText.kicker(size: size * 0.32, color: color),
          ),
        ),
      ),
    );
  }
}

class MetaRoleTag extends StatelessWidget {
  const MetaRoleTag({super.key, required this.role});

  final AgentRole role;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.role(role);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        role.label.toUpperCase(),
        style: AppText.kicker(
          size: 8.5,
          color: color,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}

class TrendBadge extends StatelessWidget {
  const TrendBadge({super.key, required this.trend});

  final MetaTrend trend;

  @override
  Widget build(BuildContext context) {
    final color = switch (trend) {
      MetaTrend.up => AppColors.sentinel,
      MetaTrend.down => AppColors.coral,
      MetaTrend.flat => AppColors.muted,
    };
    return Tooltip(
      message: trend.label,
      child: Text(
        trend.glyph,
        style: TextStyle(
          fontFamily: 'Saira',
          fontSize: 11,
          height: 1,
          color: color,
        ),
      ),
    );
  }
}

class SideBadge extends StatelessWidget {
  const SideBadge({super.key, required this.side, this.large = false});

  final SideBias side;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final color = sideColor(side);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 10 : 7,
        vertical: large ? 4 : 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        side.label,
        style: AppText.kicker(
          size: large ? 11 : 9,
          color: color,
          letterSpacing: 1.4,
        ),
      ),
    );
  }
}

class MetaMeter extends StatelessWidget {
  const MetaMeter({
    super.key,
    required this.value,
    required this.max,
    required this.color,
  });

  final double value;
  final double max;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ratio = (value / max).clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: BorderRadius.circular(1),
      child: SizedBox(
        height: 4,
        child: Stack(
          children: [
            Container(color: AppColors.line),
            FractionallySizedBox(
              widthFactor: ratio,
              child: Container(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
