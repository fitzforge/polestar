-- Spanish (Latin America) (esMX): the guide forever/horde/02-the-barrens (forever/horde/02-the-barrens.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Razor Hill
	-- {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:814} Southfury River · {area:362} Razor Hill · {npc:3336} Takrin Pathseeker · {npc:3142} Orgnil Soulscar
	["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}. Before it turns west to the {area:814} bridge, step east into {area:362}: {npc:3336} stands on the west side of town, {npc:3142} in the middle."] = "Sal de {zone:1454} por la puerta principal y sigue el camino al sur a través de {zone:1411}. Antes de que gire al oeste hacia el puente de {area:814}, desvíate al este hacia {area:362}: {npc:3336} está en el lado oeste del pueblo y {npc:3142}, en el centro.",
	-- {npc:3336} Takrin Pathseeker · {npc:3337} Kargal Battlescar · {area:379} Far Watch Post
	["{npc:3336}: {npc:3337} at {area:379}, on the way"] = "{npc:3336}: {npc:3337} en {area:379}, de camino",

	-- Step 2: Orgnil Soulscar
	-- {npc:3142} Orgnil Soulscar · {area:362} Razor Hill
	["{npc:3142} stands in the middle of {area:362}."] = "{npc:3142} está en el centro de {area:362}.",
	-- {npc:3142} Orgnil Soulscar · {quest:99051} Threat from Below · {zone:1411} Durotar
	["{npc:3142}: {quest:99051}, from {zone:1411}'s naga beach"] = "{npc:3142}: {quest:99051}, desde la playa de los naga de {zone:1411}",

	-- Step 4: Uzzek
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth
	["{npc:5810} stands at {area:379} with {npc:3337} and {quest:809}."] = "{npc:5810} está en {area:379} con {npc:3337} y {quest:809}.",

	-- Step 5: Far Watch Post
	-- {area:814} Southfury River · {area:379} Far Watch Post · {zone:1413} The Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {npc:5810} Uzzek · {quest:924} The Demon Seed · {item:4986} Flawed Power Stone · {object:3525} Altar of Fire
	["Back west to the road and over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together. Orcs and Trolls: after taking {quest:924} from {quest:809}, grab a {item:4986} beside him (30-minute timer) for the {object:3525} north of the Crossroads."] = "",
	-- {quest:809} Ak'Zeloth · {npc:3337} Kargal Battlescar · {npc:3216} Neeru Fireblade · {zone:1454} Orgrimmar
	["{quest:809}, beside {npc:3337}: from {npc:3216} in {zone:1454}"] = "{quest:809}, junto a {npc:3337}: de {npc:3216} en {zone:1454}",
	-- {quest:809} Ak'Zeloth · {item:4986} Flawed Power Stone
	["{quest:809}: grab a {item:4986} beside him"] = "",

	-- Step 6: Far Watch Post
	-- {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:814} Southfury River · {npc:5810} Uzzek · {area:379} Far Watch Post
	["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}, then west over the {area:814} bridge: {npc:5810} stands at {area:379} just above it, on the road to the Crossroads."] = "Sal de {zone:1454} por la puerta principal y sigue el camino al sur a través de {zone:1411}, luego al oeste por el puente de {area:814}: {npc:5810} está en {area:379}, justo encima, en el camino al Cruce.",

	-- Step 7: Far Watch Post
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {area:814} Southfury River
	["{npc:5810} stands at {area:379}, just above the {area:814} bridge."] = "{npc:5810} está en {area:379}, justo encima del puente de {area:814}.",

	-- Step 8: The Crossroads
	-- {area:379} Far Watch Post · {npc:3489} Zargh · {npc:3338} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3615} Devrak · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger
	["You arrive from {area:379}. {npc:3489} and {npc:3338} stand by the inn, Helbrim and {npc:3464} by the north gate; {npc:3615}, {npc:3429} and {npc:3449} on the tower platform."] = "Llegas desde {area:379}. {npc:3489} y {npc:3338} están junto a la posada, Helbrim y {npc:3464} junto a la puerta norte; {npc:3615}, {npc:3429} y {npc:3449} en la plataforma de la torre.",
	-- {npc:3390} Apothecary Helbrim · {quest:1358} Sample for Helbrim
	["{npc:3390}: {quest:1358}, from Zinge"] = "{npc:3390}: {quest:1358}, de parte de Zinge",
	-- {npc:3615} Devrak
	["{npc:3615}, on the tower"] = "{npc:3615}, en la torre",
	-- {npc:3449} Darsok Swiftdagger · {area:383} Dry Hills
	["{npc:3449}: the harpies come later, in the {area:383}"] = "{npc:3449}: las arpías vienen después, en {area:383}",

	-- Step 9: Thork
	-- {npc:3429} Thork
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:3429}'s supply crates lie in the Razormane camp's north-east, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone."] = "Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. Las cajas de suministros de {npc:3429} están en el noreste del campamento Crines de Acero, entre los Comecarne y Rabiosos (18-19, élite): necesita un grupo de 3. Omítela si vas solo.",
	-- {npc:3429} Thork
	["{npc:3429}, on the tower"] = "{npc:3429}, en la torre",

	-- Step 10: The Demon Seed
	-- {area:384} Dreadmist Peak · {item:4986} Flawed Power Stone · {object:3525} Altar of Fire · {object:3524} Demon Seed (no name in this language: may be words)
	["Head north from the Crossroads up onto {area:384} while your {item:4986} is active: fight through the Burning Blade cultists (10-14) to the {object:3525} at the top and destroy the {object:3524}."] = "",
	-- {object:3525} Altar of Fire · {area:384} Dreadmist Peak
	["{object:3525}, on {area:384}"] = "",

	-- Step 11: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze · {area:392} Ratchet
	["{npc:5878} camps beside the road east toward {area:392}."] = "{npc:5878} acampa junto al camino al este, hacia {area:392}.",

	-- Step 12: Razormane camp
	["Razormane camp"] = "Campamento Crines de Acero",
	-- {object:58369} Stolen Iron Chest · {item:5026} Fire Tar
	["The Razormane camp lies east of the Crossroads. Warriors: the {object:58369} stands in the camp. Shamans: the quilboar drop the {item:5026}.\nCareful: The chest stands next to a broken wagon, guarded by a pair of Razormanes, including hunters that can pull more quilboar into the fight."] = "El campamento Crines de Acero está al este del Cruce. Guerreros: {object:58369} está en el campamento. Chamanes: los jabaespines sueltan {item:5026}.\nCuidado: El cofre está junto a una carreta rota, vigilado por un par de Crines de Acero, entre ellos cazadores que pueden atraer a más jabaespines a la pelea.",

	-- Step 13: Razormane camp: Thork's quilboar
	-- {npc:3429} Thork
	["Razormane camp: {npc:3429}'s quilboar"] = "Campamento Crines de Acero: los jabaespines de {npc:3429}",
	-- {npc:3429} Thork
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["While you are in the camp: {npc:3429}'s Water Seekers and Thornweavers in its western half, the Hunters in the middle, and, if you took his supplies with a group, the supply crates at its eastern end.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "Mientras estés en el campamento: los Buscaaguas y Tejespinas de {npc:3429} en su mitad oeste, los Cazadores en el centro y, si aceptaste sus suministros con un grupo, las cajas en su extremo este.\nCuidado: los Comecarne y Rabiosos Crines de Acero (18-19) son élite; están en el noreste del campamento, junto a las cajas: aleja a los jabaespines de ellos de uno en uno.",

	-- Step 14: Thork's supply crates
	-- {npc:3429} Thork
	["{npc:3429}'s supply crates"] = "Las cajas de suministros de {npc:3429}",
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["With your group: the supply crates sit at the camp's eastern end. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand beside the crates."] = "Con tu grupo: las cajas de suministros están en el extremo este del campamento. Cuidado: los Comecarne Crines de Acero ({npc:267308}) y los Rabiosos (18-19) son élite; están junto a las cajas.",

	-- Step 15: Far Watch Post: The Demon Seed
	-- {quest:924} The Demon Seed · {npc:3521} Ak'Zeloth · {area:379} Far Watch Post
	["Just east of the Razormane camp, hand {quest:924} back to {npc:3521} at {area:379}."] = "",

	-- Step 17: Telf Joolam
	-- {npc:5900} Telf Joolam · {item:6636} Fire Sapta · {npc:5893} Minor Manifestation of Fire · {item:6655} Glowing Ember
	["{npc:5900}'s shrine is back east over the bridge and up the trail, and he makes {item:6636} from the tar and pouch. The Sapta shows the {npc:5893} by the brazier next to him, and its {item:6655} goes into the brazier."] = "El santuario de {npc:5900} está de vuelta al este cruzando el puente y subiendo el sendero, y hace {item:6636} con el alquitrán y la bolsa. La Sapta muestra al {npc:5893} junto al blandón a su lado, y su {item:6655} va en el blandón.",

	-- Step 19: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {npc:2523} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:5907}: {npc:2523}, your {item:5176} and the {item:263412}"] = "{npc:5907}: {npc:2523}, tu {item:5176} y {item:263412}",

	-- Step 21: The Crossroads
	-- {area:380} The Crossroads · {npc:3338} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3615} Devrak · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:3448} Tonga Runetotem
	["{area:380} is your base for this guide. Everyone you need stands within a few steps of the inn: {npc:3338} by the inn, Helbrim and {npc:3464} by the north gate, then up the tower to {npc:3615}, the wind rider master, {npc:3429} and {npc:3449}, and {npc:3448} at the south gate on the way out."] = "{area:380} es tu base en esta guía. Todos los que necesitas están a pocos pasos de la posada: {npc:3338} junto a la posada, Helbrim y {npc:3464} junto a la puerta norte, luego sube a la torre con {npc:3615}, el maestro de jinetes del viento, {npc:3429} y {npc:3449}, y {npc:3448} en la puerta sur, a la salida.",
	-- {quest:860} Sergra Darkthorn · {quest:842} Crossroads Conscription · {area:379} Far Watch Post
	["{quest:860}: {quest:842}, from {area:379}"] = "{quest:860}: {quest:842}, desde {area:379}",
	-- {npc:3429} Thork
	["{npc:3429}, at the top of the tower"] = "{npc:3429}, en lo alto de la torre",

	-- Step 23: Raptor Heads as you go
	-- plural, as words: Raptor Heads = {item:5062} Raptor Head
	["Raptor Heads as you go"] = "Cabezas de raptor sobre la marcha",
	-- plural, as words: Sunscale Screechers = {npc:3255} Sunscale Screecher
	["Sunscale raptors roam the plains north and east of the Crossroads, and about three in four drop a head: kill the ones you pass on the way. Careful: Sunscale Screechers call nearby allies within 30 yd once below 30% health."] = "Los raptores Solescama recorren las llanuras al norte y al este del Cruce, y unos tres de cada cuatro sueltan una cabeza: mata a los que encuentres en el camino. Cuidado: los estridadores Solescama llaman a los aliados cercanos en 30 m cuando bajan del 30 % de salud.",

	-- Step 24: Plainstrider Beaks as you go
	-- plural, as words: Plainstrider Beaks = {item:5087} Plainstrider Beak
	["Plainstrider Beaks as you go"] = "Picos de zancudo sobre la marcha",
	-- {zone:1413} The Barrens
	["Plainstriders roam the plains all over the {zone:1413}, and about one in four drops a beak: kill the ones you pass on the way."] = "Los zancudos de llanura recorren las llanuras de todo {zone:1413}, y uno de cada cuatro suelta un pico: mata a los que encuentres en el camino.",

	-- Step 25: Razormane camp
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates (with a group only) sit at its eastern end.\nPlainstriders here count toward the beaks.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "En el campamento, los Buscaaguas y Tejespinas ocupan la mitad oeste, los Cazadores el centro; las cajas de suministros (solo en grupo) están en su extremo este.\nLos zancudos de las llanuras de aquí cuentan para los picos.\nCuidado: los Comecarne y Rabiosos Crines de Acero (18-19) son élite; están en el noreste del campamento, junto a las cajas: aleja a los jabaespines de ellos de uno en uno.",

	-- Step 27: Finish the Plainstrider Beaks
	-- plural, as words: Plainstrider Beaks = {item:5087} Plainstrider Beak
	["Finish the Plainstrider Beaks"] = "Termina los picos de zancudo",
	["Still short of seven? Plainstriders are thickest on the plains north of the Crossroads, along the road north."] = "¿Aún te faltan para siete? Los zancudos de llanura abundan más en las llanuras al norte del Cruce, a lo largo del camino hacia el norte.",

	-- Step 30: Thork
	-- {npc:3438} Kreenig Snarlsnout
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:3438} and the Geomancers and Defenders of The Disruption Ends stand in the camp's eastern half, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone."] = "Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. {npc:3438} y los Geomantes y Defensores del Fin de la Disrupción están en la mitad este del campamento, entre los Comecarne y Rabiosos (18-19, élite): necesita un grupo de 3. Omítela si vas solo.",

	-- Step 31: The Zhevra
	-- {area:392} Ratchet
	-- plural, as words: Zhevra Runners = {npc:3242} Zhevra Runner
	["Zhevra Runners graze along the road east toward {area:392}: take their hooves on the way out."] = "Los galopadores zhebra pastan junto al camino al este, hacia {area:392}: consigue sus pezuñas a la salida.",

	-- Step 32: Ratchet
	-- {area:392} Ratchet · {npc:3391} Gazlowe · {npc:7161} Wrenix the Wretched · {npc:3442} Sputtervalve · {npc:16227} Bragok · {npc:3446} Mebok Mizzyrix · {quest:1492} Wharfmaster Dizzywig
	["Follow the road south-east to {area:392} on the coast: {npc:3391} and {npc:7161} at the north end of town, {npc:3442} and {npc:16227}, {npc:3446} and the WANTED poster, then {quest:1492} on the dock on the way out south."] = "Sigue el camino al sureste hasta {area:392}, en la costa: {npc:3391} y {npc:7161} en el extremo norte del pueblo, {npc:3442} y {npc:16227}, {npc:3446} y el cartel de ¡Se busca!, y luego {quest:1492} en el muelle al salir hacia el sur.",
	-- {npc:3391} Gazlowe
	["{npc:3391}, upstairs"] = "{npc:3391}, arriba",
	-- {npc:3442} Sputtervalve · {area:382} Sludge Fen
	["{npc:3442}: the console is in the {area:382}, later"] = "{npc:3442}: la consola está en {area:382}, más adelante",
	-- {npc:16227} Bragok · {npc:3442} Sputtervalve
	["{npc:16227}, beside {npc:3442}"] = "{npc:16227}, junto a {npc:3442}",
	-- {npc:3446} Mebok Mizzyrix · {area:392} Ratchet
	["{npc:3446}, beside the WANTED poster: the Sunscale raptors come on the next {area:392} stop, at 18"] = "{npc:3446}, junto al cartel de ¡Se busca!: los raptores Solescama vienen en la próxima parada en {area:392}, a nivel 18",
	-- {npc:3467} Baron Longshore · {area:392} Ratchet
	["The WANTED poster: {npc:3467} comes on the next {area:392} stop too"] = "El cartel de ¡Se busca!: {npc:3467} también viene en la próxima parada en {area:392}",
	-- {quest:1492} Wharfmaster Dizzywig
	["{quest:1492}, on the dock"] = "{quest:1492}, en el muelle",
	-- {quest:1492} Wharfmaster Dizzywig · {area:381} Boulder Lode Mine
	["{quest:1492}: the emerald comes from the {area:381}, later"] = "{quest:1492}: la esmeralda sale de {area:381}, más adelante",
	-- {npc:3446} Mebok Mizzyrix · {quest:865} Raptor Horns · {npc:3467} Baron Longshore · {area:392} Ratchet
	["Keep {npc:3446}'s {quest:865} and {npc:3467} for the next {area:392} stop, at 18: Scytheclaws you meet on the plains before then drop the horns too."] = "Guarda {quest:865} de {npc:3446} y {npc:3467} para la próxima parada en {area:392}, a nivel 18: los segadores que encuentres antes en las llanuras también sueltan los cuernos.",

	-- Step 33: The Barrens: kill these as you meet them
	-- {zone:1413} The Barrens
	["{zone:1413}: kill these as you meet them"] = "{zone:1413}: mata a estos según te los encuentres",
	-- {area:392} Ratchet · {npc:3467} Baron Longshore
	["The pirates camp on the beach south of {area:392}: the piles of complicated parts lie in the sand among them. {npc:3467} (16) stands at the camp's southern end: leave him for the next {area:392} stop."] = "Los piratas acampan en la playa al sur de {area:392}: las pilas de piezas complicadas están en la arena entre ellos. {npc:3467} (16) está en el extremo sur del campamento: déjalo para la próxima parada en {area:392}.",

	-- Step 34: Ratchet
	-- {npc:3391} Gazlowe · {area:392} Ratchet
	["{npc:3391}: the crates lie at the south end of the beach camp, on the next {area:392} stop at 18"] = "{npc:3391}: las cajas están en el extremo sur del campamento de la playa, en la próxima parada en {area:392}, a nivel 18",

	-- Step 35: Fly to Crossroads
	["Fly to Crossroads"] = "Vuela al Cruce",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Maestro de vuelo de {area:392}",

	-- Step 37: Gur'ak
	-- {npc:267310} Gur'ak · {quest:97003} Chol'aruk the Ravener · {npc:267307} Chol'aruk · {area:1699} Thorn Hill · {npc:3438} Kreenig Snarlsnout
	["{npc:267310} stands on the north-east side of the Crossroads. {quest:97003} is a group quest: {npc:267307} is a level 20 elite boar in the Razormane's {area:1699} cave, east of the town, where the route goes back for {npc:3438} later."] = "{npc:267310} está en el lado noreste del Cruce. {quest:97003} es una misión de grupo: {npc:267307} es un jabalí élite de nivel 20 en la cueva de {area:1699} de los Crines de Acero, al este del pueblo, adonde la ruta vuelve después por {npc:3438}.",

	-- Step 38: Regthar Deathgate
	-- {npc:3389} Regthar Deathgate
	["West to {npc:3389}'s watch post on the Kolkar border."] = "Al oeste, hasta el puesto de guardia de {npc:3389} en la frontera Kolkar.",

	-- Step 39: The Barrens: kill these as you meet them
	-- {npc:3389} Regthar Deathgate · {npc:3394} Barak Kodobane · {quest:4021} Counterattack! · {npc:9456} Warlord Krom'zar
	-- plural, as words: Laden Mushrooms = {object:3640} Laden Mushroom · Kolkar Invaders = {npc:9524} Kolkar Invader
	["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers. {npc:3394} stands in the Kolkar camp west of the pools.\nCareful: the Kolkar stand in packs around their camp west of the pools, and the Stormers cast from range: pull them one at a time from the edge. When anyone starts {npc:3389}'s {quest:4021}, Kolkar Invaders (16-17) and {npc:9456} (20, elite) charge his watch post: keep away from it until the attack is over."] = "Las pozas están justo al norte de {npc:3389}. Métete en el agua para explorarlas; los Champiñones cargados ({object:3640}) para Helbrim crecen a su alrededor. Mata a cada Kolkar que pases por los brazales. {npc:3394} está en el campamento Kolkar al oeste de las pozas.\nCuidado: los Kolkar están en grupos alrededor de su campamento al oeste de las pozas, y los Clamatormentas atacan a distancia: atráelos de uno en uno desde el borde. Cuando alguien empieza {quest:4021} de {npc:3389}, invasores Kolkar ({npc:9524}, 16-17) y {npc:9456} (20, élite) cargan contra su puesto: aléjate hasta que acabe el ataque.",

	-- Step 40: Regthar Deathgate
	-- {npc:3389} Regthar Deathgate · {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis
	["{npc:3389}: {npc:3395} comes out when you kill the Kolkar at the {area:388}, later"] = "{npc:3389}: {npc:3395} aparece cuando matas a los Kolkar en {area:388}, más adelante",

	-- Step 41: Dry Hills
	-- {area:383} Dry Hills · {npc:3389} Regthar Deathgate
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler · Witchwing Ambushers = {npc:3279} Witchwing Ambusher
	["West to the {area:383}. Any Witchwing harpy drops a talon: keep to the eastern slopes, where the Witchwing Harpies and Roguefeathers (14-15) nest; the Slayers and Windcallers (16-17) hold the western hills. Savannah Prowlers hunt the plains between {npc:3389} and the hills: take their claws on the way.\nCareful: There are 2 Witchwing Ambushers (level 17-18). They stay stealthed with Sneak while out of combat."] = "Al oeste, hasta {area:383}. Cualquier arpía Alabruja suelta una garra: quédate en las laderas del este, donde anidan las arpías Alabruja y las Plumapícaras (14-15); las Asesinas y las Clamavientos (16-17) ocupan las colinas del oeste. Los merodeadores de la sabana cazan en las llanuras entre {npc:3389} y las colinas: consigue sus garras en el camino.\nCuidado: Hay 2 emboscadoras Alabruja (nivel 17-18). Permanecen sigilosas con Sigilo mientras están fuera de combate.",

	-- Step 42: Samophlange
	-- {object:4141} Control Console · {area:382} Sludge Fen · {item:5089} Console Key · {npc:3471} Tinkerer Sniggles
	["The {object:4141} stands at the Venture Co. research site west of the {area:382}. Close the three valves around the drill, use the console again, then take the {item:5089} from {npc:3471} beside it.\nCareful: Several guards stand within aggro range of the valves, respawn in under about 3 minutes, and run at low health to bring back help; nearby mobs also join if you use a valve while they are close."] = "{object:4141} está en el sitio de investigación de Ventura y Cía., al oeste de {area:382}. Cierra las tres válvulas alrededor del taladro, vuelve a usar la consola y luego toma {item:5089} de {npc:3471}, a su lado.\nCuidado: Varios guardias están dentro del rango de agro de las válvulas, reaparecen en menos de unos 3 minutos y huyen con poca salud para traer ayuda; los enemigos cercanos también se suman si usas una válvula cuando están cerca.",
	["Inside"] = "Adentro",
	-- {npc:3442} Sputtervalve · {area:392} Ratchet
	["{npc:3442} in {area:392}: on the next {area:392} stop"] = "{npc:3442}, en {area:392}: en la próxima parada en {area:392}",

	-- Step 43: The Disruption Ends
	-- {npc:3438} Kreenig Snarlsnout · {npc:267307} Chol'aruk · {area:1699} Thorn Hill
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["Back to the Razormane camp. Geomancers and Defenders hold its eastern half; {npc:3438} walks among them. Careful: Razormane Flesheaters and Berserkers (18-19) are elites in the camp's north-east, near {npc:3438} and the supply crates, and {npc:267307} (20, elite) lies in the cave under {area:1699} beside them: pull {npc:3438} and the quilboar away from them one at a time, and leave the cave alone unless you are in a group."] = "De vuelta al campamento Crines de Acero. Las geománticas y los defensores ocupan su mitad este; {npc:3438} camina entre ellos. Cuidado: los Comecarnes y Rabiosos Crines de Acero (18-19) son élites en el noreste del campamento, cerca de {npc:3438} y de las cajas de suministros, y {npc:267307} (20, élite) está en la cueva bajo {area:1699}, junto a ellos: atrae a {npc:3438} y a los jabaespines lejos de ellos de uno en uno, y no entres a la cueva a menos que vayas en grupo.",

	-- Step 44: Chol'aruk
	-- {npc:267307} Chol'aruk · {area:1699} Thorn Hill
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:267307} (level 20 elite) needs a group of 3 and sits deep in the cave under {area:1699}, past the Razormane Flesheaters and Berserkers (18-19, elite). Skip it if you are alone."] = "Estos son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. {npc:267307} (élite de nivel 20) necesita un grupo de 3 y está en lo profundo de la cueva bajo {area:1699}, pasando los Comecarnes y Rabiosos Crines de Acero (18-19, élite). Sáltalo si vas solo.",

	-- Step 45: The Crossroads
	-- {npc:3338} Sergra Darkthorn · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:3432} Mankrik · {npc:3448} Tonga Runetotem · {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis · {area:383} Dry Hills · {quest:853} Apothecary Zamah · {zone:1456} Thunder Bluff
	["{npc:3338} by the inn first, then Helbrim by the north gate, {npc:3429} and {npc:3449} on the tower platform, {npc:3432} by the inn, and {npc:3448} at the south gate last. His seed test waits for the {npc:3395} pass at the {area:388}: go straight on north-west to the {area:383}. After the spores Helbrim offers {quest:853}, a delivery to {zone:1456} within 45 minutes: this route doesn't go there, so leave it (Druids take it on the next Crossroads stop, right before their flight to {zone:1456})."] = "Primero {npc:3338} junto a la posada, luego Helbrim junto a la puerta norte, {npc:3429} y {npc:3449} en la plataforma de la torre, {npc:3432} junto a la posada y, por último, {npc:3448} en la puerta sur. Su prueba de semillas espera a la pasada por {npc:3395} en {area:388}: sigue derecho hacia el noroeste hasta {area:383}. Después de las esporas, Helbrim ofrece {quest:853}, una entrega en {zone:1456} en menos de 45 minutos: esta ruta no va ahí, así que déjala (los druidas la toman en la siguiente parada en el Cruce, justo antes de su vuelo a {zone:1456}).",
	-- {npc:3432} Mankrik
	["{npc:3432}: his wife lies at the north edge of the Bristleback camps, later"] = "{npc:3432}: su esposa yace en el borde norte de los campamentos Lomopelo, más adelante",
	-- {npc:3448} Tonga Runetotem · {area:388} Stagnant Oasis · {npc:3395} Verog the Dervish
	["{npc:3448}: the bubbling fissure at the {area:388}, on the {npc:3395} pass"] = "{npc:3448}: la fisura burbujeante en {area:388}, al pasar por {npc:3395}",

	-- Step 48: Harpy Lieutenants
	-- {area:383} Dry Hills
	-- plural, as words: Witchwing Slayers = {npc:3278} Witchwing Slayer
	["North-west to the {area:383}: the Witchwing Slayers hold their western end; they wear the rings.\nCareful: Some stealthed harpy ambushers wait in the area and stay hidden until you get close. A level 19 elite harpy also patrols there."] = "Al noroeste, hasta {area:383}: las destripadoras Alabruja ocupan su extremo oeste; ellas llevan los anillos.\nCuidado: Algunas emboscadoras arpías esperan sigilosas en la zona y no se ven hasta que te acercas. Una arpía élite de nivel 19 también patrulla por ahí.",

	-- Step 50: Vrang Wildgore
	-- {quest:881} Echeyakee · {npc:3682} Vrang Wildgore
	["East from the keg toward {quest:881}: {npc:3682} camps below the hills, and his errands lie in the plains beside his camp."] = "Al este del barril, hacia {quest:881}: {npc:3682} acampa bajo las colinas, y sus recados están en las llanuras junto a su campamento.",

	-- Step 51: Savannah lions
	["Savannah lions"] = "los leones de la sabana",
	-- {npc:3682} Vrang Wildgore
	-- plural, as words: Savannah Patriarchs = {npc:3241} Savannah Patriarch · Sprung Traps = {object:640104} Sprung Trap
	["Savannah Patriarchs roam the plains east of {npc:3682}'s camp, and the Sprung Traps lie among them."] = "Los Patriarcas de la sabana rondan las llanuras al este del campamento de {npc:3682}, y las Trampas activadas están entre ellos.",

	-- Step 52: Vrang Wildgore
	-- {npc:261366} Walton · {npc:3682} Vrang Wildgore · {area:383} Dry Hills · {npc:3452} Serena Bloodfeather
	["{npc:261366}, the hermit on the ridge behind {npc:3682}: on the next {area:383} visit, with {npc:3452}"] = "{npc:261366}, el ermitaño en la cresta detrás de {npc:3682}: en la próxima visita a {area:383}, con {npc:3452}",

	-- Step 53: Echeyakee
	-- {quest:881} Echeyakee
	["South-east on the way back to the Crossroads: {quest:881}, a white lion, prowls the plains north of the Razormane camp.\nCareful: Savannah Huntresses roam around the lair. They respawn quickly and often join the fight alongside {quest:881}, so clear them out before you blow the horn.\nSunscale raptors here count toward the heads."] = "Al sureste, de regreso al Cruce: {quest:881}, un león blanco, merodea por las llanuras al norte del campamento Crines de Acero.\nCuidado: Las cazadoras de la sabana rondan la guarida. Reaparecen rápido y suelen unirse a la pelea junto a {quest:881}, así que despéjalas antes de tocar el cuerno.\nLos raptores Solescama de aquí cuentan para las cabezas.",

	-- Step 54: Finish the Raptor Heads
	-- plural, as words: Raptor Heads = {item:5062} Raptor Head
	["Finish the Raptor Heads"] = "Termina las cabezas de raptor",
	-- {quest:881} Echeyakee
	-- plural, as words: Sunscale Screechers = {npc:3255} Sunscale Screecher
	["Still short of twelve? Sunscale Screechers are thickest on the open plains just north of {quest:881}'s lair: finish there, then head back south-west to the Crossroads, keeping west of the Razormane camp."] = "¿Aún te faltan para doce? Los chilladores Escamasol ({npc:3255}) abundan más en las llanuras abiertas justo al norte de la guarida de {quest:881}: termina allí y vuelve al suroeste al Cruce, manteniéndote al oeste del campamento Crines de Acero.",

	-- Step 55: The Crossroads
	-- {npc:3464} Gazrog · {npc:3338} Sergra Darkthorn · {npc:3449} Darsok Swiftdagger · {npc:3429} Thork
	["In from the north gate: {npc:3464} first, {npc:3338} by the inn, then up to {npc:3449} and {npc:3429} on the tower platform, where the flight master stands."] = "Entra por la puerta norte: primero {npc:3464}, {npc:3338} junto a la posada y luego sube hasta {npc:3449} y {npc:3429} en la plataforma de la torre, donde está el maestro de vuelo.",
	-- {npc:3464} Gazrog · {quest:3281} Stolen Silver · {area:385} Northwatch Hold
	["{npc:3464}: the {quest:3281}, in a raptor nest north-west of {area:385}"] = "{npc:3464}: {quest:3281}, en un nido de raptor al noroeste de {area:385}",
	-- {npc:3390} Apothecary Helbrim · {zone:1456} Thunder Bluff
	["{npc:3390}: 45 minutes, for Zamah on the {zone:1456} step next"] = "{npc:3390}: 45 minutos, para Zamah en el siguiente paso, en {zone:1456}",
	-- {npc:3338} Sergra Darkthorn
	["{npc:3338}: the raptor nests south of the Crossroads"] = "{npc:3338}: los nidos de raptor al sur del Cruce",
	-- {npc:3449} Darsok Swiftdagger · {quest:876} Serena Bloodfeather · {area:383} Dry Hills
	["{npc:3449}, on the tower: {quest:876} leads the harpies in the {area:383}"] = "{npc:3449}, en la torre: {quest:876} dirige a las arpías en {area:383}",
	-- {npc:3429} Thork · {area:1703} Mor'shan Rampart
	["{npc:3429}, on the tower, from level 17. Keep it: Kadrak at the {area:1703}, next guide"] = "{npc:3429}, en la torre, desde el nivel 17. Guárdala: Kadrak en {area:1703}, en la siguiente guía",

	-- Step 56: Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:853} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["Fly from the Crossroads to {area:1638}. {quest:853} waits in the {area:2197}, the cave under {area:1640}: hand in the spores there first, while their time runs. Then {npc:3033} trains you on {area:1639}."] = "Vuela del Cruce a {area:1638}. {quest:853} espera en {area:2197}, la cueva debajo de {area:1640}: entrega ahí primero las esporas, mientras corre su tiempo. Después, {npc:3033} te entrena en {area:1639}.",
	-- {quest:853} Apothecary Zamah · {area:2197} Pools of Vision
	["{quest:853}, in the {area:2197}"] = "{quest:853}, en {area:2197}",

	-- Step 57: Moonglade
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "Lanza {spell:18960}",

	-- Step 58: Trial of the Lake
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:656} Lake Elune'ara · {area:2362} Shrine of Remulos · {npc:11799} Tajarri · {quest:28} Trial of the Lake
	-- plural, as words: Shrine Baubles = {item:15877} Shrine Bauble
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart. The Shrine Baubles lie on the bed of {area:656} and fade within minutes: swim one straight to the {area:2362} on the north-west shore, use it there and speak to {npc:11799}. {quest:28} runs on a timer: no teleport or Hearthstone until {npc:11799} has it."] = "{npc:11802} está en el piso de arriba de su edificio en {area:2361}: sube por dentro, la flecha no distingue los pisos. Los Adornos de altar están en el fondo de {area:656} y se desvanecen en pocos minutos: nada con uno directo hasta {area:2362} en la orilla noroeste, úsalo ahí y habla con {npc:11799}. {quest:28} tiene tiempo límite: no uses teletransporte ni piedra de hogar hasta que {npc:11799} lo tenga.",
	-- {quest:6127} The Principal Source · {area:384} Dreadmist Peak
	["{quest:6127}: {area:384}, next guide"] = "{quest:6127}: {area:384}, siguiente guía",
	-- {item:15877} Shrine Bauble · {object:177785} Bauble Container
	["{item:15877}, from a {object:177785} in the lake"] = "{item:15877}, de un {object:177785} en el lago",
	-- {area:2362} Shrine of Remulos · {npc:11799} Tajarri
	["At the {area:2362} terrace, beside {npc:11799}"] = "",
	-- {npc:11799} Tajarri · {area:2362} Shrine of Remulos
	["{npc:11799}, at the {area:2362}"] = "{npc:11799}, en {area:2362}",
	-- {quest:30} Trial of the Sea Lion · {area:382} Sludge Fen · {area:287} Hillsbrad
	["{quest:30}, carried: one half pendant in the {area:382} in this guide, the other underwater off Silverpine on the way to {area:287} at 21; the pendant is handed in after {area:287}"] = "{quest:30}, pendiente: una mitad del colgante está en {area:382} en esta guía, la otra bajo el agua frente a Bosque de Argénteos, de camino a {area:287} en el paso 21; el colgante se entrega después de {area:287}",
	-- {npc:11798} Bunthen Plainswind · {area:2361} Nighthaven
	["{npc:11798} in {area:2361} flies druids there"] = "{npc:11798}, en {area:2361}, lleva volando a los druidas ahí",

	-- Step 59: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "Vuela a {area:392}",
	-- {zone:1456} Thunder Bluff · {area:392} Ratchet
	["Fly from {zone:1456} straight on to {area:392}."] = "Vuela de {zone:1456} directo a {area:392}.",

	-- Step 60: Fly to Ratchet
	["Crossroads flight master"] = "Maestro de vuelo del Cruce",

	-- Step 61: Ratchet
	["WANTED poster"] = "Cartel de ¡Se busca!",

	-- Step 62: Mebok Mizzyrix
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix · {quest:1491} Smart Drinks
	["For your {area:718} run: {npc:3446}'s next errand, {quest:1491}."] = "Para tu recorrido por {area:718}: el siguiente encargo de {npc:3446}, {quest:1491}.",

	-- Step 63: Ratchet
	-- {npc:3292} Brewmaster Drohn · {npc:3682} Vrang Wildgore · {area:378} Camp Taurajo
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["{npc:3292}: tusks and kidneys below {npc:3682}'s camp, horn from Stormsnouts near {area:378}"] = "",

	-- Step 64: Ratchet
	-- {npc:3442} Sputtervalve · {quest:1483} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442}: keep it, {quest:1483} is on the {area:1076} in Stonetalon, at the end of this guide"] = "{npc:3442}: guárdala, {quest:1483} está en {area:1076}, en Sierra Espolón, al final de esta guía",
	-- {npc:3442} Sputtervalve · {npc:9316} Wenikee Boltbucket · {area:382} Sludge Fen
	["{npc:3442}: {npc:9316} stands on the road north of the Crossroads, on the way to the {area:382}"] = "{npc:3442}: {npc:9316} está en el camino al norte del Cruce, de camino a {area:382}",

	-- Step 65: Bruuz
	-- {npc:209797} Bruuz
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:209797} (level 20 elite) needs a group of 2. Skip it if you are alone."] = "Son enemigos élite: se recomienda agruparse, busca gente para hacerlo. {npc:209797} (élite de nivel 20) necesita un grupo de 2. Omítelo si estás solo.",

	-- Step 66: Ratchet
	-- {npc:3391} Gazlowe
	["{npc:3391} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:3391} está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.",

	-- Step 67: Raptor nests
	["Raptor nests"] = "Nidos de raptor",
	-- {item:5165} Sunscale Feather
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["Sunscale Scytheclaws guard the three nests. Most Sunscale raptors drop a {item:5165}, and each nest takes one."] = "Los segadores Solescama custodian los tres nidos. La mayoría de los raptores Solescama sueltan un {item:5165}, y cada nido lleva uno.",

	-- Step 68: Raptor Grounds: kill these as you meet them
	-- {area:1697} Raptor Grounds
	["{area:1697}: kill these as you meet them"] = "{area:1697}: mata a estos según te los encuentres",
	-- {area:1697} Raptor Grounds · {npc:3446} Mebok Mizzyrix · {area:392} Ratchet · {npc:3682} Vrang Wildgore · {area:385} Northwatch Hold
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["Sunscale Scytheclaws hunt the plains around the {area:1697}; they drop the horns. {npc:3446} takes them back in {area:392}; any still missing come with {npc:3682}'s hills later.\nSouth-east toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "Los segadores Solescama cazan en las llanuras alrededor de {area:1697}; sueltan los cuernos. {npc:3446} los recibe de vuelta en {area:392}; los que falten salen después en las colinas de {npc:3682}.\nAl sureste, hacia la costa: la plata robada está en un nido de raptor al noroeste de {area:385}.",

	-- Step 69: Stolen Booty
	-- {npc:3467} Baron Longshore
	["East to the beach, at the south end of the pirate camp: the crate of boots and the fragile crate with the lens sit there, and {npc:3467} (16) stands beside them."] = "Al este, hasta la playa, en el extremo sur del campamento pirata: la caja de botas y la caja frágil con la lente están ahí, y {npc:3467} (16) está a su lado.",

	-- Step 70: Ratchet
	-- {area:392} Ratchet
	["Back north along the beach to {area:392}."] = "Regresa al norte por la playa hasta {area:392}.",
	-- {npc:3446} Mebok Mizzyrix
	["{npc:3446}, beside the WANTED poster"] = "{npc:3446}, junto al cartel de ¡Se busca!",

	-- Step 75: Dreadmist Peak
	-- {npc:3490} Hula'mahi · {npc:3448} Tonga Runetotem · {item:2449} Earthroot
	["{npc:3490} beside {npc:3448} sells {item:2449}, three at a time until he restocks."] = "{npc:3490}, junto a {npc:3448}, vende {item:2449}, de a tres hasta que reponga.",
	-- {item:2449} Earthroot · {npc:3490} Hula'mahi
	["{item:2449} from {npc:3490}; herbalists pick it on the plains"] = "{item:2449} de {npc:3490}; los herboristas la recogen en las llanuras",

	-- Step 76: Kolkar camp
	["Kolkar camp"] = "Campamento Kolkar",
	-- {npc:3389} Regthar Deathgate · {item:2449} Earthroot
	-- plural, as words: Lost Barrens Kodos = {npc:3234} Lost Barrens Kodo
	["Lost Barrens Kodos roam the plains around the Kolkar camp north-west of {npc:3389}; herbalists pick {item:2449} there too."] = "Los Kodos de Los Baldíos perdidos recorren las llanuras alrededor del campamento Kolkar al noroeste de {npc:3389}; los herboristas también recogen {item:2449} ahí.",

	-- Step 77: Wenikee Boltbucket
	-- {area:382} Sludge Fen · {npc:9316} Wenikee Boltbucket
	["North along the road from the Crossroads toward the {area:382}: {npc:9316} stands at her camp beside the road."] = "",

	-- Step 78: Ignition
	-- {npc:3439} Wizzlecrank's Shredder · {area:382} Sludge Fen · {npc:3445} Supervisor Lugwizzle
	["{npc:3439} stands inside the Venture Co. camp in the {area:382}; {npc:3445} carries the key."] = "{npc:3439} está dentro del campamento de Ventura y Cía. en {area:382}; {npc:3445} lleva la llave.",

	-- Step 79: Strange Lockbox
	-- {object:177794} Strange Lockbox · {area:382} Sludge Fen · {item:15883} Half Pendant of Aquatic Agility · {quest:30} Trial of the Sea Lion
	["The {object:177794} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177794} está en el borde norte de {area:382}, junto a la torre de Ventura y Cía. Contiene {item:15883} para {quest:30}.",

	-- Step 80: The Escape
	-- {npc:3442} Sputtervalve · {area:392} Ratchet
	["Wizzlecrank drives his shredder out of the camp: stay with him and kill whatever attacks him. {npc:3442} takes it in {area:392}.\nCareful: The route leads west and climbs a ramp. Once you reach the top, two Venture Company mobs ambush you."] = "Wizzlecrank saca su trituradora del campamento: quédate con él y mata a todo lo que lo ataque. {npc:3442} la recibe en {area:392}.\nCuidado: La ruta va al oeste y sube por una rampa. Al llegar arriba, dos enemigos de Ventura y Cía. te emboscan.",

	-- Step 81: Nugget Slugs
	-- {area:382} Sludge Fen
	["The tool buckets with the slugs lie around the Venture Co. drill site in the {area:382}."] = "Los cubos de herramientas con las babosas están alrededor del sitio de perforación de Ventura y Cía. en {area:382}.",

	-- Step 82: Boulder Lode Mine
	-- {item:5097} Cats Eye Emerald
	-- plural, as words: Venture Co. Overseers = {npc:3286} Venture Co. Overseer
	["The Venture Co. Overseers and Enforcers at the mine in the north-east corner of the zone drop the {item:5097}."] = "Los Sobrestantes y los Déspotas de Ventura y Cía. de la mina en la esquina noreste de la zona sueltan {item:5097}.",

	-- Step 83: Wenikee Boltbucket
	-- {npc:9316} Wenikee Boltbucket · {area:383} Dry Hills · {npc:261366} Walton · {quest:876} Serena Bloodfeather
	["West from the mine to {npc:9316}'s camp, then west toward the {area:383} for {npc:261366} and {quest:876}."] = "",
	-- {quest:3923} Rilli Greasygob · {zone:1454} Orgrimmar · {object:172958} Valley of Honor
	["Keep it: {quest:3923} is in {zone:1454}'s {object:172958}, on the {zone:1454} trip at 20"] = "Guárdala: {quest:3923} está en {object:172958} de {zone:1454}, en el viaje a {zone:1454} del paso 20",

	-- Step 84: Chen's Empty Keg: lions and plainstriders
	-- {quest:821} Chen's Empty Keg
	["{quest:821}: lions and plainstriders"] = "",
	-- {npc:9316} Wenikee Boltbucket · {area:383} Dry Hills
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler · Ornery Plainstriders = {npc:3245} Ornery Plainstrider
	["Savannah Prowlers (14-15) and Ornery Plainstriders (16-17) roam the plains west of {npc:9316} on the way to the {area:383}: gather the tusks and kidneys here."] = "",

	-- Step 85: Walton
	-- {npc:261366} Walton · {npc:3682} Vrang Wildgore
	["{npc:261366}, the hermit, stands on the ridge behind {npc:3682}'s camp."] = "{npc:261366}, el ermitaño, está en la cresta detrás del campamento de {npc:3682}.",

	-- Step 86: Trouble in the Valley
	-- {npc:262119} Corporal Adamore · {npc:261366} Walton
	["{npc:262119} and his marines hold the wrecked caravan south of {npc:261366}. The marines are linked: pulling one calls the rest. Pull from the edge and run; they leash short, so you can thin the camp one at a time before tackling the Corporal."] = "{npc:262119} y sus marinos ocupan la caravana destrozada al sur de {npc:261366}. Los marinos están vinculados: atraer a uno llama al resto. Atrae desde el borde y corre; se reinician a poca distancia, así que puedes despejar el campamento de a uno antes de enfrentar al cabo.",

	-- Step 87: Walton
	-- {npc:261366} Walton · {npc:261367} Terry Longdrink · {area:21} Kul Tiras
	["Assist {npc:261366}: stay by him when {npc:261367} and the {area:21} marines come up the ridge"] = "Ayuda a {npc:261366}: quédate a su lado cuando {npc:261367} y los marines de {area:21} suban por la loma",

	-- Step 88: The Barrens: kill these as you meet them
	-- {area:383} Dry Hills · {npc:261366} Walton · {quest:876} Serena Bloodfeather
	-- was: ["North to the {area:383}: {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "Al norte, a {area:383}: {quest:876} guía a las Arpías Alabruja en las colinas del oeste.\nCuidado: el camino de entrada pasa junto a Emboscadas de arpías sigilosas y a un arpía de élite que patrulla."
	["West along the {area:383} ridge from {npc:261366}: {quest:876} (level 20) leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "",
	-- {quest:865} Raptor Horns · {npc:3682} Vrang Wildgore
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["{quest:865}, if still open: Sunscale Scytheclaws prowl among the lions below {npc:3682}'s camp"] = "{quest:865}, si aún está abierta: los segadores Solescama rondan entre los leones bajo el campamento de {npc:3682}",

	-- Step 89: the Crossroads
	["the Crossroads"] = "el Cruce",
	-- {npc:3449} Darsok Swiftdagger · {npc:3448} Tonga Runetotem
	["South down the road to the Crossroads: {npc:3449} stands on the tower platform, {npc:3448} at the south gate."] = "Al sur por el camino hasta el Cruce: {npc:3449} está en la plataforma de la torre, {npc:3448} en la puerta sur.",
	-- {item:15826} Curative Animal Salve
	["He gives you the {item:15826}"] = "Te da {item:15826}",

	-- Step 90: Verog the Dervish
	-- {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis
	["{npc:3395} doesn't wander on his own: he comes out when you kill the Kolkar centaurs at the {area:388}."] = "{npc:3395} no deambula solo: sale cuando matas a los centauros Kolkar en {area:388}.",
	["Underwater"] = "Bajo el agua",
	-- {npc:12296} Sickly Gazelle · {item:15826} Curative Animal Salve
	["{npc:12296}: use the {item:15826} on them; they roam the plains all around the Crossroads"] = "{npc:12296}: usa {item:15826} en ellas; recorren las llanuras alrededor del Cruce",
	-- {npc:12296} Sickly Gazelle
	["Cure {npc:12296}"] = "Cura a {npc:12296}",

	-- Step 91: Bristleback camps
	["Bristleback camps"] = "Campamentos Lomopelo",
	-- {area:378} Camp Taurajo · {area:458} Gold Road · {npc:3432} Mankrik · {npc:3430} Mangletooth · {quest:883} Lakota'mani
	["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. {npc:3432}'s wife lies at their north edge, on your way south. Leave the quilboar for now: {npc:3430} in {area:378} wants the same camps cleared. {quest:883}, a grey kodo (level 22), sometimes wanders here: his hoof starts a quest. Leave him alone below level 21."] = "Los campamentos de jabaespines Lomopelo se extienden por las llanuras al norte de {area:378}, a ambos lados de {area:458}. La esposa de {npc:3432} yace en su borde norte, de camino al sur. Deja a los jabaespines por ahora: {npc:3430} en {area:378} quiere que despejes los mismos campamentos. {quest:883}, un kodo gris (nivel 22), a veces deambula por aquí: su pezuña inicia una misión. No lo ataques por debajo del nivel 21.",

	-- Step 92: Camp Taurajo
	-- {area:458} Gold Road · {area:378} Camp Taurajo
	["Follow the {area:458} south to {area:378}."] = "Sigue {area:458} hacia el sur hasta {area:378}.",
	-- {npc:3430} Mangletooth
	["{npc:3430}, in the cage"] = "{npc:3430}, en la jaula",

	-- Step 93: Bramblescar
	-- {npc:3432} Mankrik · {npc:3430} Mangletooth · {item:5075} Blood Shard
	["Back north into the Bristleback camps. Any Bristleback can drop a tusk for {npc:3432}, so collect them while you kill these for {npc:3430}. Keep one {item:5075}."] = "De vuelta al norte, a los campamentos Lomopelo. Cualquier Lomopelo puede soltar un colmillo para {npc:3432}, así que júntalos mientras matas a estos para {npc:3430}. Guarda un {item:5075}.",

	-- Step 96: Chen's Empty Keg: Stormsnouts
	-- {quest:821} Chen's Empty Keg
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["{quest:821}: Stormsnouts"] = "",
	-- {area:1700} Agama'gor · {area:378} Camp Taurajo · {item:4895} Thunder Lizard Horn
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["Stormsnouts (18-19) roam the plains just west of {area:1700} and north of {area:378}: kill them for the {item:4895} on the way back north to the Crossroads."] = "",

	-- Step 97: The Crossroads
	-- {area:458} Gold Road · {npc:3448} Tonga Runetotem · {npc:3432} Mankrik · {npc:3428} Korran · {item:5075} Blood Shard · {npc:3430} Mangletooth · {area:378} Camp Taurajo
	["North up the {area:458} to the Crossroads: {npc:3448} at the south gate, {npc:3432} by the inn, {npc:3428} west of the north gate. Keep the {item:5075}: {npc:3430} takes it on the next stop in {area:378}."] = "Al norte por {area:458} hasta el Cruce: {npc:3448} en la puerta sur, {npc:3432} junto a la posada, {npc:3428} al oeste de la puerta norte. Guarda {item:5075}: {npc:3430} lo recibe en la próxima parada en {area:378}.",
	-- {npc:3448} Tonga Runetotem · {area:387} Lushwater Oasis · {npc:3396} Hezrul Bloodmark · {zone:1454} Orgrimmar
	-- plural, as words: Oasis Snapjaws = {npc:3461} Oasis Snapjaw
	["{npc:3448}: the Oasis Snapjaws at {area:387}, with {npc:3396} after the {zone:1454} trip"] = "{npc:3448}: los Quijafortes de oasis en {area:387}, con {npc:3396} después del viaje a {zone:1454}",
	-- {npc:3432} Mankrik · {quest:95774} Her Name Is Olgra · {quest:4921} Lost in Battle
	["{npc:3432} offers {quest:95774} once {quest:4921} is handed in"] = "{npc:3432} ofrece {quest:95774} una vez entregada {quest:4921}",
	-- {npc:3428} Korran · {quest:868} Egg Hunt · {zone:1413} The Barrens
	["{npc:3428}'s {quest:868} waits for this guide's last Crossroads stop: its eggs come on the next {zone:1413} guide's walk south, at about 25."] = "{quest:868} de {npc:3428} espera a la última parada en el Cruce de esta guía: sus huevos vienen en el camino al sur de la próxima guía de {zone:1413}, alrededor del nivel 25.",

	-- Step 98: Ishamuhale
	-- {area:392} Ratchet · {quest:882} Ishamuhale · {item:10338} Fresh Zhevra Carcass · {object:147538} Dead Tree
	-- was: ["{quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, then use it at the {object:147538} north-west of {area:392}, north of the road to the Crossroads, and be ready when he arrives."] = "{quest:882}, un gran raptor Solescama, solo acude a una presa fresca: saquea {item:10338} de una zhebra y úsalo en {object:147538}, al noroeste de {area:392} y al norte del camino al Cruce, y prepárate para cuando llegue."
	["Head east from the Crossroads toward {area:392}. {quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, lay it at the {object:147538} north-west of {area:392}, north of the road, and be ready when he arrives."] = "",
	-- {item:10338} Fresh Zhevra Carcass
	-- plural, as words: Zhevra Chargers = {npc:3426} Zhevra Charger
	["{item:10338}, from any zhevra; Zhevra Chargers graze around the tree"] = "{item:10338}, de cualquier zhebra; los destreros zhebra pastan alrededor del árbol",
	-- {object:147538} Dead Tree · {quest:882} Ishamuhale
	["At the {object:147538}: summons {quest:882}"] = "En {object:147538}: invoca a {quest:882}",

	-- Step 99: Ratchet
	-- {npc:3446} Mebok Mizzyrix · {object:19541} Deepmoss Eggs · {area:1076} Webwinder Path
	["{npc:3446}: {object:19541} along the {area:1076} at the end of this guide"] = "",

	-- Step 100: Brewmaster Drohn
	-- {npc:3292} Brewmaster Drohn · {area:392} Ratchet · {zone:1413} The Barrens
	["{npc:3292} stands beside the inn in {area:392}. Keep his next keg errand for the southern {zone:1413} in the next {zone:1413} guide."] = "",
	-- {npc:3292} Brewmaster Drohn · {item:4896} Kodo Liver · {item:4897} Thunderhawk Saliva Gland · {zone:1413} The Barrens
	-- plural, as words: Lightning Glands = {item:4898} Lightning Gland
	["{npc:3292}: Lightning Glands, {item:4896} and {item:4897} in southern {zone:1413}, next {zone:1413} guide"] = "",

	-- Step 101: Northwatch Hold: kill these as you meet them
	-- {area:385} Northwatch Hold
	["{area:385}: kill these as you meet them"] = "{area:385}: mata a estos según te los encuentres",
	-- {area:385} Northwatch Hold · {npc:3393} Captain Fairmount
	-- plural, as words: Theramore Marines = {npc:3385} Theramore Marine
	["South along the beach past the pirate camp to {area:385}, on the coast. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls.\nCareful: Each named target is linked to a healer and guards, and Fairmount has three extra marines with her. Killing the healer first makes the fight easier."] = "Al sur por la playa, pasando el campamento pirata, hasta {area:385}, en la costa. Los Marinos y las Valedoras de Theramore (15-16) sueltan las medallas; {npc:3393} (20) y los dos cañoneros (19) están en el torreón y en sus murallas.\nCuidado: Cada objetivo con nombre está vinculado a un sanador y a guardias, y Justamonta tiene tres marinos extra con ella. Matar primero al sanador facilita la pelea.",
	["On the top floor"] = "En el piso superior",
	["Upstairs"] = "Arriba",

	-- Step 102: Free From the Hold
	-- {npc:3465} Gilthares Firebough · {area:392} Ratchet
	["{npc:3465} is chained inside the hold. Talk to him to start the escort and stay close: Theramore soldiers attack on the way out. He walks you back to {area:392}."] = "{npc:3465} está encadenado dentro del bastión. Habla con él para iniciar la escolta y mantente cerca: los soldados de Theramore atacan en la salida. Te acompaña de vuelta a {area:392}.",

	-- Step 105: Ratchet: Wailing Caverns quests
	-- {area:392} Ratchet · {area:718} Wailing Caverns
	["{area:392}: {area:718} quests"] = "{area:392}: misiones de {area:718}",
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix · {npc:3665} Crane Operator Bigglefuzz · {npc:3396} Hezrul Bloodmark
	["Your {area:718} quests, if you have not taken them yet: {npc:3446} beside the WANTED poster, {npc:3665} on the dock by the flight master. The run is later in this guide, after {npc:3396}."] = "Tus misiones de {area:718}, si todavía no las tomaste: {npc:3446} junto al cartel de ¡Se busca!, {npc:3665} en el muelle junto al maestro de vuelo. El recorrido es más adelante en esta guía, después de {npc:3396}.",

	-- Step 106: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "Vuela a {area:1637}",
	-- {area:1637} Orgrimmar · {npc:16227} Bragok · {area:392} Ratchet
	["Train your level 20 ranks in {area:1637} now: fly from {npc:16227} in {area:392}, then hearth back to the Crossroads."] = "",

	-- Step 107: Orgrimmar
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:3354} is in the {object:172958}, {npc:5892} in the {object:172957}."] = "{npc:3354} está en {object:172958}, {npc:5892} en {object:172957}.",

	-- Step 108: Valley of Honor
	-- {quest:3923} Rilli Greasygob · {object:172958} Valley of Honor
	["{quest:3923} stands by the {object:172958}'s water, east of the Drag."] = "{quest:3923} está junto al agua de {object:172958}, al este de La Calada.",

	-- Step 109: Shenthul
	-- {quest:2458} Deep Cover · {npc:7233} Taskmaster Fizzule · {area:382} Sludge Fen
	["{quest:2458}: {npc:7233}, by the {area:382} on the next guide's walk north"] = "{quest:2458}: {npc:7233}, junto a {area:382}, en el camino al norte de la siguiente guía",

	-- Step 110: Orgrimmar class quests
	-- {zone:1454} Orgrimmar
	["{zone:1454} class quests"] = "Misiones de clase en {zone:1454}",
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits
	["{npc:6018} stands in the {object:172961} on the city's west side."] = "{npc:6018} está en {object:172961}, en el lado oeste de la ciudad.",

	-- Step 111: Gan'rul Bloodeye
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["The {object:172960} is the canyon under the {object:172982}."] = "{object:172960} es el cañón bajo {object:172982}.",
	-- {npc:5909} Cazul
	["{npc:5909}, a few steps away"] = "{npc:5909}, a unos pasos",

	-- Step 112: Ur'kyo
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits
	["{npc:6018} stands in the {object:172961}, on the city's west side."] = "{npc:6018} está en {object:172961}, en el lado oeste de la ciudad.",
	-- {npc:6018} Ur'kyo · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["{npc:6018}: {npc:4606} in the {zone:1458}, two guides on"] = "{npc:6018}: {npc:4606} en {zone:1458}, dos guías más adelante",

	-- Step 114: Thunder Bluff
	-- {npc:246344} Alodan the Hopeful · {area:1638} Thunder Bluff · {zone:1454} Orgrimmar · {area:378} Camp Taurajo · {zone:1412} Mulgore · {npc:2995} Tal
	["Train your level 20 ranks: {npc:246344} teaches Paladins in {area:1638}; {zone:1454} has no Paladin trainer. You have no flight path there yet: fly to {area:378}, head west through {zone:1412} and up a lift, and take the flight path from {npc:2995} on the central rise."] = "Entrena tus rangos de nivel 20: {npc:246344} entrena a los paladines en {area:1638}; {zone:1454} no tiene instructor de paladines. Todavía no tienes la ruta de vuelo ahí: vuela a {area:378}, ve al oeste por {zone:1412}, sube por un elevador y toma la ruta de vuelo con {npc:2995}, en la elevación central.",

	-- Step 116: The Great Cat Spirit
	-- {area:392} Ratchet · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:499} Cat Form · {spell:526} Cure Poison · {zone:1450} Moonglade · {npc:11798} Bunthen Plainswind
	-- was: ["Fly from the Crossroads to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and on to {area:392}."] = "Vuela del Cruce a {area:1638} y entrena tus rangos de nivel 20: {npc:3033} está en {area:1639}. {spell:499} y {spell:526} siguen en {zone:1450} en el mismo viaje; luego {npc:11798} te lleva de vuelta aquí y sigue hasta {area:392}."
	["Fly from {area:392} to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and you hearth to the Crossroads."] = "",

	-- Step 117: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["Cast {spell:18960}. {npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "Lanza {spell:18960}. {npc:11802} está en el piso de arriba de su edificio en {area:2361}: sube por dentro, la flecha no distingue los pisos.",

	-- Step 119: Moonglade
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "{npc:11802} está en el piso de arriba de su edificio en {area:2361}: sube por dentro, la flecha no distingue los pisos.",

	-- Step 120: Moonglade
	-- {npc:11802} Dendrite Starblaze · {npc:3033} Turak Runetotem
	["{npc:11802}: the welcome from {npc:3033}"] = "{npc:11802}: la bienvenida de {npc:3033}",

	-- Step 121: The Stormrage Barrow Dens
	-- {area:2363} Stormrage Barrow Dens
	["The {area:2363}"] = "{area:2363}",
	-- {npc:11957} Great Cat Spirit · {npc:272054} Avatar of Saeyleenan · {item:280680} Relic of the Silent Shadow
	-- plural, as words: Territorial Terrans = {npc:230558} Territorial Terran
	["Tauren: the {npc:11957} waits on the southern hill above the bridge. Skyborne: the {npc:272054} stands south of the twin bridges. Then the dens east of the lake: leave your form, click the statue at the entrance for five minutes of stealth, keep clear of the spirits inside and take one of each relic; the {item:280680} lies at the foot of the white cat statue. Careful: the spirits are Territorial Terrans (level 60) that kill whoever they see: stay off their paths, and click the statue again before the stealth runs out."] = "Tauren: {npc:11957} espera en la colina sur, sobre el puente. Cielonatos: {npc:272054} está al sur de los puentes gemelos. Luego, las guaridas al este del lago: sal de tu forma, haz clic en la estatua de la entrada para obtener cinco minutos de sigilo, mantente lejos de los espíritus de adentro y toma una reliquia de cada tipo; {item:280680} está al pie de la estatua del gato blanco. Cuidado: los espíritus son Terranos territoriales (nivel 60) que matan a quien vean: mantente fuera de sus rutas y haz clic en la estatua otra vez antes de que se acabe el sigilo.",

	-- Step 124: Fly to Ratchet
	-- {area:392} Ratchet · {npc:5901} Islen Waterseer
	["Fly to {area:392} for {npc:5901} on the hill south of town, then hearth back to the Crossroads."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "Maestro de vuelo de {zone:1454}",

	-- Step 125: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} waits on the hill south of {area:392}."] = "{npc:5901} espera en la colina al sur de {area:392}.",

	-- Step 126: The Crossroads
	-- {area:392} Ratchet
	["Back to the Crossroads (use your hearthstone if it is ready, or fly from {area:392})."] = "",

	-- Step 127: Gazrog
	-- {npc:3464} Gazrog
	["{npc:3464}, by the Crossroads' north gate"] = "{npc:3464}, junto a la puerta norte del Cruce",

	-- Step 130: Ken'zigla
	-- {npc:4197} Ken'zigla · {area:2539} Malaka'jin · {npc:3389} Regthar Deathgate
	["{npc:4197} lives in {area:2539}, the troll village just inside Stonetalon at the end of the road west from {npc:3389}."] = "{npc:4197} vive en {area:2539}, la aldea trol justo al entrar en Sierra Espolón, al final del camino hacia el oeste desde {npc:3389}.",

	-- Step 131: To Regthar Deathgate
	-- {npc:3389} Regthar Deathgate
	["To {npc:3389}"] = "Hacia {npc:3389}",

	-- Step 133: Hezrul Bloodmark
	-- {npc:3396} Hezrul Bloodmark · {area:387} Lushwater Oasis · {npc:3389} Regthar Deathgate · {npc:3448} Tonga Runetotem
	-- plural, as words: Oasis Snapjaws = {npc:3461} Oasis Snapjaw
	["{npc:3396} leads the Kolkar on the west shore of {area:387}, south of {npc:3389}. He walks that shore, from about 46,36 in the north to 46,42 in the south: if he isn't at the arrow, follow the shore until you meet him. Hand his head to {npc:3389} on your last Crossroads stop. Oasis Snapjaws crawl in the oasis' water there: their shells are for {npc:3448}."] = "{npc:3396} dirige a los Kolkar en la orilla oeste de {area:387}, al sur de {npc:3389}. Recorre esa orilla, desde aproximadamente 46,36 en el norte hasta 46,42 en el sur: si no está donde marca la flecha, sigue la orilla hasta encontrarlo. Entrega su cabeza a {npc:3389} en tu última parada en el Cruce. Ahí, los Quijafortes de oasis se arrastran en el agua del oasis: sus caparazones son para {npc:3448}.",

	-- Step 134: Nalpak and Ebru
	-- {npc:5767} Nalpak · {npc:5768} Ebru
	["{npc:5767} and {npc:5768}"] = "{npc:5767} y {npc:5768}",
	-- {area:718} Wailing Caverns · {npc:5767} Nalpak · {npc:5768} Ebru
	["For your {area:718} run: {npc:5767} and {npc:5768} stand in a hidden cave in the rocks above the entrance, at the north end of the oasis' west shore: climb up from the west side. Follow the arrow up."] = "Para tu recorrido por {area:718}: {npc:5767} y {npc:5768} están en una cueva oculta en las rocas encima de la entrada, en el extremo norte de la orilla oeste del oasis: sube por el lado oeste. Sigue la flecha hacia arriba.",

	-- Step 135: Wailing Caverns
	-- {area:718} Wailing Caverns · {npc:3396} Hezrul Bloodmark · {area:387} Lushwater Oasis · {npc:5767} Nalpak · {npc:3655} Mad Magglish · {item:5334} 99-Year-Old Port · {npc:5768} Ebru · {item:6464} Wailing Essence · {npc:3678} Disciple of Naralex · {npc:3654} Mutanus the Devourer · {item:10441} Glowing Shard · {area:392} Ratchet · {npc:8418} Falla Sagewind
	["{area:718} is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its mouth is just north of {npc:3396}'s shore, at the north end of {area:387}, under {npc:5767}'s cave.\nIn the caves before the portal: {npc:3655}, stealthed, with the {item:5334} (he moves between a few spots and comes back slowly: leave him if he's gone). Inside: the Deviates for {npc:5768}, and their hides for {npc:5767} (they drop rarely: one run may not be enough, so leave the rest for another run), {item:6464} from the Ectoplasms. After the four Fanglords, the {npc:3678} at the entrance leads you to Naralex: {npc:3654} drops the {item:10441}: its quest (someone in {area:392}, then {npc:8418} above the caverns) is not on this route; the Dungeons page's hand-in guide takes it."] = "{area:718} es una mazmorra para un grupo de cinco, de nivel 17 a 24 más o menos, y un recorrido completo dura cerca de una hora. Su boca está justo al norte de la orilla de {npc:3396}, en el extremo norte de {area:387}, debajo de la cueva de {npc:5767}.\nEn las cuevas antes del portal: {npc:3655}, en sigilo, con {item:5334} (se mueve entre unos pocos puntos y tarda en volver: déjalo si no está). Adentro: los descarriados para {npc:5768}, y sus pieles para {npc:5767} (caen rara vez: puede que un recorrido no baste, así que deja el resto para otro), {item:6464} de los ectoplasmas. Después de los cuatro Señores de los Colmillos, el {npc:3678} de la entrada te lleva hasta Naralex: {npc:3654} suelta {item:10441}: su misión (alguien en {area:392}, luego {npc:8418} encima de las cavernas) no está en esta ruta; la toma la guía de entregas de la página Calabozos.",
	-- {item:6464} Wailing Essence
	["{item:6464}: the Ectoplasms"] = "{item:6464}: los ectoplasmas",

	-- Step 136: Nalpak
	["Back out of the caverns and up to the cave above the entrance."] = "Sal de las cavernas y sube a la cueva que está encima de la entrada.",

	-- Step 138: Olgra's Adornments
	-- {area:458} Gold Road · {area:378} Camp Taurajo · {item:277277} Olgra's Adornments · {npc:3432} Mankrik
	-- plural, as words: Razormane Raiders = {npc:268624} Razormane Raider
	["On the way back down the {area:458} to {area:378}: the Razormane Raiders among the Bristleback camps, either side of the road north of the camp, carry {item:277277}. Hand them to {npc:3432} on your last Crossroads stop."] = "De regreso por {area:458} hacia {area:378}: los Asaltantes Crines de Acero entre los campamentos Lomopelo, a ambos lados del camino al norte del campamento, llevan {item:277277}. Entrégaselos a {npc:3432} en tu última parada en el Cruce.",

	-- Step 139: Camp Taurajo
	-- {area:458} Gold Road · {area:378} Camp Taurajo
	["Down the {area:458} to {area:378} again."] = "Baja otra vez por {area:458} hasta {area:378}.",
	-- {npc:12696} Senani Thunderheart · {zone:1440} Ashenvale
	["Keep it: {npc:12696} in {zone:1440}, next guide"] = "Guárdala: {npc:12696} en {zone:1440}, siguiente guía",
	-- {npc:6394} Ruga Ragetotem
	["{npc:6394}, inside"] = "{npc:6394}, adentro",

	-- Step 141: Grunt Dogran
	["Dogran is chained up in the quilboar camp west of the road."] = "Dogran está encadenado en el campamento de jabaespines al oeste del camino.",
	-- {npc:5875} Gan'rul Bloodeye · {zone:1454} Orgrimmar
	["Keep it: {npc:5875} in {zone:1454}, on the next guide's {zone:1454} stop"] = "Guárdala: {npc:5875} en {zone:1454}, en la parada en {zone:1454} de la siguiente guía",

	-- Step 142: Enraged Thunder Lizards
	-- {area:378} Camp Taurajo · {quest:884} Owatanka
	["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard (level 24), roams among them: his Tailspike starts a quest. Leave him alone below level 23."] = "Los Tronatestas pastan en las llanuras justo al sur de {area:378}. {quest:884}, un lagarto del trueno azul (nivel 24), deambula entre ellos: su púa caudal inicia una misión. No lo ataques si eres de nivel inferior a 23.",

	-- Step 143: Jorn Skyseer
	-- {quest:1824} Trial at the Field of Giants · {npc:6394} Ruga Ragetotem
	-- plural, as words: Silithid Mounds = {object:3685} Silithid Mound
	["Warriors: take {quest:1824} from {npc:6394} now: it runs for 30 minutes from the accept. The antennae come first, at the Silithid Mounds south of the camp, then straight back to {npc:6394}; the thunderhawks after."] = "Guerreros: toma {quest:1824} con {npc:6394} ahora: dura 30 minutos desde que la aceptas. Primero las antenas, en los Montículos de silítidos al sur del campamento, y luego regresa directo con {npc:6394}; los halcones trueno, después.",

	-- Step 144: Twitching Antennae
	["Twitching Antennae"] = "Antenas temblorosas",
	-- {area:390} Field of Giants · {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem · {npc:4196} Silithid Swarm · {npc:5781} Silithid Creeper Egg · {npc:3253} Silithid Harvester
	-- plural, as words: Silithid Swarmers = {npc:3252} Silithid Swarmer · Silithid Mounds = {object:3685} Silithid Mound · Silithid Creepers = {npc:3250} Silithid Creeper
	["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the Silithid Mounds in the {area:390}, south of {area:378}, until you have five, then take them straight to {npc:6394} in {area:378}, before the thunderhawks. Careful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds; Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds. A {npc:3253} (24, rare) also wanders the mounds: leave it."] = "Las antenas desaparecen quince minutos después de caer: mata enjambristas y trepadores silítidos en los Montículos de silítidos de {area:390}, al sur de {area:378}, hasta tener cinco, y luego llévalas directo con {npc:6394} en {area:378}, antes de los halcones trueno. Cuidado: los enjambristas silítidos (nivel 21-22) lanzan {npc:4196} dentro y fuera de combate, lo que atrae varios bichos pequeños; los trepadores silítidos (nivel 20-21) lanzan {npc:5781} periódicamente en combate, lo que genera bichos adicionales. Un {npc:3253} (24, rara) también deambula por los montículos: déjalo.",
	["Twitching Antennae from the silithid"] = "Antenas agitadas de los silítidos",

	-- Step 145: Ruga Ragetotem
	-- {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem
	["Back north into {area:378} before the antennae fade: {npc:6394} is inside."] = "De vuelta al norte, a {area:378}, antes de que las antenas se desvanezcan: {npc:6394} está adentro.",

	-- Step 146: Cry of the Thunderhawk
	-- plural, as words: Thunderhawk Cloudscrapers = {npc:3424} Thunderhawk Cloudscraper
	["Thunderhawk Cloudscrapers circle over the plains south of the camp."] = "Los Desechanubes Halcón Trueno sobrevuelan las llanuras al sur del campamento.",

	-- Step 147: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo
	["{npc:5899}'s hut is on the ridge above the quilboar watering hole, south of {area:378}."] = "La choza de {npc:5899} está en la loma sobre el abrevadero de los jabaespines, al sur de {area:378}.",
	-- {item:7766} Empty Brown Waterskin
	["Fill the {item:7766} at the quilboar watering hole"] = "Llena {item:7766} en el abrevadero de los jabaespines",
	-- {object:107045} Spring Well · {area:272} Tarren Mill · {area:287} Hillsbrad
	["Keep it: the {object:107045} is beside {area:272}, on the {area:287} guide"] = "Guárdala: {object:107045} está junto a {area:272}, en la guía de {area:287}",

	-- Step 148: Camp Taurajo
	-- {area:378} Camp Taurajo
	["Back north into {area:378} on the way to the Crossroads: Jorn takes the thunderhawk wings."] = "De vuelta al norte, a {area:378}, de camino al Cruce: Jorn recibe las alas de halcón trueno.",

	-- Step 149: The Crossroads
	-- {area:458} Gold Road · {npc:3448} Tonga Runetotem · {npc:3432} Mankrik · {npc:3428} Korran
	["North up the {area:458} to the Crossroads: {npc:3448} at the south gate, {npc:3432} by the inn, {npc:3428} west of the north gate."] = "Al norte por {area:458} hasta el Cruce: {npc:3448} en la puerta sur, {npc:3432} junto a la posada, {npc:3428} al oeste de la puerta norte.",
	-- {npc:3428} Korran · {quest:868} Egg Hunt · {zone:1413} The Barrens · {area:378} Camp Taurajo
	["{npc:3428}, west of the north gate: keep {quest:868}, its eggs lie on the next {zone:1413} guide's walk south from {area:378}, at about 25"] = "{npc:3428}, al oeste de la puerta norte: conserva {quest:868}, sus huevos están en el recorrido hacia el sur desde {area:378} de la siguiente guía de {zone:1413}, alrededor del nivel 25",

	-- Step 150: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze
	["{npc:5878} camps beside the road east of the Crossroads."] = "{npc:5878} acampa junto al camino al este del Cruce.",
	-- {quest:1838} Brutal Armor · {area:1717} Razorfen Kraul
	["He offers {quest:1838} next (1838, level 30): it needs {area:1717} and sends you all over Kalimdor and the Eastern Kingdoms. The Warrior class guide {quest:1838} covers it."] = "Después ofrece {quest:1838} (1838, nivel 30): requiere {area:1717} y te envía por todo Kalimdor y los Reinos del Este. La guía de clase de guerrero {quest:1838} la cubre.",

	-- Step 152: Counterattack!
	-- {npc:3389} Regthar Deathgate · {npc:9456} Warlord Krom'zar
	["Speak to {npc:3389} again to start the attack: the Kolkar charge the bunkers just west of him in waves. Fight beside the grunts until {npc:9456} (elite, 20) arrives with two bodyguards, usually from the south, then click the banner over his body."] = "Habla otra vez con {npc:3389} para iniciar el ataque: los Kolkar cargan contra los búnkeres justo al oeste de él en oleadas. Pelea junto a los gruñones hasta que llegue {npc:9456} (élite, 20) con dos guardaespaldas, normalmente desde el sur, y luego haz clic en el estandarte sobre su cuerpo.",

	-- Step 153: Seereth Stonebreak's camp
	-- {npc:4049} Seereth Stonebreak
	["{npc:4049}'s camp"] = "Campamento de {npc:4049}",

	-- Step 154: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak · {npc:11857} Makaba Flathoof
	["{npc:4049} and {npc:11857} share the camp on the road west to Stonetalon."] = "{npc:4049} y {npc:11857} comparten el campamento en el camino al oeste hacia Sierra Espolón.",
	-- {npc:4049} Seereth Stonebreak · {area:461} Windshear Crag
	["{npc:4049}: the Venture loggers at {area:461}"] = "{npc:4049}: los leñadores de Ventura y Cía. en {area:461}",

	-- Step 155: Grimtotem camp
	["Grimtotem camp"] = "Campamento Tótem Siniestro",
	-- {npc:11857} Makaba Flathoof
	["The Grimtotem camp is just north of {npc:11857}, a short walk off the road: Ruffians and Mercenaries stand among the tents."] = "El campamento Tótem Siniestro está justo al norte de {npc:11857}, a poca distancia del camino: los rufianes y mercenarios están entre las tiendas.",

	-- Step 156: Makaba Flathoof
	-- {npc:11857} Makaba Flathoof
	["Back down to {npc:11857}."] = "De vuelta abajo, con {npc:11857}.",
	-- {npc:11858} Grundig Darkcloud · {area:1076} Webwinder Path
	["{npc:11858} waits up the {area:1076}"] = "{npc:11858} espera subiendo por {area:1076}",

	-- Step 157: To Malaka'jin
	-- {area:2539} Malaka'jin
	["To {area:2539}"] = "Hacia {area:2539}",

	-- Step 158: Malaka'jin
	-- {npc:4049} Seereth Stonebreak · {area:2539} Malaka'jin
	["Follow the road on west from {npc:4049} into Stonetalon. The troll village of {area:2539} sits at the entrance of the canyon."] = "Sigue el camino al oeste desde {npc:4049} hacia Sierra Espolón. La aldea trol de {area:2539} está en la entrada del cañón.",
	-- {npc:12816} Xen'Zilla · {area:1076} Webwinder Path
	["{npc:12816}: the spiders along the {area:1076}"] = "{npc:12816}: las arañas a lo largo de {area:1076}",

	-- Step 159: Webwinder Path: kill these as you meet them
	-- {area:1076} Webwinder Path
	["{area:1076}: kill these as you meet them"] = "{area:1076}: mata a estos según te los encuentres",
	-- {area:2539} Malaka'jin · {npc:11858} Grundig Darkcloud · {object:19541} Deepmoss Eggs · {npc:3446} Mebok Mizzyrix
	-- plural, as words: Grimtotem Brutes = {npc:11912} Grimtotem Brute · Deepmoss Creepers = {npc:4005} Deepmoss Creeper
	-- was: ["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up."] = "Al norte por el camino desde {area:2539}: {npc:11858} y sus brutos Tótem Siniestro ocupan la curva del camino, y los trepadores y escupevenenos Musgondo acechan en las telarañas a ambos lados del sendero hasta arriba."
	["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up. Pick up {object:19541} among the webs for {npc:3446} as you go."] = "",
	-- {object:19541} Deepmoss Eggs · {area:1076} Webwinder Path
	["{object:19541}, along the eastern {area:1076} clear of Besseleth"] = "",

	-- Step 160: Ziz Fizziks
	-- {area:1076} Webwinder Path · {quest:1483} Ziz Fizziks · {area:461} Windshear Crag
	["The road climbs north as the {area:1076}. {quest:1483} has a hut where the road forks east to {area:461}."] = "El camino sube al norte como {area:1076}. {quest:1483} tiene una choza donde el camino se bifurca al este hacia {area:461}.",
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}, adentro",

	-- Step 161: Windshear Crag
	-- {area:461} Windshear Crag
	["East of Ziz, the Venture Company is clear-cutting {area:461}; one of the Operators carries the blueprints."] = "Al este de Ziz, Ventura y Cía. está talando {area:461}; uno de los operarios lleva los planos.",
	-- plural, as words: Venture Co. Loggers = {npc:3989} Venture Co. Logger
	["Venture Co. Loggers, all over the clear-cut"] = "Madereros de Ventura y Cía., por toda la zona talada",

	-- Step 162: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} on the east side of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "Defender a {npc:4276} es difícil en solitario a este nivel: se recomienda agruparse, busca gente para hacerlo. Omítelo si estás solo.\n{npc:4276} mina en el fondo de {area:2160}, en el lado este del risco, pasando a sus kóbolds (niveles 19-23). Habla con él y mantenlo con vida durante cinco minutos mientras mina: una docena o más de kóbolds lo atacan en oleadas, primero los de cuerpo a cuerpo y luego los lanzahechizos, y los kóbolds de la mina reaparecen en la pelea. Si muere, la misión fracasa.",
	-- {npc:4276} Piznik
	["{npc:4276}, below ground"] = "{npc:4276}, bajo tierra",

	-- Step 163: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, adentro",

	-- Step 164: Ziz Fizziks
	-- {npc:4201} Ziz Fizziks · {npc:3442} Sputtervalve · {area:392} Ratchet · {zone:1413} The Barrens
	["{npc:4201}: for {npc:3442}, beside {area:392}'s flight master at the end of the {zone:1413} & Stonetalon guide"] = "{npc:4201}: para {npc:3442}, junto al maestro de vuelo de {area:392}, al final de la guía de {zone:1413} y Sierra Espolón",

	-- Step 165: Kaya Flathoof
	-- {area:1076} Webwinder Path · {npc:11856} Kaya Flathoof · {npc:11858} Grundig Darkcloud · {area:2538} Camp Aparaje
	["On the way back down the {area:1076}, {npc:11856} is held in {npc:11858}'s hut at the bend in the road. Once you take her quest she walks straight off south-east to {area:2538}, the burned village, without waiting: stay close, or the quest fails.\nCareful: Three Grimtotems ambush her at the burned village and go for her, not you: pull them off her and kill their caster quickly."] = "De regreso, bajando por {area:1076}, {npc:11856} está retenida en la choza de {npc:11858}, en la curva del camino. En cuanto aceptas su misión, camina directo al sureste hacia {area:2538}, la aldea quemada, sin esperarte: mantente cerca o la misión fallará.\nCuidado: tres Tótem Siniestro la emboscan en la aldea quemada y van por ella, no por ti: aléjalos de ella y mata rápido a su lanzador de hechizos.",
	-- {npc:11856} Kaya Flathoof · {npc:11858} Grundig Darkcloud
	["{npc:11856}, inside {npc:11858}'s hut"] = "{npc:11856}, dentro de la choza de {npc:11858}",

	-- Step 166: Malaka'jin
	-- {area:2539} Malaka'jin · {npc:12816} Xen'Zilla
	["West from the burned village to {area:2539}: {npc:12816} stands just outside it, before the village."] = "Al oeste desde la aldea quemada hasta {area:2539}: {npc:12816} está justo afuera, antes de la aldea.",

	-- Step 168: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak · {npc:11857} Makaba Flathoof
	["East along the road to {npc:4049} and {npc:11857}'s camp, on the way back out of Stonetalon."] = "Al este por el camino hasta el campamento de {npc:4049} y {npc:11857}, de salida de Sierra Espolón.",
	-- {npc:4049} Seereth Stonebreak · {quest:1063} The Elder Crone · {zone:1456} Thunder Bluff
	["{npc:4049}: {quest:1063}, Magatha in {zone:1456}, on the {zone:1456} stop ahead"] = "",
	-- {npc:11857} Makaba Flathoof · {npc:11864} Tammra Windfield · {area:460} Sun Rock Retreat · {zone:1413} The Barrens
	["{npc:11857}: keep it, {npc:11864} at {area:460} in the {zone:1413} & Stonetalon guide"] = "{npc:11857}: guárdala, {npc:11864} en {area:460}, en la guía de {zone:1413} y Sierra Espolón",
	-- {zone:1413} The Barrens · {area:1703} Mor'shan Rampart · {zone:1440} Ashenvale
	["The next guide goes north-east across the {zone:1413} to the {area:1703} and {zone:1440}."] = "La siguiente guía va al noreste a través de {zone:1413} hasta {area:1703} y {zone:1440}.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At the {area:2362}"] = "En {area:2362}",
	-- ["Back down the beach, past the pirate camp: the crate of boots and the fragile crate with the lens sit at its south end."] = "De vuelta playa abajo, pasando el campamento pirata: la caja de botas y la caja frágil con la lente están en su extremo sur.",
	-- ["Back east over the bridge and up the trail to {npc:5900}'s shrine again. {npc:5900} makes {item:6636} from the tar and pouch. Use it by the brazier next to him to reveal the {npc:5893}, kill it for the {item:6655}, then place the ember in the brazier."] = "De vuelta al este por el puente y sube por el sendero hasta el santuario de {npc:5900} otra vez. {npc:5900} hace {item:6636} con el alquitrán y la bolsa. Úsalo junto al brasero a su lado para revelar a {npc:5893}, mátala para obtener {item:6655} y luego coloca la brasa en el brasero.",
	-- ["Back north into {area:378} before the antennae fade: {npc:6394} is inside."] = "Regresa al norte a {area:378} antes de que se desvanezcan las antenas: {npc:6394} está adentro.",
	-- ["Back north into {area:378} on the way to the Crossroads: {npc:3387} takes the thunderhawk wings."] = "Regresa al norte a {area:378} de camino al Cruce: {npc:3387} recibe las alas de halcón trueno.",
	-- ["Back to the Razormane camp. Geomancers and Defenders hold its eastern half; {npc:3438} walks among them."] = "De vuelta al campamento Crines de Acero. Las geománticas y los defensores ocupan su mitad este; {npc:3438} camina entre ellos.",
	-- ["Back west along the road."] = "De vuelta al oeste por el camino.",
	-- ["Back west to the road and over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together."] = "De vuelta al oeste hasta el camino y cruza el puente de {area:814}: {area:379} está justo encima, del lado de {zone:1413}. {npc:3337}, {quest:809} y {npc:5810} están juntos.",
	-- ["Bristleback Geomancers"] = "Geománticas Erizapúas",
	-- ["Burning Blade Cultists hold {area:1898} in northern {area:14}; they drop the {item:6652}. The {item:5026} comes from the Razormane on your next visit to their camp."] = "Los cultores Filo Ardiente ocupan {area:1898}, en el norte de {area:14}; sueltan {item:6652}. {item:5026} lo sueltan los Crines de Acero en tu próxima visita a su campamento.",
	-- ["Burning Blade Cultists hold {area:1898} in northern {zone:1411}; they drop the {item:6652}. The {item:5026} comes from the Razormane on your next visit to their camp."] = "Los cultores Filo Ardiente ocupan {area:1898}, en el norte de {zone:1411}; sueltan {item:6652}. {item:5026} lo sueltan los Crines de Acero en tu próxima visita a su campamento.",
	-- ["East from {npc:261366} toward the {area:382}: {npc:9316} stands at the camp on the road north of the Crossroads."] = "Al este desde {npc:261366} hacia {area:382}: {npc:9316} está en el campamento del camino al norte del Cruce.",
	-- ["East to the beach, at the south end of the pirate camp: the crate of boots and the fragile crate with the lens sit there, a short walk north of {area:385}."] = "Al este, hasta la playa, en el extremo sur del campamento pirata: la caja de botas y la caja frágil con la lente están ahí, a poca distancia al norte de {area:385}.",
	-- ["East to the {area:1703}; {npc:9316} stands at the camp just south of it."] = "Al este, a {area:1703}; {npc:9316} está en el campamento justo al sur.",
	-- ["East to {area:392}, on the coast."] = "Al este, a {area:392}, en la costa.",
	-- ["Fly back to the Crossroads; the road west to Stonetalon starts at {npc:3389}'s bunkers."] = "Vuela de vuelta al Cruce; el camino al oeste hacia Sierra Espolón empieza en los búnkeres de {npc:3389}.",
	-- ["Fly from the Crossroads to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and on to {area:392}."] = "Vuela del Cruce a {area:1638} y entrena tus rangos de nivel 20: {npc:3033} está en {area:1639}. {spell:499} y {spell:526} siguen en {zone:1450} en el mismo viaje; luego {npc:11798} te lleva de vuelta aquí y sigue hasta {area:392}.",
	-- ["Fly from {zone:1456} on to {area:392}."] = "Vuela de {zone:1456} hasta {area:392}.",
	-- ["Fly on to {area:392} from Doras on the tower in the {object:172982}."] = "Sigue en vuelo hasta {area:392} desde Doras, en la torre de {object:172982}.",
	-- ["Fly to {area:1638} to train: {npc:3033} is on {area:1639}."] = "Vuela a {area:1638} para entrenar: {npc:3033} está en {area:1639}.",
	-- ["Follow the road east to the outpost above the {area:814}."] = "Sigue el camino al este hasta el puesto sobre {area:814}.",
	-- ["Follow the road south-east to {area:392} on the coast."] = "Sigue el camino al sureste hasta {area:392}, en la costa.",
	-- ["Follow the road south-east to {area:392} on the coast: {npc:3391} and {npc:7161} at the north end of town, {npc:3442} and {npc:16227}, {npc:3446} and the {object:3972} poster, then {quest:1492} on the dock on the way out south."] = "Sigue el camino al sureste hasta {area:392}, en la costa: {npc:3391} y {npc:7161} en el extremo norte del pueblo, {npc:3442} y {npc:16227}, {npc:3446} y el cartel de {object:3972}, y luego {quest:1492} en el muelle al salir hacia el sur.",
	-- ["Head north from the Crossroads to {area:384} and fill the {item:15842} at the {object:19464}, then back to {npc:3448} in the Crossroads. No {skill:182}? {npc:3490} beside him sells {item:2449}, three at a time until he restocks."] = "Ve al norte desde el Cruce hasta {area:384} y llena {item:15842} en {object:19464}, luego vuelve con {npc:3448} en el Cruce. ¿No tienes {skill:182}? {npc:3490}, a su lado, vende {item:2449}, de a tres hasta que repone.",
	-- ["In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates sit at its eastern end.\nPlainstriders here count toward the beaks.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "En el campamento, los Buscaqua y Tejespinas ocupan la mitad oeste, y los Cazadores, el centro; las cajas de suministros están en su extremo este.\nLos Zancudos de llanura de aquí cuentan para los picos.\nCuidado: los Comecarnes y Rabiosos Crines de Acero (18-19) son élites; están en el noreste del campamento, junto a las cajas de suministros: atrae a los jabaespines lejos de ellos de uno en uno.",
	-- ["Keep it: {quest:3923} stands outside {zone:1454}; a later guide hands it in"] = "Guárdala: {quest:3923} está a las afueras de {zone:1454}; una guía posterior la entrega",
	-- ["Kolkar Wranglers and Stormers hold the camps south of {npc:3389}."] = "Los retadores y agitadoras Kolkar ocupan los campamentos al sur de {npc:3389}.",
	-- ["Kolkar camps"] = "Campamentos Kolkar",
	-- ["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}, then west over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together."] = "Sal de {zone:1454} por la puerta principal y sigue el camino al sur a través de {zone:1411}, luego al oeste por el puente de {area:814}: {area:379} está justo encima, del lado de {zone:1413}. {npc:3337}, {quest:809} y {npc:5810} están juntos.",
	-- ["Level 20"] = "Nivel 20",
	-- ["North to the {area:383}. {npc:3682} camps below the hills; {npc:261366}, the hermit on the ridge behind him, has work for you only once {npc:3682} sends you up."] = "Al norte, hasta {area:383}. {npc:3682} acampa al pie de las colinas; {npc:261366}, el ermitaño de la loma detrás de él, solo tiene trabajo para ti cuando {npc:3682} te envía arriba.",
	-- ["North to the {area:383}: {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "Al norte, a {area:383}: {quest:876} guía a las Arpías Alabruja en las colinas del oeste.\nCuidado: el camino de entrada pasa junto a Emboscadas de arpías sigilosas y a un arpía de élite que patrulla.",
	-- ["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up."] = "Al norte por el camino desde {area:2539}: {npc:11858} y sus brutos Tótem Siniestro ocupan la curva del camino, y los trepadores y escupevenenos Musgondo acechan en las telarañas a ambos lados del sendero hasta arriba.",
	-- ["Oasis Snapjaws crawl around {area:387}, south-west of the {area:380}, and around the {area:388}."] = "Los Quijafortes de oasis ({npc:3461}) se arrastran alrededor de {area:387}, al suroeste de {area:380}, y alrededor de {area:388}.",
	-- ["On the way east to {quest:881}: Sunscale Scytheclaws prowl the plains east of the {area:383}; any of them can drop an {item:5055} for {npc:3446} in {area:392}."] = "De camino al este hacia {quest:881}: los segadores Solescama merodean por las llanuras al este de {area:383}; cualquiera puede soltar {item:5055} para {npc:3446} en {area:392}.",
	-- ["Over the {area:814} bridge below {area:379} and south along the {zone:1411} bank to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "Cruza el puente de {area:814} bajo {area:379} y ve al sur por la orilla de {zone:1411} hasta donde un sendero estrecho sube la montaña: {npc:5900} cuida el santuario de la cima. Cuidado con los bordes al subir, y baja por el mismo sendero.",
	-- ["Plainstriders and Sunscale raptors roam the plains all around the {area:380}, thickest to the north."] = "Los zancudos de llanura y los raptores Solescama deambulan por las llanuras alrededor de {area:380}, sobre todo al norte.",
	-- ["Plainstriders and raptors"] = "Zancudos y raptores",
	-- ["Raptor nests"] = "Nidos de raptor",
	-- ["Savannah Patriarchs roam the plains east of the hills, and the Sprung Traps lie among them. {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "Los Patriarcas de la sabana recorren las llanuras al este de las colinas, y las Trampas activadas están entre ellos. {quest:876} dirige a las arpías Alabruja en las colinas al oeste.\nCuidado: La ruta de entrada pasa junto a emboscadoras arpías sigilosas y una arpía élite que patrulla.",
	-- ["South of Camp Taurajo, the Silithid Mounds dot the {area:390}; the eggs lie in them, and Silithid Swarmers come out to defend them.\nCareful: Silithid Swarmers in the area release many tiny adds that interrupt spells; damage shields such as Thorns kill them in one hit."] = "Al sur de Campamento Taurajo, los Montículos de silítidos salpican {area:390}; los huevos están en ellos, y los enjambradores silítidos salen a defenderlos.\nCuidado: Los enjambradores silítidos de la zona liberan muchos bichos diminutos que interrumpen hechizos; los escudos de daño como Espinas los matan de un golpe.",
	-- ["South to {npc:3389}'s watch post on the Kolkar border."] = "Al sur, al puesto de vigilancia de {npc:3389} en la frontera Kolkar.",
	-- ["South-east of the Crossroads. Test the seeds at the bubbling fissure on the oasis' east bank; {npc:3448} takes the result on the next Crossroads stop, so carry on north-west to the {area:383} from here."] = "Al sureste del Cruce. Prueba las semillas en la fisura burbujeante de la orilla este del oasis; {npc:3448} recibe el resultado en la próxima parada en el Cruce, así que sigue desde aquí al noroeste hasta {area:383}.",
	-- ["South-east of the {area:380}. Test the seeds at the bubbling fissure on the oasis' east bank."] = "Al sureste de {area:380}. Prueba las semillas en la fisura burbujeante de la orilla este del oasis.",
	-- ["South-west from {area:392} across the plains to the {area:1697}: the three nests sit together south-west of the oasis, and Sunscale Scytheclaws guard them. Each nest needs a {item:5165}: kill Sunscale raptors (most drop one) until you have three, then use a feather at each nest."] = "Al suroeste desde {area:392}, a través de las llanuras, hasta {area:1697}: los tres nidos están juntos al suroeste del oasis, y los segadores Solescama los vigilan. Cada nido necesita una {item:5165}: mata raptores Solescama (la mayoría suelta una) hasta tener tres y luego usa una pluma en cada nido.",
	-- ["Southsea beach"] = "Playa de los Mares del Sur",
	-- ["Still short of twelve? Sunscale Lashtails and Screechers roam the plains north-east of the Crossroads, on the way back south from {quest:881}'s lair."] = "¿Aún te faltan para doce? Los colazotes y chilladores Solescama recorren las llanuras al noreste del Cruce, de regreso al sur desde la guarida de {quest:881}.",
	-- ["Sunscale Scytheclaws hunt the plains around the {area:1697}; they drop the horns. {npc:3446} takes them when the escort brings you back to {area:392}.\nSouth-east toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "Los segadores Solescama cazan en las llanuras alrededor de {area:1697}; sueltan los cuernos. {npc:3446} los recibe cuando la escolta te lleva de vuelta a {area:392}.\nAl sureste, hacia la costa: la plata robada está en un nido de raptor al noroeste de {area:385}.",
	-- ["Sunscale raptors here count toward the heads."] = "Los raptores Solescama de aquí cuentan para las cabezas.",
	-- ["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. {npc:3432}'s wife lies at their north edge, on your way south. Leave the quilboar for now: {npc:3430} in {area:378} wants the same camps cleared. {quest:883}, a grey kodo, sometimes wanders here: his hoof starts a quest."] = "Los campamentos de jabaespines Lomopelo se extienden por las llanuras al norte de {area:378}, a ambos lados de {area:458}. La esposa de {npc:3432} yace en su borde norte, de camino al sur. Deja a los jabaespines por ahora: {npc:3430} en {area:378} quiere que despejes los mismos campamentos. {quest:883}, un kodo gris, a veces deambula por aquí: su pezuña inicia una misión.",
	-- ["The Savannah Prowlers hunt the plains between town and the Razormane camp to the east. In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates sit at its eastern end."] = "Los merodeadores de la sabana cazan en las llanuras entre el pueblo y el campamento Crines de Acero, al este. En el campamento, los buscaquas y tejespinas ocupan la mitad oeste, y los cazadores, el centro; las cajas de suministros están en su extremo este.",
	-- ["The Witchwing Slayers hold the western {area:383}; they wear the rings."] = "Las destripadoras Alabruja ocupan el oeste de {area:383}; llevan los anillos.",
	-- ["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the same mounds until you have five, then take them straight to {npc:6394} in {area:378}, before the thunderhawks.\nCareful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds. Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds."] = "Las antenas desaparecen quince minutos después de caer: mata enjambristas y trepadores silítidos en los mismos montículos hasta tener cinco, y luego llévalas directo con {npc:6394} en {area:378}, antes de los halcones trueno.\nCuidado: los enjambristas silítidos (nivel 21-22) lanzan {npc:4196} dentro y fuera de combate, lo que atrae varios bichos pequeños. Los trepadores silítidos (nivel 20-21) lanzan {npc:5781} periódicamente en combate, lo que genera bichos adicionales.",
	-- ["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the same mounds until you have five, then take them straight to {npc:6394} in {area:378}, before the thunderhawks. Careful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds; Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds. A {npc:3253} (24, rare) also wanders the mounds: leave it."] = "Las antenas desaparecen quince minutos después de caer: mata enjambradores y reptadores silítidos en los mismos montículos hasta tener cinco, luego llévalas directo a {npc:6394} en {area:378}, antes de los halcones trueno. Cuidado: Los enjambradores silítidos (nivel 21-22) lanzan {npc:4196} tanto dentro como fuera de combate, lo que trae varios enemigos pequeños; los reptadores silítidos (nivel 20-21) lanzan periódicamente {npc:5781} en combate, lo que genera enemigos adicionales. Un {npc:3253} (24, raro) también deambula por los montículos: déjalo.",
	-- ["The pirates camp on the beach south of {area:392}. The piles of complicated parts lie in the sand among them."] = "Los piratas acampan en la playa al sur de {area:392}. Los montones de piezas complicadas están en la arena entre ellos.",
	-- ["The pirates camp on the beach south of {area:392}: the piles of complicated parts lie in the sand among them, and {npc:3467} stands at the camp's southern end."] = "Los piratas acampan en la playa al sur de {area:392}: las pilas de piezas complicadas están en la arena entre ellos, y {npc:3467} está en el extremo sur del campamento.",
	-- ["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers."] = "Las Charcas del Olvido están justo al norte de {npc:3389}. Métete en el agua para explorarlas; los champiñones cargados para Helbrim crecen a su alrededor. Mata a todos los Kolkar que encuentres para conseguir brazales.",
	-- ["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers. {npc:3394} stands in the Kolkar camp west of the pools."] = "Los estanques están justo al norte de {npc:3389}. Métete en el agua para explorarlos; los Champiñones cargados para Helbrim crecen a su alrededor. Mata a todos los Kolkar que encuentres para conseguir los brazales. {npc:3394} está en el campamento Kolkar al oeste de los estanques.",
	-- ["The three nests sit together in the {area:1697} south-west of the oasis; Sunscale Scytheclaws guard them."] = "Los tres nidos están juntos en {area:1697}, al suroeste del oasis; los segadores Solescama los vigilan.",
	-- ["The thunder lizards across the river"] = "Los truenagartos al otro lado del río",
	-- ["The tool buckets with the slugs lie around the Venture Co. drill site in the {area:382}, east of {npc:9316}."] = "Los cubos de herramientas con los engranajes están alrededor del taladro de Ventura y Cía. en {area:382}, al este de {npc:9316}.",
	-- ["The {area:383}"] = "{area:383}",
	-- ["The {object:3972} poster: {npc:3467} comes on the next {area:392} stop too"] = "El cartel de {object:3972}: {npc:3467} también viene en la próxima parada en {area:392}",
	-- ["The {object:4141} stands at the Venture Co. research site west of the {area:382}. Close the three valves around the drill, use the console again, then take the {item:5089} from {npc:3471} beside it."] = "{object:4141} está en el sitio de investigación de Ventura y Cía., al oeste de {area:382}. Cierra las tres válvulas alrededor del taladro, vuelve a usar la consola y luego toma {item:5089} de {npc:3471}, a su lado.",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:209797} (level 20 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Son enemigos élite: se recomienda agruparse, busca gente para hacerlo. {npc:209797} (élite de nivel 20) necesita un grupo de 2. Omítelo si estás solo: la ruta te hace recuperar esa experiencia matando enemigos.",
	-- ["Thun'grim camps beside the road from the {area:380} to {area:392}. The {object:58369} sits in the south of the Razormane camp just north of him."] = "Thun'grim acampa junto al camino de {area:380} a {area:392}. {object:58369} está en el sur del campamento Crines de Acero, justo al norte de él.",
	-- ["Thunder Lizards and Lightning Hides graze just across the bridge below {area:379}."] = "Los truenagartos y lomorrayos pastan justo al otro lado del puente, bajo {area:379}.",
	-- ["Thunder Lizards and Lightning Hides graze just across the bridge below {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Los truenagartos y lomorrayos pastan justo al otro lado del puente, bajo {area:379}.\nCuidado: Halikor, un élite de nivel 12, recorre {area:369} entre los lagartos: ubícalo antes de atraer.",
	-- ["Thunder lizards across the river"] = "Truenagartos al otro lado del río",
	-- ["Thunderhawk Cloudscrapers circle over the plains south of the camp."] = "Los Desechanubes Halcón Trueno sobrevuelan las llanuras al sur del campamento.",
	-- ["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard, roams among them: his Tailspike starts a quest."] = "Los Tronatestas pastan en las llanuras justo al sur de {area:378}. {quest:884}, un lagarto del trueno azul, deambula entre ellos: su púa caudal inicia una misión.",
	-- ["Train your level 20 ranks in {area:1637} now: fly from {npc:3615} on the Crossroads' tower."] = "Entrena ahora tus rangos de nivel 20 en {area:1637}: vuela desde {npc:3615}, en la torre del Cruce.",
	-- ["Walk back south to the {area:380}. The next guide starts here and takes you to {zone:1454} and the zeppelin to {zone:1420}."] = "Regresa al sur hasta {area:380}. La siguiente guía empieza aquí y te lleva a {zone:1454} y al zepelín a {zone:1420}.",
	-- ["Walk back west along the road to the {area:380}."] = "Regresa al oeste por el camino hasta {area:380}.",
	-- ["Warriors: take {quest:1824} from {npc:6394} now: it runs for 30 minutes from the accept. The eggs and the antennae come first, at the same mounds, then straight back to {npc:6394}; the thunderhawks after."] = "Guerreros: toma {quest:1824} con {npc:6394} ahora: dura 30 minutos desde que la aceptas. Primero los huevos y las antenas, en los mismos montículos, y luego regresa directo con {npc:6394}; los halcones trueno, después.",
	-- ["West from the mine to {npc:9316}'s camp, then south down the road to the Crossroads."] = "Al oeste desde la mina hasta el campamento de {npc:9316}, luego al sur por el camino hasta el Cruce.",
	-- ["West to the {area:383}. The Witchwing harpies nest all over them; any of them can drop a talon. {quest:819} lies in their hills."] = "Al oeste, a {area:383}. Las arpías Alabruja anidan por todas partes; cualquiera puede soltar una garra. {quest:819} está en sus colinas.",
	-- ["West to the {area:383}. The Witchwing harpies nest all over them; any of them can drop a talon. {quest:819} lies in their hills. Savannah Prowlers hunt the plains between {npc:3389} and the hills: take their claws on the way.\nCareful: There are 2 Witchwing Ambushers (level 17-18). They stay stealthed with Sneak while out of combat."] = "Al oeste, hasta {area:383}. Las arpías Alabruja anidan por todas partes; cualquiera puede soltar una garra. {quest:819} está en sus colinas. Los merodeadores de la sabana cazan en las llanuras entre {npc:3389} y las colinas: consigue sus garras en el camino.\nCuidado: Hay 2 emboscadoras Alabruja (nivel 17-18). Permanecen sigilosas con Sigilo mientras están fuera de combate.",
	-- ["While you are in the camp: {npc:3429}'s Water Seekers and Thornweavers in its western half, the Hunters in the middle, the supply crates at its eastern end.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "Mientras estés en el campamento: los Buscaqua y Tejespinas de {npc:3429} en su mitad oeste, los Cazadores en el centro y las cajas de suministros en su extremo este.\nCuidado: los Comecarnes y Rabiosos Crines de Acero (18-19) son élites; están en el noreste del campamento, junto a las cajas de suministros: atrae a los jabaespines lejos de ellos de uno en uno.",
	-- ["Your {area:718} quests, if you have not taken them yet: {npc:3446} beside the {object:3972} poster, {npc:3665} on the dock by the flight master. The run is later in this guide, after {npc:3396}."] = "Tus misiones de {area:718}, si todavía no las tomaste: {npc:3446} junto al cartel de {object:3972}, {npc:3665} en el muelle junto al maestro de vuelo. El recorrido es más adelante en esta guía, después de {npc:3396}.",
	-- ["Zhevra"] = "Zhebras",
	-- ["Zhevra Runners graze north and east of town."] = "Los galopadores zhebra pastan al norte y al este del pueblo.",
	-- ["grind on {npc:3263}"] = "mata {npc:3263}",
	-- ["{area:1898} cultists"] = "Sectarios de {area:1898}",
	-- ["{area:380} is your base for this guide. Everyone you need stands within a few steps of the inn."] = "{area:380} es tu base para esta guía. Todos los que necesitas están a pocos pasos de la posada.",
	-- ["{area:385}, on the coast just south of the pirate camp. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls, and they are why the hold waits until now.\nCareful: Each named target is linked to a healer and guards, and Fairmount has three extra marines with her. Killing the healer first makes the fight easier."] = "{area:385}, en la costa, justo al sur del campamento pirata. Los Marinos y las Valedoras de Theramore (15-16) sueltan las medallas; {npc:3393} (20) y los dos cañoneros (19) están en el torreón y en sus murallas, y por ellos el bastión espera hasta ahora.\nCuidado: Cada objetivo con nombre está vinculado a un sanador y a guardias, y Justamonta tiene tres marinos extra con ella. Matar primero al sanador facilita la pelea.",
	-- ["{item:15885}: use a half at the {area:2362}"] = "{item:15885}: usa una mitad en {area:2362}",
	-- ["{npc:3033}: Cat Form"] = "{npc:3033}: Cat Form",
	-- ["{npc:3033}: Cure Poison"] = "{npc:3033}: Cure Poison",
	-- ["{npc:3337}: {quest:840}, from {zone:1411}"] = "{npc:3337}: {quest:840}, desde {zone:1411}",
	-- ["{npc:3389}: {npc:3395} walks with the Kolkar at the {area:388}, later"] = "{npc:3389}: {npc:3395} camina con los Kolkar en {area:388}, más adelante",
	-- ["{npc:3391}: the crates lie at the south end of the beach camp, on the walk to {area:385} at 18"] = "{npc:3391}: las cajas están en el extremo sur del campamento de la playa, de camino a {area:385} en el paso 18",
	-- ["{npc:3395} doesn't wander on his own: he comes out when you kill the Kolkar centaurs at the {area:388}, south-east of the Crossroads. Keep killing them around the oasis until he appears. Test {npc:3448}'s seeds at the bubbling fissure on the oasis' east bank while you are there."] = "{npc:3395} no deambula solo: aparece cuando matas a los centauros Kolkar en {area:388}, al sureste del Cruce. Sigue matándolos alrededor del oasis hasta que aparezca. Mientras estés ahí, prueba las semillas de {npc:3448} en la fisura burbujeante de la orilla este del oasis.",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the Crossroads. Oasis Snapjaws crawl in the water around it: their shells are for {npc:3448}."] = "{npc:3395} camina entre los Kolkar en {area:388}, al sureste del Cruce. Los Quijafortes de oasis se arrastran en el agua a su alrededor: sus caparazones son para {npc:3448}.",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the Crossroads. Test {npc:3448}'s seeds at the bubbling fissure on the oasis' east bank while you are there."] = "{npc:3395} camina entre los Kolkar en {area:388}, al sureste del Cruce. Mientras estés ahí, prueba las semillas de {npc:3448} en la fisura burbujeante de la orilla este del oasis.",
	-- ["{npc:3428}: the eggs are in the {area:390}, south of {area:378}, after the {zone:1454} trip"] = "{npc:3428}: los huevos están en {area:390}, al sur de {area:378}, después del viaje a {zone:1454}",
	-- ["{npc:3442} in {area:392}: later, on the way"] = "{npc:3442} en {area:392}: más adelante, de camino",
	-- ["{npc:3446}, beside the {object:3972} poster"] = "{npc:3446}, junto al cartel de {object:3972}",
	-- ["{npc:3446}, beside the {object:3972} poster: take it now if he did not offer it on the first {area:392} stop"] = "{npc:3446}, junto al cartel de {object:3972}: tómala ahora si no te la ofreció en la primera parada en {area:392}",
	-- ["{npc:3446}, beside the {object:3972} poster: the Sunscale raptors come on the next {area:392} stop, at 18"] = "{npc:3446}, junto al cartel de {object:3972}: los raptores Solescama vienen en la próxima parada en {area:392}, a nivel 18",
	-- ["{npc:3448}: the Oasis Snapjaws at the {area:388}, with {npc:3395}"] = "{npc:3448}: los Quijafortes de oasis en {area:388}, con {npc:3395}",
	-- ["{npc:3615}, the wind rider master"] = "{npc:3615}, el maestro de jinetes del viento",
	-- ["{npc:4049}: {quest:1063}, Magatha in {zone:1456}, on the next guide's way back from Zoram'gar"] = "{npc:4049}: {quest:1063}, Magatha en {zone:1456}, de regreso desde Zoram'gar en la siguiente guía",
	-- ["{npc:5878} camps beside the road from the Crossroads to {area:392}. The {object:58369} sits in the south of the Razormane camp just north of him."] = "{npc:5878} acampa junto al camino del Cruce a {area:392}. {object:58369} está en el sur del campamento Crines de Acero, justo al norte de él.",
	-- ["{npc:5878} camps beside the road from the {area:380} to {area:392}. The {object:58369} sits in the south of the Razormane camp just north of him."] = "{npc:5878} acampa junto al camino de {area:380} a {area:392}. {object:58369} está en el sur del campamento Crines de Acero, justo al norte de él.",
	-- ["{npc:5899}'s hut stands on the ridge above the quilboar watering hole, south of {area:378}: fill the {item:7766} at the watering hole below it."] = "La choza de {npc:5899} está en la loma sobre el abrevadero de los jabaespines, al sur de {area:378}: llena {item:7766} en el abrevadero de abajo.",
	-- ["{npc:5900} makes {item:6636} from the tar and pouch. Use it by the brazier next to him to reveal the {npc:5893}, kill it for the {item:6655}, then place the ember in the brazier."] = "{npc:5900} hace {item:6636} con el alquitrán y la bolsa. Úsalo junto al brasero a su lado para revelar a {npc:5893}, mátala para obtener {item:6655} y luego coloca la brasa en el brasero.",
	-- ["{npc:5900} waits on the riverbank south of {area:379}, across the bridge."] = "{npc:5900} espera en la orilla del río al sur de {area:379}, al otro lado del puente.",
	-- ["{npc:5901} waits on the hill south of {area:392}, on your way north."] = "{npc:5901} espera en la colina al sur de {area:392}, de camino al norte.",
	-- ["{npc:5907} stands on the ridge north of the Razormane camp."] = "{npc:5907} está en la loma al norte del campamento Crines de Acero.",
	-- ["{object:3972} poster"] = "Cartel de {object:3972}",
	-- ["{quest:3301}: the {area:228} in {zone:1421}, next guide"] = "{quest:3301}: {area:228} en {zone:1421}, en la siguiente guía",
	-- ["{quest:865}, if still open: Sunscale Scytheclaws prowl among the lions"] = "{quest:865}, si sigue abierta: los segadores Solescama merodean entre los leones",
	-- ["{quest:881}, a white lion, prowls the plains north of the Razormane camp."] = "{quest:881}, un león blanco, merodea por las llanuras al norte del campamento Crines de Acero.",
	-- ["{quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, then use it at the {object:147538} north-west of {area:392}, north of the road to the Crossroads, and be ready when he arrives."] = "{quest:882}, un gran raptor Solescama, solo acude a una presa fresca: saquea {item:10338} de una zhebra y úsalo en {object:147538}, al noroeste de {area:392} y al norte del camino al Cruce, y prepárate para cuando llegue.",
	-- ["{zone:1454}'s level 20 class quests come right after the Crossroads, and they are offered only from 20. Still short of 20? The Bristleback Geomancers (19-20) hold {area:1700} around you: kill them until level 20. Or, with a group, run the {area:718} dungeon instead."] = "Las misiones de clase de nivel 20 de {zone:1454} vienen justo después del Cruce, y solo se ofrecen desde el nivel 20. ¿Aún no eres nivel 20? Las geománticas Erizapúas (19-20) ocupan {area:1700} a tu alrededor: mátalas hasta llegar al nivel 20. O, con un grupo, haz el calabozo {area:718}.",
	-- ["{zone:1456} flight master"] = "Maestro de vuelo de {zone:1456}",
}
