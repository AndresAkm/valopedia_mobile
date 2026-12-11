import 'dart:async';

import 'package:flutter/material.dart';

import '../data/agents_data.dart';
import '../data/maps_data.dart';
import '../data/weapons_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/about_section.dart';
import '../widgets/agent_portrait.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/grid_backdrop.dart';
import '../widgets/role_filter_bar.dart';
import '../widgets/section_header.dart';
import 'agent_detail_screen.dart';
import 'board_screen.dart';
import 'meta_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.active,
    required this.onNavigate,
  });

  final bool active;
  final ValueChanged<int> onNavigate;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AgentRole? _role;
  int _page = 0;
  late final PageController _controller = PageController(viewportFraction: 0.86);
  Timer? _timer;

  List<Agent> get _featured => _role == null
      ? agents
      : agents.where((agent) => agent.role == _role).toList();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(seconds: 6),
      (_) => _autoAdvance(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _autoAdvance() {
    if (!mounted || !widget.active) return;
    final list = _featured;
    if (list.length < 2 || !_controller.hasClients) return;
    if (MediaQuery.maybeOf(context)?.disableAnimations ?? false) return;
    final next = (_page + 1) % list.length;
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 620),
      curve: Curves.easeInOutCubic,
    );
  }

  void _selectRole(AgentRole? role) {
    if (_role == role) return;
    if (_controller.hasClients) _controller.jumpToPage(0);
    setState(() {
      _role = role;
      _page = 0;
    });
  }

  void _step(int delta) {
    final list = _featured;
    if (list.length < 2 || !_controller.hasClients) return;
    var next = _page + delta;
    if (next < 0) next = list.length - 1;
    if (next >= list.length) next = 0;
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  void _openAgent(Agent agent) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AgentDetailScreen(agent: agent),
      ),
    );
  }

  void _openMeta() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const MetaScreen()),
    );
  }

  void _openBoard() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const BoardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _featured;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 34),
        children: [
          _buildHero(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: _ModuleChip(
                    title: 'Meta',
                    subtitle: 'Map pool y parche',
                    icon: Icons.insights_outlined,
                    onTap: _openMeta,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ModuleChip(
                    title: 'Tablero',
                    subtitle: 'Estrategia táctica',
                    icon: Icons.grid_view_rounded,
                    onTap: _openBoard,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
            child: FadeSlideIn(
              child: SectionHeader(
                title: 'En rotación',
                eyebrow: 'Agentes',
                lede:
                    'Desliza para explorar el archivo. Filtra por rol o abre la ficha completa de cada agente.',
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RoleFilterBar(
              selected: _role,
              onSelected: _selectRole,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 366,
            child: PageView.builder(
              controller: _controller,
              itemCount: list.length,
              onPageChanged: (index) => setState(() => _page = index),
              itemBuilder: (context, index) {
                final agent = list[index];
                return _FeaturedAgentCard(
                  agent: agent,
                  onTap: () => _openAgent(agent),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  '${(_page + 1).toString().padLeft(2, '0')} / '
                  '${list.length.toString().padLeft(2, '0')}',
                  style: AppText.kicker(size: 10.5),
                ),
                const Spacer(),
                _StepButton(
                  icon: Icons.chevron_left_rounded,
                  onTap: () => _step(-1),
                ),
                const SizedBox(width: 8),
                _StepButton(
                  icon: Icons.chevron_right_rounded,
                  onTap: () => _step(1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 34),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: FadeSlideIn(
              child: SectionHeader(
                title: 'Explora',
                eyebrow: 'Secciones',
                lede: 'Accesos directos al resto del archivo.',
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                _QuickTile(
                  index: '02',
                  title: 'Mapas',
                  subtitle: '${maps.length} mapas con detalle y sitios',
                  icon: Icons.map_outlined,
                  onTap: () => widget.onNavigate(2),
                ),
                const SizedBox(height: 10),
                _QuickTile(
                  index: '03',
                  title: 'Arsenal',
                  subtitle: '${weapons.length} armas con daño por zona',
                  icon: Icons.gps_fixed_rounded,
                  onTap: () => widget.onNavigate(3),
                ),
                const SizedBox(height: 10),
                _QuickTile(
                  index: '04',
                  title: 'Rangos',
                  subtitle: 'De Hierro a Radiante en 9 niveles',
                  icon: Icons.military_tech_outlined,
                  onTap: () => widget.onNavigate(4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 34),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: FadeSlideIn(child: AboutSection()),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: GridBackdrop(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/valorant-logo.png',
                    height: 30,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.shield_moon_outlined,
                      size: 24,
                      color: AppColors.crimson,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'VALOPEDIA',
                        style: AppText.display(
                          size: 17,
                          weight: FontWeight.w700,
                          letterSpacing: 2.2,
                        ),
                      ),
                      Text(
                        'ARCHIVO DEL PROTOCOLO',
                        style: AppText.kicker(size: 8.5, letterSpacing: 1.4),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.line),
                    ),
                    child: Text(
                      'NO OFICIAL',
                      style: AppText.kicker(size: 8.5, letterSpacing: 1.2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              FadeSlideIn(
                child: Text(
                  'ARCHIVO NO OFICIAL · VALORANT',
                  style: AppText.kicker(
                    color: AppColors.paperDim,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              FadeSlideIn(
                delay: const Duration(milliseconds: 60),
                child: Text.rich(
                  TextSpan(
                    style: AppText.display(
                      size: 56,
                      weight: FontWeight.w800,
                      letterSpacing: 0.6,
                      height: 0.88,
                    ),
                    children: const [
                      TextSpan(text: 'AGENTES,\nMAPAS Y\nARSENAL'),
                      TextSpan(
                        text: '.',
                        style: TextStyle(color: AppColors.crimson),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FadeSlideIn(
                delay: const Duration(milliseconds: 110),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Text(
                    'Consulta los ${agents.length} agentes del Protocolo, los mapas '
                    'activos, el arsenal completo y la escalera competitiva en una '
                    'sola app.',
                    style: AppText.body(
                      size: 14,
                      height: 1.55,
                      color: AppColors.paperDim,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                delay: const Duration(milliseconds: 150),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    StatPill(value: '${agents.length}', label: 'Agentes'),
                    StatPill(value: '${maps.length}', label: 'Mapas'),
                    StatPill(value: '${weapons.length}', label: 'Armas'),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              FadeSlideIn(
                delay: const Duration(milliseconds: 190),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: () => widget.onNavigate(1),
                      icon: const Icon(Icons.groups_2_outlined, size: 17),
                      label: const Text('EXPLORAR AGENTES'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.crimson,
                        foregroundColor: AppColors.paper,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2),
                        ),
                        textStyle: AppText.kicker(
                          size: 10.5,
                          letterSpacing: 1.3,
                        ),
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => widget.onNavigate(3),
                      icon: const Icon(Icons.arrow_outward_rounded, size: 16),
                      label: const Text('VER ARSENAL'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.paper,
                        side: const BorderSide(color: AppColors.lineStrong),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2),
                        ),
                        textStyle: AppText.kicker(
                          size: 10.5,
                          letterSpacing: 1.3,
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
    );
  }
}

class _FeaturedAgentCard extends StatelessWidget {
  const _FeaturedAgentCard({required this.agent, required this.onTap});

  final Agent agent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.role(agent.role);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Material(
        color: AppColors.ink2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
          side: const BorderSide(color: AppColors.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: color.withValues(alpha: 0.08),
          highlightColor: color.withValues(alpha: 0.05),
          child: Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.22),
                      AppColors.ink2,
                    ],
                  ),
                ),
              ),
              AgentPortrait(agent: agent),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      AppColors.ink.withValues(alpha: 0.15),
                      AppColors.ink.withValues(alpha: 0.95),
                    ],
                    stops: const [0.34, 0.62, 1],
                  ),
                ),
              ),
              Positioned(
                left: 12,
                top: 12,
                child: RoleTag(label: agent.role.label, color: color),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      agent.name.toUpperCase(),
                      style: AppText.display(
                        size: 32,
                        weight: FontWeight.w800,
                        letterSpacing: 0.6,
                        height: 0.9,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      agent.signature,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body(
                        size: 11.5,
                        color: AppColors.paperDim,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          'VER FICHA',
                          style: AppText.kicker(
                            size: 9.5,
                            color: color,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 13,
                          color: color,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(2),
        child: Container(
          width: 38,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.lineStrong),
          ),
          child: Icon(icon, size: 20, color: AppColors.paperDim),
        ),
      ),
    );
  }
}

class _ModuleChip extends StatelessWidget {
  const _ModuleChip({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
        side: const BorderSide(color: AppColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 18, color: AppColors.brass),
              const SizedBox(height: 8),
              Text(
                title.toUpperCase(),
                style: AppText.display(
                  size: 15,
                  weight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.body(size: 10.5, color: AppColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.index,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String index;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
        side: const BorderSide(color: AppColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Text(
                index,
                style: AppText.display(
                  size: 26,
                  weight: FontWeight.w800,
                  color: AppColors.paper.withValues(alpha: 0.14),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppText.display(
                        size: 17,
                        weight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: AppText.body(
                        size: 11.5,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(icon, size: 16, color: AppColors.muted),
              const SizedBox(width: 6),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 15,
                color: AppColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
