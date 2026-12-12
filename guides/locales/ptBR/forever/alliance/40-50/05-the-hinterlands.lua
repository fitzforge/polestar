-- Portuguese (Brazil) (ptBR): the guide forever/alliance/40-50/05-the-hinterlands (forever/alliance/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync ptBR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Portuguese (Brazil) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Portuguese (Brazil) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Wildhammer Keep
	-- {npc:270054} Tove Redstone · {area:349} Wildhammer Keep · {area:348} Aerie Peak
	["{npc:270054}'s missing diplomatic satchel lies inside {area:349}, right beside {area:348}."] = "",

	-- Step 2: Lost Gryphon Eggs
	-- plural, as words: Lost Gryphon Eggs = {item:279229} Lost Gryphon Egg
	["Lost Gryphon Eggs"] = "Ovos de Grifo Perdidos",
	["Ride just east of the aviary: the lost gryphon eggs lie in the hills around 16.5,50.0."] = "",

	-- Step 3: Rhapsody Shindigger
	-- {quest:1451} Rhapsody Shindigger
	["Continue east along the road to {quest:1451}'s camp."] = "",
	-- {npc:5634} Rhapsody Shindigger
	["Skip {npc:5634}'s Kalimdor Kocktail (it sends you back across Kalimdor)."] = "",

	-- Step 4: Witherbark villages
	["Witherbark villages"] = "Aldeias Cascasseca",
	-- {area:352} Zun'watha · {npc:5634} Rhapsody Shindigger · {area:1885} Hiri'watha · {npc:270772} Witch Doctor Ti'ik
	["The first two cages stand together in {area:352} south of {npc:5634}; the third is in {area:1885} just east.\nCareful: {npc:270772} (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: stay clear of those huts."] = "",

	-- Step 5: Witherbark villages: Troll Tribal Necklaces
	-- plural, as words: Troll Tribal Necklaces = {item:9259} Troll Tribal Necklace
	["Witherbark villages: Troll Tribal Necklaces"] = "",
	-- {area:352} Zun'watha · {npc:270772} Witch Doctor Ti'ik · {area:355} Altar of Zul
	-- plural, as words: Troll Tribal Necklaces = {item:9259} Troll Tribal Necklace
	["Finish five Troll Tribal Necklaces from the outer Witherbark trolls around {area:352} along this loop (well clear of {npc:270772} to the south and the elite {area:355} to the east)."] = "",

	-- Step 6: Aerie Peak
	-- {area:348} Aerie Peak · {quest:2989} The Altar of Zul
	["Return to {area:348} to turn in the west loop and pick up {quest:2989}."] = "",
	-- {npc:7884} Fraggar Thundermantle
	["{npc:7884}, inside"] = "{npc:7884}, lá dentro",
	-- {npc:5636} Gryphon Master Talonaxe
	["{npc:5636}, inside"] = "{npc:5636}, lá dentro",

	-- Step 7: Sprinkle's Secret Ingredient
	-- {area:355} Altar of Zul · {item:8526} Violet Tragan
	["On the ride south-east toward the {area:355}, dive into the lake at 40.5,59.8 and pick the {item:8526} from the bottom."] = "",
	-- {item:8526} Violet Tragan
	["{item:8526}, underwater"] = "",

	-- Step 8: Vilebranch Soothsayers
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer
	["Vilebranch Soothsayers"] = "Adivinhos Ramatorpe",
	-- {area:355} Altar of Zul · {npc:7996} Qiaga the Keeper · {npc:8636} Morta'gya the Keeper
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer · Vilebranch Totems = {item:279225} Vilebranch Totem
	["Ride south-east to the west side of the {area:355}. The Vilebranch Soothsayers (46-47) walk the ground around the foot of the altar: their totems are for Maret Firetend, and more Vilebranch Totems lie on the ground among them. Careful: {npc:7996} and {npc:8636} (50, elites) stand on the altar's top and south-east side: pull the Soothsayers from the west at 44.6,65.5 and stay clear of the top until you are ready to tag it."] = "",

	-- Step 9: The Altar of Zul
	-- {area:355} Altar of Zul · {npc:7996} Qiaga the Keeper · {npc:8636} Morta'gya the Keeper
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer
	["Approach the {area:355} from the west side, run up to touch the top platform for quest credit, and drop straight back down off the west side without fighting the elites.\nCareful: Elite trolls guard the top platform, including {npc:7996} and {npc:8636} (50, elites), along with linked Vilebranch Soothsayers."] = "",

	-- Step 10: Skulk Rock
	-- {area:351} Skulk Rock · {zone:1425} The Hinterlands
	-- plural, as words: Green Sludges = {npc:2655} Green Sludge · Jade Oozes = {npc:2656} Jade Ooze
	["Ride north to {area:351} in the middle of the {zone:1425}. Green Sludges and Jade Oozes crawl all around it.\nCareful: Panthers move around the area in stealth."] = "Cavalgue para o norte até {area:351}, no meio de {zone:1425}. Lodos Verdes e Gosmas Jade rastejam em toda a volta.\nCuidado: panteras andam furtivas pela área.",

	-- Step 11: OOX-09/HL Distress Beacon
	-- {zone:1425} The Hinterlands
	["Only with the distress beacon, a rare drop in the {zone:1425}: it starts a quest to find the robot it calls for."] = "",

	-- Step 12: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["The robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}, then work the eastern beach; its reward waits with {npc:7406} in {area:35}, later in this guide.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 13: Overlook Cliffs and eastern beach
	-- {area:307} Overlook Cliffs
	["{area:307} and eastern beach"] = "",
	-- {area:307} Overlook Cliffs
	["Ride east down to the shore past the {area:307}. Gammerita (level 48 elite turtle) walks the northern stretch of beach: stay at range for her snapshot without fighting her. Bottles of Pupellyverbos Port lie scattered along the sand south along the beach."] = "",
	-- {item:9328} Super Snapper FX
	["{item:9328} on Gammerita: no kill"] = "",

	-- Step 14: Wildkin feathers
	["Wildkin feathers"] = "Penas de Coruscante",
	-- {npc:7916} Erelas Ambersky · {zone:1425} The Hinterlands · {area:348} Aerie Peak
	-- plural, as words: Wildkin Feathers = {item:10819} Wildkin Feather
	["{npc:7916}'s Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam: finish picking them up on the ride back west to {area:348}."] = "",

	-- Step 15: Aerie Peak
	["Inside"] = "Lá dentro",
	-- {npc:270263} Farseer Maret Firetend
	["{npc:270263}, just east of the aviary"] = "{npc:270263}, logo a leste do aviário",
	-- {quest:2990} Thadius Grimshade · {area:1438} Nethergarde Keep · {zone:1428} Burning Steppes
	["for {quest:2990} at {area:1438}: the {zone:1428} guide hands it in"] = "",

	-- Step 16: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Voe para {area:1537}",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "Mestre de voo de {area:348}",

	-- Step 17: Class trainer
	["Class trainer"] = "Instrutor de classe",

	-- Step 18: Ironforge inn
	-- {area:1537} Ironforge
	["{area:1537} inn"] = "Estalagem de {area:1537}",
	-- {object:26486} Stonefire Tavern (no name in this language: may be words) · {zone:1427} Searing Gorge · {area:144} Thelsamar
	["Set your hearth at the {object:26486}: the {zone:1427} guide starts with the hearth back here and the gryphon to {area:144}."] = "Defina sua Pedra de Regresso em {object:26486}: o guia de {zone:1427} começa usando a Pedra de Regresso para voltar aqui e pegando o grifo para {area:144}.",

	-- Step 19: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Metrô para {zone:1453}",

	-- Step 20: Stormwind Old Town
	-- {object:2100} Old Town
	["Stormwind {object:2100}"] = "",
	-- {object:2100} Old Town · {npc:332} Master Mathias Shaw
	["Stop by SI:7 in {object:2100} on the way to the flight master: {npc:332} has a quick errand waiting in Theramore, where the Un'Goro guide lands."] = "",

	-- Step 21: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "Voe até {area:35}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Mestre de voo de {zone:1453}",

	-- Step 22: Booty Bay
	["\"Sea Wolf\" MacKinley, on the top floor"] = "MacKinley \"Lobo do Mar\", no último andar",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, top floor"] = "{npc:2487}, último andar",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, lá dentro",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, inside the inn"] = "",

	-- Step 23: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "Missão de grupo: {quest:348} termina com {npc:1449} no Vale da Névoa. Entregue a ele dez presas de gorila e ele chama três ondas de gorilas (41-42), uma depois da outra, e depois {npc:1514} (44). Nas gravações dos jogadores, 12 das 27 pessoas que a começaram morreram lá. Pegue se tiver um ou dois amigos junto.",
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, beside the inn"] = "{npc:2486}, ao lado da estalagem",

	-- Step 24: Krazek
	-- {npc:773} Krazek · {object:56910} Salty Sailor Tavern (no name in this language: may be words) · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["{npc:773} stands upstairs in the {object:56910}: his note goes to {npc:4452} at the {area:2240} on the Un'Goro guide's {zone:1446} landing."] = "",

	-- Step 25: Caravaneer Ruzzgot
	-- {npc:3945} Caravaneer Ruzzgot · {quest:95295} I Know a Guy · {zone:2548} Riverglades
	["{npc:3945}: {quest:95295}, from Friz in {zone:2548}"] = "",

	-- Step 26: Caravaneer Ruzzgot
	-- {quest:95322} Get the Goods · {area:35} Booty Bay
	["{quest:95322}: Bloodsail Trunk just outside {area:35}"] = "",

	-- Step 27: Oglethorpe Obnoticus
	-- {zone:1444} Feralas · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["Only if you escorted the {zone:1444} robot: its reward waits with {npc:7406} here in {area:35}."] = "",

	-- Step 28: Oglethorpe Obnoticus
	-- {zone:1425} The Hinterlands · {npc:7406} Oglethorpe Obnoticus
	["Only if you escorted the {zone:1425} robot: {npc:7406} has its reward too."] = "",

	-- Step 29: Wild Shore: kill these as you meet them
	-- {area:43} Wild Shore
	["{area:43}: kill these as you meet them"] = "{area:43}: vá matando estes pelo caminho",
	-- {area:43} Wild Shore · {area:35} Booty Bay · {quest:95385} Torn Mystical Scroll · {npc:260873} Dudd Fizzlescroll · {item:4098} Carefully Folded Note · {npc:2634} Princess Poobah · {area:297} Jaguero Isle
	-- plural, as words: Half-Buried Bottles = {object:2560} Half-Buried Bottle
	["The charts and orders lie in the pirate camp on the {area:43}, just south of {area:35}; its Swashbucklers walk the shore. The Warlocks and Swashbucklers (41-43) are under you now, and the Warlocks can drop {quest:95385} for {npc:260873} (optional: move on once the camp is done). Half-Buried Bottles also wash up along this beach with a chance at a {item:4098} for {npc:2634} on {area:297} (optional)."] = "",
	-- {quest:95385} Torn Mystical Scroll
	-- plural, as words: Bloodsail Warlocks = {npc:1564} Bloodsail Warlock
	["{quest:95385}, optional drop from the Bloodsail Warlocks"] = "",
	-- {item:4098} Carefully Folded Note
	-- plural, as words: Half-Buried Bottles = {object:2560} Half-Buried Bottle
	["{item:4098}, optional from Half-Buried Bottles along the shore"] = "",

	-- Step 30: Princess Poobah
	-- {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {npc:1559} King Mukla
	["Swim east across the channel to {area:297} and hand the note to {npc:2634} (skip her follow-up for {npc:1559}, a level 51 elite)."] = "",

	-- Step 33: The Bloodsail captains
	["The Bloodsail captains"] = "Os capitães da Vela Sangrenta",
	-- {area:35} Booty Bay · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon · {quest:624} Cortello's Riddle
	-- was: ["The three Bloodsail ships lie at anchor off the coast just south of {area:35}: {npc:2550} (45) and {npc:2548} (46) on the nearer decks, {npc:2546} (48) on the flagship, each with a crew of 42-45 pirates. Swim out, clear each deck from the edge and pull one at a time."] = "Os três navios da Vela Sangrenta estão ancorados ao largo da costa, logo ao sul de {area:35}: {npc:2550} (45) e {npc:2548} (46) nos conveses mais próximos, {npc:2546} (48) na nau capitânia, cada um com uma tripulação de 42-45 piratas. Nade até lá, limpe cada convés a partir da borda e puxe um de cada vez."
	["The three Bloodsail ships lie at anchor off the coast just south of {area:35}: {npc:2550} (45) and {npc:2548} (46) on the nearer decks, {npc:2546} (48) on the flagship, each with a crew of 42-45 pirates. Swim out, clear each deck from the edge and pull one at a time; check the lower decks for {quest:624} (optional: one shared scroll across the three ships, skip it if already taken)."] = "",
	-- {quest:624} Cortello's Riddle
	["{quest:624}, shared scroll on a lower deck of one of the three ships (optional)"] = "",

	-- Step 35: Bloodsail Trunk
	["Bloodsail Trunk"] = "",
	-- {area:35} Booty Bay
	["Just outside {area:35}'s tunnel along the cliff path, check the Bloodsail Trunk before heading up the coast to the naga."] = "",

	-- Step 36: Naga Explorers
	-- plural, as words: Naga Explorers = {npc:1907} Naga Explorer
	["Naga Explorers"] = "Exploradores Nagas",
	["Leave town by the tunnel and ride north along the coast past the Bloodsail camp: the naga comb the beaches beyond it and drop the reeds."] = "Saia da cidade pelo túnel e cavalgue para o norte pela costa, passando o acampamento da Vela Sangrenta: as nagas vasculham as praias além dele e derrubam os juncos.",

	-- Step 37: Zanzil's village
	["Zanzil's village"] = "Aldeia de Zanzil",
	-- {npc:2537} Chucky "Ten Thumbs"
	["Ride on north along the coast to Zanzil's village. Every Zanzil follower can drop the mixture; {npc:2537} walks the south of the camp."] = "Siga para o norte pela costa até a aldeia de Zanzil. Qualquer seguidor de Zanzil pode derrubar a mistura; {npc:2537} anda pelo sul do acampamento.",

	-- Step 38: Maury "Club Foot" Wilkins and Jon-Jon
	-- {npc:2535} Maury "Club Foot" Wilkins
	-- was: ["{npc:2535} and {npc:2536}"] = "{npc:2535} e {npc:2536}"
	["{npc:2535} and Jon-Jon"] = "",
	-- {npc:2535} Maury "Club Foot" Wilkins · {npc:2536} Jon-Jon the Crow
	["{npc:2535} and {npc:2536} stand together in the hills just north of Zanzil's village."] = "{npc:2535} e {npc:2536} ficam juntos nas colinas logo ao norte da aldeia de Zanzil.",
	-- {item:3925} Jon-Jon's Golden Spyglass · {npc:2536} Jon-Jon the Crow
	["{item:3925}, from {npc:2536}"] = "",

	-- Step 39: Gorilla hills
	["Gorilla hills"] = "Colinas dos gorilas",
	-- {area:35} Booty Bay · {npc:1449} Witch Doctor Unbagwa
	-- plural, as words: Gorilla Fangs = {item:2799} Gorilla Fang · Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["Ride back south-east to the Mistvale gorilla hills above {area:35}. {npc:1449} sits among the gorillas: take ten Gorilla Fangs from the Elder Mistvale Gorillas first."] = "Volte para o sudeste até as colinas dos gorilas do Vale da Névoa, acima de {area:35}. {npc:1449} fica entre os gorilas: pegue antes dez Presas de Gorila dos Gorilas Anciãos do Vale da Névoa.",

	-- Step 40: Unbagwa's ritual
	["Unbagwa's ritual"] = "O ritual de Unbagwa",
	-- {npc:1514} Mokk the Savage
	["Hand in the fangs and stay: three waves of gorillas come, {npc:1514} last.\nCareful: three waves of gorillas come one after another with little rest between, then {npc:1514}. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy."] = "Entregue as presas e fique: vêm três ondas de gorilas, com {npc:1514} por último.\nCuidado: três ondas de gorilas vêm uma após a outra, com pouco descanso entre elas, e depois {npc:1514}. Comece com vida e mana cheias e fique perto de Unbagwa. Algumas classes acham difícil sozinhas: com um amigo fica fácil.",
	-- {npc:1449} Witch Doctor Unbagwa · {area:1742} Spirit Den
	["{npc:1449}, inside {area:1742}"] = "{npc:1449}, dentro de {area:1742}",

	-- Step 42: Booty Bay
	["Ride back down to town."] = "Cavalgue de volta para baixo até a cidade.",
	-- {npc:2616} Privateer Groy
	["for {npc:2616} in Theramore: keep it, the Un'Goro guide lands there"] = "para {npc:2616} em Theramore: guarde-o, o guia de Un'Goro chega lá",
	-- {npc:2498} Crank Fizzlebub · {zone:1441} Thousand Needles
	["{npc:2498}'s next Zanzil errand starts in {zone:1441}: skip it."] = "A próxima tarefa de {npc:2498} sobre Zanzil começa em {zone:1441}: pule-a.",
	["MacKinley's next task sends you after elite ogres: skip it."] = "A próxima tarefa de MacKinley manda você atrás de ogros elite: pule-a.",

	-- Step 44: Fin Fizracket
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, by the inn"] = "",

	-- Step 46: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {quest:8552} pede um grupo de 2. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.",

	-- Step 50: Negolash's bait
	-- {npc:1494} Negolash
	["{npc:1494}'s bait"] = "a isca de {npc:1494}",
	-- {npc:1494} Negolash · {quest:619} Enticing Negolash · {area:35} Booty Bay · {item:4595} Junglevine Wine · {npc:2832} Nixxrax Fillamug
	-- plural, as words: Barbecued Buzzard Wings = {item:4457} Barbecued Buzzard Wing
	["{npc:1494} comes only for his food: hand in {quest:619} at Captain Smotts' ruined lifeboat on the shore south-east of {area:35}, with 10 Barbecued Buzzard Wings and 5 {item:4595}, and he comes to the boat. {npc:2832}, the food and drink vendor at the inn, sells the wine. The wings are a cook's dish: if you don't cook, bring them from the Auction House."] = "{npc:1494} vem só pela comida: entregue {quest:619} no barco salva-vidas em ruínas do Capitão Smotts, na costa a sudeste de {area:35}, com 10 Asas de Urubu Grelhadas e 5 {item:4595}, e ele vem ao barco. {npc:2832}, o vendedor de comidas e bebidas da estalagem, vende o vinho. As asas são um prato de cozinheiro: se você não cozinha, traga-as da casa de leilões.",
	-- {item:4457} Barbecued Buzzard Wing
	["{item:4457}: in your bags already if you cook"] = "{item:4457}: já está na sua bolsa, se você cozinha",
	-- {object:2289} Ruined Lifeboat · {npc:1494} Negolash
	["{object:2289}: the food goes in, {npc:1494} comes"] = "{object:2289}: a comida vai nela, {npc:1494} vem",

	-- Step 51: Facing Negolash
	-- {npc:1494} Negolash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:1494} (level 52 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "São monstros elite: vale a pena formar grupo, procure gente para ir junto. {npc:1494} (elite nível 52) pede um grupo de 2. Se estiver sozinho, pule: a rota faz você recuperar a XP matando monstros.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["\"Sea Wolf\" MacKinley, if the Stranglethorn guide didn't give it"] = "MacKinley “Lobo do Mar”, se o guia de Selva do Espinhaço não a deu",
	-- ["Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep. Keep clear of the Helboars further south: they are level 52."] = "Javalis Jubacinza e Basiliscos Itarrubra dividem as encostas a sudoeste da fortaleza. Fique longe dos Javiltuscos mais ao sul: são nível 52.",
	-- ["Back to {area:144}"] = "De volta a {area:144}",
	-- ["Back to {area:38}"] = "De volta a {area:38}",
	-- ["Boars and basilisks"] = "Javalis e basiliscos",
	-- ["Boat to {area:17203}"] = "Barco para {area:17203}",
	-- ["Fly from {area:144} to {area:150}, take the boat to {area:442} and fly to {area:702}."] = "Voe de {area:144} para {area:150}, pegue o barco para {area:442} e voe para {area:702}.",
	-- ["Fly from {area:348} to {area:42}."] = "Voe de {area:348} para {area:42}.",
	-- ["Fly to {area:144}"] = "Voe para {area:144}",
	-- ["Fly to {area:150}"] = "Voe para {area:150}",
	-- ["Fly to {area:42}"] = "Voar para {area:42}",
	-- ["Fly to {area:442}"] = "Voe para {area:442}",
	-- ["Fly to {area:69}"] = "Voe para {area:69}",
	-- ["Hearth to {area:144}. The {zone:1427} guide starts at {area:1446}: from here, ride south into the {zone:1418}, west past the Horde town of {area:340} and up the trail into the gorge."] = "Use a Pedra de Regresso para {area:144}. O guia de {zone:1427} começa em {area:1446}: daqui, cavalgue para o sul até {zone:1418}, para o oeste passando pela cidade da Horda, {area:340}, e suba a trilha até a garganta.",
	-- ["Hearth to {area:348}."] = "Use a Pedra de Regresso para {area:348}.",
	-- ["Hearthstone on cooldown? Ride back north-west."] = "Pedra de Regresso em recarga? Cavalgue de volta para o noroeste.",
	-- ["Into {area:3}"] = "Rumo a {area:3}",
	-- ["On the way back to {area:348}: the lost gryphon eggs lie in the hills just east of the aviary."] = "No caminho de volta para {area:348}: os ovos de grifo perdidos ficam nas colinas logo a leste do aviário.",
	-- ["Portal to {area:141}"] = "Portal para {area:141}",
	-- ["Portal to {zone:1438}"] = "Portal para {zone:1438}",
	-- ["Ride back east to {area:1438} and fly to {area:144}."] = "Cavalgue de volta para o leste até {area:1438} e voe para {area:144}.",
	-- ["Ride back north to Ironband's camp."] = "Cavalgue de volta para o norte até o acampamento de Bandaferro.",
	-- ["Ride back west along the loch to {area:144}."] = "Volte para oeste pelo lago até {area:144}.",
	-- ["Ride east along the south shore of the loch to Ironband's camp."] = "Cavalgue para o leste pela margem sul do lago até o acampamento de Bandaferro.",
	-- ["Ride east through {zone:1430} into the {zone:1435} and south down the road into the {zone:1419}. The bloodmages' camp is the first stop beside the road."] = "Cavalgue para o leste por {zone:1430} até {zone:1435} e desça a estrada para o sul até {zone:1419}. O acampamento dos Magos Sangrentos é a primeira parada à beira da estrada.",
	-- ["Ride north to {area:351} in the middle of the {zone:1425}. Green Sludges and Jade Oozes crawl all around it."] = "Cavalgue para o norte até {area:351}, no meio das {zone:1425}. Lodos Verdes e Gosmas Jade rastejam por toda a volta.",
	-- ["Ride on east along the road to the keep first: the {item:6091} expires an hour after {area:42}, and the bloodmages' beasts take longer than that."] = "Siga primeiro pela estrada para o leste até a fortaleza: o {item:6091} expira uma hora depois de {area:42}, e as feras dos Magos Sangrentos levam mais tempo que isso.",
	-- ["Ride on east along the road to the keep first: the {item:6091} expires an hour after {area:42}."] = "Siga primeiro pela estrada para o leste até a fortaleza: o {item:6091} expira uma hora depois de {area:42}.",
	-- ["Ride south through the pass into the {area:3}' northern edge: the Stonevault troggs dig outside {area:1517} there. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "Cavalgue para o sul pelo desfiladeiro até a borda norte de {area:3}: os Troggs da Abóbada de Pedra escavam ali, fora de {area:1517}. As urnas entalhadas e os aglomerados de cogumelos magenta ficam nas cavernas e túneis deles, fora da masmorra.",
	-- ["Ride south-east to the {area:355}, the stepped Vilebranch temple in the south of the {zone:1425}, and climb to the top. Qiaga and {npc:8636} (elite, 50) stand up there: touch the top and come straight back down."] = "Cavalgue para o sudeste até {area:355}, o templo escalonado Ramatorpe no sul das {zone:1425}, e suba até o topo. Qiaga e {npc:8636} (elite, 50) ficam lá em cima: toque o topo e desça logo.",
	-- ["Ride south-east to the {area:355}, the stepped Vilebranch temple in the south of the {zone:1425}, and climb to the top. Qiaga and {npc:8636} (elite, 50) stand up there: touch the top and come straight back down.\nCareful: Elite trolls guard the top platform, including {npc:7996} and {npc:8636}, along with several Vilebranch Soothsayers. The soothsayers cast spells and are linked to the rest of the group."] = "Cavalgue para sudeste até {area:355}, o templo em degraus dos Ramatorpe no sul de {zone:1425}, e suba até o topo. Qiaga e {npc:8636} (elite, 50) ficam lá em cima: encoste no topo e desça na hora.\nCuidado: trolls elite guardam a plataforma do topo, entre eles {npc:7996} e {npc:8636}, junto com vários Adivinhos Ramatorpe. Os adivinhos lançam feitiços e estão ligados ao resto do grupo.",
	-- ["Ride west: Starving Snickerfangs roam the dry hills just south of the bloodmages' camp; Scorpok Stingers (level 50) scuttle across the middle of the north. {npc:5982} vultures circle over all of it. Pull one at a time."] = "Cavalgue para o oeste: Rasgarrindos Famintas vagam pelas colinas secas logo ao sul do acampamento dos Magos Sangrentos; Aguilhantes Escorpódes (nível 50) correm pelo meio do norte. Abutres {npc:5982} circulam sobre tudo. Puxe um de cada vez.",
	-- ["Ride west: Starving Snickerfangs roam the dry hills just south of the bloodmages' camp; Scorpok Stingers (level 50) scuttle across the middle of the north. {npc:5982} vultures circle over all of it. Pull one at a time.\nAshmane Boars and Redstone Basilisks share the slopes south-west of the keep. Keep clear of the Helboars further south: they are level 52.\nCareful: Scorpok Stingers use {spell:5416}; {npc:8301} adds Knockdown.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else."] = "Cavalgue para oeste: as Rasgarrindos Famintas andam pelas colinas secas logo ao sul do acampamento dos magos sangrentos; os Aguilhantes Escorpóde (nível 50) correm pelo meio do norte. Abutres {npc:5982} rondam por cima de tudo. Puxe um de cada vez.\nJavalis Jubacinza e Basiliscos Itarrubra dividem as encostas a sudoeste da fortaleza. Passe longe dos Javiltuscos mais ao sul: são nível 52.\nCuidado: os Aguilhantes Escorpóde usam {spell:5416}; {npc:8301} ainda derruba você.\nCuidado: dois elites vagam por aqui: {npc:221740} (50) no meio da zona, por volta de 44,34, e {npc:247015} (55) na serra, por volta de 39,32. Quando vir um deles, cace em outro lugar.",
	-- ["Scorpoks and snickerfangs"] = "Escorpódes e rasgarrindos",
	-- ["Step through the portal into {zone:1457}. The Temple of the Moon is in the south of the city."] = "Atravesse o portal para {zone:1457}. O Templo da Lua fica no sul da cidade.",
	-- ["Temple of the Moon"] = "Templo da Lua",
	-- ["The Vilebranch Soothsayers (46-47) walk the ground around the foot of the {area:355}: their totems are for Maret Firetend, and more Vilebranch Totems lie on the ground among them: pick those up too. Careful: {npc:7996} and {npc:8636} (50, elites) stand on the altar's south-east side: take the Soothsayers on its west side, away from them, and stay off the altar."] = "Os Adivinhos Ramatorpe (46-47) andam pelo terreno ao redor da base do {area:355}: os totens deles são para Maret Firetend, e mais Totens Ramatorpe jazem no chão entre eles: pegue-os também. Cuidado: {npc:7996} e {npc:8636} (50, elites) ficam no lado sudeste do altar: enfrente os Adivinhos no lado oeste, longe deles, e fique fora do altar.",
	-- ["The Vilebranch Soothsayers (46-47) walk the ground around the foot of the {area:355}: their totems are for Maret Firetend. Careful: {npc:7996} and {npc:8636} (50, elites) stand on the altar's south-east side: take the Soothsayers on its west side, away from them, and stay off the altar."] = "Os Adivinhos Ramatorpe (46-47) andam pelo terreno ao redor da base do {area:355}: os totens deles são para Maret Firetend. Cuidado: {npc:7996} e {npc:8636} (50, elites) ficam no lado sudeste do altar: enfrente os Adivinhos no lado oeste, longe delas, e fique fora do altar.",
	-- ["The bloodmages"] = "Os Magos Sangrentos",
	-- ["The bloodmages' camp is the first stop beside the road into the {zone:1419}, north-west of {area:1438}."] = "O acampamento dos magos sangrentos é a primeira parada ao lado da estrada que entra em {zone:1419}, a noroeste de {area:1438}.",
	-- ["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "A segunda etapa dos Magos Sangrentos paga pelas mesmas partes com um item de bônus e sem experiência: pule.",
	-- ["The charts and orders lie in the pirate camp on the {area:43}, just south of {area:35}; its Swashbucklers walk the shore. The Warlocks and Swashbucklers (41-43) are under you now."] = "As cartas náuticas e as ordens ficam no acampamento pirata em {area:43}, logo ao sul de {area:35}; os Espadachins dele andam pela costa. Os Bruxos e Espadachins (41-43) agora estão abaixo do seu nível.",
	-- ["The druid trainers stand in the Enclave; {zone:1455} has none"] = "Os instrutores de druida ficam no Enclave; {zone:1455} não tem nenhum",
	-- ["The three Bloodsail ships lie at anchor off the coast just south of {area:35}: {npc:2550} (45) and {npc:2548} (46) on the nearer decks, {npc:2546} (48) on the flagship, each with a crew of 42-45 pirates. Swim out, clear each deck from the edge and pull one at a time."] = "Os três navios da Vela Sangrenta estão ancorados ao largo da costa, logo ao sul de {area:35}: {npc:2550} (45) e {npc:2548} (46) nos conveses mais próximos, {npc:2546} (48) na nau capitânia, cada um com uma tripulação de 42-45 piratas. Nade até lá, limpe cada convés a partir da borda e puxe um de cada vez.",
	-- ["The {area:1517} dig"] = "A escavação de {area:1517}",
	-- ["for {quest:2990} at {area:1438}, later"] = "para {quest:2990} em {area:1438}, depois",
	-- ["the book on her table"] = "o livro na mesa dela",
	-- ["the soil comes from {zone:1449}, later"] = "o solo vem de {zone:1449}, depois",
	-- ["{area:1438} flight master"] = "Mestre de voo de {area:1438}",
	-- ["{area:144} flight master"] = "Mestre de voo de {area:144}",
	-- ["{area:2418} flight master"] = "Mestre de voo de {area:2418}",
	-- ["{area:702} flight master"] = "Mestre de voo de {area:702}",
	-- ["{item:8047}; below ground"] = "{item:8047}; no subterrâneo",
	-- ["{npc:1470}, below ground"] = "{npc:1470}, no subterrâneo",
	-- ["{npc:2487}, top floor, if the Stranglethorn guide didn't give it"] = "{npc:2487}, último andar, se o guia de Selva do Espinhaço não a deu",
	-- ["{npc:2494}, if the Stranglethorn guide didn't give it"] = "{npc:2494}, se o guia de Selva do Espinhaço não a deu",
	-- ["{npc:2498}, inside, if the Stranglethorn guide didn't give it"] = "{npc:2498}, lá dentro, se o guia de Selva do Espinhaço não a deu",
	-- ["{npc:2535} and {npc:2536}"] = "{npc:2535} e {npc:2536}",
	-- ["{npc:3516}, at the top of the tree"] = "{npc:3516}, no alto da árvore",
	-- ["{npc:5385}, upstairs"] = "{npc:5385}, no andar de cima",
	-- ["{npc:7505}: keep the five, their beasts (48-53) wait for the level-52 {zone:1419} stop"] = "{npc:7505}: mantenha as cinco; as feras delas (48-53) ficam para a parada em {zone:1419} no nível 52",
	-- ["{npc:7740}, beside her"] = "{npc:7740}, ao lado dela",
	-- ["{npc:7744}: the last guide binds here, so this usually ticks at once"] = "{npc:7744}: o guia anterior vincula você aqui, então isto costuma ser marcado na hora",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} fica no andar de cima, acima de {npc:7916}: suba por dentro, a seta não diferencia os andares.",
	-- ["{npc:7907}'s next errand goes to {zone:1446}: skip it."] = "A próxima tarefa de {npc:7907} vai para {zone:1446}: pule.",
	-- ["{npc:7916}'s Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam: pick them up as you ride between the altar and {area:351}."] = "As Penas de Coruscante de {npc:7916} ficam no chão por {zone:1425}, ao sul e a leste de {area:348}, onde as ferujas vagam: pegue-as enquanto cavalga entre o altar e {area:351}.",
	-- ["{npc:7916}: keep it, the feathers come at the end of the {zone:1428} guide"] = "{npc:7916}: guarde-a; as penas vêm no fim do guia de {zone:1428}",
	-- ["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "A próxima tarefa de {npc:8022}, {item:9471}, é uma missão de {area:978}: pule.",
	-- ["{object:2743}; below ground"] = "{object:2743}; no subterrâneo",
	-- ["{quest:2990}, at the top of the keep"] = "{quest:2990}, no alto da fortaleza",
	-- ["{zone:1419}: kill these as you meet them"] = "{zone:1419}: vá matando estes pelo caminho",
}
