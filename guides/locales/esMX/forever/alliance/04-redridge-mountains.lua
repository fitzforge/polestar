-- Spanish (Latin America) (esMX): the guide forever/alliance/04-redridge-mountains (forever/alliance/04-redridge-mountains.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Stormwind
	-- {zone:1429} Elwynn Forest · {quest:174} Look to the Stars · {area:42} Darkshire · {item:4371} Bronze Tube · {npc:3133} Herble Baubbletump · {object:2096} Trade District
	["Train, then leave by the main gate and follow the road east through {zone:1429}.\n{quest:174} in {area:42} needs a {item:4371}. Its vendors keep only one or two, and {npc:3133} in {area:42} is nearly always sold out: buy one at the Auction House in the {object:2096} on your way out. An engineer can make one too."] = "Entrena, luego sal por la puerta principal y sigue el camino al este por {zone:1429}.\n{quest:174} en {area:42} necesita un {item:4371}. Sus vendedores tienen solo uno o dos, y {npc:3133} en {area:42} casi siempre está agotado: compra uno en la casa de subastas de {object:2096} al salir. Un ingeniero también puede hacerlo.",
	["Your new spells"] = "Tus nuevos hechizos",
	-- {item:4371} Bronze Tube · {quest:174} Look to the Stars · {area:42} Darkshire
	["{item:4371}: the Auction House, for {quest:174} in {area:42}"] = "{item:4371}: la casa de subastas, para {quest:174} en {area:42}",
	-- {npc:1440} Milton Sheaf · {object:2117} Stormwind Keep
	["{npc:1440}, {object:2117}'s Royal Library"] = "",
	-- {npc:1440} Milton Sheaf · {quest:344} Brother Paxton · {area:24} Northshire Abbey
	["{npc:1440}: for {quest:344} in {area:24} on your way east"] = "",

	-- Step 2: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Polearms from {npc:11867} ({object:2096}, 1 gold); two-handers level a Warrior fastest."] = "Ya que estás aquí: aprende Armas de asta con {npc:11867} ({object:2096}, 1 de oro); con armas de dos manos un guerrero sube de nivel más rápido.",

	-- Step 3: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Polearms from {npc:11867} ({object:2096}, 1 gold); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Ya que estás aquí: aprende Armas de asta con {npc:11867} ({object:2096}, 1 de oro); en un cazador, el arma cuerpo a cuerpo vale sobre todo por sus estadísticas, y las de dos manos son las que más tienen.",

	-- Step 4: Fly to Sentinel Hill
	-- {area:108} Sentinel Hill
	["Fly to {area:108}"] = "Vuela a {area:108}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Maestro de vuelo de {zone:1453}",

	-- Step 5: Half Pendant of Aquatic Endurance
	-- {area:108} Sentinel Hill · {object:177790} Strange Lockbox
	["Fly to {area:108} and head north-west to the coast: the {object:177790} lies on the sea floor off the shore. Then head east along the road through Elwynn."] = "Vuela a {area:108} y ve al noroeste hasta la costa: {object:177790} está en el fondo del mar frente a la orilla. Luego ve al este por el camino a través de Elwynn.",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177790} Strange Lockbox
	["{item:15882}: the {object:177790}"] = "{item:15882}: {object:177790}",

	-- Step 6: Elwynn Forest
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",

	-- Step 7: Brother Paxton
	-- {area:24} Northshire Abbey · {npc:1440} Milton Sheaf · {quest:344} Brother Paxton
	["Quick stop north in {area:24} to hand {npc:1440}'s message to {quest:344} before heading east to Redridge."] = "",
	-- {quest:344} Brother Paxton · {area:24} Northshire Abbey
	["{quest:344}, inside {area:24}"] = "",
	-- {quest:345} Ink Supplies · {npc:341} Foreman Oslow · {area:69} Lakeshire
	["{quest:345}: for {npc:341} in {area:69}"] = "",

	-- Step 8: Theocritus
	["On the top floor"] = "En el piso superior",

	-- Step 9: Henze Faulk
	-- {area:91} Tower of Azora · {area:86} Stone Cairn Lake · {npc:6172} Henze Faulk · {item:6866} Symbol of Life · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["On the road east, past the {area:91}, head north from the bridge to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "En el camino al este, pasando {area:91}, ve al norte desde el puente hasta {area:86}. {npc:6172} yace al sur del lago: usa {item:6866} sobre él. Los zahoríes bribones de Defias de alrededor llevan {item:6846}.",
	-- {item:6866} Symbol of Life · {npc:6172} Henze Faulk
	["Use the {item:6866} on {npc:6172}"] = "Usa {item:6866} en {npc:6172}",
	-- {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: Zahoríes bribones de Defias",

	-- Step 10: Henze Faulk
	-- {npc:6172} Henze Faulk · {quest:1786} The Tome of Divinity · {area:86} Stone Cairn Lake · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{npc:6172} is already raised: take the next part of {quest:1786} from him, south of {area:86}. The Defias Rogue Wizards around him carry the {item:6846}."] = "{npc:6172} ya resucitó: acepta de él la siguiente parte de {quest:1786}, al sur de {area:86}. Los magos renegados Defias ({npc:474}) a su alrededor llevan {item:6846}.",

	-- Step 11: Three Corners
	-- {area:1002} Three Corners · {zone:1431} Duskwood
	["The road east through Elwynn crosses into Redridge at {area:1002}, where the roads to Redridge, {zone:1431} and Elwynn meet: south to {zone:1431} first."] = "El camino al este por Elwynn entra a Crestagrana por {area:1002}, donde se juntan los caminos a Crestagrana, {zone:1431} y Elwynn: primero al sur, a {zone:1431}.",

	-- Step 13: Darkshire
	-- {area:1002} Three Corners · {zone:1431} Duskwood · {area:42} Darkshire
	["Follow the road south from {area:1002} into {zone:1431}; {area:42} lies on the east side of the forest."] = "Sigue el camino al sur desde {area:1002} hasta {zone:1431}; {area:42} está en el lado este del bosque.",
	-- {npc:2409} Felicia Maline
	["{npc:2409}, at the north end of town"] = "{npc:2409}, en el extremo norte del pueblo",
	-- {npc:265} Madame Eva
	["{npc:265}, in her house by the tavern; inside"] = "{npc:265}, en su casa junto a la taberna; adentro",
	-- {npc:265} Madame Eva
	["{npc:265}, inside"] = "{npc:265}, adentro",
	-- {npc:6790} Innkeeper Trelayne
	["{npc:6790}, Scarlet Raven Tavern"] = "{npc:6790}, en la taberna",
	-- {npc:267} Clerk Daltry
	["{npc:267}, in the town hall"] = "{npc:267}, en el ayuntamiento",
	-- {npc:267} Clerk Daltry · {quest:66} The Legend of Stalvan · {zone:1436} Westfall · {area:20} Moonbrook · {zone:1431} Duskwood
	["{npc:267}: {quest:66}, the footlocker in {zone:1436}'s {area:20}, at the west end of your next {zone:1431} loop (the {zone:1431} guide)"] = "{npc:267}: {quest:66}, el baúl en {area:20} de {zone:1436}, en el extremo oeste de tu próximo circuito por {zone:1431} (la guía de {zone:1431})",
	-- {npc:264} Commander Althea Ebonlocke
	["{npc:264}, in the town hall"] = "{npc:264}, en el ayuntamiento",
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, in the house behind the town hall"] = "{npc:268}, en la casa detrás del ayuntamiento",
	-- {npc:633} Elaine Carevin
	["{npc:633}, at the south end of town; inside"] = "{npc:633}, en el extremo sur del pueblo; adentro",
	-- {npc:633} Elaine Carevin · {npc:288} Jitters · {quest:163} Raven Hill
	["{npc:633}: {npc:288}, at {quest:163}"] = "{npc:633}: {npc:288}, en {quest:163}",

	-- Step 14: Viktori Prism'Antras
	-- {npc:276} Viktori Prism'Antras · {quest:174} Look to the Stars · {item:4371} Bronze Tube
	["{npc:276} is in her house at the east end of town. {quest:174} needs a {item:4371}, so this step shows only while you carry one: without a tube the guide passes {npc:276} and her chain."] = "{npc:276} está en su casa en el extremo este del pueblo. {quest:174} necesita un {item:4371}, así que este paso solo aparece mientras lleves uno: sin tubo, la guía pasa de largo a {npc:276} y su cadena.",
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}, inside"] = "{npc:276}, adentro",

	-- Step 15: Viktori Prism'Antras
	-- {npc:302} Blind Mary
	["For {npc:302}, on the hill south-east of town"] = "Para {npc:302}, en la colina al sureste del pueblo",

	-- Step 16: Councilman Millstipe
	-- {area:717} Stockade · {zone:1453} Stormwind · {npc:270} Councilman Millstipe
	["For your {area:717} run, in {zone:1453} at about 29: {npc:270} is in the town hall. Keep it until then."] = "Para tu recorrido por {area:717}, en {zone:1453} cerca del nivel 29: {npc:270} está en el ayuntamiento. Guárdala hasta entonces.",

	-- Step 17: Tranquil Gardens Cemetery: kill these as you meet them
	-- {area:121} Tranquil Gardens Cemetery
	["{area:121}: kill these as you meet them"] = "{area:121}: mata a estos según te los encuentres",
	-- {area:42} Darkshire · {npc:302} Blind Mary · {zone:1431} Duskwood · {item:2378} Skeleton Finger
	-- plural, as words: Skeletal Warriors = {npc:48} Skeletal Warrior · Skeletal Mages = {npc:203} Skeletal Mage
	["Skeletal Warriors and Skeletal Mages walk among the graves south-east of {area:42}, below {npc:302}'s house on the hill. Every skeleton in {zone:1431} can drop a {item:2378}.\nCareful: Because the skeletons stand near each other, running straight in tends to pull several at once."] = "Los guerreros esqueléticos y magos esqueléticos caminan entre las tumbas al sureste de {area:42}, debajo de la casa de {npc:302} en la colina. Cualquier esqueleto de {zone:1431} puede soltar un {item:2378}.\nCuidado: Como los esqueletos están cerca unos de otros, entrar de frente suele atraer a varios a la vez.",

	-- Step 18: Watcher Dodds
	-- {npc:888} Watcher Dodds · {area:245} Yorgen Farmstead
	["{npc:888} stands south of the road, at the {area:245}."] = "{npc:888} está al sur del camino, en {area:245}.",

	-- Step 19: Raven Hill
	-- {quest:163} Raven Hill · {object:673515} Memory of Valor (no name in this language: may be words) · {npc:288} Jitters
	["Continue west to {quest:163}. The {object:673515} glows by the ruined house south of the road; {npc:288} hides in the house at the west end of the village."] = "Sigue al oeste hasta {quest:163}. {object:673515} brilla junto a la casa en ruinas al sur del camino; {npc:288} se esconde en la casa del extremo oeste de la aldea.",
	-- {item:281046} Raven Hill Tome · {object:673515} Memory of Valor (no name in this language: may be words)
	["{item:281046}, from the {object:673515}"] = "{item:281046}, de {object:673515}",
	-- {npc:272} Chef Grual · {area:42} Darkshire
	["for {npc:272} in {area:42}"] = "para {npc:272} en {area:42}",

	-- Step 20: Sven's Camp
	-- {npc:311} Sven Yorgen · {npc:893} Lars
	["Follow the road north-west past the cemetery to {npc:311}'s camp on the far west edge of the forest. {npc:893} stands beside {npc:311}."] = "Sigue el camino al noroeste pasando el cementerio hasta el campamento de {npc:311}, en el extremo oeste del bosque. {npc:893} está junto a {npc:311}.",

	-- Step 21: The Hushed Bank: kill these as you meet them
	-- {area:1097} The Hushed Bank
	["{area:1097}: kill these as you meet them"] = "{area:1097}: mata a estos según te los encuentres",
	-- {npc:289} Abercrombie · {area:1097} The Hushed Bank · {quest:163} Raven Hill · {npc:311} Sven Yorgen · {zone:1436} Westfall
	-- plural, as words: Pygmy Venom Web Spiders = {npc:539} Pygmy Venom Web Spider
	["Rabid Dire Wolves roam the woods around the cemetery and {npc:289}, Starving Dire Wolves the hills north-east of him. Pygmy Venom Web Spiders are the small spiders, and few: most crawl along the {area:1097} west of {quest:163}, fewer up north towards {npc:311}'s camp; they drop the venom too. Every ghoul of the cemetery's northern half can drop a fang. Wolves and the bigger spiders share the {zone:1436} border, so pull with care."] = "Los lobos temibles rabiosos recorren el bosque alrededor del cementerio y de {npc:289}, y los lobos temibles famélicos las colinas al noreste de él. Las telarácnidas venenosas pigmeas son las arañas pequeñas, y son pocas: la mayoría anda por {area:1097} al oeste de {quest:163}, y menos al norte, hacia el campamento de {npc:311}; también sueltan el veneno. Cualquier necrófago de la mitad norte del cementerio puede soltar un colmillo. Los lobos y las arañas más grandes comparten la frontera con {zone:1436}, así que atrae con cuidado.",
	-- {item:1130} Vial of Spider Venom
	-- plural, as words: Pygmy Venom Web Spiders = {npc:539} Pygmy Venom Web Spider · Venom Web Spiders = {npc:217} Venom Web Spider · Green Recluses = {npc:569} Green Recluse
	["{item:1130}: Pygmy Venom Web Spiders, Venom Web Spiders and Green Recluses"] = "{item:1130}: telarácnidas venenosas pigmeas, telarácnidas venenosas y ermitañas verdes",
	-- {item:2251} Gooey Spider Leg · {npc:272} Chef Grual · {area:42} Darkshire
	["{item:2251}: keep the ones these spiders drop, for {npc:272} in {area:42}"] = "{item:2251}: guarda las que suelten estas arañas, para {npc:272} en {area:42}",

	-- Step 22: Abercrombie
	-- {area:492} Raven Hill Cemetery · {zone:1431} Duskwood
	["The hermit's shack stands in the woods north-east of the {area:492}. Leave the cemetery's ghouls and skeletons for the next {zone:1431} guide."] = "",

	-- Step 23: Watcher Dodds
	-- {area:245} Yorgen Farmstead
	["Head back east along the road to the {area:245}."] = "Vuelve al este por el camino hasta {area:245}.",

	-- Step 24: Yorgen Farmstead
	["The mound of loose dirt lies south of the farmhouse, by the old stump."] = "El montón de tierra está al sur de la granja, junto al viejo tocón.",

	-- Step 25: Darkshire
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, inside"] = "{npc:268}, adentro",
	-- {npc:272} Chef Grual
	["{npc:272}, in the Scarlet Raven Tavern"] = "{npc:272}, en la Taberna del Cuervo Escarlata",
	-- {npc:272} Chef Grual · {zone:1431} Duskwood
	-- plural, as words: Gooey Spider Legs = {item:2251} Gooey Spider Leg
	["{npc:272}: six Gooey Spider Legs, which {zone:1431}'s spiders drop even without the quest"] = "{npc:272}: seis patas de araña pegajosas, que las arañas de {zone:1431} sueltan aunque no tengas la misión",
	-- {npc:272} Chef Grual · {area:1097} The Hushed Bank
	["{npc:272}: the six legs from the {area:1097}"] = "{npc:272}: las seis patas de {area:1097}",
	-- {npc:288} Jitters · {quest:163} Raven Hill · {zone:1431} Duskwood
	["For {npc:288}, at {quest:163} on the next {zone:1431} loop"] = "Para {npc:288}, en {quest:163}, en el próximo circuito de {zone:1431}",
	-- {npc:663} Calor
	["{npc:663}, by the town hall"] = "{npc:663}, junto al ayuntamiento",

	-- Step 27: Redridge Mountains
	-- {area:42} Darkshire · {area:1002} Three Corners
	["Back north along the road from {area:42} to {area:1002}."] = "De vuelta al norte por el camino desde {area:42} hasta {area:1002}.",

	-- Step 28: Lakeridge Highway
	-- {area:68} Lake Everstill · {npc:903} Guard Howe
	["Follow the road along the south shore of {area:68} to the gryphon master. {npc:903} stands by the road next to her."] = "Sigue el camino por la orilla sur de {area:68} hasta la maestra de grifos. {npc:903} está junto al camino, a su lado.",

	-- Step 29: Lake Everstill's murlocs: kill these as you meet them
	-- {area:68} Lake Everstill
	["{area:68}'s murlocs: kill these as you meet them"] = "Los múrlocs de {area:68}: mata a estos según te los encuentres",
	-- {area:68} Lake Everstill
	-- plural, as words: Murloc Flesheaters = {npc:422} Murloc Flesheater
	["Murloc Flesheaters and Tidecallers line the south shore of {area:68}, just east of the gryphons and the bridge. Any of them can carry a fin."] = "Los comecarne y clamamareas múrloc ocupan la orilla sur de {area:68}, justo al este de los grifos y el puente. Cualquiera puede llevar una aleta.",

	-- Step 30: Lakeshire
	-- {npc:381} Dockmaster Baren · {npc:900} Bailiff Conacher · {npc:342} Martie Jainrose · {npc:382} Marshal Marris · {npc:341} Foreman Oslow · {quest:98386} Alther's Mill
	["Cross the long bridge north into town: {npc:381} on the docks, {npc:900} in the town hall, {npc:342} in her garden at the west end. {npc:382} and {npc:341} stand at the north end of the bridge: the Blackrock camps' quests and {quest:98386} are worked on this visit's loop east of the lake."] = "Cruza el puente largo al norte hasta el pueblo: {npc:381}, en los muelles; {npc:900}, en el ayuntamiento; {npc:342}, en su huerto del extremo oeste. {npc:382} y {npc:341} están en el extremo norte del puente: las misiones de los campamentos de Roca Negra y {quest:98386} se hacen en el recorrido de esta visita al este del lago.",
	-- {npc:415} Verner Osgood
	["{npc:415}, by the road at the north end of the bridge"] = "{npc:415}, junto al camino en el extremo norte del puente",
	-- {npc:382} Marshal Marris
	["{npc:382}, at the north end of the bridge"] = "{npc:382}, en el extremo norte del puente",
	-- {npc:341} Foreman Oslow
	["{npc:341}, beside him"] = "{npc:341}, a su lado",
	-- {npc:341} Foreman Oslow · {quest:347} Rethban Ore · {area:98} Rethban Caverns
	["{npc:341}: {quest:347}, in {area:98} north-west of town"] = "",
	-- {npc:900} Bailiff Conacher
	["{npc:900}, in the town hall"] = "{npc:900}, en el ayuntamiento",
	["The Wanted poster by the inn"] = "El cartel de Se busca junto a la posada",

	-- Step 31: Bellygrub
	-- {npc:345} Bellygrub · {area:69} Lakeshire · {npc:342} Martie Jainrose
	["{npc:345} (level 24) roots around the pen just west of {area:69}, beside {npc:342}'s garden. Pull him away from the other boars and fight at full health."] = "{npc:345} (nivel 24) hoza alrededor del corral justo al oeste de {area:69}, junto al huerto de {npc:342}. Apártalo de los demás jabalíes y pelea con la salud llena.",

	-- Step 32: Martie Jainrose
	-- {npc:342} Martie Jainrose
	["{npc:342}'s garden is at the west end of town."] = "El huerto de {npc:342} está en el extremo oeste del pueblo.",

	-- Step 33: Rethban Caverns
	-- {npc:342} Martie Jainrose · {area:98} Rethban Caverns · {quest:347} Rethban Ore
	["Follow the road north-west from {npc:342}'s garden into {area:98}: the Redridge gnolls (20-21) inside drop {quest:347}."] = "",

	-- Step 34: Lakeshire
	-- {npc:342} Martie Jainrose
	["Back east through town from {npc:342}'s garden: two Wanted posters hang on the town hall doorway."] = "De vuelta al este por el pueblo desde el huerto de {npc:342}: hay dos carteles de SE BUSCA en la entrada del ayuntamiento.",
	["The Wanted poster on the town hall doorway"] = "El cartel de SE BUSCA en la entrada del ayuntamiento",
	["The Wanted poster beside it"] = "El cartel de SE BUSCA de al lado",

	-- Step 35: Alther's Mill
	-- {quest:98386} Alther's Mill
	-- plural, as words: Greater Tarantulas = {npc:505} Greater Tarantula · Tarantula Eggs = {object:673101} Tarantula Egg
	["Greater Tarantulas crawl on the slopes around {quest:98386}, north-east of the lake; their Tarantula Eggs lie on the ground among them: click six."] = "Las tarántulas superiores andan por las laderas alrededor de {quest:98386}, al noreste del lago; sus huevos de tarántula están en el suelo entre ellas: haz clic en seis.",

	-- Step 36: Blackrock camps
	["Blackrock camps"] = "Campamentos Roca Negra",
	-- {area:1000} Galardell Valley · {area:2099} Stonewatch Keep
	["South-east from the mill, west of {area:1000}'s gnolls, to the Blackrock camps east of {area:2099}. Renegades, Grunts and Outrunners fill them; keep east of the keep, whose orcs are elite. Weapon racks and swords lie about the camps; meat haunches, grain sacks and water barrels hold the supplies."] = "Al sureste desde el molino, al oeste de los gnolls de {area:1000}, hasta los campamentos Roca Negra al este de {area:2099}. Los llenan renegados, gruñones y batidores; quédate al este del bastión, cuyos orcos son élite. Hay armeros y espadas por los campamentos; los perniles, sacos de grano y barriles de agua tienen los suministros.",
	-- {item:280841} Stolen Weapon
	["{item:280841}: weapon racks and swords on the ground"] = "{item:280841}: armeros y espadas en el suelo",
	-- {item:280839} Blackrock Supplies
	["{item:280839}: meat haunches, grain sacks, water barrels"] = "{item:280839}: perniles, sacos de grano, barriles de agua",

	-- Step 37: Incinerator Gar'im
	["Gar'im keeps to the cave at the camps' south end with his imp and two orcs. Elite: group up if you can; solo, pull the orcs at the mouth first and interrupt his fire cast."] = "Gar'im se queda en la cueva del extremo sur de los campamentos con su diablillo y dos orcos. Élite: agrúpate si puedes; solo, atrae primero a los orcos de la entrada e interrumpe su hechizo de fuego.",

	-- Step 38: Galardell Valley
	-- {npc:703} Lieutenant Fangore · {area:2099} Stonewatch Keep
	["North up the valley's east side. Shadowhide gnolls fill it; {npc:703} (26) and his two guards stand at its north end: clear the gnolls around him first and fight at full health. Stay out of {area:2099} to the west until the watch tower: its orcs are elite."] = "Al norte por el lado este del valle. Lo llenan gnolls Pielsombra; {npc:703} (26) y sus dos guardias están en su extremo norte: despeja primero los gnolls de alrededor y pelea con la salud llena. No entres a {area:2099}, al oeste, hasta la atalaya: sus orcos son élite.",
	-- {item:1075} Shadowhide Pendant
	["{item:1075}: any Shadowhide gnoll"] = "{item:1075}: cualquier gnoll Pielsombra",

	-- Step 39: A Watchful Eye
	-- {object:31} Old Lion Statue
	["The {object:31} stands at the valley's east edge."] = "{object:31} está en el borde este del valle.",

	-- Step 40: Looking Further
	-- {area:2099} Stonewatch Keep
	["West to the intact watch tower beside {area:2099}: climb it and leave the Glyph in the empty jar at the top."] = "Al oeste hasta la atalaya intacta junto a {area:2099}: súbela y deja el glifo en la jarra vacía de arriba.",

	-- Step 41: Stonewatch Keep
	-- {npc:334} Gath'Ilzogg
	-- plural, as words: Blackrock Shadowcasters = {npc:436} Blackrock Shadowcaster
	["The keep stands beside the tower. {npc:334} (elite) waits in the keep's top room with two guards and a dragon; Blackrock Shadowcasters (elite) and Sentries stand on its west side, so pull one at a time on the way in, and hug the right wall as you enter his room so you don't pull him at once. Elite: group up if you can."] = "El bastión está junto a la torre. {npc:334} (élite) espera en la sala de arriba del bastión con dos guardias y un dragón; los nigromantes Roca Negra (élite) y los centinelas están en su lado oeste, así que atráelos de a uno al entrar, y pégate a la pared derecha al entrar en su sala para no atraerlo de golpe. Élite: agrúpate si puedes.",

	-- Step 42: Yowler
	-- {area:95} Redridge Canyons · {area:997} Render's Valley · {npc:518} Yowler
	-- plural, as words: Redridge Alphas = {npc:445} Redridge Alpha
	["From the keep head back west along the lake's north shore and north up the {area:95}. Just south of {area:997}, {npc:518}, a level 25 gnoll, walks among the Redridge Alphas and Mystics."] = "Desde el bastión vuelve al oeste por la orilla norte del lago y sube al norte por {area:95}. Justo al sur de {area:997}, {npc:518}, un gnoll de nivel 25, anda entre los alfas y místicos de Crestagrana.",

	-- Step 43: Render's Valley
	-- {area:95} Redridge Canyons · {area:997} Render's Valley · {area:69} Lakeshire
	-- plural, as words: Blackrock Champions = {npc:435} Blackrock Champion
	["From the keep head back west along the lake's north shore and north up the {area:95} to {area:997}; {area:69}'s hand-ins wait for Keeshan's escort, which ends there. Blackrock Champions camp in the valley."] = "Desde el bastión vuelve al oeste por la orilla norte del lago y sube al norte por {area:95} hasta {area:997}; las entregas de {area:69} esperan a la escolta de Keeshan, que termina allí. Los campeones Roca Negra acampan en el valle.",
	-- {npc:435} Blackrock Champion
	["{npc:435}, below ground"] = "{npc:435}, bajo tierra",

	-- Step 44: Corporal Keeshan
	-- {zone:1428} Burning Steppes · {area:69} Lakeshire
	["Keeshan hides at the very north end of the valley, by the {zone:1428} border. Escort him down to {area:69}; Blackrock orcs ambush you on the way."] = "Keeshan se esconde en el extremo norte del valle, junto a la frontera con {zone:1428}. Escóltalo hasta {area:69}; los orcos Roca Negra te emboscan en el camino.",
	-- {npc:349} Corporal Keeshan
	["{npc:349}, below ground"] = "{npc:349}, bajo tierra",

	-- Step 45: Magistrate Solomon: Gath'Ilzogg
	-- {npc:344} Magistrate Solomon
	["{npc:344}, in the town hall"] = "{npc:344}, en el ayuntamiento",

	-- Step 47: Back to Lakeshire
	-- {area:69} Lakeshire
	["Back to {area:69}"] = "De vuelta a {area:69}",
	-- {area:69} Lakeshire · {npc:900} Bailiff Conacher · {npc:344} Magistrate Solomon · {npc:382} Marshal Marris · {npc:341} Foreman Oslow · {npc:903} Guard Howe
	["Into {area:69} from the north with Keeshan: {npc:900} and {npc:344} in the town hall, {npc:382} and {npc:341} at the north end of the bridge, then over the bridge to {npc:903} and the gryphons."] = "Entra a {area:69} desde el norte con Keeshan: {npc:900} y {npc:344} en el ayuntamiento, {npc:382} y {npc:341} en el extremo norte del puente, luego cruza el puente hasta {npc:903} y los grifos.",
	-- {npc:415} Verner Osgood
	["{npc:415}, by the road on the way to the bridge"] = "{npc:415}, junto al camino, de camino al puente",
	-- {npc:903} Guard Howe
	["{npc:903}, by the gryphons south of the bridge"] = "{npc:903}, junto a los grifos al sur del puente",
	-- {area:42} Darkshire · {zone:1431} Duskwood
	["Next: the gryphon to {area:42} for {zone:1431}'s second loop (the {zone:1431} guide)."] = "Lo siguiente: el grifo a {area:42} para el segundo circuito de {zone:1431} (la guía de {zone:1431}).",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Already carrying six? Hand them in now"] = "¿Ya tienes seis? Entrégalas ahora",
	-- ["Back to {zone:1429}"] = "De vuelta a {zone:1429}",
	-- ["Bellygrub"] = "Panzallena",
	-- ["Cross the long bridge north into town. {npc:341} and {npc:382} stand at the north end of the bridge, {npc:900} in the town hall, {npc:381} and {npc:266} on the docks, {npc:343} at the inn, {npc:342} in her garden at the west end."] = "Cruza el puente largo al norte hasta el pueblo. {npc:341} y {npc:382} están en el extremo norte del puente; {npc:900}, en el ayuntamiento; {npc:381} y {npc:266}, en los muelles; {npc:343}, en la posada; {npc:342}, en su huerto del extremo oeste.",
	-- ["East past the mill and across the river. Shadowhide gnolls fill the valley; {npc:703} (26, well above you) leads them at its north end: clear his escort first and fight him at full health. Stay out of {area:2099} to the south: its orcs are elite."] = "Al este, pasando el molino y cruzando el río. Los gnolls Pielsombra llenan el valle; {npc:703} (26, muy por encima de ti) los dirige desde el extremo norte: acaba primero con su escolta y pelea con él con la salud completa. No entres en {area:2099}, al sur: sus orcos son élite.",
	-- ["Fly to {area:108} and ride north-west to the coast: the {object:177790} lies on the sea floor off the shore. Then ride east along the road through Elwynn to Redridge."] = "Vuela a {area:108} y cabalga al noroeste hasta la costa: {object:177790} está en el fondo del mar, frente a la orilla. Luego cabalga al este por el camino a través de Elwynn hasta Crestagrana.",
	-- ["Follow the road along the south shore of {area:68} to the gryphon master. {npc:1070} and {npc:903} stand by the road next to her."] = "Sigue el camino por la orilla sur de {area:68} hasta la maestra de grifos. {npc:1070} y {npc:903} están junto al camino, a su lado.",
	-- ["For {npc:3649}, on the return to {area:442} (06-ashenvale)"] = "Para {npc:3649}, al volver a {area:442} (06-ashenvale)",
	-- ["Gnolls toward {area:1002}"] = "Gnolls hacia {area:1002}",
	-- ["Greater Tarantulas crawl on the slopes around the mill north-east of the lake; Blackrock Renegades hold the mill itself."] = "Las Tarántulas superiores ({npc:505}) trepan por las laderas alrededor del molino, al noreste del lago; los Renegados Roca Negra ({npc:437}) ocupan el molino.",
	-- ["Head north out of {area:69} up the {area:95} to {area:997}. Blackrock Champions camp in the valley."] = "Sal de {area:69} hacia el norte y sube por {area:95} hasta {area:997}. Los Campeones Roca Negra ({npc:435}) acampan en el valle.",
	-- ["Lake murlocs"] = "Múrlocs del lago",
	-- ["Level 18 and 20 spells"] = "Hechizos de nivel 18 y 20",
	-- ["Murloc Flesheaters and Tidecallers line the south shore east of the bridge. Any of them can carry a {item:1467} or a fin."] = "Los Comecarnes múrloc ({npc:422}) y los Llamamareas múrloc ocupan la orilla sur al este del puente. Cualquiera puede llevar un {item:1467} o una aleta.",
	-- ["Next: the gryphon to {area:42} for {zone:1431}'s second loop (05-duskwood)."] = "Lo siguiente: el grifo a {area:42} para el segundo circuito de {zone:1431} (05-duskwood).",
	-- ["Redridge Mongrels and other gnolls hold the hills east of {area:1002}, north of the road; Redridge Thrashers prowl among them, Poachers camp south of the road. Dire Condors and Great Goretusks roam the same hills."] = "Los Bastardos de Crestagrana ({npc:423}) y otros gnolls ocupan las colinas al este de {area:1002}, al norte del camino; los Descarnadores de Crestagrana ({npc:712}) merodean entre ellos, y los Furtivos acampan al sur del camino. Los Cóndores temibles ({npc:428}) y los Grandes dentosangre ({npc:547}) recorren las mismas colinas.",
	-- ["Shaman training"] = "Entrenamiento de chamán",
	-- ["Swim east from the bridge into {area:68}; the chest lies on the lake bed."] = "Nada al este desde el puente hacia {area:68}; el cofre está en el fondo del lago.",
	-- ["The Wanted poster by the inn: {npc:703}, in {area:1000}"] = "El cartel de Se busca junto a la posada: {npc:703}, en {area:1000}",
	-- ["The cemetery lies north of the village. Skeletal Horrors and Skeletal Fiends (23-25) walk its southern half and carry the fingers; for the fangs, Flesh Eaters (24-25) drop the most, so leave the Bone Chewers, Plague Spreaders and Fetid Corpses (26-30) further in alone. {npc:522}, an elite, wanders the graves: keep away from him.\nCareful: Eliza, a level 31 elite, rises from her grave at the cemetery's north end: keep away from it."] = "El cementerio está al norte de la aldea. Los horrores esqueléticos y mefistos esqueléticos (23-25) andan por su mitad sur y llevan los dedos; para los colmillos, los comecarnes (24-25) son los que más sueltan, así que deja en paz a los masticahuesos Oseral, propagadores de la Peste y cadáveres fétidos (26-30) más adentro. {npc:522}, un élite, deambula entre las tumbas: mantente lejos de él.\nCuidado: Eliza, élite de nivel 31, se levanta de su tumba en el extremo norte del cementerio: mantente lejos.",
	-- ["The cemetery lies north of the village. Skeletal Horrors and Skeletal Fiends walk its southern half. {npc:522}, an elite, wanders the graves: keep away from him."] = "El cementerio está al norte del pueblo. Los horrores esqueléticos y los mefistos esqueléticos recorren su mitad sur. {npc:522}, un élite, deambula entre las tumbas: mantente lejos de él.",
	-- ["The hermit's shack stands in the woods north-east of the {area:492}."] = "La choza del ermitaño está en el bosque al noreste de {area:492}.",
	-- ["The road from Elwynn enters Redridge at {area:1002}. {npc:464} stands where the roads to Redridge and {zone:1431} meet."] = "El camino de Elwynn entra en Crestagrana por {area:1002}. {npc:464} está donde se juntan los caminos a Crestagrana y a {zone:1431}.",
	-- ["The road into {zone:1429}"] = "El camino a {zone:1429}",
	-- ["The {area:442} boat docks at {area:17203}. Walk up into the city for training and {npc:1646}, then leave by the main gate and follow the road east through {zone:1429}."] = "El barco de {area:442} atraca en {area:17203}. Sube a la ciudad para entrenar y ver a {npc:1646}; luego sal por la puerta principal y sigue el camino al este por {zone:1429}.",
	-- ["Tram to {zone:1455}"] = "Tranvía a {zone:1455}",
	-- ["{area:492}: kill these as you meet them"] = "{area:492}: mata a estos según te los encuentres",
	-- ["{item:1075}: any Shadowhide gnoll"] = "{item:1075}: cualquier gnoll Pielsombra",
	-- ["{item:280911}: Redridge Thrashers"] = "{item:280911}: Descarnadores de Crestagrana ({npc:712})",
	-- ["{item:3014}: any Blackrock orc"] = "{item:3014}: cualquier orco Roca Negra",
	-- ["{item:3014}: the Blackrock Renegades at the mill"] = "{item:3014}: los renegados Roca Negra del molino",
	-- ["{item:4371}, from {npc:3133}, if you have none"] = "{item:4371}, de {npc:3133}, si no tienes",
	-- ["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: la Carta de Thundris de {area:442}",
	-- ["{npc:266}, by the docks"] = "{npc:266}, junto a los muelles",
	-- ["{npc:332} is at SI:7 in {object:2100}, {npc:6122} in the {object:2164}'s cellar in the {object:2101}, {npc:376} in the Cathedral of Light."] = "{npc:332} está en el IV:7, en {object:2100}; {npc:6122}, en el sótano de {object:2164}, en {object:2101}; {npc:376}, en la catedral.",
	-- ["{npc:332}: {npc:7024} in {zone:1436} takes it, at the end of {zone:1431}"] = "{npc:332}: la recibe {npc:7024} en {zone:1436}, al final de {zone:1431}",
	-- ["{npc:341}: after {quest:89}"] = "{npc:341}: después de {quest:89}",
	-- ["{npc:344}, in the town hall"] = "{npc:344}, en el ayuntamiento",
	-- ["{npc:345} (level 24) roots around the pen just west of {area:69}. Pull him away from the other boars and fight at full health."] = "{npc:345} (nivel 24) hoza en el corral justo al oeste de {area:69}. Apártalo de los otros jabalíes y pelea con la salud completa.",
	-- ["{npc:376}: {npc:11401} in {zone:1457} takes it, later"] = "{npc:376}: la recibe {npc:11401} en {zone:1457}, más adelante",
	-- ["{npc:376}: {npc:11406} in {zone:1455} takes it, later"] = "{npc:376}: la recibe {npc:11406} en {zone:1455}, más adelante",
	-- ["{npc:376}: {npc:258785} in {zone:1455} takes it, later"] = "{npc:376}: la recibe {npc:258785} en {zone:1455}, más adelante",
	-- ["{npc:6122}: {npc:6244} in the {zone:1413} takes it, later"] = "{npc:6122}: la recibe {npc:6244} en {zone:1413}, más adelante",
	-- ["{zone:1431} is next: follow the road west to {area:1002}, then south to {area:42}."] = "Sigue {zone:1431}: toma el camino al oeste hasta {area:1002} y luego al sur hasta {area:42}.",
	-- ["{zone:1453} class quests"] = "Misiones de clase de {zone:1453}",
	-- ["{zone:1453} has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455}, train with {npc:258098}, then ride the tram back."] = "{zone:1453} no tiene instructor de chamanes: toma {area:2257} desde {object:28027} hasta {zone:1455}, entrena con {npc:258098} y luego regresa en el tranvía.",
}
