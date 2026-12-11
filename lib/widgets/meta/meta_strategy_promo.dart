import 'package:flutter/material.dart';

import '../../data/meta_data.dart';
import '../../models/meta.dart';
import '../../models/models.dart';
import '../../screens/board_screen.dart';
import '../../theme/app_theme.dart';
import 'meta_atoms.dart';

class MetaStrategyPromo extends StatelessWidget {
  const MetaStrategyPromo({super.key});

  @override
  Widget build(BuildContext context) {
    MapMeta? featuredMap;
    for (final map in mapPool) {
      if (map.name == 'Bind') {
        featuredMap = map;
        break;
      }
    }
    featuredMap ??= mapPool.isNotEmpty ? mapPool.first : null;

    TierList? soloqTier;
    for (final tier in tierLists) {
      if (tier.id == TierId.soloq) {
        soloqTier = tier;
        break;
      }
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.ink2.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.lineStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'DEL DATO AL PLAN',
                style: AppText.kicker(size: 10, letterSpacing: 1.4),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.crimson.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(
                    color: AppColors.crimson.withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  'PARCHE ${seasonMeta.patch}',
                  style: AppText.kicker(
                    size: 8.5,
                    color: AppColors.coral,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Convierte el meta en estrategia',
            style: AppText.display(
              size: 28,
              weight: FontWeight.w800,
              letterSpacing: 0.6,
              height: 1.02,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Cruza el map pool, el pulso de agentes y las sinergias del parche para elegir qué jugar y cómo plantear la ronda.',
            style: AppText.body(size: 13),
          ),
          const SizedBox(height: 12),
          for (final line in const [
            'Mapa, bando y composición en una sola lectura',
            'Win rate, pick rate y tiers cruzados',
            'Del análisis al tablero táctico',
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.chevron_right,
                      size: 13,
                      color: AppColors.crimson,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      line,
                      style: AppText.body(size: 12.5, color: AppColors.paperDim),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const BoardScreen()),
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: AppColors.ink3,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(color: AppColors.line),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.grid_view_rounded,
                    size: 16,
                    color: AppColors.brass,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tablero táctico',
                      style: AppText.display(size: 14, letterSpacing: 0.4),
                    ),
                  ),
                  Text(
                    'ABRIR ↗',
                    style: AppText.kicker(
                      size: 8.5,
                      color: AppColors.brass,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (featuredMap != null) ...[
            const SizedBox(height: 16),
            _PromoMock(map: featuredMap, soloqTier: soloqTier),
          ],
        ],
      ),
    );
  }
}

class _PromoMock extends StatelessWidget {
  const _PromoMock({required this.map, required this.soloqTier});

  final MapMeta map;
  final TierList? soloqTier;

  @override
  Widget build(BuildContext context) {
    final compAgents = map.comp.map((slot) => slot.agents.first).toList();
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 160,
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
                        AppColors.ink.withValues(alpha: 0.35),
                        AppColors.ink.withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  top: 10,
                  child: Text(
                    'META / ${seasonMeta.version}',
                    style: AppText.kicker(
                      size: 9,
                      color: AppColors.paperDim,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: SideBadge(side: map.side),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final name in compAgents)
                        _Token(name: name, role: _roleFor(name)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'MAPA',
                      style: AppText.kicker(size: 9, letterSpacing: 1.0),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      map.name,
                      style: AppText.display(size: 14, letterSpacing: 0.4),
                    ),
                    const Spacer(),
                    Text(
                      'Comp recomendada',
                      style: AppText.kicker(size: 8.5, letterSpacing: 0.8),
                    ),
                  ],
                ),
                if (soloqTier != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'SOLOQ',
                        style: AppText.kicker(size: 9, letterSpacing: 1.0),
                      ),
                      const SizedBox(width: 8),
                      for (final agent in soloqTier!.agents)
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: _Token(name: agent.name, role: agent.role),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  AgentRole _roleFor(String name) {
    for (final slot in map.comp) {
      if (slot.agents.contains(name)) return slot.role;
    }
    return AgentRole.duelista;
  }
}

class _Token extends StatelessWidget {
  const _Token({required this.name, required this.role});

  final String name;
  final AgentRole role;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.role(role);
    return Container(
      width: 30,
      height: 30,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.ink2,
        border: Border.all(color: color.withValues(alpha: 0.8), width: 1.5),
      ),
      child: Image.asset(
        agentImagePath(name),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stack) => Icon(
          Icons.person,
          size: 16,
          color: color,
        ),
      ),
    );
  }
}
