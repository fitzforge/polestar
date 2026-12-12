-- Spanish (Latin America) (esMX): the guide forever/alliance/30-40/05-arathi-highlands (forever/alliance/30-40/05-arathi-highlands.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1435} Swamp of Sorrows · {area:271} Southshore
	["{zone:1435} first, then north to {area:271}, Alterac and Arathi. For characters of 37 to 39."] = "",

	-- Step 1: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "Vuela a {area:42}",
	-- {npc:6790} Innkeeper Trelayne · {zone:1435} Swamp of Sorrows
	["{npc:6790}, Scarlet Raven Tavern: the way back from the {zone:1435}"] = "",

	-- Step 3: Watcher Biggs
	-- {npc:5476} Watcher Biggs · {npc:217412} Amaryllis Webb · {quest:93176} My Little Friends
	["{npc:5476} guards the road junction in the west of the swamp. {npc:217412} stands a short way north of him.\n{npc:217412} may not be here on Forever: if {npc:217412} doesn't offer {quest:93176}, skip it."] = "{npc:5476} vigila el cruce de caminos en el oeste del pantano. {npc:217412} está un poco al norte de él.\nPuede que {npc:217412} no esté aquí en Forever: si {npc:217412} no ofrece {quest:93176}, sáltala.",
	-- {npc:217412} Amaryllis Webb · {zone:1443} Desolace
	["{npc:217412}: three critters to catch in Arathi, {zone:1443} and Stranglethorn"] = "{npc:217412}: tres alimañas que atrapar en Arathi, {zone:1443} y Tuercespina",

	-- Step 4: The western swamp
	["The western swamp"] = "El pantano del oeste",
	-- plural, as words: Sorrow Spinners = {npc:858} Sorrow Spinner · Swamp Jaguars = {npc:767} Swamp Jaguar
	["Young crocolisks, Sorrow Spinners and Swamp Jaguars all roam the swamp around the road."] = "Crocoliscos jóvenes, Hilapenas ({npc:858}) y Jaguares del pantano ({npc:767}) recorren el pantano alrededor del camino.",
	-- {npc:767} Swamp Jaguar · {npc:5476} Watcher Biggs · {npc:14448} Molt Thorn
	["{npc:767}, around {npc:5476} away from {npc:14448} (42)"] = "",

	-- Step 6: Father Tuttle
	-- {npc:255597} Father Tuttle · {area:657} Harborage
	["North-west of Watcher Biggs, {npc:255597} (level 34) waits by the road: lead him north to the {area:657}, on your way there. Stay close to him and clear what attacks him; if he falls, abandon the quest and go on."] = "Al noroeste del vigía Biggs, {npc:255597} (nivel 34) espera junto al camino: guíalo al norte hasta {area:657}, de camino allí. Mantente cerca de él y elimina lo que lo ataque; si muere, abandona la misión y sigue.",

	-- Step 7: Harborage
	-- {area:657} Harborage · {npc:254775} Karana · {npc:254770} Pelluk · {npc:1776} Magtoor · {area:76} Fallow Sanctuary
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["Follow the road north to the draenei of the {area:657}. {npc:254775} and {npc:254770} stand beside {npc:1776}: their Lost Ones are the ones you meet in the {area:76} anyway."] = "Sigue el camino al norte hasta los draenei de {area:657}. {npc:254775} y {npc:254770} están junto a {npc:1776}: sus Perdidos son los que encontrarás de todos modos en {area:76}.",
	-- {npc:1776} Magtoor · {npc:255597} Father Tuttle
	["{npc:1776}: {npc:255597}'s escort"] = "{npc:1776}: la escolta de {npc:255597}",

	-- Step 8: Fallow Sanctuary
	-- {area:76} Fallow Sanctuary · {quest:1389} Draenethyst Crystals · {npc:254797} Lost One · {npc:254775} Karana · {npc:254770} Pelluk · {item:258530} Lucky Lure · {quest:1392} Noboru the Cudgel · {npc:1776} Magtoor
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["East along the road to the {area:76}. The {quest:1389} are the glowing blue crystals among the Lost Ones' tents: click them. Any {npc:254797} counts for {npc:254775}, and the Lost One Fishermen on the sanctuary's west side carry {npc:254770}'s {item:258530}. {quest:1392} walks a long path through the ruins; his cudgel starts a quest for {npc:1776}. Don't wait for him.\nCareful: Noboru is level 39, two over you here: fight him only with a friend or from level 38; otherwise let him pass."] = "Al este por el camino hacia {area:76}. Los {quest:1389} son los cristales azules brillantes entre las tiendas de los Perdidos: haz clic en ellos. Cualquier {npc:254797} cuenta para {npc:254775}, y los pescadores Perdidos del lado oeste del santuario llevan el {item:258530} de {npc:254770}. {quest:1392} recorre un largo camino por las ruinas; su garrote inicia una misión para {npc:1776}. No lo esperes.\nCuidado: Noboru es de nivel 39, dos más que tú aquí: enfréntalo solo con un amigo o desde el nivel 38; si no, déjalo pasar.",
	-- {quest:1392} Noboru the Cudgel
	["from {quest:1392}: he walks a path through the ruins"] = "de {quest:1392}: recorre un camino por las ruinas",
	-- {item:6071} Draenethyst Crystal
	["{item:6071}, the blue crystals by the tents"] = "{item:6071}, los cristales azules junto a las tiendas",
	-- {item:258530} Lucky Lure · {npc:757} Lost One Fisherman
	["{item:258530}, from a {npc:757}"] = "{item:258530}, de un {npc:757}",
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["Lost Ones: Hunters, Muckdwellers, Seers and Riftseekers all count"] = "Perdidos: cuentan los Cazadores, Moradores del fango, Videntes y Buscafallas",

	-- Step 9: The Lost Caravan
	-- {area:76} Fallow Sanctuary · {npc:5391} Galen Goodward
	-- plural, as words: Lost Ones = {npc:254797} Lost One
	["The wrecked caravan's chest lies at the north end of the {area:76}, beside {npc:5391}'s cage.\nCareful: The camp is full of Lost Ones around level 38. They stand in linked groups of 2-3, many are casters, and they respawn quickly."] = "El cofre de la caravana destrozada está en el extremo norte de {area:76}, junto a la jaula de {npc:5391}.\nCuidado: El campamento está lleno de perdidos de nivel 38 más o menos. Están en grupos vinculados de 2-3, muchos son lanzadores de hechizos, y reaparecen rápido.",

	-- Step 10: Galen Goodward
	-- {npc:5391} Galen Goodward
	-- plural, as words: Lost One Riftseekers = {npc:762} Lost One Riftseeker · Lost Ones = {npc:254797} Lost One
	["{npc:5391} is caged at the north end of the sanctuary. Free him and keep him alive on the walk out; his strongbox waits by the road afterwards. Careful: on the walk out the camp's Lost One Riftseekers (37-38) and their pets, with the Lost Ones around them, turn on {npc:5391}: clear the cage and the start of his path first, stay beside him and pull every attacker onto yourself. Many players lose him the first time; if he dies, abandon the quest and take it again at his cage."] = "{npc:5391} está enjaulado en el extremo norte del santuario. Libéralo y mantenlo con vida durante la salida; después, su caja fuerte espera junto al camino. Cuidado: durante la salida, los buscafallas Perdidos (37-38) del campamento y sus mascotas, con los Perdidos que los rodean, atacan a {npc:5391}: despeja antes la jaula y el inicio de su camino, quédate a su lado y atrae a todos los atacantes hacia ti. Muchos jugadores lo pierden la primera vez; si muere, abandona la misión y vuelve a tomarla en su jaula.",

	-- Step 11: Harborage
	-- {npc:5391} Galen Goodward · {area:657} Harborage
	["West along the road from {npc:5391}'s strongbox to the {area:657}."] = "Al oeste por el camino desde la caja fuerte de {npc:5391} hasta {area:657}.",
	-- {npc:1776} Magtoor
	["{npc:1776}: Noboru's cudgel"] = "{npc:1776}: el garrote de Noboru",
	-- {npc:1776} Magtoor · {quest:93464} The Visiting Mage · {npc:11863} Azore Aldamort · {zone:1443} Desolace
	["{npc:1776}: {quest:93464}, for {npc:11863} in {zone:1443}, on the {zone:1443} guide at the end of 30-40"] = "{npc:1776}: {quest:93464}, para {npc:11863} en {zone:1443}, en la Guía de {zone:1443} al final de 30-40",

	-- Step 12: Watcher Biggs
	-- {npc:5476} Watcher Biggs
	["South down the road to {npc:5476}, on the way west out of the swamp."] = "Al sur por el camino hasta {npc:5476}, de camino al oeste para salir del pantano.",

	-- Step 13: Duskwood
	-- {zone:1430} Deadwind Pass · {area:42} Darkshire
	["Back west through {zone:1430} to {area:42}."] = "De vuelta al oeste por {zone:1430} hasta {area:42}.",

	-- Step 14: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "Vuela a {zone:1453}",

	-- Step 15: Stormwind
	-- {npc:1141} Angus Stern · {area:17203} Stormwind Harbor
	["{npc:1141}, {area:17203} road"] = "{npc:1141}, camino de {area:17203}",

	-- Step 16: Gakin the Darkbinder
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["{npc:6122} waits in the {object:2164}'s cellar, in the {object:2101}."] = "{npc:6122} espera en el sótano de {object:2164}, en {object:2101}.",

	-- Step 17: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {zone:1453} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} is in the cellar of the {object:2164}, in {zone:1453}'s {object:2101}."] = "{npc:6122} está en el sótano de la {object:2164}, en {object:2101} de {zone:1453}.",
	-- {npc:5677} Summoned Succubus
	["{npc:5677}, at the summoning circle"] = "{npc:5677}, en el círculo de invocación",
	-- {quest:65602} What Is Love?
	["{quest:65602}, if you took it"] = "{quest:65602}, si la aceptaste",
	-- {npc:185335} Summoned Incubus
	["{npc:185335}, at the same circle"] = "{npc:185335}, en el mismo círculo",
	-- {npc:6122} Gakin the Darkbinder
	["{npc:6122} binds the incubus to you"] = "{npc:6122} vincula al íncubo contigo",

	-- Step 18: Stormwind
	-- {npc:12336} Brother Crowley
	["{npc:12336}, Cathedral of Light"] = "{npc:12336}, en la catedral",

	-- Step 20: Stormwind
	-- {npc:1440} Milton Sheaf
	["{npc:1440}, the Royal Library in the keep"] = "{npc:1440}, la biblioteca real del castillo",

	-- Step 21: Grimand Elmore
	-- {npc:1416} Grimand Elmore · {object:28027} Dwarven District · {area:2257} Deeprun Tram
	["{npc:1416} works at the forge in the {object:28027}, right beside the {area:2257}."] = "",

	-- Step 22: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "Tranvía a {zone:1455}",

	-- Step 23: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "Vuela a {area:271}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "Maestro de vuelo de {zone:1455}",

	-- Step 24: Southshore
	-- {npc:2276} Magistrate Henry Maleb · {zone:1424} Hillsbrad Foothills
	["{npc:2276}, inside, if the {zone:1424} guide didn't take it: the Syndicate camp is on the way to Arathi"] = "{npc:2276}, adentro, si la guía de {zone:1424} no la tomó: el campamento de la Hermandad está de camino a Arathi",

	-- Step 25: Shadowy Assassin
	-- {npc:2434} Shadowy Assassin · {area:271} Southshore · {npc:2276} Magistrate Henry Maleb
	["A {npc:2434} (37-38) lurks stealthed on the edge of {area:271}, and few players find him. Careful: he is a level or two over you; fight him only at full health, or leave him. His contract goes to {npc:2276}. Don't wait for him: the rest of this step doesn't need him."] = "Un {npc:2434} (37-38) acecha en sigilo en las afueras de {area:271}, y pocos jugadores lo encuentran. Cuidado: te supera por un Nivel o dos; enfréntalo solo con la salud completa, o déjalo. Su contrato es para {npc:2276}. No lo esperes: el resto de este Paso no lo necesita.",
	-- {npc:2434} Shadowy Assassin
	["{npc:2434}, if you spot him"] = "{npc:2434}, si lo ves",
	-- {npc:2276} Magistrate Henry Maleb
	["{npc:2276}, inside"] = "{npc:2276}, adentro",

	-- Step 27: Alterac Mountains
	["Syndicate camp"] = "Campamento de la Hermandad",

	-- Step 28: Syndicate camp
	-- {area:271} Southshore · {area:272} Tarren Mill · {area:280} Strahnbrad · {zone:1416} Alterac Mountains
	-- plural, as words: Syndicate Wizards = {npc:2319} Syndicate Wizard
	["North out of {area:271} to the Syndicate camp on the Alterac border, west of {area:272} (Horde): its Footpads and Thieves are the Syndicate Maleb wants, and the documents lie in the camp. Then head back down to {area:271} to hand them in and pick up the {area:280} signet rings before sweeping {zone:1416}.\nCareful: a few Syndicate Wizards (34-35) stand among the tents and cast from range: pull them one at a time."] = "",

	-- Step 29: Southshore: Syndicate hand-in
	-- {area:271} Southshore
	["{area:271}: Syndicate hand-in"] = "",
	-- {area:271} Southshore · {npc:2276} Magistrate Henry Maleb · {npc:2277} Loremaster Dibbs · {zone:1416} Alterac Mountains
	["Back south to {area:271}: {npc:2276} and {npc:2277} in the town hall take the Syndicate camp's quests and send you north into {zone:1416}."] = "",
	-- {npc:2276} Magistrate Henry Maleb · {area:280} Strahnbrad
	["{npc:2276}: the signet rings are in {area:280}"] = "{npc:2276}: los anillos de sello están en {area:280}",
	-- {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["For {npc:1356} in {zone:1455}, at the end of this guide"] = "Para {npc:1356} en {zone:1455}, al final de esta Guía",

	-- Step 31: Alterac Granite
	-- {area:1677} Gavin's Naze · {area:271} Southshore · {object:2714} Alterac Granite · {npc:2790} Grand Mason Marblesten · {zone:1455} Ironforge
	["Just south-west of {area:1677}, on the way up from {area:271}: gather five slabs of {object:2714} for {npc:2790} in {zone:1455}."] = "",

	-- Step 32: Gavin's Naze
	-- {area:271} Southshore · {area:280} Strahnbrad
	["Follow the road north out of {area:271} into the mountains. Mountain lions roam the slopes; the Syndicate in {area:280} wear the signet rings."] = "Sigue el camino al norte, saliendo de {area:271}, hacia las montañas. Los leones de montaña rondan las laderas; la Hermandad de {area:280} lleva los anillos de sello.",

	-- Step 33: Ruins of Alterac: kill these as you meet them
	-- {area:281} Ruins of Alterac
	["{area:281}: kill these as you meet them"] = "{area:281}: mata a estos según te los encuentres",
	-- {area:280} Strahnbrad
	-- plural, as words: Argus Shadow Mages = {npc:2318} Argus Shadow Mage · Crushridge Warmongers = {npc:2287} Crushridge Warmonger · Crushridge Maulers = {npc:2254} Crushridge Mauler · Crushridge Ogres = {npc:2252} Crushridge Ogre
	["The tomes lie in the ruined keep west of {area:280}; Argus Shadow Mages hold the ruins.\nCareful: Crushridge Warmongers call nearby allies within 15 yd once they fall below half health.\nThe Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and carry the tomes too: pull one at a time, or group up."] = "Los tomos están en el castillo en ruinas al oeste de {area:280}; los magos oscuros Artus ocupan las ruinas.\nCuidado: Los belicistas Aplastacresta piden ayuda a los aliados a menos de 15 m cuando bajan de la mitad de su salud.\nLos machacadores, magos, déspotas y belicistas Aplastacresta (36-39) son élite; los ogros y brutos Aplastacresta (34-35) no, y también llevan los tomos: atráelos de a uno, o agrúpate.",
	-- {item:3658} Recovered Tome
	["{item:3658}: Crushridge ogres"] = "{item:3658}: ogros Aplastacresta",
	-- {item:3659} Worn Leather Book · {object:1760} Weathered Bookcase · {quest:540} Preserving Knowledge
	["{item:3659}: the {object:1760}, beside Muckrake (40, elite): get it with a group, or abandon {quest:540}; inside"] = "{item:3659}: {object:1760}, junto a Muckrake (40, élite): consíguelo con un grupo o abandona {quest:540}; adentro",

	-- Step 34: Ruins of Alterac: kill these as you meet them
	-- {npc:2417} Grel'borg the Miser
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:2417} is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:2417} walks from the arrow north-east through the ruins to about 40,47 and back: if he isn't at the arrow, follow his path."] = "Estos son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. {npc:2417} es un élite de nivel 40: la mayoría de las clases lo derrotan en solitario a nivel 42, pero quizá necesites ayuda. Sáltalo si vas solo: la ruta te hace recuperar la experiencia matando enemigos.\n{npc:2417} camina desde la flecha al noreste a través de las ruinas hasta aproximadamente 40,47 y de regreso: si no está en la flecha, sigue su recorrido.",

	-- Step 35: Strahnbrad: kill these as you meet them
	-- {area:280} Strahnbrad
	["{area:280}: kill these as you meet them"] = "{area:280}: mata a estos según te los encuentres",
	-- {npc:2306} Baron Vardus · {area:280} Strahnbrad
	["Careful: Syndicate Spies and Assassins can be stealthed. Assassins also poison you.\nCareful: {npc:2306} (40) turns up in one spot at a time: the cellar of {area:280}'s inn, or one of the Syndicate tent camps north of the village. Leave him be."] = "Cuidado: los Espías y Asesinos de la Hermandad pueden estar en sigilo. Los Asesinos además te envenenan.\nCuidado: {npc:2306} (40) aparece en un solo lugar a la vez: el sótano de la Posada de {area:280}, o uno de los campamentos de tiendas de la Hermandad al norte del pueblo. Déjalo en paz.",
	-- {item:3505} Alterac Signet Ring · {area:280} Strahnbrad
	["{item:3505}, from Syndicate Sentries in {area:280} away from Narillasanz (44)"] = "",

	-- Step 36: Crushridge ogres
	["Crushridge ogres"] = "Ogros Aplastacresta",
	-- {area:280} Strahnbrad
	-- plural, as words: Crushridge Maulers = {npc:2254} Crushridge Mauler · Crushridge Ogres = {npc:2252} Crushridge Ogre
	["The Crushridge ogres hold the hills north of {area:280}. Careful: Nagaz (40) stands far to the north-west by a worn wooden chest, with Syndicate guards: stay with the ogres.\nThe Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and drop the knucklebones too: pull one at a time, or group up."] = "Los ogros Aplastacresta ocupan las colinas al norte de {area:280}. Cuidado: Nagaz (40) está muy al noroeste junto a un cofre de madera gastado, con guardias de la Hermandad: quédate con los ogros.\nLos aplastadores, magos, déspotas y belicistas Aplastacresta (36-39) son élite; los ogros y brutos Aplastacresta (34-35) no, y también sueltan los nudillos: atráelos de a uno, o agrúpate.",

	-- Step 38: Dalaran
	-- {area:279} Dalaran · {zone:1421} Silverpine Forest · {npc:269127} Image of Archmage Modera
	["South-west to the Kirin Tor camp on the lake shore west of {area:279}, just over the border into {zone:1421}: the {npc:269127} stands there. Archmage Ansirem stands south-east of it, by the dome."] = "Al suroeste hasta el campamento del Kirin Tor en la orilla del lago al oeste de {area:279}, justo al cruzar la frontera de {zone:1421}: ahí está {npc:269127}. El archimago Ansirem está al sureste, junto a la cúpula.",
	-- {npc:2542} Catelyn the Blade · {area:35} Booty Bay
	["For {npc:2542} in {area:35}: keep it"] = "Para {npc:2542} en {area:35}: guárdalo",

	-- Step 39: Image of Archmage Modera
	-- {npc:269127} Image of Archmage Modera · {quest:92458} Heart of Disruption · {item:277507} Dalaran Sewer Key
	["For your City of Dalaran run, next: the {npc:269127} wants the arcane remnants in the city thinned out and a mote from the heart of the disruption. {quest:92458} brings the {item:277507}, which opens the grate."] = "Para tu recorrido por Ciudad de Dalaran, lo siguiente: la {npc:269127} quiere que diezmes los restos arcanos de la ciudad y una mota del corazón de la perturbación. {quest:92458} trae {item:277507}, que abre la reja.",

	-- Step 40: City of Dalaran
	["City of Dalaran"] = "Ciudad de Dalaran",
	-- {quest:92457} Starving Arcane · {item:251961} Arcane Mote · {quest:92458} Heart of Disruption
	-- plural, as words: Seeking Remnants = {npc:247003} Seeking Remnant · Saturated Remnants = {npc:247001} Saturated Remnant
	["The City of Dalaran is a dungeon for a group of five at about level 28 to 33: at your level it goes quickly. Its way in is the sewer grate in the city's western wall, by the lake, 30 yards from Modera's camp.\nInside: the Seeking Remnants, Saturated Remnants and Mana Echoes are Modera's {quest:92457}; the {item:251961} for {quest:92458} drops inside too."] = "Ciudad de Dalaran es una mazmorra para un grupo de cinco de nivel 28 a 33 más o menos: a tu nivel se hace rápido. Su entrada es la reja de la alcantarilla en el muro oeste de la ciudad, junto al lago, a 30 m del campamento de Modera.\nAdentro: los restos buscadores, los restos saturados y los ecos de maná son para {quest:92457} de Modera; {item:251961} para {quest:92458} también cae adentro.",
	-- {quest:92457} Starving Arcane
	["{quest:92457}: the remnants and echoes, inside"] = "{quest:92457}: los restos y ecos, adentro",
	-- {quest:92458} Heart of Disruption · {item:251961} Arcane Mote
	["{quest:92458}: the {item:251961}, inside"] = "{quest:92458}: {item:251961}, adentro",

	-- Step 41: Image of Archmage Modera
	["Back out of the grate to Modera's camp on the lake shore."] = "Sal por la reja y regresa al campamento de Modera en la orilla del lago.",

	-- Step 44: Southshore: Alterac hand-in
	-- {area:271} Southshore
	["{area:271}: Alterac hand-in"] = "",
	-- {npc:1440} Milton Sheaf · {zone:1453} Stormwind
	["For {npc:1440} in {zone:1453}: keep it"] = "Para {npc:1440} en {zone:1453}: guárdalo",

	-- Step 45: Bartolo Ginsetti
	-- {npc:2438} Bartolo Ginsetti · {npc:2381} Micha Yance · {item:2321} Fine Thread
	["{npc:2438} stands between the flight master and the inn; {npc:2381} beside him sells {item:2321} if you have none."] = "{npc:2438} está entre el maestro de vuelo y la posada; {npc:2381}, a su lado, vende {item:2321} si no tienes.",
	-- {item:2321} Fine Thread · {npc:2381} Micha Yance
	["{item:2321}, from {npc:2381}"] = "{item:2321}, de {npc:2381}",

	-- Step 46: Arathi Highlands
	-- {area:271} Southshore · {area:1057} Thoradin's Wall · {zone:1417} Arathi Highlands · {area:320} Refuge Pointe
	["Follow the road east from {area:271} over {area:1057} into the {zone:1417} to {area:320}."] = "",

	-- Step 47: Refuge Pointe
	-- {area:1057} Thoradin's Wall · {area:320} Refuge Pointe
	["From {area:1057}, follow the road east to {area:320}."] = "",
	-- {npc:2700} Captain Nials · {npc:1075} Rhag Garmason · {zone:1437} Wetlands
	["{npc:2700}: {npc:1075}'s plea, from the {zone:1437}"] = "{npc:2700}: la súplica de {npc:1075}, de {zone:1437}",
	-- {npc:2700} Captain Nials · {quest:95315} The Riverglades Report · {npc:257558} Demar Brant · {zone:2548} Riverglades
	["{npc:2700}: {quest:95315}, for {npc:257558} in {zone:2548} (keep it)"] = "",

	-- Step 48: Northfold Manor
	-- {area:320} Refuge Pointe
	["The Syndicate hold the farm north-west of {area:320}.\nCareful: Syndicate Highwaymen are level 30-31 and can cast Sneak while out of combat, so they are often stealthed and hard to spot."] = "La Hermandad ocupa la granja al noroeste de {area:320}.\nCuidado: Los salteadores de la Hermandad son de nivel 30-31 y pueden usar Sigilo fuera de combate, así que suelen estar ocultos y cuesta verlos.",

	-- Step 49: Hay Weevil
	-- {quest:681} Northfold Manor · {npc:217412} Amaryllis Webb · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	-- plural, as words: Hay Weevils = {npc:217589} Hay Weevil
	["Hay Weevils crawl about the north end of {quest:681}'s farm: open {npc:217412}'s {item:213565} and use its {item:213562} on one. Don't kill it."] = "Los gorgojos del heno ({npc:217589}) se arrastran por el extremo norte de la granja de {quest:681}: abre {item:213565} de {npc:217412} y usa su {item:213562} en uno. No lo mates.",
	-- {item:213562} Bug Catching Net · {npc:217589} Hay Weevil · {item:213568} Hay Weevil Specimen
	["{item:213562}, on a {npc:217589}: the {item:213568}"] = "{item:213562}, en un {npc:217589}: {item:213568}",

	-- Step 50: Shards of Myzrael
	-- {quest:681} Northfold Manor · {area:333} Circle of East Binding · {area:314} Go'Shek Farm
	["East from {quest:681} across the north of the Highlands; the shards glitter on the hill by the {area:333}, north of {area:314}."] = "Al este desde {quest:681}, por el norte de las Tierras Altas; los fragmentos brillan en la colina junto a {area:333}, al norte de {area:314}.",
	["Only if Gluggle gave you the pendant in Stranglethorn"] = "Solo si Gluggle te dio el colgante en Tuercespina",

	-- Step 51: Drywhisker Gorge: kill these as you meet them
	-- {area:318} Drywhisker Gorge
	["{area:318}: kill these as you meet them"] = "{area:318}: mata a estos según te los encuentres",
	-- {area:321} Hammerfall · {skill:186} Mining
	-- plural, as words: Lesser Bloodstone Deposits = {object:2653} Lesser Bloodstone Deposit
	["The Drywhisker kobolds dig in the gorge east of {area:321} (Horde); skirt the town to the north. They drop the Motes of Myzrael, not Krazek's ore. Lesser Bloodstone Deposits need {skill:186} 75: mine four ore, buy them at the Auction House, or ask a miner friend. The ore goal is optional; continue with Myzrael if you cannot get it. Careful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them."] = "Los kóbolds Mostacho Seco excavan en el desfiladero al este de {area:321} (Horda); rodea el pueblo por el norte. Sueltan las Motas de Myzrael, no el mineral de Krazek. Los depósitos de sangrita inferior requieren {skill:186} 75: extrae cuatro de mineral, cómpralos en la casa de subastas o pídeselos a un amigo minero. El objetivo del mineral es opcional; sigue con Myzrael si no puedes conseguirlo. Cuidado: todos los tipos de kóbold huyen en busca de ayuda cuando tienen poca salud (los kóbolds al 30%, los peritos y los cavadores al 15%), lo que puede atraer a más.",
	-- {item:4435} Mote of Myzrael · {npc:2572} Drywhisker Kobold · {npc:2573} Drywhisker Surveyor · {npc:2574} Drywhisker Digger
	["{item:4435} from {npc:2572}, {npc:2573} and {npc:2574}, by this stop"] = "{item:4435} de {npc:2572}, {npc:2573} y {npc:2574}, junto a esta parada",

	-- Step 52: Iridescent Shards
	-- {area:318} Drywhisker Gorge
	["The shards lie at the far end of {area:318}."] = "Los fragmentos están al fondo de {area:318}.",
	["Below ground"] = "Bajo tierra",
	-- {quest:651} Stones of Binding
	["{quest:651}: three elemental keys across the Highlands"] = "",

	-- Step 53: Witherbark Village
	-- {area:318} Drywhisker Gorge · {area:314} Go'Shek Farm · {area:317} Witherbark Village · {item:5040} Shadow Hunter Knife · {npc:2605} Zalas Witherbark
	-- plural, as words: Witherbark Goliaths = {npc:218032} Witherbark Goliath
	["South from {area:318}, past {area:314}, into the northern huts of {area:317} first for the Axe Throwers and Witch Doctors (32-34, high tusk and pouch drop rates), then south into the cave for the {item:5040}. Careful: Witherbark Goliaths (35, elite) and {npc:2605} (40, rare) walk the southern end: pull Shadow Hunters out one at a time."] = "",
	-- {item:4503} Witherbark Tusk
	["{item:4503}, from the northern village"] = "",
	-- {item:5040} Shadow Hunter Knife
	["{item:5040}; below ground"] = "{item:5040}; bajo tierra",

	-- Step 54: Quae
	-- {npc:2712} Quae · {npc:2713} Kinelory · {area:314} Go'Shek Farm
	["North-west out of the Witherbark valley; {npc:2712} and {npc:2713} camp in the hills just north of {area:314}."] = "Al noroeste, saliendo del valle Secacorteza; {npc:2712} y {npc:2713} acampan en las colinas justo al norte de {area:314}.",

	-- Step 55: Forsaken Courier
	-- {area:314} Go'Shek Farm
	["The courier walks the road from {area:314} west across the Highlands, as far as about 24,45, and back, with two guards: the arrow follows the road west until you meet him. Pull them off the road."] = "El mensajero recorre el camino desde {area:314} hacia el oeste a través de las Tierras Altas, hasta aproximadamente 24,45, y de regreso, con dos guardias: la flecha sigue el camino al oeste hasta que lo encuentres. Atráelos fuera del camino.",

	-- Step 56: Circle of Outer Binding
	-- plural, as words: Thundering Exiles = {npc:2762} Thundering Exile
	["Pull the Thundering Exiles (38-39) one at a time away from the center stone before clicking it."] = "",

	-- Step 57: Quae and Kinelory
	-- {npc:2712} Quae · {npc:2713} Kinelory
	["{npc:2712} and {npc:2713}"] = "{npc:2712} y {npc:2713}",

	-- Step 58: Kinelory's errand
	-- {npc:2713} Kinelory
	["{npc:2713}'s errand"] = "El encargo de {npc:2713}",
	-- {npc:2713} Kinelory · {area:314} Go'Shek Farm
	["Stay with {npc:2713} while she sneaks into {area:314} and back; Horde orcs jump you on the way.\nCareful: Orcs that drop to low health run away. {npc:2713} follows them and can pull more mobs, so kill or slow runners fast."] = "Quédate con {npc:2713} mientras se infiltra en {area:314} y vuelve; los orcos de la Horda te asaltan por el camino.\nCuidado: Los orcos que quedan con poca salud huyen. {npc:2713} los sigue y puede atraer más enemigos, así que mata o ralentiza rápido a los que huyen.",

	-- Step 59: Quae
	-- {npc:2711} Phin Odelic · {area:271} Southshore
	["For {npc:2711} in {area:271}"] = "Para {npc:2711} en {area:271}",

	-- Step 60: Stones of Binding
	-- {npc:2712} Quae · {object:2691} Stone of East Binding · {area:314} Go'Shek Farm
	-- plural, as words: Cresting Exiles = {npc:2761} Cresting Exile
	["From {npc:2712}'s camp, a short way north-east to the {object:2691}, by the shards' hill north of {area:314}. Clear the Cresting Exiles (38-39) around the center stone one at a time before clicking it."] = "",

	-- Step 61: Refuge Pointe
	-- {area:320} Refuge Pointe
	["West along the road to {area:320}."] = "Al oeste por el camino hasta {area:320}.",
	-- {npc:2789} Skuerto · {npc:2793} Kor'gresh Coldrage · {object:2689} Stone of West Binding
	["{npc:2789}: {npc:2793}'s cave, west past the {object:2689}"] = "{npc:2789}: la cueva de {npc:2793}, al oeste pasando {object:2689}",

	-- Step 62: Circle of West Binding
	-- {object:2689} Stone of West Binding · {object:2702} Stone of Inner Binding · {area:320} Refuge Pointe
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile
	["Clear the Burning Exiles (38-39) around the {object:2689} one at a time, then hand all three keys in at the {object:2702} west of {area:320}."] = "",

	-- Step 63: Kor'gresh Coldrage
	-- {npc:2793} Kor'gresh Coldrage
	-- was: ["South-east through the hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley.\nCareful: {npc:2793} is level 39, a caster, one or two over you here: clear the cave mouth first, then pull him alone at full health."] = "Al sureste por las colinas: {npc:2793}, un ogro mago, ocupa la cueva en el extremo sur del valle Secacorteza.\nCuidado: {npc:2793} es de nivel 39, lanzador de hechizos, uno o dos por encima de ti aquí: despeja primero la entrada de la cueva y luego atráelo solo con la salud completa."
	["South-east through the hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley.\nCareful: {npc:2793} is level 39, a caster: clear the cave mouth first, then pull him alone at full health."] = "",
	-- {item:4525} Trelane's Wand of Invocation
	["{item:4525}; below ground"] = "{item:4525}; bajo tierra",

	-- Step 64: Foggy MacKreel
	-- {npc:2793} Kor'gresh Coldrage · {area:880} Thandol Span · {npc:2696} Foggy MacKreel · {spell:783} Travel Form · {spell:5118} Aspect of the Cheetah · {spell:519} Ghost Wolf · {item:2459} Swiftness Potion · {quest:647} MacKreel's Moonshine · {npc:2705} Brewmeister Bilger · {area:271} Southshore · {area:320} Refuge Pointe · {npc:2789} Skuerto
	["South-west from {npc:2793}'s cave to the {area:880}: {npc:2696} stands on a broken section of the bridge. The jump down to him from its north end needs a speed boost: Sprint, {spell:783}, {spell:5118}, {spell:519}, or a {item:2459} for any class. Without one, skip this step: a missed jump costs 5 to 10 minutes. {quest:647} must reach {npc:2705} in {area:271} within 15 minutes: go straight back to {area:320}, hand {npc:2793}'s wand to {npc:2789} on the way to the flight master, and fly to {area:271}."] = "",

	-- Step 66: Fly to Southshore
	-- {area:320} Refuge Pointe
	["{area:320} flight master"] = "Maestro de vuelo de {area:320}",

	-- Step 67: Southshore
	-- {area:271} Southshore · {npc:2711} Phin Odelic
	["Off the flight, straight to the {area:271} inn for Bilger, then {npc:2711} outside."] = "",
	-- {npc:2705} Brewmeister Bilger
	["{npc:2705}, below ground"] = "{npc:2705}, bajo tierra",

	-- Step 69: Ironforge
	-- {npc:1356} Prospector Stormpike · {quest:525} Further Mysteries · {npc:2276} Magistrate Henry Maleb · {area:271} Southshore
	["{npc:1356}: {quest:525}, for {npc:2276} in {area:271} (40-50/02-badlands, keep it)"] = "",
	-- {npc:1356} Prospector Stormpike · {npc:1344} Prospector Ironband · {zone:1432} Loch Modan
	["{npc:1356}: for {npc:1344} in {zone:1432} (30-40/06-badlands)"] = "",

	-- Step 70: Grand Mason Marblesten
	-- {npc:2790} Grand Mason Marblesten · {object:32362} Mystic Ward (no name in this language: may be words)
	["{npc:2790} stands in the Commons, near the {object:32362} entrance."] = "",
	-- {npc:2784} King Magni Bronzebeard · {object:171709} High Seat
	["For {npc:2784}, next door in the {object:171709}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A group stop: two level 40 water elementals ambush {npc:2768}'s escort, and the Daggerspine naga in the reef are 38-40, with Sorceresses among them. Grouping up is encouraged, look for people to do it with. Skip it if you are alone.\nSouth along the west coast to the goblins' cove; Lolo keeps watch on the rocks above it."] = "Parada de Grupo: dos elementales de agua de nivel 40 emboscan la escolta de {npc:2768}, y los naga Dorsodaga del arrecife son de nivel 38-40, con Hechiceras entre ellos. Se recomienda formar Grupo, busca gente con quien hacerlo. Omítelo si estás solo.\nAl sur por la costa oeste hasta la cala de los goblins; Lolo vigila desde las rocas de arriba.",
	-- ["A {npc:2434} lurks stealthed on the edge of {area:271}, and few players find him. If you spot him, kill him and read the contract he carries: {npc:2276} takes it. Don't wait for him: the rest of this step doesn't need him."] = "Un {npc:2434} acecha en sigilo en las afueras de {area:271}, y pocos jugadores lo encuentran. Si lo ves, mátalo y lee el contrato que lleva: se lo queda {npc:2276}. No lo esperes: el resto de este paso no lo necesita.",
	-- ["A {npc:2434} lurks unseen on the edge of {area:271}; kill him and read the contract he carries."] = "Un {npc:2434} acecha sin ser visto en las afueras de {area:271}; mátalo y lee el contrato que lleva.",
	-- ["Careful: Syndicate Spies and Assassins can be stealthed. Assassins also poison you.\nCareful: About three stealthed Syndicate mobs are inside {npc:2320}'s house. {npc:2320} does not join when they are pulled, and a ranged attack through the doorway brings him out by himself."] = "Cuidado: Los espías y asesinos del Sindicato pueden estar en sigilo. Los asesinos además te envenenan.\nCuidado: Hay unos tres enemigos del Sindicato en sigilo dentro de la casa de {npc:2320}. {npc:2320} no se suma cuando los atraes, y un ataque a distancia por la puerta lo hace salir solo.",
	-- ["Each key lies at one of the Highlands' standing-stone circles: east of the shards, near {area:320} and in the west. The {object:2702} stands west of {area:320}."] = "Cada llave está en uno de los círculos de piedras de las Tierras Altas: al este de los fragmentos, cerca de {area:320} y en el oeste. {object:2702} está al oeste de {area:320}.",
	-- ["Each key lies at one of the Highlands' standing-stone circles: east of the shards, near {area:320} and in the west. The {object:2702} stands west of {area:320}.\nCareful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East."] = "Cada llave está en uno de los círculos de piedras de las Tierras Altas: al este de los fragmentos, cerca de {area:320} y en el oeste. {object:2702} está al oeste de {area:320}.\nCuidado: Cada piedra central está vigilada por unos tres elementales de nivel 39 más o menos que atacan juntos si haces clic en la piedra sin despejarlos: exiliados ardientes en el Oeste, exiliados tronadores en el Exterior, exiliados acuosos en el Este.",
	-- ["East along the road to the {area:76}. {npc:256028} mobs drop the crystals. {quest:1392} walks a long path through the ruins: if you meet him, kill him, his cudgel starts a quest for {npc:1776}. Don't wait for him."] = "Al este por el camino hasta {area:76}. Los enemigos {npc:256028} sueltan los cristales. {quest:1392} recorre un largo camino por las ruinas: si te lo encuentras, mátalo; su garrote inicia una misión para {npc:1776}. No lo esperes.",
	-- ["East along the road to the {area:76}. {npc:256028} mobs drop the crystals; Noboru walks the ruins and drops his cudgel."] = "Al este por el camino hasta {area:76}. Los enemigos {npc:256028} sueltan los cristales; Noboru recorre las ruinas y suelta su garrote.",
	-- ["East from {area:327} through the southern hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley."] = "Al este desde {area:327} por las colinas del sur: {npc:2793}, un ogro mago, ocupa la cueva del extremo sur del valle Secacorteza.",
	-- ["Ebenezer Rustlocke"] = "Ebenezer Herrumbra",
	-- ["Escort the professor to the beach north of the cove and guard him while he works; naga attack in waves."] = "Escolta al profesor hasta la playa al norte de la cala y protégelo mientras trabaja; los naga atacan en oleadas.",
	-- ["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "Escolta al profesor colina arriba hasta la cueva sobre la cala y protégelo mientras trabaja. Dos elementales de agua de nivel 40 lo emboscan ahí, y son inmunes a la escarcha. Retenlos en la entrada de la cueva, lejos de él: si la pelea es dentro de la cueva, él se une en lugar de trabajar y siguen llegando más elementales.",
	-- ["Fly to {area:144}"] = "Vuela a {area:144}",
	-- ["Follow the road east out of {area:287} over {area:1057} to {area:320}."] = "Sigue el camino al este, saliendo de {area:287}, por {area:1057} hasta {area:320}.",
	-- ["Follow the road north out of {area:271} into the mountains. Mountain lions roam the slopes; the Syndicate in {area:280} wear the signet rings, and {npc:2306} walks the manor grounds on the north side of town."] = "Sigue el camino al norte, saliendo de {area:271}, hacia las montañas. Los leones de montaña rondan las laderas; la Hermandad de {area:280} lleva los anillos de sello, y {npc:2306} recorre los terrenos de la mansión al norte del pueblo.",
	-- ["Follow the road north out of {area:271} into the mountains. Mountain lions roam the slopes; the Syndicate in {area:280} wear the signet rings. {npc:2306} (40) turns up in one spot at a time: the cellar of {area:280}'s inn, or one of the Syndicate tent camps in the uplands north and north-west of the village."] = "Sigue el camino al norte, saliendo de {area:271}, hacia las montañas. Los leones de montaña rondan las laderas; la Hermandad de {area:280} lleva los anillos de sello. {npc:2306} (40) aparece en un solo lugar a la vez: el sótano de la posada de {area:280}, o uno de los campamentos de tiendas de la Hermandad en las tierras altas al norte y noroeste del pueblo.",
	-- ["Follow the road north to the draenei of the {area:657}."] = "Sigue el camino al norte hasta los draenei de {area:657}.",
	-- ["Follow the road south over the bridge to {area:205} at the {zone:1437} end, where {npc:1075} waits."] = "Sigue el camino al sur por el puente hasta {area:205}, en el extremo de {zone:1437}, donde espera {npc:1075}.",
	-- ["For characters of 35 to 37. {area:327}, where the naga and the professor's water elementals are 38-40, is a group stop: skip it if you are alone."] = "Para personajes de nivel 35 a 37. {area:327}, donde los naga y los elementales de agua del profesor son de nivel 38-40, es una parada en grupo: omítela si vas solo.",
	-- ["For characters of 36 to 38, but {area:327} and the Alterac Syndicate quests are level 40: on purpose, for their experience. {npc:2768}'s two water elementals (40) are immune to frost, and {npc:2306} (40) waits among his Syndicate: pull them one at a time."] = "Para personajes de 36 a 38, pero {area:327} y las misiones del Sindicato de Alterac son de nivel 40: a propósito, por su experiencia. Los dos elementales de agua (40) de {npc:2768} son inmunes a la escarcha, y {npc:2306} (40) espera entre su Sindicato: atráelos de a uno.",
	-- ["For characters of 36 to 38. {area:327}, where the naga and the professor's water elementals are 38-40, is a group stop: skip it if you are alone."] = "Para personajes de nivel 36 a 38. {area:327}, donde los naga y los elementales de agua del profesor son de nivel 38-40, es una parada en grupo: omítela si vas solo.",
	-- ["For {npc:2487} in {area:35}: keep it"] = "Para {npc:2487} en {area:35}: guárdalo",
	-- ["From the Syndicate camp, follow the road east over {area:1057} to {area:320}."] = "Desde el campamento de la Hermandad, sigue el camino al este por {area:1057} hasta {area:320}.",
	-- ["From {area:42} follow the road east through {zone:1430} into the {zone:1435}; Biggs guards the road junction just inside it. {npc:217412} stands a short way north of him."] = "Desde {area:42} sigue el camino al este por {zone:1430} hasta {zone:1435}; Biggs vigila el cruce de caminos justo al entrar. {npc:217412} está un poco al norte de él.",
	-- ["From {npc:2712}'s camp, a short way north-east to the {object:2691}, by the shards' hill north of {area:314}. The {object:2702}, where the three keys go, stands west of {area:320}.\nCareful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East."] = "Desde el campamento de {npc:2712}, un corto trecho al noreste hasta {object:2691}, junto a la colina de los fragmentos al norte de {area:314}. {object:2702}, donde van las tres llaves, está al oeste de {area:320}.\nCuidado: Cada piedra central está vigilada por unos tres elementales de nivel 39 más o menos que atacan juntos si haces clic en la piedra sin despejarlos: Exiliados ardientes en el Oeste, Exiliados tronadores en el Exterior, Éxilus coronadores en el Este.",
	-- ["From {zone:1455} take the tunnel east through {zone:1426} into {area:38} and follow the road to {area:144}."] = "Desde {zone:1455} toma el túnel al este por {zone:1426} hasta {area:38} y sigue el camino hasta {area:144}.",
	-- ["From {zone:1455} take the tunnel east through {zone:1426} into {zone:1432} and follow the road to {area:144}."] = "Desde {zone:1455} toma el túnel al este por {zone:1426} hasta {zone:1432} y sigue el camino hasta {area:144}.",
	-- ["Gyll, {area:35}"] = "Gyll, {area:35}",
	-- ["Hay Weevils crawl about the north end of {quest:681}'s farm: catch one with the tool from {npc:217412}'s {item:213565}."] = "Los gorgojos del heno andan por el extremo norte de la granja de {quest:681}: atrapa uno con la herramienta de {item:213565} de {npc:217412}.",
	-- ["Head back south from the eastern circle; {npc:2712} and {npc:2713} camp in the hills just north of {area:314}."] = "Vuelve al sur desde el círculo oriental; {npc:2712} y {npc:2713} acampan en las colinas justo al norte de {area:314}.",
	-- ["Head north past {area:314}; the shards glitter on the hill by the {area:333}."] = "Ve al norte pasando {area:314}; los fragmentos brillan en la colina junto a {area:333}.",
	-- ["His next errand goes to {zone:1457}, off this route: leave it."] = "Su siguiente encargo va a {zone:1457}, fuera de esta ruta: déjalo.",
	-- ["Inside"] = "Adentro",
	-- ["Leave the {zone:2548} for about level 41: its Western Front has elite patrols. After Stranglethorn, the {zone:2548} guide takes you from {zone:1455} to {area:69}, then through {area:2417}."] = "Deja {zone:2548} para el nivel 41 más o menos: su Frente Occidental tiene patrullas élite. Después de Tuercespina, la guía de {zone:2548} te lleva de {zone:1455} a {area:69}, y luego por {area:2417}.",
	-- ["North out of {area:271} to the Syndicate camp on the Alterac border, west of {area:272} (Horde): its Footpads and Thieves are the Syndicate Maleb wants, and the documents lie in the camp. Then back to the road and east to Arathi.\nCareful: a few Syndicate Wizards (34-35) stand among the tents and cast from range: pull them one at a time."] = "Al norte, saliendo de {area:271}, hasta el campamento de la Hermandad en la frontera de Alterac, al oeste de {area:272} (Horda): sus Salteadores y Ladrones son la Hermandad que busca Maleb, y los documentos están en el campamento. Luego vuelve al camino y ve al este hacia Arathi.\nCuidado: unos cuantos Zahoríes de la Hermandad (34-35) están entre las tiendas y lanzan hechizos a distancia: atráelos de uno en uno.",
	-- ["Off the flight, straight to the {area:271} inn."] = "Al bajar del vuelo, directo a la posada de {area:271}.",
	-- ["Off the flight, straight to the {area:271} inn. Then {npc:2276} and {npc:2277}, in the town hall, take the Syndicate camp's quests and send you north to {area:280}."] = "Al bajar del vuelo, ve directo a la Posada de {area:271}. Luego {npc:2276} y {npc:2277}, en el ayuntamiento, te dan las Misiones del campamento de la Hermandad y te envían al norte a {area:280}.",
	-- ["Phizzlethorpe"] = "Fiseltor",
	-- ["Ride back north-east past {area:320}; {npc:2712} and {npc:2713} camp in the hills north of {area:314}."] = "Cabalga de vuelta al noreste pasando {area:320}; {npc:2712} y {npc:2713} acampan en las colinas al norte de {area:314}.",
	-- ["Shaman training"] = "Entrenamiento de chamán",
	-- ["South along the west coast to the goblins' cove; Lolo keeps watch on the rocks above it."] = "Al sur por la costa oeste hasta la cala de los goblins; Lolo vigila desde las rocas de arriba.",
	-- ["South from the {object:2691}, past {area:314}, to {area:317} in the hills: the Witch Doctors stand among the huts and the Shadow Hunters guard the far end of the valley. Every troll can drop a tusk."] = "Al sur desde {object:2691}, pasando {area:314}, hasta {area:317} en las colinas: los Médicos brujos están entre las chozas y los Cazadores de las Sombras vigilan el fondo del valle. Cualquier trol puede soltar un colmillo.",
	-- ["South from {area:318}, past {area:314}, through {area:317} to the far end of the valley: the Shadow Hunters there drop the knife, and the trolls packed around them give most of the tusks. Then the Witch Doctors among the huts for the pouches, on the way back out towards {npc:2712}. Careful: Witherbark Goliaths (35, elite) walk the far end with the Shadow Hunters: pull the Hunters out to you one at a time, away from the Goliaths."] = "Al sur desde {area:318}, pasando {area:314}, a través de {area:317} hasta el fondo del valle: los cazadores de las sombras de allí sueltan el cuchillo, y los trols apiñados a su alrededor dan la mayoría de los colmillos. Luego los médicos brujos entre las chozas para las bolsas, de vuelta hacia {npc:2712}. Cuidado: los goliats Secacorteza ({npc:218032}, 35, élite) recorren el fondo con los cazadores de las sombras: atrae a los cazadores hacia ti de uno en uno, lejos de los goliats.",
	-- ["South from {area:318}, past {area:314}, to {area:317} in the hills: the Witch Doctors stand among the huts and the Shadow Hunters guard the far end of the valley. Every troll can drop a tusk."] = "Al sur desde {area:318}, pasando {area:314}, hasta {area:317} en las colinas: los Médicos brujos están entre las chozas y los Cazadores de las Sombras vigilan el fondo del valle. Cualquier trol puede soltar un colmillo.",
	-- ["South from {area:318}, past {area:314}, to {area:317} in the hills: the Witch Doctors stand among the huts and the Shadow Hunters guard the far end of the valley. Every troll can drop a tusk. Careful: Witherbark Goliaths (35, elite) walk the far end with the Shadow Hunters: pull the Hunters out to you one at a time, away from the Goliaths."] = "Al sur de {area:318}, pasando {area:314}, hasta {area:317} en las colinas: los médicos brujos están entre las chozas y los cazadores de las sombras vigilan el fondo del valle. Cualquier trol puede soltar un colmillo. Cuidado: los Witherbark Goliaths (35, élite) recorren el fondo con los cazadores de las sombras: atrae a los cazadores hacia ti de uno en uno, lejos de los Goliaths.",
	-- ["South from {area:42} to the {area:121}, on the way to {zone:1430}: the mound of dirt by the Nightbane worgen (29-31) holds the evidence {npc:661} wants."] = "Al sur de {area:42} hasta {area:121}, de camino a {zone:1430}: el montículo de tierra junto a los huargos Nightbane (29-31) guarda las pruebas que quiere {npc:661}.",
	-- ["South-east along the loch to the dig site."] = "Al sureste por la orilla del lago hasta la excavación.",
	-- ["South-east through the hills: {npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley.\nCareful: {npc:2793} is level 39, a caster, one or two over you here: clear the cave mouth first, then pull him alone at full health."] = "Al sureste por las colinas: {npc:2793}, un ogro mago, ocupa la cueva en el extremo sur del valle Secacorteza.\nCuidado: {npc:2793} es de nivel 39, lanzador de hechizos, uno o dos por encima de ti aquí: despeja primero la entrada de la cueva y luego atráelo solo con la salud completa.",
	-- ["South-west from {npc:2793}'s cave to the {area:880}: {npc:2696} stands on a broken section of the bridge; jump down to him from its north end. {quest:647} must reach {npc:2705} in {area:271} within 15 minutes: go straight back to {area:320} and fly to {area:271}."] = "Al suroeste desde la cueva de {npc:2793} hasta {area:880}: {npc:2696} está en un tramo roto del puente; salta hasta él desde su extremo norte. {quest:647} tiene que llegar a {npc:2705} en {area:271} en 15 minutos: vuelve directo a {area:320} y vuela a {area:271}.",
	-- ["South-west to the Kirin Tor camp on the lake shore west of {area:279}, just over the border into {area:130}: the {npc:269127} stands there. Archmage Ansirem stands south-east of it, by the dome."] = "Al suroeste hasta el campamento del Kirin Tor en la orilla del lago al oeste de {area:279}, justo al cruzar la frontera de {area:130}: ahí está {npc:269127}. El archimago Ansirem está al sureste, junto a la cúpula.",
	-- ["Stay with {npc:2713} while she sneaks into {area:314} and back; Horde orcs jump you on the way."] = "Quédate con {npc:2713} mientras se infiltra en {area:314} y regresa; los orcos de la Horda te atacan en el camino.",
	-- ["Subdue the succubus"] = "Somete a la súcubo",
	-- ["The Crushridge ogres hold the hills north of {area:280}. Farther north, a worn wooden chest holds the {item:3706}; {npc:2320} of the {quest:537} stands right by it."] = "Los ogros Aplastacresta ocupan las colinas al norte de {area:280}. Más al norte, un cofre de madera gastado guarda el {item:3706}; {npc:2320}, de {quest:537}, está justo a su lado.",
	-- ["The Crushridge ogres hold the hills north of {area:280}. Farther north, a worn wooden chest holds the {item:3706}; {npc:2320} of the {quest:537} stands right by it.\nThe Crushridge Maulers, Mages, Enforcers and Warmongers (36-39) are elite; the Crushridge Ogres and Brutes (34-35) are not and drop the knucklebones too: pull one at a time, or group up."] = "Los ogros Aplastacresta ocupan las colinas al norte de {area:280}. Más al norte, un cofre de madera gastado tiene {item:3706}; {npc:2320}, del {quest:537}, está justo a su lado.\nLos machacadores, magos, déspotas y belicistas Aplastacresta (36-39) son élite; los ogros y brutos Aplastacresta (34-35) no, y también sueltan los nudillos: atráelos de a uno, o agrúpate.",
	-- ["The Drywhisker kobolds dig in the gorge east of {area:321} (Horde); skirt the town to the north. They drop both the motes and Krazek's ore."] = "Los kóbolds Mostacho Seco cavan en el cañón al este de {area:321} (Horda); rodea el pueblo por el norte. Sueltan tanto las motas como el mineral de Krazek.",
	-- ["The Syndicate hold the farm north-west of {area:320}. A {npc:217589} crawls about the farm: catch one with {npc:217412}'s Entomology Starter Kit, then tick it off."] = "La Hermandad ocupa la granja al noroeste de {area:320}. Un {npc:217589} se arrastra por la granja: atrapa uno con el kit de entomología de {npc:217412} y luego márcalo.",
	-- ["The Witherbark trolls live in the hills south of {area:314}; Witch Doctors stand in the village, Shadow Hunters guard the far end of the valley."] = "Los trols Secacorteza viven en las colinas al sur de {area:314}; los Médicos brujos están en la aldea, y los Cazadores de las Sombras vigilan el fondo del valle.",
	-- ["The courier walks the road west of {area:314} with two guards; pull them off the road."] = "El mensajero recorre el camino al oeste de {area:314} con dos guardias; atráelos fuera del camino.",
	-- ["The tomes lie in the ruined keep west of {area:280}; Argus Shadow Mages hold the ruins."] = "Los tomos están en el castillo en ruinas al oeste de {area:280}; los Magos oscuros Argus ({npc:2318}) ocupan las ruinas.",
	-- ["The two wrecks lie in the bay west of the cove. The charts and logs are inside them; the gems lie on the sea floor around them. Daggerspine naga swim the whole bay."] = "Los dos naufragios están en la bahía al oeste de la cala. Las cartas y los diarios están dentro; las gemas están en el fondo del mar a su alrededor. Los naga Espinadaga nadan por toda la bahía.",
	-- ["The two wrecks lie in the bay west of the cove. The charts and logs are inside them; the gems lie on the sea floor around them. Daggerspine naga swim the whole bay.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "Los dos naufragios están en la bahía al oeste de la cala. Las cartas y los diarios están dentro; las gemas están en el fondo del mar a su alrededor. Los naga Espinadaga nadan por toda la bahía.\nCuidado: las cartas y los diarios están en lo profundo de los naufragios: vigila tu barra de respiración y sube a respirar entre uno y otro; una poción de respiración acuática lo hace fácil.",
	-- ["The wrecked caravan lies off the road near Biggs."] = "La caravana destrozada está fuera del camino, cerca de Biggs.",
	-- ["The wrecks"] = "Los naufragios",
	-- ["To {area:144}"] = "A {area:144}",
	-- ["Walk back onto the span: Ebenezer lies under its Arathi end."] = "Vuelve al puente: Ebenezer yace bajo su extremo de Arathi.",
	-- ["West along the coast to the goblins' cove; Lolo keeps watch on the rocks above it."] = "Al oeste por la costa hasta la cala de los goblins; Lolo vigila desde las rocas de encima.",
	-- ["West along the road to {area:320}, on the way to the {object:2689}."] = "Al oeste por el camino hasta {area:320}, de camino a {object:2689}.",
	-- ["the {object:19030}"] = "el {object:19030}",
	-- ["{area:328}: kill these as you meet them"] = "{area:328}: mata a estos según te los encuentres",
	-- ["{area:35} flight master"] = "Maestro de vuelo de {area:35}",
	-- ["{item:2321} for {npc:2438}'s cloak, from {npc:2381}, if you have none"] = "{item:2321} para la capa de {npc:2438}, de {npc:2381}, si no tienes",
	-- ["{item:3659}: the {object:1760}"] = "{item:3659}: {object:1760}",
	-- ["{item:4492}; underwater"] = "{item:4492}; bajo el agua",
	-- ["{npc:1356}, {object:32356}: for {npc:1344} in {zone:1432}, next"] = "{npc:1356}, {object:32356}: para {npc:1344} en {zone:1432}, lo siguiente",
	-- ["{npc:1356}: for {npc:1344} in {zone:1432}, next"] = "{npc:1356}: para {npc:1344} en {zone:1432}, lo siguiente",
	-- ["{npc:1470}, below ground"] = "{npc:1470}, bajo tierra",
	-- ["{npc:217589}: catch it, for {quest:93176}"] = "{npc:217589}: atrápalo, para {quest:93176}",
	-- ["{npc:2276}, inside, if 30-40/01 didn't take it: the Syndicate camp is on the way to Arathi"] = "{npc:2276}, adentro, si no la aceptaste en 30-40/01: el campamento de la Hermandad está de camino a Arathi",
	-- ["{npc:2277}: the parchment"] = "{npc:2277}: el pergamino",
	-- ["{npc:252085}, in the City of Dalaran"] = "{npc:252085}, en la Ciudad de Dalaran",
	-- ["{npc:2595}, underwater"] = "{npc:2595}, bajo el agua",
	-- ["{npc:2596}, underwater"] = "{npc:2596}, bajo el agua",
	-- ["{npc:2700}: {npc:1075}'s plea, from 01-hillsbrad-foothills"] = "{npc:2700}: la súplica de {npc:1075}, de 01-hillsbrad-foothills",
	-- ["{npc:2789}: {npc:2793}'s cave comes after {area:327}"] = "{npc:2789}: la cueva de {npc:2793} va después de {area:327}",
	-- ["{npc:2793}, an ogre mage, holds the cave at the southern end of the Witherbark valley."] = "{npc:2793}, un mago ogro, ocupa la cueva del extremo sur del valle Secacorteza.",
	-- ["{npc:6122} waits in the {object:2164}'s cellar, in the {object:2101}. Use the {item:6913} at the summoning circle there and defeat the succubus it calls. If you took {quest:65602}, hand him the {item:190309} too, place it at the same circle and defeat the incubus."] = "{npc:6122} espera en el sótano de {object:2164}, en {object:2101}. Usa el {item:6913} en el círculo de invocación de allí y derrota a la súcubo que aparece. Si aceptaste {quest:65602}, dale también la {item:190309}, colócala en el mismo círculo y derrota al íncubo.",
	-- ["{npc:661}, in {area:42}"] = "{npc:661}, en {area:42}",
	-- ["{object:2707}; underwater"] = "{object:2707}; bajo el agua",
	-- ["{object:2708}; underwater"] = "{object:2708}; bajo el agua",
	-- ["{object:2709}; underwater"] = "{object:2709}; bajo el agua",
	-- ["{object:2710}; underwater"] = "{object:2710}; bajo el agua",
	-- ["{quest:651} is a group quest at this level: three Cresting Exiles (38-39) guard the {object:2691} and attack together. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:651} es una Misión de Grupo a este Nivel: tres Éxilus coronadores (38-39) vigilan {object:2691} y atacan juntos. Se recomienda formar Grupo, busca gente con quien hacerla. Omítela si estás solo.",
	-- ["{zone:1435} first, then north to {area:271}, Alterac and Arathi. For characters of 36 to 38. {area:327}, where the naga and the professor's water elementals are 38-40, is a group stop: skip it if you are alone."] = "Primero {zone:1435}, luego al norte a {area:271}, Alterac y Arathi. Para personajes de nivel 36 a 38. {area:327}, donde los naga y los elementales de agua del profesor son de nivel 38-40, es una parada en grupo: omítela si vas solo.",
	-- ["{zone:1453} has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455} and train with {npc:258098}. {npc:1573} in the {object:32372} flies to {area:271} too."] = "{zone:1453} no tiene instructor de chamanes: toma {area:2257} desde {object:28027} hasta {zone:1455} y entrena con {npc:258098}. {npc:1573}, en {object:32372}, también vuela a {area:271}.",
}
