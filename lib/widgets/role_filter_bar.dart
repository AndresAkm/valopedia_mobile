import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';

class RoleFilterBar extends StatelessWidget {
  const RoleFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
    this.counts,
    this.allLabel = 'Todos',
  });

  final AgentRole? selected;
  final ValueChanged<AgentRole?> onSelected;
  final Map<AgentRole?, int>? counts;
  final String allLabel;

  @override
  Widget build(BuildContext context) {
    final entries = <(AgentRole?, String, Color)>[
      (null, allLabel, AppColors.paper),
      for (final role in AgentRole.values)
        (role, role.label, AppColors.role(role)),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final entry in entries)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _FilterChip(
                label: entry.$2,
                color: entry.$3,
                count: counts?[entry.$1],
                selected: selected == entry.$1,
                onTap: () => onSelected(entry.$1),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(2),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? color.withValues(alpha: 0.16) : AppColors.ink2,
            border: Border.all(
              color: selected ? color : AppColors.line,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Container(width: 5, height: 5, color: color),
                const SizedBox(width: 6),
              ],
              Text(
                label.toUpperCase(),
                style: AppText.kicker(
                  size: 10.5,
                  letterSpacing: 1,
                  color: selected ? AppColors.paper : AppColors.muted,
                ),
              ),
              if (count != null) ...[
                const SizedBox(width: 6),
                Text(
                  '$count',
                  style: AppText.kicker(size: 9.5, color: AppColors.muted),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
