import 'package:flutter/material.dart';

import '../data/maps_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/section_header.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  GameMap _selected = maps.first;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
        children: [
          FadeSlideIn(
            child: SectionHeader(
              title: 'Mapas',
              eyebrow: 'Archivo 02',
              lede:
                  'Toca un mapa para ver su detalle: ubicación, sitios de '
                  'ataque y qué lo hace distinto.',
              trailing: Text(
                maps.length.toString().padLeft(2, '0'),
                style: AppText.display(
                  size: 30,
                  weight: FontWeight.w800,
                  color: AppColors.paper.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(child: _MapDetail(map: _selected)),
          const SizedBox(height: 24),
          Row(
            children: [
              Container(width: 16, height: 2, color: AppColors.brass),
              const SizedBox(width: 8),
              Text('TODOS LOS MAPAS', style: AppText.kicker()),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.32,
            ),
            itemCount: maps.length,
            itemBuilder: (context, index) {
              final map = maps[index];
              final active = map.name == _selected.name;
              return GestureDetector(
                onTap: () => setState(() => _selected = map),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: active ? AppColors.brass : AppColors.line,
                      width: active ? 1.5 : 1,
                    ),
                    color: AppColors.ink2,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        map.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const ColoredBox(
                          color: AppColors.ink3,
                        ),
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
                        left: 7,
                        right: 7,
                        bottom: 6,
                        child: Text(
                          map.name.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.display(
                            size: 11.5,
                            weight: FontWeight.w700,
                            letterSpacing: 0.3,
                            color: active ? AppColors.brass : AppColors.paper,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MapDetail extends StatelessWidget {
  const _MapDetail({required this.map});

  final GameMap map;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeOutCubic,
      child: Container(
        key: ValueKey(map.name),
        decoration: BoxDecoration(
          color: AppColors.ink2,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(2),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    map.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const ColoredBox(
                      color: AppColors.ink3,
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.ink.withValues(alpha: 0.15),
                          AppColors.ink.withValues(alpha: 0.85),
                        ],
                        stops: const [0.45, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 12,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Text(
                            map.name.toUpperCase(),
                            style: AppText.display(
                              size: 32,
                              weight: FontWeight.w800,
                              height: 0.9,
                            ),
                          ),
                        ),
                        for (final site in map.sites)
                          Container(
                            width: 26,
                            height: 26,
                            margin: const EdgeInsets.only(left: 6),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.ink.withValues(alpha: 0.6),
                              border: Border.all(
                                color: AppColors.brass.withValues(alpha: 0.6),
                              ),
                            ),
                            child: Text(
                              site,
                              style: AppText.display(
                                size: 13,
                                weight: FontWeight.w700,
                                color: AppColors.brass,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.place_outlined,
                        size: 13,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        map.location.toUpperCase(),
                        style: AppText.kicker(size: 9.5),
                      ),
                      const Spacer(),
                      Text(
                        '${map.sites.length} SITIOS',
                        style: AppText.kicker(size: 9, color: AppColors.brass),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    map.note,
                    style: AppText.body(
                      size: 13.5,
                      color: AppColors.paper,
                      weight: FontWeight.w500,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    map.description,
                    style: AppText.body(
                      size: 12.5,
                      color: AppColors.muted,
                      height: 1.55,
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
