-- Portuguese (Brazil) (ptBR): the guide forever/alliance/03-loch-modan (forever/alliance/03-loch-modan.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "Navio para {area:150}",
	-- {area:442} Auberdine
	["Sell and repair in {area:442} first: the next stretch is a long one."] = "Venda e conserte em {area:442} primeiro: o próximo trecho é longo.",

	-- Step 2: Menethil Harbor
	-- {zone:1437} Wetlands · {zone:1440} Ashenvale · {zone:1442} Stonetalon Mountains
	["Off the boat, walk up the pier to the flight master by the inn. Nothing to take here yet: Menethil's quests are for your {zone:1437} visit, after {zone:1440} and the {zone:1442}."] = "Ao descer do barco, suba o cais até o mestre de voo, junto à estalagem. Nada para pegar aqui ainda: as missões do Porto de Menethil ficam para a sua passada por {zone:1437}, depois de {zone:1440} e de {zone:1442}.",

	-- Step 3: Into Loch Modan
	-- {zone:1432} Loch Modan
	["Into {zone:1432}"] = "Rumo a {zone:1432}",
	-- {area:836} Dun Algaz · {zone:1437} Wetlands
	["Follow the road east out of Menethil and south through the {area:836} pass. Keep to the road: the {zone:1437} crocolisks and raptors beside it are over your level."] = "Siga a estrada para leste, saindo de Menethil, e para o sul pela passagem de {area:836}. Fique na estrada: os crocoliscos e raptores de {zone:1437} ao lado dela estão acima do seu nível.",

	-- Step 4: Algaz Station
	-- {npc:1343} Mountaineer Stormpike · {area:925} Algaz Station
	["{npc:1343} stands at the {area:925}, at the south end of the pass."] = "{npc:1343} fica em {area:925}, no extremo sul da passagem.",

	-- Step 5: Mountaineer Stormpike
	-- {npc:1343} Mountaineer Stormpike · {npc:1416} Grimand Elmore
	["{npc:1343}: {npc:1416}'s package"] = "{npc:1343}: o pacote de {npc:1416}",

	-- Step 6: Mountaineer Rockgar
	-- {npc:1342} Mountaineer Rockgar · {area:925} Algaz Station · {quest:455} The Algaz Gauntlet · {zone:1437} Wetlands
	["{npc:1342} stands right at {area:925}: take {quest:455} for your {zone:1437} return."] = "",
	-- {npc:1342} Mountaineer Rockgar · {zone:1437} Wetlands · {area:836} Dun Algaz
	["{npc:1342}: worked on the {zone:1437} guide's {area:836} pass"] = "",

	-- Step 7: Silver Stream Mine
	["East along the hills to the mine: the Miners' League crates sit in its tunnels among the Tunnel Rat kobolds."] = "Para leste pelas colinas até a mina: os caixotes da Liga dos Mineradores ficam nos túneis, entre os kobolds Ratatúnel.",
	-- {item:2640} Miners' Gear
	["{item:2640}, from the crates; below ground"] = "{item:2640}, dos caixotes; no subterrâneo",

	-- Step 8: Back to the Algaz Station
	-- {area:925} Algaz Station
	["Back to the {area:925}"] = "De volta a {area:925}",

	-- Step 9: Stonewrought Dam
	["Chief Engineer Hinderweir stands on top of the dam, up the ramp at its west end."] = "O Engenheiro-chefe Vedaçude fica no alto do dique, subindo a rampa na ponta oeste.",

	-- Step 10: The Suspicious Barrel
	-- {object:257} Suspicious Barrel
	["The {object:257}"] = "O {object:257}",
	-- plural, as words: Dark Iron Sappers = {npc:1222} Dark Iron Sapper
	["Walk east along the dam, down its eastern ramp, then back west along the foot of the dam on the land side: two Dark Iron Sappers guard the barrel. Kill them, then open the barrel: it ends this quest and starts the next."] = "Siga para leste pelo dique, desça pela rampa leste e volte para oeste pelo pé do dique, no lado da terra: dois Sapadores Ferro Negro guardam o barril. Mate-os e abra o barril: isso conclui esta missão e inicia a próxima.",

	-- Step 11: Stonewrought Dam
	-- {npc:1093} Chief Engineer Hinderweir VII · {npc:1073} Ashlan Stonesmirk · {area:205} Dun Modr · {zone:1437} Wetlands
	["{npc:1093}: for {npc:1073} in {area:205}, on the {zone:1437} visit"] = "",

	-- Step 12: The loch
	["The loch"] = "O lago",
	-- {object:665289} Discarded Fishing Toolbox (no name in this language: may be words) · {area:144} Thelsamar · {item:278051} Monogrammed Silver Hair Clip
	["South along the west shore. The {object:665289} lies on the loch bed at one of several places: east of {area:144} (48.1,39.7), a little south-west of there (45.7,43.4), or at the south end of the loch (48.7,54.4 or 50.6,53.3). If it isn't at the arrow, try the next place. Click it for the quest; the {item:278051} comes with it."] = "Ao sul pela margem oeste. {object:665289} fica no leito do lago em um de vários lugares: a leste de {area:144} (48.1,39.7), um pouco a sudoeste dali (45.7,43.4) ou no extremo sul do lago (48.7,54.4 ou 50.6,53.3). Se não estiver na seta, tente o próximo lugar. Clique nele para pegar a missão; {item:278051} vem junto.",
	-- {object:665289} Discarded Fishing Toolbox (no name in this language: may be words)
	["{object:665289}; underwater"] = "{object:665289}; debaixo d'água",

	-- Step 13: Thelsamar
	-- {npc:1684} Khara Deepwater · {npc:1105} Jern Hornhelm
	["{npc:1684} stands on the shore north-east of town, {npc:1105} by the inn."] = "{npc:1684} fica na margem a nordeste da cidade e {npc:1105}, junto à estalagem.",

	-- Step 14: Ironband's Excavation
	-- {npc:1345} Magmar Fellhew · {npc:1344} Prospector Ironband
	["Round the south end of the loch and head east to the dig. {npc:1345} and {npc:1344} stand together at its west edge."] = "Contorne a ponta sul do lago e siga para leste até a escavação. {npc:1345} e {npc:1344} ficam juntos na borda oeste dela.",

	-- Step 15: The dig site
	["The dig site"] = "O sítio de escavação",
	-- {item:2636} Carved Stone Idol · {quest:86613} Excavation Tools
	-- plural, as words: Stonesplinter Diggers = {npc:1167} Stonesplinter Digger · Berserk Troggs = {npc:1393} Berserk Trogg
	["Stonesplinter Diggers, Geomancers and Berserk Troggs hold the dig east of Ironband; any of them can drop a {item:2636}. Piles of Excavation Tools lie around the dig: open one and right-click the tools to start {quest:86613}, then gather six.\nCareful: Berserk Troggs (19-20) enrage below 40% health."] = "Escavadores e Geomantes Lascapedra e Troggs Berserk tomam a escavação a leste de Bandaferro; qualquer um deles pode soltar {item:2636}. Pilhas de Ferramentas de Escavação ficam ao redor da escavação: abra uma e clique com o botão direito nas ferramentas para iniciar {quest:86613}; depois, junte seis.\nCuidado: Troggs Berserk (19-20) enfurecem abaixo de 40% de vida.",
	-- {quest:86613} Excavation Tools
	["{quest:86613}: open a pile at the dig"] = "{quest:86613}: abra uma pilha na escavação",
	-- {quest:86613} Excavation Tools
	["Right-click the {quest:86613}"] = "Clique com o botão direito nas {quest:86613}",

	-- Step 17: Bingles' Missing Supplies
	-- {npc:6577} Bingles Blastenheimer
	["Stop by {npc:6577} on the east shore of the loch: his four toolboxes lie on the small islands just west in the water."] = "",

	-- Step 18: The Farstrider Lodge
	-- {npc:1154} Marek Ironheart · {npc:1187} Daryl the Youngling
	["North-east to the lodge on the hill. {npc:1154} stands inside, {npc:1187} outside."] = "Para nordeste, até o pavilhão na colina. {npc:1154} fica lá dentro e {npc:1187}, do lado de fora.",
	-- {npc:1154} Marek Ironheart
	["{npc:1154}, inside"] = "{npc:1154}, lá dentro",
	-- {npc:1154} Marek Ironheart
	["{npc:1154}: the loch crocolisks below the lodge"] = "{npc:1154}: os crocoliscos do lago abaixo do pavilhão",
	-- {npc:1187} Daryl the Youngling
	["{npc:1187}: 15 minutes"] = "{npc:1187}: 15 minutos",

	-- Step 19: Mountain Buzzards
	-- plural, as words: Mountain Buzzards = {npc:1194} Mountain Buzzard
	["Mountain Buzzards"] = "Urubus Montanheses",
	-- {quest:257} A Hunter's Boast
	-- plural, as words: Mountain Buzzards = {npc:1194} Mountain Buzzard
	["Mountain Buzzards circle the hills west and south of the lodge, back toward the dig. {quest:257} runs for 15 minutes."] = "Urubus Montanheses sobrevoam as colinas a oeste e ao sul do pavilhão, de volta rumo à escavação. {quest:257} dura 15 minutos.",

	-- Step 20: Daryl the Youngling
	["12 minutes"] = "12 minutos",

	-- Step 21: Elder Mountain Boars
	-- plural, as words: Elder Mountain Boars = {npc:1192} Elder Mountain Boar
	["Elder Mountain Boars"] = "Javalis Montanheses Anciões",
	-- {quest:258} A Hunter's Challenge
	-- plural, as words: Elder Mountain Boars = {npc:1192} Elder Mountain Boar
	["The Elder Mountain Boars roam the hills north-west of the lodge, along the east shore. {quest:258} runs for 12 minutes: kill five and go straight back to Daryl; the crocolisks come after."] = "Os Javalis Montanheses Anciões vagam pelas colinas a noroeste do pavilhão, ao longo da margem leste. {quest:258} dura 12 minutos: mate cinco e volte direto até Daryl; os crocoliscos ficam para depois.",

	-- Step 23: Daggerfang and the loch crocolisks
	-- {npc:270693} Daggerfang
	["{npc:270693} and the loch crocolisks"] = "{npc:270693} e os crocoliscos do lago",
	-- {npc:270693} Daggerfang
	-- plural, as words: Loch Crocolisks = {npc:1693} Loch Crocolisk
	["Back down to the east shore below the boars' hills: {npc:270693}, a crocolisk, patrols it among the Loch Crocolisks."] = "De volta à margem leste, abaixo das colinas dos javalis: {npc:270693}, um crocolisco, patrulha por ali entre os Crocoliscos Lacustres.",
	-- {item:2924} Crocolisk Meat
	-- plural, as words: Loch Crocolisks = {npc:1693} Loch Crocolisk
	["{item:2924}: Loch Crocolisks"] = "{item:2924}: Crocoliscos Lacustres",

	-- Step 25: Thelsamar
	-- {area:144} Thelsamar · {npc:1105} Jern Hornhelm · {npc:1572} Thorgrum Borrelson
	["Back west along the south shore to {area:144}: {npc:1105} by the inn, then {npc:1572} with the gryphons on the west side of town, on the way south."] = "De volta a oeste pela margem sul até {area:144}: {npc:1105} fica perto da estalagem; depois {npc:1572}, com os grifos, no lado oeste da cidade, no caminho para o sul.",
	-- {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["For {npc:1356} in {zone:1455}"] = "Para {npc:1356} em {zone:1455}",

	-- Step 26: Mountaineer Ylva
	-- {npc:269185} Headsplitter · {zone:1418} Badlands
	-- plural, as words: Stonevault Cave Hunters = {npc:4856} Stonevault Cave Hunter
	["South of Thelsamar, Ylva lies dead in the mouth of a trogg cave. Take her banner, raise it beside her and hold the spot: troggs come in waves from both sides, then {npc:269185}.\nCareful: Stonevault Cave Hunters (36, elite) patrol the {zone:1418} pass just south of Ylva: stand north of the banner and pull {npc:269185} north away from the pass."] = "",
	-- {item:253247} Banner of Ironforge · {npc:269185} Headsplitter
	["{item:253247}: raise it north of Ylva, then hold the spot until {npc:269185} comes"] = "",
	-- {npc:269185} Headsplitter
	["{npc:269185}, pulled north away from the pass"] = "",

	-- Step 27: The tunnel post
	["The tunnel post"] = "O posto do túnel",
	-- {zone:1426} Dun Morogh
	["West to the dwarven post at the tunnel to {zone:1426}."] = "Para oeste, até o posto dos anões no túnel para {zone:1426}.",

	-- Step 28: Captain Rugelfuss
	-- {npc:1092} Captain Rugelfuss
	["{npc:1092} is inside the bunker at the tunnel post: go in by its door on the south-east side."] = "{npc:1092} está dentro do bunker, no posto do túnel: entre pela porta do lado sudeste.",
	-- {npc:1092} Captain Rugelfuss
	["{npc:1092}, inside"] = "{npc:1092}, lá dentro",

	-- Step 29: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Voe para {area:1537}",
	-- {area:1537} Ironforge · {area:144} Thelsamar · {zone:1426} Dun Morogh
	["You have the {area:1537} flight path: back north to {area:144}'s gryphons, quicker than walking through the tunnel and across {zone:1426}."] = "Você já tem a rota de voo de {area:1537}: volte ao norte até os grifos de {area:144}, o que é mais rápido do que atravessar o túnel e cruzar {zone:1426} a pé.",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "Mestre de voo de {area:144}",

	-- Step 30: Into Dun Morogh
	-- {zone:1426} Dun Morogh
	["Into {zone:1426}"] = "Rumo a {zone:1426}",
	-- {zone:1455} Ironforge · {area:144} Thelsamar
	["Through the South Gate tunnel and west along the road to {zone:1455}. Know the {zone:1455} flight path already? Fly from {area:144} instead: these two waypoints drop once you are in the city."] = "Pelo túnel do Portão Sul e para oeste pela estrada até {zone:1455}. Já tem a rota de voo de {zone:1455}? Então voe a partir de {area:144}: estes dois pontos de rota somem assim que você estiver na cidade.",

	-- Step 31: Into Ironforge
	-- {zone:1455} Ironforge
	["Into {zone:1455}"] = "Rumo a {zone:1455}",

	-- Step 32: Ironforge
	-- {npc:1573} Gryth Thurden · {object:32372} Great Forge (no name in this language: may be words) · {npc:1356} Prospector Stormpike · {object:32356} Hall of Explorers (no name in this language: may be words) · {object:171524} Tinker Town
	["{npc:1573} keeps the gryphons in the {object:32372}; {npc:1356} is in the {object:32356}, north-east of it, on the way to the tram in {object:171524}."] = "{npc:1573} cuida dos grifos na {object:32372}; {npc:1356} fica no {object:32356}, a nordeste dela, no caminho para o metrô em {object:171524}.",
	-- {npc:1573} Gryth Thurden · {object:32372} Great Forge (no name in this language: may be words)
	["{npc:1573}, in the {object:32372}"] = "{npc:1573}, na {object:32372}",

	-- Step 33: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Metrô para {zone:1453}",

	-- Step 34: Elwynn Forest
	-- {zone:1453} Stormwind · {area:87} Goldshire
	["From the tram, leave {zone:1453} by the main gate and follow the road through {area:87} and east through Elwynn to Redridge."] = "Do metrô, saia de {zone:1453} pelo portão principal e siga a estrada por {area:87} e a leste por Elwynn até Cristarrubra.",
	["The road east to Redridge"] = "A estrada para leste até Cristarrubra",

	-- Step 35: Henze Faulk
	-- {area:86} Stone Cairn Lake · {npc:6172} Henze Faulk · {item:6866} Symbol of Life · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["From the bridge, head north to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "Da ponte, siga ao norte até {area:86}. {npc:6172} está caído ao sul do lago: use o {item:6866} nele. Os Teurgos Proscritos Défias ao redor dele carregam a {item:6846}.",
	-- {item:6866} Symbol of Life · {npc:6172} Henze Faulk
	["Use the {item:6866} on {npc:6172}"] = "Use o {item:6866} em {npc:6172}",
	-- {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: Teurgos Proscritos Défias",

	-- Step 36: Henze Faulk
	-- {npc:6172} Henze Faulk · {quest:1786} The Tome of Divinity · {area:86} Stone Cairn Lake · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{npc:6172} is already raised: take the next part of {quest:1786} from him, south of {area:86}. The Defias Rogue Wizards around him carry the {item:6846}."] = "{npc:6172} já foi reerguido: pegue com ele a próxima parte de {quest:1786}, ao sul de {area:86}. Os magos renegados Defias ({npc:474}) ao redor dele carregam {item:6846}.",

	-- Step 37: Three Corners
	-- {area:1002} Three Corners · {npc:464} Guard Parker
	["The road crosses into Redridge at {area:1002}. {npc:464} walks around the crossroads."] = "A estrada cruza para Cristarrubra em {area:1002}. {npc:464} anda pelo cruzamento.",
	-- {npc:464} Guard Parker · {area:1002} Three Corners
	["{npc:464} walks around {area:1002}: look inside the circle on the map"] = "{npc:464} anda por {area:1002}: procure dentro do círculo no mapa",

	-- Step 38: Lakeridge Highway
	-- {area:68} Lake Everstill · {npc:1070} Deputy Feldon
	["Follow the road along the south shore of {area:68} to the gryphon master. {npc:1070} stands by the road next to her."] = "Siga a estrada pela margem sul de {area:68} até o mestre de grifos. {npc:1070} fica na estrada ao lado dela.",

	-- Step 39: Lakeshire
	-- {npc:8965} Shawn · {npc:8962} Hilary · {npc:341} Foreman Oslow · {npc:415} Verner Osgood · {npc:344} Magistrate Solomon · {npc:381} Dockmaster Baren · {npc:266} Wiley the Black · {npc:379} Darcy · {npc:343} Chef Breanna
	["Cross the long bridge north into town: {npc:8965} and {npc:8962} play by the shore at its north end, {npc:341} stands there too, {npc:415} by the smithy, {npc:344} in the town hall, {npc:381} on the docks, {npc:266} upstairs in the inn and {npc:379} and {npc:343} inside it."] = "Atravesse a ponte longa para o norte, em direção à cidade: {npc:8965} e {npc:8962} brincam na margem, na ponta norte dela; {npc:341} também fica ali, {npc:415}, junto à ferraria, {npc:344}, na prefeitura, {npc:381}, nas docas, {npc:266}, no andar de cima da estalagem, e {npc:379} e {npc:343}, lá dentro.",
	-- {npc:415} Verner Osgood · {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:415}: for {npc:514} in {area:87}"] = "{npc:415}: para {npc:514} em {area:87}",
	-- {npc:344} Magistrate Solomon · {npc:466} General Marcus Jonathan · {zone:1453} Stormwind
	["{npc:344}, in the town hall: for {npc:466} in {zone:1453}"] = "{npc:344}, na prefeitura: para {npc:466} em {zone:1453}",
	-- {npc:266} Wiley the Black
	["{npc:266}, in the inn; upstairs"] = "{npc:266}, na estalagem; no andar de cima",
	-- {npc:379} Darcy
	["{npc:379}, inside"] = "{npc:379}, lá dentro",
	-- {npc:343} Chef Breanna
	["{npc:343}, inside"] = "{npc:343}, lá dentro",

	-- Step 40: Guard Parker
	-- {area:1002} Three Corners
	["West along the road to {area:1002} first; the gnolls are on the way back east."] = "Vá primeiro para oeste pela estrada até {area:1002}; os gnolls ficam no caminho de volta, a leste.",

	-- Step 41: Lakeridge Highway: kill these as you meet them
	-- {area:1001} Lakeridge Highway
	["{area:1001}: kill these as you meet them"] = "{area:1001}: vá matando estes pelo caminho",
	-- {area:1002} Three Corners
	-- plural, as words: Redridge Mongrels = {npc:423} Redridge Mongrel · Great Goretusks = {npc:547} Great Goretusk · Dire Condors = {npc:428} Dire Condor
	["Redridge Mongrels and Thrashers hold the hills east of {area:1002}, north of the road; Poachers camp south of the road. Great Goretusks root around the same hills and Dire Condors circle south of the lake; Tarantulas crawl round {area:1002}."] = "Mestiços e Espancadores de Cristarrubra dominam as colinas a leste de {area:1002}, ao norte da estrada; Caçadores Ilegais acampam ao sul da estrada. Grandes Goretuscos fuçam nas mesmas colinas e Condores Hediondos voam em círculos ao sul do lago; Tarântulas rastejam em volta de {area:1002}.",
	-- {item:280911} Spiked Collar
	-- plural, as words: Redridge Thrashers = {npc:712} Redridge Thrasher
	["{item:280911}: Redridge Thrashers"] = "{item:280911}: Espancadores de Cristarrubra",
	-- {item:1081} Crisp Spider Meat
	["{item:1081}: Tarantulas"] = "{item:1081}: Tarântulas",

	-- Step 42: Deputy Feldon
	-- {npc:1070} Deputy Feldon
	["East along the road to the gryphon master; {npc:1070} stands beside her."] = "Para leste pela estrada até a mestra de grifos; {npc:1070} fica ao lado dela.",

	-- Step 43: Sunken Chest
	-- {area:68} Lake Everstill · {item:1467} Spotted Sunfish
	-- plural, as words: Murloc Flesheaters = {npc:422} Murloc Flesheater · Lake Threshers = {npc:14357} Lake Thresher
	["Back toward town, swim east from the bridge into {area:68}; the chest lies on the lake bed beside a sunken boat. Murloc Flesheaters and Tidecallers line the south shore around it: any of them can carry a {item:1467}.\nCareful: Lake Threshers, level 25 elites, swim in the lake: keep your distance from them while you dive for the chest."] = "De volta em direção à cidade, nade para leste a partir da ponte até {area:68}; o baú fica no fundo do lago, ao lado de um barco afundado. Carniceiros e Chamarés Murloc ocupam a margem sul em volta dele: qualquer um deles pode carregar {item:1467}.\nCuidado: Manguais do Lago, elites de nível 25, nadam no lago: mantenha distância deles enquanto mergulha atrás do baú.",
	-- {item:1309} Oslow's Toolbox
	["{item:1309}; underwater"] = "{item:1309}; debaixo d'água",

	-- Step 44: Hilary's Necklace
	-- {object:154357} Glinting Mud
	["Then west under the bridge: a {object:154357} mound on the lake bed beside town holds the necklace. Only one mound shows at a time, anywhere from under the dock to past the bridge."] = "Depois, para oeste, por baixo da ponte: um montículo de {object:154357} no fundo do lago, ao lado da cidade, guarda o colar. Só um montículo aparece por vez, em qualquer ponto entre debaixo do cais e depois da ponte.",
	-- {quest:3741} Hilary's Necklace
	["{quest:3741}; underwater"] = "{quest:3741}; debaixo d'água",

	-- Step 45: Lakeshire
	-- {npc:8962} Hilary · {npc:341} Foreman Oslow · {npc:381} Dockmaster Baren · {npc:342} Martie Jainrose · {npc:379} Darcy · {npc:343} Chef Breanna
	["Through town east to west: {npc:8962} and {npc:341} at the north end of the bridge, {npc:381} on the docks, then {npc:342}'s garden at the west end; {npc:379} and {npc:343} are in the inn."] = "Pela cidade, de leste a oeste: {npc:8962} e {npc:341} na ponta norte da ponte, {npc:381} nas docas, depois a horta de {npc:342} na ponta oeste; {npc:379} e {npc:343} ficam na estalagem.",
	-- {zone:1436} Westfall
	["Its pikes and rivets come from the gnolls north of the lake, on the loop after {zone:1436}"] = "As lanças e os rebites vêm dos gnolls ao norte do lago, no circuito depois de {zone:1436}",

	-- Step 46: Dockmaster Baren
	-- {npc:381} Dockmaster Baren · {quest:150} Murloc Poachers · {area:69} Lakeshire
	["From level 20 {npc:381} gives {quest:150}: take it now if he offers it (otherwise on the last {area:69} stop). Its murlocs are for your next Redridge visit, at about 24."] = "A partir do nível 20, {npc:381} entrega {quest:150}: pegue agora, se ele oferecer (senão, na última parada em {area:69}). Os murlocs dela ficam para a sua próxima visita a Cristarrubra, por volta do nível 24.",
	-- {npc:381} Dockmaster Baren
	["{npc:381}, on the docks"] = "{npc:381}, nas docas",

	-- Step 47: Goldshire
	-- {area:1002} Three Corners · {area:87} Goldshire
	["West out of Redridge by {area:1002} and along the road through Elwynn to {area:87}."] = "Saia de Cristarrubra para oeste por {area:1002} e siga a estrada por Elwynn até {area:87}.",

	-- Step 48: Smith Argus
	-- {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:514} works at the {area:87} smithy."] = "{npc:514} trabalha na ferraria de {area:87}.",

	-- Step 49: Stormwind's gate
	-- {zone:1453} Stormwind
	["{zone:1453}'s gate"] = "o portão de {zone:1453}",
	-- {npc:234} Gryan Stoutmantle · {zone:1436} Westfall · {area:87} Goldshire · {zone:1453} Stormwind · {npc:466} General Marcus Jonathan · {object:2096} Trade District · {area:69} Lakeshire · {area:1617} Valley of Heroes
	-- was: ["No Defias Brotherhood from Wiley (it starts with {npc:234}'s letter in {zone:1436}): skip {zone:1436}. North along the road from {area:87} to {zone:1453}: {npc:466} sits on his horse at the far end of the bridge outside the main gate. Then the gryphons in the {object:2096}, back to {area:69}."] = "Sem a Irmandade Défias de Wiley (ela começa com a carta de {npc:234} em {zone:1436}): pule {zone:1436}. Siga para o norte pela estrada de {area:87} até {zone:1453}: {npc:466} fica montado no cavalo na ponta da ponte, fora do portão principal. Depois, os grifos no {object:2096}, de volta a {area:69}."
	["No Defias Brotherhood from Wiley (it starts with {npc:234}'s letter in {zone:1436}): skip {zone:1436}. North along the road from {area:87} to {zone:1453}: {npc:466} sits on his horse at the far end of the bridge outside the main gate. Then the gryphons in the {object:2096}, back to {area:69}.\nIf {npc:466} isn't at the arrow, he is walking his horse along the {area:1617} nearby: look along the avenue or wait a moment."] = "",
	-- {npc:466} General Marcus Jonathan
	["{npc:466}, outside the main gate"] = "{npc:466}, do lado de fora do portão principal",

	-- Step 50: Westfall
	-- {zone:1436} Westfall
	["West through Westbrook into {zone:1436}."] = "Para oeste, pela Ribeira d'Oeste, até {zone:1436}.",

	-- Step 51: Sentinel Hill
	-- {area:108} Sentinel Hill · {npc:234} Gryan Stoutmantle
	["Down the road to {area:108}. {npc:234} stands at the top of the stone tower."] = "Siga a estrada até {area:108}. {npc:234} fica no alto da torre de pedra.",
	-- {npc:332} Master Mathias Shaw · {zone:1453} Stormwind
	["For {npc:332} in {zone:1453}"] = "Para {npc:332} em {zone:1453}",

	-- Step 52: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "Voe para {zone:1453}",
	-- {area:108} Sentinel Hill
	["{area:108} flight master"] = "Mestre de voo de {area:108}",

	-- Step 53: Stormwind
	-- {npc:332} Master Mathias Shaw · {object:2100} Old Town · {npc:466} General Marcus Jonathan · {object:2096} Trade District · {area:1617} Valley of Heroes
	-- was: ["{npc:332} is upstairs in the SI:7 building in {object:2100}: the stairs are hard to see at first. {npc:466} sits on his horse at the far end of the bridge outside the main gate, then back to the gryphons in the {object:2096}."] = "{npc:332} fica no andar de cima do prédio do SI:7 na {object:2100}: a escada é difícil de ver no começo. {npc:466} está montado no cavalo dele na ponta mais distante da ponte, do lado de fora do portão principal; depois, volte aos grifos no {object:2096}."
	["{npc:332} is upstairs in the SI:7 building in {object:2100}: the stairs are hard to see at first. {npc:466} sits on his horse at the far end of the bridge outside the main gate, then back to the gryphons in the {object:2096}.\nIf {npc:466} isn't at the arrow, he is walking his horse along the {area:1617} nearby: look along the avenue or wait a moment."] = "",
	-- {npc:332} Master Mathias Shaw
	["{npc:332}, SI:7; upstairs"] = "{npc:332}, SI:7; no andar de cima",

	-- Step 54: Sentinel Hill
	-- {npc:234} Gryan Stoutmantle
	["{npc:234}, at the top of the tower"] = "{npc:234}, no alto da torre",

	-- Step 55: Moonbrook and the Defias hills
	-- {area:20} Moonbrook
	["{area:20} and the Defias hills"] = "{area:20} e as colinas Défias",
	-- {area:20} Moonbrook · {area:1581} The Deadmines
	-- plural, as words: Defias Pathstalkers = {npc:121} Defias Pathstalker
	["Defias Pathstalkers and Knuckledusters walk {area:20}; Highwaymen (level 17) patrol the hills south and east of it in pairs: pull them apart. {area:1581} entrance in the smithy is a group dungeon.\nCareful: The camps in the hills hold mixed groups of Defias, so it is easy to pull more than one at a time if you are low level."] = "Tocaiantes e Rufiões Défias andam por {area:20}; Bandoleiros (nível 17) patrulham as colinas ao sul e a leste em duplas: separe-os. A entrada de {area:1581}, na ferraria, é de uma masmorra de grupo.\nCuidado: os acampamentos das colinas misturam vários tipos de Défias, então é fácil puxar mais de um de uma vez se você estiver com nível baixo.",
	-- {item:254676} Suspicious Industrial Supplies · {area:20} Moonbrook
	["{item:254676}, from the crates around {area:20}"] = "{item:254676}, dos caixotes ao redor de {area:20}",

	-- Step 56: The Defias Messenger
	-- {npc:550} Defias Messenger
	["The {npc:550}"] = "O {npc:550}",
	-- {area:20} Moonbrook · {npc:550} Defias Messenger · {area:113} Gold Coast Quarry · {area:111} Jangolode Mine
	["South along the road to {area:20}. The {npc:550} starts in front of the {area:20} smithy and walks north to the {area:113} and the back of the {area:111}, then back: look along his road. Slow him when he runs at 30% health."] = "Ao sul pela estrada até {area:20}. {npc:550} começa na frente da ferraria de {area:20} e anda para o norte até {area:113} e os fundos de {area:111}, depois volta: procure ao longo da estrada dele. Atrase-o quando ele fugir com 30% de vida.",
	-- {item:1381} A Mysterious Message · {npc:550} Defias Messenger
	["{item:1381}: the {npc:550}"] = "{item:1381}: o {npc:550}",

	-- Step 57: Half Pendant of Aquatic Endurance
	-- {area:113} Gold Coast Quarry · {object:177790} Strange Lockbox
	["Druids on Trial of the Sea Lion: from the {area:113}, west to the shore and north along it. The {object:177790} lies on the sea floor off the coast (about 18,33); then back south along the coast to the lighthouse."] = "Druidas na Missão do Leão Marinho: de {area:113}, siga para oeste até a costa e para o norte ao longo dela. O {object:177790} fica no fundo do mar, ao largo da costa (por volta de 18,33); depois volte para o sul pela costa até o farol.",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177790} Strange Lockbox
	["{item:15882}: the {object:177790}"] = "{item:15882}: o {object:177790}",

	-- Step 58: Westfall Lighthouse
	-- {area:20} Moonbrook · {npc:392} Captain Grayson · {npc:391} Old Murk-Eye
	["South-west from {area:20} to the lighthouse on the point: {npc:392} waits on its steps. {npc:391} walks the beach and the shallows north-east of it among the murlocs: pull him away from the Oracles."] = "Ao sudoeste de {area:20} até o farol na ponta: {npc:392} espera nos degraus dele. {npc:391} anda pela praia e pelas águas rasas a nordeste, entre os murlocs: puxe-o para longe dos Oráculos.",
	-- {npc:392} Captain Grayson · {npc:391} Old Murk-Eye
	["{npc:392}: clear the murlocs along the beach while hunting {npc:391}"] = "",
	-- {item:3636} Scale of Old Murk-Eye · {npc:391} Old Murk-Eye
	["{item:3636}: {npc:391}, on the beach north-east of the lighthouse"] = "{item:3636}: {npc:391}, na praia a nordeste do farol",

	-- Step 59: Captain Grayson
	-- {zone:1436} Westfall · {npc:392} Captain Grayson
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher
	["Kept five Flasks of Oil from {zone:1436}'s Harvest Watchers? {npc:392} takes them for his lighthouse fire."] = "Guardou cinco Frascos de Óleo dos Guarda-colheitas de {zone:1436}? {npc:392} fica com eles para o fogo do farol.",

	-- Step 60: Sentinel Hill
	-- {area:108} Sentinel Hill · {npc:467} The Defias Traitor
	["Back north up the road to {area:108}. {npc:467} waits at the foot of the tower ramp; if he is missing, someone is escorting him and he is back within minutes."] = "De volta ao norte pela estrada até {area:108}. {npc:467} espera ao pé da rampa da torre; se ele não estiver lá, alguém o está escoltando e ele volta em poucos minutos.",

	-- Step 61: The Defias Traitor
	-- {area:20} Moonbrook
	["Stay with the traitor as he walks south to {area:20}; he does not stop for fights, so clear what follows him. His walk ends at the Defias hideout below {area:20}."] = "Fique com o traidor enquanto ele anda para o sul até {area:20}; ele não para para lutas, então limpe o que vier atrás dele. O trajeto dele termina no esconderijo dos Défias abaixo de {area:20}.",
	-- {npc:467} The Defias Traitor
	["{npc:467}, at the foot of the tower ramp"] = "{npc:467}, ao pé da rampa da torre",

	-- Step 62: Gryan Stoutmantle
	-- {npc:234} Gryan Stoutmantle · {area:1581} The Deadmines · {npc:639} Edwin VanCleef · {npc:820} Scout Riell · {quest:214} Red Silk Bandanas
	["Back north to {npc:234}. For your {area:1581} run he then sends you after {npc:639}, and {npc:820}, beside him at the top of the tower, wants {quest:214}. Look for a group now if you have none yet."] = "De volta ao norte até {npc:234}. Para a masmorra {area:1581}, ele então manda você atrás de {npc:639}, e {npc:820}, ao lado dele no alto da torre, quer {quest:214}. Procure um grupo agora, se ainda não tiver um.",
	-- {npc:820} Scout Riell
	["{npc:820}, at the top of the tower"] = "{npc:820}, no alto da torre",

	-- Step 63: The Deadmines
	-- {area:1581} The Deadmines · {area:20} Moonbrook · {quest:214} Red Silk Bandanas · {npc:639} Edwin VanCleef · {zone:1453} Stormwind
	["{area:1581} is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its door is the mine below {area:20}, where the traitor led you: the portal is at the far end of the mine's tunnels.\nInside: the Defias drop the {quest:214}, and {npc:639} waits on the ship at the end. Open the Unsent Letter he drops: its quest goes to {zone:1453}, where this guide hands it in."] = "{area:1581} é uma masmorra para um grupo de cinco, por volta dos níveis 17 a 24, e percorrê-la inteira leva cerca de uma hora. A porta é a mina abaixo de {area:20}, para onde o traidor levou você: o portal fica no fim dos túneis da mina.\nLá dentro: os Défias deixam cair as {quest:214}, e {npc:639} espera no navio, no final. Abra a Carta Não Enviada que ele deixa cair: a missão dela vai para {zone:1453}, onde este guia a entrega.",
	-- {item:915} Red Silk Bandana
	["{item:915}: the Defias"] = "{item:915}: os Défias",

	-- Step 64: Gryan Stoutmantle
	-- {area:108} Sentinel Hill · {npc:234} Gryan Stoutmantle
	["Out of the mine and north up the road to {area:108}: {npc:234} stands at the top of the tower."] = "Saia da mina e siga a estrada para o norte até {area:108}: {npc:234} fica no alto da torre.",

	-- Step 65: Scout Riell
	-- {npc:820} Scout Riell · {area:108} Sentinel Hill
	["{npc:820} keeps watch at the top of the {area:108} tower."] = "{npc:820} vigia do alto da torre de {area:108}.",

	-- Step 66: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "Voe para {area:69}",

	-- Step 67: Sentinel Hill
	-- {npc:234} Gryan Stoutmantle
	["Back north to {npc:234} and the gryphons."] = "De volta ao norte até {npc:234} e os grifos.",

	-- Step 68: Lakeshire
	-- {npc:415} Verner Osgood · {npc:344} Magistrate Solomon
	["From the gryphons, over the bridge into town: {npc:415} by the smithy, {npc:344} in the town hall."] = "Dos grifos, atravesse a ponte até a cidade: {npc:415}, junto à ferraria, e {npc:344}, na prefeitura.",
	-- {npc:344} Magistrate Solomon
	["{npc:344}, in the town hall"] = "{npc:344}, na prefeitura",

	-- Step 69: Redridge Canyons
	-- {spell:133} Fireball
	-- plural, as words: Redridge Brutes = {npc:426} Redridge Brute · Iron Pikes = {item:2856} Iron Pike · Black Dragon Whelps = {npc:441} Black Dragon Whelp
	["Redridge Brutes and Mystics hold the hills north and north-west of town; both carry the Iron Pikes and Rivets. Black Dragon Whelps nest in the same hills.\nCareful: The whelps cast {spell:133} from range, and the gnolls run for help at low health."] = "Brutamontes e Místicos de Cristarrubra dominam as colinas ao norte e a noroeste da cidade; os dois carregam os Piques Férreos e os Rebites. Dragonetes Negros fazem ninho nas mesmas colinas.\nCuidado: os dragonetes lançam {spell:133} à distância, e os gnolls correm atrás de ajuda quando estão com pouca vida.",
	-- {item:1221} Underbelly Whelp Scale
	-- plural, as words: Black Dragon Whelps = {npc:441} Black Dragon Whelp
	["{item:1221}: Black Dragon Whelps"] = "{item:1221}: Dragonetes Negros",

	-- Step 70: Lakeshire
	-- {npc:415} Verner Osgood · {npc:341} Foreman Oslow · {npc:381} Dockmaster Baren
	["Back down into town: {npc:415} by the smithy, {npc:341} at the north end of the bridge, {npc:381} on the docks."] = "De volta à cidade: {npc:415}, junto à ferraria, {npc:341}, na ponta norte da ponte, e {npc:381}, nas docas.",
	-- {npc:381} Dockmaster Baren
	["{npc:381}, on the docks: the murlocs are for your next Redridge visit"] = "{npc:381}, nas docas: os murlocs ficam para a sua próxima visita a Cristarrubra",

	-- Step 71: Fly to Stormwind
	-- {area:442} Auberdine · {zone:1439} Darkshore · {zone:1453} Stormwind
	-- was: ["Back to {area:442} for {zone:1439}'s southern loops: the gryphon to {zone:1453}, then the boat from the harbour. Hearthstone ready (bound in {area:442} since the first {zone:1439} visit)? Use it instead: these steps drop once you are in {zone:1439}."] = "De volta a {area:442} para os circuitos do sul de {zone:1439}: o grifo até {zone:1453}, depois o barco a partir do porto. Pedra de Regresso pronta (fixada em {area:442} desde a primeira visita a {zone:1439})? Use-a em vez disso: estas etapas somem quando você estiver em {zone:1439}."
	["Back to {area:442} for {zone:1439}'s southern loops: the gryphon to {zone:1453}, then the boat from the harbour. The hearthstone is bound in {area:442} since the first {zone:1439} visit, and these steps drop once you are in {zone:1439}."] = "",
	-- {area:69} Lakeshire
	["{area:69} flight master"] = "Mestre de voo de {area:69}",

	-- Step 73: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {object:28027} Dwarven District
	["{npc:1646} stands at the east side of {object:2098}, on the way from the {object:28027} to the harbour."] = "{npc:1646} fica no lado leste de {object:2098}, no caminho de {object:28027} até o porto.",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: a carta de Trovejius de {area:442}",
	-- {npc:3649} Thundris Windweaver
	["For {npc:3649}, where the boat lands"] = "Para {npc:3649}, onde o barco atraca",

	-- Step 74: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "A carta de Thundris já está com {npc:1646}: a resposta dele espera no lado leste de {object:2098}.",

	-- Step 75: Gazin Tenorm
	-- {npc:6173} Gazin Tenorm · {npc:6171} Duthorian Rall · {object:2098} Cathedral Square
	["{npc:6173} and {npc:6171} are in the Cathedral of Light, on {object:2098}, on the way to the harbour."] = "{npc:6173} e {npc:6171} ficam na Catedral da Luz, na {object:2098}, no caminho até o porto.",
	["Cathedral of Light"] = "Catedral da Luz",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}: Redemption"] = "{npc:6171}: Redenção",

	-- Step 76: Class trainer
	["Class trainer"] = "Instrutor de classe",
	-- {object:2100} Old Town · {object:2101} Mage Quarter · {object:28027} Dwarven District
	["Train on the way to the harbour: {object:2100} (Warriors, Rogues), the Cathedral of Light (Paladins, Priests), the {object:2101} (Mages, Warlocks), the {object:28027} (Hunters)."] = "Treine a caminho do porto: {object:2100} (Guerreiros, Ladinos), a Catedral da Luz (Paladinos, Sacerdotes), {object:2101} (Magos, Bruxos), {object:28027} (Caçadores).",

	-- Step 77: Baros Alexston
	-- {npc:1646} Baros Alexston · {quest:389} Bazil Thredd · {area:717} Stockade
	["{npc:1646}, the city architect, is on your way west to the harbour. His next errand, {quest:389}, leads into the {area:717}: it is for a {area:717} run at about 29, so leave it unless you chose that dungeon."] = "{npc:1646}, o arquiteto da cidade, está no seu caminho para oeste até o porto. A próxima tarefa dele, {quest:389}, leva a {area:717}: é para uma ida à masmorra {area:717} por volta do nível 29, então deixe-a de lado, a menos que tenha escolhido essa masmorra.",

	-- Step 78: Baros Alexston
	-- {area:717} Stockade · {zone:1453} Stormwind
	["For your {area:717} run, later in {zone:1453}: keep it until then."] = "Para a masmorra {area:717}, mais tarde em {zone:1453}: guarde-a até lá.",
	-- {npc:1646} Baros Alexston · {npc:1719} Warden Thelwater · {area:717} Stockade
	["{npc:1646}: for {npc:1719}, at the {area:717}'s gate"] = "{npc:1646}: para {npc:1719}, no portão de {area:717}",

	-- Step 79: Argos Nightwhisper
	-- {npc:4984} Argos Nightwhisper · {npc:8997} Gershala Nightwhisper · {area:442} Auberdine
	["On the way to the harbour: {npc:4984}'s message goes to {npc:8997} in {area:442}, beside Terenthis, where the boat lands."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to {area:442} for {zone:1439}'s southern loops: the gryphon to {zone:1453}, then the boat from the harbour. Hearthstone ready (bound in {area:442} since the first {zone:1439} visit)? Use it instead: these steps drop once you are in {zone:1439}."] = "De volta a {area:442} para os circuitos do sul de {zone:1439}: o grifo até {zone:1453}, depois o barco a partir do porto. Pedra de Regresso pronta (fixada em {area:442} desde a primeira visita a {zone:1439})? Use-a em vez disso: estas etapas somem quando você estiver em {zone:1439}.",
	-- ["Back toward town, swim east from the bridge into {area:68}; the chest lies on the lake bed beside a sunken boat. Murloc Flesheaters and Tidecallers line the south shore around it: any of them can carry a {item:1467}."] = "De volta em direção à cidade, nade para leste a partir da ponte até {area:68}; o baú fica no fundo do lago, ao lado de um barco afundado. Carniceiros e Chamarés Murloc ocupam a margem sul em volta dele: qualquer um deles pode carregar {item:1467}.",
	-- ["Elder Mountain Boars and {npc:270693}"] = "Javalis Montanheses Anciões e {npc:270693}",
	-- ["No Defias Brotherhood from Wiley (it starts with {npc:234}'s letter in {zone:1436}): skip {zone:1436}. North along the road from {area:87} to {zone:1453}: {npc:466} sits on his horse at the far end of the bridge outside the main gate. Then the gryphons in the {object:2096}, back to {area:69}."] = "Sem a Irmandade Défias de Wiley (ela começa com a carta de {npc:234} em {zone:1436}): pule {zone:1436}. Siga para o norte pela estrada de {area:87} até {zone:1453}: {npc:466} fica montado no cavalo na ponta da ponte, fora do portão principal. Depois, os grifos no {object:2096}, de volta a {area:69}.",
	-- ["South along the west shore. A {object:665289} lies on the loch bed east of {area:144} (it moves between several spots): open it for the {item:278051}, which starts the quest."] = "Ao sul pela margem oeste. {object:665289} está no fundo do lago a leste de {area:144} (ele muda entre vários pontos): abra-o para pegar {item:278051}, que inicia a missão.",
	-- ["South of Thelsamar, Ylva lies dead in the mouth of a trogg cave. Take her banner, raise it beside her and hold the spot: troggs come in waves from both sides, then {npc:269185}.\nCareful: Stonevault Cave Hunters (36, elite) hold the pass just south of Ylva, toward the {zone:1418}: stay by the banner and don't chase troggs south."] = "Ao sul de Thelsamar, Ylva jaz morta na boca de uma caverna de troggs. Pegue o estandarte dela, erga-o ao lado dela e segure o ponto: troggs chegam em ondas pelos dois lados, e depois {npc:269185}.\nCuidado: Caçadores da Caverna da Abóbada de Pedra (36, elite) ocupam o desfiladeiro logo ao sul de Ylva, rumo a {zone:1418}: fique junto ao estandarte e não persiga troggs para o sul.",
	-- ["Through the South Gate tunnel and west along the road to {zone:1455}."] = "Pelo túnel do Portão Sul e para oeste pela estrada até {zone:1455}.",
	-- ["{npc:261} guards the bridge on this road east, past the {area:91}: {npc:240}'s {quest:35}, from your walk through {area:87}, goes to him."] = "{npc:261} guarda a ponte nesta estrada a leste, depois de {area:91}: {quest:35}, de {npc:240}, da sua caminhada por {area:87}, vai para ele.",
	-- ["{npc:332} is upstairs in the SI:7 building in {object:2100}: the stairs are hard to see at first. {npc:466} sits on his horse at the far end of the bridge outside the main gate, then back to the gryphons in the {object:2096}."] = "{npc:332} fica no andar de cima do prédio do SI:7 na {object:2100}: a escada é difícil de ver no começo. {npc:466} está montado no cavalo dele na ponta mais distante da ponte, do lado de fora do portão principal; depois, volte aos grifos no {object:2096}.",
	-- ["{npc:341}: {quest:98386}, for your next Redridge visit"] = "{npc:341}: {quest:98386}, para a sua próxima visita a Cristarrubra",
	-- ["{npc:382}: the Blackrock camps are for your next Redridge visit, at about 24"] = "{npc:382}: os acampamentos Rocha Negra ficam para a sua próxima visita a Cristarrubra, por volta do nível 24",
}
