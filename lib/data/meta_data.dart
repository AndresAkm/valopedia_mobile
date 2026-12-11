import '../models/meta.dart';
import '../models/models.dart';

const SeasonInfo seasonMeta = SeasonInfo(
  season: 'Season 2026',
  version: 'V26',
  act: 'Acto 6',
  patch: '13.11',
  patchDate: '1 de diciembre de 2026',
  actStart: '13 de octubre de 2026',
  reset: '5–6 de enero de 2027',
  next: 'V27 Acto 1',
);

const List<SeasonHighlight> seasonHighlights = [
  SeasonHighlight(
    id: 'agent',
    label: 'Agente nuevo',
    value: 'Hush',
    detail: 'Duelista · Agente #31',
    meta: 'Parche 13.09',
  ),
  SeasonHighlight(
    id: 'weapon',
    label: 'Arma ajustada',
    value: 'Warden',
    detail: 'Buffs de compra media y fuerza',
    meta: 'Parche 13.11',
  ),
  SeasonHighlight(
    id: 'rating',
    label: 'Novedad competitiva',
    value: 'Map Rating',
    detail: 'Puntuación 0–500 · rango C a S',
    meta: 'Sistema nuevo',
  ),
];

const List<RankFilterOption> rankFilters = [
  RankFilterOption(id: RankFilter.todos, label: 'Todos'),
  RankFilterOption(id: RankFilter.alto, label: 'Alto Elo', hint: 'Inmortal+'),
  RankFilterOption(id: RankFilter.medios, label: 'Rangos medios'),
];

const List<FocusFilterOption> focusFilters = [
  FocusFilterOption(id: FocusFilter.resumen, label: 'Resumen'),
  FocusFilterOption(id: FocusFilter.soloq, label: 'SoloQ'),
  FocusFilterOption(
    id: FocusFilter.coordinado,
    label: 'Coordinado',
  ),
];

const Map<RankFilter, String> rankRead = {
  RankFilter.todos:
      'Lectura mixta: el impacto individual y la utilidad de equipo pesan por igual.',
  RankFilter.alto:
      'En Inmortal+ prioriza utilidad encadenada, información y control de mapa.',
  RankFilter.medios:
      'En rangos medios rinde más la autosuficiencia y el impacto directo.',
};

const Map<FocusFilter, String> focusRead = {
  FocusFilter.resumen:
      'Vista global del parche 13.11 y su rotación competitiva.',
  FocusFilter.soloq:
      'Cola individual: picks autosuficientes y duelos ganados por cuenta propia.',
  FocusFilter.coordinado:
      'Premier y equipos: utilidad encadenada, macro y ejecuciones.',
};

