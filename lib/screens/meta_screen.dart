import 'package:flutter/material.dart';

import '../data/meta_data.dart';
import '../models/meta.dart';
import '../theme/app_theme.dart';
import '../widgets/meta/agent_pulse.dart';
import '../widgets/meta/map_pool.dart';
import '../widgets/meta/meta_atoms.dart';
import '../widgets/meta/meta_strategy_promo.dart';
import '../widgets/meta/tactical_insights.dart';

class MetaScreen extends StatefulWidget {
  const MetaScreen({super.key});

  @override
  State<MetaScreen> createState() => _MetaScreenState();
}

class _MetaScreenState extends State<MetaScreen> {
  RankFilter _rank = RankFilter.todos;
  FocusFilter _focus = FocusFilter.resumen;

  TierId? get _focusTier => switch (_focus) {
    FocusFilter.soloq => TierId.soloq,
    FocusFilter.coordinado => TierId.coordinated,
    FocusFilter.resumen => null,
  };

  TierId? get _recommended {
    if (_focus == FocusFilter.soloq) return TierId.soloq;
    if (_focus == FocusFilter.coordinado) return TierId.coordinated;
    if (_rank == RankFilter.alto) return TierId.coordinated;
    if (_rank == RankFilter.medios) return TierId.soloq;
    return null;
  }

  TierId? get _pulseFocus => _focusTier ?? _recommended;

  String get _rankLabel =>
      rankFilters.firstWhere((item) => item.id == _rank).label;

  String get _focusLabel =>
      focusFilters.firstWhere((item) => item.id == _focus).label;

