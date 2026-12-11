import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.lede,
    this.trailing,
  });

  final String title;
  final String? eyebrow;
  final String? lede;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null) ...[
          Row(
            children: [
              Container(width: 16, height: 2, color: AppColors.crimson),
              const SizedBox(width: 8),
              Text(eyebrow!.toUpperCase(), style: AppText.kicker()),
            ],
          ),
          const SizedBox(height: 10),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                title.toUpperCase(),
                style: AppText.display(
                  size: 38,
                  weight: FontWeight.w800,
                  letterSpacing: 0.8,
                  height: 0.94,
                ),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: trailing!,
              ),
            ],
          ],
        ),
        if (lede != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              lede!,
              style: AppText.body(size: 13.5, color: AppColors.muted),
            ),
          ),
        ],
      ],
    );
  }
}

class RoleTag extends StatelessWidget {
  const RoleTag({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color.withValues(alpha: 0.45)),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 5, height: 5, color: color),
          const SizedBox(width: 6),
          Text(
            label.toUpperCase(),
            style: AppText.kicker(size: 9.5, color: color, letterSpacing: 1.2),
          ),
        ],
      ),
    );
  }
}

class StatPill extends StatelessWidget {
  const StatPill({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.ink2.withValues(alpha: 0.72),
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: AppText.display(
              size: 20,
              weight: FontWeight.w700,
              color: AppColors.paper,
            ),
          ),
          Text(label.toUpperCase(), style: AppText.kicker(size: 9)),
        ],
      ),
    );
  }
}