const List<MapMeta> mapPool = [
  MapMeta(
    name: 'Summit',
    focus:
        '3 carriles y 2 sites; los muros abatibles sellan rutas durante toda la ronda.',
    side: SideBias.def,
    sideNote: 'Equilibrada · leve ventaja DEF',
    dominantRole: 'Controlador · Centinela',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Neon', 'Jett']),
      CompSlot(role: AgentRole.iniciador, agents: ['Sova']),
      CompSlot(role: AgentRole.controlador, agents: ['Viper']),
      CompSlot(role: AgentRole.controlador, agents: ['Clove', 'Omen']),
      CompSlot(role: AgentRole.centinela, agents: ['Killjoy', 'Vyse']),
    ],
    notes: [
      'Los muros abatibles cambian el mapa ronda a ronda: guarda daño o un pinchazo para reabrir rutas.',
      'Con dos sites, el carril central vale más que el primer contacto: gana información antes de entrar.',
    ],
    roundTips: [
      'En DEF, retrasa el retake: deja que el ataque gaste utilidad y reabre la ruta con el muro.',
      'En ATK, fija rotaciones con presión en un site y corta el rotate con el muro.',
    ],
  ),
  MapMeta(
    name: 'Corrode',
    focus:
        'Pueblo-castillo minero de 3 carriles con maquinaria industrial y ángulos cerrados.',
    side: SideBias.atk,
    sideNote: 'Ligero foco en ejecución ATK',
    dominantRole: 'Doble Controlador · Iniciador',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Waylay', 'Raze']),
      CompSlot(role: AgentRole.iniciador, agents: ['Fade']),
      CompSlot(role: AgentRole.iniciador, agents: ['KAY/O']),
      CompSlot(role: AgentRole.controlador, agents: ['Omen', 'Clove']),
      CompSlot(role: AgentRole.controlador, agents: ['Viper']),
    ],
    notes: [
      'Los ángulos cerrados premian la limpieza con utilidad; evita entrar en fila por los pasillos.',
      'La maquinaria tapa líneas largas: la info temprana rinde más que el duelo a ciegas.',
    ],
    roundTips: [
      'En ATK, abre dos ángulos a la vez con humo y flash antes de cruzar el choke.',
      'En DEF, juega retake desde el carril opuesto; no regales el primer contacto.',
    ],
  ),
  MapMeta(
    name: 'Abyss',
    focus:
        'Base subterránea sin muros exteriores: una caída al vacío castiga cada paso.',
    side: SideBias.even,
    sideNote: 'Control de líneas largas y retakes',
    dominantRole: 'Iniciador de info · Duelista móvil',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Jett', 'Waylay']),
      CompSlot(role: AgentRole.iniciador, agents: ['Sova']),
      CompSlot(role: AgentRole.iniciador, agents: ['KAY/O']),
      CompSlot(role: AgentRole.controlador, agents: ['Astra', 'Clove']),
      CompSlot(role: AgentRole.centinela, agents: ['Cypher']),
    ],
    notes: [
      'Sin muros exteriores, el borde es muerte segura: controla el espacio antes de empujar.',
      'Las líneas largas favorecen el info temprano y los retakes con utilidad desde el vacío.',
    ],
    roundTips: [
      'En ATK, asegura el borde con humo antes de plantar; no pelees de espaldas al vacío.',
      'En DEF, usa la caída como presión: obliga al ataque a gastar movilidad cerca del borde.',
    ],
  ),
  MapMeta(
    name: 'Bind',
    focus:
        '2 sites, sin Mid, con teletransportadores unidireccionales que rompen las rotaciones.',
    side: SideBias.atk,
    sideNote: 'Ataque explosivo y retakes rápidos',
    dominantRole: 'Controlador · Duelista explosivo',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Raze']),
      CompSlot(role: AgentRole.iniciador, agents: ['Skye']),
      CompSlot(role: AgentRole.iniciador, agents: ['Fade', 'Tejo']),
      CompSlot(role: AgentRole.controlador, agents: ['Brimstone']),
      CompSlot(role: AgentRole.controlador, agents: ['Viper', 'Clove']),
    ],
    notes: [
      'Sin Mid, los teletransportadores deciden las rotaciones: escucha el TP antes de comprometer el retake.',
      'Dos sites permiten un ataque explosivo, pero el retake castiga quedarse atrapado en el TP.',
    ],
    roundTips: [
      'En ATK, usa el TP para cambiar de site tras fijar rotaciones, no como entrada principal.',
      'En DEF, no persigas por el TP: cierra el ángulo y espera la info del compañero.',
    ],
  ),
  MapMeta(
    name: 'Haven',
    focus:
        '3 sites (A, B y C); exige rotaciones rápidas y un control de información constante.',
    side: SideBias.even,
    sideNote: 'Macro juego y control de información',
    dominantRole: 'Iniciador · Centinela',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Jett', 'Phoenix']),
      CompSlot(role: AgentRole.iniciador, agents: ['Sova']),
      CompSlot(role: AgentRole.iniciador, agents: ['Breach']),
      CompSlot(role: AgentRole.controlador, agents: ['Omen', 'Clove']),
      CompSlot(role: AgentRole.controlador, agents: ['Viper']),
    ],
    notes: [
      'Con tres sites, la información vale más que el stack: un pick temprano reordena la defensa.',
      'Las rotaciones rápidas castigan al ataque que se queda demasiado tiempo en un site.',
    ],
    roundTips: [
      'En DEF, no sobre-rotes: mantén un ancla por site y muévete solo con información.',
      'En ATK, fija dos sites con amenaza y ejecuta el tercero cuando la rotación ya se movió.',
    ],
  ),
  MapMeta(
    name: 'Lotus',
    focus:
        '3 sites con puertas giratorias de piedra y un conducto astral para rotar en silencio.',
    side: SideBias.atk,
    sideNote: 'Presión en A Rubble y rotaciones rápidas',
    dominantRole: 'Doble Controlador · Duelista',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Raze']),
      CompSlot(role: AgentRole.iniciador, agents: ['Fade']),
      CompSlot(role: AgentRole.controlador, agents: ['Omen', 'Clove']),
      CompSlot(role: AgentRole.controlador, agents: ['Viper']),
      CompSlot(role: AgentRole.centinela, agents: ['Vyse', 'Killjoy']),
    ],
    notes: [
      'Las puertas giratorias cortan el mapa sin sonido: coordina el timing antes de abrirlas.',
      'El conducto astral es una rotación silenciosa; úsalo para retake o flanco, no para huir.',
    ],
    roundTips: [
      'En ATK, abre una puerta para fijar y usa el conducto para el segundo contacto.',
      'En DEF, protege el conducto con info; un flanco silencioso rompe el retake.',
    ],
  ),
  MapMeta(
    name: 'Sunset',
    focus:
        '3 carriles clásicos con una fuerte disputa por el control de Mid y B Main.',
    side: SideBias.even,
    sideNote: 'Disputa central por Mid y B Main',
    dominantRole: 'Centinela · Iniciador',
    comp: [
      CompSlot(role: AgentRole.duelista, agents: ['Raze', 'Neon']),
      CompSlot(role: AgentRole.iniciador, agents: ['Sova']),
      CompSlot(role: AgentRole.iniciador, agents: ['Breach', 'KAY/O']),
      CompSlot(role: AgentRole.controlador, agents: ['Omen', 'Clove']),
      CompSlot(role: AgentRole.centinela, agents: ['Cypher', 'Killjoy']),
    ],
    notes: [
      'Mid es la bisagra: quien lo controla elige site y corta rotaciones.',
      'B Main concentra la disputa; gana el ángulo antes de gastar humos en la entrada.',
    ],
    roundTips: [
      'En ATK, toma Mid con utilidad y amenaza ambos sites antes de ejecutar.',
      'En DEF, no regales Mid en el primer contacto; pide info y juega retake con números.',
    ],
  ),
];

