import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../data/weapons_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/section_header.dart';

const List<String> _penLabels = ['Baja', 'Media', 'Alta'];

class ArsenalScreen extends StatefulWidget {
  const ArsenalScreen({super.key});

  @override
  State<ArsenalScreen> createState() => _ArsenalScreenState();
}

class _ArsenalScreenState extends State<ArsenalScreen> {
  Weapon _selected = weapons.first;
  BodyPart _part = BodyPart.body;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
        children: [
          FadeSlideIn(
            child: SectionHeader(
              title: 'Arsenal',
              eyebrow: 'Archivo 03',
              lede:
                  'Elige un arma para ver su ficha: daño por zona, cadencia, '
                  'penetración y cargador.',
              trailing: Text(
                weapons.length.toString().padLeft(2, '0'),
                style: AppText.display(
                  size: 30,
                  weight: FontWeight.w800,
                  color: AppColors.paper.withValues(alpha: 0.35),
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            child: _WeaponDetail(
              weapon: _selected,
              part: _part,
              onPart: (part) => setState(() => _part = part),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Container(width: 16, height: 2, color: AppColors.brass),
              const SizedBox(width: 8),
              Text('ARMAMENTO', style: AppText.kicker()),
            ],
          ),
          const SizedBox(height: 12),
          _WeaponGrid(
            selected: _selected,
            onSelect: (weapon) => setState(() => _selected = weapon),
          ),
          const SizedBox(height: 18),
          Text(
            'Los valores de daño son una referencia por disparo y varían con '
            'la distancia.',
            style: AppText.body(size: 11, color: AppColors.muted, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _WeaponDetail extends StatelessWidget {
  const _WeaponDetail({
    required this.weapon,
    required this.part,
    required this.onPart,
  });

  final Weapon weapon;
  final BodyPart part;
  final ValueChanged<BodyPart> onPart;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.ink2,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 148,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.2, -0.4),
                radius: 1.2,
                colors: [
                  AppColors.coral.withValues(alpha: 0.14),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(child: _WeaponImage(weapon: weapon, height: 104)),
          ),
          const Divider(height: 1, color: AppColors.line),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      weapon.category.label.toUpperCase(),
                      style: AppText.kicker(size: 9.5, color: AppColors.brass),
                    ),
                    const Spacer(),
                    Text(
                      weapon.priceLabel.toUpperCase(),
                      style: AppText.display(
                        size: 15,
                        weight: FontWeight.w700,
                        color: AppColors.coral,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  weapon.name.toUpperCase(),
                  style: AppText.display(
                    size: 30,
                    weight: FontWeight.w800,
                    height: 0.95,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  weapon.description,
                  style: AppText.body(
                    size: 12.5,
                    color: AppColors.paperDim,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(width: 14, height: 2, color: AppColors.coral),
                    const SizedBox(width: 8),
                    Text('DAÑO POR ZONA', style: AppText.kicker(size: 9.5)),
                  ],
                ),
                const SizedBox(height: 12),
                _Mannequin(damage: weapon.damage, part: part, onPart: onPart),
                const SizedBox(height: 18),
                _StatRow(
                  label: 'Cadencia',
                  value: weapon.stats.fireRate,
                  max: maxFireRate,
                  display:
                      '${weapon.stats.fireRate % 1 == 0 ? weapon.stats.fireRate.toInt() : weapon.stats.fireRate}/${'s'}',
                ),
                _StatRow(
                  label: 'Penetración',
                  value: weapon.stats.penetration.toDouble(),
                  max: maxPenetration.toDouble(),
                  display: _penLabels[weapon.stats.penetration - 1],
                ),
                _StatRow(
                  label: 'Cargador',
                  value: weapon.stats.magazine.toDouble(),
                  max: maxMagazine.toDouble(),
                  display: '${weapon.stats.magazine}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeaponImage extends StatelessWidget {
  const _WeaponImage({required this.weapon, required this.height});

  final Weapon weapon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 9, sigmaY: 9),
            child: Image.asset(
              weapon.image,
              height: height * 0.86,
              fit: BoxFit.contain,
              color: Colors.black.withValues(alpha: 0.6),
              colorBlendMode: BlendMode.srcIn,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
          Image.asset(
            weapon.image,
            height: height,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Icon(
              Icons.gps_fixed_rounded,
              size: 40,
              color: AppColors.muted.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _Mannequin extends StatelessWidget {
  const _Mannequin({
    required this.damage,
    required this.part,
    required this.onPart,
  });

  final WeaponDamage damage;
  final BodyPart part;
  final ValueChanged<BodyPart> onPart;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _zone(BodyPart.head),
            const SizedBox(height: 3),
            _zone(BodyPart.body),
            const SizedBox(height: 3),
            _zone(BodyPart.legs),
          ],
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            children: [
              for (final p in BodyPart.values) ...[
                _DamageRow(
                  part: p,
                  value: damage.forPart(p),
                  active: part == p,
                  onTap: () => onPart(p),
                ),
                if (p != BodyPart.values.last) const SizedBox(height: 6),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _zone(BodyPart p) {
    final active = part == p;
    final fill = active
        ? AppColors.coral.withValues(alpha: 0.85)
        : AppColors.ink3;
    final border = active ? AppColors.coral : AppColors.lineStrong;
    final textColor = active ? AppColors.ink : AppColors.paper;

    Widget shape;
    switch (p) {
      case BodyPart.head:
        shape = Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: fill,
            shape: BoxShape.circle,
            border: Border.all(color: border),
          ),
        );
      case BodyPart.body:
        shape = Container(
          width: 46,
          height: 48,
          decoration: BoxDecoration(
            color: fill,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      case BodyPart.legs:
        shape = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 16,
              height: 42,
              decoration: BoxDecoration(
                color: fill,
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 16,
              height: 42,
              decoration: BoxDecoration(
                color: fill,
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        );
    }

    return GestureDetector(
      onTap: () => onPart(p),
      child: Stack(
        alignment: Alignment.center,
        children: [
          shape,
          Text(
            '${damage.forPart(p)}',
            style: AppText.display(
              size: 12,
              weight: FontWeight.w800,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _DamageRow extends StatelessWidget {
  const _DamageRow({
    required this.part,
    required this.value,
    required this.active,
    required this.onTap,
  });

  final BodyPart part;
  final int value;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: active ? AppColors.ink3 : Colors.transparent,
          border: Border.all(
            color: active ? AppColors.coral : AppColors.line,
          ),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Row(
          children: [
            Text(
              part.label.toUpperCase(),
              style: AppText.kicker(
                size: 9.5,
                color: active ? AppColors.paper : AppColors.muted,
              ),
            ),
            const Spacer(),
            Text(
              '$value',
              style: AppText.display(
                size: 15,
                weight: FontWeight.w800,
                color: active ? AppColors.coral : AppColors.paperDim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.label,
    required this.value,
    required this.max,
    required this.display,
  });

  final String label;
  final double value;
  final double max;
  final String display;

  @override
  Widget build(BuildContext context) {
    final ratio = (value / max).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: 84,
            child: Text(
              label.toUpperCase(),
              style: AppText.kicker(size: 9.5),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SizedBox(
                  height: 6,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const ColoredBox(color: AppColors.ink3),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: ratio),
                        duration: const Duration(milliseconds: 520),
                        curve: Curves.easeOutCubic,
                        builder: (context, v, _) {
                          return Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              width: constraints.maxWidth * v,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [AppColors.coral, Color(0xFFFF8087)],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 48,
            child: Text(
              display,
              textAlign: TextAlign.right,
              style: AppText.body(
                size: 11.5,
                color: AppColors.paper,
                weight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeaponGrid extends StatelessWidget {
  const _WeaponGrid({required this.selected, required this.onSelect});

  final Weapon selected;
  final ValueChanged<Weapon> onSelect;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.1,
      ),
      itemCount: weapons.length,
      itemBuilder: (context, index) {
        final weapon = weapons[index];
        final active = weapon.id == selected.id;
        return GestureDetector(
          onTap: () => onSelect(weapon),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 7),
            decoration: BoxDecoration(
              color: active ? AppColors.ink3 : AppColors.ink2,
              border: Border.all(
                color: active ? AppColors.coral : AppColors.line,
              ),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(
                      weapon.image,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.gps_fixed_rounded,
                        size: 22,
                        color: AppColors.muted.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  weapon.name.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppText.display(
                    size: 10.5,
                    weight: FontWeight.w700,
                    letterSpacing: 0.4,
                    color: active ? AppColors.paper : AppColors.paperDim,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
