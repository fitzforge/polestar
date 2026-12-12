-- Spanish (Latin America) (esMX): the guide forever/alliance/06-wetlands (forever/alliance/06-wetlands.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Moonglade
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "Lanza {spell:18960}",

	-- Step 2: Trial of the Sea Lion
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["{npc:11802} is upstairs in his building in {area:2361}, and the arrow cannot tell the floors apart."] = "{npc:11802} está en el piso de arriba de su edificio en {area:2361}, y la flecha no distingue los pisos.",
	-- {item:15885} Pendant of the Sea Lion · {area:2362} Shrine of Remulos
	["{item:15885}: join the halves at the {area:2362}"] = "{item:15885}: une las mitades en {area:2362}",

	-- Step 3: Aquatic Form
	-- {quest:5061} Aquatic Form · {npc:11802} Dendrite Starblaze · {npc:11800} Silva Fil'naveth · {area:2361} Nighthaven · {area:702} Rut'theran Village
	["Take {quest:5061} from {npc:11802}, upstairs in his building. Then {npc:11800} in {area:2361} flies Druids straight to {area:702}."] = "Toma {quest:5061} de {npc:11802}, arriba en su edificio. Luego {npc:11800}, en {area:2361}, lleva a los druidas directo a {area:702}.",

	-- Step 5: Mathrengyl Bearwalker
	-- {area:1658} Cenarion Enclave · {area:442} Auberdine · {area:150} Menethil Harbor
	["Take the portal up to the {area:1658}, then fly back to {area:442} for the boat to {area:150}."] = "Toma el portal de subida hasta {area:1658}, luego vuela de vuelta a {area:442} para el barco a {area:150}.",

	-- Step 7: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "Vuela a {area:702}",
	-- {area:442} Auberdine
	["{area:442} flight master"] = "Maestro de vuelo de {area:442}",

	-- Step 8: Into Darnassus
	-- {zone:1457} Darnassus
	["Into {zone:1457}"] = "A {zone:1457}",

	-- Step 11: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "Barco a {area:150}",
	-- {area:442} Auberdine · {area:150} Menethil Harbor
	["Take the boat from {area:442}'s dock to {area:150}."] = "Toma el barco desde el muelle de {area:442} hasta {area:150}.",

	-- Step 12: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "Vuela a {area:150}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Maestro de vuelo de {zone:1453}",

	-- Step 13: First Mate Fitzsimmons
	-- {quest:288} The Third Fleet · {zone:1440} Ashenvale · {npc:1239} First Mate Fitzsimmons · {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{quest:288}, if the {zone:1440} guide's Menethil stop didn't do it: {npc:1239} wants a {item:2594} from {npc:1464}, both in the inn."] = "{quest:288}, si la parada en Menethil de la guía de {zone:1440} no la hizo: {npc:1239} quiere una {item:2594} de {npc:1464}, los dos en la posada.",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}, in the inn"] = "{npc:1239}, en la posada",
	-- {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{item:2594}, from {npc:1464}"] = "{item:2594}, de {npc:1464}",

	-- Step 14: Menethil Harbor
	-- {npc:2104} Captain Stoutfist
	["{npc:2104}, by the keep; on the top floor"] = "{npc:2104}, junto al bastión; en el piso de arriba",
	-- {npc:2104} Captain Stoutfist · {quest:98221} From the Ashes · {area:1036} Angerfang Encampment
	["{npc:2104}: {quest:98221}, the Attack Plans in the {area:1036}"] = "{npc:2104}: {quest:98221}, los planes de ataque en {area:1036}",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier north of the inn"] = "{npc:1242}, en el muelle al norte de la posada",
	-- {npc:2094} James Halloran
	["{npc:2094}, by the docks"] = "{npc:2094}, junto a los muelles",
	-- {npc:270844} Sylessa Duskwhisper · {npc:2094} James Halloran
	["{npc:270844}, upstairs in the building beside {npc:2094} by the docks"] = "",

	-- Step 15: Harlo Barnaby
	-- {npc:2097} Harlo Barnaby · {npc:1071} Longbraid the Grim · {area:205} Dun Modr
	["{npc:2097}, by the north gate: {npc:1071} takes it at {area:205}, at the north end of this visit's east loop"] = "{npc:2097}, junto a la puerta norte: la recibe {npc:1071} en {area:205}, en el extremo norte del circuito este de esta visita",

	-- Step 16: Glorin Steelbrow
	-- {quest:270} The Doomed Fleet · {npc:1212} Bishop Farthing · {zone:1453} Stormwind · {npc:1217} Glorin Steelbrow · {area:2104} Deepwater Tavern · {quest:321} Lightforge Iron · {item:279915} Nord'el
	["{quest:270}, from {npc:1212} in {zone:1453}: {npc:1217} stands in the {area:2104}, south of the keep. His {quest:321} lies in the wreck just south of town, by {item:279915}."] = "{quest:270}, de {npc:1212} en {zone:1453}: {npc:1217} está en {area:2104}, al sur del bastión. Su {quest:321} está en el naufragio justo al sur del pueblo, junto a {item:279915}.",
	["Inside"] = "Adentro",

	-- Step 17: Glorin Steelbrow
	-- {quest:270} The Doomed Fleet · {npc:1217} Glorin Steelbrow · {quest:321} Lightforge Iron · {area:2104} Deepwater Tavern
	["{quest:270} is already with {npc:1217}: take {quest:321} from him in the {area:2104}, south of the keep."] = "{quest:270} ya está con {npc:1217}: acepta {quest:321} de él en {area:2104}, al sur del torreón.",

	-- Step 18: James Halloran
	-- {area:17732} Excavation Site: Wetlands · {npc:2094} James Halloran
	["For your {area:17732} run, later in this guide: {npc:2094}, by the docks, wants hides from the raptors inside."] = "Para tu recorrido por {area:17732}, más adelante en esta guía: {npc:2094}, junto a los muelles, quiere pieles de los raptores de adentro.",

	-- Step 19: Nord'el
	-- {item:279915} Nord'el · {area:150} Menethil Harbor
	["{item:279915} lies on the shore just south of {area:150}, a short walk past the town's south end. Then follow the coast north out of town to the hovels."] = "{item:279915} está en la orilla justo al sur de {area:150}, a poca distancia del extremo sur del pueblo. Luego sigue la costa al norte, fuera del pueblo, hasta las chozas.",

	-- Step 20: Waterlogged Chest
	-- {item:279915} Nord'el
	["The wreck of the Flying Osprey lies in the shallows south of the keep, beside {item:279915}."] = "El naufragio del Águila Pescadora Voladora está en los bajíos al sur del bastión, junto a {item:279915}.",

	-- Step 21: Lightforge Ingots
	-- plural, as words: Lightforge Ingots = {item:2702} Lightforge Ingot
	["Lightforge Ingots"] = "Lingotes Forjaluz",
	-- plural, as words: Bluegill Raiders = {npc:1418} Bluegill Raider
	["The Bluegill Raiders (28-29) on the beach south-west of Menethil carry the ingots."] = "Los asaltantes Branquiazul (28-29) de la playa al suroeste de Menethil llevan los lingotes.",
	-- {item:2702} Lightforge Ingot
	["{item:2702}; underwater"] = "{item:2702}; bajo el agua",

	-- Step 22: Glorin Steelbrow
	-- {npc:1217} Glorin Steelbrow · {area:2104} Deepwater Tavern
	["Back north through Menethil: {npc:1217} is in the {area:2104}, on the way to the hovels."] = "De vuelta al norte por Menethil: {npc:1217} está en {area:2104}, de camino a las chozas.",
	-- {npc:1416} Grimand Elmore · {zone:1453} Stormwind
	["For {npc:1416} in {zone:1453}, on this guide's {zone:1453} stop"] = "Para {npc:1416} en {zone:1453}, en la parada de {zone:1453} de esta guía",

	-- Step 23: The Bluegill hovels
	["The Bluegill hovels"] = "Las chozas Branquiazul",
	-- {area:1022} Bluegill Marsh · {object:261} Damaged Crate · {object:142151} Sealed Barrel · {object:259} Half-buried Barrel
	["Follow the coast north out of Menethil into {area:1022}. Three containers in the murloc hovels, south to north: the {object:261}, then the {object:142151}, then the {object:259} at the north end."] = "Sigue la costa al norte saliendo de Menethil hasta {area:1022}. Tres recipientes en las chozas de los múrlocs, de sur a norte: {object:261}, luego {object:142151}, luego {object:259} en el extremo norte.",

	-- Step 24: The Lost Fleet: kill these as you meet them
	-- {area:1039} The Lost Fleet
	["{area:1039}: kill these as you meet them"] = "{area:1039}: mata a estos según te los encuentres",
	-- {npc:1159} First Mate Snellig
	-- plural, as words: Cursed Sailors = {npc:1157} Cursed Sailor · Cursed Marines = {npc:1158} Cursed Marine · Giant Wetlands Crocolisks = {npc:2089} Giant Wetlands Crocolisk · Fen Creepers = {npc:1040} Fen Creeper
	["Follow the coast north to the wrecked ship. Cursed Sailors walk the beach, Cursed Marines the deck; {npc:1159} stands on the beach by the bow. Giant Wetlands Crocolisks lurk on the coast just north of it.\nCareful: Fen Creepers hide in stealth where the river splits close to the ghost ship, and they can join a fight."] = "Sigue la costa al norte hasta el barco naufragado. Los marineros malditos recorren la playa, los marines malditos la cubierta; {npc:1159} está en la playa junto a la proa. Los crocoliscos gigantes de los Humedales acechan en la costa justo al norte.\nCuidado: Los trepadores del pantano se esconden en sigilo donde se divide el río, cerca del barco fantasma, y pueden sumarse a la pelea.",
	-- {npc:1158} Cursed Marine · {npc:270589} Nightveiled Rotheap
	["{npc:1158}; careful: {npc:270589}, a level 31 elite, roams this coast"] = "{npc:1158}; cuidado: {npc:270589}, un élite de nivel 31, recorre esta costa",

	-- Step 25: Menethil Harbor
	-- {npc:2094} James Halloran · {npc:1242} Karl Boran · {npc:2104} Captain Stoutfist · {npc:1239} First Mate Fitzsimmons
	["In from the north: {npc:2094} by the docks, {npc:1242} on the pier, {npc:2104} in the keep, then {npc:1239} in the inn."] = "Entrando desde el norte: {npc:2094} junto a los muelles, {npc:1242} en el muelle, {npc:2104} en el bastión, luego {npc:1239} en la posada.",
	-- {npc:270844} Sylessa Duskwhisper
	["{npc:270844}, upstairs in the building beside him"] = "",
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine
	["For {npc:3649} in {area:442}, on this guide's boat trip: keep it"] = "Para {npc:3649} en {area:442}, en el viaje en barco de esta guía: guárdalo",
	-- {npc:1242} Karl Boran · {npc:2104} Captain Stoutfist
	["{npc:1242}: for {npc:2104} in the keep"] = "{npc:1242}: para {npc:2104}, en el castillo",
	-- {npc:2104} Captain Stoutfist
	["{npc:2104}, on the top floor"] = "{npc:2104}, en el piso de arriba",
	-- {object:2117} Stormwind Keep
	["For Bolvar Fordragon in {object:2117}: keep it"] = "Para Bolvar Fordragón en {object:2117}: guárdalo",
	-- {npc:1239} First Mate Fitzsimmons · {npc:1160} Captain Halyndor
	["{npc:1239}: {npc:1160} (30) is for the end of this visit, from level 29"] = "{npc:1239}: {npc:1160} (30) es para el final de esta visita, desde el nivel 29",

	-- Step 26: Raptor valley
	["Raptor valley"] = "El valle de los raptores",
	-- {quest:295} Ormer's Revenge
	["Follow the road east: the bigger raptors for {quest:295} hunt in the valley just west of the excavation site."] = "Sigue el camino al este: los raptores más grandes para {quest:295} cazan en el valle justo al oeste de la excavación.",

	-- Step 27: Whelgar's Excavation Site
	-- {npc:1078} Ormer Ironbraid · {npc:1077} Prospector Whelgar
	["The excavation site sits on the hill south of the road: {npc:1078} at the top, {npc:1077} below ground."] = "La excavación está en la colina al sur del camino: {npc:1078} arriba, {npc:1077} bajo tierra.",

	-- Step 28: Whelgar's Excavation Site: kill these as you meet them
	-- {area:118} Whelgar's Excavation Site
	["{area:118}: kill these as you meet them"] = "{area:118}: mata a estos según te los encuentres",
	-- {npc:1353} Sarltooth · {object:331} Loose Soil
	-- plural, as words: Goaz Warders = {npc:270892} Goaz Warder
	["The relics lie along the outer northern and western edges of the dig. {npc:1353}, a big Razormaw, prowls the raptor valley just west of it.\nGoaz Warders (elite, 32) stand among the relics and the {object:331}: stick to the outer edges and work around them; don't pull them."] = "",
	-- {item:2661} Neru Fragment · {object:331} Loose Soil
	["{item:2661}: the {object:331}"] = "{item:2661}: {object:331}",

	-- Step 29: Ormer Ironbraid and Whelgar
	-- {npc:1078} Ormer Ironbraid
	["{npc:1078} and Whelgar"] = "{npc:1078} y Whelgar",
	-- {npc:1077} Prospector Whelgar · {item:279993} Titanic Keystone
	-- plural, as words: Goaz Warders = {npc:270892} Goaz Warder
	["{npc:1077}, below ground: the {item:279993}, from the elite Goaz Warders"] = "{npc:1077}, bajo tierra: {item:279993}, de los celadores de Goaz élite",

	-- Step 30: Goaz Warders
	-- plural, as words: Goaz Warders = {npc:270892} Goaz Warder
	["Goaz Warders"] = "Celadores de Goaz",
	-- {item:279996} Goaz Stone · {npc:270892} Goaz Warder
	-- plural, as words: Goaz Warders = {npc:270892} Goaz Warder
	["The Goaz Warders stand just west of Whelgar's camp, and his {item:279996} works beside one.\n{npc:270892} is elite: grouping up is advised."] = "Los celadores de Goaz están justo al oeste del campamento de Whelgar, y su {item:279996} funciona junto a uno.\n{npc:270892} es élite: se recomienda agruparse.",

	-- Step 31: Prospector Whelgar
	["Below ground"] = "Bajo tierra",

	-- Step 32: Prospector Whelgar
	-- {item:279996} Goaz Stone · {zone:1437} Wetlands · {area:205} Dun Modr
	["A new {item:279996}, for the four titan watchers around the {zone:1437}; below ground. Their hearts drop from level 32 elites on the {area:205} visit"] = "Una {item:279996} nueva, para los cuatro vigías titanes de {zone:1437}; bajo tierra. Sus corazones los sueltan élites de nivel 32 en la visita a {area:205}",

	-- Step 33: Angerfang Encampment
	-- {zone:1455} Ironforge · {npc:2091} Chieftain Nek'rosh · {quest:98221} From the Ashes
	["North from the dig into the Dragonmaw camp: click the four sets of Attack Plans. The {zone:1455} plan lies at the camp's west end, the other three further east. {npc:2091}, an elite, stands apart to the south-east: {quest:98221} doesn't need him."] = "Al norte desde la excavación hasta el campamento Faucedraco: haz clic en los cuatro juegos de planes de ataque. El plan de {zone:1455} está en el extremo oeste del campamento, los otros tres más al este. {npc:2091}, un élite, está apartado al sureste: {quest:98221} no lo necesita.",
	-- {item:3337} Dragonmaw War Banner
	["{item:3337}: the camp's Raiders and Swamprunners"] = "{item:3337}: los asaltantes y correpantanos del campamento",

	-- Step 34: Mosshide gnolls
	["Mosshide gnolls"] = "gnolls Pellejomusgo",
	-- {quest:277} Fire Taboo · {item:2611} Crude Flint · {area:309} Ironbeard's Tomb · {area:1025} Green Belt · {npc:1244} Rethiel the Greenwarden
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner · Maddened Rotclaws = {npc:271334} Maddened Rotclaw · Mosshide Brutes = {npc:1012} Mosshide Brute
	["{quest:277} is still short of its nine {item:2611}: the Mosshide Fenrunners and Trappers (22-24) along the river north-west of the Angerfang camp, south-west of {area:309}, drop them. Almost every one carries some.\nCareful: Maddened Rotclaws (25-26) roam the {area:1025} around {npc:1244}; Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp."] = "A {quest:277} todavía le faltan sus nueve {item:2611}: los sueltan los correcubiles y tramperos Pellejomusgo (22-24) a lo largo del río al noroeste del campamento Colmicólera, al suroeste de {area:309}. Casi todos llevan algo.\nCuidado: los Maddened Rotclaws (25-26) recorren {area:1025} alrededor de {npc:1244}; los toscos, místicos y alfas Pellejomusgo (24-27) ocupan las colinas al noroeste del campamento de los correcubiles.",

	-- Step 35: Rethiel the Greenwarden
	-- {area:1025} Green Belt · {npc:1244} Rethiel the Greenwarden · {quest:277} Fire Taboo · {zone:1437} Wetlands
	["Follow the road east to the {area:1025}; {npc:1244} stands by the river. {quest:277}'s flint came with you from your last {zone:1437} visit."] = "Sigue el camino al este hasta {area:1025}; {npc:1244} está junto al río. El pedernal de {quest:277} lo traes de tu última visita a {zone:1437}.",

	-- Step 36: Howin Kindfeather
	-- {npc:270637} Howin Kindfeather · {npc:1244} Rethiel the Greenwarden
	["{npc:270637} camps among the Fenrunners, just west of {npc:1244}."] = "{npc:270637} acampa entre los correpantanos, justo al oeste de {npc:1244}.",
	-- {area:1038} Dragonmaw Gates
	-- plural, as words: Razormaw Incisors = {item:280103} Razormaw Incisor · Fen Creepers = {npc:1040} Fen Creeper
	["Razormaw Incisors: from the raptors by the {area:1038}, after the Fen Creepers"] = "Incisivos de Tajobuche: de los raptores junto a {area:1038}, después de los trepadores del cubil",
	-- {quest:98246} Trying Times
	["{quest:98246}: the Razormaw eggs, on the same walk"] = "{quest:98246}: los huevos de Tajobuche, en la misma caminata",

	-- Step 37: Einar Stonegrip
	-- {npc:270637} Howin Kindfeather · {npc:2093} Einar Stonegrip
	["East from {npc:270637}: {npc:2093} stands beside the road."] = "Al este desde {npc:270637}: {npc:2093} está junto al camino.",
	-- {npc:2093} Einar Stonegrip · {npc:2094} James Halloran
	["{npc:2093}: for {npc:2094} in Menethil"] = "{npc:2093}: para {npc:2094} en Menethil",

	-- Step 38: Fen Creepers along the river
	-- plural, as words: Fen Creepers = {npc:1040} Fen Creeper
	["Fen Creepers along the river"] = "Trepadores del cubil a lo largo del río",
	-- {npc:2093} Einar Stonegrip · {area:1024} Sundown Marsh · {npc:1244} Rethiel the Greenwarden
	-- plural, as words: Fen Creepers = {npc:1040} Fen Creeper
	["North-west from {npc:2093} to the river: Fen Creepers hide in its pools and along its banks all the way west to {area:1024}. Work west along it until you have twelve, then back east to {npc:1244}.\nCareful: When out of combat, Fen Creepers cast Sneak from time to time, so they are stealthed and hard to see."] = "Al noroeste desde {npc:2093} hasta el río: los trepadores del cubil se esconden en sus pozas y a lo largo de sus orillas, todo el camino al oeste hasta {area:1024}. Avanza al oeste por él hasta tener doce, luego vuelve al este con {npc:1244}.\nCuidado: Fuera de combate, los trepadores del cubil usan Sigilo de vez en cuando, así que están ocultos y cuesta verlos.",

	-- Step 39: Rethiel the Greenwarden
	-- {quest:98283} Carnage · {npc:271334} Maddened Rotclaw · {zone:1437} Wetlands · {zone:1424} Hillsbrad Foothills
	["{quest:98283}, an elite raptor called out with a {npc:271334}'s flesh, on the {zone:1437} loop of the {zone:1424} guide"] = "{quest:98283}, un raptor élite al que se llama con la carne de un {npc:271334}, en la vuelta de {zone:1437} de la guía de {zone:1424}",

	-- Step 40: Crimson Whelps
	-- plural, as words: Crimson Whelps = {npc:1069} Crimson Whelp
	["Crimson Whelps"] = "",
	-- {npc:1244} Rethiel the Greenwarden · {quest:98283} Carnage · {area:1038} Dragonmaw Gates
	-- plural, as words: Crimson Whelps = {npc:1069} Crimson Whelp
	["East from {npc:1244}: work the Crimson Whelps (25-26) along this northern hill loop away from the elite Dragonmaw patrols to the south and east, {quest:98283} to the north, and Ados at the {area:1038}."] = "",

	-- Step 41: Dragonmaw Gates: kill these as you meet them
	-- {area:1038} Dragonmaw Gates
	["{area:1038}: kill these as you meet them"] = "{area:1038}: mata a estos según te los encuentres",
	-- {area:205} Dun Modr · {quest:98283} Carnage · {npc:270892} Goaz Warder · {area:1038} Dragonmaw Gates · {npc:270637} Howin Kindfeather
	-- plural, as words: Highland Razormaws = {npc:1018} Highland Razormaw · Perfect Razormaw Eggs = {item:280132} Perfect Razormaw Egg
	-- was: ["East from {npc:1244}: the Crimson Whelps (25-26) nest in the hills north-east of the {area:1036}, and the Highland Razormaws (27-28) hunt the highlands north of them, towards {area:205}. The Perfect Razormaw Eggs lie in the raptors' nests.\nCareful: {quest:98283}, an elite raptor, prowls the hills north of the whelps, and Ados, an elite {npc:270892} guardian, stands at the {area:1038}: give both room. The Dragonmaw east of {npc:270637} are elite too."] = "Al este desde {npc:1244}: las crías carmesí (25-26) anidan en las colinas al noreste de {area:1036}, y los Tajobuche de las Tierras Altas (27-28) cazan en las tierras altas al norte de ellas, hacia {area:205}. Los huevos de Tajobuche perfectos están en los nidos de los raptores.\nCuidado: {quest:98283}, un raptor élite, merodea las colinas al norte de las crías, y Ados, un guardián {npc:270892} élite, está en {area:1038}: dales espacio a los dos. Los Dragonmaw al este de {npc:270637} también son élite."
	["The Highland Razormaws (27-28) hunt the highlands north of the whelps, towards {area:205}. The Perfect Razormaw Eggs lie in the raptors' nests.\nCareful: {quest:98283}, an elite raptor, prowls the hills north of the whelps, and Ados, an elite {npc:270892} guardian, stands at the {area:1038}: give both room. The Dragonmaw east of {npc:270637} are elite too."] = "",

	-- Step 42: The Algaz Gauntlet
	-- {area:205} Dun Modr · {area:836} Dun Algaz · {npc:2086} Valstag Ironjaw
	-- plural, as words: Dragonmaw Scouts = {npc:2103} Dragonmaw Scout
	["Before heading north to {area:205}, swing south-west to the {area:836} pass for Dragonmaw Scouts and Grunts (19-21), then hand in to {npc:2086} along the road."] = "",
	-- {area:836} Dun Algaz
	["Traverse {area:836}"] = "",

	-- Step 43: Longbraid the Grim
	-- {area:205} Dun Modr · {npc:1071} Longbraid the Grim · {npc:1075} Rhag Garmason · {object:147516} Dark Iron (no name in this language: may be words)
	["North-west to the road and north along it to {area:205}. {npc:1071} and {npc:1075} stand together in the dwarves' camp on the east side of the road; the {object:147516} ruins west of it are full of elites: keep to the road.\nCareful: Modr (32, elite) walks the {object:147516} ruins about 55 yards west of {npc:1075}; players have met it from the camp and the road: stay on the camp's east side."] = "Al noroeste hasta el camino y al norte por él hasta {area:205}. {npc:1071} y {npc:1075} están juntos en el campamento de los enanos, en el lado este del camino; las ruinas Hierro Negro al oeste están llenas de élites: quédate en el camino.\nCuidado: Modr (32, élite) recorre las ruinas Hierro Negro a unas 55 yardas al oeste de {npc:1075}; los jugadores se lo han cruzado desde el campamento y el camino: quédate en el lado este del campamento.",

	-- Step 44: Dun Modr
	-- {npc:1075} Rhag Garmason · {npc:1073} Ashlan Stonesmirk · {npc:1071} Longbraid the Grim · {area:205} Dun Modr · {object:147516} Dark Iron (no name in this language: may be words)
	-- was: ["{npc:1075} stands beside {npc:1071} in the dwarves' camp at {area:205}, east of the road; keep out of the {object:147516} ruins west of it, where Modr (32, elite) walks."] = "{npc:1075} está junto a {npc:1071} en el campamento de los enanos de {area:205}, al este del camino; no entres en las ruinas Hierro Negro al oeste, donde anda Modr (32, élite)."
	["{npc:1075} and {npc:1073} stand beside {npc:1071} in the dwarves' camp at {area:205}, east of the road; keep out of the {object:147516} ruins west of it, where Modr (32, elite) walks."] = "",
	-- {npc:1073} Ashlan Stonesmirk · {npc:1093} Chief Engineer Hinderweir VII · {zone:1432} Loch Modan
	["{npc:1073}, from {npc:1093} in {zone:1432}"] = "",

	-- Step 45: Ebenezer Rustlocke
	["Ebenezer Rustlocke"] = "Ebenezer Herrumbra",
	-- {area:205} Dun Modr · {area:880} Thandol Span · {npc:1075} Rhag Garmason
	-- plural, as words: Dark Iron Saboteurs = {npc:1052} Dark Iron Saboteur
	["North along the road from {area:205} towards the {area:880}: Ebenezer Rustlocke's corpse lies under the span. His parchment goes back to {npc:1075}.\nCareful: Two elite Dark Iron Saboteurs (28-29) stand by the corpse inside the span: loot the corpse and walk straight out without fighting, or, from level 31, pull them one at a time."] = "Al norte por el camino desde {area:205} hacia {area:880}: el cadáver de Ebenezer Rustlocke está debajo del puente. Su pergamino vuelve a {npc:1075}.\nCuidado: dos saboteadores Hierro Negro élite (28-29) están junto al cadáver dentro del puente: saquea el cadáver y sal directo sin pelear o, desde el nivel 31, atráelos de uno en uno.",
	-- {object:2652} Ebenezer Rustlocke's Corpse
	["{object:2652}, inside"] = "{object:2652}, adentro",
	["the same corpse"] = "el mismo cadáver",

	-- Step 46: Rhag Garmason
	-- {area:205} Dun Modr · {npc:1075} Rhag Garmason · {object:147516} Dark Iron (no name in this language: may be words)
	["Back down the road to {area:205}: {npc:1075} wants the {object:147516} explosives under the far end of the span destroyed. Keep to the camp's east side, away from Modr (32, elite) in the ruins."] = "De vuelta por el camino hasta {area:205}: {npc:1075} quiere que destruyas los explosivos Hierro Negro bajo el otro extremo del puente. Quédate en el lado este del campamento, lejos de Modr (32, élite) en las ruinas.",

	-- Step 47: The Cache of Explosives
	-- {object:2704} Cache of Explosives
	["The {object:2704}"] = "{object:2704}",
	-- {area:880} Thandol Span
	-- plural, as words: Dark Irons = {object:147516} Dark Iron · Dark Iron Shadowcasters = {npc:2577} Dark Iron Shadowcaster
	["Over the {area:880}: the Dark Irons' cache of explosives sits by its Arathi end.\nCareful: Dark Iron Shadowcasters (31-32) and Bombardiers (30-31), who fight from range, and a Supplier (31-32) stand within 15-25 yards of the cache: pull them one at a time to the bridge before you touch it."] = "Cruza {area:880}: el alijo de explosivos de los Hierro Negro está junto a su extremo de Arathi.\nCuidado: los taumaturgos umbríos (31-32) y bombarderos (30-31) Hierro Negro, que pelean a distancia, y un suministrador (31-32) están a 15-25 yardas del alijo: atráelos de uno en uno hasta el puente antes de tocarlo.",

	-- Step 48: Waterlogged Envelope
	-- {area:880} Thandol Span · {item:4433} Waterlogged Envelope · {npc:2695} Sara Balloo · {zone:1455} Ironforge
	-- plural, as words: Dark Iron Saboteurs = {npc:1052} Dark Iron Saboteur
	["Drop off the {area:880} into the river under its Arathi end for the {item:4433} lying on the bottom ({npc:2695} in {zone:1455} takes it at the end of this guide). Careful: Dark Iron Saboteurs (28-29, elite) guard the bridge piers above — stay in the water and swim away from them."] = "",
	["Underwater"] = "Bajo el agua",

	-- Step 49: Rhag Garmason again
	-- {npc:1075} Rhag Garmason
	["{npc:1075} again"] = "{npc:1075} otra vez",
	-- {area:205} Dun Modr
	["Back over the span and down the road to {area:205}, on the camp's east side, away from Modr (32, elite) in the ruins."] = "De vuelta por el puente y bajando por el camino hasta {area:205}, en el lado este del campamento, lejos de Modr (32, élite) en las ruinas.",
	-- {npc:2700} Captain Nials · {area:320} Refuge Pointe · {zone:1417} Arathi Highlands
	["For {npc:2700} at {area:320}, on your {zone:1417} visit (30-40)"] = "Para {npc:2700} en {area:320}, en tu visita a {zone:1417} (30-40)",

	-- Step 50: Howin Kindfeather
	-- {area:1025} Green Belt · {npc:270637} Howin Kindfeather · {npc:1244} Rethiel the Greenwarden
	["South along the road to the {area:1025}: {npc:270637} camps among the Fenrunners, just west of {npc:1244}."] = "Al sur por el camino hasta {area:1025}: {npc:270637} acampa entre los correcubiles, justo al oeste de {npc:1244}.",

	-- Step 51: Rethiel the Greenwarden
	-- {area:17732} Excavation Site: Wetlands · {npc:1244} Rethiel the Greenwarden · {npc:260808} Highland Horror
	["For your {area:17732} run, on the way back west: {npc:1244} wants the root core of a {npc:260808} inside."] = "Para tu recorrido por {area:17732}, de camino de vuelta al oeste: {npc:1244} quiere el núcleo de raíz de un {npc:260808} de adentro.",

	-- Step 52: Excavation Site: Wetlands
	-- {area:17732} Excavation Site: Wetlands · {npc:260808} Highland Horror · {npc:1244} Rethiel the Greenwarden · {npc:260326} Relic Guardian · {item:270865} Titan Relic · {npc:1077} Prospector Whelgar
	["{area:17732} is a dungeon for a group of five at about level 28 to 31. Its entrance lies just south of the road west, east of Whelgar's dig.\nInside: the Thicket raptors and Shadetooth drop the hides for Halloran, a {npc:260808} the root core for {npc:1244}. Saltspine, Shadetooth and the {npc:260326} are the bosses; the {npc:260326} drops a {item:270865}, which starts a quest for {npc:1077}."] = "{area:17732} es una mazmorra para un grupo de cinco de nivel 28 a 31 más o menos. Su entrada está justo al sur del camino hacia el oeste, al este de la excavación de Whelgar.\nAdentro: los raptores de la espesura y Shadetooth sueltan las pieles para Halloran, y un {npc:260808} el núcleo de raíz para {npc:1244}. Saltspine, Shadetooth y el {npc:260326} son los jefes; el {npc:260326} suelta un {item:270865}, que inicia una misión para {npc:1077}.",
	-- {quest:98815} Highland Hides
	["{quest:98815}: the hides, inside"] = "{quest:98815}: las pieles, adentro",
	-- {quest:95646} Horrors in the Highland
	["{quest:95646}: the root core, inside"] = "{quest:95646}: el núcleo de raíz, adentro",

	-- Step 53: Prospector Whelgar
	-- {item:270865} Titan Relic · {area:17732} Excavation Site: Wetlands · {npc:1077} Prospector Whelgar
	["The {item:270865} from your {area:17732} run: {npc:1077} is below ground in his dig, west of the entrance on the way back west."] = "{item:270865} de tu recorrido por {area:17732}: {npc:1077} está bajo tierra en su excavación, al oeste de la entrada, de camino de vuelta al oeste.",
	-- {npc:1077} Prospector Whelgar
	["{npc:1077}, below ground"] = "{npc:1077}, bajo tierra",
	-- {npc:1077} Prospector Whelgar · {npc:5387} High Explorer Magellas · {zone:1455} Ironforge
	["{npc:1077}: for {npc:5387} in {zone:1455}, at the end of this guide"] = "{npc:1077}: para {npc:5387} en {zone:1455}, al final de esta guía",

	-- Step 54: Prospector Whelgar
	-- {item:287959} Titan Relic · {npc:1077} Prospector Whelgar · {quest:98824} Prehistoric Prism
	["The {item:287959} is already with {npc:1077}: take {quest:98824} from him, below ground in his dig."] = "{item:287959} ya está con {npc:1077}: acepta {quest:98824} de él, bajo tierra en su excavación.",

	-- Step 55: Captain Stoutfist
	-- {area:150} Menethil Harbor · {area:2104} Deepwater Tavern · {npc:2104} Captain Stoutfist · {area:2103} Menethil Keep · {npc:2094} James Halloran
	["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road: {npc:2104} stands on the top floor of {area:2103}, {npc:2094} by the docks."] = "Usa la piedra de hogar para volver a {area:150} si la vinculaste en {area:2104}, o camina al oeste por el camino: {npc:2104} está en el piso de arriba de {area:2103}, y {npc:2094}, junto a los muelles.",
	["On the top floor"] = "En el piso superior",
	-- {zone:1437} Wetlands · {zone:1424} Hillsbrad Foothills
	["For the Dragonmaw catapult, on the {zone:1437} loop of the {zone:1424} guide"] = "Para la catapulta Dragonmaw, en el circuito de {zone:1437} de la guía de {zone:1424}",

	-- Step 56: Captain Halyndor
	-- {npc:1160} Captain Halyndor · {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	-- plural, as words: Cursed Marines = {npc:1158} Cursed Marine
	["From level 29: north along the coast from Menethil to the wreck of the Intrepid. {npc:1160} (30) is aboard, and the locked strongbox sits in the wreck.\nCareful: Cursed Marines (27-28) crowd the deck around him: clear them first. {npc:270589}, a level 31-32 elite, roams the {zone:1437}: give it a wide berth."] = "Desde el nivel 29: al norte por la costa desde Menethil hasta el naufragio del Intrépido. {npc:1160} (30) está a bordo, y la caja fuerte cerrada está en el naufragio.\nCuidado: los marinos malditos (27-28) llenan la cubierta a su alrededor: límpialos primero. {npc:270589}, un élite de nivel 31-32, recorre {zone:1437}: mantente bien lejos.",
	-- {item:2629} Intrepid Strongbox Key · {npc:1160} Captain Halyndor
	["{item:2629}, from {npc:1160}"] = "{item:2629}, del {npc:1160}",

	-- Step 57: Glorin Steelbrow
	-- {npc:1217} Glorin Steelbrow · {area:2104} Deepwater Tavern
	["Back south to Menethil: {npc:1217} stands in the {area:2104}."] = "De vuelta al sur a Menethil: {npc:1217} está en {area:2104}.",
	-- {npc:1284} Archbishop Benedictus · {zone:1453} Stormwind
	["For {npc:1284} in {zone:1453}, at the end of this guide"] = "Para {npc:1284} en {zone:1453}, al final de esta guía",

	-- Step 58: Level 28
	["Level 28"] = "Nivel 28",
	-- {zone:1437} Wetlands · {zone:1440} Ashenvale
	-- plural, as words: Bluegill Raiders = {npc:1418} Bluegill Raider
	["Still below level 28? That happens when you start this guide here without the {zone:1437} and {zone:1440} quests of the guides before it: top up on the Bluegill Raiders along the coast just south of Menethil before the boat, so {zone:1440}'s level 28-32 quests aren't too hard."] = "¿Todavía por debajo del nivel 28? Pasa cuando empiezas esta guía aquí sin las misiones de {zone:1437} y {zone:1440} de las guías anteriores: sube de nivel con los asaltantes Branquiazul en la costa justo al sur de Menethil antes del barco, para que las misiones de nivel 28-32 de {zone:1440} no sean demasiado difíciles.",
	-- {npc:1418} Bluegill Raider
	["grind on {npc:1418}"] = "farmea {npc:1418}",

	-- Step 59: James Halloran
	-- {npc:2094} James Halloran
	["Your Excavation Site hides: {npc:2094}, by the docks."] = "Tus pieles del sitio de excavación: {npc:2094}, junto a los muelles.",

	-- Step 60: Boat to Auberdine
	-- {area:442} Auberdine
	["The boat to {area:442} leaves from the far end of Menethil's western pier."] = "El barco a {area:442} sale del extremo del muelle oeste de Menethil.",

	-- Step 61: Thundris Windweaver
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine
	["{npc:3649} stands at the north end of {area:442}, up the road from the dock."] = "{npc:3649} está en el extremo norte de {area:442}, camino arriba desde el muelle.",
	-- {item:279915} Nord'el · {npc:270844} Sylessa Duskwhisper · {area:150} Menethil Harbor
	["{item:279915}, from {npc:270844} in {area:150}"] = "{item:279915}, de {npc:270844} en {area:150}",

	-- Step 62: Thundris Windweaver
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine
	["{npc:3649} stands at the north end of {area:442}."] = "{npc:3649} está en el extremo norte de {area:442}.",
	-- {zone:1439} Darkshore · {area:442} Auberdine
	["Alexston's reply, if you still carry it (the route hands it in on the {zone:1439} return's first {area:442} stop)"] = "La respuesta de Alexston, si todavía la llevas (la ruta la entrega en la primera parada en {area:442} de la vuelta a {zone:1439})",

	-- Step 63: Auberdine
	-- {npc:3693} Terenthis · {quest:990} Trek to Ashenvale · {npc:3694} Sentinel Selarin
	["{npc:3693} stands by the flight master. No {quest:990} yet? Give it a minute after the hand-in: {npc:3694} comes to {npc:3693}'s side shortly after Volcor's escort is handed in. Changing layer can also find her."] = "{npc:3693} está junto al maestro de vuelo. ¿Todavía no tienes {quest:990}? Espera un minuto después de la entrega: {npc:3694} llega al lado de {npc:3693} poco después de entregar la escolta de Volcor. Cambiar de capa también puede ayudarte a encontrarla.",
	-- {npc:3693} Terenthis · {zone:1439} Darkshore
	["{npc:3693}: Volcor's escort from the end of {zone:1439}"] = "{npc:3693}: la escolta de Volcor, del final de {zone:1439}",
	-- {npc:3694} Sentinel Selarin · {quest:990} Trek to Ashenvale · {npc:3691} Raene Wolfrunner · {area:415} Astranaar
	["{npc:3694}, once she comes: {quest:990}, for {npc:3691} in {area:415}"] = "{npc:3694}, cuando llegue: {quest:990}, para {npc:3691} en {area:415}",

	-- Step 64: Gershala Nightwhisper
	-- {area:2797} Blackfathom Deeps · {npc:8997} Gershala Nightwhisper · {npc:3693} Terenthis
	["Your {area:2797} brain stems: {npc:8997} stands a short walk west of {npc:3693}."] = "Tus tallos cerebrales de {area:2797}: {npc:8997} está a poca distancia al oeste de {npc:3693}.",

	-- Step 65: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "Vuela a {area:415}",

	-- Step 66: Shindrell Swiftfire
	-- {npc:3845} Shindrell Swiftfire · {npc:3970} Llana · {area:415} Astranaar
	["{npc:3845} and {npc:3970} stand by {area:415}'s flight master."] = "{npc:3845} y {npc:3970} están junto al maestro de vuelo de {area:415}.",
	-- {quest:4581} Kayneth Stillwind · {area:2358} Forest Song
	["For {quest:4581} at {area:2358}"] = "Para {quest:4581} en {area:2358}",
	-- {npc:3970} Llana · {quest:95737} Seeking Caitlin · {npc:1480} Caitlin Grassman · {area:150} Menethil Harbor
	["{npc:3970}: {quest:95737}, for {npc:1480} in {area:150}"] = "{npc:3970}: {quest:95737}, para {npc:1480} en {area:150}",

	-- Step 67: Astranaar
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside"] = "{npc:3894}, adentro",

	-- Step 68: Raene Wolfrunner
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691} stands in the inn, beside the innkeeper."] = "{npc:3691} está en la posada, junto al tabernero.",
	-- {npc:3691} Raene Wolfrunner · {quest:990} Trek to Ashenvale · {zone:1439} Darkshore
	["{npc:3691}: {quest:990}, if you still carry it from {zone:1439}"] = "{npc:3691}: {quest:990}, si todavía la llevas desde {zone:1439}",

	-- Step 69: Raene Wolfrunner
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}, at the inn, if you missed her first visit"] = "{npc:3691}, en la posada, si te la saltaste en la primera visita",

	-- Step 70: Teronis' Corpse
	-- {area:415} Astranaar · {area:441} Lake Falathim
	["Go west from {area:415} to {area:441}. Teronis lies on the shore among the Saltspittle murlocs."] = "Ve al oeste desde {area:415} hasta {area:441}. Teronis yace en la orilla entre los múrlocs Gapo Salino.",

	-- Step 71: Glowing Gem
	-- {area:441} Lake Falathim · {item:5463} Glowing Gem
	["The Saltspittle murlocs around Teronis at {area:441} drop the {item:5463}."] = "Los múrlocs Gapo Salino alrededor de Teronis en {area:441} sueltan la {item:5463}.",

	-- Step 72: Melyria and Illiyana
	-- {npc:3901} Illiyana
	["Melyria and {npc:3901}"] = "Melyria Sombrigélida y {npc:3901}",
	-- {area:415} Astranaar
	["The two stand together at the western end of the road, south-west of {area:415}."] = "Las dos están juntas en el extremo oeste del camino, al suroeste de {area:415}.",

	-- Step 73: Therysil
	-- {npc:3585} Therysil · {area:416} Shrine of Aessina · {npc:3901} Illiyana
	["{npc:3585} stands at the {area:416}, a short walk from Melyria and {npc:3901}."] = "{npc:3585} está en {area:416}, a poca distancia de Melyria y {npc:3901}.",
	-- {npc:3585} Therysil · {quest:945} Therylune's Escape · {zone:1439} Darkshore
	["{npc:3585}: {quest:945}, if you still carry it from {zone:1439}"] = "{npc:3585}: {quest:945}, si todavía la llevas desde {zone:1439}",

	-- Step 74: Raene Wolfrunner
	-- {npc:3691} Raene Wolfrunner · {area:415} Astranaar
	["{npc:3691}, at the {area:415} inn"] = "{npc:3691}, en la posada de {area:415}",

	-- Step 75: Raene Wolfrunner's delivery
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}'s delivery"] = "La entrega de {npc:3691}",
	-- {npc:3916} Shael'dryn
	["Take her message to {npc:3916} on the way east"] = "Lleva su mensaje a {npc:3916} de camino al este",

	-- Step 76: Raene Wolfrunner's message
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}'s message"] = "El mensaje de {npc:3691}",
	-- {area:419} Howling Vale · {npc:3916} Shael'dryn
	["Follow the road east to the {area:419}. {npc:3916} stands by the moonwell."] = "Sigue el camino al este hasta {area:419}. {npc:3916} está junto al pozo de la luna.",

	-- Step 77: Shael'dryn
	-- {area:419} Howling Vale · {npc:3916} Shael'dryn
	["Follow the road east to the {area:419}; {npc:3916} stands by the moonwell."] = "Sigue el camino al este hasta {area:419}; {npc:3916} está junto al pozo de la luna.",

	-- Step 78: Dartol's Rod
	["Dartol's Rod"] = "Vara de transformación de Dartol",
	-- {item:5475} Wooden Key
	-- plural, as words: Withered Ancients = {npc:3919} Withered Ancient
	["The Crazed and Withered Ancients north of the moonwell carry the {item:5475}; the worn chest it opens stands among them."] = "Los ancianos enloquecidos y marchitos al norte del pozo de la luna llevan la {item:5475}; el cofre desgastado que abre está entre ellos.",

	-- Step 80: Anilia
	-- {area:429} Xavian · {npc:3920} Anilia
	["Follow the road east to the satyr camps of {area:429}; {npc:3920} hides at their edge."] = "Sigue el camino al este hasta los campamentos sátiros de {area:429}; {npc:3920} se esconde en su borde.",
	-- {npc:3920} Anilia · {quest:1031} The Branch of Cenarius · {npc:4619} Geltharis
	["{npc:3920}: {quest:1031}, from {npc:4619} (level 32): a fight for a group at this level"] = "{npc:3920}: {quest:1031}, de {npc:4619} (nivel 32): una pelea para un grupo a este nivel",

	-- Step 81: Geltharis
	-- {npc:4619} Geltharis · {area:429} Xavian
	["{npc:4619} leads the {area:429} satyrs; he carries the branch. He is level 32, above you here, among level 29-30 satyrs: grouping up is advised."] = "{npc:4619} dirige a los sátiros de {area:429}; él lleva la rama. Es de nivel 32, por encima de ti aquí, entre sátiros de nivel 29-30: se recomienda agruparse.",

	-- Step 82: Forest Song
	-- {area:2358} Forest Song · {npc:3848} Kayneth Stillwind · {npc:221269} Maseara Autumnmoon
	["{area:2358}, the Night Elf outpost at the eastern end of the road: {npc:3848} stands there, {npc:221269} a few steps east of her."] = "{area:2358}, el puesto de los elfos de la noche en el extremo este del camino: allí está {npc:3848}, y {npc:221269} a unos pasos al este de ella.",
	-- {npc:221269} Maseara Autumnmoon · {area:430} Satyrnaar
	["{npc:221269}: her husband's trail in {area:430}, on the way back from the lake"] = "{npc:221269}: el rastro de su esposo en {area:430}, de regreso del lago",

	-- Step 83: The Dor'Danil Barrow Den: kill these as you meet them
	-- {area:432} The Dor'Danil Barrow Den
	["{area:432}: kill these as you meet them"] = "{area:432}: mata a estos según te los encuentres",
	-- {area:2358} Forest Song · {object:19021} Rusty Chest
	-- plural, as words: Rotting Slimes = {npc:3928} Rotting Slime
	["The Forsaken's camp lies in the woods south of {area:2358}.\nRotting Slimes in and around the Barrow Den leave a {object:19021} when they die: open the chests until one holds the pommel.\nCareful: Non-elite Forsaken of about level 28-30 guard the camp. Some of them are stealthed, and the ones around the table often aggro together."] = "El campamento de los Renegados está en el bosque al sur de {area:2358}.\nLas babosas putrefactas dentro y alrededor de la Guarida Túmulo dejan un {object:19021} al morir: abre los cofres hasta que uno tenga el pomo.\nCuidado: Renegados no élite de nivel 28-30 más o menos vigilan el campamento. Algunos están en sigilo, y los que rodean la mesa suelen atacar juntos.",

	-- Step 84: Fallen Sky Lake
	-- {npc:3931} Shadethicket Oracle · {quest:1035} Fallen Sky Lake · {object:669176} Gleaming Crescent Pendant
	["The {npc:3931} walks the shore of {quest:1035}, south-west of the chests; the {object:669176} lies north of the lake, on the way.\nCareful: Other mobs, some of them underwater, sit near the island. Clear them first so they don't join the fight when you pull the Oracle."] = "{npc:3931} recorre la orilla de {quest:1035}, al suroeste de los cofres; {object:669176} está al norte del lago, por el camino.\nCuidado: Hay otros enemigos cerca de la isla, algunos bajo el agua. Despéjalos primero para que no se sumen cuando atraigas al oráculo.",
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}: para {npc:3961} en {area:415}",

	-- Step 85: Satyrnaar
	-- {area:430} Satyrnaar · {area:2358} Forest Song · {object:19901} Circle of Imprisonment · {object:673431} Kurothel's Knapsack (no name in this language: may be words) · {item:281014} Vine-Wrapped Scroll · {area:428} Night Run
	-- plural, as words: Felmusk Rogues = {npc:3759} Felmusk Rogue
	["North from the lake to the satyr camp of {area:430}, just west of {area:2358}: the {object:19901} stands in it, and {object:673431} lies beside it with the {item:281014}.\nCareful: The Felmusk Rogues in {area:428} often go stealthed, and {area:430} has satyr casters."] = "Al norte del lago, hasta el campamento sátiro de {area:430}, justo al oeste de {area:2358}: allí está {object:19901}, y {object:673431} está a su lado con {item:281014}.\nCuidado: los pícaros Putredor de {area:428} suelen ir en sigilo, y en {area:430} hay sátiros lanzadores de hechizos.",
	-- {item:281014} Vine-Wrapped Scroll · {object:673431} Kurothel's Knapsack (no name in this language: may be words)
	["{item:281014}, from {object:673431}"] = "{item:281014}, de {object:673431}",

	-- Step 86: Kayneth Stillwind
	-- {npc:3848} Kayneth Stillwind · {quest:1012} Insane Druids · {area:432} The Dor'Danil Barrow Den
	["Optional: {npc:3848} also offers {quest:1012}, three level 32 druids deep in {area:432}, a cave of quickly respawning, stealthed mobs, and back to her afterwards. It is above your level here: take it only if you are grouped or want the extra XP; the guide doesn't need it."] = "Opcional: {npc:3848} también ofrece {quest:1012}, tres druidas de nivel 32 en lo profundo de {area:432}, una cueva de enemigos en sigilo que reaparecen rápido, y volver con ella después. Está por encima de tu nivel aquí: tómala solo si vas en grupo o quieres la experiencia extra; la guía no la necesita.",
	-- {npc:221269} Maseara Autumnmoon
	["{npc:221269}, a few steps east"] = "{npc:221269}, a unos pasos al este",

	-- Step 87: The Dor'Danil Barrow Den's entrance
	-- {area:432} The Dor'Danil Barrow Den
	["{area:432}'s entrance"] = "Entrada de {area:432}",

	-- Step 88: Insane druids
	["Insane druids"] = "Druidas dementes",
	-- {area:432} The Dor'Danil Barrow Den · {npc:3940} Taneel Darkwood · {npc:3941} Uthil Mooncall · {npc:3942} Mavoris Cloudsbreak
	["The three druids are inside {area:432}, apart from each other: go in at its mouth, south of the Forsaken camp, not over the hill above them. {npc:3940} is in the eastern halls, {npc:3941} deepest down at the north-east end and {npc:3942} at the western end.\nCareful: The den has many mobs that respawn quickly, including stealthed undead and patrols, so extra mobs often join a fight."] = "Los tres druidas están dentro de {area:432}, separados: entra por su boca, al sur del campamento de los Renegados, no por la colina de encima. {npc:3940} está en las salas del este, {npc:3941} en lo más hondo, en el extremo noreste, y {npc:3942} en el extremo oeste.\nCuidado: La guarida tiene muchos enemigos que reaparecen rápido, entre ellos no-muertos en sigilo y patrullas, así que a menudo se suman enemigos de más a la pelea.",
	-- {npc:3940} Taneel Darkwood · {area:432} The Dor'Danil Barrow Den
	["{npc:3940}, inside {area:432}"] = "{npc:3940}, dentro de {area:432}",
	-- {npc:3941} Uthil Mooncall · {area:432} The Dor'Danil Barrow Den
	["{npc:3941}, inside {area:432}"] = "{npc:3941}, dentro de {area:432}",
	-- {npc:3942} Mavoris Cloudsbreak · {area:432} The Dor'Danil Barrow Den
	["{npc:3942}, inside {area:432}"] = "{npc:3942}, dentro de {area:432}",

	-- Step 90: Night Run
	-- {object:19901} Circle of Imprisonment · {area:428} Night Run
	["The second {object:19901} lies in the valley of {area:428}, on the way west."] = "El segundo {object:19901} está en el valle de {area:428}, de camino al oeste.",

	-- Step 92: Hidden Shrine
	["The shrine sits on the hill just south-east of the moonwell; follow the winding path up."] = "El santuario está en la colina justo al sureste del pozo de la luna; sube por el sendero sinuoso.",

	-- Step 94: The Howling Vale
	-- {area:419} Howling Vale · {npc:3792} Terrowulf Packlord
	-- plural, as words: Terrowulf Fleshrippers = {npc:3789} Terrowulf Fleshripper
	["Take the tunnel into the {area:419}; the tome lies in the ruins at its west end. Careful: Terrowulf Fleshrippers and Shadow Weavers (28-30) stand in tight packs around the tome, and the {npc:3792}, a level 32 rare, walks the vale. Pull the wolves one at a time from the tunnel and let the Packlord pass first."] = "Toma el túnel hacia {area:419}; el tomo está en las ruinas de su extremo oeste. Cuidado: los desgarradores y tejesombras Luporror (28-30) están en grupos cerrados alrededor del tomo, y {npc:3792}, un raro de nivel 32, recorre el valle. Atrae a los lobos de uno en uno desde el túnel y deja pasar primero al Señor de la Manada.",

	-- Step 95: Astranaar
	-- {npc:3691} Raene Wolfrunner · {npc:3961} Maliynn · {npc:3894} Pelturas Whitemoon
	["{npc:3691} and {npc:3961} are in the inn; {npc:3894} is inside the building just south of it."] = "{npc:3691} y {npc:3961} están en la posada; {npc:3894} está dentro del edificio justo al sur.",
	-- {npc:3961} Maliynn
	["{npc:3961}, in the inn"] = "{npc:3961}, en la posada",
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside the building south of the inn"] = "{npc:3894}, dentro del edificio al sur de la posada",

	-- Step 96: Raene Wolfrunner
	-- {zone:1440} Ashenvale · {npc:3691} Raene Wolfrunner · {quest:1025} An Aggressive Defense · {npc:3897} Krolg · {quest:1054} Culling the Threat · {npc:3987} Dal Bloodclaw · {area:413} Maestra's Post
	["Not done on your first {zone:1440} visit? {npc:3691} also has {quest:1025} (the Foulweald, on the way to {npc:3897}) and {quest:1054} ({npc:3987}, on the way back from {area:413})."] = "¿No las hiciste en tu primera visita a {zone:1440}? {npc:3691} también tiene {quest:1025} (los Maderiza, de camino a {npc:3897}) y {quest:1054} ({npc:3987}, de vuelta desde {area:413}).",

	-- Step 97: The Foulweald
	["The Foulweald"] = "Los Maderiza",
	-- {npc:3897} Krolg · {area:415} Astranaar
	["On the way south-east to {npc:3897}: the Foulweald furbolgs live in the woods south of the road, south-east of {area:415}. The Den Watcher and the Ursas guard the den."] = "De camino al sureste hacia {npc:3897}: los fúrbolgs Malahoja viven en el bosque al sur del camino, al sureste de {area:415}. El Vigía de la guarida y los Ursas protegen la guarida.",

	-- Step 98: Mystral Lake
	-- {npc:3885} Sentinel Velene Starstrike · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:3897} Krolg · {npc:12759} Tideress
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["{npc:3885} is at {area:420} on the east shore of {area:421}, just north of the road to {npc:3897}. Befouled Water Elementals wade in the lake, and {npc:12759}, a level 27 water elemental among them, also drops the bracers."] = "{npc:3885} está en {area:420}, en la orilla este de {area:421}, justo al norte del camino hacia {npc:3897}. Los elementales de agua podrida vadean el lago, y {npc:12759}, un elemental de agua de nivel 27 que anda entre ellos, también suelta los brazales.",
	-- {item:5456} Divining Scroll
	-- plural, as words: Intact Elemental Bracers = {item:12220} Intact Elemental Bracer
	["Kill the elementals for 5 Intact Elemental Bracers, then use the {item:5456}"] = "Mata a los elementales hasta tener 5 Brazales elementales intactos ({item:12220}) y luego usa el {item:5456}",

	-- Step 99: Shandrina
	-- {npc:3955} Shandrina · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:3897} Krolg
	["{npc:3955} stands at {area:420} on the east shore of {area:421}, on the road down to {npc:3897}."] = "",
	-- {npc:3955} Shandrina · {quest:86757} Slowing the Orc Advance · {npc:3897} Krolg
	-- plural, as words: Horde Grunts = {npc:11682} Horde Grunt
	["{npc:3955}: {quest:86757}, Horde Grunts and Scouts south-east of {npc:3897}"] = "",

	-- Step 100: Krolg
	-- {npc:3897} Krolg · {area:421} Mystral Lake · {item:5462} Dartol's Rod of Transformation
	["{npc:3897}, a furbolg untouched by the corruption, sits south of the road below {area:421}. He only speaks to a furbolg, and {item:5462} makes you one."] = "{npc:3897}, un fúrbolg libre de la corrupción, está sentado al sur del camino, debajo de {area:421}. Solo le habla a un fúrbolg, y {item:5462} te convierte en uno.",

	-- Step 101: Ran Bloodtooth
	-- {npc:3696} Ran Bloodtooth · {npc:3897} Krolg
	["{npc:3696} and his guards camp just east of {npc:3897}.\nCareful: Wolves and spiders roam near the camp and can join a fight. Some of the wolves come in pairs."] = "{npc:3696} y sus guardias acampan justo al este de {npc:3897}.\nCuidado: Cerca del campamento andan lobos y arañas que pueden sumarse a la pelea. Algunos lobos van de a dos.",
	-- {item:5388} Ran Bloodtooth's Skull · {npc:3696} Ran Bloodtooth
	["{item:5388}, from {npc:3696}"] = "{item:5388}, de {npc:3696}",

	-- Step 102: Warsong border camp
	["Warsong border camp"] = "",
	-- {npc:3696} Ran Bloodtooth · {zone:1413} Barrens
	-- plural, as words: Horde Grunts = {npc:11682} Horde Grunt · Horde Scouts = {npc:11680} Horde Scout
	["Follow the southern woods east from {npc:3696}: Horde Grunts (29-30) and Horde Scouts (26-28) patrol the southern approach to the {zone:1413} border and drop the swords and daggers."] = "",
	-- {item:279505} Jagged Orcish Sword
	-- plural, as words: Horde Grunts = {npc:11682} Horde Grunt
	["{item:279505}, from Horde Grunts"] = "",
	-- {item:279507} Curved Orcish Dagger
	-- plural, as words: Horde Scouts = {npc:11680} Horde Scout
	["{item:279507}, from Horde Scouts"] = "",

	-- Step 104: Shandrina
	-- {area:421} Mystral Lake · {npc:3955} Shandrina · {area:420} Silverwind Refuge · {area:416} Shrine of Aessina
	["North past {area:421} to {npc:3955} at {area:420}, then west along the southern hills to the {area:416}."] = "",

	-- Step 105: Melyria and Illiyana
	-- {npc:3897} Krolg · {area:416} Shrine of Aessina · {npc:3901} Illiyana
	["West from {npc:3897} along the southern hills to the {area:416}: Melyria and {npc:3901} stand together by it."] = "Al oeste desde {npc:3897} por las colinas del sur hasta {area:416}: Melyria y {npc:3901} están juntas a su lado.",

	-- Step 106: Illiyana
	-- {npc:3901} Illiyana
	["{npc:3901} stands beside Melyria."] = "{npc:3901} está junto a Melyria.",
	-- {npc:3901} Illiyana · {item:5461} Branch of Cenarius
	["{npc:3901}: the {item:5461}"] = "{npc:3901}: la {item:5461}",

	-- Step 107: The Branch of Cenarius, taken alone
	-- {quest:1031} The Branch of Cenarius
	["{quest:1031}, taken alone"] = "{quest:1031}, aceptada en solitario",
	-- {quest:1031} The Branch of Cenarius · {npc:4619} Geltharis
	["Not grouped? {quest:1031} ({npc:4619}, 32) is a fight for a group at this level: abandon it, the route doesn't come back for it."] = "¿No vas en grupo? {quest:1031} ({npc:4619}, 32) es una pelea para un grupo a este nivel: abandónala, la ruta no vuelve por ella.",

	-- Step 108: Insane Druids, taken alone
	-- {quest:1012} Insane Druids
	["{quest:1012}, taken alone"] = "{quest:1012}, aceptada en solitario",
	-- {quest:1012} Insane Druids · {area:432} The Dor'Danil Barrow Den
	["Not grouped? {quest:1012} (the {area:432}) is a fight for a group at this level: abandon it, the route doesn't come back for it."] = "¿No vas en grupo? {quest:1012} ({area:432}) es una pelea para un grupo a este nivel: abandónala, la ruta no vuelve por ella.",

	-- Step 109: Delgren the Purifier
	-- {npc:3663} Delgren the Purifier · {quest:967} The Tower of Althalaxx · {zone:1439} Darkshore
	["{npc:3663}: {quest:967}, if you still carry it from {zone:1439}"] = "{npc:3663}: {quest:967}, si todavía la llevas desde {zone:1439}",

	-- Step 110: Delgren the Purifier
	-- {area:413} Maestra's Post
	["North to {area:413}."] = "Al norte hasta {area:413}.",
	-- {npc:3661} Balthule Shadowstrike · {area:442} Auberdine
	["For {npc:3661} north of {area:442}, right off your flight back"] = "",

	-- Step 111: Dal Bloodclaw
	-- {area:413} Maestra's Post · {area:415} Astranaar · {npc:3987} Dal Bloodclaw
	["From {area:413}, east to the Thistlefur camp north of {area:415}: {npc:3987} leads the furbolgs there. Then south to {area:415}.\nCareful: The furbolgs near him usually join in when he is pulled. Killing the ones along his path first lets you fight him alone."] = "Desde {area:413}, al este hasta el campamento Cardopelo al norte de {area:415}: {npc:3987} dirige allí a los fúrbolgs. Luego al sur hasta {area:415}.\nCuidado: Los fúrbolgs cercanos suelen sumarse cuando lo atraes. Si primero matas a los que están en su camino, podrás pelear con él solo.",

	-- Step 112: Astranaar
	-- {area:413} Maestra's Post · {area:415} Astranaar · {npc:3691} Raene Wolfrunner
	["Back east along the road from {area:413} to {area:415}: {npc:3691} in the inn, the flight master at the west end."] = "De vuelta al este por el camino desde {area:413} hasta {area:415}: {npc:3691} en la posada, y el maestro de vuelo en el extremo oeste.",

	-- Step 113: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "Vuela a {area:442}",
	-- {area:415} Astranaar
	["{area:415} flight master"] = "Maestro de vuelo de {area:415}",

	-- Step 114: Balthule Shadowstrike
	-- {area:442} Auberdine · {npc:3661} Balthule Shadowstrike · {area:444} Tower of Althalaxx
	["Head north-east up the road from {area:442} to {npc:3661} outside the {area:444}."] = "",
	-- {npc:3660} Athrikus Narassin
	["{npc:3660} stands inside the tower right beside him"] = "",

	-- Step 115: The Tower of Althalaxx
	-- {area:444} Tower of Althalaxx · {npc:3660} Athrikus Narassin · {npc:3661} Balthule Shadowstrike
	["Clear into the {area:444} for {npc:3660} (31) and take his head back to {npc:3661} outside."] = "",
	-- {npc:3663} Delgren the Purifier · {area:413} Maestra's Post · {zone:1440} Ashenvale
	["For {npc:3663} at {area:413} on your next {zone:1440} visit: keep it"] = "",

	-- Step 117: Caitlin Grassman
	-- {npc:1480} Caitlin Grassman
	["Off the boat, {npc:1480} stands beside Menethil's inn, on the way to the flight master."] = "Al bajar del barco, {npc:1480} está junto a la posada de Menethil, de camino al maestro de vuelo.",

	-- Step 118: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Vuela a {area:1537}",
	-- {npc:1571} Shellei Brondir
	["{npc:1571} is the flight master by Menethil's inn."] = "{npc:1571} es la maestra de vuelo junto a la posada de Menethil.",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "Maestro de vuelo de {area:150}",

	-- Step 120: High Explorer Magellas
	-- {quest:98824} Prehistoric Prism · {npc:5387} High Explorer Magellas · {object:32356} Hall of Explorers (no name in this language: may be words) · {object:32372} Great Forge (no name in this language: may be words)
	["{quest:98824}: {npc:5387} stands in the {object:32356}, north-east of the {object:32372}."] = "{quest:98824}: {npc:5387} está en {object:32356}, al noreste de {object:32372}.",

	-- Step 121: Ironforge priests
	-- {zone:1455} Ironforge
	["{zone:1455} priests"] = "Sacerdotes de {zone:1455}",
	-- {npc:11406} High Priest Rohan · {npc:258785} High Priestess Mims · {object:32386} Hall of Mysteries (no name in this language: may be words) · {object:32362} Mystic Ward (no name in this language: may be words)
	["{npc:11406} and {npc:258785} are in the {object:32386}, in the {object:32362}."] = "{npc:11406} y {npc:258785} están en {object:32386}, en {object:32362}.",

	-- Step 122: Sara Balloo
	-- {area:880} Thandol Span · {npc:2695} Sara Balloo · {zone:1455} Ironforge
	["Sully Balloo's letter, from the {area:880}: {npc:2695} takes it here in {zone:1455}."] = "La carta de Sully Balloo, de {area:880}: {npc:2695} la recibe aquí, en {zone:1455}.",
	-- {npc:2695} Sara Balloo · {zone:1455} Ironforge
	["{npc:2695}: for King Magni, on the same {zone:1455} stop"] = "{npc:2695}: para el rey Magni, en la misma parada de {zone:1455}",

	-- Step 123: King Magni Bronzebeard
	-- {npc:2784} King Magni Bronzebeard · {object:171709} High Seat
	["{npc:2784} holds court in the {object:171709}."] = "{npc:2784} preside su corte en el {object:171709}.",
	-- {npc:2784} King Magni Bronzebeard · {npc:2790} Grand Mason Marblesten · {zone:1455} Ironforge
	["{npc:2784}: for {npc:2790}, next door in {zone:1455}"] = "",

	-- Step 124: Grand Mason Marblesten
	-- {npc:2790} Grand Mason Marblesten · {object:32362} Mystic Ward (no name in this language: may be words) · {item:4521} Alterac Granite · {area:271} Southshore · {zone:1417} Arathi Highlands
	["{npc:2790} stands in the Commons, near the {object:32362} entrance: his {item:4521} lies on the road out of {area:271} in the {zone:1417} guide."] = "",
	-- {npc:2790} Grand Mason Marblesten · {zone:1416} Alterac Mountains
	["{npc:2790}: keep it for the {zone:1416} trip in 30-40/05"] = "",

	-- Step 125: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Tranvía a {zone:1453}",

	-- Step 126: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["{npc:1646} stands in the {object:2098}."] = "{npc:1646} está en {object:2098}.",
	-- {npc:1646} Baros Alexston · {quest:97914} Expanding Horizons · {npc:3649} Thundris Windweaver
	["{npc:1646}: {quest:97914}, {npc:3649}'s letter, if you still carry it"] = "{npc:1646}: {quest:97914}, la carta de {npc:3649}, si todavía la llevas",

	-- Step 127: Grimand Elmore
	-- {object:28027} Dwarven District · {npc:1416} Grimand Elmore
	["The tram comes in at the {object:28027}: {npc:1416} works at the forge there."] = "El tranvía llega a {object:28027}: {npc:1416} trabaja en la forja de ahí.",
	-- {npc:1416} Grimand Elmore · {quest:322} Blessed Arm · {npc:1217} Glorin Steelbrow
	["{npc:1416}: {quest:322}, from {npc:1217} in Menethil"] = "{npc:1416}: {quest:322}, de {npc:1217} en Menethil",

	-- Step 128: Cathedral of Light
	["Cathedral of Light"] = "Cathedral of Light",
	-- {area:2257} Deeprun Tram · {object:171524} Tinker Town · {zone:1453} Stormwind · {object:28027} Dwarven District · {object:2098} Cathedral Square
	["Take the {area:2257} from {object:171524} to {zone:1453}'s {object:28027}, then walk to the {object:2098}."] = "Toma {area:2257} desde {object:171524} hasta {object:28027} de {zone:1453} y luego camina hasta {object:2098}.",
	-- {npc:4982} Thomas
	["{npc:4982}, in the Cathedral of Light"] = "{npc:4982}, en la catedral",

	-- Step 129: Archbishop Benedictus
	-- {quest:293} Cleansing the Eye · {npc:1217} Glorin Steelbrow · {npc:1284} Archbishop Benedictus
	["{quest:293}, from {npc:1217} in Menethil: {npc:1284} stands in the Cathedral of Light."] = "{quest:293}, de {npc:1217} en Menethil: {npc:1284} está en la Catedral de la Luz.",

	-- Step 130: Stormwind Keep
	-- {quest:337} An Old History Book · {zone:1431} Duskwood
	["Only if you looted {quest:337} in {zone:1431}"] = "Solo si obtuviste {quest:337} en {zone:1431}",

	-- Step 131: Lord Grayson Shadowbreaker
	-- {npc:928} Lord Grayson Shadowbreaker
	["Back to the Cathedral of Light: {npc:928} stands inside."] = "De vuelta a la catedral: {npc:928} está dentro.",
	-- {npc:2228} Lieutenant Farren Orinelle · {area:271} Southshore
	["For {npc:2228} in {area:271}: keep it"] = "Para {npc:2228} en {area:271}: guárdalo",

	-- Step 132: Warden Thelwater
	-- {area:717} Stockade · {npc:1719} Warden Thelwater · {object:2098} Cathedral Square
	["For your {area:717} run: {npc:1719} keeps the {area:717}'s gate, south of the {object:2098}."] = "Para tu recorrido por {area:717}: {npc:1719} custodia la puerta de {area:717}, al sur de {object:2098}.",

	-- Step 133: Warden Thelwater
	-- {npc:1719} Warden Thelwater · {quest:389} Bazil Thredd · {npc:1646} Baros Alexston
	["{npc:1719}: {quest:389}, from {npc:1646}"] = "{npc:1719}: {quest:389}, de {npc:1646}",

	-- Step 135: Stockade
	-- {area:717} Stockade · {npc:1719} Warden Thelwater · {object:2098} Cathedral Square · {npc:1663} Dextren Ward · {quest:389} Bazil Thredd
	["{area:717} is a dungeon for a group of five, about levels 23 to 29, and a run takes under an hour. Its gate is {npc:1719}'s, south of the {object:2098}.\nInside: the Defias prisoners, convicts and insurgents for Thelwater, {npc:1663}'s hand for Millstipe, and {quest:389} at the far end."] = "{area:717} es una mazmorra para un grupo de cinco, de nivel 23 a 29 más o menos, y un recorrido dura menos de una hora. Su puerta es la de {npc:1719}, al sur de {object:2098}.\nAdentro: los prisioneros, convictos e insurgentes Defias para Thelwater, la mano de {npc:1663} para Millstipe, y {quest:389} al fondo.",

	-- Step 136: Warden Thelwater
	-- {npc:1719} Warden Thelwater
	["{npc:1719}, at the gate"] = "{npc:1719}, en la puerta",

	-- Step 138: Jorgen and Elling Trias
	-- {npc:4959} Jorgen · {npc:482} Elling Trias
	["{npc:4959} and {npc:482}"] = "{npc:4959} y {npc:482}",
	-- {npc:482} Elling Trias · {object:2096} Trade District
	["{npc:482}, the cheese shop in the {object:2096}"] = "{npc:482}, la quesería de {object:2096}",

	-- Step 139: Trade District
	-- {area:42} Darkshire
	["Next: fly to {area:42}."] = "Siguiente: vuela a {area:42}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Alexston's reply, if you still carry it (the route hands it in on 03-darkshore-return's first {area:442} stop)"] = "La respuesta de Alexston, si todavía la llevas (la ruta la entrega en la primera parada en {area:442} de 03-darkshore-return)",
	-- ["Back through the portal to {area:702} and fly to {area:442} for the boat."] = "De vuelta por el portal a {area:702} y vuela a {area:442} por el barco.",
	-- ["Cast {spell:18960}. With both half pendants in your bags, stand by the {area:2362} on the north-west shore of the lake and use a half to join them, then go to {npc:11802} in {area:2361}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Lanza {spell:18960}. Con las dos mitades del colgante en tus bolsas, párate junto a {area:2362}, en la orilla noroeste del lago, y usa una mitad para unirlas; luego ve con {npc:11802} en {area:2361}. {npc:11802} está en el piso de arriba de su edificio: sube por adentro, la flecha no distingue los pisos.",
	-- ["East from {npc:1244}: the Crimson Whelps (25-26) nest in the hills north-east of the {area:1036}, and the Highland Razormaws (27-28) hunt the highlands north of them, towards {area:205}. The Perfect Razormaw Eggs lie in the raptors' nests.\nCareful: {quest:98283}, an elite raptor, prowls the hills north of the whelps, and Ados, an elite {npc:270892} guardian, stands at the {area:1038}: give both room. The Dragonmaw east of {npc:270637} are elite too."] = "Al este desde {npc:1244}: las crías carmesí (25-26) anidan en las colinas al noreste de {area:1036}, y los Tajobuche de las Tierras Altas (27-28) cazan en las tierras altas al norte de ellas, hacia {area:205}. Los huevos de Tajobuche perfectos están en los nidos de los raptores.\nCuidado: {quest:98283}, un raptor élite, merodea las colinas al norte de las crías, y Ados, un guardián {npc:270892} élite, está en {area:1038}: dales espacio a los dos. Los Dragonmaw al este de {npc:270637} también son élite.",
	-- ["For the Dragonmaw catapult, on the {zone:1437} loop of 30-40/01-hillsbrad-foothills"] = "Para la catapulta Faucedraco, en el circuito de {zone:1437} de 30-40/01-hillsbrad-foothills",
	-- ["From {area:442}'s flight master, a short flight over the water to {area:702}."] = "Desde el maestro de vuelo de {area:442}, un vuelo corto sobre el agua hasta {area:702}.",
	-- ["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road: {npc:2104} stands on the top floor of {area:2103}, {npc:1217} in the {area:2104} south of it, {npc:2094} by the docks on the way to the boat."] = "Usa la piedra de hogar para volver a {area:150} si la vinculaste en {area:2104}, o camina al oeste por el camino: {npc:2104} está en el piso de arriba de {area:2103}, {npc:1217} en {area:2104}, al sur, y {npc:2094} junto a los muelles, de camino al barco.",
	-- ["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road: {npc:2104} stands on the top floor of {area:2103}, {npc:2094} by the docks on the way to the boat."] = "Usa la piedra de hogar para volver a {area:150} si la vinculaste en {area:2104}, o camina al oeste por el camino: {npc:2104} está en el piso de arriba de {area:2103}, y {npc:2094} junto a los muelles, de camino al barco.",
	-- ["In the river under the Arathi end of the span, a {item:4433} lies on the bottom: {npc:2695} in {zone:1455}, at the end of this guide, takes it."] = "En el río, debajo del extremo de Arathi del puente, hay un {item:4433} en el fondo: {npc:2695}, en {zone:1455}, al final de esta guía, lo recibe.",
	-- ["Razormaw Incisors: from the raptors by the {area:1038}, on the {zone:1437} loop of 30-40/01-hillsbrad-foothills"] = "Incisivos Tajobuche: de los raptores junto a {area:1038}, en el circuito de {zone:1437} de 30-40/01-hillsbrad-foothills",
	-- ["South from {npc:3987}'s camp to {area:415}: {npc:3691} in the inn, the flight master at the west end."] = "Al sur desde el campamento de {npc:3987} hasta {area:415}: {npc:3691} en la posada, el maestro de vuelo en el extremo oeste.",
	-- ["South-east along the road to {area:415}: {npc:3691} in the inn, the flight master at the west end."] = "Al sureste por el camino hasta {area:415}: {npc:3691} en la posada, el maestro de vuelo en el extremo oeste.",
	-- ["Take the tunnel into the {area:419}; the tome lies in the ruins at its west end. Careful: Terrowulf Fleshrippers and Shadow Weavers (28-30) stand in tight packs around the tome, and the {npc:3792}, a level 32 rare, walks the vale. Pull the wolves one at a time from the tunnel and let the Packlord pass first."] = "Toma el túnel hacia {area:419}; el tomo está en las ruinas de su extremo oeste. Cuidado: los desgarradores y tejesombras Luporror (28-30) están en manadas cerradas alrededor del tomo, y el {npc:3792}, una criatura rara de nivel 32, recorre el valle. Atrae a los lobos de uno en uno desde el túnel y deja pasar primero al Señor de la manada.",
	-- ["The Forsaken's camp lies in the woods south of {area:2358}.\nRusty chests lie around the Shadethicket furbolg camps west of the Forsaken; open them until one holds the pommel.\nCareful: Non-elite Forsaken of about level 28-30 guard the camp. Some of them are stealthed, and the ones around the table often aggro together."] = "El campamento de los Renegados está en el bosque al sur de {area:2358}.\nHay cofres oxidados alrededor de los campamentos de fúrbolgs Sombramatorral al oeste de los Renegados; ábrelos hasta que uno tenga el pomo.\nCuidado: Renegados no élite de nivel 28-30 más o menos vigilan el campamento. Algunos están en sigilo, y los que rodean la mesa suelen atacar juntos.",
	-- ["The Goaz Warders stand just west of Whelgar's camp: use the {item:279996} he gave you beside one.\n{npc:270892} is elite: grouping up is advised."] = "Los celadores de Goaz están justo al oeste del campamento de Whelgar: usa {item:279996} que te dio junto a uno.\n{npc:270892} es élite: se recomienda agruparse.",
	-- ["The captain walks the deck of the wrecked ship; his strongbox sits in the hold."] = "El capitán recorre la cubierta del barco naufragado; su caja fuerte está en la bodega.",
	-- ["The relics lie in the dig itself. {npc:1353}, a big Razormaw, prowls the raptor valley just west of it."] = "Las reliquias están en la propia excavación. {npc:1353}, un gran Tajobuche, merodea por el valle de raptores justo al oeste.",
	-- ["The relics lie in the dig itself. {npc:1353}, a big Razormaw, prowls the raptor valley just west of it.\nGoaz Warders (elite, 32) stand among the relics and the {object:331}: pull them away one at a time, or work around them."] = "Las reliquias están en la propia excavación. {npc:1353}, un gran Tajobuche, merodea por el valle de los raptores justo al oeste.\nLos celadores de Goaz (élite, 32) están entre las reliquias y {object:331}: apártalos de a uno, o rodéalos.",
	-- ["The relics lie in the dig itself. {npc:1353}, a big Razormaw, prowls the raptor valley just west of it.\nGoaz Warders (elite, 32) stand among the relics and the {object:331}: work around them; don't pull them."] = "Las reliquias están en la propia excavación. {npc:1353}, un gran Tajobuche, merodea por el valle de los raptores justo al oeste.\nLos celadores de Goaz (élite, 32) están entre las reliquias y {object:331}: rodéalos; no los atraigas.",
	-- ["Through the pink portal at {area:702}, up into {zone:1457}."] = "Por el portal rosa de {area:702}, sube a {zone:1457}.",
	-- ["{area:2358}, the Night Elf outpost at the eastern end of the road: {npc:3848} stands there."] = "{area:2358}, el puesto de los elfos de la noche en el extremo este del camino: allí está {npc:3848}.",
	-- ["{item:15885}: join the two halves"] = "{item:15885}: une las dos mitades",
	-- ["{item:5520}, in {object:19877}"] = "{item:5520}, en el {object:19877}",
	-- ["{npc:1075} stands beside {npc:1071} in the dwarves' camp at {area:205}, east of the road; keep out of the {object:147516} ruins west of it, where Modr (32, elite) walks."] = "{npc:1075} está junto a {npc:1071} en el campamento de los enanos de {area:205}, al este del camino; no entres en las ruinas Hierro Negro al oeste, donde anda Modr (32, élite).",
	-- ["{npc:1217}, in the {area:2104}"] = "{npc:1217}, en {area:2104}",
	-- ["{npc:2094}, by the docks, on the way to the boat"] = "{npc:2094}, junto a los muelles, de camino al barco",
	-- ["{npc:2094}: the crate for {npc:270637}, on the {zone:1437} loop of the {zone:1424} guide"] = "{npc:2094}: la caja para {npc:270637}, en el circuito de {zone:1437} de la guía de {zone:1424}",
	-- ["{npc:2097}, by the north gate: {npc:1071} takes it on 30-40/01-hillsbrad-foothills' {area:205} stop"] = "{npc:2097}, junto a la puerta norte: la recibe {npc:1071} en la parada de {area:205} de 30-40/01-hillsbrad-foothills",
	-- ["{npc:270844}, beside him"] = "{npc:270844}, junto a él",
	-- ["{npc:270844}, beside {npc:2094} by the docks"] = "{npc:270844}, junto a {npc:2094}, cerca de los muelles",
	-- ["{npc:3691}, in the inn"] = "{npc:3691}, en la posada",
	-- ["{npc:3691}: {quest:1025}, the Foulweald on the way to {npc:3897}"] = "{npc:3691}: {quest:1025}, los Malahoja de camino a {npc:3897}",
	-- ["{npc:3691}: {quest:1054}, {npc:3987} on the way back from {area:413}"] = "{npc:3691}: {quest:1054}, {npc:3987} de vuelta de {area:413}",
	-- ["{npc:3693} stands by the flight master."] = "{npc:3693} está junto al maestro de vuelo.",
	-- ["{npc:3845} stands by {area:415}'s flight master."] = "{npc:3845} está junto al maestro de vuelo de {area:415}.",
	-- ["{npc:3880}: for {npc:8026} in {zone:1457}, a hop from {area:442} on the way to the boat"] = "{npc:3880}: para {npc:8026} en {zone:1457}, a un salto de {area:442} de camino al barco",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}, just north of the road to {npc:3897}. Befouled Water Elementals wade in the lake; {npc:12759}, a level 27 water elemental, walks among them and drops the bracers too."] = "{npc:3885} está en {area:420}, en la orilla este de {area:421}, justo al norte del camino hacia {npc:3897}. Los elementales de agua podrida vadean el lago; {npc:12759}, un elemental de agua de nivel 27, anda entre ellos y también suelta los brazales.",
	-- ["{npc:3897}, a furbolg untouched by the corruption, sits south of the road below {area:421}."] = "{npc:3897}, un fúrbolg libre de la corrupción, está sentado al sur del camino, debajo de {area:421}.",
	-- ["{npc:3897}, a furbolg untouched by the corruption, sits south of the road below {area:421}. Use {item:5462} near him first: he only speaks to you in furbolg form."] = "{npc:3897}, un fúrbolg libre de la corrupción, está sentado al sur del camino, debajo de {area:421}. Primero usa {item:5462} cerca de él: solo te habla si estás en forma de fúrbolg.",
	-- ["{npc:4619} leads the {area:429} satyrs; he carries the branch."] = "{npc:4619} dirige a los sátiros de {area:429}; él lleva la rama.",
	-- ["{npc:8026} stands on the {area:1660} in the north of the city; {object:19877} is in the south of it."] = "{npc:8026} está en {area:1660}, en el norte de la ciudad; el {object:19877} está en el sur.",
	-- ["{npc:8026}: for {npc:3453} in {area:392}, on your {zone:1445} trip at about 33 (30-40)"] = "{npc:8026}: para {npc:3453} en {area:392}, en tu viaje a {zone:1445} cerca del nivel 33 (30-40)",
	-- ["{quest:98246}: the Razormaw eggs, on the same loop"] = "{quest:98246}: los huevos Tajobuche, en el mismo circuito",
	-- ["{quest:98283}, an elite raptor, on the {zone:1437} loop of 30-40/01-hillsbrad-foothills"] = "{quest:98283}, un raptor élite, en el circuito de {zone:1437} de 30-40/01-hillsbrad-foothills",
	-- ["{quest:98283}, an elite raptor, on the {zone:1437} loop of the {zone:1424} guide"] = "{quest:98283}, un raptor élite, en el circuito de {zone:1437} de la guía de {zone:1424}",
}