const List<String> mapsOutOfRotation = [
  'Ascent',
  'Split',
  'Breeze',
  'Fracture',
  'Icebox',
  'Pearl',
];

const Map<PulseTab, List<AgentStat>> agentStats = {
  PulseTab.winRate: [
    AgentStat(
      name: 'Clove',
      role: AgentRole.controlador,
      winRate: 54.85,
      pickRate: 50.0,
      kd: 0.96,
      trend: MetaTrend.up,
    ),
    AgentStat(
      name: 'Sage',
      role: AgentRole.centinela,
      winRate: 53.37,
      pickRate: 31.44,
      kd: 0.93,
      trend: MetaTrend.up,
    ),
    AgentStat(
      name: 'Killjoy',
      role: AgentRole.centinela,
      winRate: 51.56,
      pickRate: 7.63,
      kd: 0.99,
      trend: MetaTrend.up,
    ),
    AgentStat(
      name: 'Sova',
      role: AgentRole.iniciador,
      winRate: 51.05,
      pickRate: 24.28,
      kd: 0.98,
      trend: MetaTrend.flat,
    ),
    AgentStat(
      name: 'Phoenix',
      role: AgentRole.duelista,
      winRate: 51.02,
      pickRate: 22.76,
      kd: 1.05,
      trend: MetaTrend.up,
    ),
  ],
  PulseTab.pickRate: [
    AgentStat(
      name: 'Clove',
      role: AgentRole.controlador,
      winRate: 54.85,
      pickRate: 50.0,
      kd: 0.96,
      trend: MetaTrend.up,
    ),
    AgentStat(
      name: 'Chamber',
      role: AgentRole.centinela,
      winRate: 48.98,
      pickRate: 43.15,
      kd: 1.11,
      trend: MetaTrend.flat,
    ),
    AgentStat(
      name: 'Jett',
      role: AgentRole.duelista,
      winRate: 50.25,
      pickRate: 41.77,
      kd: 1.06,
      trend: MetaTrend.flat,
    ),
    AgentStat(
      name: 'Reyna',
      role: AgentRole.duelista,
      winRate: 50.14,
      pickRate: 41.61,
      kd: 1.07,
      trend: MetaTrend.down,
    ),
    AgentStat(
      name: 'Sage',
      role: AgentRole.centinela,
      winRate: 53.37,
      pickRate: 31.44,
      kd: 0.93,
      trend: MetaTrend.up,
    ),
  ],
  PulseTab.leastPicked: [
    AgentStat(
      name: 'Harbor',
      role: AgentRole.controlador,
      winRate: 45.9,
      pickRate: 1.69,
      kd: 0.94,
      trend: MetaTrend.down,
    ),
    AgentStat(
      name: 'Viper',
      role: AgentRole.controlador,
      winRate: 48.16,
      pickRate: 1.94,
      kd: 1.0,
      trend: MetaTrend.flat,
    ),
    AgentStat(
      name: 'Astra',
      role: AgentRole.controlador,
      winRate: 47.41,
      pickRate: 3.1,
      kd: 1.02,
      trend: MetaTrend.down,
    ),
    AgentStat(
      name: 'Veto',
      role: AgentRole.centinela,
      winRate: 49.44,
      pickRate: 3.34,
      kd: 1.03,
      trend: MetaTrend.up,
    ),
    AgentStat(
      name: 'Vyse',
      role: AgentRole.centinela,
      winRate: 50.16,
      pickRate: 5.08,
      kd: 1.01,
      trend: MetaTrend.flat,
    ),
  ],
};

