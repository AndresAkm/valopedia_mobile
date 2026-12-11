import '../models/board.dart';

class BoardMapOption {
  const BoardMapOption({required this.name, required this.asset});

  final String name;
  final String asset;
}

const List<BoardMapOption> boardMaps = [
  BoardMapOption(
    name: 'Summit',
    asset: 'assets/maps_cenitals/summit_cenital.png',
  ),
  BoardMapOption(
    name: 'Corrode',
    asset: 'assets/maps_cenitals/corrode_cenital.png',
  ),
  BoardMapOption(
    name: 'Abyss',
    asset: 'assets/maps_cenitals/abyss_cenital.png',
  ),
  BoardMapOption(name: 'Bind', asset: 'assets/maps_cenitals/bind_cenital.png'),
  BoardMapOption(
    name: 'Haven',
    asset: 'assets/maps_cenitals/haven_cenital.png',
  ),
  BoardMapOption(
    name: 'Lotus',
    asset: 'assets/maps_cenitals/lotus_cenital.png',
  ),
  BoardMapOption(
    name: 'Sunset',
    asset: 'assets/maps_cenitals/sunset_cenital.png',
  ),
];

const List<String> drawColors = [
  '#ede7db',
  '#ffffff',
  '#b23a36',
  '#ff6b6b',
  '#b98b4e',
  '#e0a24b',
  '#f2c94c',
  '#4c7a8c',
  '#3f8efc',
  '#5e8c6a',
  '#4cd97b',
  '#a678ff',
  '#ff8a5c',
];

const List<double> strokeWidths = [0.004, 0.0075, 0.012];

class MarkerPreset {
  const MarkerPreset({
    required this.type,
    required this.label,
    required this.description,
    required this.color,
    required this.repeatable,
  });

  final MarkerType type;
  final String label;
  final String description;
  final String color;
  final bool repeatable;
}

const List<MarkerPreset> markerPresets = [
  MarkerPreset(
    type: MarkerType.spike,
    label: 'Spike',
    description: 'Marcar la posición de la Spike',
    color: '#ffffff',
    repeatable: false,
  ),
  MarkerPreset(
    type: MarkerType.caution,
    label: 'Precaución',
    description: 'Peligro o presencia enemiga en el punto marcado',
    color: '#ff4b3e',
    repeatable: true,
  ),
  MarkerPreset(
    type: MarkerType.watching,
    label: 'Vigilando',
    description: 'Cubriendo o mirando esa zona',
    color: '#a678ff',
    repeatable: true,
  ),
  MarkerPreset(
    type: MarkerType.support,
    label: 'Necesito apoyo',
    description: 'Pide ayuda o refuerzos en esa posición',
    color: '#ffc94d',
    repeatable: true,
  ),
  MarkerPreset(
    type: MarkerType.mark,
    label: 'A mi señal',
    description: 'Coordina una entrada o avance hacia el lugar',
    color: '#ffc94d',
    repeatable: true,
  ),
  MarkerPreset(
    type: MarkerType.dead,
    label: 'Muerto',
    description: 'Marca a un personaje eliminado',
    color: '#ff4b3e',
    repeatable: true,
  ),
  MarkerPreset(
    type: MarkerType.anchor,
    label: 'Ancla',
    description: 'Punto de anclaje o referencia fija',
    color: '#4dd0e1',
    repeatable: true,
  ),
];
