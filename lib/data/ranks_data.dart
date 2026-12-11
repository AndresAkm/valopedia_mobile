import '../models/models.dart';

const String allRanksImage = 'assets/ranks/all-ranks.png';

const List<RankTier> ranks = [
  RankTier(
    name: 'Hierro',
    subtiers: 3,
    note: 'El punto de partida.',
    icon: 'assets/ranks/iron.webp',
  ),
  RankTier(
    name: 'Bronce',
    subtiers: 3,
    note: 'Primeros hábitos de equipo.',
    icon: 'assets/ranks/bronze.webp',
  ),
  RankTier(
    name: 'Plata',
    subtiers: 3,
    note: 'Puntería y economía empiezan a ordenarse.',
    icon: 'assets/ranks/silver.webp',
  ),
  RankTier(
    name: 'Oro',
    subtiers: 3,
    note: 'Rondas ganadas con utilidad, no solo aim.',
    icon: 'assets/ranks/gold.webp',
  ),
  RankTier(
    name: 'Platino',
    subtiers: 3,
    note: 'Coordinación constante por rol.',
    icon: 'assets/ranks/platinum.webp',
  ),
  RankTier(
    name: 'Diamante',
    subtiers: 3,
    note: 'Ejecución y timing afinados.',
    icon: 'assets/ranks/diamond.webp',
  ),
  RankTier(
    name: 'Ascendente',
    subtiers: 3,
    note: 'Lectura de mapa y adaptación rápida.',
    icon: 'assets/ranks/ascendant.webp',
  ),
  RankTier(
    name: 'Inmortal',
    subtiers: 3,
    note: 'Margen de error mínimo.',
    icon: 'assets/ranks/immortal.webp',
  ),
  RankTier(
    name: 'Radiante',
    subtiers: 1,
    note: 'La cima: un único grupo.',
    icon: 'assets/ranks/radiant.png',
  ),
];

const List<String> rankOrder = [
  'Hierro',
  'Bronce',
  'Plata',
  'Oro',
  'Platino',
  'Diamante',
  'Ascendente',
  'Inmortal',
  'Radiante',
];

// Distribución de jugadores por región (V26 Acto 6, datos no oficiales).
const List<RankRegion> rankRegions = [
  RankRegion(
    id: 'global',
    label: 'Global',
    values: {
      'Hierro': 4.3,
      'Bronce': 13.9,
      'Plata': 19.1,
      'Oro': 22.4,
      'Platino': 19.3,
      'Diamante': 13.1,
      'Ascendente': 6.5,
      'Inmortal': 1.4,
      'Radiante': 0.04,
    },
  ),
  RankRegion(
    id: 'eu',
    label: 'Europa',
    values: {
      'Hierro': 4.4,
      'Bronce': 14.2,
      'Plata': 19.2,
      'Oro': 22.1,
      'Platino': 19.0,
      'Diamante': 13.0,
      'Ascendente': 6.6,
      'Inmortal': 1.5,
      'Radiante': 0.02,
    },
  ),
  RankRegion(
    id: 'na',
    label: 'Norteamérica',
    values: {
      'Hierro': 4.5,
      'Bronce': 14.3,
      'Plata': 19.7,
      'Oro': 22.0,
      'Platino': 18.7,
      'Diamante': 12.9,
      'Ascendente': 6.5,
      'Inmortal': 1.4,
      'Radiante': 0.05,
    },
  ),
  RankRegion(
    id: 'latam',
    label: 'Latinoamérica',
    values: {
      'Hierro': 4.8,
      'Bronce': 14.0,
      'Plata': 19.4,
      'Oro': 22.2,
      'Platino': 18.8,
      'Diamante': 12.8,
      'Ascendente': 6.5,
      'Inmortal': 1.5,
      'Radiante': 0.1,
    },
  ),
  RankRegion(
    id: 'ap',
    label: 'Asia-Pacífico',
    values: {
      'Hierro': 4.2,
      'Bronce': 13.7,
      'Plata': 18.9,
      'Oro': 22.7,
      'Platino': 19.6,
      'Diamante': 13.1,
      'Ascendente': 6.4,
      'Inmortal': 1.4,
      'Radiante': 0.02,
    },
  ),
];
