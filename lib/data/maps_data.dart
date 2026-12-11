import '../models/models.dart';

const List<GameMap> maps = [
  GameMap(
    name: 'Ascent',
    location: 'Italia',
    sites: ['A', 'B'],
    note: 'Pasillos abiertos y un medio que decide el mapa.',
    description:
        'Una plaza italiana sin mecánicas especiales: el medio conecta ambos sitios y quien lo controla domina la partida. Es el mapa clásico para aprender a atacar y a defender.',
    image: 'assets/maps/ascent.webp',
  ),
  GameMap(
    name: 'Bind',
    location: 'Marruecos',
    sites: ['A', 'B'],
    note: 'Sin medio: dos teleportes conectan los sitios.',
    description:
        'En una ciudad marroquí, dos teleportes unen los sitios y cambian por completo las rotaciones. Quien vigila los portales manda sobre el flanco.',
    image: 'assets/maps/bind.webp',
  ),
  GameMap(
    name: 'Haven',
    location: 'Bután',
    sites: ['A', 'B', 'C'],
    note: 'El único mapa con tres sitios de ataque.',
    description:
        'Un monasterio butanés con tres puntos a defender. La defensa debe repartirse entre tres frentes y el ataque puede elegir por dónde golpear.',
    image: 'assets/maps/haven.webp',
  ),
  GameMap(
    name: 'Split',
    location: 'Japón',
    sites: ['A', 'B'],
    note: 'Torres y cuerdas verticales sobre un medio cerrado.',
    description:
        'Calles japonesas con altura y cuerdas en un medio apretado. Favorece la utilidad y los flancos bien coordinados.',
    image: 'assets/maps/Split.jpg',
  ),
  GameMap(
    name: 'Icebox',
    location: 'Rusia',
    sites: ['A', 'B'],
    note: 'Rampas y tirolinas en un puerto helado.',
    description:
        'Un puerto congelado lleno de contenedores, rampas y tirolinas. Las alturas y los cruces verticales deciden cada ronda.',
    image: 'assets/maps/icebox.webp',
  ),
  GameMap(
    name: 'Breeze',
    location: 'Caribe',
    sites: ['A', 'B'],
    note: 'Distancias largas y pasillos amplios junto al mar.',
    description:
        'Playas abiertas con líneas de visión larguísimas. Los francotiradores y los agentes móviles mandan en sus pasillos anchos.',
    image: 'assets/maps/breeze.webp',
  ),
  GameMap(
    name: 'Fracture',
    location: 'Estados Unidos',
    sites: ['A', 'B'],
    note: 'Los atacantes arrancan por los dos lados del mapa.',
    description:
        'El mapa más atípico: los atacantes salen desde los dos extremos y pellizcan a una defensa que nunca está del todo segura.',
    image: 'assets/maps/fracture.webp',
  ),
  GameMap(
    name: 'Pearl',
    location: 'Portugal',
    sites: ['A', 'B'],
    note: 'Ciudad sumergida sin mecánicas especiales.',
    description:
        'Una ciudad submarina geométrica y predecible, sin trucos. La ejecución limpia y la comunicación valen más que cualquier mecánica.',
    image: 'assets/maps/pearl.webp',
  ),
  GameMap(
    name: 'Lotus',
    location: 'India',
    sites: ['A', 'B', 'C'],
    note: 'Tres sitios con puertas giratorias y un portal silencioso.',
    description:
        'Tres sitios, puertas que giran y un portal silencioso. El ritmo de las rotaciones cambia con cada puerta que se abre o se cierra.',
    image: 'assets/maps/lotus.webp',
  ),
  GameMap(
    name: 'Sunset',
    location: 'Estados Unidos',
    sites: ['A', 'B'],
    note: 'Callejones apretados en una ciudad californiana.',
    description:
        'Calles californianas con ángulos cerrados y combates a corta distancia. Un mapa rápido donde cada esquina se disputa.',
    image: 'assets/maps/Sunset.jpg',
  ),
  GameMap(
    name: 'Abyss',
    location: 'Desconocido',
    sites: ['A', 'B'],
    note: 'Sin barandillas: un paso en falso y caes.',
    description:
        'Un complejo sin barandillas: un mal paso y caes al vacío. Castiga el posicionamiento descuidado como ningún otro.',
    image: 'assets/maps/abyss.webp',
  ),
  GameMap(
    name: 'Corrode',
    location: 'Francia',
    sites: ['A', 'B'],
    note: 'Calles medievales convertidas en mina de radianita.',
    description:
        'Un castillo medieval francés reconvertido en mina de radianita. Tres calles clásicas y maquinaria industrial entre murallas, sin mecánicas que distraigan.',
    image: 'assets/maps/corrode.webp',
  ),
  GameMap(
    name: 'Summit',
    location: 'China',
    sites: ['A', 'B'],
    note: 'Muros abatibles que rehacen el mapa en cada ronda.',
    description:
        'La academia Radiante más avanzada de China, entre las montañas de Zhangjiajie. Tres muros abatibles cambian el campo en plena ronda.',
    image: 'assets/maps/summit.webp',
  ),
];
