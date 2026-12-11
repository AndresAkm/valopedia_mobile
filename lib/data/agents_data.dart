import '../models/models.dart';

const List<Agent> agents = [
  Agent(
    name: 'Jett',
    role: AgentRole.duelista,
    origin: 'Corea del Sur',
    signature: 'Se mueve más rápido que el disparo que intenta alcanzarla.',
    lore:
        'Creció entre los tejados de Seúl aprendiendo a moverse antes de que nadie pudiera verla. El viento la obedece, y su arrogancia es tan afilada como sus cuchillos.',
    quote: 'Ni siquiera lo intenté.',
    abilities: [
      Ability('Cloudburst', 'Proyectil que crea una nube de humo al impactar.'),
      Ability('Updraft', 'Corriente de viento que la impulsa rápidamente hacia arriba.'),
      Ability('Tailwind', 'Impulso que la desplaza en la dirección en la que se mueve.'),
      Ability('Blade Storm', 'Cuchillos arrojadizos que se recargan al eliminar enemigos.'),
    ],
  ),
  Agent(
    name: 'Phoenix',
    role: AgentRole.duelista,
    origin: 'Reino Unido',
    signature: 'Entra primero y sale ardiendo, literalmente.',
    lore:
        'Un londinense con fuego radiante en las venas y una confianza imposible de ignorar. Sus llamas lo curan a él y castigan a quien se atreva a seguirle el ritmo.',
    quote: 'Mírame. Soy el mejor.',
    abilities: [
      Ability('Blaze', 'Muro de fuego que bloquea la visión y lo cura al atravesarlo.'),
      Ability('Curveball', 'Proyectil curvo que estalla y ciega a quien lo mire.'),
      Ability('Hot Hands', 'Bola de fuego que daña enemigos y cura a Phoenix.'),
      Ability('Run It Back', 'Marca su posición y revive allí al morir durante la habilidad.'),
    ],
  ),
  Agent(
    name: 'Raze',
    role: AgentRole.duelista,
    origin: 'Brasil',
    signature: 'Abre paso con explosivos y buen humor.',
    lore:
        'Desde las calles de Salvador, Raze fabrica sus propias bombas y vive cada ronda como una fiesta. Donde ella entra, el mapa estalla en colores.',
    quote: '¡Boom! Te lo dije.',
    abilities: [
      Ability('Boom Bot', 'Robot que persigue enemigos y explota al alcanzarlos.'),
      Ability('Blast Pack', 'Carga explosiva que puede detonarse para impulsarse.'),
      Ability('Paint Shells', 'Granada que estalla en un racimo de submuniciones.'),
      Ability('Showstopper', 'Cohete de alto daño que arrasa una zona amplia.'),
    ],
  ),
  Agent(
    name: 'Reyna',
    role: AgentRole.duelista,
    origin: 'México',
    signature: 'Convierte cada baja en una segunda oportunidad.',
    lore:
        'Reyna extrae la energía vital de sus enemigos y persigue a quienes arrebataron a su hermana. Cada duelo ganado la vuelve más peligrosa.',
    quote: 'Dame tu alma.',
    abilities: [
      Ability('Leer', 'Ojo etéreo que revela a los enemigos que lo miren.'),
      Ability('Devour', 'Consume un alma para recuperar salud rápidamente.'),
      Ability('Dismiss', 'Se vuelve intangible al consumir un alma.'),
      Ability('Empress', 'Aumenta la cadencia de disparo y la curación de almas.'),
    ],
  ),
  Agent(
    name: 'Yoru',
    role: AgentRole.duelista,
    origin: 'Japón',
    signature: 'Aparece donde nadie mira con engaños y portales.',
    lore:
        'Un callejero de Tokio capaz de rasgar el espacio y robarle a sus rivales la certeza de dónde está. Confía en nadie, mucho menos en los radiantes.',
    quote: 'Nadie me ve venir.',
    abilities: [
      Ability('Fakeout', 'Pasos falsos que distraen a los enemigos.'),
      Ability('Gatecrash', 'Grieta que le permite teletransportarse a otra posición.'),
      Ability('Fracture', 'Destello que atraviesa paredes para cegar.'),
      Ability('Dimensional Drift', 'Entra en una dimensión paralela invisible e intocable.'),
    ],
  ),
  Agent(
    name: 'Neon',
    role: AgentRole.duelista,
    origin: 'Filipinas',
    signature: 'Corre tendidos eléctricos y corta el mapa en dos.',
    lore:
        'La electricidad corre por sus venas desde niña. En Filipinas era una leyenda local; hoy es la chispa que enciende la ofensiva del Protocolo.',
    quote: '¿Puedes seguir mi ritmo?',
    abilities: [
      Ability('Fast Lane', 'Dos muros de energía que bloquean la visión.'),
      Ability('Relay Bolt', 'Granada eléctrica que aturde a los enemigos cercanos.'),
      Ability('High Gear', 'Aumenta su velocidad y le permite deslizarse.'),
      Ability('Overdrive', 'Descarga eléctrica continua de alto daño.'),
    ],
  ),
  Agent(
    name: 'Iso',
    role: AgentRole.duelista,
    origin: 'China',
    signature: 'Gana los duelos uno a uno con escudo y puntería.',
    lore:
        'Un sicario que desvía el fuego enemigo con la mente. Vive por el duelo y por la siguiente misión que pague lo suficiente.',
    quote: 'Uno a uno. Siempre.',
    abilities: [
      Ability('Undercut', 'Disparo que atraviesa y vulnerabiliza a los enemigos.'),
      Ability('Double Tap', 'Concede un escudo al eliminar y energía para recargar.'),
      Ability('Contingency', 'Muro de energía que bloquea balas.'),
      Ability('Kill Contract', 'Arena de duelo uno contra uno.'),
    ],
  ),
  Agent(
    name: 'Waylay',
    role: AgentRole.duelista,
    origin: 'Tailandia',
    signature: 'Se refracta entre destellos para golpear por sorpresa.',
    lore:
        'Waylay se descompone en destellos de luz para golpear desde ángulos imposibles. Llegó al Protocolo buscando respuestas sobre su propio poder.',
    quote: 'Ahora me ves...',
    abilities: [
      Ability('Saturate', 'Estallido de luz que ralentiza a los enemigos.'),
      Ability('Lightspeed', 'Impulso de luz que la desplaza al instante.'),
      Ability('Refract', 'Se divide en destellos para reposicionarse.'),
      Ability('Convergent Paths', 'Campo que ralentiza y marca a los enemigos en un área.'),
    ],
  ),
  Agent(
    name: 'Brimstone',
    role: AgentRole.controlador,
    origin: 'Estados Unidos',
    signature: 'Cierra el mapa con humo y fuego orbital.',
    lore:
        'Veterano de mil campañas, Brimstone lidera el Protocolo VALORANT con humo, fuego y disciplina militar. Nunca manda a nadie donde él no entraría primero.',
    quote: 'Mantengan la posición.',
    abilities: [
      Ability('Stim Beacon', 'Baliza que acelera la cadencia de disparo aliada.'),
      Ability('Incendiary', 'Granada incendiaria que daña una zona.'),
      Ability('Sky Smoke', 'Humo desplegable a distancia desde el mapa.'),
      Ability('Orbital Strike', 'Bombardeo orbital devastador en una zona.'),
    ],
  ),
  Agent(
    name: 'Viper',
    role: AgentRole.controlador,
    origin: 'Estados Unidos',
    signature: 'Envenena el terreno y lo convierte en zona muerta.',
    lore:
        'Química brillante y despiadada, Viper protege sus secretos con veneno y una sonrisa fría. Su territorio no se conquista: se evita.',
    quote: 'Respira hondo.',
    abilities: [
      Ability('Snakebite', 'Área de ácido que daña y vulnerabiliza.'),
      Ability('Poison Cloud', 'Nube de veneno reutilizable que consume combustible.'),
      Ability('Toxic Screen', 'Muro de gas tóxico que cruza el mapa.'),
      Ability("Viper's Pit", 'Zona de veneno que reduce la visión enemiga.'),
    ],
  ),
  Agent(
    name: 'Omen',
    role: AgentRole.controlador,
    origin: 'Desconocido',
    signature: 'Siembra miedo y aparece detrás de tu línea.',
    lore:
        'Un ser sin rostro ni pasado claro que existe entre las sombras. Omen busca recordar quién fue mientras siembra el pánico en el equipo rival.',
    quote: '¿Me conoces?',
    abilities: [
      Ability('Shrouded Step', 'Teletransporte corto a una posición cercana.'),
      Ability('Paranoia', 'Proyectil de sombra que ciega a los enemigos.'),
      Ability('Dark Cover', 'Humo a distancia que bloquea la visión.'),
      Ability('From the Shadows', 'Teletransporte a cualquier punto del mapa.'),
    ],
  ),
  Agent(
    name: 'Astra',
    role: AgentRole.controlador,
    origin: 'Ghana',
    signature: 'Coloca estrellas que moldean el espacio a su antojo.',
    lore:
        'Astra canaliza constelaciones para doblegar el espacio. Su calma esconde el poder de una galaxia entera contenida en cada gesto.',
    quote: 'El cosmos se alinea.',
    abilities: [
      Ability('Gravity Well', 'Estrella que atrae a los enemigos hacia su centro.'),
      Ability('Nova Pulse', 'Pulso que aturde a los enemigos en un área.'),
      Ability('Nebula', 'Estrella que despliega una nube de humo.'),
      Ability('Cosmic Divide', 'Muro cósmico que bloquea balas y sonido.'),
    ],
  ),
  Agent(
    name: 'Harbor',
    role: AgentRole.controlador,
    origin: 'India',
    signature: 'Levanta muros de agua que empujan y bloquean.',
    lore:
        'Harbor controla el agua con la serenidad de quien ya ganó la batalla. Custodia un antiguo secreto del mar y lo usa para ahogar cualquier avance.',
    quote: 'La marea sube.',
    abilities: [
      Ability('Cascade', 'Ola de agua que avanza y bloquea la visión.'),
      Ability('Cove', 'Burbuja de agua que detiene balas.'),
      Ability('High Tide', 'Muro de agua dirigible que corta el mapa.'),
      Ability('Reckoning', 'Géiseres que aturden a los enemigos en un área.'),
    ],
  ),
  Agent(
    name: 'Clove',
    role: AgentRole.controlador,
    origin: 'Escocia',
    signature: 'Ni la muerte detiene su control del humo.',
    lore:
        'Clove juega con la muerte y siempre vuelve por más. Su humor ligero esconde una conexión extraña con el más allá.',
    quote: '¿Otra vez yo? Sí.',
    abilities: [
      Ability('Pick-me-up', 'Recupera salud y velocidad al eliminar enemigos.'),
      Ability('Meddle', 'Sustancia que vulnerabiliza a los enemigos alcanzados.'),
      Ability('Ruse', 'Humo que puede desplegar incluso después de morir.'),
      Ability('Not Dead Yet', 'Revive temporalmente tras caer en combate.'),
    ],
  ),
  Agent(
    name: 'Sova',
    role: AgentRole.iniciador,
    origin: 'Rusia',
    signature: 'Revela posiciones con flechas y un dron de reconocimiento.',
    lore:
        'Cazador meticuloso de las tierras heladas, Sova nunca pierde el rastro de su presa. Su flecha rara vez falla y su paciencia es infinita.',
    quote: 'Los tengo en la mira.',
    abilities: [
      Ability('Owl Drone', 'Dron de reconocimiento que dispara dardos marcadores.'),
      Ability('Shock Bolt', 'Flecha explosiva de daño directo.'),
      Ability('Recon Bolt', 'Flecha que revela a los enemigos en un área.'),
      Ability("Hunter's Fury", 'Descarga de flechas de energía a través del mapa.'),
    ],
  ),
  Agent(
    name: 'Breach',
    role: AgentRole.iniciador,
    origin: 'Suecia',
    signature: 'Atraviesa muros con temblores y destellos.',
    lore:
        'Sus brazos mecánicos desatan temblores que atraviesan paredes. Breach entra siempre por la puerta que él mismo destruye.',
    quote: '¡Abran paso!',
    abilities: [
      Ability('Aftershock', 'Explosión que atraviesa paredes.'),
      Ability('Flashpoint', 'Destello que atraviesa paredes para cegar.'),
      Ability('Fault Line', 'Temblor en línea que aturde a los enemigos.'),
      Ability('Rolling Thunder', 'Terremoto en cono que aturde a todos.'),
    ],
  ),
  Agent(
    name: 'Skye',
    role: AgentRole.iniciador,
    origin: 'Australia',
    signature: 'Explora con animales y cura al equipo.',
    lore:
        'Criada entre la naturaleza australiana, Skye explora el terreno y cura a su equipo con la ayuda de sus criaturas. No deja heridos atrás.',
    quote: 'Voy en camino.',
    abilities: [
      Ability('Regrowth', 'Cura a los aliados cercanos mientras canaliza.'),
      Ability('Trailblazer', 'Controla un tigre que aturde a los enemigos.'),
      Ability('Guiding Light', 'Halcón que ciega a quien lo mire.'),
      Ability('Seekers', 'Rastreadores que persiguen y revelan enemigos.'),
    ],
  ),
  Agent(
    name: 'KAY/O',
    role: AgentRole.iniciador,
    origin: 'Desconocido',
    signature: 'Anula habilidades y dispara con precisión robótica.',
    lore:
        'Una máquina de guerra creada para anular radiantes. KAY/O busca su propósito más allá de la programación que le dieron.',
    quote: 'Objetivo neutralizado.',
    abilities: [
      Ability('Frag/ment', 'Granada que daña y suprime habilidades.'),
      Ability('Flash/drive', 'Destello que ciega a los enemigos.'),
      Ability('Zero/point', 'Cuchillo que suprime habilidades en un área.'),
      Ability('NULL/cmd', 'Pulso de supresión masivo; se sobrecarga al morir.'),
    ],
  ),
  Agent(
    name: 'Fade',
    role: AgentRole.iniciador,
    origin: 'Turquía',
    signature: 'Caza enemigos con pesadillas que exponen su rastro.',
    lore:
        'Fade caza con los miedos de sus enemigos. Cada pesadilla que libera le revela lo que otros intentan esconder.',
    quote: 'Tus miedos me hablan.',
    abilities: [
      Ability('Prowler', 'Criatura que persigue y revela a los enemigos.'),
      Ability('Seize', 'Zona que atrapa y vulnerabiliza a los enemigos.'),
      Ability('Haunt', 'Pesadilla que revela a los enemigos en un área.'),
      Ability('Nightfall', 'Onda de terror que ensordece y marca enemigos.'),
    ],
  ),
  Agent(
    name: 'Gekko',
    role: AgentRole.iniciador,
    origin: 'Estados Unidos',
    signature: 'Recupera y reutiliza sus criaturas entre rondas.',
    lore:
        'Gekko lidera una pequeña banda de criaturas radiantes. Recupera a sus amigos tras cada ronda y jamás deja a nadie atrás.',
    quote: 'Vamos, equipo.',
    abilities: [
      Ability('Dizzy', 'Criatura que ciega a los enemigos que la miran.'),
      Ability('Mosh Pit', 'Granada que estalla en un área extensa.'),
      Ability('Wingman', 'Criatura que planta o desactiva la Spike.'),
      Ability('Thrash', 'Criatura controlable que atrapa a los enemigos.'),
    ],
  ),
  Agent(
    name: 'Tejo',
    role: AgentRole.iniciador,
    origin: 'Colombia',
    signature: 'Coordina drones y misiles guiados sobre el sitio.',
    lore:
        'Veterano colombiano con debilidad por los drones y la precisión. Tejo coordina el caos desde el aire antes de que el equipo toque el sitio.',
    quote: 'Impacto confirmado.',
    abilities: [
      Ability('Special Delivery', 'Granada que rebota y explota con el impacto.'),
      Ability('Stealth Drone', 'Dron sigiloso que revela la zona.'),
      Ability('Guided Salvo', 'Misiles que el jugador dirige manualmente.'),
      Ability('Armageddon', 'Bombardeo de misiles en línea recta.'),
    ],
  ),
  Agent(
    name: 'Sage',
    role: AgentRole.centinela,
    origin: 'China',
    signature: 'Sostiene la retaguardia con muros y resurrección.',
    lore:
        'Sanadora y estratega, Sage equilibra la ofensiva del Protocolo con muros, curación y una resurrección capaz de cambiar una ronda entera.',
    quote: 'La calma precede a la tormenta.',
    abilities: [
      Ability('Barrier Orb', 'Muro de hielo sólido que bloquea el paso.'),
      Ability('Slow Orb', 'Orbe que ralentiza a los enemigos en un área.'),
      Ability('Healing Orb', 'Cura a un aliado herido.'),
      Ability('Resurrection', 'Revive a un aliado caído con vida completa.'),
    ],
  ),
  Agent(
    name: 'Cypher',
    role: AgentRole.centinela,
    origin: 'Marruecos',
    signature: 'Vigila cada flanco con trampas y cámaras.',
    lore:
        'El espía marroquí construye redes de vigilancia que nadie ve. Su familia es el precio que paga por su silencio y su precisión.',
    quote: 'Te tengo.',
    abilities: [
      Ability('Trapwire', 'Cable trampa que inmoviliza a quien lo cruza.'),
      Ability('Cyber Cage', 'Jaula que bloquea la visión y ralentiza.'),
      Ability('Spycam', 'Cámara de vigilancia que dispara dardos.'),
      Ability('Neural Theft', 'Extrae información de un enemigo caído.'),
    ],
  ),
  Agent(
    name: 'Killjoy',
    role: AgentRole.centinela,
    origin: 'Alemania',
    signature: 'Automatiza la defensa con torretas y alarmas.',
    lore:
        'Genio alemán de la robótica, Killjoy convierte cada defensa en una trampa automatizada. Si algo se mueve, ya lo tiene medido.',
    quote: 'Todo bajo control.',
    abilities: [
      Ability('Nanoswarm', 'Enjambre de nanobots que daña en un área.'),
      Ability('Alarmbot', 'Robot que persigue y vulnerabiliza enemigos.'),
      Ability('Turret', 'Torreta automática que dispara a los enemigos.'),
      Ability('Lockdown', 'Dispositivo que detiene a los enemigos en un área.'),
    ],
  ),
  Agent(
    name: 'Chamber',
    role: AgentRole.centinela,
    origin: 'Francia',
    signature: 'Domina ángulos largos con su arma y teleportes.',
    lore:
        'Chamber combina sastrería impecable con puntería letal. Su lealtad responde a sus propios intereses y a un contrato bien redactado.',
    quote: 'Para eso me pagan.',
    abilities: [
      Ability('Trademark', 'Trampa que ralentiza a los enemigos.'),
      Ability('Headhunter', 'Pistola de precisión de alto daño.'),
      Ability('Rendezvous', 'Anclas entre las que se teletransporta.'),
      Ability('Tour de Force', 'Francotirador pesado de un solo tiro.'),
    ],
  ),
  Agent(
    name: 'Deadlock',
    role: AgentRole.centinela,
    origin: 'Noruega',
    signature: 'Bloquea avances con redes y barreras sónicas.',
    lore:
        'Deadlock despliega redes y barreras sónicas para sellar el mapa. Su disciplina roza lo inhumano y su paciencia es una amenaza en sí misma.',
    quote: 'Nadie pasa.',
    abilities: [
      Ability('GravNet', 'Red que ralentiza y sujeta a los enemigos.'),
      Ability('Sonic Sensor', 'Sensor sónico que aturde al detectar movimiento.'),
      Ability('Barrier Mesh', 'Malla que bloquea el paso.'),
      Ability('Annihilation', 'Dispositivo que atrae y elimina a un enemigo.'),
    ],
  ),
  Agent(
    name: 'Vyse',
    role: AgentRole.centinela,
    origin: 'Noruega',
    signature: 'Controla el espacio con espinas y rosas metálicas.',
    lore:
        'Vyse controla el terreno con espinas metálicas y rosas que no perdonan. Su calma glacial anticipa siempre la trampa.',
    quote: 'Bienvenido al jardín.',
    abilities: [
      Ability('Shear', 'Espinas metálicas que se despliegan del suelo.'),
      Ability('Arc Rose', 'Rosa que ciega a los enemigos en un área.'),
      Ability('Razorvine', 'Enredadera que ralentiza a quien la toca.'),
      Ability('Steel Garden', 'Jardín de espinas que atrapa a los enemigos.'),
    ],
  ),
  Agent(
    name: 'Hush',
    role: AgentRole.duelista,
    origin: 'China',
    signature: 'Redirige su utilidad en pleno vuelo y suspende al enemigo en el aire.',
    lore:
        'Operativa de Guangdong con un dominio telequinético que cierra los casos más clasificados. Desarma a sus rivales con precisión quirúrgica antes de que puedan reaccionar.',
    quote: 'Silencio. Escucha.',
    abilities: [
      Ability('Orbe Flash', 'Orbe que se lanza y ciega a todo el que lo vea explosionar.'),
      Ability('Cinestesia', 'Atrae a los jugadores hacia el centro y los conmociona al chocar.'),
      Ability('Áncora', 'Ancla que la impulsa hacia ella; si está en el aire, levita un instante.'),
      Ability('Suspensión', 'Proyectil dirigible que levanta a todos los jugadores al detonar.'),
    ],
  ),
  Agent(
    name: 'Miks',
    role: AgentRole.controlador,
    origin: 'Croacia',
    signature: 'Esculpe el sonido para cortar la visión o impulsar a los suyos.',
    lore:
        'Adrijan Vidović fue descubierto tocando en un concierto: sus ondas psicoacústicas movían mentes y objetos. Hoy marca el ritmo de cada ronda del Protocolo.',
    quote: 'Sigue el compás.',
    abilities: [
      Ability('Armonía', 'Potenciador de combate y velocidad para un aliado y para él.'),
      Ability('Campo Sonoro', 'Humos que bloquean la visión.'),
      Ability('Pulso M', 'Pulso que alterna entre conmoción y curación en área.'),
      Ability('Frecuencia Sísmica', 'Zona que ensordece, repele y ralentiza a los jugadores.'),
    ],
  ),
  Agent(
    name: 'Veto',
    role: AgentRole.centinela,
    origin: 'Senegal',
    signature: 'Anula la utilidad enemiga mientras su ADN muta sin límite.',
    lore:
        'Un enforcer senegalés cuya mutación le permite desafiar las reglas del combate: donde otros dependen de habilidades, Veto las apaga y obliga a decidir todo a punta de arma.',
    quote: 'Aquí solo valen las balas.',
    abilities: [
      Ability('Correa', 'Trampa que ensordece, ralentiza e inmoviliza a los enemigos cercanos.'),
      Ability('Interceptor', 'Dispositivo que destruye la utilidad enemiga en su alcance.'),
      Ability('Atajo', 'Baliza a la que puede teletransportarse estando dentro de su alcance.'),
      Ability('Evolución', 'Potenciador, curación e inmunidad a debilitaciones y daño no balístico.'),
    ],
  ),
];
