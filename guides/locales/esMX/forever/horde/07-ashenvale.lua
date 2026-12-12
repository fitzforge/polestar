-- Spanish (Latin America) (esMX): the guide forever/horde/07-ashenvale (forever/horde/07-ashenvale.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Zoram'gar Outpost
	-- {area:2897} Zoram'gar Outpost
	["Fly to {area:2897}"] = "Vuela a {area:2897}",
	-- {area:392} Ratchet · {area:378} Camp Taurajo · {area:2897} Zoram'gar Outpost
	["From {area:392}'s flight master (or from the Crossroads / {area:378}), fly to {area:2897}."] = "",

	-- Step 2: Zoram'gar Outpost
	-- {npc:12736} Je'neu Sancrea · {npc:12757} Karang Amakkar · {npc:12721} Mitsuwa
	["{npc:12736}, {npc:12757} and {npc:12721} stand in the outpost."] = "{npc:12736}, {npc:12757} y {npc:12721} están en el puesto.",
	-- {npc:12721} Mitsuwa
	["{npc:12721}: the troll charms are in Thistlefur Hold, east of the outpost"] = "{npc:12721}: los amuletos trol están en el Bastión Cardopelo, al este del puesto",

	-- Step 3: Je'neu Sancrea
	-- {area:2797} Blackfathom Deeps · {npc:12736} Je'neu Sancrea
	["For your {area:2797} run, in the same tunnels as the Sapphires: {npc:12736}'s ruins errand. Look for a group now if you have none yet."] = "Para tu recorrido por {area:2797}, en los mismos túneles que los zafiros: el encargo de las ruinas de {npc:12736}. Busca un grupo ahora si todavía no tienes uno.",

	-- Step 4: Blackfathom Deeps ruins
	-- {area:2797} Blackfathom Deeps
	["{area:2797} ruins"] = "Ruinas de {area:2797}",
	["The way to the Sapphires is through the sunken ruins at the north end of the strand: go down the stairs into the pit."] = "El camino hacia los zafiros pasa por las ruinas hundidas en el extremo norte de la playa: baja las escaleras al foso.",

	-- Step 5: Sapphires of Aku'Mai
	["Sapphires of Aku'Mai"] = "Zafiros de Aku'Mai",
	-- {area:2797} Blackfathom Deeps
	["The Sapphires are blue crystals on the walls of the tunnels leading to the {area:2797} portal, underground and outside the instance: swim down from the pit, under the wall, into the cave. The satyrs and naga in the tunnels are elite: grouping up is advised. The crystals respawn quickly, so there is no need to go deep."] = "Los zafiros son cristales azules en las paredes de los túneles que llevan al portal de {area:2797}, bajo tierra y fuera de la instancia: nada hacia abajo desde el foso, bajo el muro, hasta la cueva. Los sátiros y nagas de los túneles son élite: se recomienda ir en grupo. Los cristales reaparecen rápido, así que no hace falta adentrarse.",

	-- Step 6: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {object:177964} Fathom Stone · {item:16762} Fathom Core · {quest:6922} Baron Aquanis · {item:16782} Strange Water Globe · {item:16790} Damp Note · {npc:12736} Je'neu Sancrea · {npc:4787} Argent Guard Thaelrid · {npc:4832} Twilight Lord Kelris · {npc:9087} Bashana Runetotem · {zone:1456} Thunder Bluff · {area:1639} Elder Rise
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside, the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway, among crabs, and opening it for the {item:16762} brings {quest:6922}. His {item:16782} and the {item:16790} the Tide Priestesses sometimes drop each start a quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797} es una mazmorra para un grupo de cinco, de nivel 22 a 30 más o menos, y un recorrido completo dura cerca de una hora. Su portal está un poco más adelante en los túneles donde estás, pasando los zafiros.\nAdentro, {object:177964} está bajo el agua del estanque de las ruinas del Santuario Lunar, debajo de la pasarela, entre cangrejos, y abrirlo para obtener {item:16762} trae {quest:6922}. Su {item:16782} y la {item:16790} que a veces sueltan las sacerdotisas de las mareas inician cada uno una misión de {npc:12736}. {npc:4787}, junto a una fogata en una sala lateral sumergida al lado de la sala de Ghamoo-ra, ofrece La vileza de Brazanegra (la cabeza de {npc:4832}, para {npc:9087} en {area:1639} de {zone:1456}).",
	-- {quest:6921} Amongst the Ruins · {item:16762} Fathom Core · {object:177964} Fathom Stone
	["{quest:6921}: the {item:16762}, from the {object:177964}"] = "{quest:6921}: {item:16762}, de {object:177964}",

	-- Step 7: Thistlefur Village
	["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold.\nCareful: A Shaman at 15% health or lower runs off to find help, which can pull extra furbolgs."] = "Al este de Zoram'gar, los fúrbolgs Cardopelo llenan la aldea y las colinas alrededor de su bastión.\nCuidado: Un chamán con 15 % de salud o menos huye a buscar ayuda, lo que puede atraer más fúrbolgs.",

	-- Step 8: Thistlefur Hold
	["Thistlefur Hold"] = "Bastión Piel de Cardo",
	-- plural, as words: Troll Chests = {object:178144} Troll Chest
	["Inside the hold, Troll Chests lie along the tunnels."] = "Dentro del bastión, cofres trol ({object:178144}) bordean los túneles.",
	["Below ground"] = "Bajo tierra",

	-- Step 9: Ruul Snowhoof
	-- {npc:12818} Ruul Snowhoof · {area:428} Night Run · {npc:3987} Dal Bloodclaw
	["{npc:12818} is held deep inside Thistlefur Hold: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "{npc:12818} está retenido en lo profundo del Bastión Piel de Cardo: libéralo y protégelo hasta la salida, y luego corre a casa, a {area:428}.\nCuidado: hay dos emboscadas programadas, cada una de tres Piel de Cardo (un chamán, un explorador y un vengador, ursa o vigía de la guarida): la primera al volver a la bifurcación del túnel dentro de la cueva, la segunda justo pasada la puerta por donde ronda {npc:3987}.",
	-- {npc:12818} Ruul Snowhoof
	["{npc:12818}, below ground"] = "{npc:12818}, bajo tierra",

	-- Step 10: Zoram'gar Outpost
	["Back west to Zoram'gar from Thistlefur before heading east for good."] = "Regresa al oeste a Zoram'gar desde Cardopelo antes de dirigirte al este definitivamente.",
	-- {npc:12736} Je'neu Sancrea · {area:2797} Blackfathom Deeps
	["{npc:12736} offers a {area:2797} quest next; leave it unless you have a group."] = "{npc:12736} ofrece luego una misión de {area:2797}; déjala salvo que tengas grupo.",
	-- {npc:12757} Karang Amakkar · {area:421} Mystral Lake · {npc:12918} Chief Murgut
	["{npc:12757}: a banner defence in the Foulweald, east of {area:421}: furbolg waves, then {npc:12918}"] = "{npc:12757}: defender un estandarte en Bosque Infecto, al este de {area:421}: oleadas de fúrbolgs, luego {npc:12918}",

	-- Step 13: Je'neu Sancrea
	-- {npc:12736} Je'neu Sancrea · {quest:6564} Allegiance to the Old Gods
	["{npc:12736} then offers the next part, {quest:6564}: it is for a second run, so leave it."] = "Luego {npc:12736} ofrece la siguiente parte, {quest:6564}: es para un segundo recorrido, así que déjala.",

	-- Step 14: Ruins of Stardust fountain
	-- {area:418} Ruins of Stardust
	["{area:418} fountain"] = "Fuente de {area:418}",
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["{npc:12678} roams the {area:418}."] = "{npc:12678} recorre {area:418}.",

	-- Step 15: Ursangous
	-- {area:415} Astranaar · {npc:12678} Ursangous · {area:418} Ruins of Stardust · {area:421} Mystral Lake
	["Follow the main road east past {area:415} (Alliance: keep to the road). {npc:12678}, a big grizzly, roams the {area:418} south of the road, west of {area:421}. His paw starts the next hunt quest."] = "Sigue el camino principal al este, pasando {area:415} (Alianza: no te salgas del camino). {npc:12678}, un gran oso pardo, ronda {area:418} al sur del camino, al oeste de {area:421}. Su pata inicia la siguiente misión de cacería.",

	-- Step 16: King of the Foulweald
	-- {area:421} Mystral Lake · {item:16972} Karang's Banner · {object:178206} Foulweald Totem Mound · {npc:12918} Chief Murgut
	["The Foulweald furbolgs hold the woods east of {area:421}, south of the road. Place {item:16972} on the {object:178206} and guard it: the furbolgs come to tear it down. {npc:12918} comes last; his totem drops in the basket."] = "Los furbolgs Maderiza ocupan el bosque al este de {area:421}, al sur del camino. Coloca {item:16972} en {object:178206} y defiéndelo: los furbolgs vienen a derribarlo. {npc:12918} llega al final; su tótem cae en la canasta.",

	-- Step 17: Torek's Assault
	-- {npc:12858} Torek · {area:2360} Silverwing Outpost · {npc:12860} Duriel Moonfire
	["Keep east on the road. {npc:12858} waits south-west of the Warsong lumber camp. He and his grunts storm the {area:2360}: let them take aggro and stay with {npc:12858} until {npc:12860} is dead."] = "Sigue al este por el camino. {npc:12858} espera al suroeste del Aserradero Grito de Guerra. Él y sus bruteros asaltan {area:2360}: deja que ellos atraigan la atención de los enemigos y quédate con {npc:12858} hasta que {npc:12860} muera.",

	-- Step 18: Warsong lumber camp
	["Warsong lumber camp"] = "Aserradero Grito de Guerra",
	-- {area:2360} Silverwing Outpost · {npc:12867} Kuray'bin
	["From the {area:2360} head north-east to the Warsong lumber camp on the road: {npc:12867} stands there."] = "Desde {area:2360}, ve al noreste hasta el Aserradero Grito de Guerra, junto al camino: ahí está {npc:12867}.",

	-- Step 19: Ashenvale Outrunners
	-- {quest:6503} Ashenvale Outrunners · {npc:12676} Sharptalon
	-- plural, as words: Severed Sleepers = {npc:3801} Severed Sleeper
	["The night elf {quest:6503} (23-24) stalk the woods south-west of the lumber camp; stay west of {npc:12676}'s patrol and the Severed Sleepers further south-east, and watch for stealthed scouts."] = "",

	-- Step 20: Warsong lumber camp
	-- {npc:12867} Kuray'bin
	["Back to {npc:12867} at the lumber camp, on the road north to Splintertree."] = "Regresa con {npc:12867} al aserradero, en el camino al norte hacia el Puesto del Hachazo.",

	-- Step 22: Senani Thunderheart
	-- {npc:12696} Senani Thunderheart · {area:428} Night Run · {quest:6383} The Ashenvale Hunt · {npc:12678} Ursangous · {npc:12676} Sharptalon · {npc:12677} Shadumbra
	["{npc:12696} keeps the hunt board at {area:428}, by the flight master: take {quest:6383} and hand it straight back. {npc:12678}, {npc:12676} and {npc:12677} drop their trophies only after it."] = "{npc:12696} lleva el tablón de cacería en {area:428}, junto al maestro de vuelo: acepta {quest:6383} y entrégala de inmediato. {npc:12678}, {npc:12676} y {npc:12677} solo sueltan sus trofeos después de eso.",

	-- Step 24: Splintertree Post
	-- {npc:12837} Yama Snowhoof
	["{npc:12837}, inside the inn"] = "{npc:12837}, dentro de la posada",
	-- {npc:12718} Gurda Ragescar
	["{npc:12718}: only if you carry the manual pages"] = "{npc:12718}: solo si llevas las páginas del manual",

	-- Step 25: Felmusk satyrs
	["Felmusk satyrs"] = "Sátiros Putredor",
	-- plural, as words: Felmusk Rogues = {npc:3759} Felmusk Rogue
	-- was: ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "Al noroeste de Puesto del Hachazo, los sátiros Putredor acampan en el bosque. Cualquier sátiro puede soltar cuernos. Cuidado: los pícaros y acechasombras Putredor se mueven en sigilo y se suman a las peleas sin aviso."
	["North-west of Splintertree, the Felmusk satyrs (25-27) camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "",

	-- Step 26: Shadumbra
	-- {npc:12677} Shadumbra · {area:426} Raynewood Retreat
	["{npc:12677}, a shadow panther, stalks the woods around {area:426}, west of the Felmusk camp. Her head starts the next hunt quest."] = "{npc:12677}, una pantera de las sombras, acecha el bosque alrededor de {area:426}, al oeste del campamento Putredor. Su cabeza inicia la siguiente misión de cacería.",

	-- Step 27: Laughing Sisters
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["Laughing Sisters"] = "Hermanas sonrientes",
	-- {area:426} Raynewood Retreat · {npc:12677} Shadumbra · {npc:4721} Zangen Stonehoof · {item:5867} Etched Phial
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["The Laughing Sisters, dryads, wander {area:426} around {npc:12677}'s woods; one of them drops {npc:4721}'s {item:5867}, which can take several kills."] = "Las Hermanas sonrientes, dríades, deambulan por {area:426} alrededor del bosque de {npc:12677}; una de ellas suelta {item:5867} de {npc:4721}, lo que puede requerir varias muertes.",
	-- {item:5867} Etched Phial · {npc:4054} Laughing Sister
	["{item:5867}, from a {npc:4054}"] = "{item:5867}, de una {npc:4054}",

	-- Step 28: Ashenvale Moonwell
	-- {area:421} Mystral Lake · {item:5867} Etched Phial
	["South from Raynewood, the moonwell sits in a hollow west of the river, hard to see from the road; {area:421} is west of it. Use the {item:5867} at the moonwell to fill it."] = "Al sur de Refugio Bosque Ralo, el pozo de la luna está en una hondonada al oeste del río, difícil de ver desde el camino; {area:421} está al oeste. Usa {item:5867} en el pozo de la luna para llenarlo.",
	-- {item:5867} Etched Phial · {object:20806} Ashenvale Moonwell
	["{item:5867}, at the {object:20806}"] = "{item:5867}, en {object:20806}",

	-- Step 29: Tideress
	-- {area:421} Mystral Lake · {npc:12759} Tideress · {item:16408} Befouled Water Globe · {quest:25} Stonetalon Standstill · {npc:12737} Mastok Wrilehiss
	["Back south-west to {area:421}. {npc:12759}, a corrupted water elemental, drifts around the lake's island and under the water. She drops the {item:16408} only once you have {quest:25} from {npc:12737}; it starts a quest for Splintertree."] = "De vuelta al suroeste, a {area:421}. {npc:12759}, un elemental de agua corrupto, flota alrededor de la isla del lago y bajo el agua. Solo suelta {item:16408} cuando tienes {quest:25} de {npc:12737}; inicia una misión para Hachazo.",

	-- Step 30: Mystral Lake
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["Befouled Water Elementals drift around the lake's shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "Los elementales de agua podrida flotan por las orillas del lago; el mirador está en la isla, frente al puesto de la Alianza.",
	["Underwater"] = "Bajo el agua",
	["Gazebo"] = "Mirador",

	-- Step 31: Ursangous
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["West of Mystral Lake, {npc:12678}, a big grizzly, roams the {area:418}: his paw now drops for you."] = "Al oeste del Lago Mystral, {npc:12678}, un gran oso pardo, ronda {area:418}: ahora su pata sí te cae.",

	-- Step 32: Ordanus
	-- {area:426} Raynewood Retreat · {npc:4273} Keeper Ordanus · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["With your group: on the way back north-east to Splintertree, stop at the tower in {area:426} for {npc:4273} (29) and his guards. Braelyn takes his head at {area:460} on the way into {zone:1443}."] = "",
	-- {item:5686} Ordanus' Head · {area:426} Raynewood Retreat
	["{item:5686}, in the tower at {area:426}"] = "",

	-- Step 33: Sharptalon
	-- {npc:12676} Sharptalon
	["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest. Careful: {npc:12676} is a level 31 nightsaber and hits hard: pull her alone, away from the Outrunners."] = "De regreso al noreste hacia el Puesto del Hachazo: {npc:12676} merodea el bosque al sureste del Aserradero Grito de Guerra. Su garra inicia la siguiente misión de cacería. Cuidado: {npc:12676} es una sable de la noche de nivel 31 y pega fuerte: atráela sola, lejos de los avanzados.",

	-- Step 36: Splintertree Post
	-- {npc:12696} Senani Thunderheart · {quest:247} The Hunt Completed · {quest:2} Sharptalon's Claw
	["{npc:12696}: {quest:247}, once {quest:2} is in"] = "{npc:12696}: {quest:247}, una vez entregada {quest:2}",

	-- Step 42: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Vuela a {area:1638}",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["Fly to {area:1638} from Zoram'gar. If you don't know its flight path, fly to {area:378} and walk north through {zone:1412} instead."] = "Vuela a {area:1638} desde Zoram'gar. Si no conoces su ruta de vuelo, vuela a {area:378} y camina al norte a través de {zone:1412}.",
	-- {area:2897} Zoram'gar Outpost
	["{area:2897} flight master"] = "Maestro de vuelo de {area:2897}",

	-- Step 43: Skywatcher Plateau
	-- {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["The Earthen Ring camp and its three quests stand up on {area:17045}, north of {zone:1456}. Fly to {zone:1456} if you know its flight path and take a lift down, else fly to {area:378} and walk north through {zone:1412}; the arrow then leads round to the plateau's north end and up onto it."] = "El campamento del Anillo de la Tierra y sus tres misiones están arriba, en {area:17045}, al norte de {zone:1456}. Vuela a {zone:1456} si conoces su ruta de vuelo y baja por un elevador; si no, vuela a {area:378} y camina al norte por {zone:1412}; luego la flecha te lleva por el extremo norte de la meseta y te sube a ella.",
	["North of Thunder Bluff"] = "Al norte de Cima del Trueno",

	-- Step 45: The Earthen Ring
	["The Earthen Ring"] = "El Anillo de la Tierra",
	-- {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem · {npc:259118} Muln Earthfury · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}. From {zone:1456}, take a lift down; coming on foot from {area:378}, keep north past the bluffs."] = "El campamento del Anillo de la Tierra está al norte de las cimas: {npc:264074}, {npc:264072} y {npc:259118}. Desde {zone:1456}, baja por un elevador; si vienes a pie desde {area:378}, sigue al norte pasando las cimas.",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96261} comes once this is handed in"] = "{npc:259118}: {quest:96261} llega cuando entregas esta",

	-- Step 46: Gloomrise: kill these as you meet them
	-- {area:17044} Gloomrise
	["{area:17044}: kill these as you meet them"] = "{area:17044}: mata a estos según te los encuentres",
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {quest:96261} The Broodmother · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} (30, elite) at the north end of {area:17044} is for a group doing {quest:96261}, and her {item:273658} starts {quest:96294}."] = "{npc:264082} (30, élite), en el extremo norte de {area:17044}, es para un grupo que hace {quest:96261}, y su {item:273658} inicia {quest:96294}.",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}, de las Tejedoras del Alto Penumbroso ({npc:264081})",
	-- plural, as words: Gloomrise Toxin Samples = {item:273001} Gloomrise Toxin Sample · Gnawed Corpses = {npc:264096} Gnawed Corpse
	["Gloomrise Toxin Samples, from the Gnawed Corpses"] = "Muestras de toxina de Alto Penumbroso ({item:273001}), de los Cadáveres roídos ({npc:264096})",

	-- Step 47: The Earthen Ring
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118} ofrece {quest:96261} solo cuando entregas {quest:96259}.",

	-- Step 49: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} sits at the north end of {area:17044}; her {item:273658} starts {quest:96294}. {npc:264082} is elite: grouping up is advised."] = "{npc:264082} está en el extremo norte de {area:17044}; su {item:273658} inicia {quest:96294}. {npc:264082} es élite: se recomienda agruparse.",
	-- {item:273658} Bloody Parchment · {npc:264082} Broodmother Valraxx
	["{item:273658}, from {npc:264082}: it does not drop for everyone"] = "{item:273658}, de {npc:264082}: no cae para todos",

	-- Step 50: The Earthen Ring
	-- {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["Back south to the camp, then up into {zone:1456} for the flight to {area:378}."] = "Regresa al sur al campamento y luego sube a {zone:1456} para volar a {area:378}.",

	-- Step 51: Class trainer
	["Class trainer"] = "Instructor de clase",

	-- Step 52: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:2995} Tal
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419} está en {area:2197}, las cuevas bajo {area:1640}, al oeste de {npc:2995}.",

	-- Step 53: Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["{zone:1456}'s central rise"] = "La meseta central de {zone:1456}",

	-- Step 54: Thunder Bluff
	-- {area:1638} Thunder Bluff · {npc:2995} Tal
	["Into {area:1638} by a lift: {npc:2995}, the wind rider master, stands on the central rise. Take his flight path if you don't know it yet."] = "Entra a {area:1638} por un elevador: {npc:2995}, el maestro de jinetes del viento, está en la elevación central. Toma su ruta de vuelo si todavía no la conoces.",
	-- {npc:3057} Cairne Bloodhoof · {area:1638} Thunder Bluff · {quest:93739} Exploring the Horde
	["Speak with {npc:3057}, in {area:1638}: {quest:93739}"] = "Habla con {npc:3057}, en {area:1638}: {quest:93739}",
	-- {npc:3057} Cairne Bloodhoof
	["Talk to {npc:3057}"] = "Habla con {npc:3057}",

	-- Step 55: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:4721} stands a short walk east of {npc:2995}."] = "{npc:4721} está a poca distancia al este de {npc:2995}.",
	-- {npc:4721} Zangen Stonehoof · {npc:4722} Rau Cliffrunner · {area:484} Freewind Post
	["{npc:4721}: {npc:4722} at {area:484}, later in this guide"] = "{npc:4721}: {npc:4722} en {area:484}, más adelante en esta guía",

	-- Step 56: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {quest:1195} The Sacred Flame · {npc:2995} Tal
	["The phial is already with {npc:4721}: take {quest:1195} from him, a short walk east of {npc:2995}."] = "El vial ya está con {npc:4721}: acepta {quest:1195} de él, a poca distancia al este de {npc:2995}.",

	-- Step 57: Tah Winterhoof
	-- {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:3024} stands beside {npc:4721}, east of {npc:2995}."] = "{npc:3024} está junto a {npc:4721}, al este de {npc:2995}.",

	-- Step 58: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Ya que estás aquí: aprende {spell:199} con {npc:11869} (10 de plata); las armas de dos manos hacen subir de nivel más rápido a un guerrero.",

	-- Step 59: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {zone:1441} Thousand Needles · {area:2237} Whitereach Post
	["{npc:3441} stands on {area:1641}, the southern rise, beside the hunter trainers: {quest:1131} prowls the far north-west of {zone:1441}, beyond {area:2237}, later in this guide."] = "{npc:3441} está en {area:1641}, la loma del sur, junto a los instructores de cazadores: {quest:1131} merodea por el extremo noroeste de {zone:1441}, más allá de {area:2237}, más adelante en esta guía.",

	-- Step 60: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "Vuela a {area:378}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "Maestro de vuelo de {zone:1456}",

	-- Step 61: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge · {area:2237} Whitereach Post
	["{npc:3433} works at his forge a few steps from the flight master: his ore sample comes from the Gravelsnout kobolds west of {area:2237}, later in this guide."] = "{npc:3433} trabaja en su forja a unos pasos del maestro de vuelo: su muestra de mineral viene de los kóbolds Gravamorro al oeste de {area:2237}, más adelante en esta guía.",

	-- Step 62: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo · {area:485} Great Lift
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole south of {area:378}, on the road to the {area:485}."] = "La choza de {npc:5899} está en la loma sobre el abrevadero de los jabaespines al sur de {area:378}, en el camino a {area:485}.",
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["for {npc:5901}, south of {area:392}: next guide"] = "para {npc:5901}, al sur de {area:392}: siguiente guía",

	-- Step 63: Feegly the Exiled
	-- {area:485} Great Lift · {npc:3421} Feegly the Exiled · {area:359} Bael Modan · {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox · {area:2157} Bael'dun Keep
	["Just east of the road to the {area:485}, {npc:3421} camps south of {area:359}: his {item:5038} sits in {object:3646} inside {area:2157}."] = "",

	-- Step 64: The Tear of the Moons
	-- {area:2157} Bael'dun Keep · {npc:3414} General Twinbraid
	["Inside {area:2157}'s central hall, {npc:3414} (30) stands beside his Strongbox. Clear the nearby Officers (26) and Riflemen (24-25) first, then fight Twinbraid alone and loot the Strongbox."] = "",
	-- {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox
	["{item:5038}, from {object:3646}"] = "",

	-- Step 65: Feegly the Exiled
	-- {npc:3421} Feegly the Exiled · {area:485} Great Lift
	["Back south to {npc:3421}, then head west to the {area:485}."] = "",

	-- Step 66: Great Lift
	-- {npc:12576} Grish Longrunner · {npc:10079} Brave Moonhorn · {area:485} Great Lift · {area:484} Freewind Post
	["{npc:12576} and {npc:10079} wait at the top of the {area:485}: Maggran's letter is for {npc:12576}, and Moonhorn's message goes down to {area:484} with you."] = "{npc:12576} y {npc:10079} esperan en lo alto de {area:485}: la carta de Maggran es para {npc:12576}, y el mensaje de Moonhorn baja contigo a {area:484}.",
	-- {npc:10079} Brave Moonhorn · {npc:10537} Cliffwatcher Longhorn · {area:484} Freewind Post
	["{npc:10079}, at the top of the lift: {npc:10537} at {area:484}"] = "{npc:10079}, en lo alto del elevador: {npc:10537} en {area:484}",

	-- Step 67: Freewind Post's lift
	-- {area:484} Freewind Post
	["{area:484}'s lift"] = "El elevador de {area:484}",

	-- Step 68: Freewind Post
	-- {area:484} Freewind Post
	["Ride the lift down, then follow the road east through the canyons to {area:484}, a Tauren village on top of the mesas. Its lift is on the north side."] = "Baja en el elevador y sigue el camino al este por los cañones hasta {area:484}, un poblado tauren en lo alto de las mesetas. Su elevador está en el lado norte.",
	-- {npc:10377} Elu
	["{npc:10377}, by the wind rider master"] = "{npc:10377}, junto al maestro de jinetes del viento",
	-- {npc:10537} Cliffwatcher Longhorn
	["The Wanted poster beside {npc:10537}"] = "El cartel de Se busca junto a {npc:10537}",
	-- {npc:4877} Jandia · {area:2237} Whitereach Post
	["{npc:4877}'s two harpy quests come on the next Freewind stop; their den is on the way back from {area:2237}."] = "Las dos misiones de arpías de {npc:4877} llegan en la próxima parada en Freewind; su guarida queda de camino de vuelta desde {area:2237}.",

	-- Step 69: Rau Cliffrunner
	-- {npc:4722} Rau Cliffrunner · {area:484} Freewind Post · {npc:4721} Zangen Stonehoof
	["{npc:4722} stands in {area:484}: {npc:4721}'s filled phial is for him."] = "{npc:4722} está en {area:484}: el vial lleno de {npc:4721} es para él.",
	-- {npc:4722} Rau Cliffrunner · {object:20807} Ancient Brazier · {area:1557} Splithoof Hold
	["{npc:4722}: the {object:20807} in {area:1557}, among the Galak camps"] = "{npc:4722}: {object:20807} en {area:1557}, entre los campamentos Galak",

	-- Step 70: Alien Egg
	["Take the lift down. The egg lies in a nest on the canyon floor in one of three spots: south-east of the mesas (52.3,55.2), east (56.4,50.4) or south-west (37.6,56.1)."] = "Baja en el elevador. El huevo está en un nido en el fondo del cañón, en uno de tres lugares: al sureste de las mesetas (52.3,55.2), al este (56.4,50.4) o al suroeste (37.6,56.1).",

	-- Step 71: Galak centaurs
	["Galak centaurs"] = "Centauros Galak",
	-- {npc:10617} Galak Messenger · {area:2237} Whitereach Post · {npc:216463} Ailgrha Splittusk
	-- plural, as words: Ravaging Tempests = {npc:216474} Ravaging Tempest
	["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks a long path between the camps: if you meet him, kill him, his note starts a quest for {area:2237}. Don't wait for him. Careful: storm elementals roam the canyon floor around the camps: Stormheart (30), the Ravaging Tempests (40) and {npc:216463} (38), all elite. Keep clear of them."] = "Los campamentos Galak llenan el cañón al norte de Poblado Viento Libre; Exploradores, Retadores y Cazavientos comparten cada campamento. Un {npc:10617} solitario recorre un largo camino entre los campamentos: si te lo encuentras, mátalo; su nota inicia una misión para {area:2237}. No lo esperes. Cuidado: hay elementales de tormenta que recorren el fondo del cañón alrededor de los campamentos: Stormheart (30), las Tempestades devastadoras (40) y {npc:216463} (38), todos élite. Mantente lejos de ellos.",
	-- {npc:10617} Galak Messenger · {quest:4881} Assassination Plot
	["{npc:10617}'s {quest:4881}, if you meet him"] = "{quest:4881} de {npc:10617}, si te lo encuentras",

	-- Step 72: Splithoof Hold
	-- {area:1557} Splithoof Hold · {object:20807} Ancient Brazier · {item:5868} Filled Etched Phial · {item:5869} Cloven Hoof · {npc:2986} Dorn Plainstalker
	-- plural, as words: Galak Flame Guards = {npc:7404} Galak Flame Guard
	["A short walk north of the Galak camps, the cave of {area:1557} leads down to its deepest chamber, where the {object:20807} burns. Use the {item:5868} on it, then loot the {item:5869} at once: the flame only stays out briefly, and if it relights the phial is gone. Then east to {npc:2986}'s mesa.\nCareful: Two Galak Flame Guards (30) stand by the brazier and a centaur guard walks the cave: pull them away one at a time before you douse the flame."] = "A poca distancia al norte de los campamentos Galak, la cueva de {area:1557} baja hasta su cámara más profunda, donde arde {object:20807}. Usa {item:5868} en él y luego despoja {item:5869} de inmediato: la llama solo se mantiene apagada un momento, y si se vuelve a encender, pierdes el vial. Luego ve al este, a la meseta de {npc:2986}.\nCuidado: dos Guardias de llamas Galak (30) están junto al brasero y un guardia centauro recorre la cueva: atráelos de uno en uno antes de apagar la llama.",
	-- {item:5868} Filled Etched Phial · {object:20807} Ancient Brazier
	["{item:5868}, at the {object:20807}"] = "{item:5868}, en {object:20807}",
	-- {item:5869} Cloven Hoof · {object:20807} Ancient Brazier
	["{item:5869}, from the {object:20807}"] = "{item:5869}, de {object:20807}",

	-- Step 73: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {quest:1149} Test of Faith
	["{npc:2986} stands on a mesa top east of the Galak camps. Taking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "{npc:2986} está en lo alto de una meseta al este de los campamentos Galak. Aceptar su {quest:1149} te lleva a un acantilado alto, muy al oeste: sigue el sendero de piedra hasta el final de las tablas de madera y salta desde ahí, y caerás sin daño. Salta desde cualquier otro lugar y morirás.",
	-- {npc:2986} Dorn Plainstalker
	["{npc:2986}, below ground"] = "{npc:2986}, bajo tierra",
	["the end of the planks"] = "el final de las tablas",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}: {npc:4490}, en la guarida de arpías al oeste del puesto",
	-- {quest:1150} Test of Endurance · {npc:4490} Grenka Bloodscreech
	["{quest:1150} ({npc:4490}, 31) waits for the next Freewind visit, at about 30: keep it."] = "{quest:1150} ({npc:4490}, 31) espera a la próxima visita a Paso Viento Libre, hacia el nivel 30: consérvala.",

	-- Step 74: Freewind Post
	-- {npc:11116} Innkeeper Abeqwa · {npc:4877} Jandia
	["{npc:11116}, beside {npc:4877}"] = "{npc:11116}, junto a {npc:4877}",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}, inside the inn: {area:487}, south-west of the post, on the way back from Whitereach"] = "{npc:4877}, dentro de la posada: {area:487}, al suroeste del puesto, de camino de vuelta desde Whitereach",

	-- Step 76: Darkcloud Pinnacle
	-- {area:2097} Darkcloud Pinnacle
	-- plural, as words: Document Chests = {object:176344} Document Chest
	["West of Freewind, the Grimtotem camps below {area:2097}. The Secret Notes are in Document Chests at the south-east, south-west and north-west camps."] = "Al oeste de Poblado Viento Libre, los campamentos Tótem Siniestro bajo {area:2097}. Las Notas secretas están en Cofres de documentos ({object:176344}) en los campamentos sureste, suroeste y noroeste.",
	-- {object:176344} Document Chest
	["{object:176344}, south-east camp"] = "{object:176344}, campamento sureste",
	-- {object:176344} Document Chest
	["{object:176344}, south-west camp"] = "{object:176344}, campamento suroeste",
	-- {object:176344} Document Chest
	["{object:176344}, north-west camp"] = "{object:176344}, campamento noroeste",

	-- Step 77: Level 28
	["Level 28"] = "Nivel 28",
	-- {npc:10646} Lakota Windsong · {area:2797} Blackfathom Deeps
	["Short of 28? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "¿Te falta para 28? Los Tótem Siniestro alrededor de estos campamentos (25-28) tienen el nivel justo: mata unos cuantos más antes de subir hasta {npc:10646}. Si ya lo pasaste, este paso se omite solo. O, en grupo, haz el calabozo {area:2797}.",
	-- {area:2097} Darkcloud Pinnacle
	["Grimtotem camps below {area:2097}"] = "Campamentos Tótem Siniestro debajo de {area:2097}",
	-- {npc:10759} Grimtotem Stomper
	["grind on {npc:10759}"] = "sube de nivel con {npc:10759}",

	-- Step 78: Lakota Windsong
	-- {area:485} Great Lift · {area:2097} Darkcloud Pinnacle · {npc:10896} Arnak Grimtotem
	["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10896} (29) stands among his guards there: clear the guards, then {npc:10896}."] = "Aviso de rodeo en {area:485}: la flecha puede no ver el sendero que sube a {area:2097}. Si estás en el fondo del cañón, sigue el sendero y los puentes de cuerda hasta {area:2097}. {npc:10896} (29) está entre sus guardias: limpia a los guardias y luego a {npc:10896}.",

	-- Step 79: Escort Lakota Windsong
	-- {npc:10646} Lakota Windsong
	["Escort {npc:10646}"] = "Escolta a {npc:10646}",
	-- {npc:10646} Lakota Windsong · {npc:10896} Arnak Grimtotem
	["{npc:10646} is held captive beside where {npc:10896} stood: free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "{npc:10646} está cautiva junto a donde estaba {npc:10896}: libérala y protégela en la bajada; los emboscadores Tótem Siniestro te atacan por el camino.",

	-- Step 80: Highperch
	-- {area:482} Highperch
	-- plural, as words: Highperch Patriarchs = {npc:4110} Highperch Patriarch
	["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "Al oeste del Tramo Blanco los dracoleones anidan en los acantilados de {area:482}; los huevos están en los nidos.\nCuidado: los dracoleones de nivel 28-29 vuelan por encima y pueden atraerse sin aviso. Un grupo de tres dracoleones puede emboscarte al pasar el primer pilar de abajo. Los patriarcas (30-31) y el raro Rajacorazones (32) anidan aquí también: rodéalos.",

	-- Step 81: Escort Pao'ka Swiftmountain
	-- {npc:10427} Pao'ka Swiftmountain
	["Escort {npc:10427}"] = "Escolta a {npc:10427}",
	-- {npc:10427} Pao'ka Swiftmountain · {area:2237} Whitereach Post
	["{npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "{npc:10427} espera en el lado este de los nidos: libéralo y mantenlo con vida en el camino de vuelta a {area:2237}.",

	-- Step 82: Whitereach Post
	-- {npc:10428} Motega Firemane · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle
	["{npc:10428}: the {item:12732} grows among the Grimtotem camps below {area:2097}, on the way back east"] = "{npc:10428}: la {item:12732} crece entre los campamentos Grimtotem debajo de {area:2097}, de camino de vuelta al este",

	-- Step 83: Kanati Greycloud
	-- {npc:10617} Galak Messenger · {npc:10638} Kanati Greycloud · {area:2237} Whitereach Post
	["Only if the {npc:10617} dropped his plot for you: {npc:10638} stands at {area:2237}."] = "Solo si {npc:10617} te soltó su plan: {npc:10638} está en {area:2237}.",

	-- Step 85: Hypercapacitor Gizmo
	-- {npc:10992} Enraged Panther
	["The {npc:10992} is a level 30 elite. Most classes can solo it at level 32, but some may need a group."] = "El {npc:10992} es un élite de nivel 30. La mayoría de las clases lo hacen solas a nivel 32, pero algunas pueden necesitar un grupo.",

	-- Step 86: Whitereach Post
	-- {npc:10720} Galak Assassin · {npc:10638} Kanati Greycloud
	["Kill the {npc:10720} that comes for {npc:10638}"] = "Mata al {npc:10720} que viene por {npc:10638}",

	-- Step 89: Gravelsnout kobolds and Steelsnap
	-- {quest:1131} Steelsnap
	["Gravelsnout kobolds and {quest:1131}"] = "Kóbolds Gravamorro y {quest:1131}",
	-- {quest:1131} Steelsnap · {npc:3441} Melor Stonehoof
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger · Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["North-west of Whitereach Post the Gravelsnout Diggers and Surveyors dig in the far western hills; one of them drops the ore sample. {quest:1131}, a lone hyena, prowls the same hills with the Pesterhide Snarlers: his rib is {npc:3441}'s.\nCareful: {quest:1131} is level 30 and the kobolds 28-29: pull them one at a time."] = "Al noroeste del Campamento del Tramo Blanco, los cavadores y supervisores Gravamorro excavan en las colinas del extremo oeste; uno de ellos suelta la muestra de mineral. {quest:1131}, una hiena solitaria, merodea por las mismas colinas con los gruñidores Pestillejo: su costilla es para {npc:3441}.\nCuidado: {quest:1131} es de nivel 30 y los kóbolds de 28-29: atráelos de uno en uno.",
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger
	["Ore Sample, from the Gravelsnout Diggers and Surveyors"] = "Muestra de mineral, de los cavadores y supervisores Gravamorro",

	-- Step 90: Incendia Agave
	-- {area:2237} Whitereach Post · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle · {npc:216463} Ailgrha Splittusk
	["Back east past {area:2237}: the {item:12732} grows on the ground along the north-western edge of the Grimtotem camps below {area:2097}. Stay along these four north-western plants and let them respawn rather than pushing east.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "",

	-- Step 91: Roguefeather Den
	-- {area:487} Roguefeather Den · {npc:4877} Jandia · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["South of Darkcloud Pinnacle the Screeching harpies hold {area:487}; {npc:4877}'s stolen supplies lie on the ground around it.\nCareful: the harpies (28-29) stand in packs and the Windcallers cast from range: pull at the edge. {npc:4490} (31) waits deeper in the den: leave her for {npc:2986}'s {quest:1150} at about 30, in the next guide."] = "Al sur de la Cumbre de la Nube Negra, las arpías estridentes ocupan {area:487}; los suministros robados de {npc:4877} están en el suelo a su alrededor.\nCuidado: las arpías (28-29) están en grupos y las clamavientos lanzan hechizos a distancia: atráelas desde el borde. {npc:4490} (31) espera más adentro en la guarida: déjala para {quest:1150} de {npc:2986}, a nivel 30 aprox., en la siguiente guía.",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, en el suelo alrededor de la guarida",

	-- Step 92: Freewind Post
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Vuelve al este a {area:484}.",
	-- {npc:10645} Thalia Amberhide
	["{npc:10645}, inside"] = "{npc:10645}, adentro",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, dentro de la posada",
	-- {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["Keep {npc:2986}'s {quest:1150}: Grenka comes with the next Freewind visit, at about 30."] = "Guarda {quest:1150} de {npc:2986}: Grenka llega con la próxima visita a Freewind, a nivel 30 aprox.",

	-- Step 93: Fly to Thunder Bluff
	-- {area:484} Freewind Post
	["{area:484} flight master"] = "Maestro de vuelo de {area:484}",

	-- Step 94: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441} on {area:1641} takes {quest:1131}'s rib and offers {quest:1136} (killed in {zone:1416} on 30-40/05)."] = "",
	-- {npc:3441} Melor Stonehoof · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441}: {quest:1136}, in {zone:1416}"] = "",

	-- Step 95: Magatha Grimtotem
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {area:2097} Darkcloud Pinnacle
	["{npc:4046} stands on the {area:1639}, east across the bridges. Her next quest, Arikara, goes back to {area:2097} and Whitereach: leave it, the route does not go back there."] = "{npc:4046} está en {area:1639}, al este cruzando los puentes. Su siguiente misión, Arikara, vuelve a {area:2097} y Whitereach: déjala, la ruta no vuelve ahí.",

	-- Step 96: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "Vuela a {area:431}",
	-- {area:431} Splintertree Post · {quest:6383} The Ashenvale Hunt · {quest:2} Sharptalon's Claw · {quest:247} The Hunt Completed · {area:378} Camp Taurajo
	["Now at level 30, fly to {area:431} to finish {quest:6383} ({quest:2} and {quest:247}, 5,500 XP together) before heading to {area:378}."] = "",

	-- Step 97: Sharptalon
	-- {npc:12676} Sharptalon · {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["{npc:12676} (level 31) prowls the woods south-east of the Warsong lumber camp, a short walk south of {area:431}. Pull her alone away from the Outrunners, loot her claw and accept {quest:2}."] = "",

	-- Step 98: Fly to Splintertree Post: Sharptalon's Claw
	-- {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["Fly to {area:431}: {quest:2}"] = "",
	-- {quest:2} Sharptalon's Claw · {area:431} Splintertree Post · {npc:12696} Senani Thunderheart
	["You already carry {quest:2}: fly to {area:431} to turn it in to {npc:12696}."] = "",

	-- Step 99: Splintertree Post
	-- {npc:12696} Senani Thunderheart
	["Back north to {npc:12696} beside the Splintertree flight master for both final hunt hand-ins."] = "",

	-- Step 100: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo · {quest:1153} A New Ore Sample
	["Fly to {area:378} to hand in {quest:1153} beside the flight master."] = "",

	-- Step 101: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433} takes the ore sample beside the flight master. The next guide flies on from here."] = "{npc:3433} recibe la muestra de mineral junto al maestro de vuelo. La siguiente guía sigue volando desde aquí.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east past {area:2237} to {area:484}."] = "De vuelta al este pasando {area:2237} hasta {area:484}.",
	-- ["Back east past {area:2237}: the {item:12732} grows on the ground among the Grimtotem camps below {area:2097}. Start with the three plants close together at the camps' north-western edge, where the arrow points, and stay on that side; the agave comes back while you work.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "De vuelta al este pasando {area:2237}: la {item:12732} crece en el suelo entre los campamentos Grimtotem debajo de {area:2097}. Empieza por las tres plantas juntas del borde noroeste de los campamentos, donde señala la flecha, y quédate de ese lado; el agave reaparece mientras trabajas.\nCuidado: los elementales devastadores (38-40) y {npc:216463} (38, élite) dominan el terreno al sur y al este de los campamentos, desde 36,35 más o menos: no sigas el agave más allá de ellos.",
	-- ["Back east to {area:484}: it lies on the way from {area:487} to {npc:2986}'s mesa."] = "De vuelta al este, a {area:484}: queda de camino desde {area:487} hasta la meseta de {npc:2986}.",
	-- ["Back south-west to {area:421}. Befouled Water Elementals drift around its shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "De vuelta al suroeste, a {area:421}. Los Elementales de agua podrida ({npc:3917}) flotan alrededor de sus orillas; el mirador está en la isla, frente al puesto de la Alianza.",
	-- ["Back to Zoram'gar from the ruins before heading east for good."] = "De vuelta a Zoram'gar desde las ruinas antes de ir al este para siempre.",
	-- ["Back to {area:484}. The {area:2240}'s quests come with the next visit to the {area:439}, at 33."] = "De vuelta a {area:484}. Las misiones de {area:2240} llegan con la próxima visita a {area:439}, a nivel 33.",
	-- ["Back west to Zoram'gar before heading east for good."] = "Regresa al oeste a Zoram'gar antes de dirigirte al este definitivamente.",
	-- ["Climb the path to the top of {area:2097}. {npc:10646} is held captive beside {npc:10896} (29): clear the guards and {npc:10896} first, then free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "Sube por el sendero hasta la cima de {area:2097}. {npc:10646} está cautiva junto a {npc:10896} (29): primero acaba con los guardias y con {npc:10896}, luego libérala y protégela en el descenso; los emboscadores Tótem Siniestro te atacan en el camino.",
	-- ["Crossroads flight master"] = "Maestro de vuelo del Cruce",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. If your hearthstone is ready, hearth to {area:378} and fly from there instead."] = "Al este por el camino desde el campamento de Seereth hasta el maestro de jinetes del viento del Cruce, y vuela a {area:2897}. Si tu piedra de hogar está lista, regresa con ella a {area:378} y vuela desde allí.",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. Keep your hearthstone: {area:431}'s bind later in this guide saves more."] = "Al este por el camino desde el campamento de Seereth hasta el maestro de jinetes del viento del Cruce, y vuela a {area:2897}. Guarda tu piedra de hogar: vincularla en {area:431} más adelante en esta guía ahorra más.",
	-- ["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold."] = "Al este de Zoram'gar, los furbolgs Piel de Cardo llenan el poblado y las colinas alrededor de su bastión.",
	-- ["Fly from {area:392} to {area:2897} on the {zone:1440} coast."] = "Vuela de {area:392} a {area:2897}, en la costa de {zone:1440}.",
	-- ["Fly from {zone:1456} to {area:378} and take the road south to the {area:1718} at the bottom of the {zone:1413}."] = "Vuela de {zone:1456} a {area:378} y toma el camino al sur hasta {area:1718}, al fondo de {zone:1413}.",
	-- ["Fly from {zone:1456} to {area:378}. {npc:5899}'s hut stands on the ridge above the quilboar watering hole south of the camp, on the road to the {area:1718}."] = "Vuela de {zone:1456} a {area:378}. La choza de {npc:5899} está en la loma sobre el abrevadero de los jabaespines, al sur del campamento, en el camino a {area:1718}.",
	-- ["Fly to {area:1638} if you know the flight path. If not, fly to {area:378}, ride west into {zone:1412} past {area:222} to {area:1638} and take its flight path from {npc:2995} on the central rise."] = "Vuela a {area:1638} si conoces la ruta de vuelo. Si no, vuela a {area:378}, cabalga al oeste hacia {zone:1412} pasando {area:222} hasta {area:1638} y obtén su ruta de vuelo con {npc:2995}, en la elevación central.",
	-- ["Follow the canyon east out of the mesas onto the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Sigue el cañón al este, fuera de las mesetas, hasta el desierto de sal. Los goblins y gnomos de {area:2240} son neutrales y dan misiones a ambas facciones.",
	-- ["Follow the canyon west to {area:2237}."] = "Sigue el cañón al oeste hasta {area:2237}.",
	-- ["Gazebo"] = "Mirador",
	-- ["Grimtotem camps"] = "Campamentos Tótem Siniestro",
	-- ["His crate is for Stranglethorn, later on the route"] = "Su caja es para Vega de Tuercespina, más adelante en la ruta",
	-- ["If you skipped {quest:5151} and are still short of 29.49, kill harpies here first: {area:487} is your next stop anyway. The Screeching Harpies (28-29) at its edge are at your level; the Roguefeathers and Windcallers (29-30) inside hit harder. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "Si omitiste {quest:5151} y todavía te falta para 29.49, mata arpías aquí primero: {area:487} es tu próxima parada de todos modos. Las arpías chillonas (28-29) de su borde tienen tu nivel; las Pluma Rufián y clamavientos (29-30) del interior pegan más fuerte. Si ya lo pasaste, este paso se omite solo. O, en grupo, haz la mazmorra {area:2797}.",
	-- ["Inside the hold, Troll Chests lie along the tunnels. {npc:12818} is held deep inside: free him and protect him all the way out, then he runs home to {area:428}."] = "Dentro del bastión, hay Cofres trol ({object:178144}) a lo largo de los túneles. {npc:12818} está cautivo en lo más profundo: libéralo y protégelo hasta la salida; luego corre a casa, a {area:428}.",
	-- ["Inside the hold, Troll Chests lie along the tunnels. {npc:12818} is held deep inside: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "Dentro del bastión, hay Cofres trol a lo largo de los túneles. {npc:12818} está retenido en lo más profundo: libéralo y protégelo hasta la salida; después corre a casa, a {area:428}.\nCuidado: Hay dos emboscadas preparadas, cada una de tres Cardopelo (un chamán, un rastreador y un vengador, ursa o vigía de la guarida): la primera al volver a la bifurcación del túnel dentro de la cueva, la segunda justo pasando la puerta donde ronda {npc:3987}.",
	-- ["Keep {npc:4877}'s two harpy quests and {npc:2986}'s {quest:1150}: {area:487} comes with the next Freewind visit, at about 30, with the {area:2240}'s quests."] = "Conserva las dos misiones de arpías de {npc:4877} y {quest:1150} de {npc:2986}: {area:487} llega con la próxima visita a Poblado Viento Libre, alrededor del nivel 30, junto con las misiones de {area:2240}.",
	-- ["Level 28.9"] = "Nivel 28.9",
	-- ["Level 29"] = "Nivel 29",
	-- ["Level 29.49"] = "Nivel 29.49",
	-- ["Naga brazier"] = "Brasero naga",
	-- ["North of the camp, spiders overrun the burial ground at {area:17044}. Use {npc:264074}'s {item:273015} on the Gnawed Corpses; the Spinners drop the {item:273181}. {npc:264082} (30, elite) sits at the north end: leave her unless you do {quest:96261} with a group; her {item:273658} starts {quest:96294}."] = "Al norte del campamento, las arañas invaden el cementerio de {area:17044}. Usa {item:273015} de {npc:264074} en los Cadáveres roídos; las Tejedoras sueltan {item:273181}. {npc:264082} (30, élite) está en el extremo norte: déjala a menos que hagas {quest:96261} con un grupo; su {item:273658} inicia {quest:96294}.",
	-- ["North up the road to {area:431} and {area:428} beside it."] = "Al norte por el camino hasta {area:431} y {area:428}, a su lado.",
	-- ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "Al noroeste de Puesto del Hachazo, los sátiros Putredor acampan en el bosque. Cualquier sátiro puede soltar cuernos. Cuidado: los pícaros y acechasombras Putredor se mueven en sigilo y se suman a las peleas sin aviso.",
	-- ["On the road south to the {area:485}, turn east into the {area:359} dig. {npc:3421} hides at its south edge. {object:3646} stands on the bottom floor of the dwarves' fortress, beside {npc:3414} (30) and his Officers (26): pull them to you one at a time."] = "En el camino al sur hacia {area:485}, desvíate al este hacia la excavación de {area:359}. {npc:3421} se esconde en su borde sur. {object:3646} está en la planta baja de la fortaleza de los enanos, junto a {npc:3414} (30) y sus oficiales (26): atráelos de a uno.",
	-- ["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp."] = "De regreso al noreste hacia Puesto del Hachazo: {npc:12676} merodea el bosque al sureste del Aserradero Grito de Guerra.",
	-- ["Pesterhide Snarlers"] = "Gruñidores Pestillejo",
	-- ["Shadumbra"] = "Shadumbra",
	-- ["Sharptalon"] = "Garfafilada",
	-- ["Short of 28.9? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "¿Te falta para 28.9? Los Tótem Siniestro alrededor de estos campamentos (25-28) tienen el nivel justo: mata unos cuantos más antes de subir hasta {npc:10646}. Si ya lo pasaste, este paso se omite solo. O, en grupo, haz la mazmorra {area:2797}.",
	-- ["South of Darkcloud, the harpies of {area:487}. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her. The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s."] = "Al sur de Cumbre de la Nube Negra, las arpías de {area:487}. {npc:4490} (31) camina entre ellas: reduce las arpías a su alrededor antes de atraerla. Las Arpías estridentes, Malaplumas y Clamavientos de allí son las de {npc:4877}.",
	-- ["South of Darkcloud, the harpies of {area:487}. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her. The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s; her {quest:98069} lie on the ground along the foot of the cliff and in the cave up on top."] = "Al sur de Pináculo Nublado, las arpías de {area:487}. {npc:4490} (31) camina entre ellas: reduce las arpías a su alrededor antes de atraerla. Las arpías chillonas, Pluma Rufián y clamavientos de ahí son las de {npc:4877}; su {quest:98069} está en el suelo a lo largo del pie del acantilado y en la cueva de arriba.",
	-- ["Take a lift down from {zone:1456}. The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}."] = "Baja en un elevador desde {zone:1456}. El campamento del Anillo de la Tierra está al norte de los riscos: {npc:264074}, {npc:264072} y {npc:259118}.",
	-- ["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks between the camps: kill him when you meet him, his note starts a quest for {area:2237}."] = "Los campamentos Galak llenan el cañón al norte de Poblado Viento Libre; Exploradores, Retadores y Cazavientos comparten cada campamento. Un {npc:10617} solitario camina entre los campamentos: mátalo cuando lo veas, su nota inicia una misión para {area:2237}.",
	-- ["The fountain stands in the middle of the {area:418}, where {npc:12678} roams: use the {item:7767} there."] = "La fuente está en el centro de {area:418}, donde ronda {npc:12678}: usa {item:7767} ahí.",
	-- ["The fountain stands in the middle of the {area:418}: use the {item:7767} there."] = "La fuente está en medio de {area:418}: usa {item:7767} allí.",
	-- ["The next guide flies on from here to the Crossroads and {zone:1454}."] = "La siguiente guía sigue en vuelo desde aquí al Cruce y a {zone:1454}.",
	-- ["The next guide flies on from here to {zone:1454}."] = "La siguiente guía vuela desde aquí a {zone:1454}.",
	-- ["The next guide opens with Korran's The Swarm Grows at the Crossroads, offered from level 29. Short of 29? The Pesterhide Snarlers (28-29) prowl the canyon floor just north-west of {area:484}: kill them until level 29. Or, with a group, run the {area:2797} dungeon instead."] = "La siguiente guía empieza con El enjambre crece de Korran en El Cruce, disponible desde el nivel 29. ¿Aún no tienes 29? Los Gruñidores Pestillejo (28-29) merodean el fondo del cañón justo al noroeste de {area:484}: mátalos hasta llegar al nivel 29. O, con un grupo, haz el calabozo {area:2797}.",
	-- ["The night elf {quest:6503} (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them."] = "Los elfos de la noche de {quest:6503} (23-24) acechan en el bosque al sur y al sureste del aserradero; usan sigilo, así que mantente atento.",
	-- ["The salt flats"] = "El desierto de sal",
	-- ["The {area:1718}"] = "{area:1718}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:10992} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone."] = "Son enemigos élite: se recomienda agruparse, busca gente para hacerlo. {npc:10992} es élite de nivel 30: la mayoría de las clases la hacen solas a nivel 32, pero puede que necesites ayuda. Omítela si estás solo.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:10992} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Son enemigos élite: se recomienda agruparse, busca gente para hacerlo. {npc:10992} es élite de nivel 30: la mayoría de las clases lo hacen solas a nivel 32, pero puede que necesites ayuda. Omítelo si estás solo: la ruta te hace recuperar esa experiencia matando enemigos.",
	-- ["Thistlefur Hold"] = "Bastión Piel de Cardo",
	-- ["Tideress"] = "Marearess",
	-- ["Ursangous"] = "Ursangous",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "Al oeste de Campamento del Tramo Blanco, los dracoleones anidan en los acantilados de {area:482}; los huevos están en los nidos. {npc:10427} espera en el lado este de la zona de nidos: libéralo y mantenlo con vida en el regreso a {area:2237}.",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom."] = "Al oeste de Puesto Alcance Blanco, los dracoleones anidan en los acantilados de {area:482}; los huevos están en los nidos. {npc:10427} espera en el lado este de la zona de nidos: libéralo y mantenlo con vida en el camino de vuelta a {area:2237}.\nCuidado: Dracoleones de nivel 28-29 vuelan por encima y se pueden atraer sin aviso. Un grupo de tres dracoleones puede emboscarte cuando pasas el primer pilar de abajo.",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "Al oeste de Alcance Blanco, los dracoleones anidan en los acantilados de {area:482}; los huevos están en los nidos. {npc:10427} espera en el lado este de la zona de nidos: libéralo y mantenlo con vida en el camino de vuelta a {area:2237}.\nCuidado: Dracoleones de nivel 28-29 vuelan por encima y se pueden atraer sin aviso. Un grupo de tres dracoleones puede emboscarte cuando pasas el primer pilar de abajo. Los patriarcas Nido Alto (30-31) y la rara Cortacorazones (32) también anidan aquí: rodéalos al atraer enemigos.",
	-- ["grind on {npc:4100}"] = "sube de nivel con {npc:4100}",
	-- ["grind on {npc:4249}"] = "sube de nivel con {npc:4249}",
	-- ["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside: the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway (clear the crabs first): open it for the {item:16762}, and {quest:6922} comes; open the {item:16782} he drops for a quest for {npc:12736}. The Tide Priestesses sometimes drop a {item:16790}: open it for another quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797} es una mazmorra para un grupo de cinco, de nivel 22 a 30 más o menos, y un recorrido completo dura cerca de una hora. Su portal está un poco más adelante en los túneles donde estás, pasando los zafiros.\nAdentro: {object:177964} está bajo el agua del estanque de las ruinas del Santuario Lunar, debajo de la pasarela (despeja primero a los cangrejos): ábrela para obtener {item:16762}, y llega {quest:6922}; abre {item:16782} que suelta para una misión de {npc:12736}. Las sacerdotisas de las mareas a veces sueltan una {item:16790}: ábrela para otra misión de {npc:12736}. {npc:4787}, junto a una fogata en una sala lateral sumergida al lado de la sala de Ghamoo-ra, ofrece “Blackfathom Villainy” (la cabeza de {npc:4832}, para {npc:9087} en {area:1639} de {zone:1456}).",
	-- ["{area:483}: kill these as you meet them"] = "{area:483}: mata a estos según te los encuentres",
	-- ["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10646} is held captive beside {npc:10896} (29): clear the guards and {npc:10896} first, then free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "Aviso de desvío por {area:485}: puede que la flecha no marque el sendero que sube a {area:2097}. Si estás en el fondo del cañón, sigue el sendero y los puentes de cuerda hasta {area:2097}. {npc:10646} está cautiva junto a {npc:10896} (29): primero acaba con los guardias y con {npc:10896}, luego libérala y protégela en el descenso; los emboscadores Tótem Siniestro te atacan en el camino.",
	-- ["{area:485}, down into {zone:1441}"] = "{area:485}, bajando a {zone:1441}",
	-- ["{item:273658}, from {npc:264082}"] = "{item:273658}, de {npc:264082}",
	-- ["{npc:10079}, at the top of the lift"] = "{npc:10079}, en lo alto del elevador",
	-- ["{npc:10428}'s next quest, Sacred Fire, ends in {zone:1456}, off this route. Skip it."] = "La siguiente misión de {npc:10428}, El fuego Sagrado, termina en {zone:1456}, fuera de esta ruta. Omítela.",
	-- ["{npc:12196}, beside her"] = "{npc:12196}, a su lado",
	-- ["{npc:12676}, a big nightsaber, prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest."] = "{npc:12676}, una gran sable de la noche, merodea el bosque al sureste del Aserradero Grito de Guerra. Su garra inicia la siguiente misión de cacería.",
	-- ["{npc:12696}, once all three hunts are in"] = "{npc:12696}, una vez entregadas las tres cacerías",
	-- ["{npc:12717} walks north up the strand to a naga brazier. Put the brazier out, then guard him through the naga waves until Vorsha is dead."] = "{npc:12717} camina al norte por la playa hasta un brasero naga. Apaga el brasero y luego protégelo de las oleadas de nagas hasta que Vorsha la Azotadora muera.",
	-- ["{npc:12717}: starts his escort at once"] = "{npc:12717}: su escolta empieza de inmediato",
	-- ["{npc:12736} stands in the outpost."] = "{npc:12736} está en el puesto.",
	-- ["{npc:12759}, a corrupted water elemental, drifts in {area:421}. Her {item:16408} starts a quest for Splintertree."] = "{npc:12759}, un elemental de agua corrupto, flota en {area:421}. Su {item:16408} inicia una misión para Puesto del Hachazo.",
	-- ["{npc:12867} stands at the lumber camp. The night elf Outrunners stalk the woods south-east of it; they stealth, so watch for them."] = "{npc:12867} está en el aserradero. Las Avanzadas elfas de la noche acechan en el bosque al sureste; usan sigilo, así que estate atento.",
	-- ["{npc:210995} walks around the {area:1276}: the map marks where to look"] = "{npc:210995} da vueltas por {area:1276}: el mapa marca dónde buscar",
	-- ["{npc:210995}, a Forever addition, stands on the west shore of {area:421} with three quick Dragonslayer quests."] = "{npc:210995}, una adición de Forever, está en la orilla oeste de {area:421} con tres misiones rápidas de Matadragones.",
	-- ["{npc:2986} offers {quest:1151} once {quest:1150} is in"] = "{npc:2986} ofrece {quest:1151} una vez entregada {quest:1150}",
	-- ["{npc:2986} stands on a mesa top east of the Galak camps. For the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "{npc:2986} está en lo alto de una meseta al este de los campamentos Galak. Para {quest:1149}, camina hasta el final de los tablones a su lado y salta: aterrizas a salvo.",
	-- ["{npc:2986}'s mesa is north-east of Freewind."] = "La meseta de {npc:2986} está al noreste de Viento Libre.",
	-- ["{npc:3441} on {area:1641} takes {quest:1131}'s rib."] = "{npc:3441}, en {area:1641}, recibe la costilla de {quest:1131}.",
	-- ["{npc:4454}: his letter goes to Martek in the {zone:1418}, around level 38"] = "{npc:4454}: su carta va para Martek en {zone:1418}, alrededor del nivel 38",
	-- ["{npc:4499}, a hard-hitting rock elemental, walks the cliffs of {area:482}, back west past {area:2237}. {npc:4499} is elite: grouping up is advised."] = "{npc:4499}, un elemental de roca que pega fuerte, recorre los acantilados de {area:482}, de vuelta al oeste pasando {area:2237}. {npc:4499} es élite: se recomienda agruparse.",
	-- ["{npc:4499}, a hard-hitting rock elemental, walks the cliffs of {area:482}. {npc:4499} is elite: grouping up is advised."] = "{npc:4499}, un elemental de roca que golpea fuerte, recorre los acantilados de {area:482}. {npc:4499} es élite: se recomienda ir en grupo.",
	-- ["{npc:4877}'s two harpy quests are taken when you leave Freewind; their den comes with the next Freewind visit, at about 30."] = "Las dos misiones de arpías de {npc:4877} se aceptan al salir de Paso Viento Libre; su guarida llega con la próxima visita a Paso Viento Libre, hacia el nivel 30.",
	-- ["{npc:4877}, inside"] = "{npc:4877}, adentro",
	-- ["{npc:4877}, the trade supplies vendor: the Screeching harpies of {area:487}"] = "{npc:4877}, la vendedora de suministros comerciales: las Arpías estridentes de {area:487}",
	-- ["{npc:4877}, the trade supplies vendor: the Screeching harpies of {area:487}; inside the inn"] = "{npc:4877}, la vendedora de suministros comerciales: las arpías chillonas de {area:487}; dentro de la posada",
	-- ["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877}: sus suministros robados están en la misma guarida de arpías",
	-- ["{object:19868} lies all over the flats north of the raceway. Scorpid Reavers and Sparkleshell Tortoises roam the north half, Salt Flats Scavengers circle overhead, and Saltstone Basilisks graze west of the track. The Crystalhides roam the middle of the flats and the Gazers (34-35, five levels above you: one at a time) the far south."] = "{object:19868} está por todo el desierto al norte de la pista. Los Atracadores escórpidos ({npc:4140}) y las Tortugas brillavalva ({npc:4142}) deambulan por la mitad norte, los Carroñeros del Desierto de Sal ({npc:4154}) vuelan en círculos y los Basiliscos Piedra de sal ({npc:4147}) pastan al oeste de la pista. Los Vitropiel deambulan por el centro del desierto y los Observadores (34-35, cinco niveles más que tú: de uno en uno) por el extremo sur.",
	-- ["{object:3646}; below ground"] = "{object:3646}; bajo tierra",
}
