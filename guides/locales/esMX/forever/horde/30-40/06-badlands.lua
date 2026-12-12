-- Spanish (Latin America) (esMX): the guide forever/horde/30-40/06-badlands (forever/horde/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Into the Badlands
	-- {zone:1418} Badlands
	["Into the {zone:1418}"] = "A {zone:1418}",
	-- {object:2673} Thandol Span · {zone:1437} Wetlands · {object:1668} Dun Algaz (no name in this language: may be words) · {zone:1432} Loch Modan · {area:144} Thelsamar · {zone:1418} Badlands · {area:1877} Valley of Fangs
	["Head for the {object:2673}, the great bridge at Arathi's southern edge, cross it and follow the road south through the {zone:1437} to the {object:1668} tunnel into {zone:1432}. {area:144}, the dwarf town on the road in the middle of {zone:1432}, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west. The road leaves {zone:1432} to the south into the {zone:1418}; follow it to the goblin camp in the {area:1877}."] = "Dirígete a {object:2673}, el gran puente en el borde sur de Arathi, crúzalo y sigue el camino al sur por {zone:1437} hasta el túnel de {object:1668} que lleva a {zone:1432}. {area:144}, el pueblo enano en el camino en medio de {zone:1432}, tiene guardias que atacan a la Horda: sal del camino antes de llegar y rodea el pueblo por las colinas del oeste. El camino sale de {zone:1432} por el sur hacia {zone:1418}; síguelo hasta el campamento goblin de {area:1877}.",

	-- Step 2: Valley of Fangs
	-- {quest:1106} Martek the Exiled · {area:439} Shimmering Flats
	["{quest:1106}: Fizzle's letter from the {area:439}"] = "{quest:1106}: la carta de Fizzle Pernolatón de {area:439}",

	-- Step 3: Rigglefuzz: Pearl Diving
	-- {npc:2817} Rigglefuzz
	-- plural, as words: Blue Pearls = {item:4611} Blue Pearl · Giant Clams = {object:2744} Giant Clam
	["{npc:2817} buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them."] = "{npc:2817} compra nueve perlas azules (de las almejas gigantes del fondo del mar o de la casa de subastas): este paso solo aparece si las llevas.",
	-- {item:4611} Blue Pearl
	["{item:4611}, in your bags"] = "{item:4611}, en tus bolsas",

	-- Step 4: The Dustbowl
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {area:1878} The Dustbowl
	["Head west along the road towards {area:340}; {npc:2921}'s camp sits in the {area:1878} halfway there."] = "Dirígete al oeste por el camino hacia {area:340}; el campamento de {npc:2921} está en {area:1878}, a medio camino.",

	-- Step 5: Lotwil Veriatus: Coolant Heads Prevail
	-- {npc:2921} Lotwil Veriatus · {item:3829} Frost Oil · {skill:171} Alchemy
	["{npc:2921} wants a {item:3829} ({skill:171} or the Auction House): this step shows only when you carry one."] = "{npc:2921} quiere un {item:3829} ({skill:171} o la casa de subastas): este paso solo aparece si llevas uno.",
	-- {item:3829} Frost Oil
	["{item:3829}, in your bags"] = "{item:3829}, en tus bolsas",

	-- Step 6: Lotwil Veriatus: Gyro... What?
	-- {item:4389} Gyrochronatom · {skill:202} Engineering
	["Then a {item:4389} ({skill:202}, or the engineering supply vendors): this step shows only when you carry one."] = "Luego un {item:4389} ({skill:202} o los proveedores de ingeniería): este paso solo aparece si llevas uno.",
	-- {item:4389} Gyrochronatom
	["{item:4389}, in your bags"] = "{item:4389}, en tus bolsas",

	-- Step 7: Lucien Tosselwrench: Liquid Stone
	-- {npc:2921} Lotwil Veriatus · {item:929} Healing Potion · {item:3823} Lesser Invisibility Potion · {skill:171} Alchemy
	["Lucien, beside {npc:2921}, wants a {item:929} and a {item:3823} ({skill:171} or the Auction House): this step shows only when you carry both."] = "Lucien, junto a {npc:2921}, quiere una {item:929} y una {item:3823} ({skill:171} o la casa de subastas): este paso solo aparece si llevas las dos.",
	-- {item:929} Healing Potion
	["{item:929}, in your bags"] = "{item:929}, en tus bolsas",
	-- {item:3823} Lesser Invisibility Potion
	["{item:3823}, in your bags"] = "{item:3823}, en tus bolsas",

	-- Step 8: Kargath
	-- {area:340} Kargath · {quest:1418} Neeka Bloodscar
	["{area:340} is the Horde fortress built into the cliffs at the zone's western edge. {quest:1418} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "{area:340} es la fortaleza de la Horda construida en los acantilados del borde oeste de la zona. {quest:1418} está en el nivel superior de {area:340}, muy por encima del maestro de vuelo: sube por las rampas, la flecha no distingue los niveles.",
	-- {quest:1418} Neeka Bloodscar · {area:75} Stonard
	["{quest:1418}: from Helgrum in {area:75}"] = "",
	-- {area:75} Stonard
	["for Helgrum in {area:75}, around level 42"] = "para Helgrum en {area:75}, alrededor del nivel 42",
	-- {npc:6868} Jarkal Mossmeld
	["{npc:6868}, inside"] = "{npc:6868}, adentro",
	-- {npc:269647} Mus'hale · {area:345} Agmond's End
	["{npc:269647}: Dustbelcher ogres east of {area:345}"] = "",

	-- Step 9: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Elementales de roca inferiores",
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {npc:6868} Jarkal Mossmeld
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard
	["The small elementals (37-38) drift across the western flats between {area:340} and {npc:2921}'s camp (15.1,37.6 to 17.5,38.8), clear of the bigger Rock Elementals further east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "",

	-- Step 11: Badlands: kill these as you meet them
	-- {zone:1418} Badlands
	["{zone:1418}: kill these as you meet them"] = "{zone:1418}: mata a estos según te los encuentres",
	-- {area:1878} The Dustbowl · {area:1877} Valley of Fangs · {zone:1418} Badlands
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Starving Buzzards = {npc:2829} Starving Buzzard · Malevolent Mirages = {npc:269756} Malevolent Mirage
	["Crag Coyotes (35-36) and Starving Buzzards (35-39) roam the central plains south-east of the {area:1878} and the eastern hills north-east of the {area:1877}. Coyotes drop both jawbones and fangs; Buzzards drop gizzards and wings. Careful: Malevolent Mirages (42, elite) and Zaricotl (55, rare buzzard) roam further across the {zone:1418}: keep away if you see them."] = "",

	-- Step 12: Supplies and Studies
	-- {area:1877} Valley of Fangs · {item:278515} Mus'hale's Stolen Supplies
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["South-east of the {area:1877}, Dustbelcher Ogres (38-39) camp in the canyon: kill them for {item:278515} and take rubbings from the stone etchings nearby."] = "",

	-- Step 13: Valley of Fangs: Barbecued Buzzard Wings
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:340} Kargath
	-- plural, as words: Buzzard Wings = {item:3404} Buzzard Wing
	["Stop at {npc:2817} in the {area:1877} to hand in his Buzzard Wings before turning in at {area:340}."] = "",

	-- Step 14: Kargath: coyotes and ogres
	-- {area:340} Kargath
	["{area:340}: coyotes and ogres"] = "",
	-- {area:340} Kargath · {npc:5394} Neeka Bloodscar · {npc:6868} Jarkal Mossmeld · {npc:269647} Mus'hale
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Head west back to {area:340} for {npc:5394} (upstairs on {area:340}'s upper level), {npc:6868} and {npc:269647} so you reach level 38+ before tackling the Rock Elementals and Stonevault troggs."] = "",
	-- {npc:5394} Neeka Bloodscar
	["{npc:5394}, upstairs"] = "",

	-- Step 15: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "Elementales de roca",
	-- {area:345} Agmond's End
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Malevolent Mirages = {npc:269756} Malevolent Mirage
	-- was: ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "Al sureste cruzando la cuenca, los elementales de roca más grandes (39) están en las laderas al oeste de {area:345}; cada uno suelta una losa. Cualquier elemental de roca puede soltar los Fragmentos de elemental de roca de {npc:6868}. Cuidado: Los espejismos malévolos (42, élite) también flotan por estas laderas."
	["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "",

	-- Step 16: Agmond's End
	-- {area:345} Agmond's End · {area:1517} Uldaman
	["Theldurin sits among the dwarven ruins at {area:345}, just east of the elementals. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Theldurin está sentado entre las ruinas enanas de {area:345}, justo al este de los elementales. Su tablilla está justo al entrar por la boca de la cueva de {area:1517}, junto a élites de nivel 38: una misión para grupo.",

	-- Step 17: Stonevault troggs
	["Stonevault troggs"] = "Troggs Grutacanto",
	-- {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["The Stonevault Bonesnappers (39-40) dig along the southern canyon north of {area:345}, clear of Anathemus (45, rare)."] = "",

	-- Step 18: Valley of Fangs
	-- {area:1877} Valley of Fangs · {npc:4618} Martek the Exiled
	["Back north to the {area:1877} for {npc:4618}."] = "",
	-- {area:2240} Mirage Raceway · {area:484} Freewind Post · {zone:1446} Tanaris
	["for Fizzle at the {area:2240}, on the way from {area:484} to {zone:1446} around level 43"] = "para Fizzle en {area:2240}, de camino de {area:484} a {zone:1446} alrededor del nivel 43",

	-- Step 19: Ancient Chest
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Keep north on the road to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Sigue al norte por el camino hasta la entrada de {area:1517}, en el norte de {zone:1418}: el cofre está justo al entrar por la boca de la cueva. {npc:2932} y los gólems de obsidiana (38) están a su lado y los excavadores Forjatiniebla (35-36) trabajan en el túnel, todos élite: mantén unido a tu grupo.",
	["Below ground"] = "Bajo tierra",

	-- Step 20: Agmond's End
	-- {area:1877} Valley of Fangs
	["Head back south down the road, past the {area:1877}."] = "Regresa al sur por el camino, pasando {area:1877}.",

	-- Step 21: The Dustbowl
	-- {npc:2921} Lotwil Veriatus · {quest:711} Study of the Elements: Rock · {area:340} Kargath · {object:3202} Grom'gol (no name in this language: may be words)
	["North-west across the basin to {npc:2921}'s camp for {quest:711}, then head west back to {area:340}: the next guide flies from {area:340} to {object:3202}."] = "",
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {object:3202} Grom'gol (no name in this language: may be words)
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	-- was: ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "El siguiente estudio de {npc:2921} pide brazales de los elementales de roca superiores (42-44) de los barrancos del suroeste, que te superan bastante en nivel: déjalo."
	["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it. The next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Head west back to {area:340}. {npc:5394} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "Regresa al oeste a {area:340}. {npc:5394} está en el nivel superior de {area:340}, muy por encima del maestro de vuelo: sube por las rampas, la flecha no distingue los niveles.",
	-- ["Keep north on the road; the chest lies in the {area:1517} dig site, at the foot of the ruins north-west of the road."] = "Sigue al norte por el camino; el cofre está en la excavación de {area:1517}, al pie de las ruinas al noroeste del camino.",
	-- ["North-west across the basin to {npc:2921}'s camp. Short of Jarkal's shards? The Lesser Rock Elementals (37) on the flats west of the camp drop them about one kill in five."] = "Al noroeste cruzando la cuenca hasta el campamento de {npc:2921}. ¿Te faltan fragmentos de Jarkal? Los elementales de roca inferiores (37) de la llanura al oeste del campamento los sueltan más o menos una de cada cinco veces.",
	-- ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "Al sureste cruzando la cuenca, los elementales de roca más grandes (39) están en las laderas al oeste de {area:345}; cada uno suelta una losa. Cualquier elemental de roca puede soltar los Fragmentos de elemental de roca de {npc:6868}. Cuidado: Los espejismos malévolos (42, élite) también flotan por estas laderas.",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth."] = "Los coyotes del risco ancianos y los buitres gigantes recorren la cuenca al sur de {area:1878}. Los coyotes sueltan tanto las mandíbulas como los colmillos; los buitres gigantes sueltan las mollejas. Cuidado: Los espejismos malévolos (42, élite) flotan por {zone:1418}: mantente bien lejos de ellos.",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely."] = "Los coyotes del risco mayores y las águilas ratoneras gigantes recorren la cuenca al sur de {area:1878}. Los coyotes sueltan tanto las mandíbulas como los colmillos; las águilas ratoneras gigantes sueltan las mollejas. Cuidado: Los espejismos malévolos (42, élite) flotan por {zone:1418}: mantente bien lejos de ellos.\nCuidado: las águilas ratoneras gigantes son de nivel 39-41, y las de 41 están dos niveles por encima de ti si eres 39: elige las de 39 y 40 y atráelas de una en una. Las águilas ratoneras (37) que matarás después por las alas para {npc:2817} también sueltan mollejas, pero con menos frecuencia.",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely.\nCareful: Zaricotl (55, a rare buzzard) circles over the {zone:1418} too: if you see him, keep away."] = "Los coyotes del risco mayores y las águilas ratoneras gigantes recorren la cuenca al sur de {area:1878}. Los coyotes sueltan tanto las mandíbulas como los colmillos; las águilas ratoneras gigantes sueltan las mollejas. Cuidado: los Malevolent Mirages (42, élite) flotan por {zone:1418}: mantente bien lejos de ellos.\nCuidado: las águilas ratoneras gigantes son de nivel 39-41, y las de 41 están dos niveles por encima de ti si eres 39: elige las de 39 y 40 y atráelas de una en una. Las águilas ratoneras (37) que matarás después por las alas para {npc:2817} también sueltan mollejas, pero con menos frecuencia.\nCuidado: Zaricotl (55, un águila ratonera rara) también vuela en círculos sobre {zone:1418}: si lo ves, mantente lejos.",
	-- ["The Stonevault troggs dig around the cave mouths south of the {area:1877}, on the way north from {area:345}; the Bonesnappers and Shamans drop the flakes. The Buzzards for {npc:2817}'s wings circle the hills between the {area:1877} and {area:345}."] = "Los troggs Grutacanto excavan alrededor de las bocas de las cuevas al sur de {area:1877}, de camino al norte desde {area:345}; los Cascahuesos y los chamanes sueltan las escamas. Las águilas ratoneras para las alas de {npc:2817} vuelan en círculos sobre las colinas entre {area:1877} y {area:345}.",
	-- ["The next guide flies from {area:340} to {object:3202}."] = "La siguiente guía vuela de {area:340} a {object:3202}.",
	-- ["The next guide flies from {area:340} to {object:3202}; Warriors, Paladins, Rogues, Priests, Mages and Warlocks go by the {zone:1458} first, for their training and {npc:4486}."] = "La siguiente guía vuela de {area:340} a Grom'gol; los guerreros, paladines, pícaros, sacerdotes, magos y brujos pasan primero por {zone:1458}, por su entrenamiento y {npc:4486}.",
	-- ["The road north to {area:1517} runs through the {area:1877}: {npc:2817} and {npc:4618} take the wings and the flakes on the way."] = "El camino al norte hacia {area:1517} pasa por {area:1877}: {npc:2817} y {npc:4618} reciben las alas y las escamas en el camino.",
	-- ["The small elementals drift across the flats between {area:340} and {npc:2921}'s camp, on the road back east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "Los elementales pequeños flotan por la llanura entre {area:340} y el campamento de {npc:2921}, en el camino de vuelta al este. Cualquier elemental de roca de la zona puede soltar los Fragmentos de elemental de roca de {npc:6868}.",
	-- ["Theldurin sits among the dwarven ruins at {area:345}, south of the {area:1877}."] = "Theldurin está sentado entre las ruinas enanas de {area:345}, al sur de {area:1877}.",
	-- ["{npc:2920}: only if you carry {item:2868} ({skill:164} or the Auction House)"] = "{npc:2920}: solo si llevas {item:2868} ({skill:164} o la casa de subastas)",
	-- ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "El siguiente estudio de {npc:2921} pide brazales de los elementales de roca superiores (42-44) de los barrancos del suroeste, que te superan bastante en nivel: déjalo.",
}
