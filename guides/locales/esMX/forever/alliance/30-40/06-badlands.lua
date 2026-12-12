-- Spanish (Latin America) (esMX): the guide forever/alliance/30-40/06-badlands (forever/alliance/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Vuela a {area:144}",
	-- {area:144} Thelsamar · {zone:1432} Loch Modan
	["Fly to {area:144} in {zone:1432}."] = "",

	-- Step 2: To Thelsamar
	-- {area:144} Thelsamar
	["To {area:144}"] = "A {area:144}",
	-- {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:144} Thelsamar
	["Follow the road east through {zone:1426} and the tunnel into {zone:1432} to {area:144}."] = "",

	-- Step 3: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, bajo tierra",

	-- Step 4: Prospector Ironband
	-- {zone:1418} Badlands
	["South-east along the loch to Ironband's dig site, right on the way to the {zone:1418} pass."] = "",
	-- {npc:1344} Prospector Ironband · {zone:1455} Ironforge
	["{npc:1344}, from {zone:1455}"] = "",

	-- Step 5: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "A {zone:1418}",

	-- Step 6: Dorgaron
	-- {npc:269577} Dorgaron · {area:346} Hammertoe's Digsite · {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["{npc:269577} of the Explorers' League camps at the foot of the pass. His artifacts drop from the Shadowforge diggers at {area:346} and the Stonevault Bonesnappers at {area:345}, and the helmet lies in the Shadowforge camp."] = "{npc:269577}, de la Liga de Expedicionarios, acampa al pie del paso. Sus artefactos los sueltan los excavadores Forjatiniebla de {area:346} y los Cascahuesos Grutacanto de {area:345}, y el casco está en el campamento Forjatiniebla.",
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {zone:1418} Badlands
	["{npc:269577}: keep it, the {item:278404} waits for the 40-50 {zone:1418} visit"] = "{npc:269577}: guárdala, el {item:278404} espera a la visita de 40-50 a {zone:1418}",

	-- Step 8: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2910} Prospector Ryedol · {npc:2860} Sigrun Ironhew
	["Head back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Vuelve al oeste hasta el camino y síguelo al sur saliendo de {zone:1432} por el paso hasta {zone:1418}. {npc:2910} y {npc:2860} acampan uno al lado del otro en la excavación.",

	-- Step 9: Hammertoe's Digsite: kill these as you meet them
	-- {area:346} Hammertoe's Digsite
	["{area:346}: kill these as you meet them"] = "{area:346}: mata a estos según te los encuentres",
	-- {npc:269577} Dorgaron
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Shadowforge Ruffians = {npc:4845} Shadowforge Ruffian
	["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it. Careful: Shadowforge Ruffians (36-37, elite) walk among them, most on the slopes between the pass and the camp: pull the Tunnelers and Darkweavers away from them."] = "Los enanos Forjatiniebla acampan justo al norte de la excavación; el mapa arrugado y el casco de minería de {npc:269577} están entre sus tiendas. Los tuneladores y los tejeoscuros llevan el pico de Ryedol y los artefactos de {npc:269577}. Los coyotes del risco recorren las laderas de alrededor. Cuidado: los rufianes de Forjatiniebla (36-37, élite) andan entre ellos, sobre todo en las laderas entre el paso y el campamento: aleja de ellos a los tuneladores y tejeoscuros.",
	-- {item:278403} Explorers' League Mining Helmet
	["{item:278403}, in the Shadowforge camp"] = "{item:278403}, en el campamento Forjatiniebla",
	-- {item:7847} Buzzard Gizzard
	-- plural, as words: Starving Buzzards = {npc:2829} Starving Buzzard · Giant Buzzards = {npc:2831} Giant Buzzard
	["{item:7847}: the Starving Buzzards (35-37) circling the hills north of the digsite drop it most often; leave the Giant Buzzards (39-41) of the far west"] = "{item:7847}: las águilas ratoneras hambrientas (35-37) que sobrevuelan las colinas al norte de la excavación la sueltan más a menudo; deja las águilas ratoneras gigantes (39-41) del extremo oeste",

	-- Step 10: The excavation crate
	["The excavation crate"] = "La caja de la excavación",
	["Head north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Ve al noreste hasta la excavación abandonada; la caja de suministros está ahí, entre los ogros Rotapolvo.",

	-- Step 11: Hammertoe's Digsite
	-- {area:1517} Uldaman
	["Ryedol's next errand goes into {area:1517}: skip it."] = "El siguiente encargo de Ryedol es en {area:1517}: omítelo.",

	-- Step 12: Valley of Fangs
	-- {npc:4618} Martek the Exiled · {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {zone:1418} Badlands
	["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {zone:1418}."] = "{npc:4618} y {npc:2817} acampan juntos en {area:1877}, en el centro de {zone:1418}.",
	-- {area:345} Agmond's End · {zone:1418} Badlands
	["Keep it: {area:345}'s Stonevault troggs (39-41) wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 13: Agmond's End
	-- {area:345} Agmond's End · {quest:738} Find Agmond · {quest:739} Murdaloc · {zone:1418} Badlands
	["The battered skeleton lies at the outer edge of {area:345}: turn in {quest:738} and take {quest:739} for the 40-50 {zone:1418} visit without pulling the Stonevault troggs (39-41) deeper in the camp. Theldurin sits by the ruined camp further south."] = "",
	-- {quest:739} Murdaloc · {zone:1418} Badlands
	["Keep it: {quest:739} and the Bonesnappers wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 14: Buzzards east of Agmond's End
	-- {area:345} Agmond's End
	["Buzzards east of {area:345}"] = "",
	-- {area:345} Agmond's End · {spell:5242} Battle Shout · {spell:1160} Demoralizing Shout · {area:340} Kargath
	-- plural, as words: Dustbelcher Maulers = {npc:2717} Dustbelcher Mauler · Dustbelcher Lords = {npc:2719} Dustbelcher Lord
	["Buzzards circle the plain east of {area:345}. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "",
	-- {item:7847} Buzzard Gizzard · {area:345} Agmond's End
	["{item:7847}, if you still need one: the Buzzards east of {area:345} drop it only rarely"] = "{item:7847}, si aún te falta: las águilas ratoneras al este de {area:345} la sueltan muy rara vez",

	-- Step 15: Theldurin the Lost
	-- {area:1517} Uldaman
	["Theldurin sits by the ruined camp south of the trogg camp. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Theldurin está sentado junto al campamento en ruinas al sur del campamento trogg. Su tablilla está justo al entrar por la boca de la cueva de {area:1517}, junto a élites de nivel 38: una misión para grupo.",

	-- Step 16: Lotwil Veriatus
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus
	["Head west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Ve al oeste hacia {area:1878}; {npc:2921} trabaja junto a sus máquinas en el medio.",

	-- Step 17: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Elementales de roca inferiores",
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus · {npc:1470} Ghak Healtouch · {npc:2860} Sigrun Ironhew · {npc:269756} Malevolent Mirage
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard · Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards. The Dustbelcher Ogres (38-39) on the {area:1878}'s west side drop {npc:2860}'s scrap. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth.\nCareful: the Lesser Rock Elementals are 37-39 and hit hard: fight them one at a time."] = "Los elementales de roca inferiores recorren {area:1878} al oeste de {npc:2921}; cualquier elemental de roca puede soltar los fragmentos de elemental de roca de {npc:1470}. Los ogros Rotapolvo (38-39) del lado oeste de {area:1878} sueltan la chatarra de {npc:2860}. Cuidado: un {npc:269756}, élite de nivel 42, deambula por {area:1878}: mantente bien lejos.\nCuidado: los elementales de roca inferiores son de nivel 37-39 y pegan fuerte: enfréntalos de a uno.",
	-- {item:4630} Scrap Metal
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["{item:4630}, from the Dustbelcher Ogres"] = "{item:4630}, de los ogros Rotapolvo",

	-- Step 19: The Ancient Chest
	-- {object:126260} Ancient Chest
	["The {object:126260}"] = "{object:126260}",
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Head north to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Ve al norte hasta la entrada de {area:1517}, en el norte de {zone:1418}: el cofre está justo al entrar por la boca de la cueva. {npc:2932} y los gólems de obsidiana (38) están a su lado y los excavadores Forjatiniebla (35-36) trabajan en el túnel, todos élite: mantén unido a tu grupo.",
	-- {item:4631} Tablet of Ryun'eh
	["{item:4631}; below ground"] = "{item:4631}; bajo tierra",

	-- Step 20: Valley of Fangs
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:1517} Uldaman · {area:345} Agmond's End
	["{npc:2817} camps in the {area:1877}, on the road between {area:1517} and {area:345}."] = "",

	-- Step 21: Sigrun Ironhew
	-- {area:1877} Valley of Fangs · {area:346} Hammertoe's Digsite · {npc:2860} Sigrun Ironhew
	["East from the {area:1877} to {area:346}: {npc:2860} takes the scrap metal."] = "Al este desde {area:1877} hasta {area:346}: {npc:2860} recibe la chatarra.",

	-- Step 22: Theldurin the Lost
	-- {area:345} Agmond's End
	["Head south to {area:345}."] = "Ve al sur hasta {area:345}.",
	-- {quest:727} To Ironforge for Yagyin's Digest · {npc:2786} Gerrig Bonegrip · {zone:1455} Ironforge
	["{quest:727}: for {npc:2786} in {zone:1455}, keep it"] = "",

	-- Step 23: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "Elementales de roca",
	-- {npc:2921} Lotwil Veriatus · {npc:269756} Malevolent Mirage · {area:1878} Dustbowl
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Giant Buzzards = {npc:2831} Giant Buzzard · Elder Crag Coyotes = {npc:2729} Elder Crag Coyote
	["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth."] = "Los elementales de roca recorren el sureste de {npc:2921}; las águilas ratoneras gigantes y los coyotes del risco mayores comparten la llanura al oeste. Cuidado: un {npc:269756}, élite de nivel 42, deambula por {area:1878}: mantente bien lejos.",

	-- Step 25: To Stoutlager Inn
	-- {area:2101} Stoutlager Inn
	["To {area:2101}"] = "A {area:2101}",

	-- Step 26: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, in the inn; below ground"] = "{npc:1470}, en la posada; bajo tierra",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {npc:217590} crawls about the {area:596}: catch one with the tool from {npc:217412}'s Entomology Starter Kit."] = "Un {npc:217590} se arrastra por {area:596}: atrapa uno con la herramienta del Entomology Starter Kit de {npc:217412}.",
	-- ["Buzzards circle the plain to the east. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: the Stonevault Bonesnappers are 39-40 and the Shamans 40-41, a level or two over you here: pull them from the camp's edge, one at a time.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Las águilas ratoneras sobrevuelan la llanura al este. Cuidado: los aplastadores, chamanes y cazavermis Rotapolvo (40-43) acampan muy al suroeste: déjalos.\nEl esqueleto maltrecho está en el borde del campamento de los troggs Grutacanto; {quest:739}, el asesino de Agmond, anda entre los Cascahuesos.\nCuidado: los Cascahuesos Grutacanto son de nivel 39-40 y los chamanes 40-41, uno o dos niveles por encima de ti aquí: atráelos desde el borde del campamento, de a uno.\nCuidado: Los señores Rotapolvo son de nivel 44-45. Usan {spell:5242} y {spell:1160}, y por debajo del 50% de salud piden ayuda a los aliados a menos de 15 m. Siete de ellos están unos 750 m al sur de {area:340}.",
	-- ["Fly to Theramore"] = "Vuela a Isla Theramore",
	-- ["Fly to {area:150}"] = "Vuela a {area:150}",
	-- ["Follow the road north to {area:608}."] = "Sigue el camino hacia el norte hasta {area:608}.",
	-- ["Follow the road north to {area:608}: {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "Sigue el camino hacia el norte hasta {area:608}: {npc:5396} está en el extremo sur, {npc:5638} en el centro y {npc:1182} al norte.",
	-- ["Follow the road south to {area:2407}."] = "Sigue el camino hacia el sur hasta {area:2407}.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "Sigue el camino hacia el oeste por el norte de {zone:1443} hasta las ruinas de {area:2405}. La torre de {npc:11863} está en la colina de ahí, de camino al naufragio.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}; the wrecked ship's chest lies on the shore just west of them."] = "Sigue el camino hacia el oeste por el norte de {zone:1443} hasta las ruinas de {area:2405}; el cofre del barco naufragado está en la orilla, justo al oeste.",
	-- ["For {npc:4454} at the {area:2240}: the {zone:1446} guide passes him at 45, keep it"] = "Para {npc:4454} en {area:2240}: la guía de {zone:1446} pasa junto a él a nivel 45, guárdala",
	-- ["Greater Rock Elementals"] = "Elementales de piedra mayores",
	-- ["Head north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Ve al noreste hasta las ruinas enanas del norte de {zone:1418}; el cofre está entre los enanos Forjatiniebla. {npc:2745}, cerca, es élite: mantén distancia.",
	-- ["Lesser Rock Elementals"] = "Elementales de roca inferiores",
	-- ["Maraudine centaurs"] = "Centauros Maraudine",
	-- ["Off the boat, walk up the pier to Baldruc, the flight master by the gate of {area:514}."] = "Al bajar del barco, sube por el muelle hasta Baldruc, el maestro de vuelo junto a la puerta de {area:514}.",
	-- ["Ogres and buzzards"] = "Ogros y águilas ratoneras",
	-- ["Rackmore's chest lies just south-east of the {object:177673}."] = "El cofre de Rackmore está justo al sureste de {object:177673}.",
	-- ["Ride back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Cabalga de vuelta al oeste hasta el camino y síguelo hacia el sur, fuera de {zone:1432}, por el paso hasta {zone:1418}. {npc:2910} y {npc:2860} acampan lado a lado en la excavación.",
	-- ["Ride north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Cabalga hacia el noreste hasta la excavación abandonada; la caja de suministros está ahí, entre los ogros Rotapolvo.",
	-- ["Ride north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Cabalga hacia el noreste hasta las ruinas enanas del norte de {zone:1418}; el cofre está entre los enanos Forjatiniebla. {npc:2745}, cerca, es de élite: dale espacio.",
	-- ["Ride south to {area:345}."] = "Cabalga hacia el sur hasta {area:345}.",
	-- ["Ride west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Cabalga hacia el oeste hasta {area:1878}; {npc:2921} trabaja junto a sus máquinas en el centro.",
	-- ["Shadowforge camp"] = "Campamento Forjatiniebla",
	-- ["South-west into the gulches: only the Greater Rock Elementals there drop the bracers."] = "Al suroeste hacia las quebradas: solo los elementales de roca superiores de ahí sueltan los brazales.",
	-- ["Take the boat to Theramore from the far pier."] = "Toma el barco a Isla Theramore desde el muelle más lejano.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east."] = "Los ogros Rotapolvo acampan justo al sur del valle; cualquiera de ellos suelta chatarra. Las águilas ratoneras sobrevuelan la llanura al este.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Los ogros Rotapolvo acampan justo al sur del valle; cualquiera de ellos suelta chatarra. Los buitres sobrevuelan la llanura al este.\nEl esqueleto maltrecho está en el borde del campamento de los troggs Grutacanto; {quest:739}, el asesino de Agmond, anda entre los rompehuesos.\nCuidado: Los señores Rotapolvo son de nivel 44-45. Usan {spell:5242} y {spell:1160}, y por debajo del 50% de salud piden ayuda a los aliados a menos de 15 m. Siete de ellos están unos 750 m al sur de {area:340}.",
	-- ["The Greater Rock Elementals (level 42) walk the far south-west corner below {area:342}; pull them one at a time. The Dustbelcher Wyrmhunters and Maulers at {area:342} also drop scrap."] = "Los Elementales de piedra mayores (nivel 42) recorren el extremo suroeste, debajo de {area:342}; atráelos de uno en uno. Los Cazavermis Rotapolvo y los Aplastadores Rotapolvo de {area:342} también sueltan chatarra.",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}."] = "Los Elementales de roca inferiores deambulan por {area:1878}, al oeste de {npc:2921}.",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards."] = "Los elementales de roca inferiores deambulan por {area:1878} al oeste de {npc:2921}; cualquier elemental de roca puede soltar los fragmentos de elemental de roca de {npc:1470}.",
	-- ["The Maraudine centaurs hold the {area:607} west of the graveyard; every kind drops the totems."] = "Los centauros Maraudine ocupan {area:607}, al oeste del cementerio; todos sueltan los tótems.",
	-- ["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west."] = "Los Elementales de roca ({npc:92}) recorren el sureste de {npc:2921}; {npc:2831} y {npc:2729} comparten la llanura al oeste.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it."] = "Los enanos Forjatiniebla acampan justo al norte de la excavación; el mapa arrugado y el casco de minería de {npc:269577} están entre sus tiendas. Los Tuneladores y los Tejeoscuros llevan el pico de Ryedol y los artefactos de {npc:269577}. Los coyotes del risco recorren las laderas de alrededor.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map lies among their tents. Tunnelers and Darkweavers carry Ryedol's pick. Crag Coyotes roam the slopes around it."] = "Los enanos Forjatiniebla acampan justo al norte de la excavación; el mapa arrugado está entre sus tiendas. Los Tuneladores y los Tejeoscuros llevan el pico de Ryedol. Los Coyotes del risco recorren las laderas de alrededor.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it, and any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Los nagas Filozante ocupan la costa noroeste, al norte de la torre de {npc:11863}; la cartera de Karnitol está en el fondo del mar frente a ella, y cualquier naga puede soltar la llave dorada de Rackmore. Nada hasta {area:2406}, frente a la punta más al norte, y usa {item:15766} en {object:177673}: surge {npc:12369} (38); mátalo para {quest:6027}.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Los nagas Filozante ocupan la costa noroeste, al norte de la torre de {npc:11863}; la cartera de Karnitol está en el fondo del mar frente a ella. Nada hasta {area:2406}, frente a la punta más al norte, y usa {item:15766} en {object:177673}: surge {npc:12369} (38); mátalo para {quest:6027}.",
	-- ["The battered skeleton lies just east of the ogres, at the edge of the Stonevault trogg camp; the Bonesnappers and Shamans around it drop the flakes. Theldurin sits by the ruined camp further south."] = "El esqueleto maltrecho está justo al este de los ogros, en el borde del campamento de troggs Grutacanto; los Cascahuesos y los chamanes de alrededor sueltan las escamas. Theldurin está sentado junto al campamento en ruinas, más al sur.",
	-- ["The clams lie on Stranglethorn's north-west coast, in the next guide: keep it"] = "Las almejas están en la costa noroeste de Vega de Tuercespina, en la siguiente guía: guárdala",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit."] = "Los demonios se reúnen en {area:602}, en el sur de {zone:1443}: canes manáfagos (Devoradores de maná, Cazadores de magos y Cazadores Ley), Doncellas abisales y Hermanas abisales, y Capitanes Guardiavil alrededor del foso.",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit.\nCareful: Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "Los demonios se reúnen en {area:602}, en el sur de {zone:1443}: canes viles (devoradores de maná, cazadores de magos y de líneas ley), doncellas y hermanas abisales, y capitanes Guardaruina alrededor del foso.\nCuidado: La mayoría de los enemigos de aquí patrullan, así que es fácil atraer enemigos de más.",
	-- ["The flight master stands by the gate of {area:514}; {npc:5083} and {npc:4964} are inside the citadel."] = "El maestro de vuelo está junto a la puerta de {area:514}; {npc:5083} y {npc:4964} están dentro de la ciudadela.",
	-- ["The next guide starts in Theramore."] = "La siguiente guía empieza en Isla Theramore.",
	-- ["The skeleton's next task, Murdaloc, waits until the later {zone:1418} guide at 43."] = "La siguiente tarea del esqueleto, Murdaloc, espera hasta la guía posterior de {zone:1418}, a nivel 43.",
	-- ["The wrecked ship's chest lies just south-west of {npc:11863}'s tower."] = "El cofre del barco naufragado está justo al suroeste de la torre de {npc:11863}.",
	-- ["The wrecked ship's chest lies on the shore just west of {npc:11863}'s tower."] = "El cofre del barco naufragado está en la orilla, justo al oeste de la torre de {npc:11863}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["Theramore"] = "Isla Theramore",
	-- ["Theramore flight master"] = "Maestro de vuelo de Theramore",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven; at the far south-east, use the {item:15848} to draw the Magrami Spectres."] = "Los Devastadores no-muertos recorren los campos de huesos al sur de la aldea Magram, al este del Aquelarre; en el extremo sureste, usa {item:15848} para atraer a los Espectros Magrami.",
	-- ["Underwater"] = "Bajo el agua",
	-- ["escort {npc:12277} back toward the graveyard"] = "escolta a {npc:12277} de vuelta hacia el cementerio",
	-- ["for the Dustwallow loop in the next guide"] = "para el circuito de Marjal Revolcafango en la siguiente guía",
	-- ["for {npc:2786} in {zone:1455}: keep it"] = "para {npc:2786} en {zone:1455}: guárdala",
	-- ["for {npc:3980} in {area:271}: keep it"] = "para {npc:3980} en {area:271}: guárdala",
	-- ["for {npc:4454} in the {area:439}: the {zone:1446} guide crosses them at 45, keep it"] = "para {npc:4454} en {area:439}: la guía de {zone:1446} pasa por ahí a nivel 45, guárdala",
	-- ["for {npc:5637} in {zone:1455}: keep it"] = "para {npc:5637} en {zone:1455}: guárdala",
	-- ["only if you carry {item:2868} (a blacksmith's craft)"] = "solo si llevas {item:2868} (una creación de herrero)",
	-- ["{area:144} flight master"] = "Maestro de vuelo de {area:144}",
	-- ["{area:345}: kill these as you meet them"] = "{area:345}: mata a estos según te los encuentres",
	-- ["{area:598}: kill these as you meet them"] = "{area:598}: mata a estos según te los encuentres",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766}, en {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, de los nagas Filozante",
	-- ["{item:278402}, from the Shadowforge diggers and the Bonesnappers"] = "{item:278402}, de los excavadores Forjatiniebla y los Cascahuesos",
	-- ["{npc:11626}'s caravan stops on the road east of {area:606}. Take the quest and walk with the kodos past the {area:602}, killing the demons that jump them; talk to {npc:11596} at his camp east of the {area:596} afterwards."] = "La caravana de {npc:11626} se detiene en el camino al este de {area:606}. Acepta la misión y camina con los kodos pasando por {area:602}, matando a los demonios que los atacan; después habla con {npc:11596} en su campamento al este de {area:596}.",
	-- ["{npc:11863}'s tower stands on the hill east of the wreck."] = "La torre de {npc:11863} está en la colina al este del naufragio.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard."] = "{npc:12277} está retenida en el campamento centauro al oeste del cementerio. Libérala y mantenla con vida durante la salida; se detiene junto al cementerio.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está retenida en el campamento de centauros al oeste del cementerio. Libérala y mantenla con vida en el camino de salida; se detiene junto al cementerio.\nCuidado: Los grupos del guion están vinculados y solo aparecen durante la escolta, así que no puedes despejarlos antes ni atraerlos de a uno. Sí ayuda despejar antes de empezar los centauros normales del camino.",
	-- ["{npc:12369}, a centaur chieftain, camps on the north-west coast, north of {npc:11863}'s tower."] = "{npc:12369}, un jefe centauro, acampa en la costa noroeste, al norte de la torre de {npc:11863}.",
	-- ["{npc:1470}, in the inn"] = "{npc:1470}, en la posada",
	-- ["{npc:217590}: catch it, for My Little Friends"] = "{npc:217590}: atrápalo, para My Little Friends",
	-- ["{npc:2920}, beside {npc:2921}"] = "{npc:2920}, junto a {npc:2921}",
	-- ["{npc:2920}, beside {npc:2921}, trades for {item:2868}, a blacksmith's craft: this step shows only when you carry a pair."] = "{npc:2920}, junto a {npc:2921}, intercambia por {item:2868}, una fabricación de herrero: este paso solo aparece cuando llevas un par.",
	-- ["{npc:2921}'s last test is optional: five {item:4628}, which only the Greater Rock Elementals (42-44) in the south-western gulches drop, about one kill in five, well above your level. Take it only if you can handle them one at a time; otherwise hand in the slabs and move on."] = "La última prueba de {npc:2921} es opcional: cinco {item:4628}, que solo sueltan los elementales de roca superiores (42-44) de las quebradas del suroeste, más o menos una de cada cinco muertes, muy por encima de tu nivel. Tómala solo si puedes con ellos de a uno; si no, entrega las losas y sigue adelante.",
	-- ["{npc:2921}'s next test needs crafted gear: skip it."] = "La siguiente prueba de {npc:2921} requiere equipo fabricado: omítela.",
	-- ["{npc:4618} and {npc:2817} camp in the {area:1877}, on the road between {area:1517} and {area:345}."] = "{npc:4618} y {npc:2817} acampan en {area:1877}, en el camino entre {area:1517} y {area:345}.",
	-- ["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {area:3}."] = "{npc:4618} y {npc:2817} acampan juntos en {area:1877}, en el centro de {area:3}.",
	-- ["{npc:5638}'s next task, {item:6245}, is a drop on the far coast: skip it."] = "La siguiente tarea de {npc:5638}, {item:6245}, se obtiene en la costa lejana: omítela.",
	-- ["{npc:5638}, if 30-40/02 didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}, si 30-40/02 no la aceptó: el naufragio está debajo de la torre de {npc:11863}",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons."] = "{npc:6019} está en el borde de {area:596}, al suroeste de {area:2407}; {object:176751} están entre los esqueletos.",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons. A {npc:217590} crawls about the graveyard: catch one with the Entomology Starter Kit, then tick it off."] = "{npc:6019} está en el borde de {area:596}, al suroeste de {area:2407}; {object:176751} están entre los esqueletos. Un {npc:217590} se arrastra por el cementerio: atrapa uno con el Entomology Starter Kit y márcalo.",
	-- ["{object:177787} lies beside {object:35251}. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "{object:177787} está junto a {object:35251}. Su llave de plata la sueltan los cangrejos Quebrantaseco alrededor del naufragio; la dorada viene de los nagas Filozante de la costa noroeste, a continuación.",
	-- ["{quest:739} himself (42) walks among the Bonesnappers: leave him for the later {zone:1418} guide at 43, and kill the Bonesnappers for this quest now."] = "El propio {quest:739} (42) anda entre los cascahuesos: déjalo para la guía posterior de {zone:1418}, a nivel 43, y mata ahora a los cascahuesos para esta misión.",
}