const List<TierList> tierLists = [
  TierList(
    id: TierId.soloq,
    label: 'SoloQ',
    caption: 'Autosuficiencia e impacto individual',
    agents: [
      TierAgent(name: 'Clove', role: AgentRole.controlador),
      TierAgent(name: 'Jett', role: AgentRole.duelista),
      TierAgent(name: 'Reyna', role: AgentRole.duelista),
      TierAgent(name: 'Chamber', role: AgentRole.centinela),
      TierAgent(name: 'Sova', role: AgentRole.iniciador),
    ],
  ),
  TierList(
    id: TierId.coordinated,
    label: 'Coordinado / Premier',
    caption: 'Utilidad encadenada y macro',
    agents: [
      TierAgent(name: 'Omen', role: AgentRole.controlador),
      TierAgent(name: 'Viper', role: AgentRole.controlador),
      TierAgent(name: 'Breach', role: AgentRole.iniciador),
      TierAgent(name: 'Fade', role: AgentRole.iniciador),
      TierAgent(name: 'Cypher', role: AgentRole.centinela),
    ],
  ),
];

const List<Synergy> synergies = [
  Synergy(
    id: 'entry',
    title: 'Iniciador + Duelista',
    note:
        'Limpieza de ángulos y entrada sincronizada: la información abre el sitio y el duelista lo convierte en espacio.',
    groups: [
      SynergyGroup(role: AgentRole.iniciador, agents: ['Sova', 'Breach']),
      SynergyGroup(role: AgentRole.duelista, agents: ['Jett', 'Raze']),
    ],
  ),
  Synergy(
    id: 'double-smoke',
    title: 'Doble controlador',
    note:
        'Corte de líneas amplias en mapas de 3 carriles o 3 sites: humo versátil más un muro que parte el mapa.',
    groups: [
      SynergyGroup(role: AgentRole.controlador, agents: ['Omen', 'Clove']),
      SynergyGroup(role: AgentRole.controlador, agents: ['Viper']),
    ],
  ),
];

const List<PatchNote> patchNotes = [
  PatchNote(
    tag: 'Pick & Win',
    title: 'Clove domina la cola',
    body:
        'Lidera pick rate (50,00%) y win rate (54,85%). Sus humos post-muerte y el ritmo agresivo la consolidan como pick universal.',
  ),
  PatchNote(
    tag: 'SoloQ',
    title: 'Controladores tácticos en segundo plano',
    body:
        'Harbor (1,69%), Viper (1,94%) y Astra (3,10%) tienen baja presencia individual, aunque Viper conserva valor en composiciones coordinadas de doble humo.',
  ),
  PatchNote(
    tag: 'Arsenal',
    title: 'Warden sube de valor',
    body:
        'Los buffs del parche 13.11 mejoran su rendimiento en rondas de compra media y fuerza, donde compite con rifles de entrada.',
  ),
  PatchNote(
    tag: 'Competitivo',
    title: 'Map Rating cambia el draft',
    body:
        'La puntuación por mapa (0–500, rango C a S) incentiva especializar composiciones por escenario en lugar de repetir un pick fijo.',
  ),
];
