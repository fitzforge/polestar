-- Spanish (Latin America) (esMX): the guide forever/horde/40-50/01b-riverglades (forever/horde/40-50/01b-riverglades.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16743} Rog'mar
	["About 70 quests in Forever's new zone, from the fort of {area:16743}."] = "Unas 70 misiones en la nueva zona de Forever, desde el fuerte de {area:16743}.",

	-- Step 1: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "Vuela a {area:340}",
	-- {zone:2548} Riverglades · {area:3} Badlands · {area:75} Stonard · {area:340} Kargath
	["The {zone:2548} lie south of the {area:3}. Fly from {area:75} to {area:340}: the way down into the zone starts there."] = "{zone:2548} están al sur de {area:3}. Vuela de {area:75} a {area:340}: el camino de bajada a la zona empieza ahí.",
	-- {area:75} Stonard
	["{area:75} flight master"] = "Maestro de vuelo de {area:75}",

	-- Step 2: Into the Riverglades
	-- {area:16591} Riverglades
	["Into the {area:16591}"] = "A {area:16591}",
	-- {area:16591} Riverglades · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {area:16743} Rog'mar
	["New in Forever: this guide follows what players did in the {area:16591}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nFrom {area:340}, ride south-east across the {area:3} to the zone's southern edge: the pass of {area:16685} leads down into the {area:16591}. {area:16743}, the Horde's fort, stands in the middle of the zone, east along the valley."] = "Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {area:16591}. Si un paso está mal, avísanos en el Discord o GitHub de Polestar e indica el paso.\nDesde {area:340}, cabalga al sureste por {area:3} hasta el borde sur de la zona: el paso de {area:16685} baja a {area:16591}. {area:16743}, el fuerte de la Horda, está en el centro de la zona, al este por el valle.",

	-- Step 3: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Vuela a {area:484}",
	-- {zone:2548} Riverglades · {zone:1446} Tanaris · {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port · {area:484} Freewind Post · {zone:1441} Thousand Needles · {area:439} Shimmering Flats · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud
	["New in Forever: this guide follows what players did in the {zone:2548}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nThe {zone:2548} lie across the sea from {zone:1446}: a goblin boat sails from {area:977}, north-east of {area:976}, to {area:16727}. Fly to {area:484} in {zone:1441} and head south-east through the {area:439} to {area:976}. (If you already know {area:340} in the {area:3}, the way in through {area:16685} works too.)"] = "Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {zone:2548}. Si un paso está mal, avísanos en el Discord o GitHub de Polestar e indica el paso.\n{zone:2548} están al otro lado del mar desde {zone:1446}: un barco goblin zarpa de {area:977}, al noreste de {area:976}, hacia {area:16727}. Vuela a {area:484} en {zone:1441} y ve al sureste por {area:439} hasta {area:976}. (Si ya conoces {area:340} en {area:3}, la entrada por {area:16685} también sirve.)",

	-- Step 4: Gadgetzan
	-- {area:976} Gadgetzan
	["Learn {area:976}'s flight path: it saves the ride next time."] = "Aprende la ruta de vuelo de {area:976}: te ahorra el viaje la próxima vez.",

	-- Step 5: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Barco a {area:16727}",
	-- {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port
	["{area:977} is on the coast north-east of {area:976}: wait on the pier for the goblin boat to {area:16727}."] = "{area:977} está en la costa al noreste de {area:976}: espera en el muelle el barco goblin a {area:16727}.",

	-- Step 6: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark
	["New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{npc:255897} keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort."] = "Nuevo en Forever: si un paso está mal, avísanos en el Discord o GitHub de Polestar e indica el paso.\n{npc:255897} tiene un puesto en el extremo oeste de los muelles. Los demás encargos del puerto son para más adelante en esta guía: esta caja va al fuerte de la Horda.",
	-- {quest:95062} Frazzlespark's Crate · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95062}: for {npc:256418} in {area:16743}"] = "{quest:95062}: para {npc:256418} en {area:16743}",

	-- Step 7: Sleebo Fizzlespout's workshop
	-- {npc:263367} Sleebo Fizzlespout
	["{npc:263367}'s workshop"] = "El taller de {npc:263367}",
	-- {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["West up the road from the port: {npc:263367} has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Al oeste, subiendo por el camino desde el puerto: {npc:263367} tiene su taller en la colina. Los respiraderos de gas están en la ciénaga al suroeste, en tu primera cacería para {npc:258031}.",

	-- Step 8: Rog'mar
	-- {area:16743} Rog'mar · {npc:258031} Neza Bloodsnout · {npc:256657} Kreza Darkthorn · {npc:256418} Krom'rosh · {npc:255993} Grakna · {npc:256675} Innkeeper Toka · {npc:263190} Tan'jani
	["West to {area:16743}, the Horde's fort in the middle of the zone. {npc:258031} stands on its east side, {npc:256657} and {npc:256418} in the middle with {npc:255993}, the wind rider master; {npc:256675} and {npc:263190} on the west side."] = "Al oeste hasta {area:16743}, el fuerte de la Horda en el centro de la zona. {npc:258031} está en el lado este, {npc:256657} y {npc:256418} en el centro con {npc:255993}, la maestra de jinetes del viento; {npc:256675} y {npc:263190} en el lado oeste.",
	-- {npc:256418} Krom'rosh · {object:3202} Grom'gol (no name in this language: may be words)
	["{npc:256418}: Aggro'gosh's report from {object:3202}, if you carry it"] = "{npc:256418}: el informe de Aggro'gosh desde {object:3202}, si lo llevas",
	-- {npc:255993} Grakna
	["{npc:255993}, in the middle of the fort"] = "{npc:255993}, en el centro del fuerte",

	-- Step 9: Krom'rosh
	-- {npc:256418} Krom'rosh
	["Frazzlespark's crate from the port goes to {npc:256418}, in the middle of the fort."] = "La caja de Frazzlespark del puerto va para {npc:256418}, en el centro del fuerte.",

	-- Step 10: Sleebo Fizzlespout's workshop
	-- {area:16727} Powderfuse Port · {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["East of Rog'mar, on the hill above the road to {area:16727}: {npc:263367} has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Al este de Rog'mar, en la colina sobre el camino a {area:16727}: {npc:263367} tiene ahí su taller. Los respiraderos de gas están en la ciénaga al suroeste, en tu primera cacería para {npc:258031}.",

	-- Step 11: The plains and the marsh
	["The plains and the marsh"] = "Las llanuras y la ciénaga",
	-- {area:16729} Terral's Watch · {quest:96103} A Feast for Buzzards
	-- plural, as words: Low Plains Buzzards = {npc:263343} Low Plains Buzzard
	["South-east of Rog'mar the plains run down to {area:16729}. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts {quest:96103}), and the marsh vents are just past it."] = "Al sureste de Rog'mar, las llanuras bajan hasta {area:16729}. Las Águilas ratoneras de las bajas llanuras vuelan en círculos por todas partes; un cadáver descarnado está en la hierba (su cráneo inicia {quest:96103}), y los respiraderos de la ciénaga están justo después.",

	-- Step 12: Sleebo Fizzlespout
	-- {npc:263367} Sleebo Fizzlespout
	["North-east to the workshop. {npc:263367}'s stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten."] = "Al noreste hasta el taller. La prueba de resistencia de {npc:263367} es un combate contra su G45-B4G junto al taller: entrega la misión cuando lo venzas.",
	["the stress test: beat G45-B4G beside the workshop"] = "la prueba de resistencia: vence a G45-B4G junto al taller",

	-- Step 13: Neza Bloodsnout
	-- {area:16743} Rog'mar
	["West back to {area:16743}'s east side."] = "Regresa al oeste, al lado este de {area:16743}.",

	-- Step 14: The vipers and the tallstriders
	["The vipers and the tallstriders"] = "Las víboras y los zancaaltos",
	-- {npc:257079} Cavalry Scout Alturin · {area:16729} Terral's Watch · {area:16725} Wheeler's Grange
	-- plural, as words: Glade Vipers = {npc:263307} Glade Viper · Roving Tallstriders = {npc:263348} Roving Tallstrider
	["The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. {npc:257079}, an Alliance elite (level 45), rides the road from {area:16729} to {area:16725} along the grass's south-west edge: keep clear of him."] = "Las víboras del claro se esconden en la hierba alta al sureste del pueblo; los zancaaltos errantes pastan a su lado. {npc:257079}, un élite de la Alianza (nivel 45), recorre a caballo el camino de {area:16729} a {area:16725} por el borde suroeste de la hierba: mantente lejos de él.",

	-- Step 16: King of the Wild Plains
	-- {npc:263315} Ombassa · {area:16743} Rog'mar
	["{npc:263315}, an elite lion (level 41), prowls the plains south of {area:16743}, where the lions are: grouping up is advised."] = "{npc:263315}, un león élite (nivel 41), merodea por las llanuras al sur de {area:16743}, donde están los leones: se recomienda formar un grupo.",

	-- Step 17: The lions
	["The lions"] = "Los leones",
	-- {area:16743} Rog'mar · {npc:263315} Ombassa · {npc:263380} Ghostmaw · {npc:257079} Cavalry Scout Alturin
	["The Wildplains lions roam the plains south-east of {area:16743}. Stay along this eastern loop away from {npc:263315} (41, elite) around 59.6,53.2, {npc:263380} along the river, and {npc:257079} to the north-west."] = "",

	-- Step 20: Neza Bloodsnout's elites
	-- {npc:258031} Neza Bloodsnout
	["{npc:258031}'s elites"] = "Los élites de {npc:258031}",

	-- Step 21: Snargl's Snout
	-- {npc:255906} Snargl · {area:16737} Bristle Hills
	["{npc:255906} is an elite gnoll (level 40) who roams the south-western camps of the {area:16737}: grouping up is advised."] = "{npc:255906} es un gnoll élite (nivel 40) que recorre los campamentos del suroeste de {area:16737}: se recomienda ir en grupo.",

	-- Step 23: Turner's Logging Camp
	-- {npc:263380} Ghostmaw
	-- plural, as words: Wood Bundles = {item:271629} Wood Bundle · Peasant Woodpiles = {object:645516} Peasant Woodpile · Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. {npc:263380}, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass."] = "Cruza el río al suroeste hasta el campamento maderero de la Alianza. Los leñadores llevan las hachas. Saquea Fardos de madera de las Pilas de leña de campesino alrededor del campamento y úsalos para fabricar Lanzas punzantes improvisadas. {npc:263380}, un élite (nivel 42), merodea por el río junto al campamento: si viene hacia ti, retrocede y déjalo pasar.",
	-- {item:271629} Wood Bundle
	-- plural, as words: Peasant Woodpiles = {object:645516} Peasant Woodpile
	["{item:271629}, from the Peasant Woodpiles"] = "{item:271629}, de las Pilas de leña de campesino",
	-- {item:271629} Wood Bundle
	-- plural, as words: Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["{item:271629}: fletch it into Makeshift Stickin' Spears"] = "{item:271629}: conviértelo en Lanzas punzantes improvisadas",

	-- Step 24: The Bristle Hills
	-- {area:16737} Bristle Hills
	["The {area:16737}"] = "{area:16737}",
	-- {area:16737} Bristle Hills · {npc:255906} Snargl
	["West into the {area:16737}: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps.\nCareful: {npc:255906}, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him."] = "Ve al oeste hacia {area:16737}: los gnolls Crestagrana acampan en las laderas y llevan el mineral robado. Avanza al suroeste por sus campamentos.\nCuidado: {npc:255906}, un gnoll élite (nivel 40), recorre los campamentos del suroeste: aleja a los gnolls de él.",

	-- Step 26: Meadowsbrook
	-- {area:16735} Meadowsbrook · {area:16744} Southern Watch · {npc:263380} Ghostmaw
	["East to {area:16735}, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. {area:16744}, the Alliance outpost on the road, has guards: pass south of it.\nCareful: {npc:263380}, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank."] = "Ve al este a {area:16735}, la granja de la Alianza junto al río: los peones trabajan los campos y las bolsas de pienso están junto a los graneros. {area:16744}, el puesto de la Alianza en el camino, tiene guardias: pasa al sur de él.\nCuidado: {npc:263380}, un élite (nivel 42), caza a lo largo del río junto a la granja: vigila la orilla.",

	-- Step 27: Rog'mar
	-- {area:16743} Rog'mar · {npc:263190} Tan'jani · {npc:256418} Krom'rosh · {npc:256655} Gorg · {npc:256657} Kreza Darkthorn · {npc:258031} Neza Bloodsnout
	["Back to {area:16743}, where your Hearthstone is set: {npc:263190} on the fort's west side first, then {npc:256418}, {npc:256655} by the cook fire, {npc:256657} and {npc:258031} on your way east through the fort."] = "Vuelve a {area:16743}, donde está vinculada tu Piedra de hogar: primero {npc:263190} en el lado oeste del fuerte, luego {npc:256418}, {npc:256655} junto a la fogata, {npc:256657} y {npc:258031} mientras cruzas el fuerte hacia el este.",
	-- {npc:263190} Tan'jani · {quest:95033} On the Other Side · {npc:8115} Witch Doctor Uzer'i · {area:1099} Camp Mojache · {zone:1444} Feralas
	-- was: ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033}, para {npc:8115} en {area:1099} en la guía de {zone:1444}"
	["{npc:263190}: {quest:95033} (min level 40), for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "",
	-- {npc:256655} Gorg
	["{npc:256655}, by the cook fire"] = "{npc:256655}, junto a la fogata",
	-- {quest:93976} The Goblin Trader · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:93976}: for {npc:255897} in {area:16727}, keep it"] = "{quest:93976}: para {npc:255897} en {area:16727}, consérvala",

	-- Step 29: WANTED: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16743} Rog'mar
	["{npc:263380} is an elite (level 42) who hunts along the river south-west of {area:16743}, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort."] = "{npc:263380} es un élite (nivel 42) que caza a lo largo del río al suroeste de {area:16743}, junto al campamento de Farholde al que vas después: se recomienda formar un grupo. El cartel cuelga en medio del fuerte.",
	-- {object:645164} WANTED! (no name in this language: may be words)
	["the {object:645164} poster"] = "el cartel de {object:645164}",

	-- Step 30: The training grounds
	["The training grounds"] = "El campo de entrenamiento",
	-- {npc:256655} Gorg · {item:265066} Hearty Stew · {npc:263380} Ghostmaw
	-- plural, as words: Rog'mar Trainees = {npc:256749} Rog'mar Trainee
	["North of the fort the Rog'mar Trainees drill: use {npc:256655}'s {item:265066} on them.\nCareful: {npc:263380}, an elite (level 42), can come up from the river south of the fort: let him pass."] = "Al norte del fuerte entrenan los aprendices de Rog'mar: usa {item:265066} de {npc:256655} sobre ellos.\nCuidado: {npc:263380}, un élite (nivel 42), puede subir desde el río al sur del fuerte: déjalo pasar.",

	-- Step 32: The river and the Farholde camp
	["The river and the Farholde camp"] = "El río y el campamento de Farholde",
	-- {npc:263190} Tan'jani · {npc:257079} Cavalry Scout Alturin · {npc:263380} Ghostmaw
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with {npc:263190}'s spears. The Alliance trains its scouts and priests at a camp on the far bank. {npc:257079}, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it.\nCareful: {npc:263380}, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass."] = "Al suroeste de Rog'mar, el río corre entre las granjas: empala a los Crocoliscos de agua dulce con las lanzas de {npc:263190}. La Alianza entrena a sus exploradores y sacerdotes en un campamento en la otra orilla. {npc:257079}, el élite de la Alianza, recorre el camino justo al este del campamento: aleja a los exploradores y sacerdotes de él.\nCuidado: {npc:263380}, un élite (nivel 42), caza a lo largo de este río: si viene hacia ti, retrocede y déjalo pasar.",
	-- {npc:263190} Tan'jani
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["{npc:263190}'s spears, on the Freshwater Crocolisks in the river"] = "las lanzas de {npc:263190}, en los cocodrilos de agua dulce del río",

	-- Step 36: Tran'gul
	-- {npc:256710} Tran'gul · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["{npc:256710} stands beside {npc:256418} in the middle of {area:16743}: now that the Farholde camp has had its lesson, he has work in {area:16723}."] = "{npc:256710} está junto a {npc:256418} en medio de {area:16743}: ahora que el campamento de Farholde recibió su lección, tiene trabajo en {area:16723}.",

	-- Step 37: Fuzzle
	-- {area:16723} Sunnyglade · {npc:259158} Fuzzle
	["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, waits in a cage at the arrow."] = "Al oeste de Rog'mar, el culto Crepuscular controla el pueblo granjero de {area:16723}. {npc:259158}, un kóbold que quiere salirse, espera en una jaula donde marca la flecha.",
	-- {quest:94961} Biting the Hand · {npc:259158} Fuzzle
	["{quest:94961}, {npc:259158} in his cage"] = "{quest:94961}, {npc:259158} en su jaula",

	-- Step 38: Sunnyglade
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade
	["The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them.\nCareful: {npc:256899}, an elite ogre (level 41), walks the western streets of {area:16723}, around 44-47,47-52. Pull the cultists out towards you and let him pass."] = "Los cultores llenan las calles y los campos; los Sombromantes del lado norte del pueblo llevan las misivas. Los huesos de dedo los sueltan todos.\nCuidado: {npc:256899}, un ogro élite (nivel 41), recorre las calles occidentales de {area:16723}, alrededor de 44-47,47-52. Atrae a los cultores hacia ti y déjalo pasar.",

	-- Step 39: Fuzzle
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["{npc:259158} wants out of {area:16723}: lead him west to his treasure at the edge of town and keep the cultists off him."] = "{npc:259158} quiere salir de {area:16723}: llévalo al oeste hasta su tesoro en el borde del pueblo y mantén a los cultistas lejos de él.",
	-- {npc:259158} Fuzzle
	["{npc:259158} in his cage"] = "{npc:259158} en su jaula",
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["lead {npc:259158} out of {area:16723} to his treasure, west of the town"] = "lleva a {npc:259158} fuera de {area:16723} hasta su tesoro, al oeste del pueblo",

	-- Step 40: Tran'gul
	-- {area:16743} Rog'mar
	["East back to {area:16743}."] = "Vuelve al este, a {area:16743}.",
	-- {quest:94727} Digging for Answers · {npc:260931} Clubtoe · {area:16723} Sunnyglade
	["{quest:94727}: for {npc:260931} in {area:16723}"] = "{quest:94727}: para {npc:260931} en {area:16723}",

	-- Step 41: Clubtoe
	-- {area:16723} Sunnyglade · {npc:260931} Clubtoe · {npc:256710} Tran'gul
	["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Otra vez al oeste a {area:16723}: {npc:260931}, un minero Crepuscular que quiere salir, espera dentro de la cueva bajo el borde este del pueblo, un piso por debajo de la calle. Convéncelo y luego entrega la misión de {npc:256710}; uno de los ogros desaparecidos está a unos pasos al oeste.",
	-- {npc:260931} Clubtoe
	["talk {npc:260931} round"] = "convence a {npc:260931}",
	-- {npc:261208} Twilight Brute
	["{npc:261208}, a few steps west"] = "{npc:261208}, a unos pasos al oeste",

	-- Step 42: The ritual grounds
	["The ritual grounds"] = "Los terrenos rituales",
	-- {area:16723} Sunnyglade · {npc:256899} Chogg'Zac
	["The ritualists and their empowered brutes gather at the ritual circles in the middle of {area:16723}: wreck five of the circles.\nCareful: {npc:256899}, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull."] = "Los ritualistas y sus brutos potenciados se reúnen en los círculos rituales en medio de {area:16723}: destruye cinco de los círculos.\nCuidado: {npc:256899}, el ogro élite (nivel 41), pasa por aquí desde las calles occidentales: búscalo antes de atraer a cada grupo.",
	-- plural, as words: Twilight Ritual Circles = {npc:262006} Twilight Ritual Circle
	["destroy 5 Twilight Ritual Circles"] = "destruye 5 Círculos rituales Crepusculares",

	-- Step 43: Armory of Sunnyglade
	-- {area:16723} Sunnyglade · {item:278868} Tremayne Family Blacksmithing Techniques · {npc:5819} Mirelle Tremayne · {zone:1458} Undercity
	["Just west of the ritual circles in {area:16723}'s forge: recover the {item:278868} for {npc:5819} in {zone:1458}."] = "",

	-- Step 45: Twilight No More!
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade · {npc:260931} Clubtoe · {quest:95420} Land of Giants · {npc:255829} Clugfist · {quest:94668} Bloodmaster's Ring · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised. {npc:260931} wants both his heads, and the rest of the zone's ogre story waits on them: {quest:95420}, {npc:255829}'s quests and the {quest:94668} in {area:16726}, then {npc:258570}'s camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out."] = "{npc:256899}, el ogro de dos cabezas del borde oeste de {area:16723}, es un élite (nivel 41): se recomienda ir en grupo. {npc:260931} quiere sus dos cabezas, y el resto de la historia de los ogros de la zona depende de ellas: {quest:95420}, las misiones de {npc:255829} y el {quest:94668} en {area:16726}, y luego el campamento de {npc:258570} en el oeste (unos 21.000 PX en total). Si lo omites, la guía deja eso fuera.",

	-- Step 46: Chogg'Zac
	["Clear the cultists around him first and come in with full health and mana."] = "Limpia primero a los cultistas que lo rodean y entra con la salud y el maná llenos.",

	-- Step 47: Clubtoe
	-- {quest:95418} Spread the Word · {npc:256710} Tran'gul · {area:16743} Rog'mar
	["{quest:95418}: for {npc:256710} in {area:16743}"] = "{quest:95418}: para {npc:256710} en {area:16743}",

	-- Step 48: Gelinda Coppergleam
	-- {area:16723} Sunnyglade · {npc:262399} Gelinda Coppergleam
	["South-west from {area:16723} into the Cinderscale dragonkin's hollow: {npc:262399}, a prospector who deals with both sides, camps by its mouth."] = "",

	-- Step 49: The Cinderscale hollow
	["The Cinderscale hollow"] = "La hondonada Escamaceniza",
	-- {item:271611} Cubic Draconia
	["The whelps nest all over the hollow; the warriors guard its back, by the {item:271611}. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group."] = "Las crías anidan por toda la hondonada; los guerreros custodian el fondo, junto a {item:271611}. Los guerreros son de nivel 41-42: atráelos de uno en uno. Scaldaron, un draco élite raro, también puede estar aquí: déjalo en paz a menos que tengas grupo.",

	-- Step 51: Tran'gul
	-- {area:16743} Rog'mar · {npc:260931} Clubtoe · {npc:256710} Tran'gul · {npc:255829} Clugfist
	["East back to {area:16743}: {npc:260931}'s word goes to {npc:256710}, and {npc:256710}'s to {npc:255829}, the ogres' chieftain."] = "Vuelve al este, a {area:16743}: el mensaje de {npc:260931} va para {npc:256710}, y el de {npc:256710}, para {npc:255829}, el jefe de los ogros.",
	-- {quest:95420} Land of Giants · {npc:255829} Clugfist · {area:16726} Bolder'ok
	["{quest:95420}: for {npc:255829} in {area:16726}"] = "{quest:95420}: para {npc:255829} en {area:16726}",

	-- Step 52: WANTED: Scoutmaster Vargas
	-- {npc:260211} Scoutmaster Vargas · {npc:256728} Na'zok · {npc:258031} Neza Bloodsnout
	["{npc:260211} is an elite (level 42) at the Alliance scouts' camp in the hills south-east of {npc:256728}, where you go next: grouping up is advised. The poster hangs in the middle of the fort; {npc:258031} takes the eye, later in this guide."] = "{npc:260211} es élite (nivel 42) en el campamento de exploradores de la Alianza, en las colinas al sureste de {npc:256728}, adonde vas después: se recomienda ir en grupo. El cartel cuelga en medio del fuerte; {npc:258031} recibe el ojo, más adelante en esta guía.",
	["the Wanted poster"] = "el cartel de Se busca",

	-- Step 53: Na'zok's camp
	-- {npc:256728} Na'zok
	["{npc:256728}'s camp"] = "Campamento de {npc:256728}",
	-- {area:16743} Rog'mar · {npc:256728} Na'zok
	["North-east from {area:16743} up into the hills: {npc:256728} watches the Paletusk boars from his camp."] = "Al noreste desde {area:16743}, subiendo a las colinas: {npc:256728} vigila a los jabalíes Colmillo Pálido desde su campamento.",

	-- Step 54: Bolder'ok
	-- {area:16726} Bolder'ok · {npc:255829} Clugfist
	["North-west to {area:16726}, the ogres' town. {npc:255829}, its chieftain, sits on the hill. The ogres are friendly while you leave them alone."] = "Al noroeste hacia {area:16726}, el pueblo de los ogros. {npc:255829}, su jefe, está sentado en la colina. Los ogros son amistosos mientras no los molestes.",

	-- Step 55: The Twilight ogres' camp
	["The Twilight ogres' camp"] = "El campamento de los ogros Crepusculares",
	-- {npc:256728} Na'zok · {npc:260973} Klunk · {item:269257} Skullbasher · {npc:260211} Scoutmaster Vargas
	-- plural, as words: Twilight Maulers = {npc:260968} Twilight Mauler · Farholde Ambushers = {npc:260023} Farholde Ambusher
	["The Twilight Maulers and Firecallers camp on the ridge east of {npc:256728}. {npc:260973}, who carries the {item:269257}, stands among them. Just south of the ogres, {npc:260211} (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him."] = "Los Machacadores Crepusculares y los Invocafuegos acampan en la cresta al este de {npc:256728}. {npc:260973}, que lleva {item:269257}, está entre ellos. Justo al sur de los ogros, {npc:260211} (un élite de la Alianza, nivel 42) y sus Emboscadores de Farholde ocupan el campamento de los exploradores: mantente al norte de él a menos que vengas con un grupo para enfrentarlo.",
	-- {item:269257} Skullbasher · {npc:260973} Klunk
	["{item:269257}, from {npc:260973}"] = "{item:269257}, de {npc:260973}",

	-- Step 57: The paletusks
	["The paletusks"] = "Los Colmillo Pálido",
	-- {npc:256728} Na'zok
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Mature Paletusks = {npc:255851} Mature Paletusk
	["South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with {npc:256728}'s staff to send them home; the Mature Paletusks around the hills drop the boar meat."] = "Al sur bajando las colinas, rodeando el lado oeste del campamento de exploradores de la Alianza: toca a los Colmillo Pálido jóvenes con el bastón de {npc:256728} para mandarlos a casa; los Colmillo Pálido maduros de las colinas sueltan la carne de jabalí.",
	-- {item:268521} Swineherd's Staff
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk
	["{item:268521}, on the Young Paletusks"] = "{item:268521}, en los Colmillo Pálido jóvenes",
	-- {item:769} Chunk of Boar Meat
	-- plural, as words: Mature Paletusks = {npc:255851} Mature Paletusk
	["{item:769}, from the Mature Paletusks"] = "{item:769}, de los Colmillo Pálido maduros",

	-- Step 59: Jom-jom's Escape
	-- {npc:258048} Jom-jom · {npc:256728} Na'zok · {area:16726} Bolder'ok
	["{npc:258048} waits at the back of the cave by the Twilight ogres' camp north-east of {npc:256728}: go all the way in to find him, then take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048} espera al fondo de la cueva junto al campamento de los ogros Crepusculares, al noreste de {npc:256728}: entra hasta el fondo para encontrarlo, luego llévalo a casa, a {area:16726}, y mantén a los cultistas lejos de él. Si cae, vuelve a aceptar la misión con él.",
	-- {npc:258048} Jom-jom
	["{npc:258048}, in the cave"] = "{npc:258048}, en la cueva",
	-- {npc:258048} Jom-jom · {area:16726} Bolder'ok
	["help {npc:258048} reach {area:16726}"] = "ayuda a {npc:258048} a llegar a {area:16726}",

	-- Step 60: Bolder'ok
	-- {npc:255829} Clugfist · {npc:257062} Jezap Jinglesprocket · {quest:94668} Bloodmaster's Ring
	["Back to {npc:255829} on his hill. {npc:257062} runs the {quest:94668} just below it."] = "De vuelta con {npc:255829} en su colina. {npc:257062} dirige {quest:94668} justo debajo.",

	-- Step 61: Clugfist
	-- {quest:95428} Clugfist's Decree · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95428}: for {npc:256418} in {area:16743}, later in this guide"] = "{quest:95428}: para {npc:256418} en {area:16743}, más adelante en esta guía",
	-- {quest:94669} Pay to Play
	["{quest:94669}: the Ring's bouts, one-on-one fights with elites (41-45); a deposit first"] = "{quest:94669}: los combates del Anillo, peleas uno contra uno con élites (41-45); primero un depósito",

	-- Step 62: The Bloodmaster's Ring: Buzzbeak
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Buzzbeak"] = "{quest:94670}: Pico Zumbón",
	-- {npc:255829} Clugfist · {npc:258626} Mog'thar · {npc:257059} Chub'chob · {npc:257062} Jezap Jinglesprocket
	["Each bout is a fight in the ring below {npc:255829}'s hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) and {npc:257059} (45). Come in rested, with full health and mana; if a bout goes wrong, {npc:257062} offers it again."] = "Cada combate es una pelea en el anillo bajo la colina de {npc:255829} contra un élite: Pico Zumbón (41), Kronk y Roehuesos (42), {npc:258626} (43), Hocicorresoplo (44) y {npc:257059} (45). Llega descansado, con la salud y el maná al máximo; si un combate sale mal, {npc:257062} te lo ofrece de nuevo.",
	-- {quest:94670} Bloodmaster's Ring
	["{quest:94670}: Buzzbeak"] = "{quest:94670}: Pico Zumbón",
	["beat Buzzbeak"] = "vence a Pico Zumbón",

	-- Step 63: The Bloodmaster's Ring: Kronk and Bonegnaw
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Kronk and Bonegnaw"] = "{quest:94670}: Kronk y Roehuesos",
	["Kronk"] = "Kronk",
	["Bonegnaw"] = "Roehuesos",

	-- Step 64: The Bloodmaster's Ring: Mog'thar
	-- {quest:94962} Bloodmaster's Ring · {npc:258626} Mog'thar
	["The {quest:94962}: {npc:258626}"] = "{quest:94962}: {npc:258626}",
	-- {npc:258626} Mog'thar · {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:258626} is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; {npc:257058}'s and {npc:263440}'s errands and the last two bouts come after him."] = "{npc:258626} es un élite de nivel 43, de tu nivel o más aquí: una pelea dura uno contra uno en el ring, donde nadie te puede ayudar. Hazla solo descansado, con la salud y el maná llenos; los encargos de {npc:257058} y {npc:263440} y los dos últimos combates vienen después de él.",

	-- Step 65: Gobam and Hamur
	-- {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:257058} and {npc:263440}"] = "{npc:257058} y {npc:263440}",
	-- {npc:258626} Mog'thar · {npc:257062} Jezap Jinglesprocket · {npc:257058} Gobam · {npc:263440} Hamur · {area:16727} Powderfuse Port · {item:265806} Riverweed · {area:16743} Rog'mar · {area:16726} Bolder'ok
	["With {npc:258626} beaten, {npc:257062} sends you to {npc:257058}, who keeps the Ring's beasts a few steps north-east of the ring; {npc:263440}, just south of the ring, wants good rock. {npc:257058}'s boar treat needs Sweetberries from the pirates' slopes north of {area:16727} and {item:265806} from the river between {area:16743} and {area:16726}: this guide gathers both and brings you back here after the port, for the Ring's last two bouts."] = "Con {npc:258626} vencido, {npc:257062} te manda con {npc:257058}, que cuida las bestias del Ring a unos pasos al noreste del ring; {npc:263440}, justo al sur del ring, quiere buena roca. La golosina de jabalí de {npc:257058} necesita bayadulces de las laderas de los piratas al norte de {area:16727} y {item:265806} del río entre {area:16743} y {area:16726}: esta guía recoge las dos cosas y te trae de vuelta aquí después del puerto, para los dos últimos combates del Ring.",

	-- Step 66: The rock piles
	["The rock piles"] = "Las pilas de rocas",
	-- {area:16726} Bolder'ok · {npc:263440} Hamur
	["South-east from {area:16726} on the way down to the port: {npc:263440}'s rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp."] = "Al sureste de {area:16726}, de camino de bajada al puerto: las pilas de rocas de {npc:263440} están en las colinas justo al sur del pueblo y en las laderas al oeste del campamento de los ogros Crepusculares.",

	-- Step 67: Powderfuse Port
	-- {area:16727} Powderfuse Port · {npc:255897} Friz Frazzlespark · {npc:259962} Fimbo Greasemitz
	-- was: ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "Baja de las colinas hacia el sureste hasta {area:16727}, el puerto goblin de la costa. {npc:255897} tiene un puesto en el extremo oeste de los muelles, {npc:259962} cocina junto a la posada y {npc:259961} trabaja en el muelle norte."
	["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks. {npc:259962} cooks by the inn."] = "",
	-- {object:628948} WANTED! · {npc:260235} Trapclaw
	["The {object:628948} poster by the inn: {npc:260235}"] = "El cartel de {object:628948} junto a la posada: {npc:260235}",

	-- Step 68: WANTED: Old Rot-Chum
	-- {npc:257001} Old Rot-Chum
	["{npc:257001} is an elite (level 42) on the south shore: grouping up is advised."] = "{npc:257001} es un élite (nivel 42) en la costa sur: se recomienda ir en grupo.",
	-- {object:628948} WANTED!
	["The {object:628948} poster by the inn"] = "El cartel de {object:628948} junto a la posada",

	-- Step 69: The north pier
	["The north pier"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Find {npc:259961} on the north pier."] = "",

	-- Step 70: Wharfmaster Whizzbuzz
	-- {npc:259961} Wharfmaster Whizzbuzz · {item:277974} Twice Reordered Package
	["{npc:259961} on the north pier takes Lozgil's {item:277974}."] = "{npc:259961}, en el muelle norte, recibe el {item:277974} de Lozgil.",

	-- Step 71: The murlocs, south-west
	["The murlocs, south-west"] = "Los múrlocs, al suroeste",
	-- {npc:257001} Old Rot-Chum · {quest:95260} Terrors From the Deep · {npc:260231} Argo Brinewhistle
	["South-west along the shore from the port: the saltwater murlocs camp along this northern stretch of the beach — stay along this loop clear of {npc:257001} (42, elite) patrolling south-east around 77,73. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "",

	-- Step 72: The sand crawlers, south-west
	["The sand crawlers, south-west"] = "",
	-- {npc:257001} Old Rot-Chum · {npc:257861} Admiral Lamora
	["Work the sand crawlers along this stretch of the south-west beach before heading back to port — clear of {npc:257001} to the south and {npc:257861} north of the docks."] = "",

	-- Step 74: Back through the port
	["Back through the port"] = "De vuelta por el puerto",
	-- {npc:259962} Fimbo Greasemitz
	["Back north along the shore: hand in the murlocs, the hide, and {npc:259962}'s Taste of the Sea on the docks on your way north."] = "",
	-- {quest:95261} It Takes Guts
	["{quest:95261}: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates"] = "{quest:95261}: las entrañas de bestia salen sobre la marcha; los hongos crecen en la loma al oeste de los piratas",

	-- Step 75: Beast Entrails as you go
	-- {item:268632} Beast Entrails
	["{item:268632} as you go"] = "{item:268632} sobre la marcha",
	-- {zone:2548} Riverglades · {item:268632} Beast Entrails · {npc:260231} Argo Brinewhistle · {npc:257001} Old Rot-Chum · {npc:263380} Ghostmaw
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: work the Young Paletusks and Plains Prowlers along the ridge west of the pirates (72.4,39.9 to 73.0,41.0).\nCareful: {npc:257001} (elite, 42) wanders the south shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "",

	-- Step 76: Trapclaw
	-- {npc:260235} Trapclaw · {npc:259758} Gul'gash
	["East of the docks among the shore rocks: {npc:260235}, a big crab, scuttles along the outer rocks away from the town guards. {npc:259758}, a rare elite of level 49, roams the coast from the docks north to the pirates' camp: if you see him, keep well away."] = "",

	-- Step 77: The Eastsea pirates
	["The Eastsea pirates"] = "Los piratas de Mareste",
	-- {npc:259758} Gul'gash
	["North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. {npc:259758} walks the camp too: keep an eye out for him."] = "Ve al noreste por la costa hasta el campamento pirata en los acantilados. Los bucaneros y mosqueteros llevan la mercancía de contrabando. {npc:259758} también recorre el campamento: estate atento a él.",

	-- Step 78: Powderfuse Port
	-- {npc:259961} Wharfmaster Whizzbuzz · {zone:1446} Tanaris · {area:16727} Powderfuse Port
	["Back to the port, from the north pier west through the docks. Leave {npc:259961}'s level 44-45 pirate follow-ups for when the {zone:1446} boat brings you back to {area:16727} later."] = "",
	-- {quest:95293} Smuggler's Special · {npc:260390} Captain Bentcoin
	["{quest:95293}: for {npc:260390} at the pirates' camp"] = "{quest:95293}: para {npc:260390} en el campamento pirata",

	-- Step 80: Sweetberries
	["Sweetberries"] = "Bayadulces",
	-- {npc:257058} Gobam · {item:265808} Sweetberry
	["North along the coast toward the pirates' camp: {npc:257058}'s {item:265808} bushes grow on the slopes west of the camp."] = "",

	-- Step 81: Captain Bentcoin
	-- {npc:260390} Captain Bentcoin · {npc:260391} Captain Haynes · {npc:259758} Gul'gash
	-- was: ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Al este por los acantilados hasta el extremo del campamento pirata: {npc:260390} espera junto al agua, con {npc:260391} a su lado."
	["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 82: Rotflesh Mushrooms
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom
	["Rotflesh Mushrooms"] = "Champiñones carnepútrida",
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom · Mature Paletusks = {npc:255851} Mature Paletusk
	-- was: ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Al oeste del barco del norte, sube la cresta: los Champiñones carnepútrida crecen entre las rocas, cerca del campamento de los ogros Crepusculares. Los colmillos pálidos maduros de la cresta también dan entrañas."
	["West from the pirates' camp, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "",

	-- Step 83: Finish the Beast Entrails
	-- {item:268632} Beast Entrails
	["Finish the {item:268632}"] = "Termina las {item:268632}",
	-- {item:268632} Beast Entrails · {npc:259758} Gul'gash
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Work the Young Paletusks and Plains Prowlers on this ridge south-east of the mushroom camp to finish {item:268632} safely away from the port bruisers and {npc:259758}."] = "",

	-- Step 84: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark · {area:35} Booty Bay · {area:977} Steamwheedle Port · {npc:260231} Argo Brinewhistle
	["Down to the port: {npc:255897} has two errands for {area:35} and {area:977}, and {npc:260231} wants the sea monster off the southern shallows."] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95295} I Know a Guy · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95295}, for {npc:3945} in {area:35} in the next guide"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95296} Shipping and Handling · {npc:260405} Wharfmaster Steamfizzle · {area:977} Steamwheedle Port
	-- was: ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296}, para {npc:260405} en {area:977}, en la guía de {zone:1444} y {zone:1446}"
	["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the next guide"] = "",
	-- {quest:95267} The Monster Surfaces · {npc:260244} Monstrous Threshadon
	["{quest:95267}: summon the {npc:260244} (level 42) in the western shallows south-west of the port"] = "",

	-- Step 85: The Monster Surfaces
	-- {npc:260244} Monstrous Threshadon · {npc:257001} Old Rot-Chum
	["The {npc:260244} (level 42) surfaces in the western shallows south-west of the port, well clear of {npc:257001} along the eastern shore."] = "",
	-- {item:268633} Sea Monster's Head
	["{item:268633}, where the Threshadon surfaces when you call him"] = "{item:268633}, donde emerge el Threshadon cuando lo llamas",

	-- Step 87: The river: Riverweed
	-- {item:265806} Riverweed
	["The river: {item:265806}"] = "El río: {item:265806}",
	-- {area:16726} Bolder'ok · {npc:257058} Gobam · {item:265806} Riverweed · {area:16743} Rog'mar
	["From the port, ride north-west to the river and follow it upstream towards {area:16726}: {npc:257058}'s {item:265806} grows along its banks between {area:16743} and {area:16726}."] = "Desde el puerto, cabalga al noroeste hasta el río y síguelo río arriba hacia {area:16726}: la {item:265806} de {npc:257058} crece en sus orillas entre {area:16743} y {area:16726}.",

	-- Step 89: Gobam
	-- {area:16726} Bolder'ok · {npc:263440} Hamur · {npc:257058} Gobam · {npc:257062} Jezap Jinglesprocket
	["North up the river to {area:16726}: {npc:263440} just south of the ring, {npc:257058} north-east of it, then {npc:257062}."] = "Al norte, subiendo el río hasta {area:16726}: {npc:263440} justo al sur del ring, {npc:257058} al noreste, y luego {npc:257062}.",

	-- Step 90: The Bloodmaster's Ring: Snufflesnout
	-- {quest:94965} Bloodmaster's Ring
	["The {quest:94965}: Snufflesnout"] = "El {quest:94965}: Snufflesnout",
	["Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "Snufflesnout (44) es élite: una pelea dura uno contra uno en el ring, donde nadie te puede ayudar. Entra descansado, con la salud y el maná llenos.",
	["Snufflesnout (44)"] = "Hocicohusmeador (44)",

	-- Step 91: The Bloodmaster's Ring: Chub'chob
	-- {quest:94965} Bloodmaster's Ring · {npc:257059} Chub'chob
	["The {quest:94965}: {npc:257059}"] = "El {quest:94965}: {npc:257059}",
	-- {npc:257059} Chub'chob
	["{npc:257059} (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "{npc:257059} (45) es élite: una pelea dura uno contra uno en el ring, donde nadie te puede ayudar. Entra descansado, con la salud y el maná llenos.",
	-- {npc:255829} Clugfist
	["{npc:255829}, on the hill"] = "{npc:255829}, en la colina",

	-- Step 92: Rog'mar
	-- {area:16743} Rog'mar · {area:16726} Bolder'ok · {npc:256418} Krom'rosh · {npc:255829} Clugfist · {npc:258570} Da'grosh
	["Back to {area:16743}: from {area:16726} south-west down the river, or from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "De vuelta a {area:16743}: desde {area:16726}, al suroeste bajando el río, o desde el puerto, donde tienes vinculada tu piedra de hogar. {npc:256418}, en el centro del fuerte: el aviso de {npc:255829} lo hace buscar a {npc:258570}, su guerrero en el oeste.",
	-- {quest:94744} The Wayward Warrior · {npc:258570} Da'grosh · {area:16723} Sunnyglade
	["{quest:94744}: for {npc:258570}, west of {area:16723}"] = "{quest:94744}: para {npc:258570}, al oeste de {area:16723}",

	-- Step 94: Fly to Kargath
	-- {npc:258570} Da'grosh · {npc:256899} Chogg'Zac · {zone:2548} Riverglades · {area:16743} Rog'mar · {npc:255993} Grakna · {area:340} Kargath · {area:3} Badlands
	["The rest of this guide is {npc:258570}'s camp in the west, which waits on {npc:256899}: without him the {zone:2548} end here. Back to {area:16743} from the port, where your Hearthstone is set: {npc:255993}, the wind rider master in the middle of the fort, flies to {area:340} in the {area:3}, where the next guide starts."] = "El resto de esta guía es el campamento de {npc:258570} en el oeste, que depende de {npc:256899}: sin él, {zone:2548} terminan aquí. Vuelve a {area:16743} desde el puerto, donde tienes vinculada tu piedra de hogar: {npc:255993}, la maestra de jinetes del viento en el centro del fuerte, vuela a {area:340} en {area:3}, donde empieza la siguiente guía.",

	-- Step 95: Da'grosh
	-- {area:16743} Rog'mar · {area:16723} Sunnyglade · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {npc:256418} Krom'rosh
	["West from {area:16743} through {area:16723} and on up the valley towards {area:16685}: {npc:258570}, {npc:256418}'s wayward warrior, keeps a camp in the hills below the Twilight cult's fortress."] = "Ve al oeste desde {area:16743} cruzando {area:16723} y sube por el valle hacia {area:16685}: {npc:258570}, el guerrero descarriado de {npc:256418}, tiene un campamento en las colinas bajo la fortaleza del Culto Crepuscular.",

	-- Step 96: Crag'rog
	-- {npc:260993} Crag'rog · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:260993}, a {area:16726} ogre, hides in the cave west of {npc:258570}'s camp."] = "{npc:260993}, un ogro de {area:16726}, se esconde en la cueva al oeste del campamento de {npc:258570}.",

	-- Step 97: The Twilight camps
	["The Twilight camps"] = "Los campamentos Crepusculares",
	-- {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg · {npc:258032} Twilight Forgemaster · {item:265821} Twilight Key · {npc:257450} Rog'mar Scout
	-- plural, as words: Twilight Champions = {npc:256799} Twilight Champion · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["Work the northern Twilight camp below the mine, well north of {npc:256881} and {npc:256891} (elites, 46) in the fortress and the {npc:258032} (46, rare) to the south. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}. Watch for patrolling Twilight Enforcers (elites, 45)."] = "",
	-- plural, as words: Rog'mar Scouts = {npc:257450} Rog'mar Scout
	["free five captive Rog'mar Scouts"] = "libera a cinco exploradores Rog'mar cautivos",

	-- Step 98: The ogre mine
	["The ogre mine"] = "La mina de los ogros",
	-- plural, as words: Twilight Enforcers = {npc:256800} Twilight Enforcer
	["North of the camps the cult works ogre miners in a mine, and five of them can be talked into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Al norte de los campamentos, el culto hace trabajar a mineros ogros en una mina, y se puede convencer a cinco de ellos de rebelarse contra sus amos.\nCuidado: los ejecutores Crepusculares (élites, nivel 45) pasan frente a la entrada de la mina en su ronda por los campamentos. Espera a que pase uno antes de entrar.",
	-- plural, as words: Ogre Miners = {npc:260995} Ogre Miner
	["recruit five Ogre Miners"] = "recluta a cinco mineros ogros",

	-- Step 101: Bring Me His Head
	-- {npc:256881} Overlord Kilgar
	["{npc:256881} is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised."] = "{npc:256881} es un élite (nivel 46) en la fortaleza al fondo del valle, rodeado de ejecutores: se recomienda ir en grupo.",

	-- Step 102: Twilight's Shroud
	-- {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["The next guide flies from {area:340} in the {area:3}: up through {area:16685}, the pass at the valley's north-west end, just north of {npc:258570}'s camp. Coming from {area:16743}, ride west through {area:16723} and keep north of the Twilight camps below the pass."] = "La siguiente guía vuela desde {area:340} en {area:3}: sube por {area:16685}, el paso del extremo noroeste del valle, justo al norte del campamento de {npc:258570}. Si vienes de {area:16743}, cabalga al oeste cruzando {area:16723} y mantente al norte de los campamentos Crepusculares bajo el paso.",

	-- Step 103: Kargath
	-- {area:3} Badlands · {area:340} Kargath · {npc:1068} Gorn · {npc:2944} Boss Tho'grun
	-- was: ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Cruza {area:3} hasta {area:340}, la fortaleza de la Horda construida en los acantilados del borde oeste de la zona: su maestro de vuelo está al pie de la fortaleza."
	["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress, and {npc:1068} inside wants {npc:2944} in the south-western {area:3}."] = "",

	-- Step 104: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["East along the road to {npc:2921}: his Greater Rock Elementals (42-44) wait in the same south-western hills as {npc:2944}."] = "",

	-- Step 105: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:3} Badlands · {area:342} Camp Boff · {npc:269756} Malevolent Mirage
	["{npc:2944} (41-42) does not stay in one spot: he walks a long loop across the southern {area:3} with his guards, from {area:342} in the west along the south to about 61,69, north to about 49,49 and back west. Follow his loop until you meet him; watch for {npc:269756} (level 42 elite), Anathemus (45, rare) and Zaricotl (55-56, rare) roaming the southern {area:3}."] = "",
	-- {item:4640} Sign of the Earth · {npc:2944} Boss Tho'grun
	["{item:4640}, from {npc:2944}"] = "",

	-- Step 106: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "Elementales de piedra mayores",
	-- {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Just west of {npc:2944}, Greater Rock Elementals (42-44) roam the western slopes."] = "",
	-- {item:4628} Bracers of Rock Binding
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["{item:4628}, from Greater Rock Elementals"] = "",

	-- Step 108: Kargath: Broken Alliances
	-- {area:340} Kargath · {npc:1068} Gorn · {item:4640} Sign of the Earth · {object:3202} Grom'gol (no name in this language: may be words)
	["Back to {area:340}: {npc:1068} takes the {item:4640}, then the next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Cruza {area:3} hasta {area:340}, la fortaleza de la Horda construida en los acantilados del borde oeste de la zona: su maestro de vuelo está al pie de la fortaleza.",
	-- ["Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers."] = "Regresa al norte por la costa: entrega lo de los múrlocs y la piel en los muelles de camino a los reptadores.",
	-- ["Back to the port, from the north pier west through the docks."] = "De vuelta al puerto, desde el muelle norte hacia el oeste por los muelles.",
	-- ["Back to the port."] = "De vuelta al puerto.",
	-- ["Back to {area:16743} from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Vuelve desde el puerto a {area:16743}, donde tienes vinculada tu Piedra de hogar. {npc:256418}, en el centro del fuerte: el aviso de {npc:255829} lo hace buscar a {npc:258570}, su guerrero en el oeste.",
	-- ["Careful: {npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised under 43. Clear the cultists around him first and come in with full health and mana: recorded players of 42-43 killed him alone. {npc:255829}'s quests in {area:16726} wait on this one: skip him and {quest:95420}, the {area:16726} quests and {npc:258570}'s camp in the west go with him (about 21,000 XP); the guide then leaves them out."] = "Cuidado: {npc:256899}, el ogro de dos cabezas en el borde oeste de {area:16723}, es élite (nivel 41): se recomienda ir en grupo por debajo del nivel 43. Limpia primero a los cultores a su alrededor y llega con salud y maná completos: hay jugadores de nivel 42-43 que lo mataron solos. Las misiones de {npc:255829} en {area:16726} dependen de él: si lo omites, también se pierden {quest:95420}, las misiones de {area:16726} y el campamento de {npc:258570} en el oeste (unos 21,000 PX); la guía las deja fuera.",
	-- ["Down to the port."] = "Baja al puerto.",
	-- ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Al este por los acantilados hasta el extremo del campamento pirata: {npc:260390} espera junto al agua, con {npc:260391} a su lado.",
	-- ["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the shore crawlers on this coast and the boars on the ridge west of the pirates.\nCareful: {npc:257001} (elite, 42) wanders the shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "La mayoría de las bestias de {zone:2548} sueltan {item:268632} para {npc:260231}: los reptadores de la orilla en esta costa y los jabalíes de la loma al oeste de los piratas.\nCuidado: {npc:257001} (élite, 42) deambula por la orilla y {npc:263380} (élite, 42) por el río: aleja a tus bestias de ellos.",
	-- ["North along the beach from the docks: the crawlers drop the meat for {npc:259962}, and their entrails count for {npc:260231}. {npc:260235}, a big crab, scuttles along the rocks east of the docks. {npc:259758}, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away."] = "Al norte por la playa desde los muelles: los reptadores sueltan la carne para {npc:259962}, y sus entrañas cuentan para {npc:260231}. {npc:260235}, un cangrejo grande, corretea por las rocas al este de los muelles. {npc:259758}, un élite raro de nivel 49, recorre esta costa desde los muelles hasta el campamento pirata: si lo ves, mantente bien lejos.",
	-- ["North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs.\nCareful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them."] = "Al norte por la costa desde el puerto: los asaltantes y bombarderos de Mareste se han atrincherado en las laderas al oeste del campamento de bucaneros, entre sus barriles de pólvora. Atento a {npc:259758} en estos acantilados.\nCuidado: los Asaltantes de Mareste son de nivel 44-45, uno o dos niveles por encima de ti: atráelos de uno en uno desde el borde de las laderas y mantente lejos del campamento detrás de ellos.",
	-- ["North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Al norte de los campamentos, el culto hace trabajar a mineros ogros en una mina: convence a cinco de ellos de rebelarse contra sus amos.\nCuidado: Los ejecutores Crepusculares (élite, nivel 45) pasan frente a la entrada de la mina en su ronda por los campamentos. Espera a que pase uno antes de entrar.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. {quest:95124} walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Vuelve una vez más a los acantilados de los piratas. Coloca las cargas de Whizzbuzz en los tres barcos amarrados bajo el campamento, de sur a norte. {quest:95124} recorre la cubierta superior del barco del medio; su cofre de botín está bajo cubierta. Atento a {npc:259758} en el camino.\nCuidado: {quest:95124} es de nivel 45, uno o dos niveles por encima de ti aquí: limpia primero la cubierta a su alrededor y entra con la salud llena.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north; {quest:95124} stands by the middle one, with her loot chest beside her. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Vuelve una vez más a los acantilados de los piratas. Coloca las cargas de Whizzbuzz en los tres barcos amarrados bajo el campamento, de sur a norte; {quest:95124} está junto al del medio, con su cofre de botín al lado. Atento a {npc:259758} en el camino.\nCuidado: {quest:95124} es de nivel 45, uno o dos niveles por encima de ti: limpia primero la cubierta a su alrededor y entra con la salud llena.",
	-- ["Plant a {item:268505} on the middle ship"] = "Coloca una {item:268505} en el barco del medio",
	-- ["Plant a {item:268505} on the northern ship"] = "Coloca una {item:268505} en el barco del norte",
	-- ["Plant a {item:268505} on the southern ship"] = "Coloca una {item:268505} en el barco del sur",
	-- ["South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. {npc:259758} wanders down to this beach too."] = "Regresa al sureste hacia el puerto: los reptadores de la playa al norte de los muelles son las entrañas más rápidas. {npc:259758} también baja a esta playa.",
	-- ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "Baja de las colinas hacia el sureste hasta {area:16727}, el puerto goblin de la costa. {npc:255897} tiene un puesto en el extremo oeste de los muelles, {npc:259962} cocina junto a la posada y {npc:259961} trabaja en el muelle norte.",
	-- ["South-east out of the hills: {npc:262399}, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow."] = "Sal de las colinas hacia el sureste: {npc:262399}, una prospectora que trata con ambos bandos, ha acampado junto a la hondonada de los dracónidos Escamaceniza.",
	-- ["South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "Ve al suroeste por la costa desde el puerto: los múrlocs de agua salada acampan en las playas. De camino, hay una piel pintada extendida junto al sendero: inicia {quest:95260} para {npc:260231} en los muelles.",
	-- ["The Wildplains lions roam the plains just south of {area:16743}.\nCareful: {npc:263315}, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks."] = "Los leones de las Llanuras Salvajes deambulan por las llanuras justo al sur de {area:16743}.\nCuidado: {npc:263315}, un león élite (nivel 41), merodea por las mismas llanuras alrededor de 59.6,53.2: estate atento y aleja a los leones de su recorrido.",
	-- ["The crawlers and {npc:260235}"] = "Los reptadores y {npc:260235}",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Free the captive Rog'mar Scouts as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Los campamentos del culto llenan el valle al sur y al oeste de {npc:258570}. Libera a los Exploradores de Rog'mar cautivos que encuentres. Los Ejecutores Crepusculares (élites, nivel 45) patrullan los campamentos: observa por dónde caminan antes de atraer a cada uno. {npc:256881} y {npc:256891} (élites, 46) defienden la fortaleza en la cabecera del valle: aleja de ellos a los cultistas. El campamento de la Alianza de {npc:258023} está en el extremo sur del valle, y sus Vigías de Farholde (nivel 46) atacan a la Horda: quédate al norte de él.",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}: free them as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Los campamentos del culto llenan el valle al sur y al oeste de {npc:258570}. Los Twilight Champions sueltan la {item:265821} que libera a un {npc:257450} cautivo: libéralos a medida que los encuentres. Los Twilight Enforcers (élites, nivel 45) patrullan los campamentos: observa por dónde caminan antes de atraer a cada uno. {npc:256881} y {npc:256891} (élites, 46) defienden la fortaleza en la cabecera del valle: aleja de ellos a los cultistas. El campamento de la Alianza de {npc:258023} está en el extremo sur del valle, y sus Farholde Lookouts (nivel 46) atacan a la Horda: quédate al norte de él.",
	-- ["The next guide flies from {area:340} in the {area:3}: north out of {npc:258570}'s valley and up through {area:16685}, the way through to the {area:3}."] = "La siguiente guía sale volando desde {area:340} en {area:3}: ve al norte, fuera del valle de {npc:258570}, y sube por {area:16685}, el paso hacia {area:3}.",
	-- ["The pirates' second wave"] = "La segunda oleada pirata",
	-- ["The pirates' ships"] = "Los barcos piratas",
	-- ["The {npc:260244} comes up when you call him: right-click the thing floating in the water at the arrow, in the shallows south-west of the port, and he surfaces there. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} sube cuando lo llamas: haz clic derecho en lo que flota en el agua donde la flecha, en los bajíos al suroeste del puerto, y emerge allí. {npc:257001}, un élite, camina por la orilla cerca: dale espacio.",
	-- ["The {npc:260244} only surfaces when called with the bait, in the shallows south-west of the port. {npc:257001}, an elite, walks the shore close by."] = "{npc:260244} solo sale a la superficie cuando se le llama con el cebo, en las aguas poco profundas al suroeste del puerto. {npc:257001}, un élite, recorre la orilla cerca.",
	-- ["The {npc:260244} prowls the shallows south-west of the port, below the murlocs' beaches. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} merodea las aguas poco profundas al suroeste del puerto, bajo las playas de los múrlocs. {npc:257001}, un élite, recorre la orilla cerca: mantén distancia.",
	-- ["The {quest:94964}: Snufflesnout and {npc:257059}"] = "{quest:94964}: Hocicorresoplo y {npc:257059}",
	-- ["The {zone:2548} lie south of the {area:3}. Ride east from the {area:657} to {area:75} and fly to {area:340}: the way down into the zone starts there."] = "{zone:2548} están al sur de {area:3}. Cabalga al este desde {area:657} hasta {area:75} y vuela a {area:340}: el camino de bajada a la zona empieza ahí.",
	-- ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Al oeste del barco del norte, sube la cresta: los Champiñones carnepútrida crecen entre las rocas, cerca del campamento de los ogros Crepusculares. Los colmillos pálidos maduros de la cresta también dan entrañas.",
	-- ["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, hides in the middle of the town."] = "Al oeste de Rog'mar, el culto Crepuscular controla el pueblo granjero de {area:16723}. {npc:259158}, un kóbold que quiere salirse, se esconde en medio del pueblo.",
	-- ["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits at the town's eastern edge. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "De nuevo al oeste, a {area:16723}: {npc:260931}, un minero Crepuscular que quiere salirse, espera en el borde este del pueblo. Convéncelo y luego entrega la misión de {npc:256710}; uno de los ogros desaparecidos está a unos pasos al oeste.",
	-- ["on board, at the arrow"] = "a bordo, donde la flecha",
	-- ["the middle ship"] = "el barco del medio",
	-- ["the northern ship"] = "el barco del norte",
	-- ["the {object:707249} poster"] = "el cartel de {object:707249}",
	-- ["{item:268505}, the southern ship"] = "{item:268505}, el barco del sur",
	-- ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296}, para {npc:260405} en {area:977}, en la guía de {zone:1444} y {zone:1446}",
	-- ["{npc:257058}'s {item:265808} bushes grow on these slopes among the raiders' powder kegs, the last one a little to the north."] = "Los arbustos de {item:265808} de {npc:257058} crecen en estas laderas entre los barriles de pólvora de los asaltantes; el último, un poco al norte.",
	-- ["{npc:257062} offers the last two once Gobam's errands are done (players' recordings), which this guide leaves out. They are level 44 and 45: leave them for later if {npc:258626} was a close fight."] = "{npc:257062} ofrece las dos últimas cuando terminas los encargos de Gobam (según grabaciones de jugadores), que esta guía omite. Son de nivel 44 y 45: déjalas para más tarde si {npc:258626} fue una pelea reñida.",
	-- ["{npc:258048} waits by the Twilight ogres' camp north-east of {npc:256728}: take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048} espera junto al campamento de los ogros Crepusculares al noreste de {npc:256728}: llévalo a casa, a {area:16726}, y mantén a los cultistas lejos de él. Si cae, vuelve a aceptar la misión con él.",
	-- ["{npc:263190}'s spears, on the Freshwater Crocolisks"] = "Las lanzas de {npc:263190}, en los Crocoliscos de agua dulce",
	-- ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033}, para {npc:8115} en {area:1099} en la guía de {zone:1444}",
	-- ["{quest:95267}: a big beast in the shallows south-west of the port, near {npc:257001}, the elite"] = "{quest:95267}: una gran bestia en las aguas poco profundas al suroeste del puerto, cerca de {npc:257001}, el élite",
}
