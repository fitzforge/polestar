-- Spanish (Spain) (esES): the guide forever/reputation/thunder-bluff (forever/reputation/thunder-bluff.guide).
-- Written by `forge i18n guides sync esES`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Spain) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Spain) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Thunder Bluff Reputation"] = "Reputación: Cima del Trueno",
	-- {zone:1412} Mulgore · {zone:1452} Winterspring · {item:11040} Morrowgrain · {item:14047} Runecloth
	["{zone:1412} quests while you level, {zone:1452} quests and {item:11040} from 55, then {item:14047} to Exalted."] = "Misiones de {zone:1412} mientras subes de nivel, misiones de {zone:1452} y {item:11040} desde el 55, y luego {item:14047} hasta Exaltado.",
	-- {faction:81} Thunder Bluff
	["Exalted with {faction:81}"] = "Exaltado con {faction:81}",

	-- Step 1: Thunder Bluff: how it works
	-- {faction:81} Thunder Bluff
	["{faction:81}: how it works"] = "{faction:81}: cómo funciona",
	-- {faction:81} Thunder Bluff · {item:11040} Morrowgrain · {npc:14728} Rumstag Proudstrider · {quest:7825} Additional Runecloth · {item:14047} Runecloth · {zone:1454} Orgrimmar · {zone:1458} Undercity · {zone:1412} Mulgore · {area:378} Camp Taurajo · {zone:1441} Thousand Needles
	["{faction:81} reputation comes from quests, {item:11040} and cloth. {npc:14728}, the cloth quartermaster, stands on the central rise among the leatherworkers' and tailors' tents. He takes four one-time donations of 60 cloth (150 each) and then {quest:7825}, 20 {item:14047} for 50, as often as you like. Every point you earn with {faction:81} also gives a quarter as much to {zone:1454}, the {zone:1458} and the Darkspear Trolls. While you level, do {faction:81}'s quests within 5 levels of them: {zone:1412} at 1 to 12, {area:378} and the Crossroads at 13 to 22, {zone:1441} at 25 to 30. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored Thunder Bluff's merchants sell to you for 10% less (the Classic rule), the kodo vendor included; at Exalted other races can buy the kodos: 20 gold for a level 40 kodo, 200 gold for a great kodo at level 60, once you have mount training. {faction:81} has no tabard or other reward."] = "La reputación con {faction:81} viene de misiones, {item:11040} y paño. {npc:14728}, el intendente de paño, está en la elevación central entre las tiendas de los peleteros y los sastres. Acepta cuatro donaciones únicas de 60 de paño (150 cada una) y luego {quest:7825}, 20 {item:14047} por 50, cuantas veces quieras. Cada punto que ganas con {faction:81} también da un cuarto a {zone:1454}, a {zone:1458} y a los Trols Lanza Negra. Mientras subes de nivel, haz las misiones de {faction:81} cuando estén a menos de 5 niveles de ti: {zone:1412}, de 1 a 12; {area:378} y el Cruce, de 13 a 22; {zone:1441}, de 25 a 30. La ventaja de Legado Diplomático suma hasta un 10%. Recompensas: en Honorable, los mercaderes de Cima del Trueno te venden un 10% más barato (la regla de Classic), incluido el vendedor de kodos; en Exaltado, otras razas pueden comprar los kodos: 20 de oro por un kodo de nivel 40, 200 de oro por un gran kodo a nivel 60, una vez que tengas el entrenamiento de equitación. {faction:81} no tiene tabardo ni otra recompensa.",
	["his donations are handed in from his window and never enter the log"] = "sus donaciones se entregan desde su ventana y nunca entran en el registro",

	-- Step 2: Camp Narache (optional hub)
	-- {area:221} Camp Narache
	["{area:221} (optional hub)"] = "{area:221} (centro opcional)",
	-- {area:221} Camp Narache · {zone:1412} Mulgore · {faction:81} Thunder Bluff · {npc:2980} Grull Hawkwind · {npc:2981} Chief Hawkwind · {npc:3209} Brave Windfeather
	["Forever pays these old quests in full at any level. {area:221}, at the south end of {zone:1412}: about 1,100 {faction:81} reputation in 25 minutes. Starting-zone quests give the other cities no share. {npc:2980} and {npc:2981} stand in the camp, {npc:3209} at its edge."] = "Forever paga estas misiones viejas completas a cualquier nivel. {area:221}, en el extremo sur de {zone:1412}: unos 1.100 de reputación con {faction:81} en 25 minutos. Las misiones de la zona inicial no dan parte a las otras ciudades. {npc:2980} y {npc:2981} están en el campamento, {npc:3209} en su borde.",

	-- Step 3: Greatmother Hawkwind and the plains
	-- {npc:2991} Greatmother Hawkwind
	["{npc:2991} and the plains"] = "{npc:2991} y las llanuras",
	-- {npc:2991} Greatmother Hawkwind
	["{npc:2991}'s tent is south-east of the camp; the water pitcher stands at the well beside it. Plainstriders graze all around."] = "La tienda de {npc:2991} está al sureste del campamento; la jarra de agua está en el pozo a su lado. Los zancudos pastan por todas partes.",

	-- Step 4: Camp Narache: hand in
	-- {area:221} Camp Narache
	["{area:221}: hand in"] = "{area:221}: entregas",

	-- Step 5: Seer Graytongue and the cougars
	-- {npc:2982} Seer Graytongue
	["{npc:2982} and the cougars"] = "{npc:2982} y los pumas",
	-- {npc:2982} Seer Graytongue
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:2982} sits on the hill south of the camp; the Mountain Cougars live in those hills."] = "{npc:2982} está sentado en la colina al sur del campamento; los pumas de montaña viven en esas colinas.",

	-- Step 6: Camp Narache: the Battleboars
	-- {area:221} Camp Narache
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["{area:221}: the Battleboars"] = "{area:221}: los jabaguerreros",

	-- Step 7: Brambleblade Ravine
	-- {quest:780} The Battleboars · {npc:8554} Chief Sharptusk Thornmantle · {area:358} Brambleblade Ravine · {item:4851} Dirt-stained Map · {quest:781} Attack on Camp Narache
	["{quest:780} graze east of the camp; the Bristleback quilboar and {npc:8554} hold {area:358} beyond them. A {item:4851} lies in the ravine: reading it starts {quest:781}."] = "{quest:780} pastan al este del campamento; los jabaespines Erizapúas y {npc:8554} ocupan {area:358}, más allá. Un {item:4851} está en el barranco: leerlo inicia {quest:781}.",

	-- Step 8: Camp Narache: last hand-in
	-- {area:221} Camp Narache
	["{area:221}: last hand-in"] = "{area:221}: última entrega",
	-- {quest:763} Rites of the Earthmother · {npc:2993} Baine Bloodhoof
	["{quest:763}, +75: to {npc:2993}"] = "{quest:763}, +75: para {npc:2993}",

	-- Step 10: Bloodhoof Village (optional hub)
	-- {area:222} Bloodhoof Village
	["{area:222} (optional hub)"] = "{area:222} (centro opcional)",
	-- {area:222} Bloodhoof Village · {zone:1412} Mulgore · {faction:81} Thunder Bluff · {npc:2993} Baine Bloodhoof · {npc:2947} Harken Windtotem · {npc:2985} Ruul Eagletalon · {npc:3222} Brave Wildrunner · {npc:2988} Morin Cloudstalker
	["Forever pays these old quests in full at any level. {area:222} and eastern {zone:1412}: about 1,000 {faction:81} reputation in 45 minutes. {npc:2993} stands in the middle of the village; {npc:2947}, {npc:2985} and {npc:3222} close by; {npc:2988} waits east of the village by the road."] = "Forever paga estas misiones viejas completas a cualquier nivel. {area:222} y el este de {zone:1412}: unos 1.000 de reputación con {faction:81} en 45 minutos. {npc:2993} está en el centro de la aldea; {npc:2947}, {npc:2985} y {npc:3222} cerca; {npc:2988} espera al este de la aldea, junto al camino.",

	-- Step 11: Eastern Mulgore
	-- {zone:1412} Mulgore
	["Eastern {zone:1412}"] = "Este de {zone:1412}",
	-- {quest:99079} Longwalker Malah · {object:2908} Sealed Supply Crate
	["{quest:99079} waits by the eastern border. The {object:2908} of the ravaged caravan lies north-east of the village: open it to start the next quest."] = "{quest:99079} espera junto a la frontera este. La {object:2908} de la caravana destrozada está al noreste de la aldea: ábrela para iniciar la siguiente misión.",
	-- {object:2908} Sealed Supply Crate
	["the {object:2908}"] = "{object:2908}",

	-- Step 12: Bloodhoof Village: hand in
	-- {area:222} Bloodhoof Village
	["{area:222}: hand in"] = "{area:222}: entregas",

	-- Step 13: The mine, the centaurs and the plains
	["The mine, the centaurs and the plains"] = "La mina, los centauros y las llanuras",
	-- {quest:765} Supervisor Fizsprocket · {item:281031} Mulgore Expansion Plans · {quest:98424} Fizsprocket's Notes · {zone:1412} Mulgore
	["Back to the mine for the workers, supervisors and {quest:765} in the back: his {item:281031} start {quest:98424}, and its other pages lie inside the mine. The Galak centaurs and Herak camp east of the village. Swoops fly all over {zone:1412}; the Windfury harpies roost south-east of the village; the Palemane gnolls camp west of it."] = "De vuelta a la mina por los obreros, los supervisores y {quest:765}, al fondo: sus {item:281031} inician {quest:98424}, y sus otras páginas están dentro de la mina. Los centauros Galak y Herak acampan al este de la aldea. Los vencejos vuelan por todo {zone:1412}; las arpías Furia del Viento anidan al sureste de la aldea; los gnolls Crin Pálida acampan al oeste.",
	-- {item:281031} Mulgore Expansion Plans · {quest:765} Supervisor Fizsprocket
	["{item:281031}, from {quest:765}"] = "{item:281031}, de {quest:765}",
	-- {item:281035} Shredder Operation Instructions
	["{item:281035}, inside the mine"] = "{item:281035}, dentro de la mina",

	-- Step 14: Morin Cloudstalker
	-- {quest:98427} Ceasing Operations · {quest:98424} Fizsprocket's Notes
	["{quest:98427}, +150: needs {quest:98424}"] = "{quest:98427}, +150: requiere {quest:98424}",

	-- Step 15: The Venture Co. Mine: the Clearcutter
	-- {area:360} The Venture Co. Mine
	["{area:360}: the Clearcutter"] = "{area:360}: la Taladora",
	-- {npc:272173} Venture Co. Clearclutter · {quest:98427} Ceasing Operations
	-- was: ["The elite shredder Venture Co. Clearcutter works deep inside the mine, beyond where Fizsprocket stood: its key is for {quest:98427}."] = "La trituradora élite Taladora de la Compañía de Ventura trabaja en lo más hondo de la mina, más allá de donde estaba Fizsprocket: su llave es para {quest:98427}."
	["The elite shredder {npc:272173} works deep inside the mine, beyond where Fizsprocket stood: its key is for {quest:98427}."] = "",

	-- Step 16: Bloodhoof Village: last hand-in
	-- {area:222} Bloodhoof Village
	["{area:222}: last hand-in"] = "{area:222}: última entrega",
	-- {quest:99082} The High Chieftain · {npc:3057} Cairne Bloodhoof · {faction:81} Thunder Bluff
	["{quest:99082}, +10: to {npc:3057} in {faction:81}"] = "{quest:99082}, +10: para {npc:3057} en {faction:81}",

	-- Step 18: Gloomrise (optional hub)
	-- {area:17044} Gloomrise
	["{area:17044} (optional hub)"] = "{area:17044} (centro opcional)",
	-- {area:17045} Skywatcher Plateau · {faction:81} Thunder Bluff · {zone:1454} Orgrimmar · {npc:259118} Muln Earthfury · {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem
	["Forever pays these old quests in full at any level. The Earthen Ring camp on the {area:17045}, north-west of {faction:81}: 300 {faction:81} reputation in 20 minutes, plus 100 each for {zone:1454} and the Darkspear Trolls and 450 Earthen Ring. {npc:259118}, {npc:264074} and {npc:264072} stand in the camp."] = "Forever paga estas misiones viejas completas a cualquier nivel. El campamento del Anillo de la Tierra en {area:17045}, al noroeste de {faction:81}: 300 de reputación con {faction:81} en 20 minutos, más 100 con {zone:1454} y con los Trols Lanza Negra, y 450 con el Anillo de la Tierra. {npc:259118}, {npc:264074} y {npc:264072} están en el campamento.",
	-- {npc:259118} Muln Earthfury · {quest:96259} Defending the Dead · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96259}, +100 ({quest:96261} comes once it is handed in)"] = "{npc:259118}: {quest:96259}, +100 ({quest:96261} llega cuando la entregas)",
	-- {npc:264074} Mazu'kon · {quest:96241} Talkin' bout Toxins, Mon
	["{npc:264074}: {quest:96241} (Darkspear +100)"] = "{npc:264074}: {quest:96241} (Lanza Negra +100)",

	-- Step 19: Gloomrise
	-- {area:17044} Gloomrise · {faction:81} Thunder Bluff · {npc:264082} Broodmother Valraxx · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{area:17044} is the tauren burial ground north of {faction:81}. {npc:264082} is at its heart, and her body carries a {item:273658} that starts {quest:96294}."] = "",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}, de {npc:264081}",

	-- Step 20: The Skywatcher camp: hand in
	["The Skywatcher camp: hand in"] = "El campamento de los Vigías del Cielo: entregas",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118} ofrece {quest:96261} solo cuando entregas {quest:96259}.",

	-- Step 21: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise
	["{npc:264082}, at the heart of {area:17044}"] = "{npc:264082}, en el centro de {area:17044}",

	-- Step 23: Rumstag Proudstrider: A Donation of Wool
	-- {npc:14728} Rumstag Proudstrider · {item:14047} Runecloth · {quest:7825} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14728} offers the {item:14047} donation, and {quest:7825} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Desde aquí es paño. Hay que entregar lana, seda y tejido mágico antes de que {npc:14728} ofrezca la donación de {item:14047}, y {quest:7825} necesita la donación de {item:14047}. Compra el paño en la casa de subastas, o cultívalo: lo sueltan los humanoides, la lana del nivel 15 al 25, la seda del 25 al 40, el tejido mágico del 40 al 50, {item:14047} del 50 en adelante. A nivel 60, cultiva enemigos de nivel 52 o más: los de menos son grises.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: los fúrbolgs Piel de Cardo la sueltan más o menos una de cada cuatro muertes",

	-- Step 24: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Seda: el Sindicato en {area:287} y Alterac la suelta más o menos una de cada tres muertes, o cómprala.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: el Sindicato",

	-- Step 25: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Tejido mágico: los sátiros Fuego de Jade del sur de {zone:1448} y los ogros Machacaduna de {zone:1446} lo sueltan más o menos una de cada tres muertes, o cómpralo.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: los sátiros Fuego de Jade",

	-- Step 26: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: los Escarlata en {area:2266}, en {zone:1423}; los ogros Gordok fuera de {area:2577}, en {zone:1444}; y los campamentos Crepusculares de {zone:1451} lo sueltan más o menos una de cada tres muertes. La casa de subastas es más rápida si tienes oro.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: los Escarlata fuera de {area:2266}",

	-- Step 27: Everlook: Storm Shadowhoof
	-- {npc:10303} Storm Shadowhoof · {faction:81} Thunder Bluff · {npc:10806} Ursius · {area:2255} Everlook
	["{npc:10303}'s four quests are level 56 to 60, so they pay in full: 400 {faction:81} reputation. {npc:10806}, an elite bear, walks a loop over the four hills north of {area:2255}: wait on a hilltop for him."] = "Las cuatro misiones de {npc:10303} son de nivel 56 a 60, así que pagan completo: 400 de reputación con {faction:81}. {npc:10806}, un oso élite, da una vuelta por las cuatro colinas al norte de {area:2255}: espéralo en lo alto de una colina.",
	-- {npc:10806} Ursius
	["{npc:10806}, elite"] = "{npc:10806}, élite",

	-- Step 28: Brumeran and Shy-Rotam
	-- {npc:10807} Brumeran · {quest:5056} Shy-Rotam
	["{npc:10807} and {quest:5056}"] = "{npc:10807} y {quest:5056}",
	-- {npc:10807} Brumeran · {area:2255} Everlook · {quest:5056} Shy-Rotam · {item:12733} Sacred Frostsaber Meat · {object:103819} Stone of Shy-Rotam (no name in this language: may be words) · {npc:10306} Trull Failbane · {zone:1454} Orgrimmar · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets · {faction:81} Thunder Bluff
	["{npc:10807}, an elite chimera, spawns south of {area:2255}. For {quest:5056}, kill frostsabers north of {area:2255} until one drops {item:12733} (about one in ten), then use the meat at the {object:103819}, far to the north, and kill the great cat that comes. If you have done {npc:10306}'s Wild Guardians quests (the {zone:1454} guide), the Crazed, Moontouched and Berserk owlbeasts around {area:2255} sometimes drop a {item:12558}: it starts {quest:4882}, 50 {zone:1454} and then 100 {faction:81} reputation in full."] = "{npc:10807}, una quimera élite, aparece al sur de {area:2255}. Para {quest:5056}, mata sables de hielo al norte de {area:2255} hasta que uno suelte {item:12733} (más o menos uno de cada diez), luego usa la carne en {object:103819}, lejos al norte, y mata al gran felino que llega. Si hiciste las misiones de Guardianes salvajes de {npc:10306} (la guía de {zone:1454}), las lechubestias enloquecidas, tocadas por la luna y furiosas alrededor de {area:2255} a veces sueltan un {item:12558}: inicia {quest:4882}, 50 de reputación con {zone:1454} y luego 100 con {faction:81}, completos.",
	-- {npc:10807} Brumeran
	["{npc:10807}, elite"] = "{npc:10807}, élite",
	-- {item:12733} Sacred Frostsaber Meat
	["{item:12733}, from the frostsabers"] = "{item:12733}, de los sables de hielo",
	-- {object:103819} Stone of Shy-Rotam (no name in this language: may be words) · {quest:5056} Shy-Rotam
	["At the {object:103819}: summons {quest:5056}"] = "",

	-- Step 29: Bloodvenom Post: Trull Failbane
	-- {npc:10306} Trull Failbane · {area:1997} Bloodvenom Post · {zone:1452} Winterspring
	["{npc:10306} stands at {area:1997}, through the Timbermaw tunnel south of {zone:1452}."] = "{npc:10306} está en {area:1997}, cruzando el túnel de los Fauces de Madera al sur de {zone:1452}.",
	-- {quest:4882} Guarding Secrets · {npc:5770} Nara Wildmane · {faction:81} Thunder Bluff
	["{quest:4882}, +100: to {npc:5770} in {faction:81}"] = "{quest:4882}, +100: para {npc:5770} en {faction:81}",

	-- Step 31: Thunder Bluff: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770} está en {area:1639}, junto a {npc:5769}.",

	-- Step 32: Morrowgrain (optional)
	-- {item:11040} Morrowgrain
	["{item:11040} (optional)"] = "{item:11040} (opcional)",
	-- {quest:3804} Morrowgrain to Thunder Bluff · {item:11040} Morrowgrain · {item:11020} Evergreen Pouch · {quest:3761} Un'Goro Soil · {npc:6746} Innkeeper Pala · {npc:5769} Arch Druid Hamuul Runetotem · {area:1639} Elder Rise
	["{quest:3804} takes 10 {item:11040} for 50, as often as you like, and pays in full at 60, but it is slow: the {item:11020} grows one casing every 10 minutes and a casing holds about one {item:11040} on average, so each hand-in takes about 90 minutes of waiting, 18 {quest:3761} and 9 seed packets (90 silver). It runs beside whatever else you do: a little over 30 reputation an hour. The chain before it is level 50. {npc:6746} sends you to {npc:5769} on {area:1639}; he wants 20 {quest:3761}."] = "{quest:3804} acepta 10 {item:11040} por 50, cuantas veces quieras, y paga completo a 60, pero es lento: la {item:11020} da una vaina cada 10 minutos y una vaina tiene de media más o menos un {item:11040}, así que cada entrega lleva unos 90 minutos de espera, 18 {quest:3761} y 9 paquetes de semillas (90 de plata). Avanza en paralelo con lo que hagas: poco más de 30 de reputación por hora. La cadena anterior es de nivel 50. {npc:6746} te envía con {npc:5769} en {area:1639}; quiere 20 {quest:3761}.",

	-- Step 33: Un'Goro Crater: Un'Goro Soil
	-- {quest:3761} Un'Goro Soil · {item:11040} Morrowgrain
	["Nearly every beast, plant and silithid in the crater drops {quest:3761}, about one kill in three (the Bloodpetals and the Gorishi wasps about one in two), and the dirt mounds give it too. Take far more than 20: every casing uses 2, about 18 for each {item:11040} hand-in."] = "Casi todas las bestias, plantas y silítidos del cráter sueltan {quest:3761}, más o menos una de cada tres muertes (los Pétalo de Sangre y las avispas Gorishi, más o menos una de cada dos), y los montículos de tierra también la dan. Reúne mucho más de 20: cada vaina usa 2, unas 18 por cada entrega de {item:11040}.",

	-- Step 34: Thunder Bluff: Morrowgrain Research
	-- {npc:9076} Ghede · {item:11020} Evergreen Pouch · {item:11024} Evergreen Herb Casing · {quest:3761} Un'Goro Soil · {item:11040} Morrowgrain
	["{npc:9076} takes the soil. The {item:11020} grows an {item:11024} from a seed packet and 2 {quest:3761} once every 10 minutes, and about one casing in three holds 1 to 5 {item:11040}, the rest common herbs."] = "",
	-- {item:11020} Evergreen Pouch
	["{item:11020}, 1 gold"] = "{item:11020}, 1 de oro",
	-- {item:11022} Packet of Tharlendris Seeds
	["{item:11022}, 10 silver each"] = "{item:11022}, 10 de plata cada uno",

	-- Step 35: Morrowgrain as you go
	-- {item:11040} Morrowgrain
	["{item:11040} as you go"] = "{item:11040} sobre la marcha",
	-- {item:11040} Morrowgrain · {npc:9087} Bashana Runetotem
	["{item:11040}: use the pouch every 10 minutes and open the casings; {npc:9087} takes it"] = "{item:11040}: usa la bolsa cada 10 minutos y abre las vainas; {npc:9087} lo recibe",

	-- Step 36: Bashana Runetotem: Morrowgrain Research
	-- {npc:9087} Bashana Runetotem · {area:1639} Elder Rise · {item:11040} Morrowgrain
	["{npc:9087} stands on {area:1639}. If your 10 {item:11040} are not ready yet, skip this step and go on with the cloth: the cloth steps below list the {item:11040} hand-in too."] = "{npc:9087} está en {area:1639}. Si tus 10 {item:11040} todavía no están listos, sáltate este paso y sigue con el paño: los pasos de paño de abajo también incluyen la entrega de {item:11040}.",

	-- Step 37: Additional Runecloth to Honored
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Honored"] = "{quest:7825} hasta Honorable",
	-- {quest:7825} Additional Runecloth · {item:14047} Runecloth
	["{quest:7825}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (a tauren starts at Friendly 1,000: 100 hand-ins; an Undead at Neutral 500 first needs 50 more to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7825}: 20 {item:14047} por 50 de reputación, cuantas veces quieras. De Amistoso a Honorable hay 6.000: 120 entregas, 2.400 {item:14047}, menos lo que te dieron las misiones (un tauren empieza en Amistoso 1.000: 100 entregas; un no-muerto en Neutral 500 primero necesita 50 más para llegar a Amistoso). Entrega cada 20 que lleves, una tras otra.",
	-- {item:11040} Morrowgrain · {npc:9087} Bashana Runetotem
	["{item:11040}, if you grow it: {npc:9087} takes it"] = "{item:11040}, si lo cultivas: {npc:9087} lo recibe",

	-- Step 38: Additional Runecloth to Revered
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Revered"] = "{quest:7825} hasta Reverenciado",
	-- {item:14047} Runecloth · {item:11040} Morrowgrain · {area:1584} Blackrock Depths · {area:340} Kargath · {npc:9017} Lord Incendius
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}, fewer if you also hand in {item:11040}. {area:1584} pays too: Disharmony of Flame and Disharmony of Fire from Thunderheart at {area:340} ({npc:9017}, 150 in full)."] = "De Honorable a Reverenciado hay 12.000: 240 entregas, 4.800 {item:14047}, menos si también entregas {item:11040}. {area:1584} también paga: Discordia de la llama y Discordia del fuego de Corazón de Trueno en {area:340} ({npc:9017}, 150 completos).",
	-- {item:11040} Morrowgrain
	["{item:11040}, if you grow it"] = "{item:11040}, si lo cultivas",

	-- Step 39: Additional Runecloth to Exalted
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Exalted"] = "{quest:7825} hasta Exaltado",
	-- {item:14047} Runecloth · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. For The Horde! (Rend's head) and The Lord of Blackrock (Nefarian's head) pay 200 to every Horde city. At Exalted, {npc:3685} in {area:222} sells the kodos to every Horde race: 20 gold for a level 40 kodo, 200 gold for a great kodo at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "De Reverenciado a Exaltado hay 21.000: 420 entregas, 8.400 {item:14047}. ¡Por la Horda! (la cabeza de Rend) y El Señor de Roca Negra (la cabeza de Nefarian) pagan 200 a cada ciudad de la Horda. En Exaltado, {npc:3685}, en {area:222}, vende los kodos a todas las razas de la Horda: 20 de oro por un kodo de nivel 40, 200 de oro por un gran kodo a nivel 60 (los precios de Forever); en Classic, las otras razas necesitaban Exaltado para comprarlos.",
	-- {npc:3685} Harb Clawhoof
	["{npc:3685}: the kodos"] = "{npc:3685}: los kodos",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dark Adepts and Shadowmages (level 58-60) drop it here; every Scourge kill here also counts toward the {object:92525} (see that guide). The Auction House works too."] = "Los Adeptos oscuros y los magos oscuros (nivel 58-60) la sueltan aquí; cada muerte de la Plaga aquí también cuenta para {object:92525} (consulta esa guía). También sirve la casa de subastas.",
	-- ["Dunemaul ogres (level 45-48) drop it here. The Auction House works too."] = "Los ogros Machacaduna (nivel 45-48) la sueltan aquí. También sirve la casa de subastas.",
	-- ["Keep handing in {quest:7825} until {faction:81} is Exalted. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Sigue entregando {quest:7825} hasta que seas Exaltado con {faction:81}. {item:14047}: Adeptos oscuros y magos oscuros (nivel 58-60) en {zone:1423}, o la casa de subastas.",
	-- ["Keep handing in {quest:7825}, 20 {item:14047} at a time. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "Sigue entregando {quest:7825}, 20 {item:14047} cada vez. {item:14047}: Adeptos oscuros y magos oscuros (nivel 58-60) en {zone:1423}, o la casa de subastas.",
	-- ["Kolkar centaur (level 30-33) drop it here. The Auction House works too."] = "Los centauros Kolkar (nivel 30-33) la sueltan aquí. También sirve la casa de subastas.",
	-- ["The elite shredder Venture Co. Clearcutter works deep inside the mine, beyond where Fizsprocket stood: its key is for {quest:98427}."] = "La trituradora élite Taladora de la Compañía de Ventura trabaja en lo más hondo de la mina, más allá de donde estaba Fizsprocket: su llave es para {quest:98427}.",
	-- ["Venture Co. Enforcers at the {area:381} (level 16-17) drop it here. The Auction House works too."] = "Los Déspotas de Ventura y Cía. de {area:381} (nivel 16-17) la sueltan aquí. También sirve la casa de subastas.",
	-- ["{area:17044} is the tauren burial ground north of {faction:81}. Use the {item:273015} on the Gnawed Corpses. {npc:264082} waits at the heart of it; her body carries a {item:273658}: read it to start {quest:96294}."] = "{area:17044} es el cementerio tauren al norte de {faction:81}. Usa el {item:273015} en los cadáveres roídos. {npc:264082} espera en su centro; su cuerpo lleva un {item:273658}: léelo para iniciar {quest:96294}.",
	-- ["{npc:14728} takes cloth for {faction:81} in {faction:81}. The first donations of Wool, Silk, Mageweave and {item:14047} (60 cloth each) are done once and give the most reputation per cloth; after them, {quest:7825} repeats until Exalted. Exalted with another race's city lets you buy that race's mounts. Forever's Legacy Diplomat perk increases reputation gains."] = "{npc:14728} acepta tela para {faction:81} en {faction:81}. Las primeras donaciones de Paño de lana, Paño de seda, Tela de paño mágico y {item:14047} (60 telas cada una) se hacen una sola vez y dan la mayor reputación por tela; después, {quest:7825} se repite hasta Exaltado. Ser Exaltado con la ciudad de otra raza te permite comprar las monturas de esa raza. La ventaja de Legado Diplomático de Forever aumenta la reputación obtenida.",
	-- ["{npc:14728}: {item:14047} delivered"] = "{npc:14728}: {item:14047} entregado",
	-- ["{npc:9076} takes the soil. {npc:9087} sells the {item:11020} (1 gold) and Packets of Tharlendris Seeds (10 silver each). With a seed packet and 2 {quest:3761} in your bags, use the pouch: it grows an {item:11024}, once every 10 minutes. Open each casing: about one in three holds 1 to 5 {item:11040}, the rest common herbs. Use the pouch whenever it is ready while you follow the rest of this guide."] = "{npc:9076} recibe la tierra. {npc:9087} vende la {item:11020} (1 de oro) y paquetes de semillas de Tharlendris (10 de plata cada uno). Con un paquete de semillas y 2 {quest:3761} en tus bolsas, usa la bolsa: hace crecer una {item:11024}, una vez cada 10 minutos. Abre cada vaina: más o menos una de cada tres tiene de 1 a 5 {item:11040}, el resto hierbas comunes. Usa la bolsa cada vez que esté lista mientras sigues el resto de esta guía.",
	-- ["{quest:7825} takes 20 {item:14047} per turn-in and repeats as often as you like. Bring {item:14047} in multiples of 20 and hand them all in at once, one turn-in after another. {item:14047}: Dark Adepts and Shadowmages (level 58-60) in {zone:1423}, or the Auction House."] = "{quest:7825} pide 20 {item:14047} por entrega y se repite tantas veces como quieras. Lleva {item:14047} en múltiplos de 20 y entrégalo todo de una vez, una entrega tras otra. {item:14047}: Adeptos oscuros y magos oscuros (nivel 58-60) en {zone:1423}, o la casa de subastas.",
}
