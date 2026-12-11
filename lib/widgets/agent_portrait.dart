import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';

class AgentPortrait extends StatelessWidget {
  const AgentPortrait({
    super.key,
    required this.agent,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.topCenter,
  });

  final Agent agent;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      agent.asset,
      fit: fit,
      alignment: alignment,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) {
        return ColoredBox(
          color: AppColors.ink3,
          child: Center(
            child: Text(
              agent.initials,
              style: AppText.display(
                size: 34,
                weight: FontWeight.w800,
                color: AppColors.role(agent.role),
              ),
            ),
          ),
        );
      },
    );
  }
}
