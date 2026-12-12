-- Portuguese (Brazil) (ptBR): the guide forever/alliance/40-50/01-stranglethorn-vale (forever/alliance/40-50/01-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1445} Dustwallow Marsh · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["{zone:1445} first, then {zone:1434} and the {zone:1435}."] = "Primeiro {zone:1445}, depois {zone:1434} e {zone:1435}.",

	-- Step 1: Theramore
	["Theramore"] = "Theramore",
	-- {quest:1260} Morgan Stern · {npc:4897} Helenia Olden
	["{quest:1260} stands near the inn; {npc:4897}, a trade supplier a few steps south, sells the spices Jarl wants."] = "{quest:1260} fica perto da estalagem; {npc:4897}, um fornecedor de comércio alguns passos ao sul, vende os temperos que Zé quer.",
	-- {quest:1260} Morgan Stern
	["{quest:1260}, inside"] = "{quest:1260}, lá dentro",
	-- {npc:4964} Commander Samaul · {area:514} Foothold Citadel
	["{npc:4964}, on the top floor of {area:514}"] = "{npc:4964}, no último andar de {area:514}",
	-- {npc:271167} Guard Jameson · {quest:98233} Sword in the Slime
	["{npc:271167}: {quest:98233}, from the oozes on the way back east"] = "{npc:271167}: {quest:98233}, das gosmas no caminho de volta para o leste",
	-- {item:3713} Soothing Spices
	["{item:3713}, for \"Swamp Eye\" Jarl"] = "{item:3713}, para Zé \"Olho de Lama\"",

	-- Step 2: Mirage Raceway: Parts for Kravel
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:4452} Kravel Koalbeard · {area:513} Theramore Isle
	["Fly south to {area:976} and head just north into the {area:439} to deliver Dizzywig's parts to {npc:4452}, then hearth back to {area:513}."] = "",
	-- {npc:4454} Fizzle Brassbolts
	["{npc:4454}, beside him"] = "",
	-- {npc:4452} Kravel Koalbeard · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:4452}: for {npc:773} in {area:35}, later in this guide"] = "",

	-- Step 3: Mirage Raceway: Delivery to the Gnomes
	-- {npc:4452} Kravel Koalbeard
	["{npc:4452}: catch-up if 1112 was handed in before this guide"] = "",

	-- Step 4: Sentry Point
	-- {area:513} Theramore Isle · {area:976} Gadgetzan · {area:503} Sentry Point · {quest:1265} The Missing Diplomat · {npc:4967} Archmage Tervosh
	-- plural, as words: Mudrock Burrowers = {npc:4398} Mudrock Burrower
	["Hearth back to {area:513} if you flew to {area:976}, then follow the road north-west out of Theramore to the watchtower at {area:503}. Mudrock Burrowers roam the marsh around it.\nIf {quest:1265} isn't done yet: {npc:4967} waits at the foot of the tower once you have looked around. Hand the quest in to him there, not in Theramore, and take his next errand on the spot."] = "",
	-- {npc:4967} Archmage Tervosh
	["{npc:4967}, at the tower"] = "{npc:4967}, na torre",

	-- Step 5: Swamplight Manor
	-- {quest:1218} Soothing Spices · {npc:4897} Helenia Olden
	["Take the road north to the ruined manor; Jarl lives in the shack beside it and the loose dirt is at the corner of the house. Jarl wants three {quest:1218}: if you passed {npc:4897}, buy them from her in Theramore first."] = "Siga a estrada para o norte até a mansão em ruínas; Zé mora no casebre ao lado dela e a terra solta fica no canto da casa. Zé quer três {quest:1218}: se você passou por {npc:4897}, compre-as dela em Theramore antes.",
	-- {quest:1218} Soothing Spices · {npc:4897} Helenia Olden
	["{quest:1218}: {npc:4897} in Theramore, if you left without them"] = "{quest:1218}: {npc:4897} na Ilha Theramore, se você saiu sem eles",
	["with the spices from Theramore"] = "com os temperos de Theramore",

	-- Step 6: "Stinky" Ignatz
	["\"Stinky\" Ignatz"] = "Inácio \"Cascão\"",
	-- {area:504} North Point Tower
	["Stinky waits west of the manor, in the marsh below {area:504}. Lead him to his Bogbean leaves and keep the swamp creatures off him."] = "Cascão espera a oeste do casarão, no brejo abaixo de {area:504}. Leve-o até as folhas de trevo aquático e afaste as criaturas do pântano dele.",

	-- Step 7: North Point Tower
	-- {npc:4966} Private Hendel · {npc:4967} Archmage Tervosh · {npc:4968} Lady Jaina Proudmoore
	["{npc:4966} holds the tower with a few deserters. He turns on you: beat him until he yields.\nCareful: Hendel has two guards who join the fight when he turns hostile. The guards flee once he surrenders.\n{npc:4967} and {npc:4968} wait beside the tower: once he yields, hand in to both on the spot."] = "{npc:4966} ocupa a torre com alguns desertores. Ele se vira contra você: bata até ele se render.\nCuidado: o Remos tem dois guardas que entram na briga quando ele fica hostil. Os guardas fogem quando ele se rende.\n{npc:4967} e {npc:4968} esperam ao lado da torre: quando ele se render, entregue aos dois ali mesmo.",

	-- Step 8: Darkmist Cavern
	-- plural, as words: Darkmist Lurkers = {npc:4377} Darkmist Lurker
	["The Darkmist spiders nest around the cavern in the north-west of the marsh; every spider drops eyes.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "As aranhas Névoa Negra fazem ninho em volta da caverna no noroeste do pântano; toda aranha deixa cair olhos.\nCuidado: as Tocaieiras Névoa Negra andam furtivas e usam veneno no combate. As aranhas ficam bem juntas, então é comum vir monstro a mais; puxar um alvo de cada vez pela borda ajuda.",

	-- Step 9: Mudcrush Durtfeet
	["Head south to the giant's hut in the middle of the marsh."] = "Siga para o sul até a cabana do gigante, no meio do pântano.",

	-- Step 10: The Shady Rest Inn
	-- {zone:1413} Barrens
	["The burned inn stands on the road west, toward the {zone:1413}; the guard's badge lies in the ashes."] = "A estalagem queimada fica na estrada para o oeste, rumo a {zone:1413}; a insígnia do guarda está nas cinzas.",

	-- Step 11: Corrosive Swamp Oozes
	-- plural, as words: Corrosive Swamp Oozes = {npc:4392} Corrosive Swamp Ooze
	["Corrosive Swamp Oozes"] = "Gosmas Corrosivas do Pântano",
	-- plural, as words: Corrosive Swamp Oozes = {npc:4392} Corrosive Swamp Ooze · Elder Daggermaws = {npc:272384} Elder Daggermaw · Bubbling Swamp Oozes = {npc:4394} Bubbling Swamp Ooze
	["On the way back east, the Corrosive Swamp Oozes (38-40) creep through the marsh south of the road, between the middle of the marsh and Theramore: one of them carries Jameson's training sword. Careful: Elder Daggermaws (48-49) lurk in the water among them, and the larger Bubbling Swamp Oozes (39-40) are elite: leave both alone."] = "No caminho de volta para o leste, as Gosmas Corrosivas do Pântano (38-40) rastejam pelo pântano ao sul da estrada, entre o meio do pântano e a Ilha Theramore: uma delas carrega a espada de treino de Jameson. Cuidado: Presadagas Anciãs (48-49) espreitam na água entre elas, e as Gosmas Borbulhantes do Pântano (39-40), maiores, são elite: evite as duas.",

	-- Step 12: Theramore
	-- {area:514} Foothold Citadel
	["Follow the road east back to Theramore. The officers are in {area:514}."] = "Siga a estrada para o leste de volta a Theramore. Os oficiais estão em {area:514}.",
	["On the top floor"] = "No último andar",
	-- {npc:4948} Adjutant Tesoran
	["{npc:4948}, on the top floor"] = "{npc:4948}, no último andar",
	-- {npc:4794} Morgan Stern
	["{npc:4794}, inside"] = "{npc:4794}, lá dentro",
	-- {npc:4794} Morgan Stern · {zone:1435} Swamp of Sorrows
	["{npc:4794}: the crawlers are on the {zone:1435} shore, keep it"] = "{npc:4794}: os caranguejos ficam na costa de {zone:1435}, guarde-o",

	-- Step 13: Mirefin murlocs
	["Mirefin murlocs"] = "Murlocs Lamapina",
	-- {area:497} Swamplight Manor
	["The Mirefin murlocs crowd the north coast past {area:497}."] = "Os murlocs Lamapina lotam a costa norte depois de {area:497}.",

	-- Step 14: Swamplight Manor
	-- {item:3853} Moonsteel Broadsword
	["only if you carry a {item:3853} (a blacksmith's craft)"] = "só se você tiver uma {item:3853} (criação de ferreiro)",

	-- Step 16: Balos Jacken
	-- {npc:4503} Mudcrush Durtfeet
	["The deserters camp south of the road, west of {npc:4503}'s hut."] = "Os desertores acampam ao sul da estrada, a oeste da cabana de {npc:4503}.",

	-- Step 17: Foothold Citadel
	-- {npc:4944} Captain Garran Vimes · {area:514} Foothold Citadel
	["Back east along the road to Theramore: {npc:4944} takes the deserters' news on the top floor of {area:514}, and the flight master stands by its gate."] = "",
	-- {npc:4944} Captain Garran Vimes
	["{npc:4944}, on the top floor"] = "{npc:4944}, no último andar",

	-- Step 18: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "",
	["Theramore flight master"] = "Mestre de voo de Theramore",

	-- Step 20: Fly to Ratchet
	-- {npc:6236} Klannoc Macleod · {area:720} Fray Island · {area:392} Ratchet · {area:150} Menethil Harbor
	["{npc:6236}'s Affray first: {area:720} lies just south of {area:392}. The boat to {area:150} leaves from Theramore afterwards."] = "",

	-- Step 22: The Affray
	-- {area:720} Fray Island · {area:391} Merchant Coast · {area:392} Ratchet · {npc:6236} Klannoc Macleod · {npc:6238} Big Will
	-- was: ["On the ride north to {area:392}, {area:720} lies off the {area:391} south of the town: wade over the sand bar shallows. {npc:6236} sends four challengers and then {npc:6238} (level 33) at you, one at a time."] = "No caminho para o norte até {area:392}, {area:720} fica perto de {area:391}, ao sul da cidade: atravesse a pé o banco de areia. {npc:6236} manda quatro desafiantes e depois {npc:6238} (nível 33) contra você, um de cada vez."
	["{area:720} lies off the {area:391} just south of {area:392}: wade over the sand bar shallows. {npc:6236} sends four challengers and then {npc:6238} (level 33) at you, one at a time."] = "",
	-- {npc:6238} Big Will
	["Defeat the challengers and {npc:6238}"] = "Derrote os desafiantes e {npc:6238}",
	-- {npc:6236} Klannoc Macleod
	["{npc:6236} offers The Windwatcher next (1791): the Whirlwind weapon chain, with an elite at the end, is in the Warrior class guide Whirlwind Weapon."] = "Em seguida, {npc:6236} oferece O vigia dos ventos (1791): a série da arma de Redemoinho, com um elite no fim, está no guia de classe de Guerreiro Arma do redemoinho.",

	-- Step 23: Fly to Theramore
	["Fly to Theramore"] = "Voe para a Ilha Theramore",
	-- {area:150} Menethil Harbor
	["Back to Theramore for the boat to {area:150}."] = "",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Mestre de voo de {area:392}",

	-- Step 24: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "Navio para {area:150}",

	-- Step 25: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "Voe para {zone:1453}",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "Mestre de voo de {area:150}",

	-- Step 27: Riding at 40
	["Riding at 40"] = "Montaria no nível 40",
	-- {quest:97170} Learning to Ride · {npc:4732} Randal Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {npc:384} Katie Hunter
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97170}, as you train, then the mount quest at the stables beside the trainer. {npc:4732} teaches Humans at {area:88} in eastern {zone:1429}, beside {npc:384}'s horses. Forever may let any race learn from any riding trainer (unconfirmed), but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "",
	-- {quest:97170} Learning to Ride
	["{quest:97170}: take it as you train"] = "",
	-- {npc:384} Katie Hunter
	["{npc:384}: other colours, 20g"] = "{npc:384}: outras cores, 20g",

	-- Step 28: Learning to Ride to Katie Hunter
	-- {quest:97170} Learning to Ride · {npc:384} Katie Hunter
	["{quest:97170} to {npc:384}"] = "",
	-- {npc:384} Katie Hunter · {quest:97170} Learning to Ride
	["{npc:384} takes {quest:97170} once you have trained, then gives you your first horse for free through the next quest."] = "",

	-- Step 29: Your free horse
	["Your free horse"] = "",
	-- {npc:384} Katie Hunter · {quest:97045} Your First Horse · {npc:5404} Black Stallion · {npc:1460} Unger Statforth · {area:150} Menethil Harbor
	["{npc:384}'s {quest:97045}: talk to each horse on show, then go back to {npc:384} and pick the one you like as your reward. It's free, one first mount per character. For the {npc:5404}, skip it and take {npc:1460}'s {quest:97045} in {area:150} instead (Collectibles, Mounts · Level 40, Horse)."] = "",
	["pick your horse"] = "",

	-- Step 30: Riding at 40
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {quest:97018} Learning to Ride · {area:279} Dalaran
	["At 40 with 100 gold you can learn to ride, and your first Galestrider is free. Skyborne learn it from {npc:265756}, the stablemaster and riding trainer at the {area:17684} in {area:16638} on Zephras Isle, who gives your first Galestrider through his quests, {quest:97018} and then the mount quest, and sells the other colours: the skyboat to the isle leaves the north side of {area:279} about every five minutes. Collectibles, Mounts · Level 40 lists the Galestriders."] = "",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Riding and Galestriders: {npc:265756}, at the {area:17684} in {area:16638} on Zephras Isle."] = "Montaria e Vagaventos: {npc:265756}, em {area:17684}, {area:16638}, na Ilha de Zefras.",
	-- {area:279} Dalaran
	["Skyboat to Zephras Isle: the north side of {area:279}, about every five minutes."] = "Barco celeste para a Ilha de Zefras: lado norte de {area:279}, mais ou menos a cada cinco minutos.",

	-- Step 31: Boat to Booty Bay
	-- {area:35} Booty Bay
	["Boat to {area:35}"] = "Barco para {area:35}",
	-- {area:35} Booty Bay · {area:392} Ratchet · {zone:1413} Barrens
	["The boat to {area:35} leaves from {area:392}'s dock, below the flight master. Without the {area:392} flight path: follow the road west out of the marsh into the {zone:1413} and north up the coast to {area:392}, and learn it there."] = "",

	-- Step 32: Boat to Booty Bay
	-- {npc:4732} Randal Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest
	["Level 40 with 100 gold later on? {npc:4732} teaches riding at {area:88} in {zone:1429}: Collectibles, Mounts · Level 40 has the trip."] = "Nível 40 com 100 de ouro mais adiante? {npc:4732} ensina montaria em {area:88}, em {zone:1429}: Colecionáveis, Montarias · Nível 40 tem a viagem.",

	-- Step 34: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "Voe até {area:35}",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "Mestre de voo de {area:42}",

	-- Step 35: Krazek: The Rumormonger
	-- {npc:773} Krazek · {quest:1115} The Rumormonger · {area:2240} Mirage Raceway
	["{npc:773}, upstairs: {quest:1115}, from {area:2240}"] = "",
	-- {npc:773} Krazek · {quest:1116} Dream Dust in the Swamp · {zone:1435} Swamp of Sorrows
	["{npc:773}: {quest:1116}, from the whelps in {zone:1435} later in this guide"] = "",

	-- Step 36: Booty Bay
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, no andar de cima",
	-- {npc:770} Corporal Kaleb · {area:99} Rebel Camp
	["for {npc:770} at the {area:99}, on the northern loop"] = "para {npc:770}, em {area:99}, no circuito norte",
	-- {npc:2494} Privateer Bloads · {area:35} Booty Bay
	["{npc:2494}' Akiris by the Bundle waits for the level-48 {area:35} stop (its naga are 43-44): leave it for now."] = "",
	-- {npc:737} Kebok
	["{npc:737}, upstairs: the Skullsplitter trolls, on the northern loop"] = "{npc:737}, no andar de cima: os trolls Rachacrânio, no circuito do norte",
	-- {npc:737} Kebok · {area:37} Lake Nazferiti
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["{npc:737}: the Tumbled Crystals, at {area:37} on the northern loop"] = "",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}'s Zanzil's Secret waits for the same stop (Zanzil's village is 43-44): leave it for now."] = "",

	-- Step 37: Kebok
	-- {npc:737} Kebok
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["Already have all eight Tumbled Crystals? Hand them to {npc:737} now."] = "",

	-- Step 38: Booty Bay
	-- {npc:2542} Catelyn the Blade
	["{npc:2542}, upstairs"] = "{npc:2542}, no andar de cima",
	-- {npc:2496} Baron Revilgaz · {quest:1181} Goblin Sponsorship · {area:37} Lake Nazferiti
	["{npc:2496}: {quest:1181}, at {area:37} on the northern loop"] = "",
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491}, in the inn: his bottles wash up on the {zone:1425} coast on 40-50/05"] = "",
	["Upstairs"] = "No andar de cima",

	-- Step 39: Bloodsail camp
	["Bloodsail camp"] = "Acampamento da Vela Sangrenta",
	-- plural, as words: Bloodsail Mages = {npc:1562} Bloodsail Mage
	["Leave town by the tunnel and follow the coast north; the letter lies in the Bloodsail camp on the beach, where \"Pretty Boy\" Duncan walks.\nCareful: the Bloodsail Mages and Warlocks here are level 40-43 and cast from range: pull one at a time and fight with your back to the open beach."] = "Saia da cidade pelo túnel e siga a costa para o norte; a carta está no acampamento da Vela Sangrenta, na praia, onde anda Duncan \"Bonitão\".\nCuidado: os Magos e Bruxos da Vela Sangrenta daqui são de nível 40-43 e conjuram à distância: puxe um de cada vez e lute de costas para a praia aberta.",

	-- Step 40: Booty Bay
	-- {quest:597} The Bloodsail Buccaneers · {area:35} Booty Bay · {area:43} Wild Shore
	["Seahorn's next task, {quest:597}, waits for the level-48 {area:35} stop with the {area:43} camp (41-43): leave it for now."] = "",
	-- {npc:2488} Deeg
	["{npc:2488}, on the top floor"] = "{npc:2488}, no último andar",
	-- {npc:2624} Gazban
	["{npc:2624} swims off the north-west coast, on the northern loop"] = "{npc:2624} nada perto da costa noroeste, no circuito norte",

	-- Step 41: Booty Bay
	-- {area:35} Booty Bay
	["You missed this on the route's earlier visit here: take it now. Its gorillas live in the hills above {area:35}, on the way back from the northern loop."] = "",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "MacKinley \"Lobo do Mar\", no último andar",

	-- Step 42: Zul'Mamwe's Mystics and the Shadowmaw Panthers
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Zul'Mamwe's Mystics and the Shadowmaw Panthers"] = "Os Místicos de Zul'Mamwe e as Panteras Umbragorja",
	-- {npc:739} Brother Nimetz · {quest:95384} Partial Mystical Notes · {npc:260873} Dudd Fizzlescroll · {area:35} Booty Bay
	-- plural, as words: Skullsplitter Mystics = {npc:780} Skullsplitter Mystic · Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Head north up the road to the ruins of Zul'Mamwe: the Skullsplitter Mystics (39-40) in its northern half carry {npc:739}'s fetishes and can drop {quest:95384} for {npc:260873} in {area:35} (optional: move on once your fetishes are done). Careful: the Witch Doctors, Berserkers and Headhunters (41-44) hold the ruins' southern half: stay north. Then north-west toward the coast: the Shadowmaw Panthers (37-38) prowl the jungle west of the ruins, often stealthed."] = "",
	-- {item:2466} Skullsplitter Fetish
	-- plural, as words: Skullsplitter Mystics = {npc:780} Skullsplitter Mystic
	["{item:2466}, from the Skullsplitter Mystics"] = "{item:2466}, dos Místicos Rachacrânio",
	-- {quest:95384} Partial Mystical Notes
	-- plural, as words: Skullsplitter Mystics = {npc:780} Skullsplitter Mystic
	["{quest:95384}, optional drop from the Skullsplitter Mystics"] = "",

	-- Step 43: Gnaz Blunderflame
	-- {npc:2687} Gnaz Blunderflame · {area:37} Lake Nazferiti · {npc:737} Kebok · {npc:2496} Baron Revilgaz
	["East of the ruins beside the road, {npc:2687} wants crude oil drums from the Venture Co. camp at {area:37}, where you go for {npc:737}'s crystals and {npc:2496}'s blueprints."] = "",

	-- Step 44: The north-west coast
	["The north-west coast"] = "A costa noroeste",
	-- {npc:2624} Gazban · {item:4034} Stone of the Tides
	["Go on north-west to the bay on the north-west coast. {npc:2624} swims among the murlocs and drops the {item:4034}."] = "",

	-- Step 45: Sin'Dall
	-- {npc:729} Sin'Dall
	["North-east from the bay toward Nesingwary's camp: {npc:729}, the great tiger (37), lairs on the hilltop just south-west of the camp."] = "Da baía para nordeste rumo ao acampamento de Rosarães: {npc:729}, o grande tigre (37), tem o covil no alto da colina logo a sudoeste do acampamento.",

	-- Step 46: Jungle Stalkers
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["Jungle Stalkers"] = "Espreitadores da Selva",
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	-- was: ["The Jungle Stalkers roam the slopes west of the mine."] = "Os Espreitadores da Selva vagam pelas encostas a oeste da mina."
	["South of Nesingwary's camp, the Jungle Stalkers roam the slopes west of the mine."] = "",

	-- Step 47: Hemet Nesingwary
	-- {npc:718} Sir S. J. Erlgadin
	["{npc:718}, beside him"] = "{npc:718}, ao lado dele",

	-- Step 48: Ajeck Rouack
	-- {npc:717} Ajeck Rouack
	["{npc:717}, beside the other hunters"] = "",

	-- Step 51: Arbor Tarantula
	-- {npc:217588} Arbor Tarantula · {area:99} Rebel Camp · {npc:217412} Amaryllis Webb · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	["An {npc:217588} crawls in the jungle south-east of Nesingwary's camp, on the way to the {area:99}: open {npc:217412}'s {item:213565} and use its {item:213562} on one. Don't kill it."] = "Um {npc:217588} rasteja na selva a sudeste do acampamento do Rosarães, a caminho de {area:99}: abra {item:213565} de {npc:217412} e use a {item:213562} dele em um. Não o mate.",
	-- {item:213562} Bug Catching Net · {npc:217588} Arbor Tarantula · {item:213566} Arbor Tarantula Specimen
	["{item:213562}, on an {npc:217588}: the {item:213566}"] = "{item:213562}, em um {npc:217588}: {item:213566}",

	-- Step 52: Rebel Camp
	["Head north-east past Nesingwary's camp and follow the road north to the camp at the top of the vale."] = "Siga para nordeste, passando pelo acampamento de Rosarães, e pegue a estrada para o norte até o acampamento no alto do vale.",

	-- Step 53: Brother Nimetz
	-- {npc:739} Brother Nimetz · {area:301} Savage Coast · {npc:2277} Loremaster Dibbs · {area:271} Southshore · {zone:1418} Badlands · {zone:1425} Hinterlands
	["{npc:739}: the {area:301} report bundle for {npc:2277} in {area:271}, on the {zone:1418} & {zone:1425} guide: keep it"] = "{npc:739}: o pacote de relatórios de {area:301} para {npc:2277} em {area:271}, no Guia de {zone:1418} e {zone:1425}: guarde-a",

	-- Step 54: Kurzen's Compound
	-- {area:99} Rebel Camp · {area:101} Kurzen's Compound · {npc:218230} Wendel Mathers · {npc:813} Colonel Kurzen
	-- plural, as words: Kurzen Subchiefs = {npc:978} Kurzen Subchief
	["East from the {area:99} to {area:101}: {npc:218230} is caged at its western edge. The Kurzen Subchiefs (35-36) and Elites (36-37) carry his cage key; the fighter's uniform lies in a supply crate in the compound's eastern part.\nCareful: {npc:813}, an elite of 39-40, stands at the compound's north end beside three of the Subchiefs: take the key from the Subchiefs and Elites further south and leave him be."] = "A leste de {area:99} até {area:101}: {npc:218230} está enjaulado na borda oeste. Os Subchefes de Kurzen (35-36) e os Elites (36-37) carregam a chave da jaula; o uniforme de lutador fica num caixote de suprimentos na parte leste do complexo.\nCuidado: {npc:813}, Elite de nível 39-40, fica no extremo norte do complexo ao lado de três Subchefes: pegue a chave dos Subchefes e Elites mais ao sul e deixe-o em paz.",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, in his cage, if you didn't take it on the 30-40 loop"] = "{npc:218230}, na jaula, se você não a pegou no circuito 30-40",
	-- {item:216616} Compound Cage Key
	["{item:216616}, from the Subchiefs (or the Elites)"] = "{item:216616}, dos Subchefes (ou dos Elites)",
	-- {item:216617} Kurzen Fighter's Uniform
	["{item:216617}, in the supply crate deep in the cave"] = "{item:216617}, no caixote de suprimentos no fundo da caverna",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, back at his cage on the way out"] = "{npc:218230}, de volta à jaula dele, na saída",
	-- {npc:218229} Captain Aransas · {area:35} Booty Bay
	["For {npc:218229} in {area:35}, at the end of the jungle loop"] = "Para a {npc:218229}, em {area:35}, no fim do circuito pela selva",

	-- Step 55: Lake Nazferiti
	-- {area:37} Lake Nazferiti · {npc:4723} Foreman Cozzle · {item:5851} Cozzle's Key · {object:20691} Cozzle's Footlocker · {npc:2687} Gnaz Blunderflame
	-- plural, as words: Venture Co. Geologists = {npc:1096} Venture Co. Geologist · Tumbled Crystals = {item:4106} Tumbled Crystal · Venture Co. Agents = {npc:260429} Venture Co. Agent · Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Head south from the compound to {area:37}. The Venture Co. Geologists in the shore camps carry the Tumbled Crystals; Venture Co. Agents (39) walk among them. Kill {npc:4723} (38) at the base camp on the east side for {item:5851}, loot {object:20691} nearby for the blueprints, and collect four Drums of Crude Oil around the camp for {npc:2687}. Stay on the shore: stealthed Shadowmaw Panthers prowl the jungle south and east of the lake."] = "",
	-- {item:5851} Cozzle's Key · {npc:4723} Foreman Cozzle
	["{item:5851}, from {npc:4723}"] = "",
	-- {item:5852} Fuel Regulator Blueprints · {object:20691} Cozzle's Footlocker
	["{item:5852}, in {object:20691}"] = "{item:5852}, em {object:20691}",

	-- Step 56: Panther Mastery
	-- {npc:728} Bhag'thera
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:728} is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:728} é elite de nível 40: a maioria das classes encara sozinha no nível 42, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.",

	-- Step 57: Ruins of Zul'Mamwe: kill these as you meet them
	-- {area:103} Ruins of Zul'Mamwe
	["{area:103}: kill these as you meet them"] = "{area:103}: vá matando estes pelo caminho",
	-- {area:310} Crystalvein Mine
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["The Skullsplitter trolls hold the ruins just east of the mine; any of them can drop tusks, their panthers always do.\nFollow the road north-east to the Venture Co. camp at the {area:310}; the miners, surveyors and foremen drop the crystals.\nCareful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp."] = "Os trolls Rachacrânio ocupam as ruínas logo a leste da mina; qualquer um pode deixar cair presas, e as panteras deles sempre deixam.\nSiga a estrada para nordeste até o acampamento da Empreendimentos S.A. em {area:310}; os mineradores, topógrafos e encarregados deixam cair os cristais.\nCuidado: Panteras Umbragorja furtivas e Tigresas-do-espinhaço andam em volta do acampamento.",
	-- {item:1524} Skullsplitter Tusk
	["{item:1524}, from the trolls of the ruins"] = "{item:1524}, dos trolls das ruínas",

	-- Step 58: Raptor Mastery
	-- {npc:730} Tethis
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:730} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:730} é elite de nível 43: a maioria das classes encara sozinha no nível 45, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.",

	-- Step 62: Big Game Hunter
	-- {npc:731} King Bangalash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:731} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone: the route has you grind the XP back.\nCareful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, {npc:731} calls for help from creatures within 20 yd."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:731} é elite de nível 43: a maioria das classes encara sozinha no nível 45, mas talvez você precise de ajuda. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.\nCuidado: tigres e panteras umbragorja furtivas andam perto dele. Limpe tudo antes de puxá-lo. Quando é puxado, {npc:731} chama ajuda de qualquer bicho num raio de 20 metros.",

	-- Step 64: Gnaz Blunderflame
	-- {npc:2687} Gnaz Blunderflame
	["Stop at {npc:2687} east of Zul'Mamwe on your way south."] = "",

	-- Step 65: Gorilla hills
	["Gorilla hills"] = "Colinas dos gorilas",
	-- {area:35} Booty Bay
	-- plural, as words: Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["On the way back south toward {area:35}, climb into the Mistvale hills east of the Bloodsail camp: the Elder Mistvale Gorillas (40-41) drop the giblets."] = "",

	-- Step 66: Bloodsail pirates: kill these as you meet them
	["Bloodsail pirates: kill these as you meet them"] = "Piratas Velame Sangrento: vá matando estes pelo caminho",
	-- {npc:2493} Dizzy One-Eye · {area:43} Wild Shore
	-- was: ["Every Bloodsail drops Snuff and one of them carries {npc:2493}'s eye: take them from the Raiders and Mages (39-41) at the Bloodsail camp on the beach just north of town, where you found the letter. Leave the {area:43} camp south of town (Warlocks and Swashbucklers 41-43) for the level-48 visit."] = "Todo Velame Sangrento deixa cair rapé, e um deles carrega o olho de {npc:2493}: pegue com os Saqueadores e Magos (39-41) no acampamento Velame Sangrento na praia logo ao norte da cidade, onde você achou a carta. Deixe o acampamento de {area:43} ao sul da cidade (Bruxos e Espadachins 41-43) para a visita de nível 48."
	["Every Bloodsail drops Snuff and one of them carries {npc:2493}'s eye: take them from the Raiders and Mages (39-41) at the Bloodsail camp on the beach just north of town, where you found the letter. Leave the {area:43} camp south of town (Warlocks and Swashbucklers 41-43) for the level-48 visit.\nCareful: Rippa (44, a rare crocolisk) swims the shore beside the camp: stay out of the water."] = "",

	-- Step 67: Booty Bay
	-- {area:35} Booty Bay · {npc:2496} Baron Revilgaz · {npc:2488} Deeg · {npc:2493} Dizzy One-Eye
	["Follow the road south to {area:35}: Shaky stands at the tunnel mouth; {npc:2496}, {npc:2488}, {npc:2493} and MacKinley are upstairs."] = "",
	-- {quest:1182} Goblin Sponsorship · {area:439} Shimmering Flats
	["{quest:1182}: for Pozzik on the {area:439} in 40-50/04, keep it"] = "",
	-- {npc:2486} Fin Fizracket · {npc:1514} Mokk the Savage · {area:35} Booty Bay
	["{npc:2486}'s Stranglethorn Fever ({npc:1514}) waits for the level-48 {area:35} stop: leave it for now."] = "A Febre do Espinhaço de {npc:2486} ({npc:1514}) fica para a parada de nível 48 em {area:35}: deixe-a por enquanto.",
	-- {area:35} Booty Bay
	["MacKinley's Voodoo Dues waits for the level-48 {area:35} stop, with Zanzil's village: leave it for now."] = "",

	-- Step 68: Stoley's Debt
	["\"Sea Wolf\" MacKinley stands right here on the top floor."] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley: for Stoley in {zone:1446}, keep it"] = "",

	-- Step 69: Booty Bay
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, no andar de cima",
	-- {npc:773} Krazek · {quest:2864} Tran'rek · {zone:1446} Tanaris
	["{npc:773}: for {quest:2864} in {zone:1446}, keep it"] = "{npc:773}: para {quest:2864}, em {zone:1446}, guarde",

	-- Step 70: Kebok
	-- {area:37} Lake Nazferiti
	["The crystals gathered at {area:37}"] = "",

	-- Step 72: Fly to Stormwind
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Mestre de voo de {area:35}",

	-- Step 73: Stormwind
	-- {npc:1141} Angus Stern · {object:2169} Blue Recluse · {npc:5384} Brohann Caskbelly · {object:28027} Dwarven District
	["{npc:1141} cooks in the {object:2169}; {npc:5384} is in the {object:28027}."] = "{npc:1141} cozinha em {object:2169}; {npc:5384} fica em {object:28027}.",
	-- {npc:5694} High Sorcerer Andromath · {npc:5464} Watchmaster Sorigal · {area:42} Darkshire
	["{npc:5694}: for {npc:5464} in {area:42}, on the way to the swamp"] = "{npc:5694}: para {npc:5464} em {area:42}, no caminho para o pântano",

	-- Step 74: Stormwind
	-- {npc:1440} Milton Sheaf · {object:2117} Stormwind Keep
	["{npc:1440}, the Royal Library in {object:2117}"] = "{npc:1440}, na Biblioteca Real, em {object:2117}",

	-- Step 76: Paladin: The Tome of Nobility
	-- {quest:1661} The Tome of Nobility
	["Paladin: {quest:1661}"] = "Paladino: {quest:1661}",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}, in the Cathedral of Light"] = "{npc:6171}, na Catedral da Luz",

	-- Step 77: Stormwind City
	["Stormwind City"] = "Ventobravo",

	-- Step 78: Warlock: Summon Felsteed
	-- {quest:4488} Summon Felsteed
	["Warlock: {quest:4488}"] = "Bruxo: {quest:4488}",
	-- {npc:461} Demisette Cloyce · {object:2164} Slaughtered Lamb · {npc:6251} Strahad Farsan · {area:392} Ratchet
	["{npc:461}, in the {object:2164}: {npc:6251} in {area:392} takes it at the end of the next guide"] = "{npc:461}, em {object:2164}: {npc:6251}, em {area:392}, recebe no fim do próximo guia",

	-- Step 80: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "Voe para {area:702}",
	-- {area:442} Auberdine
	["{area:442} flight master"] = "Mestre de voo de {area:442}",

	-- Step 83: Riding at 40
	-- {quest:97074} Learning to Ride · {npc:4753} Jartsam · {zone:1457} Darnassus · {npc:4730} Lelanai · {area:17203} Stormwind Harbor · {area:442} Auberdine · {area:702} Rut'theran Village · {npc:4732} Randal Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97074}, as you train, then the mount quest at the stables beside the trainer. {npc:4753} teaches Night Elves in {zone:1457}, beside {npc:4730}'s sabers: the boat from {area:17203} to {area:442}, then the flight to {area:702}. Forever may let any race learn from any riding trainer (unconfirmed), such as {npc:4732} at {area:88} in {zone:1429}, but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "",
	-- {quest:97074} Learning to Ride
	["{quest:97074}: take it as you train"] = "",
	-- {npc:4730} Lelanai
	["{npc:4730}: other colours, 20g"] = "{npc:4730}: outras cores, 20g",

	-- Step 84: Learning to Ride to Lelanai
	-- {quest:97074} Learning to Ride · {npc:4730} Lelanai
	["{quest:97074} to {npc:4730}"] = "",
	-- {npc:4730} Lelanai · {quest:97074} Learning to Ride
	["{npc:4730} takes {quest:97074} once you have trained, then gives you your first saber for free through the next quest."] = "",

	-- Step 85: Your free saber
	["Your free saber"] = "",
	-- {npc:4730} Lelanai · {quest:95511} Your First Feline Friend
	["{npc:4730}'s {quest:95511}: talk to each saber on show, then go back to {npc:4730} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your saber"] = "",

	-- Step 87: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "Voe para {area:442}",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "Mestre de voo de {area:702}",

	-- Step 88: Boat to Stormwind Harbor
	-- {area:17203} Stormwind Harbor
	["Boat to {area:17203}"] = "Barco para {area:17203}",

	-- Step 89: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "Voar para {area:42}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Mestre de voo de {zone:1453}",

	-- Step 90: Darkshire
	-- {quest:1395} Supplies for Nethergarde · {zone:1435} Swamp of Sorrows · {area:1438} Nethergarde Keep
	["{quest:1395} is a 1-hour real-time crate timer: the {zone:1435} loop to {area:1438} takes under 30 minutes, so take it when heading straight through now (leave it if you plan to log off or detour)."] = "",
	-- {npc:5464} Watchmaster Sorigal
	["{npc:5464}, by the flight master"] = "{npc:5464}, junto ao mestre de voo",
	-- {npc:5464} Watchmaster Sorigal · {quest:1395} Supplies for Nethergarde · {npc:5393} Quartermaster Lungertz
	["{npc:5464}: {quest:1395}, handed in at {npc:5393} after the swamp (1-hour crate)"] = "",

	-- Step 91: Dreaming Whelps
	-- plural, as words: Dreaming Whelps = {npc:741} Dreaming Whelp
	["Dreaming Whelps"] = "Dragonetes Sonhadores",
	-- {npc:5476} Watcher Biggs · {npc:773} Krazek
	-- plural, as words: Adolescent Whelps = {npc:740} Adolescent Whelp · Dreaming Whelps = {npc:741} Dreaming Whelp
	["Adolescent Whelps (34-35) and Dreaming Whelps (35-36) flutter in the western swamp just south-west of {npc:5476}: gather ten Specks of Dream Dust for {npc:773}."] = "",

	-- Step 93: Misty Valley
	["The scroll lies in the marsh north of Biggs. The Swampwalkers north of it can drop Khadgar's essays."] = "O pergaminho fica no brejo ao norte de Biggs. Os Errantes do Pântano ao norte dele podem deixar cair os ensaios de Hadggar.",

	-- Step 94: Amaryllis Webb
	-- {npc:217412} Amaryllis Webb · {quest:93176} My Little Friends · {zone:1417} Arathi Highlands
	["{npc:217412}: {quest:93176}, from the {zone:1417} guide"] = "",

	-- Step 95: Watcher Biggs
	-- {npc:5476} Watcher Biggs
	["{npc:5476} stands by the road junction in the west of the swamp."] = "{npc:5476} fica junto ao entroncamento no oeste do pântano.",

	-- Step 96: The sunken temple
	["The sunken temple"] = "O templo submerso",
	-- {area:74} Pool of Tears
	-- plural, as words: Tangled Horrors = {npc:766} Tangled Horror
	["Head east; the Tangled Horrors along the way also drop the essays. Search the edge of the {area:74}, where the temple's ruins break the water."] = "Siga para o leste; os Horrores Emaranhados no caminho também deixam cair os ensaios. Procure na borda de {area:74}, onde as ruínas do templo saem da água.",

	-- Step 97: Misty Reed Strand
	-- {item:6146} Sundried Driftwood
	-- plural, as words: Silt Crawlers = {npc:922} Silt Crawler · Monstrous Crawlers = {npc:1088} Monstrous Crawler
	["The Silt Crawlers (40-41) crowd the north end of the eastern shore, and {item:6146} washes up along the northern beach from 83.5,13.8 south to 90.9,27.4.\nCareful: the big Monstrous Crawlers (43-44) further south on the shore are over you: take the legs at the north end and pick up the driftwood along the northern beach loop."] = "",
	-- {item:5938} Pristine Crawler Leg
	-- plural, as words: Silt Crawlers = {npc:922} Silt Crawler
	["{item:5938}, from the Silt Crawlers"] = "{item:5938}, dos Guajás do Lodo",

	-- Step 98: Watcher Biggs
	-- {area:1438} Nethergarde Keep
	["for {area:1438}, just south of the swamp"] = "",
	-- {quest:94929} Deliver the Second Shipment · {npc:257558} Demar Brant · {zone:2548} Riverglades
	["{quest:94929}: for {npc:257558} in {zone:2548} (keep it)"] = "",

	-- Step 99: Into the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Into the {zone:1419}"] = "",
	-- {zone:1419} Blasted Lands · {area:75} Stonard · {area:1438} Nethergarde Keep · {npc:5982} Black Slayer
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang
	["Follow the road south-east from Biggs to the pass into the {zone:1419}, keeping clear of {area:75}, the Horde town to the north-east.\nDown the pass, the road bends east to {area:1438}. Careful: {npc:5982} vultures (46) and Starving Snickerfangs (45) hunt in the dry hills south of the road: stay on it and keep moving."] = "",
	-- {zone:1419} Blasted Lands
	["The pass to the {zone:1419}"] = "",
	-- {area:1438} Nethergarde Keep
	["The road to {area:1438}"] = "",

	-- Step 100: Nethergarde Keep
	-- {npc:5385} Watcher Mahar Ba · {npc:5393} Quartermaster Lungertz
	["{npc:5385} is upstairs in the keep and {npc:5393} inside it; the gryphon master stands south of the keep."] = "",
	-- {npc:5385} Watcher Mahar Ba
	["{npc:5385}, upstairs"] = "{npc:5385}, no andar de cima",

	-- Step 101: Fly to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Fly to {area:320}"] = "",
	-- {area:320} Refuge Pointe · {zone:1417} Arathi Highlands · {area:327} Faldir's Cove · {area:35} Booty Bay
	["Fly north to {area:320} in {zone:1417} to sweep {area:327} mounted at level 41, then hearth back to {area:35}."] = "",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "Mestre de voo de {area:1438}",

	-- Step 102: Faldir's Cove
	-- {area:320} Refuge Pointe
	["Head south-west from {area:320} along the coast to the goblins' cove; Lolo keeps watch on the rocks above it."] = "",

	-- Step 103: Phizzlethorpe
	["Phizzlethorpe"] = "Bruzundanga",
	["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "",

	-- Step 105: The Drowned Reef: kill these as you meet them
	-- {area:328} The Drowned Reef
	["{area:328}: kill these as you meet them"] = "{area:328}: vá matando estes pelo caminho",
	["The two wrecks lie in the bay west of the cove. The charts and logs are inside them; the gems lie on the sea floor around them. Daggerspine naga (38-40) swim the whole bay.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "",
	-- {npc:2595} Daggerspine Raider
	["{npc:2595}, underwater"] = "{npc:2595}, debaixo d'água",
	-- {item:4492} Elven Gem
	["{item:4492}; underwater"] = "{item:4492}; debaixo d'água",
	-- {npc:2596} Daggerspine Sorceress
	["{npc:2596}, underwater"] = "{npc:2596}, debaixo d'água",
	-- {object:2709} Maiden's Folly Log
	["{object:2709}; underwater"] = "{object:2709}; debaixo d'água",
	-- {object:2707} Maiden's Folly Charts
	["{object:2707}; underwater"] = "{object:2707}; debaixo d'água",
	-- {object:2710} Spirit of Silverpine Log
	["{object:2710}; underwater"] = "{object:2710}; debaixo d'água",
	-- {object:2708} Spirit of Silverpine Charts
	["{object:2708}; underwater"] = "{object:2708}; debaixo d'água",

	-- Step 106: Faldir's Cove
	-- {npc:2487} Fleet Master Seahorn · {area:35} Booty Bay
	["For {npc:2487} in {area:35}, next via Hearthstone"] = "",

	-- Step 107: Booty Bay: Dream Dust in the Swamp
	-- {area:35} Booty Bay · {npc:773} Krazek · {item:11176} Dream Dust
	["Hearth back to {area:35} (your Hearthstone is still bound here) to hand in {npc:773}'s {item:11176}."] = "",
	-- {npc:773} Krazek · {area:2240} Mirage Raceway
	["{npc:773}'s next errand returns to {area:2240}: leave it."] = "",

	-- Step 108: Booty Bay: Sunken Treasure
	-- {area:35} Booty Bay · {quest:669} Sunken Treasure · {zone:1453} Stormwind
	["Hearth back to {area:35} (your Hearthstone is still bound here) if you have not already, hand in Seahorn's {quest:669} upstairs, then fly to {zone:1453}."] = "",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, top floor"] = "{npc:2487}, último andar",
	-- {npc:2487} Fleet Master Seahorn · {npc:2610} Shakes O'Breen · {area:327} Faldir's Cove
	["{npc:2487}: back to {npc:2610} in {area:327} (40-50/02-badlands, keep it)"] = "",

	-- Step 109: Stormwind
	-- {npc:5635} Falstad Wildhammer · {area:348} Aerie Peak
	["for {npc:5635} at {area:348}: keep it"] = "para {npc:5635}, em {area:348}: guarde",

	-- Step 110: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "Metrô para {zone:1455}",

	-- Step 112: Roetten Stonehammer
	-- {npc:5637} Roetten Stonehammer · {object:32356} Hall of Explorers (no name in this language: may be words)
	["{npc:5637} stands in the Reclaimers' hall by the {object:32356}."] = "",

	-- Step 114: Ironforge
	-- {zone:1453} Stormwind
	["{zone:1453} has no shaman trainer"] = "{zone:1453} não tem instrutor de xamã",

	-- Step 116: Riding at 40
	-- {quest:97018} Learning to Ride · {npc:4772} Ultham Ironhorn · {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:1261} Veron Amberstill
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97018}, as you train, then the mount quest at the stables beside the trainer. {npc:4772} teaches Dwarves at {area:803}, east of {area:131} on the road to {zone:1432}, beside {npc:1261}'s rams. Forever may let any race learn from any riding trainer (unconfirmed), but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "",
	-- {quest:97018} Learning to Ride
	["{quest:97018}: take it as you train"] = "",
	-- {npc:1261} Veron Amberstill
	["{npc:1261}: other colours, 20g"] = "{npc:1261}: outras cores, 20g",

	-- Step 117: Learning to Ride to Veron Amberstill
	-- {quest:97018} Learning to Ride · {npc:1261} Veron Amberstill
	["{quest:97018} to {npc:1261}"] = "",
	-- {npc:1261} Veron Amberstill · {quest:97018} Learning to Ride
	["{npc:1261} takes {quest:97018} once you have trained, then gives you your first ram for free through the next quest."] = "",

	-- Step 118: Your free ram
	["Your free ram"] = "",
	-- {npc:1261} Veron Amberstill · {quest:97017} Your First Riding Ram
	["{npc:1261}'s {quest:97017}: talk to each ram on show, then go back to {npc:1261} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your ram"] = "",

	-- Step 120: Riding at 40
	-- {quest:97188} Learning to Ride · {npc:7954} Binjy Featherwhistle · {area:189} Steelgrill's Depot · {area:131} Kharanos · {npc:7955} Milli Featherwhistle
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97188}, as you train, then the mount quest at the stables beside the trainer. {npc:7954} teaches Gnomes at {area:189}, just east of {area:131}, beside {npc:7955}'s mechanostriders. Forever may let any race learn from any riding trainer (unconfirmed), but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "",
	-- {quest:97188} Learning to Ride
	["{quest:97188}: take it as you train"] = "",
	-- {npc:7955} Milli Featherwhistle
	["{npc:7955}: other colours, 20g"] = "{npc:7955}: outras cores, 20g",

	-- Step 121: Learning to Ride to Milli Featherwhistle
	-- {quest:97188} Learning to Ride · {npc:7955} Milli Featherwhistle
	["{quest:97188} to {npc:7955}"] = "",
	-- {npc:7955} Milli Featherwhistle · {quest:97188} Learning to Ride
	["{npc:7955} takes {quest:97188} once you have trained, then gives you your first mechanostrider for free through the next quest."] = "",

	-- Step 122: Your free mechanostrider
	["Your free mechanostrider"] = "",
	-- {npc:7955} Milli Featherwhistle · {quest:97046} Your First Mechanostrider
	["{npc:7955}'s {quest:97046}: talk to each mechanostrider on show, then go back to {npc:7955} and pick the one you like as your reward. It's free, one first mount per character."] = "",
	["pick your mechanostrider"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["\"Sea Wolf\" MacKinley: keep it, for the level-48 {area:35} stop, with Zanzil's village"] = "\"Lobo do Mar\" MacKinley: guarde-a para a parada de nível 48 em {area:35}, junto com a aldeia de Zanzil",
	-- ["Alone, you skip Nesingwary's three elite hunts: take their experience from the Skullsplitter trolls of Zul'Mamwe instead, just east of the mine, so every kill also counts for {npc:737}'s tusks. Or, with a group, run the {area:1517} dungeon instead."] = "Sozinho, você pula as três caçadas de elite de Rosarães: tire a experiência dos trolls Rachacrânio de Zul'Mamwe, logo a leste da mina, de modo que cada morte também conte para as presas de {npc:737}. Ou, com um grupo, faça a masmorra {area:1517}.",
	-- ["An {npc:217588} crawls in the jungle south-east of Nesingwary's camp, on the way to the {area:99}: catch one with the tool from {npc:217412}'s {item:213565}."] = "{npc:217588} rasteja na selva a sudeste do acampamento de Rosarães, a caminho de {area:99}: pegue um exemplar com a ferramenta do {item:213565} de {npc:217412}.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. No Skyborne riding trainer is known; the Forever client files {spell:1285849} under the one Riding skill, so {npc:4732} at {area:88} in eastern {zone:1429}, the nearest trainer to {zone:1453}, should teach it (unconfirmed). The Galestriders are sold by {npc:265756} in {area:16638} on Zephras Isle; Collectibles, Mounts · Level 40 lists them."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. Não se conhece instrutor de montaria celonato; o cliente Forever coloca {spell:1285849} sob a mesma perícia de Montaria, então {npc:4732}, em {area:88} no leste de {zone:1429}, o instrutor mais perto de {zone:1453}, deve ensiná-la (não confirmado). Os Vagaventos são vendidos por {npc:265756} em {area:16638}, na Ilha de Zefras; Colecionáveis, Montarias · Nível 40 lista todos.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Skyborne learn it from {npc:265756}, the stablemaster and riding trainer at the {area:17684} in {area:16638} on Zephras Isle, who also sells the Galestriders: the skyboat to the isle leaves the north side of {area:279} about every five minutes. Collectibles, Mounts · Level 40 lists the Galestriders."] = "No nível 40, por 100 ouros, você aprende Equitação e já ganha uma montaria. Celonatos aprendem com {npc:265756}, o cavalariço e instrutor de equitação de {area:17684}, em {area:16638}, na Ilha de Zefras, que também vende os Vagaventos: o barco celeste para a ilha sai do lado norte de {area:279} mais ou menos a cada cinco minutos. Colecionáveis, Montarias · Nível 40 lista os Vagaventos.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4732} teaches Humans at {area:88} in eastern {area:12}, beside {npc:384}'s horses. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. {npc:4732} ensina Humanos em {area:88}, no leste de {area:12}, ao lado dos cavalos de {npc:384}. O Forever talvez deixe qualquer raça aprender com qualquer instrutor de montaria (não confirmado). Colecionáveis, Montarias · Nível 40 lista todas as cores.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4732} teaches Humans at {area:88} in eastern {zone:1429}, beside {npc:384}'s horses. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. {npc:4732} ensina Humanos em {area:88}, no leste de {zone:1429}, ao lado dos cavalos de {npc:384}. O Forever talvez deixe qualquer raça aprender com qualquer instrutor de montaria (não confirmado). Colecionáveis, Montarias · Nível 40 lista todas as cores.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4753} teaches Night Elves in {zone:1457}, beside {npc:4730}'s sabers: the boat from {area:17203} to {area:442}, then the flight to {area:702}. Forever may let any race learn from any riding trainer (unconfirmed), such as {npc:4732} at {area:88} in {area:12}. Collectibles, Mounts · Level 40 lists every colour."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. {npc:4753} ensina Elfos Noturnos em {zone:1457}, ao lado dos sabres de {npc:4730}: o barco de {area:17203} para {area:442}, depois o voo até {area:702}. O Forever talvez deixe qualquer raça aprender com qualquer instrutor de montaria (não confirmado), como {npc:4732}, em {area:88}, {area:12}. Colecionáveis, Montarias · Nível 40 lista todas as cores.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4753} teaches Night Elves in {zone:1457}, beside {npc:4730}'s sabers: the boat from {area:17203} to {area:442}, then the flight to {area:702}. Forever may let any race learn from any riding trainer (unconfirmed), such as {npc:4732} at {area:88} in {zone:1429}. Collectibles, Mounts · Level 40 lists every colour."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. {npc:4753} ensina Elfos Noturnos em {zone:1457}, ao lado dos sabres de {npc:4730}: o barco de {area:17203} para {area:442}, depois o voo até {area:702}. O Forever talvez deixe qualquer raça aprender com qualquer instrutor de montaria (não confirmado), como {npc:4732}, em {area:88}, {zone:1429}. Colecionáveis, Montarias · Nível 40 lista todas as cores.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4772} teaches Dwarves at {area:803}, east of {area:131} on the road to {zone:1432}, beside {npc:1261}'s rams. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. {npc:4772} ensina Anões em {area:803}, a leste de {area:131}, na estrada para {zone:1432}, ao lado dos carneiros de {npc:1261}. O Forever talvez deixe qualquer raça aprender com qualquer instrutor de montaria (não confirmado). Colecionáveis, Montarias · Nível 40 lista todas as cores.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:7954} teaches Gnomes at {area:189}, just east of {area:131}, beside {npc:7955}'s mechanostriders. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "No nível 40, com 100 de ouro, você pode aprender a montar, e aprender lhe dá uma montaria. {npc:7954} ensina Gnomos em {area:189}, logo a leste de {area:131}, ao lado dos mecanostriders de {npc:7955}. O Forever talvez deixe qualquer raça aprender com qualquer instrutor de montaria (não confirmado). Colecionáveis, Montarias · Nível 40 lista todas as cores.",
	-- ["Back in Theramore: Tervosh waits with Lady Jaina in the tower of {area:514}."] = "De volta a Theramore: Tervosh espera com a Grã-senhora Jaina na torre de {area:514}.",
	-- ["Bloodsail pirates"] = "Piratas da Vela Sangrenta",
	-- ["Cold Eye Basilisks"] = "Basiliscos Olho Frio",
	-- ["Cortello's scroll"] = "Pergaminho de Cortello",
	-- ["East from the stalkers' slopes to the ruins of Zul'Mamwe: the Skullsplitter Mystics (39-40) in its northern half carry {npc:739}'s fetishes. Careful: the Witch Doctors, Berserkers and Headhunters (41-44) hold the ruins' southern half: stay north. Then north-west toward the coast: the Shadowmaw Panthers (37-38) prowl the jungle west of the ruins, often stealthed."] = "A leste das encostas dos espreitadores até as ruínas de Zul'Mamwe: os Místicos Rachacrânio (39-40) na metade norte carregam os fetiches de {npc:739}. Cuidado: os Curandeiros, Berserkers e Caçadores de Cabeças (41-44) ocupam a metade sul das ruínas: fique no norte. Depois siga para noroeste rumo à costa: as Panteras Umbragorja (37-38) rondam a selva a oeste das ruínas, muitas vezes furtivas.",
	-- ["Every Bloodsail drops Snuff and one of them carries {npc:2493}'s eye: take them from the Raiders and Mages (39-41) at the Bloodsail camp on the beach just north of town, where you found the letter. Leave the {area:43} camp south of town (Warlocks and Swashbucklers 41-43) for the level-48 visit."] = "Todo Velame Sangrento deixa cair rapé, e um deles carrega o olho de {npc:2493}: pegue com os Saqueadores e Magos (39-41) no acampamento Velame Sangrento na praia logo ao norte da cidade, onde você achou a carta. Deixe o acampamento de {area:43} ao sul da cidade (Bruxos e Espadachins 41-43) para a visita de nível 48.",
	-- ["Every Bloodsail drops Snuff and one of them carries {npc:2493}'s eye; the Swashbucklers walk the shore just north of town. The charts and orders lie in the pirate camp on the {area:43}, south of {area:35}.\nCareful: the {area:43} camp's Warlocks and Swashbucklers are level 41-43, a level or more above you, and stand close together: pull them singly from the edge."] = "Todo pirata da Vela Sangrenta deixa cair Rapé, e um deles leva o olho de {npc:2493}; os Espadachins andam pela praia logo ao norte da cidade. As cartas náuticas e as ordens estão no acampamento pirata em {area:43}, ao sul de {area:35}.\nCuidado: os Bruxos e Espadachins do acampamento de {area:43} são de nível 41-43, um nível ou mais acima de você, e ficam bem juntos: puxe um de cada vez pela borda.",
	-- ["Every Zanzil follower can drop the mixture; {npc:2537} walks the south of the camp."] = "Qualquer seguidor de Zanzil pode deixar cair o preparado; {npc:2537} anda pelo sul do acampamento.",
	-- ["Fly to {area:144}"] = "Voe para {area:144}",
	-- ["Fly to {area:42} and ride east through {zone:1430} into the {zone:1435}; {npc:5476} stands by the road just past the border."] = "Voe para {area:42} e siga para o leste por {zone:1430} até {zone:1435}; {npc:5476} fica junto à estrada, logo depois da fronteira.",
	-- ["Follow the road east back to Theramore. Tervosh, Lady Jaina and the officers are in the tower and {area:514}."] = "Siga a estrada para o leste de volta a Theramore. Tervosh, a Grã-senhora Jaina e os oficiais estão na torre e em {area:514}.",
	-- ["Follow the road north-east to the Venture Co. camp at the {area:310}; the miners, surveyors and foremen drop the crystals."] = "Siga a estrada para nordeste até o acampamento da Empreendimentos S.A. em {area:310}; os mineradores, topógrafos e encarregados deixam cair os cristais.",
	-- ["Follow the road north-west out of Theramore to the watchtower at {area:503}. Mudrock Burrowers roam the marsh around it."] = "Siga a estrada para noroeste, saindo de Theramore, até a torre de vigia em {area:503}. Toqueiras Pedralama vagam pelo brejo ao redor.",
	-- ["Follow the road north-west out of Theramore to the watchtower at {area:503}. Mudrock Burrowers roam the marsh around it.\n{npc:4967} waits at the foot of the tower: once you have looked around, hand the quest in to him there, not in Theramore."] = "Siga a estrada para noroeste, saindo de Theramore, até a torre de vigia em {area:503}. Toqueiras Pedralama vagam pelo brejo ao redor.\n{npc:4967} espera ao pé da torre: depois de dar uma olhada, entregue a missão a ele ali mesmo, não em Theramore.",
	-- ["Follow the road south to {area:35}."] = "Siga a estrada para o sul até {area:35}.",
	-- ["Galestriders: {npc:265756}, in {area:16638} on Zephras Isle."] = "Vagaventos: {npc:265756}, em {area:16638}, na Ilha de Zefras.",
	-- ["Go on north-west to the bay on the north-west coast. The Giant Clams lie on its floor and hold the pearls; {npc:2624} swims among them and drops the {item:4034}."] = "Continue para noroeste até a baía na costa noroeste. Os Mariscos Gigantes ficam no fundo dela e guardam as pérolas; {npc:2624} nada entre eles e deixa cair {item:4034}.",
	-- ["Hand in the fangs and stay: three waves of gorillas come, {npc:1514} last. Fight at full health."] = "Entregue as presas e fique: vêm três ondas de gorilas, {npc:1514} por último. Lute com a vida cheia.",
	-- ["Head back down to town; Shaky stands at the tunnel mouth."] = "Volte para a cidade; Sacode fica na entrada do túnel.",
	-- ["Head inland to the Mistvale gorilla hills. Elder Mistvale Gorillas drop the giblets."] = "Siga para o interior até as colinas dos gorilas do Vale da Névoa. Gorilas Anciões do Vale da Névoa deixam cair os miúdos.",
	-- ["Head north-west into the {zone:1413} and up the coast to {area:392}: the boat to {area:35} leaves from its dock, and {area:392}'s gryphon master stands just above it."] = "Siga para noroeste até {zone:1413} e suba a costa até {area:392}: o barco para {area:35} sai do cais de lá, e o mestre de grifos de {area:392} fica logo acima dele.",
	-- ["If you skipped {quest:193}, grind here to level 42.06 to stay on the route's plan. Or, with a group, run the {area:1517} dungeon instead."] = "Se você pulou {quest:193}, mate monstros aqui até o nível 42.06 para seguir o plano da rota. Ou, com um grupo, faça a masmorra {area:1517}.",
	-- ["If you skipped {quest:196}, grind here to level 42.1 to stay on the route's plan. Or, with a group, run the {area:1517} dungeon instead."] = "Se você pulou {quest:196}, mate monstros aqui até o nível 42.1 para seguir o plano da rota. Ou, com um grupo, faça a masmorra {area:1517}.",
	-- ["If you skipped {quest:208}, grind here to level 42.16 to stay on the route's plan. Or, with a group, run the {area:1517} dungeon instead."] = "Se você pulou {quest:208}, mate monstros aqui até o nível 42.16 para seguir o plano da rota. Ou, com um grupo, faça a masmorra {area:1517}.",
	-- ["If you skipped {quest:543}, grind here to level 42.46 to stay on the route's plan. Or, with a group, run the {area:1517} dungeon instead."] = "Se você pulou {quest:543}, mate monstros aqui até o nível 42.46 para seguir o plano da rota. Ou, com um grupo, faça a masmorra {area:1517}.",
	-- ["Inside"] = "Lá dentro",
	-- ["Level 42.06"] = "Nível 42.06",
	-- ["Level 42.1"] = "Nível 42.1",
	-- ["Level 42.16"] = "Nível 42.16",
	-- ["Level 42.16 at Zul'Mamwe"] = "Nível 42.16 em Zul'Mamwe",
	-- ["Level 42.46"] = "Nível 42.46",
	-- ["MacKinley's next task sends you after elite ogres: skip it."] = "A próxima tarefa de MacKinley manda você atrás de ogros elite: pule-a.",
	-- ["Mudrock tortoises"] = "Quelônios Pedralama",
	-- ["Naga Explorers"] = "Exploradores Nagas",
	-- ["No flight path to {area:144} yet: ride out of {zone:1455}'s gates, east through {zone:1426} and the tunnel into {zone:1432}, and on along the road to {area:144}."] = "Ainda sem rota de voo para {area:144}: saia a cavalo pelos portões de {zone:1455}, siga para leste por {zone:1426} e pelo túnel até {zone:1432}, e continue pela estrada até {area:144}.",
	-- ["On the ride north to {area:392}, {area:720} lies off the {area:391} south of the town: wade over the sand bar shallows. {npc:6236} sends four challengers and then {npc:6238} (level 33) at you, one at a time."] = "No caminho para o norte até {area:392}, {area:720} fica perto de {area:391}, ao sul da cidade: atravesse a pé o banco de areia. {npc:6236} manda quatro desafiantes e depois {npc:6238} (nível 33) contra você, um de cada vez.",
	-- ["On the way north to {area:392}, {area:720} lies off the {area:391} south of the town: wade over the sand bar shallows. {npc:6236} sends four challengers and then {npc:6238} (level 33) at you, one at a time."] = "No caminho para o norte até {area:392}, {area:720} fica perto de {area:391}, ao sul da cidade: atravesse a pé o banco de areia. {npc:6236} manda quatro desafiantes e depois {npc:6238} (nível 33) contra você, um de cada vez.",
	-- ["Optional: Cortello's scroll lies inside one of the three Bloodsail ships anchored off the coast just south of {area:35}, on a middle or lower deck, and is not always on the same ship. Their crews are 42-45 pirates: clear your way from the edge, one at a time, and leave the captains (45-48), whom the route comes back for at 48."] = "Opcional: o pergaminho de Cortello fica dentro de um dos três navios dos Velame Sangrento ancorados na costa logo ao sul de {area:35}, em um convés do meio ou inferior, e nem sempre no mesmo navio. As tripulações são piratas de nível 42-45: abra caminho a partir da borda, um de cada vez, e deixe os capitães (45-48), que a rota volta para pegar no 48.",
	-- ["Ride back down to town; Shaky stands at the tunnel mouth."] = "Volte para a cidade; Sacode fica na entrada do túnel.",
	-- ["Ride back west along the road; {npc:217412} stands a short way north of Biggs."] = "Volte para o oeste pela estrada; {npc:217412} fica um pouco ao norte de Biggs.",
	-- ["Ride east out of {zone:1426} through the tunnel into {zone:1432} and on along the road to {area:144}."] = "Cavalgue para leste, saindo de {zone:1426}, pelo túnel até {zone:1432} e siga a estrada até {area:144}.",
	-- ["Ride east; the Tangled Horrors along the way also drop the essays. Search the edge of the {area:74}, where the temple's ruins break the water."] = "Siga para o leste; os Horrores Emaranhados no caminho também deixam cair os ensaios. Procure na borda de {area:74}, onde as ruínas do templo saem da água.",
	-- ["Ride from Theramore west along the Dustwallow road into the {zone:1413} and north to {area:392} on the coast. Learn the flight path from {npc:16227}, then take the boat to {area:35} from the dock."] = "Siga de Theramore para o oeste pela estrada do Pântano Vadeoso até {zone:1413} e depois para o norte até {area:392}, na costa. Aprenda a rota de voo com {npc:16227} e pegue o barco para {area:35} no cais.",
	-- ["Ride inland to the Mistvale gorilla hills. Elder Mistvale Gorillas drop the giblets; {npc:1449} sits among them."] = "Siga para o interior até as colinas dos gorilas do Vale da Névoa. Gorilas Anciões do Vale da Névoa deixam cair os miúdos; {npc:1449} fica entre eles.",
	-- ["Ride north to the hills west of the road. {npc:2535} and {npc:2536} stand together just north of Zanzil's village."] = "Siga para o norte até as colinas a oeste da estrada. {npc:2535} e {npc:2536} ficam juntos, logo ao norte da aldeia de Zanzil.",
	-- ["Ride north-east past Nesingwary's camp and follow the road north to the camp at the top of the vale."] = "Cavalgue para nordeste, passando pelo acampamento de Rosarães, e siga a estrada para o norte até o acampamento no alto do vale.",
	-- ["Ride north-east past Nesingwary's camp and follow the road north to the camp at the top of the vale. On the way, an {npc:217588} crawls in the jungle south-east of Nesingwary's camp: catch one with the Entomology Starter Kit, then tick it off."] = "Siga para nordeste, passando o acampamento de Rosarães, e pegue a estrada para o norte até o acampamento no alto do vale. No caminho, uma {npc:217588} rasteja na selva a sudeste do acampamento de Rosarães: capture uma com o Entomology Starter Kit e marque-a.",
	-- ["Ride north-west from the mine to the bay on the north-west coast. The Giant Clams lie on its floor and hold the pearls; {npc:2624} swims among them and drops the {item:4034}."] = "Siga para noroeste a partir da mina até a baía na costa noroeste. Os Mariscos Gigantes ficam no fundo dela e guardam as pérolas; {npc:2624} nada entre eles e deixa cair {item:4034}.",
	-- ["Ride north-west into the {zone:1413} and up the coast to {area:392}: the boat to {area:35} leaves from its dock, and {area:392}'s gryphon master stands just above it."] = "Cavalgue para noroeste até {zone:1413} e suba a costa até {area:392}: o barco para {area:35} sai do cais de lá, e o mestre de grifos de {area:392} fica logo acima dele.",
	-- ["Ride south down the road to {area:35}."] = "Siga para o sul pela estrada até {area:35}.",
	-- ["Ride south out of {zone:1432} through the pass into the {area:3}; {npc:2860} camps at the dig."] = "Cavalgue para o sul, saindo de {zone:1432} pelo desfiladeiro até {area:3}; {npc:2860} acampa na escavação.",
	-- ["Ride south out of {zone:1432} through the pass into the {zone:1418}; {npc:2860} camps at the dig."] = "Cavalgue para o sul, saindo de {zone:1432} pelo desfiladeiro até {zone:1418}; {npc:2860} acampa na escavação.",
	-- ["Ride south to the giant's hut in the middle of the marsh."] = "Siga para o sul até a cabana do gigante, no meio do pântano.",
	-- ["Seahorn now offers {quest:604}: leave it. Its three captains are level 45-48 with crews around them, and the route brings you back to Seahorn at 48 for it."] = "Chifre do Mar agora oferece {quest:604}: deixe-a. Os três capitães dela são de nível 45-48, com tripulações ao redor, e a rota traz você de volta a Chifre do Mar no nível 48 para ela.",
	-- ["Seahorn's Bloodsail Buccaneers: keep it for the level-48 {area:35} stop, with the {area:43} camp."] = "Bucaneiros Velame Sangrento de Chifre do Mar: guarde-a para a parada de nível 48 em {area:35}, junto com o acampamento de {area:43}.",
	-- ["Seahorn's next errand goes back to Arathi: skip it."] = "A próxima tarefa de Chifre do Mar volta para Arathi: pule-a.",
	-- ["Skullsplitter ruins"] = "Ruínas Rachacrânio",
	-- ["Still short of level 42.16 after the hunts you did? Make up the rest on the Cold Eye Basilisks by the {area:310}, on your way south to {area:35}. Or, with a group, run the {area:1517} dungeon instead."] = "Ainda abaixo do nível 42.16 depois das caçadas que fez? Complete o resto nos Basiliscos Olho Frio perto de {area:310}, no caminho para o sul até {area:35}. Ou, com um grupo, faça a masmorra {area:1517}.",
	-- ["Take the road north to the ruined manor; Jarl lives in the shack beside it and the loose dirt is at the corner of the house."] = "Pegue a estrada para o norte até o casarão em ruínas; Zé mora no barraco ao lado, e a terra solta fica no canto da casa.",
	-- ["Take the {area:2257} from the {object:28027}. {npc:5637} is in the Reclaimers' hall by the {object:32356}, {npc:1356} in the hall itself, {npc:2786} in the {object:32383}. The next guide flies on to {area:144}."] = "Pegue o {area:2257} no {object:28027}. {npc:5637} fica no salão da Recuperação Ilimitada, junto a {object:32356}; {npc:1356}, no próprio salão; {npc:2786}, em {object:32383}. O próximo guia voa até {area:144}.",
	-- ["The Bloodsail captains"] = "Os capitães da Vela Sangrenta",
	-- ["The Cold Eye Basilisks lie on the rocks west of the mine."] = "Os Basiliscos Olho Frio ficam nas rochas a oeste da mina.",
	-- ["The Darkmist spiders nest around the cavern in the north-west of the marsh; every spider drops eyes."] = "As aranhas Névoa Negra fazem ninho ao redor da caverna no noroeste do pântano; toda aranha deixa cair olhos.",
	-- ["The Jungle Stalkers roam the slopes west of the mine."] = "Os Espreitadores da Selva vagam pelas encostas a oeste da mina.",
	-- ["The Mirefin murlocs crowd the north coast past {area:497}; finish the tongues on the tortoises beside them."] = "Os murlocs Lamapina lotam a costa norte depois de {area:497}; complete as línguas nos quelônios ao lado deles.",
	-- ["The Mudrock Tortoises and Spikeshells sun themselves on the shore north-east of the manor."] = "Os Quelônios Pedralama e as Espicascas tomam sol na praia a nordeste do casarão.",
	-- ["The Silt Crawlers (40-41) crowd the north end of the eastern shore, and the driftwood washes up along it from there.\nCareful: the big Monstrous Crawlers (43-44) further south on the shore are over you: take the legs at the north end and pick up the driftwood without pulling them."] = "Os Guajás do Lodo (40-41) lotam a ponta norte da costa leste, e a madeira flutuante vai dar na praia a partir dali.\nCuidado: os grandes Rastejantes Monstruosos (43-44), mais ao sul na praia, são fortes demais para você: pegue as patas na ponta norte e recolha a madeira sem puxá-los.",
	-- ["The Skullsplitter trolls hold the ruins just east of the mine; any of them can drop tusks, their panthers always do."] = "Os trolls Rachacrânio dominam as ruínas logo a leste da mina; qualquer um deles pode deixar cair presas, e suas panteras sempre deixam.",
	-- ["The boat leaves from Theramore: report to {npc:4944} on the top floor of {area:514} on the way to the docks."] = "O barco sai de Theramore: apresente-se a {npc:4944} no último andar de {area:514}, no caminho até as docas.",
	-- ["The burned inn stands on the road west, toward the {area:17}; the guard's badge lies in the ashes."] = "A estalagem queimada fica na estrada a oeste, em direção a {area:17}; o distintivo do guarda está nas cinzas.",
	-- ["The burned inn stands on the road west, toward the {zone:1413}; the guard's badge lies in the ashes and the hoofprints are in the mud beside the inn."] = "A estalagem queimada fica na estrada para o oeste, rumo a {zone:1413}; a insígnia do guarda está nas cinzas, e as pegadas de casco, na lama ao lado da estalagem.",
	-- ["The captains stand on the ships anchored off the {area:43}, each with a crew of 42-45 pirates: Stillwater (45) and Keelhaul (46) on the nearer decks, {npc:2546} (48) on the flagship. At 42 this is a fight for a group or for the end of the guide; clear each deck first if you go. Cortello's scroll lies on the wreck by the shore."] = "Os capitães ficam nos navios ancorados perto de {area:43}, cada um com uma tripulação de piratas de nível 42-45: Tranquiláguas (45) e Querena (46) nos conveses mais próximos, {npc:2546} (48) na nau capitânia. No nível 42 é luta para grupo ou para o fim do guia; se for, limpe cada convés antes. O pergaminho de Cortello está no naufrágio junto à praia.",
	-- ["The driftwood washes up along the eastern shore."] = "A madeira flutuante chega à praia ao longo da margem leste.",
	-- ["The naga comb the beaches north of the Bloodsail camp; they drop the reeds."] = "Os nagas vasculham as praias ao norte do acampamento da Vela Sangrenta; eles deixam cair os juncos.",
	-- ["The riddle's next scroll lies in western Dustwallow: skip it."] = "O próximo pergaminho da charada fica no oeste do Pântano Vadeoso: pule-o.",
	-- ["Unbagwa's ritual"] = "O ritual de Unbagwa",
	-- ["Warlock: {quest:3631}"] = "Bruxo: {quest:3631}",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Você perdeu isto na visita anterior da rota a esta região: vem primeiro agora. É rápido e abre as missões seguintes.",
	-- ["Zanzil's village"] = "Aldeia de Zanzil",
	-- ["for Stoley in {zone:1446}: keep it"] = "para Esmirno, em {zone:1446}: guarde",
	-- ["for Stoley in {zone:1446}: keep it; on the top floor"] = "para Esmirno em {zone:1446}: guarde; no último andar",
	-- ["for the flight back to {npc:6251} at 43"] = "para o voo de volta até {npc:6251} no nível 43",
	-- ["for the {area:8} later"] = "para {area:8}, mais tarde",
	-- ["for the {zone:1435} later"] = "para {zone:1435}, mais tarde",
	-- ["for {area:1438}: keep it"] = "para {area:1438}: guarde",
	-- ["for {npc:2616} in Theramore: keep it"] = "para {npc:2616}, em Theramore: guarde",
	-- ["grind on {npc:667}"] = "mate {npc:667} até subir",
	-- ["grind on {npc:690}"] = "mate {npc:690} até subir",
	-- ["grind on {npc:766}"] = "mate {npc:766} até subir",
	-- ["keep it: the {area:43} camp's charts and Swashbucklers (41-43) wait for the level-48 {area:35} stop"] = "guarde-a: as cartas náuticas e os Espadachins (41-43) do acampamento de {area:43} ficam para a parada de nível 48 em {area:35}",
	-- ["{area:43}: kill these as you meet them"] = "{area:43}: vá matando estes pelo caminho",
	-- ["{item:216617}, in the supply crate"] = "{item:216617}, no caixote de suprimentos",
	-- ["{item:4611}; underwater"] = "{item:4611}; debaixo d'água",
	-- ["{item:5938}, from the Silt Crawlers on the same shore"] = "{item:5938}, dos Guajás do Lodo na mesma praia",
	-- ["{npc:1356}: for {npc:1344} in {zone:1432}, keep it"] = "{npc:1356}: para {npc:1344}, em {zone:1432}, guarde",
	-- ["{npc:1449}, inside {area:1742}"] = "{npc:1449}, dentro de {area:1742}",
	-- ["{npc:1470} is below ground in {area:144}, by the inn. His mushrooms grow in the {area:1517} dig in the {zone:1418}; the next guide takes you there and back through {area:144}."] = "{npc:1470} fica no subterrâneo em {area:144}, junto à estalagem. Os cogumelos dele crescem na escavação de {area:1517}, em {zone:1418}; o próximo guia leva você até lá e de volta por {area:144}.",
	-- ["{npc:1470}, below ground"] = "{npc:1470}, no subterrâneo",
	-- ["{npc:217412}: {quest:93176}, from 30-40/05-arathi-highlands"] = "{npc:217412}: {quest:93176}, de 30-40/05-arathi-highlands",
	-- ["{npc:217588}: catch it, for {quest:93176}"] = "{npc:217588}: capture-a, para {quest:93176}",
	-- ["{npc:2487}, top floor"] = "{npc:2487}, último andar",
	-- ["{npc:2487}, top floor: {quest:669}, if you did {area:327} with a group"] = "{npc:2487}, último andar: {quest:669}, se você fez {area:327} em grupo",
	-- ["{npc:2494}: keep it, its naga (43-44) wait for the level-48 {area:35} stop"] = "{npc:2494}: guarde-a, os nagas dela (43-44) ficam para a parada de nível 48 em {area:35}",
	-- ["{npc:2498}'s next Zanzil errand starts in {zone:1441}: skip it."] = "A próxima tarefa de {npc:2498} sobre Zanzil começa em {zone:1441}: pule-a.",
	-- ["{npc:2498}, inside: keep it, Zanzil's village (43-44) waits for the level-48 {area:35} stop"] = "{npc:2498}, lá dentro: guarde-a, a aldeia de Zanzil (43-44) fica para a parada de nível 48 em {area:35}",
	-- ["{npc:2535} and {npc:2536}"] = "{npc:2535} e {npc:2536}",
	-- ["{npc:2888} camps by himself in {area:1898}, south-east of the digsite."] = "{npc:2888} acampa sozinho em {area:1898}, a sudeste da escavação.",
	-- ["{npc:4966} holds the tower with a few deserters. He turns on you: beat him until he yields."] = "{npc:4966} ocupa a torre com alguns desertores. Ele se volta contra você: bata nele até ele se render.",
	-- ["{npc:4966} holds the tower with a few deserters. He turns on you: beat him until he yields.\nCareful: Hendel has two guards who join the fight when he turns hostile. The guards flee once he surrenders."] = "{npc:4966} ocupa a torre com alguns desertores. Ele se vira contra você: bata até ele se render.\nCuidado: o Remos tem dois guardas que entram na briga quando ele fica hostil. Os guardas fogem quando ele se rende.",
	-- ["{npc:4967}, upstairs"] = "{npc:4967}, no andar de cima",
	-- ["{npc:4968}, on the top floor"] = "{npc:4968}, no último andar",
	-- ["{npc:5637} is in the Reclaimers' hall by the {object:32356}, {npc:2786} in the {object:32383}."] = "{npc:5637} fica no salão da Recuperação Ilimitada, junto ao {object:32356}, e {npc:2786}, na {object:32383}.",
	-- ["{npc:5694}: for {area:1438}, keep it"] = "{npc:5694}: para {area:1438}, guarde",
	-- ["{npc:717}, beside them"] = "{npc:717}, ao lado deles",
	-- ["{object:56910} is the tall building over the harbour; most of the quest givers are on its floors or the docks below."] = "{object:56910} é o prédio alto sobre o porto; a maioria dos recrutadores de missões fica nos andares dele ou nas docas abaixo.",
	-- ["{quest:1218}, for \"Swamp Eye\" Jarl"] = "{quest:1218}, para Zé \"Olho de Lama\"",
	-- ["{quest:1260} stands near the inn; {npc:4897}, a trade supplier a few steps south, sells the spices Jarl wants."] = "{quest:1260} fica perto da estalagem; {npc:4897}, um fornecedor de comércio alguns passos ao sul, vende os temperos que Zé quer.",
	-- ["{quest:706}: its {item:4612} is a rare drop, so the work and hand-in are optional too"] = "{quest:706}: o {item:4612} é um saque raro, então o trabalho e a entrega também são opcionais",
	-- ["{zone:1455} flight master"] = "Mestre de voo de {zone:1455}",
}
