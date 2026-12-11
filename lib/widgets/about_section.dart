import 'package:flutter/material.dart';

import '../data/agents_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

const Map<AgentRole, String> _roleDuty = {
  AgentRole.duelista:
      'Entran primero al sitio, buscan la baja y abren espacio para el equipo. '
          'Su kit premia la agresividad y la puntería.',
  AgentRole.controlador:
      'Cortan líneas de visión con humo y muros, y obligan al rival a jugar '
          'donde ellos deciden.',
  AgentRole.iniciador:
      'Recogen información y despejan ángulos con destellos y drones para que '
          'el equipo entre con ventaja.',
  AgentRole.centinela:
      'Protegen la retaguardia con trampas y vigilancia, y castigan a quien '
          'intenta rodear.',
};

const List<(String, String)> _innovations = [
  (
    'Habilidades + puntería',
    'Las habilidades ayudan, pero ninguna sustituye al disparo. Un tiro a la cabeza siempre es definitivo.',
  ),
  (
    'Gunplay limpio',
    'Moverse penaliza la precisión: para acertar hay que detenerse y apuntar. Poca vida y un tiempo de muerte bajísimo.',
  ),
  (
    'Economía por rondas',
    'Cada ronda compras armas y habilidades con créditos ganados por rendimiento. Gestionar el dinero es parte de la estrategia.',
  ),
  (
    'Gratis y en evolución',
    'Se actualiza por actos y episodios con agentes, mapas y modos nuevos. Solo se paga por cosméticos.',
  ),
];

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  AgentRole _role = AgentRole.duelista;

  @override
  Widget build(BuildContext context) {
    final roleColor = AppColors.role(_role);
    final roleCount = agents.where((agent) => agent.role == _role).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(width: 16, height: 2, color: AppColors.brass),
            const SizedBox(width: 8),
            Text('EL JUEGO', style: AppText.kicker()),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          '¿QUÉ ES\nVALORANT?',
          style: AppText.display(
            size: 38,
            weight: FontWeight.w800,
            height: 0.92,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Un shooter táctico 5v5 por equipos de Riot Games: dos escuadras de '
          'cinco se enfrentan ronda tras ronda con un único objetivo. Un equipo '
          'ataca para plantar la Spike; el otro defiende e intenta desactivarla.',
          style: AppText.body(size: 13.5, color: AppColors.paperDim, height: 1.55),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Fact(value: '5v5', label: 'equipos'),
            _Fact(value: '13', label: 'rondas'),
            _Fact(value: '${agents.length}', label: 'agentes'),
            _Fact(value: 'Gratis', label: 'acceso'),
          ],
        ),
        const SizedBox(height: 22),
        Text(
          'QUÉ LO HACE DISTINTO',
          style: AppText.display(size: 20, weight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        for (final item in _innovations) ...[
          Container(
            padding: const EdgeInsets.fromLTRB(12, 11, 12, 12),
            decoration: BoxDecoration(
              color: AppColors.ink2,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.$1.toUpperCase(),
                  style: AppText.display(
                    size: 15,
                    weight: FontWeight.w700,
                    letterSpacing: 0.4,
                    color: AppColors.brass,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.$2,
                  style: AppText.body(size: 12, color: AppColors.muted, height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 14),
        Text(
          'LOS CUATRO ROLES',
          style: AppText.display(size: 20, weight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: [
            for (final role in AgentRole.values)
              GestureDetector(
                onTap: () => setState(() => _role = role),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                  decoration: BoxDecoration(
                    color: _role == role
                        ? AppColors.role(role).withValues(alpha: 0.16)
                        : AppColors.ink2,
                    border: Border.all(
                      color: _role == role
                          ? AppColors.role(role)
                          : AppColors.line,
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    role.label.toUpperCase(),
                    style: AppText.kicker(
                      size: 10,
                      color: _role == role ? AppColors.paper : AppColors.muted,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.ink2,
            border: Border(
              left: BorderSide(color: roleColor, width: 3),
              top: const BorderSide(color: AppColors.line),
              right: const BorderSide(color: AppColors.line),
              bottom: const BorderSide(color: AppColors.line),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_role.label.toUpperCase()} · $roleCount AGENTES',
                style: AppText.kicker(size: 9.5, color: roleColor),
              ),
              const SizedBox(height: 6),
              Text(
                _roleDuty[_role]!,
                style: AppText.body(
                  size: 12.5,
                  color: AppColors.paperDim,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.ink2,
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
              size: 18,
              weight: FontWeight.w800,
              color: AppColors.brass,
            ),
          ),
          Text(label.toUpperCase(), style: AppText.kicker(size: 8.5)),
        ],
      ),
    );
  }
}
