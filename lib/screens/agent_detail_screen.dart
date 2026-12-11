import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/agent_portrait.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/section_header.dart';

class AgentDetailScreen extends StatelessWidget {
  const AgentDetailScreen({super.key, required this.agent});

  final Agent agent;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.role(agent.role);

    return Scaffold(
      backgroundColor: AppColors.ink,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 430,
            backgroundColor: AppColors.ink,
            surfaceTintColor: Colors.transparent,
            foregroundColor: AppColors.paper,
            systemOverlayStyle: SystemUiOverlayStyle.light,
            leadingWidth: 62,
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: IconButton(
                tooltip: 'Volver',
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back_rounded, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.ink.withValues(alpha: 0.55),
                  foregroundColor: AppColors.paper,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2),
                    side: const BorderSide(color: AppColors.lineStrong),
                  ),
                ),
              ),
            ),
            title: Text(
              agent.name.toUpperCase(),
              style: AppText.display(
                size: 16,
                weight: FontWeight.w700,
                letterSpacing: 1.6,
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  AgentPortrait(agent: agent),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.ink.withValues(alpha: 0.6),
                          Colors.transparent,
                          AppColors.ink.withValues(alpha: 0.92),
                        ],
                        stops: const [0, 0.32, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 18,
                    child: Row(
                      children: [
                        RoleTag(label: agent.role.label, color: color),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            agent.origin.toUpperCase(),
                            textAlign: TextAlign.right,
                            style: AppText.kicker(
                              size: 10,
                              color: AppColors.paperDim,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 44),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                FadeSlideIn(
                  child: Text(
                    agent.name.toUpperCase(),
                    style: AppText.display(
                      size: 54,
                      weight: FontWeight.w800,
                      letterSpacing: 0.5,
                      height: 0.9,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 70),
                  child: Container(
                    padding: const EdgeInsets.only(left: 14),
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(color: color, width: 2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '"${agent.quote}"',
                          style: AppText.body(
                            size: 16,
                            weight: FontWeight.w500,
                            color: AppColors.paper,
                            height: 1.35,
                          ).copyWith(fontStyle: FontStyle.italic),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          agent.signature,
                          style: AppText.body(
                            size: 12.5,
                            color: AppColors.muted,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                _SectionLabel(text: 'Reseña', color: color),
                const SizedBox(height: 10),
                Text(
                  agent.lore,
                  style: AppText.body(
                    size: 14.5,
                    height: 1.6,
                    color: AppColors.paperDim,
                  ),
                ),
                const SizedBox(height: 28),
                _SectionLabel(text: 'Habilidades', color: color),
                const SizedBox(height: 4),
                for (var i = 0; i < agent.abilities.length; i++) ...[
                  if (i > 0) const Divider(height: 1, color: AppColors.line),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 30,
                          child: Text(
                            '${i + 1}'.padLeft(2, '0'),
                            style: AppText.kicker(
                              size: 10,
                              color: color,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                agent.abilities[i].name,
                                style: AppText.body(
                                  size: 14.5,
                                  weight: FontWeight.w500,
                                  color: AppColors.paper,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                agent.abilities[i].description,
                                style: AppText.body(
                                  size: 12,
                                  color: AppColors.muted,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(width: 5, height: 5, color: color),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                Center(
                  child: TextButton.icon(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.west_rounded, size: 16),
                    label: const Text('VOLVER AL ARCHIVO'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.muted,
                      textStyle: AppText.kicker(size: 10.5),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 16, height: 2, color: color),
        const SizedBox(width: 8),
        Text(text.toUpperCase(), style: AppText.kicker()),
      ],
    );
  }
}
