import 'package:flutter/material.dart';

import '../data/agents_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/agent_portrait.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/role_filter_bar.dart';
import '../widgets/section_header.dart';
import 'agent_detail_screen.dart';

class AgentsScreen extends StatefulWidget {
  const AgentsScreen({super.key});

  @override
  State<AgentsScreen> createState() => _AgentsScreenState();
}

class _AgentsScreenState extends State<AgentsScreen> {
  AgentRole? _filter;

  List<Agent> get _visible => _filter == null
      ? agents
      : agents.where((agent) => agent.role == _filter).toList();

  Map<AgentRole?, int> get _counts => {
    null: agents.length,
    for (final role in AgentRole.values)
      role: agents.where((agent) => agent.role == role).length,
  };

  int _columns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return 5;
    if (width >= 640) return 4;
    if (width >= 460) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: FadeSlideIn(
              child: SectionHeader(
                title: 'Agentes',
                eyebrow: 'Archivo 01',
                lede:
                    'Los 27 agentes del Protocolo, con su rol, origen, reseña y habilidades.',
                trailing: Text(
                  visible.length.toString().padLeft(2, '0'),
                  style: AppText.display(
                    size: 30,
                    weight: FontWeight.w800,
                    color: AppColors.paper.withValues(alpha: 0.35),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RoleFilterBar(
              selected: _filter,
              counts: _counts,
              onSelected: (role) => setState(() => _filter = role),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              child: GridView.builder(
                key: ValueKey(_filter),
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _columns(context),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                itemCount: visible.length,
                itemBuilder: (context, index) {
                  return FadeSlideIn(
                    delay: Duration(milliseconds: (index % 10) * 30),
                    offset: 12,
                    child: _AgentTile(agent: visible[index]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AgentTile extends StatelessWidget {
  const _AgentTile({required this.agent});

  final Agent agent;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.role(agent.role);

    return Material(
      color: AppColors.ink2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
        side: const BorderSide(color: AppColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => AgentDetailScreen(agent: agent),
            ),
          );
        },
        splashColor: color.withValues(alpha: 0.08),
        highlightColor: color.withValues(alpha: 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ColoredBox(
                color: AppColors.ink3,
                child: AgentPortrait(agent: agent),
              ),
            ),
            Container(height: 2, color: color.withValues(alpha: 0.6)),
            Padding(
              padding: const EdgeInsets.fromLTRB(9, 8, 9, 9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    agent.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.display(
                      size: 15.5,
                      weight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    agent.role.label.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.kicker(
                      size: 8.5,
                      letterSpacing: 0.8,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
