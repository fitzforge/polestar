-- Spanish (Spain) (esES): the guide forever/horde/40-50/04-tanaris (forever/horde/40-50/04-tanaris.guide).
-- Written by `forge i18n guides sync esES`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Spain) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Spain) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:976} Gadgetzan · {zone:1446} Tanaris · {npc:7847} Caliph Scorpidsting · {npc:5955} Tooga
	["{area:976} and southern {zone:1446} at 46-47: {npc:7847}, {npc:5955}'s escort and the Centipaar hives."] = "",

	-- Step 1: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Vuela a {area:976}",
	-- {area:1099} Camp Mojache · {area:976} Gadgetzan
	["Coming from {area:1099}: fly straight to {area:976}."] = "",
	-- {area:1099} Camp Mojache
	-- was: ["{area:1099} flight master"] = "Maestro de vuelo de {area:1099}"
	["{area:1099} flight master"] = "Maestro de vuelo de {area:1099}",

	-- Step 2: Fly to Gadgetzan
	-- {zone:1445} Dustwallow Marsh · {area:496} Brackenwall Village · {area:976} Gadgetzan
	["Coming from {zone:1445}: {area:496}'s flight master flies you to {area:976}."] = "",
	-- {area:496} Brackenwall Village
	["{area:496} flight master"] = "Maestro de vuelo de {area:496}",

	-- Step 4: Gadgetzan
	-- {npc:7876} Tran'rek · {area:979} Sandsorrow Watch
	["The flight lands beside {npc:7876}. Take the town's quests before riding west to {area:979}."] = "El vuelo aterriza junto a {npc:7876}. Toma las misiones del pueblo antes de cabalgar al oeste hasta {area:979}.",
	-- {npc:7876} Tran'rek
	["{npc:7876}, beside the wind rider master"] = "{npc:7876}, junto al maestro de jinetes del viento",
	-- {npc:11758} Andi Lynn · {area:983} Dunemaul Compound · {npc:12046} Gor'marok the Ravager
	["{npc:11758}: the {area:983} ({npc:12046} 49) waits for 40-50/06 on the way to Un'Goro"] = "",
	-- {npc:11756} Quinn · {quest:97534} Gritty Business · {item:278191} Desert Debris
	["{npc:11756}: {quest:97534}, {item:278191} lies along the western loop"] = "",
	-- {npc:7733} Innkeeper Fizzgrimble · {quest:95144} Overseas Delivery · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{npc:7733}: {quest:95144}, for {npc:255897} at {area:16727} on the next guide"] = "",

	-- Step 7: Senior Surveyor Fizzledowser
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen.",

	-- Step 8: Gadgetzan
	-- {area:978} Zul'Farrak · {area:979} Sandsorrow Watch · {npc:7407} Chief Engineer Bilgewhizzle · {quest:2768} Divino-matic Rod · {quest:2864} Tran'rek
	["For your {area:978} run, after {area:979}: {npc:7407}, by the water tower, wants his {quest:2768} back; {quest:2864} his scarab shells and Trenton Lighthammer Troll Temper, if you have not taken those yet."] = "Para tu incursión en {area:978}, después de {area:979}: {npc:7407}, junto a la torre de agua, quiere que le devuelvas su {quest:2768}; {quest:2864}, sus caparazones de escarabajo, y Trenton Lighthammer, Temple de trol, si aún no las has aceptado.",

	-- Step 10: Sandsorrow Watch
	-- {area:976} Gadgetzan
	["The water hole is in the Sandfury troll camp west of {area:976}."] = "",

	-- Step 11: Zul'Farrak
	-- {area:978} Zul'Farrak · {quest:3042} Troll Temper · {npc:7604} Sergeant Bly · {quest:2768} Divino-matic Rod
	["{area:978} is a dungeon for a group of five; its quests here are level 45 to 47. Its gate lies about 400 yards north of the troll camp's water hole.\nInside: the Scarabs drop the shells, every Sandfury troll can drop {quest:3042}, and {npc:7604} carries the {quest:2768}."] = "{area:978} es una mazmorra para un grupo de cinco; sus misiones de aquí son de nivel 45 a 47. Su puerta está a unos 400 metros al norte de la charca del campamento trol.\nDentro: los Escarabajos sueltan los caparazones, cualquier trol Furiarena puede soltar {quest:3042} y {npc:7604} lleva {quest:2768}.",
	-- {quest:2865} Scarab Shells
	["{quest:2865}: the Scarabs, inside"] = "{quest:2865}: los Escarabajos, dentro",
	-- {quest:3042} Troll Temper
	["{quest:3042}: the Sandfury trolls, inside"] = "{quest:3042}: los trols Furiarena, dentro",
	-- {quest:2768} Divino-matic Rod · {npc:7604} Sergeant Bly
	["{quest:2768}: {npc:7604}, inside"] = "{quest:2768}: {npc:7604}, dentro",

	-- Step 12: Mirage Raceway: Razzeric's Tweaking
	-- {area:2240} Mirage Raceway · {item:5862} Seaforium Booster · {zone:1445} Dustwallow Marsh · {quest:1188} Safety First · {npc:4708} Shreev · {area:976} Gadgetzan
	["Quick ride just north across the border to {area:2240} to hand in the {item:5862} from {zone:1445} and take {quest:1188} back to {npc:4708} in {area:976}."] = "",

	-- Step 13: Mirage Raceway: Safety First
	-- {quest:1188} Safety First · {npc:4708} Shreev · {area:976} Gadgetzan
	["{quest:1188}, for {npc:4708} in {area:976}"] = "",

	-- Step 15: Senior Surveyor Fizzledowser
	-- {area:976} Gadgetzan
	["Back east to Fizzledowser on the west side of {area:976}."] = "",

	-- Step 16: Caliph Scorpidsting
	-- {area:985} Waterspring Field · {npc:7847} Caliph Scorpidsting · {zone:1446} Tanaris
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride south-east to the eastern Wastewander camp at {area:985} for {npc:7847} (46), carried from your earlier {zone:1446} visit.\nCareful: Two stealthed Wastewander Rogues travel with him wherever he goes. Pull him out toward the towers away from the shadow mages."] = "",

	-- Step 17: Andre Firebeard
	-- {area:1336} Lost Rigger Cove · {npc:7883} Andre Firebeard · {zone:1446} Tanaris
	["Continue south-east to the docks of {area:1336} for {npc:7883} (45), carried from your earlier {zone:1446} visit.\nCareful: Two or three pirates stand with {npc:7883} (45): pull his guards away from him first."] = "",

	-- Step 18: Steamwheedle Port: Andre Firebeard
	-- {area:977} Steamwheedle Port · {npc:7883} Andre Firebeard · {area:976} Gadgetzan
	["Ride north to {area:977} to hand in {npc:7883} before returning to {area:976}."] = "",
	-- {npc:7882} Security Chief Bilgewhizzle
	["{npc:7882}, inside"] = "{npc:7882}, dentro",

	-- Step 21: The Noxious Lair
	-- {area:976} Gadgetzan · {npc:4196} Silithid Swarm
	-- plural, as words: Centipaar Swarmers = {npc:5457} Centipaar Swarmer
	["Ride south-west from {area:976} to the Centipaar hives; work the Wasps (45-48) and Tunnelers (47-48) at the eastern edge and leave the level 49-50 Sandreavers alone.\nCareful: Centipaar Swarmers cast {npc:4196} both in and out of combat, which brings small adds that interrupt you."] = "",

	-- Step 22: Gadgetzan: Noxious Lair Investigation
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, dentro",

	-- Step 23: Tran'rek
	-- {area:978} Zul'Farrak · {npc:7876} Tran'rek
	["Your {area:978} scarab shells: {npc:7876}, beside the wind rider master."] = "Tus caparazones de escarabajo de {area:978}: {npc:7876}, junto al maestro de jinetes del viento.",

	-- Step 24: Chief Engineer Bilgewhizzle
	-- {quest:2768} Divino-matic Rod · {npc:7407} Chief Engineer Bilgewhizzle
	["The {quest:2768}: {npc:7407}, by the water tower."] = "{quest:2768}: {npc:7407}, junto a la torre de agua.",

	-- Step 25: Trenton Lighthammer
	-- {quest:3042} Troll Temper · {npc:7804} Trenton Lighthammer
	["The {quest:3042}: {npc:7804}, a short walk from the flight master."] = "{quest:3042}: {npc:7804}, a poca distancia del maestro de vuelo.",

	-- Step 26: Marvon Rivetseeker
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar · {item:9978} Gahz'ridian Detector · {area:983} Dunemaul Compound
	["West along the road south; {npc:7771} camps by the ruins at the {area:1938}. Put on his {item:9978}: it shows the buried ornaments, here and around the {area:983}."] = "Ve al oeste por el camino del sur; {npc:7771} acampa junto a las ruinas de {area:1938}. Ponte su {item:9978}: muestra los adornos enterrados, aquí y alrededor de {area:983}.",

	-- Step 27: Gahz'ridian ornaments
	-- {quest:3161} Gahz'ridian
	["{quest:3161} ornaments"] = "Adornos de {quest:3161}",
	-- {quest:3161} Gahz'ridian · {area:1938} Broken Pillar · {area:983} Dunemaul Compound · {npc:11756} Quinn · {item:278191} Desert Debris
	["Dig up the {quest:3161} ornaments around the {area:1938} and north of the {area:983}, and pick up {npc:11756}'s {item:278191} along the desert floor as you ride west."] = "",

	-- Step 28: Dunemaul Dues
	-- {area:983} Dunemaul Compound · {item:278186} Brilliantly Polished Bangle · {npc:12046} Gor'marok the Ravager · {quest:5863} The Dunemaul Compound
	-- plural, as words: Dunemaul Enforcers = {npc:5472} Dunemaul Enforcer
	["Work the Dunemaul Enforcers (45-47) along the north-western edge of the {area:983} for Bilgewhizzle's {item:278186}; leave {npc:12046} (49) and {quest:5863} (5863) for your return at level 50+."] = "",
	-- {item:278186} Brilliantly Polished Bangle
	-- plural, as words: Dunemaul Enforcers = {npc:5472} Dunemaul Enforcer
	["{item:278186}, from Dunemaul Enforcers"] = "",

	-- Step 29: Thistleshrub Valley: kill these as you meet them
	-- {quest:3362} Thistleshrub Valley
	["{quest:3362}: kill these as you meet them"] = "{quest:3362}: mata estos al encontrarlos",
	-- {zone:1446} Tanaris · {quest:2864} Tran'rek · {area:1938} Broken Pillar
	-- plural, as words: Gnarled Thistleshrubs = {npc:5490} Gnarled Thistleshrub
	-- was: ["West of the compound the cactus creatures fill the valley; only the Dew Collectors (47-48) carry a dew gland. Most mobs in {zone:1446} can drop OOX-17/TN's distress beacon, rarely: keep it if you see one.\nCareful: The other thistleshrub mobs in the area are level 48-50 and wander a lot, so you can easily pull extra mobs: take the Dew Collectors at the valley's edge, and leave {quest:2864}'s Gnarled Thistleshrubs and Rootshapers for the {area:1938} ride into Un'Goro at about 51."] = "Al oeste de la base, las criaturas cactus llenan el valle; solo los Colectores de rocío (47-48) llevan una glándula de rocío. Casi todos los enemigos de {zone:1446} pueden soltar, rara vez, el Localizador de emergencia OOX-17/TN: guárdalo si te sale uno.\nCuidado: los demás cardizales de la zona son de nivel 48-50 y deambulan mucho, así que es fácil atraer enemigos de más: mata a los Colectores de rocío del borde del valle y deja los Cardizales nudosos y los Formarraíces de {quest:2864} para el viaje a {area:1938} de camino a Un'Goro, hacia el nivel 51."
	["West of the compound the cactus creatures fill the valley; work the Dew Collectors (47-48) along the northern edge, clear of the level 49-50 Rootshapers further inside. Most mobs in {zone:1446} can drop OOX-17/TN's distress beacon, rarely: keep it if you see one.\nCareful: The other thistleshrub mobs in the area are level 48-50 and wander a lot, so you can easily pull extra mobs: take the Dew Collectors at the valley's northern edge, and leave {quest:2864}'s Gnarled Thistleshrubs and Rootshapers (49-50) for the {area:1938} ride into Un'Goro at about 51."] = "",
	-- {item:8623} OOX-17/TN Distress Beacon
	["{item:8623}, a rare drop"] = "{item:8623}, botín poco común",

	-- Step 30: Tooga
	-- {npc:5955} Tooga · {quest:3362} Thistleshrub Valley
	["{npc:5955}, a little turtle, wanders the west edge of the {quest:3362} between several spots: the arrow goes from one to the next until you find him. Leave the Thistleshrubs (48-50) alone."] = "{npc:5955}, una tortuguita, deambula por el borde oeste de {quest:3362} entre varios puntos: la flecha va de uno a otro hasta que la encuentres. Deja en paz a los Cardos (48-50).",

	-- Step 31: Tooga's escort
	-- {npc:5955} Tooga
	["{npc:5955}'s escort"] = "Escolta de {npc:5955}",
	-- {npc:5955} Tooga · {npc:6015} Torta · {area:977} Steamwheedle Port · {npc:8579} Yeh'kinya
	["Walk {npc:5955} all the way to his wife {npc:6015} in {area:977}, north-east across the desert: stay close, slow down for him and fight off what attacks him. Do not mount or hearth out of his reach. {npc:8579} stands in the port too."] = "Acompaña a {npc:5955} todo el camino hasta su esposa {npc:6015} en {area:977}, al noreste cruzando el desierto: quédate cerca, ve despacio por él y rechaza lo que le ataque. No montes ni uses la piedra de hogar fuera de su alcance. {npc:8579} también está en el puerto.",

	-- Step 32: Steamwheedle Port
	-- {npc:5955} Tooga
	["{npc:5955}, beside her: Oasis"] = "{npc:5955}, a su lado: Oasis",

	-- Step 33: Slake That Thirst
	-- {spell:686} Shadow Bolt
	["Careful: Shadow Mages (level 42-43) call a Voidwalker while out of combat and attack with Immolate and {spell:686}. Thieves can Disarm you, Rogues move around in Sneak, and Assassins use Execute once you are at 20% health or less."] = "Cuidado: los hechiceros de las sombras (nivel 42-43) invocan a un abisario fuera de combate y atacan con Inmolar y {spell:686}. Los pícaros pueden desarmarte, los rufianes se mueven en Sigilo, y los asesinos usan Ejecutar cuando estás al 20% de vida o menos.",

	-- Step 34: Gadgetzan
	-- {quest:654} Tanaris Field Sampling
	["Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts {quest:654}, a two-hour timer, so use it on the way back north from Scrimshank's hive."] = "Guarda la Fuente de energía modelo 4711-FTZ que te dio Bilgewhizzle: inicia {quest:654}, con un temporizador de dos horas, así que úsala al volver al norte desde la colmena de Patagolpe.",

	-- Step 35: Andi Lynn
	-- {npc:11758} Andi Lynn · {area:983} Dunemaul Compound
	["{npc:11758} stands a few steps from Bilgewhizzle: the {area:983}."] = "",

	-- Step 36: Gadgetzan
	-- {quest:2864} Tran'rek · {quest:3362} Thistleshrub Valley · {area:1938} Broken Pillar
	-- was: ["Keep {quest:2864}'s {quest:3362}: its Rootshapers (49-50) come with the {area:983} at the {area:1938}, on the way into Un'Goro at about 51."] = "Conserva {quest:3362} de {quest:2864}: sus Formarraíces (49-50) van con {area:983} en {area:1938}, de camino a Un'Goro hacia el nivel 51."
	["Keep {quest:2864}'s {quest:3362}: its Rootshapers (49-50) come at the {area:1938}, on the way into Un'Goro at about 51."] = "",
	-- {item:8526} Violet Tragan · {zone:1425} Hinterlands
	["the {item:8526} grows in the {zone:1425}, around level 48"] = "el {item:8526} crece en {zone:1425}, hacia el nivel 48",

	-- Step 38: Scrimshank's gear
	["Scrimshank's gear"] = "Equipo de análisis de Patagolpe",
	["Further south, Junior Surveyor Scrimshank's gear lies at the mouth of a Centipaar hive.\nCareful: One bug guards the gear. Many bugs patrol the tunnels, some of them level 50, so fights often pull extra adds."] = "Más al sur, el equipo del aperador junior Scrimshank está en la entrada de una colmena Centipaar.\nCuidado: un bicho guarda el equipo. Muchos bichos patrullan los túneles, algunos de nivel 50, así que las peleas a menudo arrastran refuerzos extra.",
	["Below ground"] = "Bajo tierra",

	-- Step 39: OOX-17/TN
	["OOX-17/TN"] = "OOX-17/TN",
	-- {area:977} Steamwheedle Port · {area:35} Booty Bay
	["Only with the distress beacon: OOX-17/TN sits south-east of Scrimshank's hive. Escort it north to {area:977}; its reward waits with Oglethorpe in {area:35}.\nCareful: The escort has two ambushes. Three level 47 scorpids attack near the start. Near the end, by the beach, three Wastewander humans attack: one mage and two assassins, around level 44."] = "Solo con el localizador de emergencia: OOX-17/TN está al sureste de la colmena de Patagolpe. Escóltalo al norte hasta {area:977}; su recompensa te espera con Oglethorpe Obnoticus en {area:35}.\nCuidado: la escolta tiene dos emboscadas. Tres escórpidos de nivel 47 atacan cerca del inicio. Cerca del final, junto a la playa, atacan tres humanos Vagayermo: un mago y dos asesinos, de nivel 44 más o menos.",

	-- Step 40: Tanaris Field Sampling
	["A sample can fail, so it can take several tries to get eight of each."] = "",
	-- {quest:654} Tanaris Field Sampling · {npc:7407} Chief Engineer Bilgewhizzle
	["Only without a power source ({quest:654} abandoned, or its two hours ran out): {npc:7407}"] = "",
	-- {area:976} Gadgetzan
	["Wastewander Water Pouches, from the Wastewander camps east of {area:976}"] = "",
	-- {npc:7407} Chief Engineer Bilgewhizzle · {item:8524} Model 4711-FTZ Power Source
	["{npc:7407}: a new {item:8524}"] = "",
	-- {item:8524} Model 4711-FTZ Power Source · {quest:841} Another Power Source? · {npc:7407} Chief Engineer Bilgewhizzle · {area:976} Gadgetzan · {quest:654} Tanaris Field Sampling
	["Use the {item:8524}: it starts the quest and its two-hour timer. No power source, or the timer ran out? {quest:841} from {npc:7407} trades a new one for ten Wastewander Water Pouches, from the Wastewander camps east of {area:976}, once {quest:654} is out of your log."] = "",

	-- Step 41: Chief Engineer Bilgewhizzle
	-- {npc:5204} Apothecary Zinge · {zone:1458} Undercity
	["for {npc:5204} in the {zone:1458}, around level 52"] = "para {npc:5204} en {zone:1458}, sobre el nivel 52",

	-- Step 42: Gadgetzan
	-- {npc:7010} Zilzibin Drumlore · {zone:1454} Orgrimmar
	["for {npc:7010} in {zone:1454}, around level 50"] = "para {npc:7010} en {zone:1454}, hacia el nivel 50",
	-- {item:4306} Silk Cloth · {npc:8661} Auctioneer Beardo · {area:247} Grimesilt Dig Site · {zone:1427} Searing Gorge
	["{item:4306}: {npc:8661}, for Caught! at the {area:247} in the {zone:1427} (next guide)"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east to Fizzledowser on the west side of {area:976}; {npc:7771} is south from there."] = "De vuelta al este, con Fizzledowser, en el lado oeste de {area:976}; {npc:7771} está al sur desde ahí.",
	-- ["Back north, just south of {area:976}, use the {item:8524} now: the two-hour timer starts. The Blisterpaw Hyenas, Glasshide Basilisks and Scorpid Hunters share the dunes here. Each can drop an untested sample: use it, and it either passes as an acceptable one or is lost. Keep killing until you have eight of each."] = "De vuelta al norte, justo al sur de {area:976}, usa ahora la {item:8524}: empieza el temporizador de dos horas. Las Hienas Zarpampolla, los Basiliscos Pielvidrio y los Cazadores escórpidos comparten aquí las dunas. Cada uno puede soltar una muestra sin analizar: úsala y, o bien resulta aceptable, o bien se pierde. Sigue matando hasta tener ocho de cada.",
	-- ["Back north, just south of {area:976}, use the {item:8524} now: the two-hour timer starts. The Blisterpaw Hyenas, Glasshide Basilisks and Scorpid Hunters share the dunes here. Each can drop an untested sample: use it, and it either passes as an acceptable one or is lost. Keep killing until you have eight of each. No power source in your bags, or its two hours ran out? Abandon {quest:654} if it is in your log, then take Another Power Source? from {npc:7407}: he gives a new one for ten more Wastewander Water Pouches, from the Wastewander camps east of {area:976}."] = "De vuelta al norte, justo al sur de {area:976}, usa {item:8524} ahora: empieza el temporizador de dos horas. Las hienas Zarpampolla ({npc:5426}), los basiliscos Pielvidrio ({npc:5419}) y los cazadores escórpidos ({npc:5422}) comparten las dunas de aquí. Cada uno puede soltar una muestra sin probar: úsala y o pasa como aceptable o se pierde. Sigue matando hasta tener ocho de cada. ¿Sin fuente de energía en las bolsas, o se acabaron sus dos horas? Abandona {quest:654} si está en tu registro y luego acepta ¿Otra fuente de energía? de {npc:7407}: te da una nueva por diez odres de agua Deambuladores más, de los campamentos Deambuladores al este de {area:976}.",
	-- ["Below ground: the plans, on the {area:1443}'s upper ledge"] = "Bajo tierra: los planos, en la cornisa superior de {area:1443}",
	-- ["Boat to {area:16727}"] = "Barco a {area:16727}",
	-- ["Boat to {area:35}"] = "Barco a {area:35}",
	-- ["Dark Iron Lookouts"] = "Vigías Hierro Negro",
	-- ["Dig up the {quest:3161} ornaments around the {area:1938} and north of the {area:983}. Leave the ogres for now: {npc:12046} is 49 and the Brutes 46-48; the {area:983} comes at the end of 40-50/06, at about 52."] = "Desentierra los adornos de {quest:3161} alrededor de {area:1938} y al norte de {area:983}. Deja a los ogros por ahora: {npc:12046} es de nivel 49 y los Brutos de 46-48; {area:983} llega al final de 40-50/06, hacia el nivel 52.",
	-- ["Fly to {area:1637} and train: the next guide's training stop is the {zone:1458}, which has no Hunter or Shaman trainer. Then fly to {area:392}."] = "Vuela a {area:1637} y entrena: la siguiente parada de entrenamiento de la guía es {zone:1458}, que no tiene instructor de cazadores ni de chamanes. Luego vuela a {area:392}.",
	-- ["Fly to {area:1638} and train with {npc:3033} on {area:1639}, then fly to {area:392}."] = "Vuela a {area:1638} y entrena con {npc:3033} en {area:1639}; luego vuela a {area:392}.",
	-- ["Fly to {area:340}"] = "Vuela a {area:340}",
	-- ["Fly to {area:392}"] = "Vuela a {area:392}",
	-- ["From the {area:35} flight master, above the harbour."] = "Desde el maestro de vuelo de {area:35}, sobre el puerto.",
	-- ["From {area:16727}, ride into the {zone:1427} by its eastern pass, then west to the dig site. The {object:173265} stands at its southern end; the Dark Iron Geologists dig just north of it. Bring 15 {item:4306} (the Auction House sells it)."] = "Desde {area:16727}, entra en {zone:1427} por su paso del este y luego cabalga al oeste hasta la excavación. El {object:173265} está en su extremo sur; los Geólogos Hierro Negro excavan justo al norte. Lleva 15 {item:4306} (se vende en la casa de subastas).",
	-- ["Further south, Junior Surveyor Scrimshank's gear lies at the mouth of a Centipaar hive."] = "Más al sur, el equipo de análisis de Patagolpe está en la entrada de una colmena Centipaar.",
	-- ["Greater Lava Spiders"] = "Arañas de lava abrasadoras",
	-- ["Heavy War Golems patrol the Cauldron below Kalaran and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it."] = "Los Gólems de guerra pesados patrullan La Caldera bajo Kalaran y sueltan el aceite; los Elementales de magma y los Elementales de fuego que vagan entre ellos sueltan los corazones. Los Capataces Hierro Negro y los Esclavistas Hierro Negro arrean a los esclavos por los caminos; un Esclavista puede soltar la {item:11818}: guárdala.",
	-- ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Los Gólems de guerra pesados patrullan La Caldera bajo {npc:8479} y sueltan el aceite; los Elementales de magma y los Elementales llameantes que vagan entre ellos sueltan los corazones. Los Capataces y Esclavistas Hierro Negro arrean a los esclavos por los caminos; un Esclavista puede soltar la {item:11818}: guárdala.\nLas Lavarañas superiores recorren las mesetas y las charcas de lava del suroeste de la garganta.\n{area:1443} se abre al norte de La Caldera. Los Incendosaurios nadan en sus charcas de lava: atráelos al borde. Los planos secretos están en la cornisa superior del foso.\nCuidado: los Esclavistas Hierro Negro (nivel 45-46) piden ayuda a aliados a menos de 15 m al atraerlos, lanzan Red desde hasta 15 m y usan Desgarrar cuerpo a cuerpo. Los Incendosaurios y Lavarañas más grandes son de nivel 49: atráelos de uno en uno.",
	-- ["His next request needs the {item:10552} from elite cultists: leave it."] = "Su siguiente encargo pide el {item:10552} de fieles élite: déjalo.",
	-- ["Into {zone:1427}"] = "Hacia {zone:1427}",
	-- ["Keep {quest:2864}'s {quest:3362}: its Rootshapers (49-50) come with the {area:983} at the {area:1938}, on the way into Un'Goro at about 51."] = "Conserva {quest:3362} de {quest:2864}: sus Formarraíces (49-50) van con {area:983} en {area:1938}, de camino a Un'Goro hacia el nivel 51.",
	-- ["Only with the {item:11818}: back east to the {object:173265} at the dig site."] = "Solo con la {item:11818}: vuelve al este hasta el {object:173265} de la excavación.",
	-- ["Ride back north to {area:1446}, just past {npc:8479}."] = "Cabalga de vuelta al norte hasta {area:1446}, justo pasado {npc:8479}.",
	-- ["Ride back north to {area:1446}. Stay here: the next guide starts with the flight to {area:75}."] = "Vuelve al norte hasta {area:1446}. Quédate aquí: la siguiente guía empieza con el vuelo a {area:75}.",
	-- ["Ride north-west across the gorge; {area:1446} is the scaffolded camp in the north-west."] = "Cabalga al noroeste cruzando la garganta; {area:1446} es el campamento con andamios del noroeste.",
	-- ["Ride south from {area:1446} into the Cauldron: the Dark Iron Taskmasters and Slavers drive the slaves on the paths, and the Heavy War Golems patrol the floor below {npc:8479}. Careful: the biggest golems are 49: pull them one at a time."] = "Cabalga al sur desde {area:1446} hacia La Caldera: los Capataces y Esclavistas Hierro Negro arrean a los esclavos por los caminos, y los Gólems de guerra pesados patrullan el fondo bajo {npc:8479}. Cuidado: los gólems más grandes son de nivel 49: atráelos de uno en uno.",
	-- ["Ride south-west to {area:976}."] = "Cabalga al suroeste hasta {area:976}.",
	-- ["South down the road again."] = "Vuelve al sur por el camino.",
	-- ["South of the {area:982} the Dunemaul ogres hold their compound, with {npc:12046} at its eastern end. Dig up {quest:3161} ornaments between the fights."] = "Al sur de {area:982}, los ogros Machacaduna ocupan su base, con {npc:12046} en el extremo este. Desentierra adornos de {quest:3161} entre combate y combate.",
	-- ["South-east of Gadgetzan the Wastewander bandits camp in the dunes; {npc:7847} stands in the eastern camp."] = "Al sureste de Gadgetzan acampan los Bandidos Deambuladores en las dunas; {npc:7847} está en el campamento del este.",
	-- ["The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the {item:18960}."] = "Los Vigías Hierro Negro vigilan las crestas alrededor de las torres de guardia al sur de La Caldera; uno de cada diez, más o menos, lleva el {item:18960}.",
	-- ["The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron; half of them carry a {item:10551}, one in ten the {item:18959}. Slaves, Slavers and Taskmasters carry daggers too."] = "Los Vapoherreros Hierro Negro trabajan en los hornos del centro de La Caldera; la mitad lleva una {item:10551} y uno de cada diez la {item:18959}. Los esclavos, Esclavistas y Capataces también llevan dagas.",
	-- ["The Greater Lava Spiders roam the plateaus and lava pools in the south-west of the gorge."] = "Las Arañas de lava abrasadoras recorren las mesetas y pozas de lava del suroeste de la garganta.",
	-- ["The Steamsmiths' furnaces"] = "Los hornos de los Vapoherreros",
	-- ["The boat to {area:35} docks at {area:392}'s pier, below the flight master's hill."] = "El barco a {area:35} atraca en el muelle de {area:392}, bajo la colina del maestro de vuelo.",
	-- ["The {area:247}"] = "{area:247}",
	-- ["The {object:142071} machine, in the middle of town: the egg is in southern {zone:1444}, around level 50"] = "La máquina {object:142071}, en el centro del pueblo: el huevo está en el sur de {zone:1444}, hacia el nivel 50",
	-- ["The {object:179827} board"] = "El tablón {object:179827}",
	-- ["Use the {item:8524}"] = "Usa la {item:8524}",
	-- ["Velarok Windblade"] = "Velarok Windblade",
	-- ["Velarok stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "Velarok está solo al sur de {area:1446}, al borde de La Caldera. Escucha su historia.",
	-- ["West of Gadgetzan, use the {item:8584} beside the water hole in the troll camp."] = "Al oeste de Gadgetzan, usa la {item:8584} junto a la charca del campamento trol.",
	-- ["West of the compound the cactus creatures fill the valley; only the Dew Collectors (47-48) carry a dew gland. Most mobs in {zone:1446} can drop OOX-17/TN's distress beacon, rarely: keep it if you see one.\nCareful: The other thistleshrub mobs in the area are level 48-50 and wander a lot, so you can easily pull extra mobs: take the Dew Collectors at the valley's edge, and leave {quest:2864}'s Gnarled Thistleshrubs and Rootshapers for the {area:1938} ride into Un'Goro at about 51."] = "Al oeste de la base, las criaturas cactus llenan el valle; solo los Colectores de rocío (47-48) llevan una glándula de rocío. Casi todos los enemigos de {zone:1446} pueden soltar, rara vez, el Localizador de emergencia OOX-17/TN: guárdalo si te sale uno.\nCuidado: los demás cardizales de la zona son de nivel 48-50 y deambulan mucho, así que es fácil atraer enemigos de más: mata a los Colectores de rocío del borde del valle y deja los Cardizales nudosos y los Formarraíces de {quest:2864} para el viaje a {area:1938} de camino a Un'Goro, hacia el nivel 51.",
	-- ["West of the compound the cactus creatures fill the valley; only the Dew Collectors carry a dew gland. Most mobs in {zone:1446} can drop OOX-17/TN's distress beacon, rarely: keep it if you see one.\nCareful: The other thistleshrub mobs in the area are level 49-50 and wander a lot, so you can easily pull extra mobs."] = "Al oeste de la base, las criaturas cactus llenan el valle; solo los Colectores de rocío Cardizal llevan una glándula de rocío. Casi todos los enemigos de {zone:1446} pueden soltar, rara vez, el Localizador de emergencia OOX-17/TN: guárdalo si te sale uno.\nCuidado: los demás cardizales de la zona son de nivel 49-50 y deambulan mucho, así que es fácil atraer enemigos de más.",
	-- ["West, the Centipaar insects swarm around their hives; any of them drops the parts."] = "Al oeste, los insectos Centipaar pululan alrededor de sus colmenas; cualquiera de ellos suelta los trozos.",
	-- ["West, the Centipaar insects swarm around their hives; any of them drops the parts.\nCareful: Centipaar Swarmers cast {npc:4196} both in and out of combat, which brings small adds that interrupt you. The Sandreavers are 49-50: take the Workers and Tunnelers."] = "Al oeste, los insectos Centipaar pululan alrededor de sus colmenas; cualquiera suelta las piezas.\nCuidado: los Enjambristas Centipaar lanzan {npc:4196} dentro y fuera de combate, lo que atrae pequeños añadidos que te interrumpen. Los Atracadunas son de nivel 49-50: ve a por los Obreros y los Tuneleros.",
	-- ["the {object:150075} in the square"] = "el {object:150075} de la plaza",
	-- ["the {object:173265}"] = "el {object:173265}",
	-- ["{area:1099} flight master"] = "Maestro de vuelo de {area:1099}",
	-- ["{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge."] = "{area:1443} se abre al norte de La Caldera. Los Incendosaurios nadan en sus pozas de lava: atráelos hasta el borde. Los planos secretos están en la cornisa superior de la fosa.",
	-- ["{area:246}'s slavers and golems"] = "los esclavistas y gólems de {area:246}",
	-- ["{area:392} pier"] = "Muelle de {area:392}",
	-- ["{area:976} and the {zone:1427} at 46-48: the Wastewander camps, {npc:5955}'s escort and {area:1446}."] = "{area:976} y {zone:1427} a nivel 46-48: los campamentos Wastewander, la escolta de {npc:5955} y {area:1446}.",
	-- ["{area:976} and the {zone:1427} at 47-49: the Wastewander camps, {npc:5955}'s escort and {area:1446}."] = "{area:976} y {zone:1427} a nivel 47-49: los campamentos Wastewander, la escolta de {npc:5955} y {area:1446}.",
	-- ["{item:11818}, a rare drop"] = "{item:11818}, botín poco común",
	-- ["{npc:11758}'s {area:983} stays in your log for the {area:1938} at about 52."] = "{area:983} de {npc:11758} se queda en tu registro para {area:1938}, hacia el nivel 52.",
	-- ["{npc:11758}: keep it, the Dunemaul ogres and Gor'marok (49) wait for the {area:1938} at about 52, at the end of 40-50/06"] = "{npc:11758}: consérvala, los ogros Dunemaul y Gor'marok (49) esperan en {area:1938} hacia el nivel 52, al final de 40-50/06",
	-- ["{npc:5955} waits in the valley. Walk him all the way to his wife {npc:6015} in {area:977}, north-east across the desert: stay close, slow down for him and fight off what attacks him. Do not mount or hearth out of his reach. {npc:8579} stands in the port too."] = "{npc:5955} espera en el valle. Acompáñalo hasta su esposa, {npc:6015}, en {area:977}, al noreste cruzando el desierto: no te alejes, ve despacio para que te siga y defiéndelo de lo que le ataque. No montes ni uses la piedra de hogar lejos de él. {npc:8579} también está en el puerto.",
	-- ["{npc:8479} stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "{npc:8479} está solo al sur de {area:1446}, al borde de La Caldera. Escucha su historia.",
	-- ["{zone:1427}: kill these as you meet them"] = "{zone:1427}: mata a estos según te los encuentres",
}
