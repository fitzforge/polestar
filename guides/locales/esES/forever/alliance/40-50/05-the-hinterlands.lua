-- Spanish (Spain) (esES): the guide forever/alliance/40-50/05-the-hinterlands (forever/alliance/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync esES`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Spain) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Spain) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Wildhammer Keep
	-- {npc:270054} Tove Redstone · {area:349} Wildhammer Keep · {area:348} Aerie Peak
	["{npc:270054}'s missing diplomatic satchel lies inside {area:349}, right beside {area:348}."] = "",

	-- Step 2: Lost Gryphon Eggs
	-- plural, as words: Lost Gryphon Eggs = {item:279229} Lost Gryphon Egg
	["Lost Gryphon Eggs"] = "Huevos de grifo perdidos",
	["Ride just east of the aviary: the lost gryphon eggs lie in the hills around 16.5,50.0."] = "",

	-- Step 3: Rhapsody Shindigger
	-- {quest:1451} Rhapsody Shindigger
	["Continue east along the road to {quest:1451}'s camp."] = "",
	-- {npc:5634} Rhapsody Shindigger
	["Skip {npc:5634}'s Kalimdor Kocktail (it sends you back across Kalimdor)."] = "",

	-- Step 4: Witherbark villages
	["Witherbark villages"] = "Poblados Secacorteza",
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
	["{npc:7884}, inside"] = "{npc:7884}, dentro",
	-- {npc:5636} Gryphon Master Talonaxe
	["{npc:5636}, inside"] = "{npc:5636}, dentro",

	-- Step 7: Sprinkle's Secret Ingredient
	-- {area:355} Altar of Zul · {item:8526} Violet Tragan
	["On the ride south-east toward the {area:355}, dive into the lake at 40.5,59.8 and pick the {item:8526} from the bottom."] = "",
	-- {item:8526} Violet Tragan
	["{item:8526}, underwater"] = "",

	-- Step 8: Vilebranch Soothsayers
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer
	["Vilebranch Soothsayers"] = "Veritas Vilrama",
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
	["Ride north to {area:351} in the middle of the {zone:1425}. Green Sludges and Jade Oozes crawl all around it.\nCareful: Panthers move around the area in stealth."] = "Cabalga hacia el norte hasta {area:351}, en el centro de {zone:1425}. Barrosos verdes y mocos de jade se arrastran por todo el lugar.\nCuidado: hay panteras que se mueven por la zona en sigilo.",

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
	["Wildkin feathers"] = "Plumas de lechúcico",
	-- {npc:7916} Erelas Ambersky · {zone:1425} The Hinterlands · {area:348} Aerie Peak
	-- plural, as words: Wildkin Feathers = {item:10819} Wildkin Feather
	["{npc:7916}'s Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam: finish picking them up on the ride back west to {area:348}."] = "",

	-- Step 15: Aerie Peak
	["Inside"] = "Dentro",
	-- {npc:270263} Farseer Maret Firetend
	["{npc:270263}, just east of the aviary"] = "{npc:270263}, justo al este del aviario",
	-- {quest:2990} Thadius Grimshade · {area:1438} Nethergarde Keep · {zone:1428} Burning Steppes
	["for {quest:2990} at {area:1438}: the {zone:1428} guide hands it in"] = "",

	-- Step 16: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "Vuela a {area:1537}",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "Maestro de vuelo de {area:348}",

	-- Step 17: Class trainer
	["Class trainer"] = "Instructor de clase",

	-- Step 18: Ironforge inn
	-- {area:1537} Ironforge
	["{area:1537} inn"] = "Posada de {area:1537}",
	-- {object:26486} Stonefire Tavern (no name in this language: may be words) · {zone:1427} Searing Gorge · {area:144} Thelsamar
	["Set your hearth at the {object:26486}: the {zone:1427} guide starts with the hearth back here and the gryphon to {area:144}."] = "",

	-- Step 19: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "Tranvía a {zone:1453}",

	-- Step 20: Stormwind Old Town
	-- {object:2100} Old Town
	["Stormwind {object:2100}"] = "",
	-- {object:2100} Old Town · {npc:332} Master Mathias Shaw
	["Stop by SI:7 in {object:2100} on the way to the flight master: {npc:332} has a quick errand waiting in Theramore, where the Un'Goro guide lands."] = "",

	-- Step 21: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "Vuela a {area:35}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Maestro de vuelo de {zone:1453}",

	-- Step 22: Booty Bay
	["\"Sea Wolf\" MacKinley, on the top floor"] = "MacKinley «Lobo de Mar», en el piso superior",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, top floor"] = "{npc:2487}, último piso",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, dentro",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, inside the inn"] = "",

	-- Step 23: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "Misión de grupo: {quest:348} termina con {npc:1449} en el Valle del Velo de Bruma. Dale diez colmillos de gorila y llama a tres oleadas de gorilas (41-42), una tras otra, y luego a {npc:1514} (44). En las grabaciones de los jugadores, 12 de las 27 personas que la empezaron murieron allí. Acéptala si vas con un amigo o dos.",
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, beside the inn"] = "{npc:2486}, junto a la posada",

	-- Step 24: Krazek
	-- {npc:773} Krazek · {object:56910} Salty Sailor Tavern · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway · {zone:1446} Tanaris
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
	["{area:43}: kill these as you meet them"] = "{area:43}: mátalos según te los encuentres",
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
	["The Bloodsail captains"] = "Los capitanes Velasangre",
	-- {area:35} Booty Bay · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon · {quest:624} Cortello's Riddle
	["The three Bloodsail ships lie at anchor off the coast just south of {area:35}: {npc:2550} (45) and {npc:2548} (46) on the nearer decks, {npc:2546} (48) on the flagship, each with a crew of 42-45 pirates. Swim out, clear each deck from the edge and pull one at a time; check the lower decks for {quest:624} (optional: one shared scroll across the three ships, skip it if already taken)."] = "",
	-- {quest:624} Cortello's Riddle
	["{quest:624}, shared scroll on a lower deck of one of the three ships (optional)"] = "",

	-- Step 35: Bloodsail Trunk
	["Bloodsail Trunk"] = "",
	-- {area:35} Booty Bay
	["Just outside {area:35}'s tunnel along the cliff path, check the Bloodsail Trunk before heading up the coast to the naga."] = "",

	-- Step 36: Naga Explorers
	-- plural, as words: Naga Explorers = {npc:1907} Naga Explorer
	["Naga Explorers"] = "Expedicionarios Naga",
	["Leave town by the tunnel and ride north along the coast past the Bloodsail camp: the naga comb the beaches beyond it and drop the reeds."] = "Sal del pueblo por el túnel y cabalga hacia el norte por la costa pasando el campamento Velasangre: los nagas recorren las playas más allá y sueltan los juncos.",

	-- Step 37: Zanzil's village
	["Zanzil's village"] = "El poblado de Zanzil",
	-- {npc:2537} Chucky "Ten Thumbs"
	["Ride on north along the coast to Zanzil's village. Every Zanzil follower can drop the mixture; {npc:2537} walks the south of the camp."] = "Sigue hacia el norte por la costa hasta el poblado de Zanzil. Cualquier seguidor de Zanzil puede soltar la mezcla; {npc:2537} recorre el sur del campamento.",

	-- Step 38: Maury "Club Foot" Wilkins and Jon-Jon
	-- {npc:2535} Maury "Club Foot" Wilkins
	-- was: ["{npc:2535} and {npc:2536}"] = "{npc:2535} y {npc:2536}"
	["{npc:2535} and Jon-Jon"] = "",
	-- {npc:2535} Maury "Club Foot" Wilkins · {npc:2536} Jon-Jon the Crow
	["{npc:2535} and {npc:2536} stand together in the hills just north of Zanzil's village."] = "{npc:2535} y {npc:2536} están juntos en las colinas justo al norte del poblado de Zanzil.",
	-- {item:3925} Jon-Jon's Golden Spyglass · {npc:2536} Jon-Jon the Crow
	["{item:3925}, from {npc:2536}"] = "",

	-- Step 39: Gorilla hills
	["Gorilla hills"] = "Colinas de los gorilas",
	-- {area:35} Booty Bay · {npc:1449} Witch Doctor Unbagwa
	-- plural, as words: Gorilla Fangs = {item:2799} Gorilla Fang · Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["Ride back south-east to the Mistvale gorilla hills above {area:35}. {npc:1449} sits among the gorillas: take ten Gorilla Fangs from the Elder Mistvale Gorillas first."] = "Vuelve hacia el sureste a las colinas de gorilas Velo de Bruma, sobre {area:35}. {npc:1449} está entre los gorilas: consigue primero diez Colmillos de gorila de los Gorilas Velo de Bruma ancianos.",

	-- Step 40: Unbagwa's ritual
	["Unbagwa's ritual"] = "El ritual de Unbagwa",
	-- {npc:1514} Mokk the Savage
	["Hand in the fangs and stay: three waves of gorillas come, {npc:1514} last.\nCareful: three waves of gorillas come one after another with little rest between, then {npc:1514}. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy."] = "Entrega los colmillos y quédate: llegan tres oleadas de gorilas y, al final, {npc:1514}.\nCuidado: las tres oleadas de gorilas llegan una tras otra casi sin descanso y luego {npc:1514}. Empieza con la salud y el maná al máximo y quédate cerca de Unbagwa. A algunas clases les cuesta en solitario: con un amigo es fácil.",
	-- {npc:1449} Witch Doctor Unbagwa · {area:1742} Spirit Den
	["{npc:1449}, inside {area:1742}"] = "{npc:1449}, dentro de {area:1742}",

	-- Step 42: Booty Bay
	["Ride back down to town."] = "Vuelve a bajar al pueblo.",
	-- {npc:2616} Privateer Groy
	["for {npc:2616} in Theramore: keep it, the Un'Goro guide lands there"] = "para {npc:2616} en Theramore: guárdalo, la guía de Un'Goro termina allí",
	-- {npc:2498} Crank Fizzlebub · {zone:1441} Thousand Needles
	["{npc:2498}'s next Zanzil errand starts in {zone:1441}: skip it."] = "El siguiente encargo de {npc:2498} sobre Zanzil empieza en {zone:1441}: omítelo.",
	["MacKinley's next task sends you after elite ogres: skip it."] = "La siguiente tarea de MacKinley te manda a por ogros élite: omítela.",

	-- Step 44: Fin Fizracket
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, by the inn"] = "",

	-- Step 46: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Son enemigos de élite: se anima a ir en grupo, busca gente con quien hacerlo. El {quest:8552} necesita un grupo de 2. Sáltatelo si estás solo: la ruta te hace picar la experiencia de vuelta.",

	-- Step 50: Negolash's bait
	-- {npc:1494} Negolash
	["{npc:1494}'s bait"] = "",
	-- {npc:1494} Negolash · {quest:619} Enticing Negolash · {area:35} Booty Bay · {item:4595} Junglevine Wine · {npc:2832} Nixxrax Fillamug
	-- plural, as words: Barbecued Buzzard Wings = {item:4457} Barbecued Buzzard Wing
	["{npc:1494} comes only for his food: hand in {quest:619} at Captain Smotts' ruined lifeboat on the shore south-east of {area:35}, with 10 Barbecued Buzzard Wings and 5 {item:4595}, and he comes to the boat. {npc:2832}, the food and drink vendor at the inn, sells the wine. The wings are a cook's dish: if you don't cook, bring them from the Auction House."] = "",
	-- {item:4457} Barbecued Buzzard Wing
	["{item:4457}: in your bags already if you cook"] = "",
	-- {object:2289} Ruined Lifeboat · {npc:1494} Negolash
	["{object:2289}: the food goes in, {npc:1494} comes"] = "",

	-- Step 51: Facing Negolash
	-- {npc:1494} Negolash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:1494} (level 52 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["\"Sea Wolf\" MacKinley, if the Stranglethorn guide didn't give it"] = "\"Lobo de mar\" MacKinley, si la guía de Tuercespina no te la dio",
	-- ["Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep. Keep clear of the Helboars further south: they are level 52."] = "Jabalíes Cenicrín y Basiliscos Rocarroja comparten las laderas al suroeste del bastión. Evita a los Jabinfernos más al sur: son de nivel 52.",
	-- ["Back to {area:144}"] = "De vuelta a {area:144}",
	-- ["Boars and basilisks"] = "Jabalíes y basiliscos",
	-- ["Fly from {area:144} to {area:150}, take the boat to {area:442} and fly to {area:702}."] = "Vuela de {area:144} a {area:150}, toma el barco a {area:442} y vuela a {area:702}.",
	-- ["Fly from {area:348} to {area:42}."] = "Vuela de {area:348} a {area:42}.",
	-- ["Fly to {area:42}"] = "Vuela a {area:42}",
	-- ["Hearth to {area:144}. The {zone:1427} guide starts at {area:1446}: from here, ride south into the {zone:1418}, west past the Horde town of {area:340} and up the trail into the gorge."] = "Usa la piedra de hogar para ir a {area:144}. La guía de {zone:1427} empieza en {area:1446}: desde aquí, cabalga hacia el sur hasta {zone:1418}, al oeste más allá del pueblo de la Horda de {area:340}, y sube por el sendero hasta la garganta.",
	-- ["Hearth to {area:348}."] = "Usa la piedra de hogar para ir a {area:348}.",
	-- ["Hearthstone on cooldown? Ride back north-west."] = "¿Piedra de hogar en reutilización? Vuelve cabalgando al noroeste.",
	-- ["On the way back to {area:348}: the lost gryphon eggs lie in the hills just east of the aviary."] = "De vuelta a {area:348}: los huevos de grifo perdidos están en las colinas justo al este del aviario.",
	-- ["Portal to {zone:1438}"] = "Portal a {zone:1438}",
	-- ["Ride back east to {area:1438} and fly to {area:144}."] = "Vuelve al este hasta {area:1438} y vuela a {area:144}.",
	-- ["Ride back north to Ironband's camp."] = "Vuelve al norte hasta la Excavación de Vetaferro.",
	-- ["Ride east along the south shore of the loch to Ironband's camp."] = "Cabalga hacia el este por la orilla sur del lago hasta la Excavación de Vetaferro.",
	-- ["Ride east through {zone:1430} into the {zone:1435} and south down the road into the {zone:1419}. The bloodmages' camp is the first stop beside the road."] = "Cabalga hacia el este por {zone:1430} hasta {zone:1435} y baja por el camino hacia el sur hasta {zone:1419}. El campamento de los magos de sangre es la primera parada junto al camino.",
	-- ["Ride north to {area:351} in the middle of the {zone:1425}. Green Sludges and {item:1529} Oozes crawl all around it."] = "Cabalga hacia el norte hasta {area:351}, en el centro de {zone:1425}. Barrosos verdes y Mocos de {item:1529} se arrastran por todo el lugar.",
	-- ["Ride on east along the road to the keep first: the {item:6091} expires an hour after {area:42}, and the bloodmages' beasts take longer than that."] = "Sigue primero por el camino hacia el este hasta el bastión: la {item:6091} caduca una hora después de {area:42}, y las bestias de los magos de sangre llevan más tiempo.",
	-- ["Ride on east along the road to the keep first: the {item:6091} expires an hour after {area:42}."] = "Sigue primero por el camino hacia el este hasta el bastión: el {item:6091} caduca una hora después de {area:42}.",
	-- ["Ride south through the pass into the {area:3}' northern edge: the Stonevault troggs dig outside {area:1517} there. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "Cabalga hacia el sur por el paso hasta el borde norte de {area:3}: allí los troggs Grutacanto excavan fuera de {area:1517}. Las urnas talladas y los grupos de champiñones magenta están en sus cuevas y túneles, fuera de la propia mazmorra.",
	-- ["Ride south-east to the {area:355}, the stepped Vilebranch temple in the south of the {zone:1425}, and climb to the top. Qiaga and {npc:8636} (elite, 50) stand up there: touch the top and come straight back down.\nCareful: Elite trolls guard the top platform, including {npc:7996} and {npc:8636}, along with several Vilebranch Soothsayers. The soothsayers cast spells and are linked to the rest of the group."] = "Cabalga hacia el sureste hasta {area:355}, el templo escalonado Vilrama del sur de {zone:1425}, y sube hasta arriba. Qiaga y {npc:8636} (élite, 50) están allí: toca la cima y baja enseguida.\nCuidado: trols élite guardan la plataforma superior, entre ellos {npc:7996} y {npc:8636}, junto con varios Adivinos Vilrama. Los adivinos lanzan hechizos y están vinculados al resto del grupo.",
	-- ["Ride west: Starving Snickerfangs roam the dry hills just south of the bloodmages' camp; Scorpok Stingers (level 50) scuttle across the middle of the north. {npc:5982} vultures circle over all of it. Pull one at a time."] = "Cabalga hacia el oeste: las Hienas risitas hambrientas deambulan por las colinas secas justo al sur del campamento de los magos de sangre; los Aguijoneros Scorpok (nivel 50) corretean por el centro del norte. Los buitres {npc:5982} vuelan en círculos sobre todo ello. Atráelos de uno en uno.",
	-- ["Scorpoks and snickerfangs"] = "Scorpoks e hienas risitas",
	-- ["Step through the portal into {zone:1457}. The Temple of the Moon is in the south of the city."] = "Cruza el portal hasta {zone:1457}. El Templo de la Luna está en el sur de la ciudad.",
	-- ["Temple of the Moon"] = "Templo de la Luna",
	-- ["The Vilebranch Soothsayers (46-47) walk the ground around the foot of the {area:355}: their totems are for Maret Firetend. Careful: {npc:7996} and {npc:8636} (50, elites) stand on the altar's south-east side: take the Soothsayers on its west side, away from them, and stay off the altar."] = "Los Veritas Vilrama (46-47) recorren el terreno al pie de {area:355}: sus tótems son para Maret Firetend. Cuidado: {npc:7996} y {npc:8636} (50, élites) están en el lado sureste del altar: ataca a los Veritas por el lado oeste, lejos de ellos, y no subas al altar.",
	-- ["The bloodmages"] = "Los magos de sangre",
	-- ["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "La segunda ronda de los magos de sangre paga las mismas partes con un objeto de mejora y sin experiencia: omítela.",
	-- ["The charts and orders lie in the pirate camp on the {area:43}, just south of {area:35}; its Swashbucklers walk the shore. The Warlocks and Swashbucklers (41-43) are under you now."] = "Las cartas y las órdenes están en el campamento pirata de {area:43}, justo al sur de {area:35}; sus Bucaneros recorren la costa. Los Brujos y Bucaneros (41-43) ya son de nivel inferior al tuyo.",
	-- ["The druid trainers stand in the Enclave; {zone:1455} has none"] = "Los instructores de druidas están en el Enclave; {zone:1455} no tiene",
	-- ["The {area:1517} dig"] = "La excavación de {area:1517}",
	-- ["for {quest:2990} at {area:1438}, later"] = "para {quest:2990} en {area:1438}, más adelante",
	-- ["the book on her table"] = "el libro de su mesa",
	-- ["the soil comes from {zone:1449}, later"] = "la tierra viene de {zone:1449}, más adelante",
	-- ["{area:1438} flight master"] = "Maestro de vuelo de {area:1438}",
	-- ["{area:144} flight master"] = "Maestro de vuelo de {area:144}",
	-- ["{npc:2487}, top floor, if the Stranglethorn guide didn't give it"] = "{npc:2487}, último piso, si la guía de Tuercespina no te la dio",
	-- ["{npc:2494}, if the Stranglethorn guide didn't give it"] = "{npc:2494}, si la guía de Tuercespina no te la dio",
	-- ["{npc:2498}, inside, if the Stranglethorn guide didn't give it"] = "{npc:2498}, dentro, si la guía de Tuercespina no te la dio",
	-- ["{npc:2535} and {npc:2536}"] = "{npc:2535} y {npc:2536}",
	-- ["{npc:3516}, at the top of the tree"] = "{npc:3516}, en lo alto del árbol",
	-- ["{npc:5385}, upstairs"] = "{npc:5385}, en el piso de arriba",
	-- ["{npc:7505}: keep the five, their beasts (48-53) wait for the level-52 {zone:1419} stop"] = "{npc:7505}: guarda los cinco, sus bestias (48-53) esperan a la parada de nivel 52 en {zone:1419}",
	-- ["{npc:7740}, beside her"] = "{npc:7740}, a su lado",
	-- ["{npc:7744}: the last guide binds here, so this usually ticks at once"] = "{npc:7744}: la guía anterior te vincula aquí, así que esto suele marcarse al instante",
	-- ["{npc:7907}'s next errand goes to {zone:1446}: skip it."] = "El siguiente encargo de {npc:7907} va a {zone:1446}: omítelo.",
	-- ["{npc:7916}'s Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam: pick them up as you ride between the altar and {area:351}."] = "Las Plumas de lechúcico de {npc:7916} están en el suelo por todo {zone:1425}, al sur y al este de {area:348}, donde rondan los lechúcicos: recógelas mientras cabalgas entre el altar y {area:351}.",
	-- ["{npc:7916}: keep it, the feathers come at the end of the {zone:1428} guide"] = "{npc:7916}: guárdala, las plumas llegan al final de la guía de {zone:1428}",
	-- ["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "La siguiente tarea de {npc:8022}, {item:9471}, es una misión de {area:978}: omítela.",
	-- ["{quest:2990}, at the top of the keep"] = "{quest:2990}, en lo alto del bastión",
}
