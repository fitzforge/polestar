-- Spanish (Latin America) (esMX): the guide forever/alliance/06-ashenvale (forever/alliance/06-ashenvale.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kerlonian Evershade
	-- {npc:11218} Kerlonian Evershade · {area:448} Grove of the Ancients · {area:442} Auberdine · {item:13536} Horn of Awakening · {zone:1439} Darkshore
	["{npc:11218} sleeps beside Arbal at the {area:448}, back north from the glaive (Druids: south along the road from {area:442}). His quest gives the {item:13536}, which wakes him, and he falls asleep again on the way south to his bag at the southern edge of {zone:1439}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "{npc:11218} duerme junto a Arbal en {area:448}, de vuelta al norte desde la guja (druidas: al sur por el camino desde {area:442}). Su misión da el {item:13536}, que lo despierta, y se vuelve a dormir de camino al sur hasta su bolsa, en el extremo sur de {zone:1439}.\nCuidado: emboscadas preparadas de tres enemigos cada una atacan a lo largo del camino.",
	-- {npc:11218} Kerlonian Evershade · {zone:1439} Darkshore · {npc:11219} Liladris Moonriver · {area:413} Maestra's Post
	["Escort {npc:11218} south along the road to his bag at the southern edge of {zone:1439}, then go on to {npc:11219} at {area:413}."] = "Escolta a {npc:11218} al sur por el camino hasta su bolsa, en el borde sur de {zone:1439}, luego sigue hasta {npc:11219} en {area:413}.",

	-- Step 4: Bathran's Haunt: kill these as you meet them
	-- {area:411} Bathran's Haunt
	["{area:411}: kill these as you meet them"] = "{area:411}: mata a estos según te los encuentres",
	-- {area:411} Bathran's Haunt · {item:5366} Glowing Soul Gem
	["North of Maestra's Post, plant bundles lie around the ruins of {area:411}. Dark Strand cultists hold the ruins just south of them: any of them can drop the {item:5366}."] = "Al norte de Atalaya de Maestra hay manojos de plantas alrededor de las ruinas de {area:411}. Los cultores de la Facción Oscura ocupan las ruinas justo al sur: cualquiera puede soltar la {item:5366}.",
	-- {quest:1010} Bathran's Hair
	["{quest:1010}, from the plant bundles"] = "{quest:1010}, de los manojos de plantas",

	-- Step 6: Astranaar
	-- {area:413} Maestra's Post · {npc:3845} Shindrell Swiftfire · {npc:4079} Sentinel Thenysil · {npc:3996} Faldreas Goeth'Shael · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3996} just east of them, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "El camino desde {area:413} llega junto al maestro de vuelo: {npc:3845} y {npc:4079} están ahí, {npc:3996} justo al este de ellos, {npc:3691} en la posada y {npc:3894} dentro del edificio de más allá.",
	-- {npc:3996} Faldreas Goeth'Shael · {npc:3994} Keeper Albagorm · {area:467} Stonetalon Peak
	["{npc:3996}: for {npc:3994} at {area:467}, at the end of the Stonetalon trip"] = "{npc:3996}: para {npc:3994} en {area:467}, al final del viaje a Sierra Espolón",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}, in the inn"] = "{npc:3691}, en la posada",
	-- {npc:3691} Raene Wolfrunner · {quest:990} Trek to Ashenvale · {area:442} Auberdine
	["{npc:3691}: {quest:990}, from {area:442}"] = "{npc:3691}: {quest:990}, desde {area:442}",
	-- {npc:3691} Raene Wolfrunner · {npc:3987} Dal Bloodclaw
	["{npc:3691}: {npc:3987}, north of town, at the end of this visit"] = "{npc:3691}: {npc:3987}, al norte del pueblo, al final de esta visita",
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside"] = "{npc:3894}, adentro",

	-- Step 7: Elune's Tear
	-- {area:415} Astranaar
	["The tears glow on the small isle east of {area:415}."] = "Las lágrimas brillan en el islote al este de {area:415}.",

	-- Step 8: Astranaar
	-- {area:415} Astranaar · {npc:3894} Pelturas Whitemoon
	["Back to {area:415} on the way to the west: {npc:3894} is inside the building beyond the inn."] = "De vuelta a {area:415}, de camino al oeste: {npc:3894} está dentro del edificio de más allá de la posada.",

	-- Step 9: The Ruins of Stardust
	-- {area:415} Astranaar · {area:421} Mystral Lake
	-- plural, as words: Shadethicket Raincallers = {npc:3783} Shadethicket Raincaller
	["South-west from {area:415}: west of {area:421}, the stardust bushes grow among the ruins.\nCareful: Shadethicket Raincallers and Wood Shapers (22–24) stand among the bushes. Clear one bush at a time; don’t run through the camp."] = "Al suroeste de {area:415}: al oeste de {area:421}, los arbustos de polvo de estrellas crecen entre las ruinas.\nCuidado: los clamalluvias y formaderas Sombramatorral (22-24) están entre los arbustos. Limpia un arbusto a la vez; no atravieses el campamento corriendo.",

	-- Step 10: Ilkrud Magthrull
	-- {area:418} The Ruins of Stardust · {area:417} Fire Scar Shrine · {npc:3664} Ilkrud Magthrull
	["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Careful: two Felslayers (22-23) stand right beside {npc:3664} (24), a caster who summons voidwalkers once he is below half health. Pull the Felslayers away one at a time first, then interrupt {npc:3664} or kill him fast. If your class struggles at this level, bring a friend."] = "",

	-- Step 11: Shrine of Aessina
	-- {area:417} Fire Scar Shrine · {npc:3585} Therysil · {area:416} Shrine of Aessina
	["North of the {area:417}, {npc:3585} waits at the {area:416}."] = "Al norte de {area:417}, {npc:3585} espera en {area:416}.",

	-- Step 12: Teronis' Corpse
	-- {area:441} Lake Falathim · {item:5463} Glowing Gem
	["North again to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Otra vez al norte, hasta la orilla de {area:441}. Teronis yace entre los múrlocs Gapo Salino; cualquier múrloc puede soltar la {item:5463}.",

	-- Step 13: Maestra's Post
	-- {area:413} Maestra's Post
	["North-east from the lake to {area:413}."] = "Al noreste del lago hasta {area:413}.",
	-- {npc:3663} Delgren the Purifier · {zone:1440} Ashenvale
	["{npc:3663}: its circles are for your next {zone:1440} visit, at about 30"] = "{npc:3663}: sus círculos son para tu próxima visita a {zone:1440}, cerca del nivel 30",

	-- Step 14: The Zoram Strand
	-- {area:413} Maestra's Post · {area:414} Zoram Strand · {npc:3846} Talen
	["West from {area:413} to the coast, then north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "Al oeste desde {area:413} hasta la costa, y luego al norte hasta {area:414}. {npc:3846} acampa en la playa; las nagas Colafuria llenan la orilla.",
	-- {item:5424} Ancient Statuette
	["{item:5424}, in the ruins on the shore"] = "{item:5424}, en las ruinas de la orilla",
	-- {item:5490} Wrathtail Head
	["{item:5490}: any Wrathtail naga on the strand"] = "{item:5490}: cualquier naga Colafuria de la playa",

	-- Step 16: Ruuzel
	-- {quest:1009} Ruuzel · {area:414} Zoram Strand
	["{quest:1009} and his Wrathtail guards stand on the small islet just off the northern tip of the {area:414}: swim across to it."] = "{quest:1009} y sus guardias Cola Rabiosa están en el islote justo frente a la punta norte de {area:414}: cruza a nado.",

	-- Step 17: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {npc:4787} Argent Guard Thaelrid · {zone:1457} Darnassus
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. The way in is the sunken ruins at the north end of the strand: go down the stairs into the pit, swim through the tunnels under the wall, past the blue crystals, to the portal.\nInside: the naga and the satyrs drop the Corrupted Brain Stems for Gershala. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, has a quest for {zone:1457}, which this route leaves to the Dungeons page."] = "{area:2797} es una mazmorra para un grupo de cinco, de nivel 22 a 30 más o menos, y un recorrido completo dura cerca de una hora. La entrada son las ruinas hundidas en el extremo norte de la playa: baja por la escalera al pozo, nada por los túneles bajo el muro, pasando los cristales azules, hasta el portal.\nAdentro: los nagas y los sátiros sueltan los bulbos raquídeos corruptos para Gershala. {npc:4787}, junto a una fogata en una sala lateral sumergida al lado de la sala de Ghamoo-ra, tiene una misión para {zone:1457}, que esta ruta deja a la página Calabozos.",
	-- {quest:1275} Researching the Corruption
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{quest:1275}: Corrupted Brain Stems"] = "{quest:1275}: bulbos raquídeos corruptos",

	-- Step 19: Astranaar
	-- {area:415} Astranaar · {area:414} Zoram Strand · {npc:3845} Shindrell Swiftfire · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["Hearth to {area:415}, where your hearthstone is bound, or follow the road east from the {area:414}: {npc:3845} stands by the flight master, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Usa la piedra de hogar para volver a {area:415}, donde está vinculada, o sigue el camino al este desde {area:414}: {npc:3845} está junto al maestro de vuelo, {npc:3691} en la posada y {npc:3894} dentro del edificio de más allá.",
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845}: the Pridewings, on the way north through Stonetalon"] = "{npc:3845}: los Alargullo, de camino al norte por Sierra Espolón",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}: the Foulweald, after Stonetalon"] = "{npc:3691}: los Maderiza, después de Sierra Espolón",

	-- Step 20: Stonetalon Mountains
	-- {area:421} Mystral Lake · {area:1276} Talondeep Path · {area:461} Windshear Crag · {area:2160} Windshear Mine
	["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}, north of the {area:2160}."] = "Ve al sur pasando {area:421} hasta el túnel de {area:1276}; sale en {area:461}, en Sierra Espolón, al norte de {area:2160}.",

	-- Step 21: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} at the east end of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "Defender a {npc:4276} es difícil solo a este nivel: se recomienda agruparse, busca gente con quien hacerlo. Sáltalo si vas solo.\n{npc:4276} mina en el fondo de {area:2160}, en el extremo este del risco, pasando sus kóbolds (nivel 19-23). Háblale y luego mantenlo con vida cinco minutos mientras mina: una docena o más de kóbolds lo atacan en oleadas, primero los de cuerpo a cuerpo y luego los lanzadores de hechizos, y los kóbolds de la propia mina reaparecen en medio de la pelea. Si muere, la misión fracasa.",
	["Below ground"] = "Bajo tierra",
	-- {npc:4276} Piznik
	["Keep {npc:4276} alive while he mines, below ground"] = "Mantén con vida a {npc:4276} mientras mina, bajo tierra",

	-- Step 22: Windshear Crag
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle · {area:1076} Webwinder Path
	["{npc:4080} and {npc:4077} camp on the {area:1076}, south-west of the mine."] = "{npc:4080} y {npc:4077} acampan en {area:1076}, al suroeste de la mina.",

	-- Step 23: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle
	["His hut stands just north of {npc:4080} and {npc:4077}."] = "Su choza está justo al norte de {npc:4080} y {npc:4077}.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, adentro",

	-- Step 24: Ziz Fizziks
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}, adentro",

	-- Step 25: Windshear Crag: kill these as you meet them
	-- {area:461} Windshear Crag
	["{area:461}: kill these as you meet them"] = "{area:461}: mata a estos según te los encuentres",
	-- {area:461} Windshear Crag
	["The Venture Co. clear the forest of {area:461}. Loggers and Deforesters work all over it; the Operators run the shredders and one carries the blueprints."] = "Ventura y Cía. tala el bosque de {area:461}. Madereros y Deforestadores trabajan por todas partes; los Operadores manejan las trituradoras y uno lleva los planos.",

	-- Step 26: Webwinder Path
	["Inside"] = "Adentro",

	-- Step 27: Night Elf Courier
	-- {area:1076} Webwinder Path · {npc:16458} Innkeeper Faralia · {area:467} Stonetalon Peak
	["West from the {area:1076} along the road, past the Pridewing slopes: the courier waits by the road on their west side. His supplies drop from the Pridewings, and {npc:16458} at {area:467}, at the end of the road north, takes them."] = "Al oeste desde {area:1076} por el camino, pasando las laderas de los Alargullo: el mensajero espera junto al camino en su lado oeste. Los Alargullo sueltan sus suministros, y {npc:16458} en {area:467}, al final del camino al norte, los recibe.",

	-- Step 28: The Pridewings
	["The Pridewings"] = "Los Alargullo",
	-- {npc:5928} Sorrow Wing
	-- plural, as words: Pridewing Wyverns = {npc:4012} Pridewing Wyvern
	["Pridewing Wyverns (21-22) and Consorts (22-23) nest on the slopes either side of the road, Skyhunters (23-24) a little further north-east. Any of them drops the venom sacs and the courier's supplies: start with the Consorts right beside the courier and work back along the road.\nCareful: {npc:5928}, a rare elite wyvern (27), flies over the Pridewing slopes and the road north: leave it alone."] = "Los dracoleones (21-22) y consortes (22-23) Alargullo anidan en las laderas a ambos lados del camino, y los cazacielos (23-24) un poco más al noreste. Cualquiera de ellos suelta las bolsas de veneno y los suministros del mensajero: empieza por los consortes justo al lado del mensajero y vuelve trabajando por el camino.\nCuidado: {npc:5928}, un dracoleón élite raro (27), vuela sobre las laderas de los Alargullo y el camino al norte: déjalo tranquilo.",

	-- Step 29: Stonetalon Peak
	-- {area:467} Stonetalon Peak · {npc:3994} Keeper Albagorm · {npc:16458} Innkeeper Faralia
	["North along the road to {area:467}: {npc:3994} stands by the flight master, {npc:16458} in the inn just west of them."] = "Al norte por el camino hasta {area:467}: {npc:3994} está junto al maestro de vuelo y {npc:16458}, en la posada justo al oeste de ellos.",
	-- {quest:1057} Reclaiming the Charred Vale · {zone:1443} Desolace
	["{quest:1057}: cleared on the {zone:1443} guide's pass through the vale"] = "",
	-- {npc:16458} Innkeeper Faralia
	["{npc:16458}, in the inn"] = "{npc:16458}, en la posada",

	-- Step 30: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "Vuela a {area:415}",
	-- {area:467} Stonetalon Peak
	["{area:467} flight master"] = "Maestro de vuelo de {area:467}",

	-- Step 31: Shindrell Swiftfire
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845} stands by the flight master where you land."] = "{npc:3845} está junto al maestro de vuelo donde aterrizas.",

	-- Step 32: The Foulweald
	["The Foulweald"] = "Los Maderiza",
	-- {area:415} Astranaar
	["South-east from {area:415}, south of the road: the Foulweald furbolgs live in the woods. The Den Watcher and the Ursas guard the den at its north-west corner.\nCareful: The Den Watcher and the Ursas (24-25) stand together at the den: pull them one at a time."] = "Al sureste de {area:415}, al sur del camino: los fúrbolgs Maderiza viven en el bosque. El vigilante del cubil y las ursas custodian la guarida en su esquina noroeste.\nCuidado: el vigilante del cubil y las ursas (24-25) están juntos en la guarida: atráelos de uno en uno.",

	-- Step 33: Gleaming Crescent Pendant
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	-- plural, as words: Shadethicket Bark Rippers = {npc:3784} Shadethicket Bark Ripper
	["South-east of the Foulweald, the {object:669176} lies in the grass: {npc:3961}, in {area:415}'s inn, takes it.\nCareful: two Shadethicket Bark Rippers (26-27) stand within a few steps of it: pull them one at a time before you pick it up."] = "Al sureste de los Maderiza, el {object:669176} está en el pasto: {npc:3961}, en la posada de {area:415}, lo recibe.\nCuidado: dos desgarracortezas Sombramatorral (26-27) están a unos pasos de él: atráelos de uno en uno antes de recogerlo.",
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}: para {npc:3961} en {area:415}",

	-- Step 34: Mystral Lake
	-- {npc:3885} Sentinel Velene Starstrike · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:12759} Tideress
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["{npc:3885} is at the {area:420} on the east shore of {area:421}, where Befouled Water Elementals (23-25) wade. {npc:12759}, a level 27 water elemental, walks the west shore among them."] = "{npc:3885} está en {area:420}, en la orilla este de {area:421}, donde los elementales de agua podrida vadean. {npc:12759}, una elemental de agua de nivel 27, recorre la orilla oeste entre ellos.",
	["Underwater"] = "Bajo el agua",
	-- {item:5456} Divining Scroll
	-- plural, as words: Intact Elemental Bracers = {item:12220} Intact Elemental Bracer
	["Kill the elementals for 5 Intact Elemental Bracers, then use the {item:5456}"] = "Mata a los elementales hasta tener 5 Brazales elementales intactos ({item:12220}) y luego usa el {item:5456}",

	-- Step 35: Dal Bloodclaw
	-- {area:421} Mystral Lake · {area:415} Astranaar · {npc:3987} Dal Bloodclaw
	["North from {area:421}, past {area:415}'s east side, to the Thistlefur camp: {npc:3987} leads the furbolgs there. Then south to {area:415}.\nCareful: Dal is level 25, and the furbolgs near him usually join in when he is pulled. Kill the ones along his path first so you fight him alone."] = "Al norte desde {area:421}, pasando el lado este de {area:415}, hasta el campamento Piel de Cardo: {npc:3987} dirige a los fúrbolgs ahí. Luego al sur hasta {area:415}.\nCuidado: Dal es de nivel 25, y los fúrbolgs cercanos suelen sumarse cuando lo atraes. Mata primero a los de su camino para pelear con él solo.",

	-- Step 36: Astranaar
	-- {npc:3987} Dal Bloodclaw · {area:415} Astranaar · {npc:3691} Raene Wolfrunner · {npc:3961} Maliynn
	["South from {npc:3987}'s camp to {area:415}: {npc:3691} and {npc:3961} are in the inn, the flight master at the west end."] = "Al sur desde el campamento de {npc:3987} hasta {area:415}: {npc:3691} y {npc:3961} están en la posada, y el maestro de vuelo, en el extremo oeste.",
	-- {npc:3961} Maliynn
	["{npc:3961}, in the inn"] = "{npc:3961}, en la posada",

	-- Step 37: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "Vuela a {area:442}",
	-- {area:415} Astranaar
	["{area:415} flight master"] = "Maestro de vuelo de {area:415}",

	-- Step 38: Terenthis
	-- {npc:3693} Terenthis · {quest:990} Trek to Ashenvale · {npc:3694} Sentinel Selarin
	["{npc:3693} stands by the flight master, at the east end of the main street. No {quest:990} yet? Give it a minute after the hand-in: {npc:3694} comes to {npc:3693}'s side shortly after Volcor's escort is handed in. Changing layer can also find her. Then back west to the dock."] = "{npc:3693} está junto al maestro de vuelo, en el extremo este de la calle principal. ¿Todavía no tienes {quest:990}? Espera un minuto después de la entrega: {npc:3694} llega al lado de {npc:3693} poco después de entregar la escolta de Volcor. Cambiar de capa también puede ayudarte a encontrarla. Luego vuelve al oeste, al muelle.",
	-- {npc:3693} Terenthis · {zone:1439} Darkshore
	["{npc:3693}: Volcor's escort from the end of {zone:1439}"] = "{npc:3693}: la escolta de Volcor, del final de {zone:1439}",
	-- {npc:3694} Sentinel Selarin · {quest:990} Trek to Ashenvale · {npc:3691} Raene Wolfrunner · {area:415} Astranaar · {zone:1440} Ashenvale
	["{npc:3694}, once she comes: {quest:990}, for {npc:3691} in {area:415} on your next {zone:1440} visit"] = "{npc:3694}, cuando llegue: {quest:990}, para {npc:3691} en {area:415} en tu próxima visita a {zone:1440}",

	-- Step 39: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "Barco a {area:150}",

	-- Step 40: To Menethil Harbor
	-- {area:150} Menethil Harbor
	["To {area:150}"] = "A {area:150}",

	-- Step 41: Menethil Harbor
	-- {npc:1242} Karl Boran · {npc:2094} James Halloran · {npc:2086} Valstag Ironjaw · {npc:1239} First Mate Fitzsimmons · {npc:1480} Caitlin Grassman · {npc:2111} Sida · {npc:2096} Tarrel Rockweaver
	["Off the boat, walk up the pier: {npc:1242} on the pier, {npc:2094} by the docks to the north, {npc:2086} in the keep, the inn ({npc:1239}) east of it with {npc:1480} and {npc:2111} beside it, {npc:2096} by the north gate on the way out east."] = "Al bajar del barco, sube por el muelle: {npc:1242} en el muelle, {npc:2094} junto a los muelles al norte, {npc:2086} en el bastión, la posada ({npc:1239}) al este, con {npc:1480} y {npc:2111} al lado, {npc:2096} junto a la puerta norte, a la salida hacia el este.",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier north of the inn"] = "{npc:1242}, en el muelle al norte de la posada",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, by the keep; inside"] = "{npc:2086}, junto al bastión; adentro",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}, in the inn"] = "{npc:1239}, en la posada",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}: a flagon of the inn's mead"] = "{npc:1239}: una jarra del hidromiel de la posada",
	-- {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{item:2594}, from {npc:1464}"] = "{item:2594}, de {npc:1464}",
	-- {npc:1239} First Mate Fitzsimmons · {zone:1437} Wetlands
	["{npc:1239}: the Cursed Crew is for your next {zone:1437} visit, at about 29"] = "{npc:1239}: la tripulación maldita es para tu próxima visita a {zone:1437}, cerca del nivel 29",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}: he won't offer 305 while you carry it"] = "{npc:2096}: no ofrece la 305 mientras la lleves",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}, by the north gate"] = "{npc:2096}, junto a la puerta norte",

	-- Step 42: Spoils of War
	-- {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	["Timber and iron piles lie around the keep and along the harbor's walls. Careful: {npc:270589}, a level 31 elite, roams the {zone:1437}' shores and roads: if it comes by, give it room."] = "Hay pilas de madera y de hierro alrededor del castillo y a lo largo de las murallas del puerto. Cuidado: {npc:270589}, un élite de nivel 31, recorre las orillas y caminos de {zone:1437}: si pasa cerca, apártate.",

	-- Step 43: Bluegill Marsh
	-- {npc:1259} Gobbler
	-- plural, as words: Bluegill Murlocs = {npc:1024} Bluegill Murloc
	["Follow the coast north out of Menethil. Bluegill Murlocs fill the marsh; {npc:1259} walks with a pack in the middle of it."] = "Sigue la costa al norte saliendo de Menethil. Los Múrlocs Branquiazul ({npc:1024}) llenan el pantano; {npc:1259} camina con un grupo en medio de él.",

	-- Step 44: Young crocolisks
	["Young crocolisks"] = "Crocoliscos jóvenes",
	-- {zone:1437} Wetlands
	-- plural, as words: Young Wetlands Crocolisks = {npc:1417} Young Wetlands Crocolisk
	["From the marsh head east across the {zone:1437}. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "Desde el pantano ve al este cruzando {zone:1437}. Los crocoliscos jóvenes de los Humedales acechan en las pozas al norte de la excavación.",

	-- Step 45: Whelgar's Excavation Site
	["The excavation site sits on the hill south of the road."] = "La excavación está en la colina al sur del camino.",
	-- {npc:1076} Merrin Rockweaver
	["{npc:1076}, below ground"] = "{npc:1076}, bajo tierra",

	-- Step 46: The raptor hills
	["The raptor hills"] = "Las colinas de los raptores",
	-- {npc:1021} Mottled Screecher
	-- plural, as words: Mottled Raptors = {npc:1020} Mottled Raptor · Mottled Screechers = {npc:1021} Mottled Screecher
	["Mottled Raptors and Screechers roam the hills west of the excavation site.\nCareful: Once a {npc:1021} drops to 30% health, it calls for help from creatures within 20 yd. Mottled Screechers frequently come in packs of three, and raptors summoned by their calls for help may also join the fight."] = "Los raptores jaspeados y estridadores jaspeados recorren las colinas al oeste de la excavación.\nCuidado: Cuando un {npc:1021} baja al 30% de salud, pide ayuda a las criaturas a menos de 20 m. Los estridadores jaspeados suelen ir de a tres, y los raptores que acuden a sus gritos también pueden sumarse.",
	-- {npc:1021} Mottled Screecher · {npc:270589} Nightveiled Rotheap
	["{npc:1021}; careful: {npc:270589}, a level 31 elite, roams these hills"] = "{npc:1021}; cuidado: {npc:270589}, un élite de nivel 31, recorre estas colinas",

	-- Step 47: Ormer Ironbraid
	-- {npc:1078} Ormer Ironbraid · {zone:1437} Wetlands
	["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 29"] = "{npc:1078}: los raptores más grandes del valle al oeste de la excavación son para tu próxima visita a {zone:1437}, cerca del nivel 29",

	-- Step 48: The Green Belt
	-- {npc:2093} Einar Stonegrip · {npc:1244} Rethiel the Greenwarden
	["{npc:2093} camps by the road; {npc:1244} stands farther east, by the river."] = "{npc:2093} acampa junto al camino; {npc:1244} está más al este, junto al río.",

	-- Step 49: Thelgen Rock
	-- {area:1021} Thelgen Rock
	-- plural, as words: Cave Stalkers = {npc:4040} Cave Stalker · Leech Stalkers = {npc:1111} Leech Stalker · Highland Lurkers = {npc:260804} Highland Lurker
	["Cave Stalkers and Leech Stalkers fill {area:1021}, the cave south-east of the excavation site. Careful: Highland Lurkers and Horrors, level 28 elites, walk the same cave among them: pull the stalkers one at a time and keep clear of the elites."] = "Los Acechadores de cuevas y los Acechadores sanguijuela llenan {area:1021}, la cueva al sureste de la excavación. Cuidado: los Rondadores y Horrores de las Tierras Altas, élites de nivel 28, recorren la misma cueva entre ellos: atrae a los acechadores de uno en uno y mantente lejos de los élites.",

	-- Step 50: The Mosshide gnolls
	["The Mosshide gnolls"] = "Los gnolls Pellejomusgo",
	-- {area:1025} The Green Belt
	-- plural, as words: Mosshide Gnolls = {npc:1007} Mosshide Gnoll
	["Mosshide Gnolls and Mongrels hold the hills south-east of the {area:1025}."] = "Los Gnolls Pellejomusgo ({npc:1007}) y los Bastardos Pellejomusgo ocupan las colinas al sureste de {area:1025}.",

	-- Step 51: Rethiel the Greenwarden
	-- {area:309} Ironbeard's Tomb · {npc:1244} Rethiel the Greenwarden · {zone:1437} Wetlands
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["Its flint comes from the Mosshide Fenrunners on the way to {area:309}; {npc:1244} takes it on your next {zone:1437} visit"] = "Su pedernal sale de los correcubiles Pellejomusgo de camino a {area:309}; {npc:1244} lo recibe en tu próxima visita a {zone:1437}",

	-- Step 52: Ironbeard's Tomb
	-- {npc:1244} Rethiel the Greenwarden · {area:309} Ironbeard's Tomb · {area:205} Dun Modr · {item:3349} Sida's Bag · {area:1025} The Green Belt
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner · Monstrous Oozes = {npc:1033} Monstrous Ooze · Crimson Oozes = {npc:1031} Crimson Ooze · Maddened Rotclaws = {npc:271334} Maddened Rotclaw · Mosshide Brutes = {npc:1012} Mosshide Brute
	["North-west from {npc:1244}: the Mosshide Fenrunners and Trappers (22-24) along the river south-west of {area:309} drop flint, almost every one. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Careful: Black and Crimson Oozes also drop {item:3349}. Pull those instead of fighting the larger Monstrous Oozes (25–26).\nCareful: Maddened Rotclaws (25-26) roam the {area:1025} around {npc:1244} and north of him: cross it to the river and don't hunt the flint there. Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp."] = "Al noroeste desde {npc:1244}: los correcubiles y tramperos Pellejomusgo (22-24) a lo largo del río al suroeste de {area:309} sueltan pedernal, casi todos. Los mocos negros, carmesí y monstruosos llenan {area:309}, justo al oeste del camino a {area:205} y al norte del campamento de Einar. Cuidado: los mocos negros y carmesí también sueltan la {item:3349}. Atrae a esos en vez de pelear con los mocos monstruosos más grandes (25-26).\nCuidado: los Maddened Rotclaws (25-26) recorren {area:1025} alrededor de {npc:1244} y al norte de él: crúzalo hasta el río y no caces el pedernal ahí. Los toscos, místicos y alfas Pellejomusgo (24-27) ocupan las colinas al noroeste del campamento de los correcubiles.",
	-- {item:2611} Crude Flint
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["{item:2611}: the Mosshide Fenrunners and Trappers by the river"] = "{item:2611}: los correcubiles y tramperos Pellejomusgo junto al río",

	-- Step 53: Menethil
	["Menethil"] = "Menethil",
	-- {area:150} Menethil Harbor · {area:2104} Deepwater Tavern · {npc:2096} Tarrel Rockweaver · {npc:2111} Sida · {npc:1480} Caitlin Grassman · {npc:2086} Valstag Ironjaw · {npc:2094} James Halloran · {npc:1242} Karl Boran
	["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road into Menethil: {npc:2096} by the road in at the north gate, {npc:2111} and {npc:1480} at the inn, {npc:2086} in the keep, {npc:2094} on the west side by the docks, {npc:1242} on the pier north of the inn."] = "Usa la piedra de hogar para volver a {area:150} si la vinculaste en {area:2104}, o camina al oeste por el camino hasta Menethil: {npc:2096} junto al camino de entrada por la puerta norte, {npc:2111} y {npc:1480} en la posada, {npc:2086} en el bastión, {npc:2094} en el lado oeste junto a los muelles, {npc:1242} en el muelle al norte de la posada.",
	-- {npc:1480} Caitlin Grassman
	["{npc:1480}, inside"] = "{npc:1480}, adentro",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, in the keep"] = "{npc:2086}, en el bastión",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier"] = "{npc:1242}, en el muelle",

	-- Step 54: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Vuela a {area:1537}",
	-- {npc:1571} Shellei Brondir
	["{npc:1571} is the flight master by Menethil's inn: you have both flight paths since your first trip east."] = "{npc:1571} es la maestra de vuelo junto a la posada de Menethil: tienes las dos rutas de vuelo desde tu primer viaje al este.",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "Maestro de vuelo de {area:150}",

	-- Step 55: Ironforge
	-- {object:32372} Great Forge (no name in this language: may be words) · {npc:4081} Lomac Gearstrip · {object:171524} Tinker Town · {area:2257} Deeprun Tram
	["The gryphons land in the {object:32372}. {npc:4081} stands in {object:171524}, east of it, by the {area:2257}."] = "Los grifos aterrizan en {object:32372}. {npc:4081} está en {object:171524}, al este, junto a {area:2257}.",
	-- {item:4371} Bronze Tube · {area:42} Darkshire · {npc:5175} Gearcutter Cogspinner · {npc:4081} Lomac Gearstrip
	["{item:4371}, for Look to the Stars in {area:42}: {npc:5175}, beside {npc:4081}, sometimes has one"] = "{item:4371}, para Mira a las estrellas en {area:42}: {npc:5175}, junto a {npc:4081}, a veces tiene uno",
	-- {item:5352} Book: The Powers Below · {zone:1439} Darkshore · {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["Only with {item:5352} from {zone:1439}: {npc:2786}, the {object:32383}"] = "Solo con {item:5352} de {zone:1439}: {npc:2786}, {object:32383}",

	-- Step 56: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward (no name in this language: may be words)
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Ya que estás aquí: aprende {spell:197} con {npc:11865} ({object:32359}, 10 de plata); con armas de dos manos un guerrero sube de nivel más rápido.",

	-- Step 57: Buliwyf Stonehand
	-- {spell:199} Two-Handed Maces · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward (no name in this language: may be words)
	["While you're here: learn {spell:199} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Ya que estás aquí: aprende {spell:199} con {npc:11865} ({object:32359}, 10 de plata); con armas de dos manos un guerrero sube de nivel más rápido.",

	-- Step 58: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward (no name in this language: may be words)
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Paladin fastest."] = "Ya que estás aquí: aprende {spell:197} con {npc:11865} ({object:32359}, 10 de plata); con armas de dos manos un paladín sube de nivel más rápido.",

	-- Step 59: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Tranvía a {zone:1453}",

	-- Step 60: Sprite Jumpsprocket
	-- {quest:92748} Explosive Consultation · {zone:1432} Loch Modan · {object:28027} Dwarven District · {npc:11026} Sprite Jumpsprocket
	["Still carrying {quest:92748} (you used your Hearthstone at the end of {zone:1432})? The tram comes in at the {object:28027}, where {npc:11026} stands."] = "¿Todavía llevas {quest:92748} (usaste tu piedra de hogar al final de {zone:1432})? El tranvía llega a {object:28027}, donde está {npc:11026}.",

	-- Step 61: Baros Alexston
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {zone:1432} Loch Modan
	["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of the {zone:1432} guide; this is for a character still carrying it.)"] = "El tranvía llega a {object:28027}; camina al oeste hasta {object:2098}: {npc:1646} está en su lado este. (La ruta entrega su carta al final de la guía de {zone:1432}; esto es para un personaje que todavía la lleve).",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: la Carta de Thundris de {area:442}",
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine · {zone:1437} Wetlands
	["For {npc:3649}, back in {area:442} (the {zone:1437} guide)"] = "Para {npc:3649}, de vuelta en {area:442} (la guía de {zone:1437})",

	-- Step 62: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "La carta de Thundris ya está con {npc:1646}: su respuesta espera en el lado este de {object:2098}.",

	-- Step 63: Cathedral Square
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:376} High Priestess Laurena
	["The tram comes in at the {object:28027}; walk west to the {object:2098}. {npc:376} is in the Cathedral of Light."] = "El tranvía llega a {object:28027}; camina al oeste hasta {object:2098}. {npc:376} está en la Catedral de la Luz.",
	-- {npc:376} High Priestess Laurena · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["{npc:376}: {npc:11406} in {zone:1455} takes it, later"] = "{npc:376}: la recibe {npc:11406} en {zone:1455}, más adelante",
	-- {npc:376} High Priestess Laurena · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["{npc:376}: {npc:258785} in {zone:1455} takes it, later"] = "{npc:376}: la recibe {npc:258785} en {zone:1455}, más adelante",
	-- {npc:376} High Priestess Laurena · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:376}: {npc:11401} in {zone:1457} takes it, later"] = "{npc:376}: la recibe {npc:11401} en {zone:1457}, más adelante",

	-- Step 64: Master Mathias Shaw
	-- {object:2100} Old Town
	["Mathias Shaw is at SI:7 in {object:2100}, south of the Keep."] = "Mathias Shaw está en el IV:7, en {object:2100}, al sur del Castillo.",
	-- {npc:332} Master Mathias Shaw · {npc:7024} Agent Kearnen · {zone:1436} Westfall · {zone:1431} Duskwood
	["{npc:332}: {npc:7024} in {zone:1436} takes it, at the end of {zone:1431}'s second loop"] = "{npc:332}: la recibe {npc:7024} en {zone:1436}, al final del segundo circuito de {zone:1431}",

	-- Step 65: Collin Mauren
	-- {object:2164} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{object:2164} is in the {object:2101}. Warlocks: {npc:6122} is in its cellar."] = "{object:2164} está en {object:2101}. Brujos: {npc:6122} está en su sótano.",
	-- {npc:6122} Gakin the Darkbinder · {npc:6244} Takar the Seer · {zone:1413} Barrens
	["{npc:6122}: {npc:6244} in the {zone:1413} takes it, later"] = "{npc:6122}: la recibe {npc:6244} en {zone:1413}, más adelante",

	-- Step 66: Trade District
	-- {zone:1453} Stormwind · {zone:1431} Duskwood
	["Next: training in {zone:1453}, then the road east through Elwynn and south to {zone:1431}."] = "Lo siguiente: entrenar en {zone:1453}, luego el camino al este por Elwynn y al sur hasta {zone:1431}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north from the glaive (Druids: south along the road from {area:442}) to the {area:448}, where {npc:11218} sleeps beside Arbal. Take his quest: it gives you the {item:13536}. Use the horn to wake him and lead him south along the road to his bag at the southern edge of {zone:1439}; blow it again whenever he falls asleep. Then go on to {npc:11219} at {area:413}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "De vuelta al norte desde la guja (druidas: al sur por el camino desde {area:442}) hasta {area:448}, donde {npc:11218} duerme junto a Arbal. Acepta su misión: te da el {item:13536}. Usa el cuerno para despertarlo y llévalo al sur por el camino hasta su bolsa, en el extremo sur de {zone:1439}; vuelve a tocarlo cada vez que se duerma. Luego sigue hasta {npc:11219}, en {area:413}.\nCuidado: emboscadas programadas de tres enemigos cada una atacan a lo largo del camino.",
	-- ["Back north through the {area:1276}: west of {area:421}, the stardust bushes grow among the ruins."] = "De vuelta al norte por {area:1276}: al oeste de {area:421}, los arbustos de polvo estelar crecen entre las ruinas.",
	-- ["Back to the Cathedral of Light: {npc:928} stands inside."] = "De vuelta a la catedral: {npc:928} está dentro.",
	-- ["Back west along the road from {npc:3916}, {area:415} is on the way to {npc:3664}: {npc:3894} is inside the building beyond the inn."] = "De vuelta al oeste por el camino desde {npc:3916}, {area:415} queda de camino a {npc:3664}: {npc:3894} está dentro del edificio de más allá de la posada.",
	-- ["Black Oozes"] = "Mocos negros ({npc:1032})",
	-- ["Black Oozes creep through the marsh north of the {area:1025} road, west of {npc:2093}'s camp. Any ooze may hold {npc:2111}'s bag."] = "Los Mocos negros ({npc:1032}) se arrastran por el pantano al norte del camino de {area:1025}, al oeste del campamento de {npc:2093}. Cualquier moco puede tener la bolsa de {npc:2111}.",
	-- ["Cathedral of Light"] = "La catedral",
	-- ["Dragonmaw camp"] = "Campamento Faucedraco",
	-- ["Escort Kerlonian to {area:413} in {zone:1440}."] = "Escolta a Kerlonian hasta {area:413}, en {zone:1440}.",
	-- ["Fen Creepers"] = "Trepadores del pantano ({npc:1040})",
	-- ["Fen Creepers hide in the marsh pools north-west of the {area:1025}."] = "Los Trepadores del pantano ({npc:1040}) se esconden en las charcas al noroeste de {area:1025}.",
	-- ["Follow the coast north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "Sigue la costa al norte hasta {area:414}. {npc:3846} acampa en la playa; las nagas Colafuria llenan la orilla.",
	-- ["Follow the road east to the {area:419}; {npc:3916} stands by the moonwell."] = "Sigue el camino al este hasta {area:419}; {npc:3916} está junto al pozo de la luna.",
	-- ["Follow the road east. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "Sigue el camino al este. Los Crocoliscos jóvenes de Los Humedales ({npc:1417}) acechan en las charcas al norte de la excavación.",
	-- ["Follow the road north to {area:205}, at the foot of the {area:881}. {npc:1071} stands in the dwarves' camp."] = "Sigue el camino al norte hasta {area:205}, al pie de {area:881}. {npc:1071} está en el campamento de los enanos.",
	-- ["Follow the road south-east from {area:413} back to {area:415}: {npc:3845} stands by the flight master."] = "Sigue el camino al sureste desde {area:413} de vuelta a {area:415}: {npc:3845} está junto al maestro de vuelo.",
	-- ["Follow the road south-east to {area:415}, on the island in the lake."] = "Sigue el camino al sureste hasta {area:415}, en la isla del lago.",
	-- ["For Bolvar Fordragon in {object:2117}: keep it"] = "Para Bolvar Fordragón en {object:2117}: guárdalo",
	-- ["For the giant crocolisks of the north coast, on your next visit"] = "Para los crocoliscos gigantes de la costa norte, en tu próxima visita",
	-- ["For {npc:2228} in {area:271}: keep it"] = "Para {npc:2228} en {area:271}: guárdalo",
	-- ["For {npc:3649}, back in {area:442} (06-wetlands)"] = "Para {npc:3649}, de vuelta en {area:442} (06-wetlands)",
	-- ["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Pull his guards first."] = "Desde {area:418} ve al noroeste hasta {area:417} y entra por el lado este: {npc:3664} y sus guardias ocupan una colina adentro. Atrae primero a sus guardias.",
	-- ["From {area:17203} take the boat to {area:442}; {npc:3649} stands at the north end of the village. Then ride south along the road through {zone:1439}."] = "Desde {area:17203} toma el barco a {area:442}; {npc:3649} está en el extremo norte del pueblo. Luego cabalga al sur por el camino a través de {zone:1439}.",
	-- ["From {area:415} head south-west to the {area:412} south of the shrine: {npc:3664} and his voidwalkers hold them. Pull his guards first."] = "Desde {area:415} ve al suroeste hasta {area:412}, al sur del santuario: {npc:3664} y sus abisarios las ocupan. Atrae primero a sus guardias.",
	-- ["Head west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Ve al oeste hasta la orilla de {area:441}. Teronis yace entre los múrlocs Gapo Salino; cualquier múrloc puede soltar {item:5463}.",
	-- ["Hearth to Menethil"] = "Piedra de hogar a Menethil",
	-- ["Hearthstone on cooldown? Ride back north through the {area:1276}."] = "¿Tu piedra de hogar está en tiempo de reutilización? Cabalga de vuelta al norte por {area:1276}.",
	-- ["Kerlonian sleeps at the {area:448} in southern {zone:1439}. Use the {item:13536} to wake him and lead him south along the road into {zone:1440} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep."] = "Kerlonian duerme en {area:448}, al sur de {zone:1439}. Usa el {item:13536} para despertarlo y llévalo al sur por el camino hasta {zone:1440}, con {npc:11219} en {area:413}; vuelve a tocar el cuerno cada vez que se duerma.",
	-- ["Mosshide Fenrunners and Mistweavers roam the riverbanks just west and south of {npc:1244}; almost every one drops flint."] = "Los Correpantanos Pellejomusgo ({npc:1010}) y los Tejebruma Pellejomusgo recorren las orillas del río justo al oeste y al sur de {npc:1244}; casi todos sueltan pedernal.",
	-- ["Mottled Raptors and Screechers roam the hills west of the excavation site."] = "Los Raptores jaspeados ({npc:1020}) y los Estridadores jaspeados recorren las colinas al oeste de la excavación.",
	-- ["Next: fly to {area:42}."] = "Siguiente: vuela a {area:42}.",
	-- ["North-west from {npc:1244}: Mosshide Fenrunners and Mistweavers roam the riverbanks on the way, and almost every one drops flint. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Any ooze there may hold {npc:2111}'s bag."] = "Al noroeste desde {npc:1244}: los correpantanos y tejebrumas Pellejomusgo recorren las orillas del río por el camino, y casi todos sueltan pedernal. Los lodos negros, carmesí y monstruosos llenan {area:309}, justo al oeste del camino a {area:205} y al norte del campamento de Einar. Cualquier lodo de ahí puede tener la bolsa de {npc:2111}.",
	-- ["Only if you looted {quest:337} in {zone:1431}"] = "Solo si obtuviste {quest:337} en {zone:1431}",
	-- ["Raptor valley"] = "El valle de los raptores",
	-- ["Ride east along the {zone:1437} road, south through {area:836} into {zone:1432} and west through the tunnel into {zone:1426} to {area:1537}."] = "Cabalga al este por el camino de {zone:1437}, al sur por {area:836} hasta {zone:1432} y al oeste por el túnel hasta {zone:1426}, hasta {area:1537}.",
	-- ["Ride south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}. {npc:4080} and {npc:4077} camp on the {area:1076} south-west of the crag."] = "Cabalga al sur pasando {area:421} hasta el túnel de {area:1276}; sale en {area:461}, en la Sierra Espolón. {npc:4080} y {npc:4077} acampan en {area:1076}, al suroeste del risco.",
	-- ["Ride west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Cabalga al oeste hasta la orilla de {area:441}. Teronis yace entre los múrlocs Gapo Salino; cualquier múrloc puede soltar la {item:5463}.",
	-- ["South from {npc:3987}'s camp, {area:415} is on the way west: {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Al sur desde el campamento de {npc:3987}, {area:415} queda de camino al oeste: {npc:3691} en la posada, {npc:3894} dentro del edificio de más allá.",
	-- ["South of the murlocs, {npc:3585} waits at the {area:416}."] = "Al sur de los múrlocs, {npc:3585} espera en {area:416}.",
	-- ["Take the boat from {area:17203} to {area:442} and fly to {area:702}; {npc:11401} is in the Temple of the Moon. Then fly back to {area:442}."] = "Toma el barco de {area:17203} a {area:442} y vuela a {area:702}; {npc:11401} está en el templo de la Luna. Luego vuela de vuelta a {area:442}.",
	-- ["Take the boat from {area:17203} to {area:442}. Join the two half pendants into the {item:15885} and cast {spell:18960}: {npc:11802} is in {area:2361}. Then fly to {area:702} (by way of {area:442})."] = "Toma el barco de {area:17203} a {area:442}. Une las dos mitades del colgante en el {item:15885} y lanza {spell:18960}: {npc:11802} está en {area:2361}. Luego vuela a {area:702} (pasando por {area:442}).",
	-- ["Take the portal up to the {area:1658}, then fly back to {area:442}."] = "Toma el portal para subir a {area:1658} y luego vuela de vuelta a {area:442}.",
	-- ["Take the {area:2257} from {object:171524} to {zone:1453}'s {object:28027}, then walk to the {object:2098}."] = "Toma {area:2257} desde {object:171524} hasta {object:28027} de {zone:1453} y luego camina hasta {object:2098}.",
	-- ["The Bluegill hovels"] = "Las chozas Branquiazul",
	-- ["The Dragonmaw camp lies south of the road, just west of the {area:1025}: Raiders, Swamprunners and Bonewarders. {npc:2092}'s quest in {zone:1426} needs level 28."] = "El campamento Faucedraco está al sur del camino, justo al oeste de {area:1025}: Asaltantes, Correpantanos y Guardahuesos. La misión de {npc:2092} en {zone:1426} requiere nivel 28.",
	-- ["The Foulweald furbolgs live in the woods south of the road, south-east of {area:415}. The Den Watcher and the Ursas guard the den."] = "Los fúrbolgs Maderiza viven en el bosque al sur del camino, al sureste de {area:415}. El Vigía del cubil y las Ursas protegen la guarida.",
	-- ["The bigger raptors hunt in the valley just west of the dig."] = "Los raptores más grandes cazan en el valle justo al oeste de la excavación.",
	-- ["The excavation site sits on the hill south of the road."] = "La excavación está en la colina al sur del camino.",
	-- ["The raptor hills"] = "Las colinas de los raptores",
	-- ["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "El camino desde {area:413} llega junto al maestro de vuelo: {npc:3845} y {npc:4079} están ahí, {npc:3691} en la posada, {npc:3894} dentro del edificio de más allá.",
	-- ["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of 03-loch-modan; this is for a character still carrying it.)"] = "El tranvía llega a {object:28027}; camina al oeste hasta {object:2098}: {npc:1646} está en su lado este. (La ruta entrega su carta al final de 03-loch-modan; esto es para un personaje que todavía la lleve).",
	-- ["The {area:1025}"] = "{area:1025}",
	-- ["Three containers in the murloc hovels, south to north: the {object:261}, then the {object:142151}, then the {object:259} at the north end."] = "Tres contenedores en las chozas múrloc, de sur a norte: {object:261}, luego {object:142151} y luego {object:259}, en el extremo norte.",
	-- ["Venture Co. loggers"] = "Madereros de Ventura y Cía.",
	-- ["West of Mystral Lake, the stardust bushes grow among the ruins."] = "Al oeste del Lago Mystral, los arbustos de polvo estelar crecen entre las ruinas.",
	-- ["grind on Dragonmaw Raiders and Swamprunners at the Dragonmaw camp, {zone:1437}"] = "mata Asaltantes Faucedraco ({npc:1034}) y Correpantanos en el campamento Faucedraco, {zone:1437}",
	-- ["{item:15885}: join the two halves"] = "{item:15885}: une las dos mitades",
	-- ["{item:2611}: Mosshide Fenrunners and Mistweavers"] = "{item:2611}: correpantanos y tejebrumas Pellejomusgo",
	-- ["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 27"] = "{npc:1078}: los raptores más grandes del valle al oeste de la excavación son para tu próxima visita a {zone:1437}, cerca del nivel 27",
	-- ["{npc:11406} and {npc:258785} are in the {object:32386}, in the {object:32362}."] = "{npc:11406} y {npc:258785} están en {object:32386}, en {object:32362}.",
	-- ["{npc:1242}: for {npc:2104} in the keep"] = "{npc:1242}: para {npc:2104}, en el castillo",
	-- ["{npc:1440}, in the Royal Library"] = "{npc:1440}, en la biblioteca real",
	-- ["{npc:1444}, in the {object:2098}"] = "{npc:1444}, en {object:2098}",
	-- ["{npc:1573}, in the {object:32372}"] = "{npc:1573}, en {object:32372}",
	-- ["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: la Carta de Thundris de {area:442}",
	-- ["{npc:2086}, by the keep"] = "{npc:2086}, junto al castillo",
	-- ["{npc:2094}, by the north gate"] = "{npc:2094}, junto a la puerta norte",
	-- ["{npc:2097}, by the north gate"] = "{npc:2097}, junto a la puerta norte",
	-- ["{npc:2104} stands in {area:2103}, a short walk from {npc:1242}."] = "{npc:2104} está en {area:2103}, a poca distancia de {npc:1242}.",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on.; walks around {area:1276}: the map marks where to look"] = "Puede que {npc:210995} no las ofrezca a todas las clases; si no lo hace, sigue adelante.; recorre {area:1276}: el mapa marca dónde buscar",
	-- ["{npc:3649}: Alexston's reply"] = "{npc:3649}: la respuesta de Alexston",
	-- ["{npc:3663}: its circles are for your next {zone:1440} visit, at about 28"] = "{npc:3663}: sus círculos son para tu próxima visita a {zone:1440}, cerca del nivel 28",
	-- ["{npc:3664} and his voidwalkers hold the {area:412} south of the shrine. Pull his guards first."] = "{npc:3664} y sus abisarios ocupan {area:412}, al sur del santuario. Atrae primero a sus guardias.",
	-- ["{npc:3693} stands by the flight master, at the east end of the main street; then back west to the dock."] = "{npc:3693} está junto al maestro de vuelo, en el extremo este de la calle principal; luego de vuelta al oeste hasta el muelle.",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals (23-25) wade in the lake.\nCareful: {npc:12759}, a level 27 water elemental, walks the lake's west shore among them: leave it be."] = "{npc:3885} está en {area:420}, en la orilla este de {area:421}. Los elementales de agua podrida (23-25) vadean el lago.\nCuidado: {npc:12759}, una elemental de agua de nivel 27, recorre la orilla oeste del lago entre ellos: déjala tranquila.",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals wade in the lake. Careful: {npc:12759}, a level 27 water elemental, walks the lake among them; she drops the bracers too, but the small elementals are the safer kills at this level."] = "{npc:3885} está en {area:420}, en la orilla este de {area:421}. Los Elementales de agua podrida vadean el lago. Cuidado: {npc:12759}, una elemental de agua de nivel 27, recorre el lago entre ellos; también suelta los brazales, pero los elementales pequeños son presas más seguras a este nivel.",
	-- ["{npc:3987} (25) leads the Thistlefur furbolgs at the camp north of {area:415}. Clear his guards first, one at a time.\nCareful: The furbolgs near him usually join in when he is pulled. Killing the ones along his path first lets you fight him alone."] = "{npc:3987} (25) dirige a los fúrbolgs Piel de Cardo en el campamento al norte de {area:415}. Despeja primero a sus guardias, de a uno.\nCuidado: Los fúrbolgs cercanos suelen sumarse cuando lo atraes. Matar primero a los de su recorrido te deja pelear con él solo.",
	-- ["{npc:3987} (25) leads the Thistlefur gnolls at the camp north of {area:415}. Clear his guards first, one at a time."] = "{npc:3987} (25) dirige a los gnolls en el campamento al norte de {area:415}. Acaba primero con sus guardias, de uno en uno.",
	-- ["{npc:4201}, in the hut north of them"] = "{npc:4201}, en la choza al norte de ellos",
	-- ["{npc:4276} mines in the {area:2160} at the east end of the crag. Talk to him and fend off the Venture Co. raiders while he mines."] = "{npc:4276} extrae mineral en {area:2160}, en el extremo este del risco. Habla con él y rechaza a los asaltantes de Ventura y Cía. mientras trabaja.",
	-- ["{npc:482}, the cheese shop in the {object:2096}"] = "{npc:482}, la quesería de {object:2096}",
	-- ["{npc:4959} and {npc:482}"] = "{npc:4959} y {npc:482}",
	-- ["{npc:4982}, in the Cathedral of Light"] = "{npc:4982}, en la catedral",
	-- ["{object:2164} is in the {object:2101}."] = "{object:2164} está en {object:2101}.",
	-- ["{quest:1009} walks the northern tip of the {area:414} with Wrathtail guards."] = "{quest:1009} recorre el extremo norte de {area:414} con guardias Colafuria.",
	-- ["{zone:1455} priests"] = "Sacerdotes de {zone:1455}",
}
