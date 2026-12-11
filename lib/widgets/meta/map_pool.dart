import 'package:flutter/material.dart';

import '../../models/meta.dart';
import '../../theme/app_theme.dart';
import '../section_header.dart';
import 'meta_atoms.dart';

class MapPoolSection extends StatefulWidget {
  const MapPoolSection({
    super.key,
    required this.maps,
    required this.outOfRotation,
  });

  final List<MapMeta> maps;
  final List<String> outOfRotation;

  @override
  State<MapPoolSection> createState() => _MapPoolSectionState();
}

class _MapPoolSectionState extends State<MapPoolSection> {
  late String _selectedName = widget.maps.isNotEmpty ? widget.maps.first.name : '';

  @override
  Widget build(BuildContext context) {
    MapMeta? selected;
    for (final map in widget.maps) {
      if (map.name == _selectedName) {
        selected = map;
        break;
      }
    }
    selected ??= widget.maps.isNotEmpty ? widget.maps.first : null;
    final current = selected;
    final selectedIndex = current == null
        ? 0
        : widget.maps.indexWhere((m) => m.name == current.name);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Map pool activo',
          eyebrow: 'SEC. 01 · Meta',
          lede:
              'Siete escenarios en rotación competitiva. Elige un mapa para desplegar su composición, notas tácticas y tips de ronda.',
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 132,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.maps.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final map = widget.maps[index];
              final active = map.name == _selectedName;
              return _MapRailCard(
                map: map,
                index: index + 1,
                active: active,
                onTap: () => setState(() => _selectedName = map.name),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        if (current != null) _MapDetail(map: current, index: selectedIndex + 1),
        const SizedBox(height: 12),
        _OutOfRotation(names: widget.outOfRotation),
      ],
    );
  }
}

class _MapRailCard extends StatelessWidget {
  const _MapRailCard({
    required this.map,
    required this.index,
    required this.active,
    required this.onTap,
  });

  final MapMeta map;
  final int index;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        width: 148,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.ink2,
          borderRadius: BorderRadius.circular(2),
          border: Border.all(
            color: active ? AppColors.brass : AppColors.line,
            width: active ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    mapImagePath(map.name),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) =>
                        Container(color: AppColors.ink3),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.ink.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 7,
                    top: 6,
                    child: Text(
                      index.toString().padLeft(2, '0'),
                      style: AppText.kicker(
                        size: 9,
                        color: AppColors.paper,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 6,
                    top: 6,
                    child: SideBadge(side: map.side),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Text(
                map.name.toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.display(size: 14, letterSpacing: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapDetail extends StatelessWidget {
  const _MapDetail({required this.map, required this.index});

  final MapMeta map;
  final int index;

  @override
  Widget build(BuildContext context) {
    final color = sideColor(map.side);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.ink2.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  mapImagePath(map.name),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) =>
                      Container(color: AppColors.ink3),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.ink.withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  bottom: 10,
                  right: 12,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          map.name.toUpperCase(),
                          style: AppText.display(
                            size: 26,
                            weight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      SideBadge(side: map.side, large: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(map.focus, style: AppText.body(size: 13)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    border: Border.all(color: color.withValues(alpha: 0.35)),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Row(
                    children: [
                      SideBadge(side: map.side),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          map.sideNote,
                          style: AppText.body(
                            size: 12,
                            color: AppColors.paperDim,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'ROL CLAVE · ${map.dominantRole}',
                  style: AppText.kicker(size: 9.5, letterSpacing: 1.0),
                ),
                const SizedBox(height: 14),
                _BlockTitle('Composición'),
                const SizedBox(height: 8),
                for (final slot in map.comp)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 104,
                          child: MetaRoleTag(role: slot.role),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (final agent in slot.agents)
                                AgentAvatar(
                                  name: agent,
                                  role: slot.role,
                                  size: 32,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                _BlockTitle('Notas tácticas'),
                const SizedBox(height: 6),
                for (final note in map.notes) _Bullet(text: note),
                const SizedBox(height: 12),
                _BlockTitle('Tips de ronda'),
                const SizedBox(height: 6),
                for (final tip in map.roundTips) _Bullet(text: tip, accented: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BlockTitle extends StatelessWidget {
  const _BlockTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 12, height: 2, color: AppColors.brass),
        const SizedBox(width: 7),
        Text(
          text.toUpperCase(),
          style: AppText.kicker(size: 10, letterSpacing: 1.2),
        ),
      ],
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text, this.accented = false});

  final String text;
  final bool accented;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Container(
              width: 4,
              height: 4,
              color: accented ? AppColors.crimson : AppColors.muted,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppText.body(size: 12.5, color: AppColors.paperDim),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutOfRotation extends StatelessWidget {
  const _OutOfRotation({required this.names});

  final List<String> names;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: AppColors.muted,
          collapsedIconColor: AppColors.muted,
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          title: Text(
            'MAPAS FUERA DE ROTACIÓN (${names.length})',
            style: AppText.kicker(size: 10, letterSpacing: 1.0),
          ),
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final name in names)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.ink3,
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: Text(
                      name,
                      style: AppText.body(size: 12, color: AppColors.paperDim),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