  void _selectTier(TierId id) {
    setState(() {
      _focus = id == TierId.soloq
          ? FocusFilter.soloq
          : FocusFilter.coordinado;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('META', style: AppText.display(size: 18, letterSpacing: 3)),
            const SizedBox(width: 8),
            Text(
              seasonMeta.version,
              style: AppText.kicker(size: 10, letterSpacing: 1.4),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: _buildHero(),
          ),
          const SizedBox(height: 26),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _buildLens(),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: MapPoolSection(
              maps: mapPool,
              outOfRotation: mapsOutOfRotation,
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const MetaStrategyPromo(),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AgentPulseSection(
              stats: agentStats,
              focusTier: _pulseFocus,
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TacticalInsightsSection(
              tierLists: tierLists,
              synergies: synergies,
              patchNotes: patchNotes,
              recommended: _recommended,
              onSelectTier: _selectTier,
            ),
          ),
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _buildFooter(),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: AppColors.crimson,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'PULSO COMPETITIVO · SNAPSHOT NO OFICIAL',
              style: AppText.kicker(size: 9.5, letterSpacing: 1.4),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'META',
          style: AppText.display(
            size: 56,
            weight: FontWeight.w800,
            letterSpacing: 1.5,
            height: 0.9,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              seasonMeta.season,
              style: AppText.body(size: 13, color: AppColors.paperDim),
            ),
            const SizedBox(width: 6),
            Text(
              seasonMeta.version,
              style: AppText.display(size: 14, color: AppColors.brass),
            ),
            const SizedBox(width: 6),
            Text(
              '· ${seasonMeta.act}',
              style: AppText.body(size: 13, color: AppColors.muted),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'El estado del juego en un solo expediente: map pool, agentes que mueven la aguja y lecturas tácticas para la ${seasonMeta.season}.',
          style: AppText.body(size: 13.5),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Badge(label: 'Temporada', value: '${seasonMeta.season} · ${seasonMeta.version}'),
            _Badge(label: 'Acto', value: seasonMeta.act),
            _Badge(
              label: 'Parche vigente',
              value: seasonMeta.patch,
              small: seasonMeta.patchDate,
            ),
            _Badge(
              label: 'Cierre del acto',
              value: seasonMeta.reset,
              small: 'Inicio de ${seasonMeta.next}',
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Inicio del acto: ',
                style: AppText.body(size: 11.5, color: AppColors.muted),
              ),
              TextSpan(
                text: seasonMeta.actStart,
                style: AppText.body(
                  size: 11.5,
                  color: AppColors.paperDim,
                  weight: FontWeight.w600,
                ),
              ),
              TextSpan(
                text: '  ·  Reset: ',
                style: AppText.body(size: 11.5, color: AppColors.muted),
              ),
              TextSpan(
                text: seasonMeta.reset,
                style: AppText.body(
                  size: 11.5,
                  color: AppColors.paperDim,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 168,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: seasonHighlights.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) => _HighlightCard(
              index: index + 1,
              highlight: seasonHighlights[index],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLens() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.ink2.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('LENTE DE ANÁLISIS', style: AppText.kicker(size: 9.5)),
          const SizedBox(height: 4),
          Text(
            'Ajusta la lectura',
            style: AppText.display(size: 20, letterSpacing: 0.4),
          ),
          const SizedBox(height: 14),
          Text('RANGO', style: AppText.kicker(size: 9, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          _Segmented(
            options: [
              for (final item in rankFilters)
                _SegOption(
                  label: item.label,
                  hint: item.hint,
                  selected: _rank == item.id,
                  onTap: () => setState(() => _rank = item.id),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text('ENFOQUE', style: AppText.kicker(size: 9, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          _Segmented(
            options: [
              for (final item in focusFilters)
                _SegOption(
                  label: item.label,
                  selected: _focus == item.id,
                  onTap: () => setState(() => _focus = item.id),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('VISTA ACTUAL', style: AppText.kicker(size: 8.5)),
                const SizedBox(height: 4),
                Text(
                  '$_rankLabel · $_focusLabel',
                  style: AppText.display(size: 14, letterSpacing: 0.3),
                ),
                const SizedBox(height: 8),
                Text(rankRead[_rank]!, style: AppText.body(size: 12)),
                const SizedBox(height: 6),
                Text(focusRead[_focus]!, style: AppText.body(size: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 16, height: 2, color: AppColors.crimson),
            const SizedBox(width: 8),
            Text('VALOPEDIA · META', style: AppText.kicker(size: 9.5)),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Snapshot del parche ${seasonMeta.patch} (${seasonMeta.patchDate}). Los porcentajes son datos agregados de referencia y no cifras oficiales de Riot Games.',
          style: AppText.body(size: 11.5, color: AppColors.muted),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.value, this.small});

  final String label;
  final String value;
  final String? small;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 150),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.ink2.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(), style: AppText.kicker(size: 8.5)),
          const SizedBox(height: 3),
          Text(
            value,
            style: AppText.display(size: 14, letterSpacing: 0.3, height: 1.1),
          ),
          if (small != null) ...[
            const SizedBox(height: 2),
            Text(small!, style: AppText.kicker(size: 8.5)),
          ],
        ],
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({required this.index, required this.highlight});

  final int index;
  final SeasonHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final image = switch (highlight.id) {
      'agent' => agentImagePath(highlight.value),
      'weapon' => 'assets/guns/${highlight.value}.webp',
      _ => null,
    };

    return Container(
      width: 196,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.ink2,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 72,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (image != null)
                  Image.asset(
                    image,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    errorBuilder: (context, error, stack) =>
                        Container(color: AppColors.ink3),
                  )
                else
                  Container(color: AppColors.ink3),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.ink.withValues(alpha: 0.1),
                        AppColors.ink.withValues(alpha: 0.85),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 8,
                  top: 7,
                  child: Text(
                    index.toString().padLeft(2, '0'),
                    style: AppText.kicker(size: 9, letterSpacing: 1.2),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  highlight.label.toUpperCase(),
                  style: AppText.kicker(size: 8.5, letterSpacing: 1.0),
                ),
                const SizedBox(height: 2),
                Text(
                  highlight.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.display(size: 18, letterSpacing: 0.4),
                ),
                const SizedBox(height: 2),
                Text(
                  highlight.detail,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(size: 11.5, color: AppColors.paperDim),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SegOption {
  const _SegOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.hint,
  });

  final String label;
  final String? hint;
  final bool selected;
  final VoidCallback onTap;
}

class _Segmented extends StatelessWidget {
  const _Segmented({required this.options});

  final List<_SegOption> options;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        children: [
          for (final option in options)
            Expanded(
              child: InkWell(
                onTap: option.onTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: option.selected
                        ? AppColors.crimson.withValues(alpha: 0.16)
                        : Colors.transparent,
                    border: Border(
                      left: BorderSide(
                        color: option == options.first
                            ? Colors.transparent
                            : AppColors.line,
                      ),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        option.label,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: AppText.kicker(
                          size: 9.5,
                          color: option.selected
                              ? AppColors.paper
                              : AppColors.muted,
                          letterSpacing: 0.5,
                        ),
                      ),
                      if (option.hint != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          option.hint!,
                          style: AppText.kicker(
                            size: 8,
                            color: AppColors.brass,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
