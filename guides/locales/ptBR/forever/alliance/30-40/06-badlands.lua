-- Portuguese (Brazil) (ptBR): the guide forever/alliance/30-40/06-badlands (forever/alliance/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Voe para {area:144}",
	-- {area:144} Thelsamar · {zone:1432} Loch Modan
	["Fly to {area:144} in {zone:1432}."] = "",

	-- Step 2: To Thelsamar
	-- {area:144} Thelsamar
	["To {area:144}"] = "Para {area:144}",
	-- {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:144} Thelsamar
	["Follow the road east through {zone:1426} and the tunnel into {zone:1432} to {area:144}."] = "",

	-- Step 3: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, no subterrâneo",

	-- Step 4: Prospector Ironband
	-- {zone:1418} Badlands
	["South-east along the loch to Ironband's dig site, right on the way to the {zone:1418} pass."] = "",
	-- {npc:1344} Prospector Ironband · {zone:1455} Ironforge
	["{npc:1344}, from {zone:1455}"] = "",

	-- Step 5: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "Rumo a {zone:1418}",

	-- Step 6: Dorgaron
	-- {npc:269577} Dorgaron · {area:346} Hammertoe's Digsite · {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["{npc:269577} of the Explorers' League camps at the foot of the pass. His artifacts drop from the Shadowforge diggers at {area:346} and the Stonevault Bonesnappers at {area:345}, and the helmet lies in the Shadowforge camp."] = "{npc:269577}, da Liga dos Exploradores, acampa no pé da passagem. Os artefatos dele caem dos escavadores Umbraforja em {area:346} e dos Quebraossos da Abóbada de Pedra em {area:345}, e o capacete está no acampamento Umbraforja.",
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {zone:1418} Badlands
	["{npc:269577}: keep it, the {item:278404} waits for the 40-50 {zone:1418} visit"] = "{npc:269577}: guarde-o, o {item:278404} fica para a visita a {zone:1418} no 40-50",

	-- Step 8: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2910} Prospector Ryedol · {npc:2860} Sigrun Ironhew
	["Head back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Volte para oeste até a estrada e siga por ela para o sul, saindo de {zone:1432} pela passagem até {zone:1418}. {npc:2910} e {npc:2860} acampam lado a lado na escavação.",

	-- Step 9: Hammertoe's Digsite: kill these as you meet them
	-- {area:346} Hammertoe's Digsite
	["{area:346}: kill these as you meet them"] = "{area:346}: vá matando estes pelo caminho",
	-- {npc:269577} Dorgaron
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Shadowforge Ruffians = {npc:4845} Shadowforge Ruffian
	["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it. Careful: Shadowforge Ruffians (36-37, elite) walk among them, most on the slopes between the pass and the camp: pull the Tunnelers and Darkweavers away from them."] = "",
	-- {item:278403} Explorers' League Mining Helmet
	["{item:278403}, in the Shadowforge camp"] = "{item:278403}, no acampamento Umbraforja",
	-- {item:7847} Buzzard Gizzard
	-- plural, as words: Starving Buzzards = {npc:2829} Starving Buzzard · Giant Buzzards = {npc:2831} Giant Buzzard
	["{item:7847}: the Starving Buzzards (35-37) circling the hills north of the digsite drop it most often; leave the Giant Buzzards (39-41) of the far west"] = "{item:7847}: os Urubus Famintos (35-37) que voam em círculos pelas colinas ao norte da escavação são os que mais soltam; deixe os Urubus Gigantes (39-41) do extremo oeste",

	-- Step 10: The excavation crate
	["The excavation crate"] = "O caixote da escavação",
	["Head north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Siga para nordeste até a escavação abandonada; o caixote de suprimentos está lá, no meio dos ogros Arrota-pó.",

	-- Step 11: Hammertoe's Digsite
	-- {area:1517} Uldaman
	["Ryedol's next errand goes into {area:1517}: skip it."] = "A próxima tarefa de Ryedol é em {area:1517}: pule.",

	-- Step 12: Valley of Fangs
	-- {npc:4618} Martek the Exiled · {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {zone:1418} Badlands
	["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {zone:1418}."] = "{npc:4618} e {npc:2817} acampam juntos em {area:1877}, no meio de {zone:1418}.",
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
	["{item:7847}, if you still need one: the Buzzards east of {area:345} drop it only rarely"] = "{item:7847}, se ainda precisar de uma: os Urubus a leste de {area:345} raramente a soltam",

	-- Step 15: Theldurin the Lost
	-- {area:1517} Uldaman
	["Theldurin sits by the ruined camp south of the trogg camp. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Theldurin está sentado junto ao acampamento em ruínas, ao sul do acampamento dos troggs. A tábua dele fica logo na entrada da caverna de {area:1517}, ao lado de elites de nível 38: uma missão para grupo.",

	-- Step 16: Lotwil Veriatus
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus
	["Head west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Siga para oeste até {area:1878}; {npc:2921} trabalha junto às máquinas dele, bem no meio.",

	-- Step 17: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Elementais Inferiores da Rocha",
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus · {npc:1470} Ghak Healtouch · {npc:2860} Sigrun Ironhew · {npc:269756} Malevolent Mirage
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard · Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards. The Dustbelcher Ogres (38-39) on the {area:1878}'s west side drop {npc:2860}'s scrap. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth.\nCareful: the Lesser Rock Elementals are 37-39 and hit hard: fight them one at a time."] = "Os Elementais Inferiores da Rocha vagam por {area:1878} a oeste de {npc:2921}; qualquer elemental da rocha pode soltar os Estilhaços de Elemental da Rocha de {npc:1470}. Os Ogros Arrota-pó (38-39) no lado oeste de {area:1878} soltam a sucata de {npc:2860}. Cuidado: um {npc:269756}, elite de nível 42, vaga por {area:1878}: mantenha distância.\nCuidado: os Elementais Inferiores da Rocha são 37-39 e batem forte: enfrente-os um de cada vez.",
	-- {item:4630} Scrap Metal
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["{item:4630}, from the Dustbelcher Ogres"] = "{item:4630}, dos Ogros Arrota-pó",

	-- Step 19: The Ancient Chest
	-- {object:126260} Ancient Chest
	["The {object:126260}"] = "{object:126260}",
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Head north to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Siga para o norte até a entrada de {area:1517}, no norte de {zone:1418}: o baú fica logo na entrada da caverna. {npc:2932} e os Golens de Obsidiana (38) ficam ao lado dele, e Escavadores Umbraforja (35-36) trabalham no túnel, todos elite: mantenha o grupo unido.",
	-- {item:4631} Tablet of Ryun'eh
	["{item:4631}; below ground"] = "{item:4631}; no subterrâneo",

	-- Step 20: Valley of Fangs
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:1517} Uldaman · {area:345} Agmond's End
	["{npc:2817} camps in the {area:1877}, on the road between {area:1517} and {area:345}."] = "",

	-- Step 21: Sigrun Ironhew
	-- {area:1877} Valley of Fangs · {area:346} Hammertoe's Digsite · {npc:2860} Sigrun Ironhew
	["East from the {area:1877} to {area:346}: {npc:2860} takes the scrap metal."] = "Para leste, de {area:1877} até {area:346}: {npc:2860} recebe a sucata.",

	-- Step 22: Theldurin the Lost
	-- {area:345} Agmond's End
	["Head south to {area:345}."] = "Siga para o sul até {area:345}.",
	-- {quest:727} To Ironforge for Yagyin's Digest · {npc:2786} Gerrig Bonegrip · {zone:1455} Ironforge
	["{quest:727}: for {npc:2786} in {zone:1455}, keep it"] = "",

	-- Step 23: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "Elementais da Rocha",
	-- {npc:2921} Lotwil Veriatus · {npc:269756} Malevolent Mirage · {area:1878} Dustbowl
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Giant Buzzards = {npc:2831} Giant Buzzard · Elder Crag Coyotes = {npc:2729} Elder Crag Coyote
	["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth."] = "Os Elementais da Rocha vagam a sudeste de {npc:2921}; Urubus Gigantes e Coiotes Anciões do Rochedo dividem a planície a oeste deles. Cuidado: um {npc:269756}, elite de nível 42, vaga por {area:1878}: mantenha distância.",

	-- Step 25: To Stoutlager Inn
	-- {area:2101} Stoutlager Inn
	["To {area:2101}"] = "Para {area:2101}",

	-- Step 26: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, in the inn; below ground"] = "{npc:1470}, na estalagem; no subterrâneo",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {npc:217590} crawls about the {area:596}: catch one with the tool from {npc:217412}'s Entomology Starter Kit."] = "Um {npc:217590} rasteja por {area:596}: capture um com a ferramenta do kit de entomologia de {npc:217412}.",
	-- ["Buzzards circle the plain to the east. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: the Stonevault Bonesnappers are 39-40 and the Shamans 40-41, a level or two over you here: pull them from the camp's edge, one at a time.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Urubus voam em círculos pela planície a leste. Cuidado: os Espancadores, Xamãs e Caçadores de Serpes Arrota-pó (40-43) acampam bem a sudoeste: deixe-os.\nO esqueleto surrado fica na beira do acampamento de troggs da Abóbada de Pedra; {quest:739}, o assassino de Agmond, anda entre os Quebraossos.\nCuidado: os Quebraossos da Abóbada de Pedra são 39-40 e os Xamãs 40-41, um ou dois níveis acima de você aqui: puxe-os da beira do acampamento, um de cada vez.\nCuidado: os Grandes Arrota-pó são de nível 44-45. Eles usam {spell:5242} e {spell:1160}, e abaixo de 50% de vida chamam aliados a até 15 metros. Sete deles ficam a cerca de 750 metros ao sul de {area:340}.",
	-- ["Fly to Theramore"] = "Voe para a Ilha Theramore",
	-- ["Fly to {area:150}"] = "Voe para {area:150}",
	-- ["Follow the road north to {area:608}."] = "Siga a estrada para o norte até {area:608}.",
	-- ["Follow the road north to {area:608}: {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "Siga a estrada para o norte até {area:608}: {npc:5396} fica na ponta sul, {npc:5638} no meio e {npc:1182} ao norte.",
	-- ["Follow the road south to {area:2407}."] = "Siga a estrada para o sul até {area:2407}.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "Siga a estrada para o oeste pelo norte de {zone:1443} até as ruínas de {area:2405}. A torre de {npc:11863} fica no morro dali, a caminho do naufrágio.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}; the wrecked ship's chest lies on the shore just west of them."] = "Siga a estrada para o oeste pelo norte de {zone:1443} até as ruínas de {area:2405}; o baú do navio naufragado está na praia logo a oeste delas.",
	-- ["For {npc:4454} at the {area:2240}: the {zone:1446} guide passes him at 45, keep it"] = "Para {npc:4454} em {area:2240}: o guia de {zone:1446} passa por ele no nível 45, guarde-o",
	-- ["Greater Rock Elementals"] = "Elementais Maiores da Rocha",
	-- ["Head north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Siga para nordeste até as ruínas anãs no norte de {zone:1418}; o baú fica no meio dos anões de Umbraforja. {npc:2745}, ali perto, é elite: dê distância.",
	-- ["Lesser Rock Elementals"] = "Elementais Inferiores da Rocha",
	-- ["Maraudine centaurs"] = "Centauros Maraudinos",
	-- ["Off the boat, walk up the pier to Baldruc, the flight master by the gate of {area:514}."] = "Ao descer do barco, suba o cais até Baldruc, o mestre de voo junto ao portão de {area:514}.",
	-- ["Ogres and buzzards"] = "Ogros e urubus",
	-- ["Rackmore's chest lies just south-east of the {object:177673}."] = "O baú de Rackmore fica logo a sudeste do {object:177673}.",
	-- ["Ride back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Volte a oeste até a estrada e siga por ela para o sul, saindo de {zone:1432} pelo desfiladeiro até {zone:1418}. {npc:2910} e {npc:2860} acampam lado a lado na escavação.",
	-- ["Ride north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Cavalgue para o nordeste até a escavação abandonada; o caixote de suprimentos está lá, entre os ogros Arrota-pó.",
	-- ["Ride north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Cavalgue para o nordeste até as ruínas anãs no norte de {zone:1418}; o baú fica entre os anões de Umbraforja. {npc:2745}, ali perto, é elite: mantenha distância.",
	-- ["Ride south to {area:345}."] = "Cavalgue para o sul até {area:345}.",
	-- ["Ride west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Cavalgue para o oeste até {area:1878}; {npc:2921} trabalha junto às máquinas dele, no meio da área.",
	-- ["Shadowforge camp"] = "Acampamento de Umbraforja",
	-- ["South-west into the gulches: only the Greater Rock Elementals there drop the bracers."] = "Ao sudoeste, nas ravinas: só os Elementais Maiores da Rocha de lá soltam os braceletes.",
	-- ["Take the boat to Theramore from the far pier."] = "Pegue o barco para a Ilha Theramore no píer mais distante.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east."] = "Os ogros Arrota-pó acampam logo ao sul do vale; qualquer um deles solta sucata. Urubus sobrevoam a planície a leste.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Os ogros Arrota-pó acampam logo ao sul do vale; qualquer um deles solta sucata. Urubus voam em círculos pela planície a leste.\nO esqueleto surrado fica na beira do acampamento de troggs da Abóbada de Pedra; {quest:739}, o assassino de Agmond, anda entre os Quebraossos.\nCuidado: os Grandes Arrota-pó são de nível 44-45. Eles usam {spell:5242} e {spell:1160}, e abaixo de 50% de vida chamam aliados a até 15 metros. Sete deles ficam a cerca de 750 metros ao sul de {area:340}.",
	-- ["The Greater Rock Elementals (level 42) walk the far south-west corner below {area:342}; pull them one at a time. The Dustbelcher Wyrmhunters and Maulers at {area:342} also drop scrap."] = "Os Elementais Maiores da Rocha (nível 42) andam no extremo sudoeste, abaixo de {area:342}; puxe um de cada vez. Os Caçadores de Serpes e Espancadores Arrota-pó em {area:342} também soltam sucata.",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}."] = "Os Elementais Inferiores da Rocha vagam por {area:1878}, a oeste de {npc:2921}.",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards."] = "Os Elementais Inferiores da Rocha vagam por {area:1878}, a oeste de {npc:2921}; todo elemental da rocha pode soltar os Estilhaços de Elemental da Rocha de {npc:1470}.",
	-- ["The Maraudine centaurs hold the {area:607} west of the graveyard; every kind drops the totems."] = "Os centauros Maraudinos ocupam {area:607}, a oeste do cemitério; todos os tipos soltam os totens.",
	-- ["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west."] = "Os Elementais da Rocha vagam a sudeste de {npc:2921}; Urubus Gigantes e Coiotes Anciões do Rochedo dividem a planície a oeste deles.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it."] = "Os anões de Umbraforja acampam logo ao norte da escavação; o Mapa Amassado e o capacete de mineração de {npc:269577} estão entre as barracas. Escavadores e Tecetrevas carregam a picareta de Ryedol e os artefatos de {npc:269577}. Coiotes do Rochedo vagam pelas encostas ao redor.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map lies among their tents. Tunnelers and Darkweavers carry Ryedol's pick. Crag Coyotes roam the slopes around it."] = "Os anões de Umbraforja acampam logo ao norte da escavação; o Mapa Amassado está entre as barracas. Escavadores e Tecetrevas carregam a picareta de Ryedol. Coiotes do Rochedo vagam pelas encostas ao redor.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it, and any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Os nagas Lâmina Sinuosa dominam a costa noroeste, ao norte da torre de {npc:11863}; a bolsa de Karnitol está no fundo do mar diante dela, e qualquer naga pode soltar a chave dourada de Rackmore. Nade até {area:2406}, na ponta extrema norte, e use o {item:15766} no {object:177673}: {npc:12369} (38) surge; mate-o para obter {quest:6027}.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Os nagas Lâmina Sinuosa dominam a costa noroeste, ao norte da torre de {npc:11863}; a bolsa de Karnitol está no fundo do mar diante dela. Nade até {area:2406}, na ponta extrema norte, e use o {item:15766} no {object:177673}: {npc:12369} (38) surge; mate-o para obter {quest:6027}.",
	-- ["The battered skeleton lies just east of the ogres, at the edge of the Stonevault trogg camp; the Bonesnappers and Shamans around it drop the flakes. Theldurin sits by the ruined camp further south."] = "O esqueleto danificado fica logo a leste dos ogros, na beira do acampamento dos troggs da Abóbada de Pedra; os Quebraossos e Xamãs ao redor soltam as lascas. Theldurin está sentado junto ao acampamento em ruínas, mais ao sul.",
	-- ["The clams lie on Stranglethorn's north-west coast, in the next guide: keep it"] = "Os mariscos ficam no litoral noroeste da Selva do Espinhaço, no próximo guia: guarde-a",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit."] = "Os demônios se reúnem em {area:602}, no sul de {zone:1443}: canisvis (Manávoros, Caça-magos e Caçadores do Meridiano), Donzelas e Irmãs do Éter e Capitães dos Guardiões da Ruína ao redor do fosso.",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit.\nCareful: Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "Os demônios se juntam em {area:602}, no sul de {zone:1443}: canisvis (Manávoros, Caça-magos e Caçadores do Meridiano), Donzelas e Irmãs do Éter, e Capitães dos Guardiões da Ruína em volta do fosso.\nCuidado: a maioria dos monstros daqui faz patrulha, então é fácil puxar monstro a mais.",
	-- ["The flight master stands by the gate of {area:514}; {npc:5083} and {npc:4964} are inside the citadel."] = "O mestre de voo fica junto ao portão de {area:514}; {npc:5083} e {npc:4964} estão dentro da cidadela.",
	-- ["The next guide starts in Theramore."] = "O próximo guia começa na Ilha Theramore.",
	-- ["The skeleton's next task, Murdaloc, waits until the later {zone:1418} guide at 43."] = "A próxima tarefa do esqueleto, Murdaloc, fica para o guia posterior de {zone:1418}, no nível 43.",
	-- ["The wrecked ship's chest lies just south-west of {npc:11863}'s tower."] = "O baú do navio naufragado fica logo a sudoeste da torre de {npc:11863}.",
	-- ["The wrecked ship's chest lies on the shore just west of {npc:11863}'s tower."] = "O baú do navio naufragado está na praia, logo a oeste da torre de {npc:11863}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["Theramore"] = "Ilha Theramore",
	-- ["Theramore flight master"] = "Mestre de voo de Theramore",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven; at the far south-east, use the {item:15848} to draw the Magrami Spectres."] = "Assoladores Mortos-vivos vagam pelos campos de ossos ao sul da Aldeia Magram, a leste das Ruínas de Mannoroc; no extremo sudeste, use o {item:15848} para atrair os Espectros Magrami.",
	-- ["Underwater"] = "Debaixo d'água",
	-- ["escort {npc:12277} back toward the graveyard"] = "escolte {npc:12277} de volta ao cemitério",
	-- ["for the Dustwallow loop in the next guide"] = "para o circuito do Pântano Vadeoso no próximo guia",
	-- ["for {npc:2786} in {zone:1455}: keep it"] = "para {npc:2786} em {zone:1455}: guarde-a",
	-- ["for {npc:3980} in {area:271}: keep it"] = "para {npc:3980} em {area:271}: guarde-a",
	-- ["for {npc:4454} in the {area:439}: the {zone:1446} guide crosses them at 45, keep it"] = "para {npc:4454} em {area:439}: o guia de {zone:1446} passa por lá no nível 45; guarde-a",
	-- ["for {npc:5637} in {zone:1455}: keep it"] = "para {npc:5637} em {zone:1455}: guarde-a",
	-- ["only if you carry {item:2868} (a blacksmith's craft)"] = "só se você tiver {item:2868} (feitas por ferreiros)",
	-- ["{area:144} flight master"] = "Mestre de voo de {area:144}",
	-- ["{area:345}: kill these as you meet them"] = "{area:345}: vá matando estes pelo caminho",
	-- ["{area:598}: kill these as you meet them"] = "{area:598}: vá matando estes pelo caminho",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766}, no {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881}, dos nagas Lâmina Sinuosa",
	-- ["{item:278402}, from the Shadowforge diggers and the Bonesnappers"] = "{item:278402}, dos escavadores Umbraforja e dos Quebraossos",
	-- ["{npc:11626}'s caravan stops on the road east of {area:606}. Take the quest and walk with the kodos past the {area:602}, killing the demons that jump them; talk to {npc:11596} at his camp east of the {area:596} afterwards."] = "A caravana de {npc:11626} para na estrada a leste de {area:606}. Pegue a missão e acompanhe os kodos, passando por {area:602} e matando os demônios que os atacam; depois fale com {npc:11596} no acampamento dele, a leste de {area:596}.",
	-- ["{npc:11863}'s tower stands on the hill east of the wreck."] = "A torre de {npc:11863} fica no morro a leste do naufrágio.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard."] = "{npc:12277} está presa no acampamento centauro a oeste do cemitério. Liberte-a e mantenha-a viva na saída; ela para perto do cemitério.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277} está presa no acampamento dos centauros a oeste do cemitério. Liberte-a e mantenha-a viva na saída; ela para junto ao cemitério.\nCuidado: os grupos da escolta vêm juntos e só aparecem durante ela, então não dá para limpar antes nem puxar um de cada vez. Limpar os centauros comuns do caminho antes de começar ajuda.",
	-- ["{npc:12369}, a centaur chieftain, camps on the north-west coast, north of {npc:11863}'s tower."] = "{npc:12369}, um chefe centauro, acampa no litoral noroeste, ao norte da torre de {npc:11863}.",
	-- ["{npc:1470}, in the inn"] = "{npc:1470}, na estalagem",
	-- ["{npc:217590}: catch it, for My Little Friends"] = "{npc:217590}: capture-o, para My Little Friends",
	-- ["{npc:2920}, beside {npc:2921}"] = "{npc:2920}, ao lado de {npc:2921}",
	-- ["{npc:2920}, beside {npc:2921}, trades for {item:2868}, a blacksmith's craft: this step shows only when you carry a pair."] = "{npc:2920}, ao lado de {npc:2921}, troca por {item:2868}, uma criação de ferreiro: este passo só aparece quando você leva um par.",
	-- ["{npc:2920}, beside {npc:2921}, wants {item:2868}, a blacksmith's craft: skip him unless you carry a pair."] = "{npc:2920}, ao lado de {npc:2921}, quer {item:2868}, um item de ferreiro: pule-o a menos que você tenha um par.",
	-- ["{npc:2921}'s last test is optional: five {item:4628}, which only the Greater Rock Elementals (42-44) in the south-western gulches drop, about one kill in five, well above your level. Take it only if you can handle them one at a time; otherwise hand in the slabs and move on."] = "O último teste de {npc:2921} é opcional: cinco {item:4628}, que só os Elementais Maiores da Rocha (42-44) das ravinas do sudoeste soltam, mais ou menos uma morte em cinco, bem acima do seu nível. Só faça se der conta deles um de cada vez; senão, entregue as lajes e siga em frente.",
	-- ["{npc:2921}'s next test needs crafted gear: skip it."] = "O próximo teste de {npc:2921} exige equipamento fabricado: pule.",
	-- ["{npc:4618} and {npc:2817} camp in the {area:1877}, on the road between {area:1517} and {area:345}."] = "{npc:4618} e {npc:2817} acampam em {area:1877}, na estrada entre {area:1517} e {area:345}.",
	-- ["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {area:3}."] = "{npc:4618} e {npc:2817} acampam juntos em {area:1877}, no meio de {area:3}.",
	-- ["{npc:5638}'s next task, {item:6245}, is a drop on the far coast: skip it."] = "A próxima tarefa de {npc:5638}, {item:6245}, é um saque no litoral distante: pule.",
	-- ["{npc:5638}, if 30-40/02 didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}, se o 30-40/02 não a pegou: o naufrágio fica abaixo da torre de {npc:11863}",
	-- ["{npc:5638}: the wreck is on the north-west coast, at the end of the loop"] = "{npc:5638}: o naufrágio fica na costa noroeste, no fim do circuito",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons."] = "{npc:6019} fica na beira de {area:596}, a sudoeste de {area:2407}; {object:176751} estão entre os esqueletos.",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons. A {npc:217590} crawls about the graveyard: catch one with the Entomology Starter Kit, then tick it off."] = "{npc:6019} fica na beira de {area:596}, a sudoeste de {area:2407}; {object:176751} estão entre os esqueletos. Um {npc:217590} rasteja pelo cemitério: capture um com o Entomology Starter Kit e depois marque o objetivo.",
	-- ["{object:177787} lies beside {object:35251}. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "{object:177787} fica ao lado de {object:35251}. A chave de prata dele cai dos caranguejos Estala-seca ao redor do naufrágio; a dourada vem dos nagas Lâmina Sinuosa na costa noroeste, a seguir.",
	-- ["{quest:739} himself (42) walks among the Bonesnappers: leave him for the later {zone:1418} guide at 43, and kill the Bonesnappers for this quest now."] = "O próprio {quest:739} (42) anda entre os Quebraossos: deixe-o para o guia posterior de {zone:1418} no nível 43, e mate agora os Quebraossos para esta missão.",
}
