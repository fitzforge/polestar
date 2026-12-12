-- Spanish (Latin America) (esMX): the guide forever/50-60/mount-hyjal (forever/50-60/mount-hyjal.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1451} Silithus
	["About 100 quests in Forever's new endgame zone, 57 to 59, then on to {zone:1451}."] = "Unas 100 misiones en la nueva zona de nivel máximo de Forever, del 57 al 59; luego sigue a {zone:1451}.",

	-- Step 1: Into Mount Hyjal
	-- {area:616} Mount Hyjal
	["Into {area:616}"] = "Hacia {area:616}",
	-- {area:616} Mount Hyjal · {zone:1452} Winterspring · {area:2255} Everlook · {npc:256222} Ketharas · {area:493} Moonglade · {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge · {npc:10201} Lady Hederine
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant · Hederine Slayers = {npc:7463} Hederine Slayer
	-- was: ["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (from Theramore on the Alliance route; the Horde route already ends there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it."] = "Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {area:616}. Si un paso está mal, avísanos en el Discord o el GitHub de Polestar e indica el paso.\n{area:616} está al sur de {zone:1452}. Vuela a {area:2255} (desde Theramore en la ruta de la Alianza; la ruta de la Horda ya termina ahí), vincula tu piedra de hogar en la posada (a mitad de esta guía {npc:256222} te manda a {area:493}, y el camino hasta allí empieza en {area:2255}), y luego baja al sur por el camino que cruza {area:2249} y sigue por {area:2256}, que sube hasta {area:616}.\nCuidado: hay élites a lo largo de todo el camino. Gigantes y valedores Machacahielo (59-60) flanquean el camino por {area:2249}, y Destripadores, Iniciados y Acechamaná Hederine (57-58) bordean {area:2256} desde su entrada hasta el límite de la zona, con {npc:10201} (61) en su lado este. Sigue la línea de las flechas a toda velocidad, no te detengas ni pelees en el camino y no te desvíes."
	["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (both routes already end there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it."] = "",
	-- {area:2249} Frostwhisper Gorge
	["The road through {area:2249}"] = "El camino por {area:2249}",
	-- {area:2256} Darkwhisper Gorge
	["The mouth of {area:2256}"] = "La entrada de {area:2256}",
	["Turn west here"] = "Gira al oeste aquí",

	-- Step 2: The road in
	["The road in"] = "El camino de entrada",
	-- {npc:266803} Quintus Wainworth · {npc:266802} Thark Gorax
	["{npc:266803} (Alliance) and {npc:266802} (Horde) wait together by the road a little inside the zone."] = "{npc:266803} (Alianza) y {npc:266802} (Horda) esperan juntos junto al camino, un poco dentro de la zona.",
	-- {quest:96833} Venom Maws · {npc:256222} Ketharas
	["{quest:96833}: for {npc:256222}, the hermit"] = "{quest:96833}: para {npc:256222}, el ermitaño",
	-- {quest:96830} Farsight Guided · {npc:244512} Ortak Lomgok · {area:16848} Elderwild
	["{quest:96830}: for {npc:244512} in {area:16848}, later in this guide; keep it"] = "{quest:96830}: para {npc:244512} en {area:16848}, más adelante en esta guía; consérvala",

	-- Step 3: Pick up the loose cog
	["Pick up the loose cog"] = "",
	-- {npc:256222} Ketharas
	["The cog lies by the path south-west of the camp, on your way to {npc:256222}."] = "El engranaje está junto al sendero al suroeste del campamento, de camino a {npc:256222}.",

	-- Step 4: Ketharas
	-- {npc:256222} Ketharas
	["{npc:256222}, the hermit, lives at the Hermit's Abode a little further south-west. He takes the cog too."] = "{npc:256222}, el ermitaño, vive en la Hermit's Abode, un poco más al suroeste. También se queda con el engranaje.",
	-- {quest:96796} Woods Workshop · {npc:249235} Kaylaena Springwhisper
	["{quest:96796}: for {npc:249235}, on the way"] = "{quest:96796}: para {npc:249235}, de camino",

	-- Step 5: Seeds and owl eggs
	["Seeds and owl eggs"] = "Semillas y huevos de búho",
	-- {npc:266803} Quintus Wainworth · {npc:266802} Thark Gorax
	["The seeds and the owl eggs lie on the slopes between the Hermit's Abode and the road you came in on: search north-east up towards {npc:266803} and {npc:266802}."] = "Las semillas y los huevos de búho están en las laderas entre la Hermit's Abode y el camino por el que entraste: busca hacia el noreste, subiendo hacia {npc:266803} y {npc:266802}.",

	-- Step 7: Kaylaena Springwhisper's workshop
	-- {npc:249235} Kaylaena Springwhisper
	["{npc:249235}'s workshop"] = "El taller de {npc:249235}",
	-- {npc:249235} Kaylaena Springwhisper · {quest:91923} Celastrus the Bitter · {npc:248709} Sunderbark
	["North-west over the shrub field to {npc:249235}'s workshop on the slope above it. {quest:91923}, an elite (level 57), patrols the field, and {npc:248709}, an elite ancient (level 56), stands in its middle: give both room. Ghansurok, an elite chimaera (level 61), prowls around the workshop itself: see where he is before you ride up to {npc:249235}."] = "Al noroeste, cruzando el campo de arbustos, hasta el taller de {npc:249235} en la ladera que lo domina. {quest:91923}, un élite (nivel 57), patrulla el campo, y {npc:248709}, un anciano élite (nivel 56), está en el medio: dales espacio a los dos. Ghansurok, una quimera élite (nivel 61), ronda el propio taller: fíjate dónde está antes de subir hasta {npc:249235}.",
	-- {quest:92008} Premiere Parts · {npc:228216} Nami · {area:2255} Everlook · {area:493} Moonglade
	["{quest:92008}: for {npc:228216} in {area:2255}; you go there from {area:493} at the end of this guide"] = "{quest:92008}: para {npc:228216} en {area:2255}; vas allí desde {area:493} al final de esta guía",

	-- Step 8: The ancients' outpost
	["The ancients' outpost"] = "El puesto de los ancianos",
	-- {npc:248395} Tainted Shrubbery · {item:247892} Verdant Leaves · {npc:248367} Hyacinth · {quest:91755} Leaves to Ligatures · {npc:249235} Kaylaena Springwhisper · {npc:260626} Bluebell · {npc:265586} Thylaen · {npc:248366} Fraxinus
	["South down the west side of the shrub field to the ancients' outpost. Leave the {npc:248395} for now: their {item:247892} drop only once {npc:248367}'s {quest:91755} is in your log, and the guide brings you back to the shrub field for the leaves and {npc:249235}'s kills together. {npc:260626}, the flight mistress, waits by the outpost; {npc:248367} and {npc:265586} stand with the ancient {npc:248366}."] = "Al sur por el lado oeste del campo de arbustos hasta el puesto de los ancestros. Deja a los {npc:248395} por ahora: sus {item:247892} solo caen cuando {quest:91755} de {npc:248367} está en tu registro, y la guía te trae de vuelta al campo de arbustos para las hojas y las muertes de {npc:249235} a la vez. {npc:260626}, la maestra de vuelo, espera junto al puesto; {npc:248367} y {npc:265586} están con el ancestro {npc:248366}.",

	-- Step 9: Celastrus the Bitter
	-- {quest:91923} Celastrus the Bitter
	["{quest:91923} is elite (level 57) and patrols the shrub field: grouping up is advised."] = "{quest:91923} es élite (nivel 57) y patrulla el campo de arbustos: se recomienda ir en grupo.",

	-- Step 10: Soil and venison
	["Soil and venison"] = "Tierra y venado",
	-- {npc:256222} Ketharas · {npc:248709} Sunderbark
	-- plural, as words: Hyjal Stags = {npc:248041} Hyjal Stag
	["The untainted soil lies in the fields south and east of the outpost; Hyjal Stags graze there too, and their venison is for {npc:256222}'s stew.\nCareful: {npc:248709} (56), an elite treant, walks the fields to the south-east around 60,78: give him room."] = "La tierra impoluta está en los campos al sur y al este del puesto; ahí también pastan los ciervos de Hyjal, y su venado es para el guiso de {npc:256222}.\nCuidado: {npc:248709} (56), un ent élite, recorre los campos al sureste, cerca de 60,78: dale espacio.",

	-- Step 11: The three wrecks
	["The three wrecks"] = "Los tres restos",
	-- {npc:256222} Ketharas · {item:269944} Bag of Enchanted Seeds
	["The three wrecks {npc:256222} named lie at the east end of the fields: use the {item:269944} beside each, the catapult and the flying machine first, then the ballista a little north of them."] = "Los tres restos que mencionó {npc:256222} están en el extremo este de los campos: usa la {item:269944} junto a cada uno, primero la catapulta y la máquina voladora, y luego la balista, un poco al norte de ellas.",
	-- {item:269944} Bag of Enchanted Seeds · {npc:266887} Ruined Catapult
	["{item:269944}: the {npc:266887}"] = "{item:269944}: la {npc:266887}",
	-- {item:269944} Bag of Enchanted Seeds · {npc:266886} Ruined Flying Machine
	["{item:269944}: the {npc:266886}"] = "{item:269944}: la {npc:266886}",
	-- {item:269944} Bag of Enchanted Seeds · {npc:262036} Ruined Ballista
	["{item:269944}: the {npc:262036}"] = "{item:269944}: la {npc:262036}",

	-- Step 12: The shrub field
	["The shrub field"] = "El campo de arbustos",
	-- {npc:248395} Tainted Shrubbery · {quest:91923} Celastrus the Bitter · {npc:248709} Sunderbark
	-- plural, as words: Scarlet Dart Tubers = {item:267289} Scarlet Dart Tuber
	["North into the shrub field: the {npc:248395} drop the leaves, and the Scarlet Dart Tubers grow in the open ground, most of them in the field's western half. Keep clear of {quest:91923} and {npc:248709}, the field's elites."] = "Al norte, al campo de arbustos: los {npc:248395} sueltan las hojas, y los tubérculos dardo escarlata crecen en el terreno abierto, la mayoría en la mitad oeste del campo. Mantente lejos de {quest:91923} y {npc:248709}, los élites del campo.",

	-- Step 13: Celastrus the Bitter
	-- {quest:91923} Celastrus the Bitter
	["{quest:91923} is elite: grouping up is advised. He walks the shrub field."] = "{quest:91923} es élite: se recomienda ir en grupo. Recorre el campo de arbustos.",

	-- Step 14: Ketharas
	["South-east back to the Hermit's Abode."] = "Al sureste, de vuelta a la Hermit's Abode.",

	-- Step 15: Ketharas's shrine
	-- {npc:256222} Ketharas
	["{npc:256222}'s shrine"] = "El santuario de {npc:256222}",
	["The shrine is a pair of standing stones west of the Hermit's Abode."] = "El santuario es un par de piedras erguidas al oeste de la Hermit's Abode.",

	-- Step 17: The ancients' outpost
	-- {npc:248366} Fraxinus
	["put the poultice on {npc:248366}"] = "pon la cataplasma en {npc:248366}",

	-- Step 19: Fine Feathered Friend
	-- {quest:91923} Celastrus the Bitter · {npc:248366} Fraxinus · {quest:95766} Fine Feathered Friend · {npc:257753} Curious Crow · {area:17050} Felblood Scar
	["With {quest:91923} handed in, {npc:248366} offers {quest:95766}: the {npc:257753} at {area:17050} takes it later in this guide."] = "Tras entregar {quest:91923}, {npc:248366} ofrece {quest:95766}: {npc:257753}, en {area:17050}, la recibe más adelante en esta guía.",

	-- Step 20: The Dying Ancients
	-- {npc:248709} Sunderbark
	["{npc:248709} is an elite corrupted ancient (level 56) in the middle of the shrub field, back east: grouping up is advised."] = "{npc:248709} es un anciano corrupto élite (nivel 56) en el medio del campo de arbustos, de vuelta al este: se recomienda ir en grupo.",

	-- Step 21: Sunderbark
	-- {npc:248709} Sunderbark
	["{npc:248709} is elite: grouping up is advised."] = "{npc:248709} es élite: se recomienda ir en grupo.",
	["plant the seed in his remains"] = "planta la semilla en sus restos",

	-- Step 23: The Curious Crow
	-- {npc:257753} Curious Crow
	["The {npc:257753}"] = "El {npc:257753}",
	-- {area:17050} Felblood Scar · {npc:257753} Curious Crow
	["West of the outpost to {area:17050}: the {npc:257753} perches at its southern end."] = "Al oeste del puesto hasta {area:17050}: el {npc:257753} se posa en su extremo sur.",

	-- Step 24: Felflick
	-- {npc:263757} Felflick
	["North to {npc:263757}, a demon caged in the middle of the scar. He stood at the spot marked here every time he was met in the recording, south of where the quest data puts him."] = "Al norte hasta {npc:263757}, un demonio enjaulado en el medio de la cicatriz. Estuvo en el punto marcado aquí cada vez que se lo encontró en la grabación, al sur de donde lo ubican los datos de la misión.",

	-- Step 25: The Ashen camp
	["The Ashen camp"] = "El campamento Ashen",
	-- plural, as words: Ashen Acolytes = {npc:260422} Ashen Acolyte · Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The Ashen Acolytes hold the camp at the north of the scar. Not every Acolyte carries notes: keep killing them after the twelve kills until you have all twelve notes.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: pull the Acolytes away from them."] = "Los Ashen Acolytes ocupan el campamento al norte de la cicatriz. No todos llevan notas: sigue matándolos después de las doce muertes hasta tener las doce notas.\nCuidado: los Awakened Fel Ash Slimes (58, élite) se arrastran por la cicatriz: aleja a los acólitos de ellos.",

	-- Step 27: Fel-slime crystals
	["Fel-slime crystals"] = "Cristales de babavil",
	-- {npc:263757} Felflick · {npc:257753} Curious Crow
	["The crystals grow in the scar west and south of {npc:263757}. The pristine one turned up at the scar's southern end, close to the {npc:257753}, at the spot marked."] = "Los cristales crecen en la cicatriz, al oeste y al sur de {npc:263757}. El inmaculado apareció en el extremo sur de la cicatriz, cerca del {npc:257753}, en el punto marcado.",

	-- Step 28: The Curious Crow
	["The Crow is just south of the pristine crystal."] = "El cuervo está justo al sur del cristal inmaculado.",

	-- Step 29: Slime ooze as you go
	["Slime ooze as you go"] = "Moco de babavil sobre la marcha",
	-- plural, as words: Noxious Slimes = {npc:243509} Noxious Slime · Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The Noxious Slimes crawl all over the scar's southern half, and not every one leaves ooze: kill the ones you pass from here on.\nCareful: Awakened Fel Ash Slimes (elites, 58) ooze among the slimes: leave them be."] = "Las babosas nocivas se arrastran por toda la mitad sur de la cicatriz, y no todas dejan moco: mata las que encuentres de aquí en adelante.\nCuidado: los Awakened Fel Ash Slimes (élites, 58) andan entre las babosas: déjalos tranquilos.",

	-- Step 30: Prickly pinecones
	["Prickly pinecones"] = "Piñas espinosas",
	-- {npc:257753} Curious Crow
	["The pinecones lie under the healthy trees on the scar's south-western rim, west of the {npc:257753}."] = "",

	-- Step 31: Velician
	-- {npc:278305} Velician
	["West across the slope from the pinecones: {npc:278305} waits alone."] = "",

	-- Step 32: Finish the slime ooze
	["Finish the slime ooze"] = "Termina el moco de babavil",
	-- {npc:257753} Curious Crow
	["The slimes are thickest in the scar's south-western corner, on your way back east to the {npc:257753}."] = "",

	-- Step 35: The warlocks
	["The warlocks"] = "Los brujos",
	-- {npc:260440} Brashann Grimdark
	-- plural, as words: Awakened Fel Ash Slimes = {npc:264306} Awakened Fel Ash Slime
	["The three warlocks and {npc:260440} are in and around the Ashen camp at the north of the scar.\nCareful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: keep clear of them."] = "Los tres brujos y {npc:260440} están dentro y alrededor del campamento Ashen, al norte de la cicatriz.\nCuidado: los Awakened Fel Ash Slimes (58, élite) se arrastran por la cicatriz: mantente lejos de ellos.",

	-- Step 36: The Ashen workstations
	["The Ashen workstations"] = "Las estaciones de trabajo Ashen",
	-- {npc:263757} Felflick
	["While you are in the Ashen camp, destroy the four workstations before heading back south to {npc:263757}."] = "",
	["Slime Workstation"] = "Slime Workstation",
	["Alchemy Workstation"] = "Alchemy Workstation",
	["Disease Workstation"] = "Disease Workstation",
	["Vessel Workstation"] = "Vessel Workstation",

	-- Step 38: The bone pile
	["The bone pile"] = "La pila de huesos",
	-- {npc:264306} Awakened Fel Ash Slime
	["Handing the quest in at the pile wakes the {npc:264306}, a level 58 elite that hits hard."] = "Entregar la misión en el montón despierta al {npc:264306}, un élite de nivel 58 que pega fuerte.",

	-- Step 39: Amalgamated Marrow
	-- {npc:264306} Awakened Fel Ash Slime
	["The bone pile wakes the {npc:264306}, an elite (level 58) that hits hard: grouping up is advised."] = "La pila de huesos despierta al {npc:264306}, un élite (nivel 58) que pega fuerte: se recomienda ir en grupo.",

	-- Step 40: Felflick
	-- {npc:263757} Felflick
	["{npc:263757}: decide his fate"] = "{npc:263757}: decide su destino",

	-- Step 41: The Curious Crow
	-- {quest:91881} The Western Post · {npc:244517} Sefira Everbright · {area:16848} Elderwild
	["{quest:91881}: for {npc:244517} in {area:16848}, later in this guide; keep it"] = "{quest:91881}: para {npc:244517} en {area:16848}, más adelante en esta guía; consérvala",
	-- {quest:91881} The Western Post · {npc:244511} Zet'gan · {area:16848} Elderwild
	["{quest:91881}: for {npc:244511} in {area:16848}, later in this guide; keep it"] = "{quest:91881}: para {npc:244511} en {area:16848}, más adelante en esta guía; consérvala",

	-- Step 43: Ketharas
	["East across the foothills to the Hermit's Abode."] = "Al este, cruzando las colinas, hasta la Hermit's Abode.",

	-- Step 44: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "Vuela a {area:493}",
	-- {npc:260626} Bluebell · {area:493} Moonglade · {spell:18960} Teleport: Moonglade · {area:1769} Timbermaw Hold · {zone:1452} Winterspring · {zone:1448} Felwood
	["Back west to {npc:260626} at the ancients' outpost and fly to {area:493}. Druids: {spell:18960} is quicker. (No flight path to {area:493} yet? The road in is {area:1769}'s tunnel, from {zone:1452} or {zone:1448}.)"] = "De vuelta al oeste hasta {npc:260626}, en el puesto de los ancianos, y vuela a {area:493}. Druidas: {spell:18960} es más rápido. (¿Todavía no tienes la ruta de vuelo a {area:493}? El camino de entrada es el túnel de {area:1769}, desde {zone:1452} o {zone:1448}.)",
	-- {npc:260626} Bluebell
	["{npc:260626}, the flight mistress"] = "{npc:260626}, la maestra de vuelo",

	-- Step 45: Fly to Moonglade
	-- {area:493} Moonglade · {area:2255} Everlook · {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Fly to {area:493} from {area:2255}'s flight master. No flight path to {area:493} yet? The way in is the tunnel through {area:1769}, at the western end of {zone:1452}."] = "Vuela a {area:493} desde el maestro de vuelo de {area:2255}. ¿Todavía no tienes la ruta de vuelo a {area:493}? La entrada es el túnel que cruza {area:1769}, en el extremo oeste de {zone:1452}.",

	-- Step 46: Dendrite Starblaze
	-- {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze
	["North into {area:2361}: {npc:11802} stands in the north-east of the village, upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Al norte, hasta {area:2361}: {npc:11802} está en el noreste del pueblo, en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.",

	-- Step 47: Orokai
	-- {npc:216289} Orokai
	["South-west to {npc:216289}, the ancient. Talk to him again when you are ready and watch what he shows you."] = "Al suroeste, hasta {npc:216289}, el anciano. Vuelve a hablarle cuando estés listo y mira lo que te muestra.",
	-- {npc:216289} Orokai
	["{npc:216289}: ready to watch"] = "{npc:216289}: listo para mirar",

	-- Step 48: Dendrite Starblaze
	-- {npc:11802} Dendrite Starblaze
	["{npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:11802} está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.",
	-- {quest:93773} The Pact · {npc:256222} Ketharas
	["{quest:93773}: for {npc:256222}"] = "{quest:93773}: para {npc:256222}",

	-- Step 49: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze · {zone:1457} Darnassus
	["{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her the letter from {zone:1457} on the way to the flight master."] = "La casa de {quest:1123} está en {area:2361}, a poca distancia de {npc:11802}: entrégale la carta de {zone:1457} de camino al maestro de vuelo.",
	-- {npc:13220} Layo Starstrike · {zone:1451} Silithus
	["For {npc:13220} in {zone:1451}, on the next guide: keep it"] = "Para {npc:13220} en {zone:1451}, en la próxima guía: consérvala",

	-- Step 50: Rabine Saturna
	-- {zone:1457} Darnassus · {quest:1123} Rabine Saturna · {quest:1124} Wasteland · {area:2361} Nighthaven
	["The letter from {zone:1457} is already with {quest:1123}: take {quest:1124} from her, in her house in {area:2361}."] = "La carta de {zone:1457} ya está con {quest:1123}: acepta {quest:1124} de ella, en su casa de {area:2361}.",

	-- Step 51: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:11802} Dendrite Starblaze · {zone:1456} Thunder Bluff
	["{quest:1123}'s house stands in {area:2361}, a short walk from {npc:11802}: hand her Arch Druid Hamuul's letter from {zone:1456} on the way to the flight master."] = "",
	-- {npc:13220} Layo Starstrike · {zone:1451} Silithus
	["For {npc:13220} in {zone:1451}: keep it"] = "",

	-- Step 52: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {quest:1124} Wasteland · {area:2361} Nighthaven
	["Arch Druid Hamuul's letter is already with {quest:1123}: take {quest:1124} from her, in her house in {area:2361}."] = "",

	-- Step 53: Rabine Saturna: A Reliquary of Purity
	-- {npc:11801} Rabine Saturna · {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul
	["{npc:11801} offers {quest:5527} from level 56 only after you have been inside {area:2577} once: if she does not offer it, carry on without it."] = "",
	-- {area:2738} Southwind Village
	["Worked in {area:2738} on 06-silithus"] = "",

	-- Step 54: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Vuela a {area:2255}",
	-- {area:493} Moonglade · {area:2255} Everlook · {npc:249235} Kaylaena Springwhisper
	["South to {area:493}'s flight master (the Alliance's at the southern end of the valley, the Horde's at its south-western end) and fly to {area:2255} for {npc:249235}'s parts order."] = "Al sur, hasta el maestro de vuelo de {area:493} (el de la Alianza en el extremo sur del valle, el de la Horda en su extremo suroeste), y vuela a {area:2255} por el pedido de piezas de {npc:249235}.",

	-- Step 55: Nami
	-- {npc:228216} Nami · {area:2255} Everlook · {area:16853} Tainted Foothills · {npc:249235} Kaylaena Springwhisper
	["{npc:228216} stands between {area:2255}'s two flight masters. Her crate holds fragile cells that fizzle out in time and when knocked about: fly straight back to the {area:16853} and take it to {npc:249235} without detours or fights (about four minutes in the recording). If it fizzles out anyway, {npc:228216} fills it again."] = "{npc:228216} está entre los dos maestros de vuelo de {area:2255}. Su caja lleva celdas frágiles que se apagan con el tiempo y con los golpes: vuela directo de vuelta a las {area:16853} y llévasela a {npc:249235} sin desvíos ni peleas (unos cuatro minutos en la grabación). Si se apaga de todos modos, {npc:228216} la vuelve a llenar.",

	-- Step 56: Fly to the Tainted Foothills
	-- {area:16853} Tainted Foothills
	["Fly to the {area:16853}"] = "Vuela a las {area:16853}",

	-- Step 57: Kaylaena Springwhisper's workshop
	-- {npc:260626} Bluebell
	["North from {npc:260626} to the workshop, crate first. Watch for Ghansurok, the elite chimaera (level 61) that prowls around the workshop."] = "Al norte desde {npc:260626} hasta el taller, primero la caja. Ojo con Ghansurok, la quimera élite (nivel 61) que ronda el taller.",
	["deliver the crate before it fizzles"] = "entrega la caja antes de que se apague",
	-- {quest:92011} Rubble Rummage · {area:16866} Dae'gun
	["{quest:92011}: in {area:16866}, later in this guide; keep it"] = "{quest:92011}: en {area:16866}, más adelante en esta guía; consérvala",

	-- Step 58: Ketharas
	["South-east to the Hermit's Abode."] = "Al sureste, hasta la Hermit's Abode.",
	-- {quest:96930} The Capricious Corvid · {npc:257753} Curious Crow
	["{quest:96930}: for the {npc:257753}, later in this guide"] = "{quest:96930}: para el {npc:257753}, más adelante en esta guía",
	-- {quest:92171} Taking to New Heights · {npc:254131} Skylord Omnuron
	["{quest:92171}: for {npc:254131}, later in this guide"] = "{quest:92171}: para {npc:254131}, más adelante en esta guía",

	-- Step 59: The Curious Crow
	-- {npc:257753} Curious Crow · {area:17050} Felblood Scar
	["West across the foothills, past the ancients' outpost, to the {npc:257753} at the southern end of {area:17050}."] = "Al oeste, cruzando las colinas y pasando el puesto de los ancianos, hasta el {npc:257753} en el extremo sur de {area:17050}.",
	-- {quest:96931} Heading Up the Mountain · {area:17145} Cradle of Tranquility
	["{quest:96931}: for the {area:17145}, later in this guide"] = "{quest:96931}: para la {area:17145}, más adelante en esta guía",

	-- Step 60: Brerufa
	-- {npc:256978} Brerufa
	["North-west to Barkskin Burrow, the furbolgs' den in the hillside: {npc:256978} waits just north of its mouth. The Barkskin furbolgs show as hostile until your standing with them improves, but none of them attacked in the recording: the Deadwood furbolgs in the camps around are the ones to fight. {npc:256978} offers more only once this first quest is handed in."] = "Al noroeste, hasta Barkskin Burrow, la guarida de los fúrbolgs en la ladera: {npc:256978} espera justo al norte de su entrada. Los fúrbolgs Piel de Corteza aparecen como hostiles hasta que mejora tu reputación con ellos, pero ninguno atacó en la grabación: hay que pelear con los fúrbolgs Muertobosque de los campamentos de alrededor. {npc:256978} ofrece más solo cuando entregas esta primera misión.",

	-- Step 61: Deadwood Den Guardians
	-- plural, as words: Deadwood Den Guardians = {npc:252063} Deadwood Den Guardian
	["Deadwood Den Guardians"] = "Guardianes del cubil Muertobosque",
	-- {npc:256978} Brerufa
	["The Deadwood furbolgs camp on the slopes north and east of {npc:256978}: kill their Den Guardians."] = "Los fúrbolgs Muertobosque acampan en las laderas al norte y al este de {npc:256978}: mata a sus guardianes del cubil.",

	-- Step 63: Osi Mistpaw
	-- {npc:256646} Osi Mistpaw
	["Inside the burrow: {npc:256646} at the far end."] = "Dentro de la guarida: {npc:256646}, en el fondo.",

	-- Step 64: Bear berries
	["Bear berries"] = "Bayas de oso",
	-- {npc:256978} Brerufa
	["The bear berries grow on the slopes around the burrow: a few on the hill north of {npc:256978}, most of them east of the burrow.\nCareful: Grimroot, an elite treant (level 60), walks the slopes west of the burrow, around 16-20,58-66: give him room."] = "Las bayas de oso crecen en las laderas alrededor de la guarida: unas pocas en la colina al norte de {npc:256978}, la mayoría al este de la guarida.\nCuidado: Grimroot, un ent élite (nivel 60), recorre las laderas al oeste de la guarida, cerca de 16-20,58-66: dale espacio.",

	-- Step 65: Barkskin Burrow
	["Barkskin Burrow"] = "Barkskin Burrow",
	-- {npc:260661} Suma Mossmane · {npc:256660} Thobon Sapclaw · {area:16848} Elderwild · {area:16867} Shrine of Aviana
	["Back to Osi, then the two elders at the back of the burrow. {npc:260661} stands beside Osi, {npc:256660} a little north-west of them, where the recording met him. {npc:260661}'s moss grows around {area:16848}, later in this guide; {npc:256660}'s amulets come from the harpies at the {area:16867}, also later in this guide, and you bring both back here then."] = "De vuelta con Osi, y luego los dos ancianos del fondo de la guarida. {npc:260661} está junto a Osi y {npc:256660}, un poco al noroeste de ellos, donde lo encontró la grabación. El musgo de {npc:260661} crece alrededor de {area:16848}, más adelante en esta guía; los amuletos de {npc:256660} los sueltan las arpías del {area:16867}, también más adelante, y entonces traes las dos cosas aquí.",
	-- {quest:93826} Deal Dread to Deadwood
	["{quest:93826}: on your way back here later; keep it"] = "{quest:93826}: de camino cuando vuelvas aquí más tarde; consérvala",

	-- Step 66: The Western Post
	-- {area:16848} Elderwild · {npc:244517} Sefira Everbright · {npc:249968} Hnaz Blunderflame · {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok
	["North up the valley to {area:16848}, where the Alliance outpost ({npc:244517}, {npc:249968}) and the Horde's ({npc:244511}, {npc:244512}) stand next to each other."] = "Al norte, subiendo por el valle hasta {area:16848}, donde el puesto de la Alianza ({npc:244517}, {npc:249968}) y el de la Horda ({npc:244511}, {npc:244512}) están uno al lado del otro.",

	-- Step 67: The Western Post
	-- {area:16848} Elderwild · {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok · {npc:265788} Kal'tinzan
	["North up the valley to {area:16848}, where the Horde outpost ({npc:244511}, {npc:244512}, {npc:265788}) and the Alliance's stand next to each other."] = "Al norte, subiendo por el valle hasta {area:16848}, donde el puesto de la Horda ({npc:244511}, {npc:244512}, {npc:265788}) y el de la Alianza están uno al lado del otro.",

	-- Step 69: Elderwild
	-- {area:16848} Elderwild
	["The two outposts of {area:16848}."] = "Los dos puestos de {area:16848}.",
	-- {npc:244512} Ortak Lomgok · {quest:96616} Herbs for the Bruised and Weary · {area:16868} Mourning's Rest
	["{npc:244512}: {quest:96616}, on the way back from {area:16868}"] = "{npc:244512}: {quest:96616}, a la vuelta de {area:16868}",

	-- Step 70: Final Death
	-- {quest:92591} Final Death · {npc:260148} Scourge Reanimator · {area:16868} Mourning's Rest
	["{quest:92591}'s {npc:260148} is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868}."] = "El {npc:260148} de {quest:92591} es de nivel 59-60: esta guía quema su pila de huesos cuando tienes 58, en una de sus dos pasadas por {area:16868}.",

	-- Step 71: Final Death
	-- {quest:92592} Final Death · {npc:260148} Scourge Reanimator · {area:16868} Mourning's Rest
	["{quest:92592}'s {npc:260148} is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868}."] = "El {npc:260148} de {quest:92592} es de nivel 59-60: esta guía quema su pila de huesos cuando tienes 58, en una de sus dos pasadas por {area:16868}.",

	-- Step 72: Final Death
	-- {npc:260148} Scourge Reanimator · {quest:92591} Final Death
	["A group choice at your level: the {npc:260148} that answers {quest:92591}'s bone pile is level 59-60."] = "Para ir en grupo a tu nivel: el {npc:260148} que responde a la pila de huesos de {quest:92591} es de nivel 59-60.",

	-- Step 73: Final Death
	-- {npc:260148} Scourge Reanimator · {quest:92592} Final Death
	["A group choice at your level: the {npc:260148} that answers {quest:92592}'s bone pile is level 59-60."] = "Para ir en grupo a tu nivel: el {npc:260148} que responde a la pila de huesos de {quest:92592} es de nivel 59-60.",

	-- Step 74: Moonveil Moss
	-- {npc:260661} Suma Mossmane · {area:16848} Elderwild
	["The moss for {npc:260661} grows around {area:16848}: by the outposts and on the slopes north of them."] = "El musgo para {npc:260661} crece alrededor de {area:16848}: junto a los puestos y en las laderas al norte de ellos.",

	-- Step 75: Eluneth
	-- {npc:264089} Eluneth · {area:16868} Mourning's Rest
	["South-east to {npc:264089} on the slope above {area:16868}."] = "Al sureste, hasta {npc:264089}, en la ladera sobre {area:16868}.",

	-- Step 76: Owl feathers
	["Owl feathers"] = "Plumas de búho",
	-- {npc:264089} Eluneth · {area:16848} Elderwild
	-- plural, as words: Hyjal Owls = {npc:249053} Hyjal Owl · Death Wailers = {npc:249226} Death Wailer
	["The Hyjal Owls roost on the slopes between {npc:264089} and Barkskin Burrow: their feathers are for {area:16848}. The owls' nests are small and sit low on the ground, each with a feather; the Hyjal Owls drop them too, about two kills in five, so kill the owls you pass between nests.\nCareful: Death Wailers (61, rare elites) drift over the western slopes: give them a wide berth.\nCareful: Grimroot, an elite treant (level 60), walks the slopes beside {npc:264089}. He leaves you alone unless you hit him: don't, and pull the owls away from his path."] = "",

	-- Step 77: Examine the unmarked grave
	["Examine the unmarked grave"] = "",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener
	["At the northern end of {area:16868}: something has dug up the grave. The Fleshflay Raveners around it carry what was taken."] = "En el extremo norte de {area:16868}: algo desenterró la tumba. Los Fleshflay Raveners de alrededor llevan lo que se llevaron.",

	-- Step 78: Mourning's Rest: Fleshflay Raveners
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener
	["{area:16868}: Fleshflay Raveners"] = "",
	-- {area:16868} Mourning's Rest · {area:16848} Elderwild
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener · Scourge Reanimators = {npc:260148} Scourge Reanimator · Death Wailers = {npc:249226} Death Wailer · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The Scourge hold the ruins of {area:16868}, east of {area:16848}. Pull the Fleshflay Raveners along the western edge of the ruins, staying well clear of the patrolling Scourge Reanimators, Death Wailers and Spectral Frostwyrms further east.\nCareful: Death Wailers (61, rare elites) drift over {area:16868} and Grimroot (level 60, elite) walks the slopes west of it: give both room."] = "",

	-- Step 79: Mourning's Rest: Soldiers and Watchers
	-- {area:16868} Mourning's Rest
	["{area:16868}: Soldiers and Watchers"] = "",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Forgotten Soldiers = {npc:249247} Forgotten Soldier · Death Wailers = {npc:249226} Death Wailer
	["Forgotten Soldiers and Eternal Sentries hold the northern and western ruins: pull them one at a time along the western edge.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way."] = "",

	-- Step 80: Final Death
	-- {area:16868} Mourning's Rest · {item:274411} Survivor's Torch · {npc:260148} Scourge Reanimator
	["Burn the bone pile at the south-eastern end of {area:16868} with the {item:274411}: the {npc:260148} that answers carries the amulet.\nCareful: the {npc:260148} is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared."] = "Quema la pila de huesos del extremo sureste de {area:16868} con la {item:274411}: el {npc:260148} que responde lleva el amuleto.\nCuidado: el {npc:260148} es de nivel 59-60: quema la pila al final, con la vida llena y las ruinas de alrededor despejadas.",

	-- Step 81: Final Death
	-- {npc:260148} Scourge Reanimator
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised; alone, this guide comes back past the pile later."] = "Para ir en grupo por debajo del nivel 58: el {npc:260148} que responde a la pila de huesos quemada es de nivel 59-60. Se recomienda ir en grupo; si vas solo, esta guía vuelve a pasar por la pila más tarde.",

	-- Step 82: Eluneth and the veteran
	-- {npc:264089} Eluneth
	["{npc:264089} and the veteran"] = "{npc:264089} y el veterano",
	-- {npc:264089} Eluneth · {npc:255009} Veteran of the Third War · {area:16868} Mourning's Rest
	["Back to {npc:264089}, then the ghostly {npc:255009} on your way west. He doesn't keep to one spot: players have met him anywhere in {area:16868} from its western edge (20,60) north-east to about 25,51, so if he isn't at the arrow, look along that line."] = "De vuelta con {npc:264089}, luego el fantasmal {npc:255009}, de camino al oeste. No se queda en un solo lugar: los jugadores lo han encontrado en cualquier parte de {area:16868}, desde su borde oeste (20,60) hacia el noreste hasta cerca de 25,51, así que si no está en la flecha, búscalo a lo largo de esa línea.",

	-- Step 83: Hyjal Silphium
	-- {area:16868} Mourning's Rest · {npc:244512} Ortak Lomgok · {area:16848} Elderwild
	-- plural, as words: Death Wailers = {npc:249226} Death Wailer
	["North-east up the slope from the veteran, north of {area:16868}: {npc:244512}'s silphium grows in the meadows there, where the Horde players in our recordings picked it. Then ride west to {area:16848}.\nCareful: Death Wailers (61, rare elites) drift over these slopes: keep out of their way."] = "Al noreste, subiendo la ladera desde el veterano, al norte de {area:16868}: el silfio de Hyjal de {npc:244512} crece en los prados de ahí, donde lo recogieron los jugadores de la Horda de nuestras grabaciones. Luego ve al oeste hasta {area:16848}.\nCuidado: los sollozadores de la muerte (61, élites raros) flotan sobre estas laderas: no te cruces en su camino.",

	-- Step 84: Elderwild
	["West to the Alliance outpost."] = "Al oeste, hasta el puesto de la Alianza.",

	-- Step 86: To the Summit of Eternity
	-- {quest:91688} To the Summit of Eternity · {npc:254915} Thisalee Crow
	["{quest:91688}: for {npc:254915}, later in this guide; keep it"] = "{quest:91688}: para {npc:254915}, más adelante en esta guía; consérvala",

	-- Step 87: Daythor Brellan and Sefira Everbright
	-- {npc:264521} Daythor Brellan · {npc:244517} Sefira Everbright
	["{npc:264521} and {npc:244517}"] = "{npc:264521} y {npc:244517}",
	-- {npc:244517} Sefira Everbright · {npc:264521} Daythor Brellan
	["The worker {npc:244517} means is a peasant just north of her; {npc:264521} stands between them."] = "El trabajador al que se refiere {npc:244517} es un campesino justo al norte de ella; {npc:264521} está entre los dos.",
	-- {quest:94832} Belle's Ring · {npc:2329} Michelle Belle · {area:87} Goldshire
	["{quest:94832}: {npc:2329} at the Lion's Pride Inn in {area:87}; take it only if you'll pass by"] = "{quest:94832}: {npc:2329}, en la Posada Orgullo de León de {area:87}; tómala solo si vas a pasar por ahí",

	-- Step 88: Elderwild
	-- {npc:244511} Zet'gan · {npc:244512} Ortak Lomgok · {npc:265788} Kal'tinzan
	["West to the Horde outpost: {npc:244511}, then {npc:244512} and {npc:265788} beside him."] = "Al oeste, hasta el puesto de la Horda: {npc:244511}, y luego {npc:244512} y {npc:265788} junto a él.",
	-- {npc:265788} Kal'tinzan · {quest:91794} Flags of Our Forebears · {area:16866} Dae'gun
	["{npc:265788}: {quest:91794}: the flag and the heraldry are in {area:16866}, later in this guide; keep it"] = "{npc:265788}: {quest:91794}: la bandera y los blasones están en {area:16866}, más adelante en esta guía; consérvala",

	-- Step 89: Maruke and Enho Runehoof
	-- {npc:265895} Maruke · {npc:265862} Enho Runehoof
	["{npc:265895} and {npc:265862}"] = "{npc:265895} y {npc:265862}",
	-- {npc:244512} Ortak Lomgok · {npc:265895} Maruke · {area:16848} Elderwild · {npc:265862} Enho Runehoof
	["{npc:244512}'s poultice is for two of the outpost's wounded: {npc:265895} lies at the north end of {area:16848}, {npc:265862} just south of {npc:244512}."] = "La cataplasma de {npc:244512} es para dos heridos del puesto: {npc:265895} está en el extremo norte de {area:16848} y {npc:265862}, justo al sur de {npc:244512}.",

	-- Step 90: Head Scratcher
	-- {quest:92446} Head Scratcher · {npc:244511} Zet'gan
	["{quest:92446} is elite (level 60 in our data): grouping up is advised. {npc:244511}'s rabbit carcass lures him out in the woods by the Deadwood camps south-east of here, on part 3's way back to Barkskin Burrow; his claws come back here at the end of this guide."] = "{quest:92446} es élite (nivel 60 en nuestros datos): se recomienda ir en grupo. El cadáver de conejo de {npc:244511} lo atrae en el bosque junto a los campamentos Muertobosque al sureste de aquí, en la vuelta a Barkskin Burrow de la parte 3; sus garras vuelven aquí al final de esta guía.",

	-- Step 91: The overlook
	["The overlook"] = "El mirador",
	["The veteran's spirit appears only once the scabbard is used."] = "El espíritu del veterano aparece solo después de usar la vaina.",

	-- Step 92: Shalla'kal and Galvinquam Leafsyre
	-- {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["{npc:255683} and {npc:267109}"] = "{npc:255683} y {npc:267109}",
	-- {area:16868} Mourning's Rest · {area:17145} Cradle of Tranquility · {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["East past {area:16868} into the {area:17145}: {npc:255683}, the great cat, waits by the path, and {npc:267109} rests in the ruins just south of her."] = "Al este, pasando {area:16868}, hasta la {area:17145}: {npc:255683}, la gran felina, espera junto al sendero, y {npc:267109} descansa en las ruinas justo al sur de ella.",

	-- Step 93: Lisbael Highfeather
	-- {npc:268168} Lisbael Highfeather
	["East across the Cradle to {npc:268168}."] = "Al este, cruzando la Cuna, hasta {npc:268168}.",
	-- {quest:96145} Past Wing and Claw · {npc:260825} Phoebe Highfeather
	["{quest:96145}: for {npc:260825}, later in this guide; keep it"] = "{quest:96145}: para {npc:260825}, más adelante en esta guía; consérvala",

	-- Step 94: Jereman
	-- {npc:267158} Jereman
	["North to the old bridge over the Cradle: touch the crow effigy on it and {npc:267158}, the crow wild god, appears."] = "Al norte, hasta el puente viejo sobre la Cuna: toca la efigie de cuervo que hay en él y aparece {npc:267158}, el dios salvaje cuervo.",

	-- Step 95: The falls and the first kitten
	["The falls and the first kitten"] = "La cascada y la primera cría",
	["fill the gourd"] = "llena el calabacino",

	-- Step 96: Johun "Punchy" Dillas's camp
	-- {npc:249234} Johun "Punchy" Dillas
	["{npc:249234}'s camp"] = "El campamento de {npc:249234}",
	-- {npc:249234} Johun "Punchy" Dillas
	["North to {npc:249234} and his crates. Drive the skunks out from behind the crates without attacking them."] = "Al norte, hasta {npc:249234} y sus cajas. Saca a las mofetas de detrás de las cajas sin atacarlas.",

	-- Step 97: Brie
	-- {npc:255773} Brie · {npc:249234} Johun "Punchy" Dillas
	["{npc:255773}, the second kitten, plays just west of {npc:249234}'s camp."] = "{npc:255773}, la segunda cría, juega justo al oeste del campamento de {npc:249234}.",

	-- Step 98: Foxes
	["Foxes"] = "Zorros",
	-- {npc:249234} Johun "Punchy" Dillas · {npc:255183} Jezerelle the Swaying · {npc:256830} Bannerwing Survivor
	["The Rustleaf Foxes are thick in the woods around {npc:249234}'s camp.\nCareful: {npc:255183} (61, rare) walks the woods north of the camp, and a {npc:256830} (60, rare) can turn up there too: leave them be."] = "Los zorros tallóxido abundan en el bosque alrededor del campamento de {npc:249234}.\nCuidado: {npc:255183} (61, rara) recorre el bosque al norte del campamento, y un {npc:256830} (60, raro) también puede aparecer ahí: déjalos tranquilos.",

	-- Step 100: Kala'th
	-- {npc:255693} Kala'th
	["West across the Cradle to {npc:255693}, another of the wild gods."] = "Al oeste, cruzando la Cuna, hasta {npc:255693}, otro de los dioses salvajes.",

	-- Step 101: The burnt buildings
	["The burnt buildings"] = "Los edificios quemados",
	-- {npc:255693} Kala'th
	["The burnt buildings stand in the meadows east of {npc:255693}: the nails and brackets lie among the rubble."] = "Los edificios quemados están en los prados al este de {npc:255693}: los clavos y los soportes están entre los escombros.",

	-- Step 102: Predatory stags
	["Predatory stags"] = "Ciervos depredadores",
	-- {npc:255693} Kala'th
	-- plural, as words: Predatory Hyjal Stags = {npc:256809} Predatory Hyjal Stag · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The Predatory Hyjal Stags roam the same meadows, east of {npc:255693}.\nCareful: Spectral Frostwyrms (61, elites) circle over the western meadows: keep out from under them."] = "Los Predatory Hyjal Stags recorren los mismos prados, al este de {npc:255693}.\nCuidado: los Spectral Frostwyrms (61, élites) vuelan en círculos sobre los prados del oeste: no te quedes debajo de ellos.",

	-- Step 104: Marrosis
	-- {npc:267113} Marrosis · {area:16868} Mourning's Rest
	["South to {npc:267113}, another wild god, at {area:16868}'s eastern edge."] = "Al sur, hasta {npc:267113}, otro dios salvaje, en el borde este de {area:16868}.",
	-- {quest:92317} Stolen Life · {npc:256222} Ketharas
	["{quest:92317}: for {npc:256222}, later in this guide; keep it"] = "{quest:92317}: para {npc:256222}, más adelante en esta guía; consérvala",

	-- Step 105: Bones and stolen life
	["Bones and stolen life"] = "Huesos y vida robada",
	-- {area:16868} Mourning's Rest
	-- plural, as words: Fleshflay Raveners = {npc:249228} Fleshflay Ravener · Death Wailers = {npc:249226} Death Wailer · Spectral Frostwyrms = {npc:255691} Spectral Frostwyrm
	["The sun-bleached bones lie along the western ruins of {area:16868}; the Fleshflay Raveners beside them carry the drop of stolen life. Work the western edge to keep clear of the flying level-61 patrols.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them."] = "",

	-- Step 106: Final Death
	-- {area:16868} Mourning's Rest · {item:274411} Survivor's Torch · {npc:260148} Scourge Reanimator · {area:16848} Elderwild
	["Burn the bone pile at the south-eastern end of {area:16868} with the {item:274411}: the {npc:260148} that answers carries the amulet. The hand-in waits for the ride back to {area:16848} at the end of this guide.\nCareful: the {npc:260148} is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared."] = "Quema la pila de huesos del extremo sureste de {area:16868} con la {item:274411}: el {npc:260148} que responde lleva el amuleto. La entrega espera a la vuelta a {area:16848}, al final de esta guía.\nCuidado: el {npc:260148} es de nivel 59-60: quema la pila al final, con la vida llena y las ruinas de alrededor despejadas.",

	-- Step 107: Final Death
	-- {npc:260148} Scourge Reanimator · {area:16848} Elderwild
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised. The hand-in waits for the ride back to {area:16848} at the end of this guide."] = "Para ir en grupo por debajo del nivel 58: el {npc:260148} que responde a la pila de huesos quemada es de nivel 59-60. Se recomienda ir en grupo. La entrega espera a la vuelta a {area:16848}, al final de esta guía.",

	-- Step 108: Final Death
	-- {npc:260148} Scourge Reanimator · {npc:244511} Zet'gan · {area:16848} Elderwild
	["A group choice below level 58: the {npc:260148} that answers the burnt bone pile is level 59-60. Grouping up is advised. {npc:244511} takes the amulet on the ride back to {area:16848} at the end of this guide."] = "Para ir en grupo por debajo del nivel 58: el {npc:260148} que responde a la pila de huesos quemada es de nivel 59-60. Se recomienda ir en grupo. {npc:244511} recibe el amuleto en la vuelta a {area:16848}, al final de esta guía.",

	-- Step 110: Whisperfur
	-- {npc:255771} Whisperfur · {area:16868} Mourning's Rest
	["The last kitten, {npc:255771}, plays at the southern end of {area:16868}."] = "La última cría, {npc:255771}, juega en el extremo sur de {area:16868}.",

	-- Step 111: Shalla'kal and Galvinquam Leafsyre
	-- {npc:255683} Shalla'kal · {npc:267109} Galvinquam Leafsyre
	["North to {npc:255683}, then {npc:267109} in the ruins south of her."] = "Al norte, hasta {npc:255683}, y luego {npc:267109}, en las ruinas al sur de ella.",

	-- Step 112: Inspect the corrupted growth
	["Inspect the corrupted growth"] = "",
	-- {area:16867} Shrine of Aviana · {npc:260825} Phoebe Highfeather
	["East from the Cradle towards the {area:16867}, where the Wormwing harpies nest: a corrupted growth on the shrine's western slope starts a quest for {npc:260825}."] = "Al este de la Cuna, hacia el {area:16867}, donde anidan las arpías Alagusano: un brote corrupto en la ladera oeste del santuario inicia una misión para {npc:260825}.",
	["remove the corrupted knots on the trees just north-west of the shrine, on your way"] = "quita los nudos corruptos de los árboles justo al noroeste del santuario, de camino",

	-- Step 113: Skylord Omnuron
	-- {npc:254131} Skylord Omnuron · {npc:260825} Phoebe Highfeather · {area:16867} Shrine of Aviana
	["{npc:254131} and {npc:260825} stand together at the {area:16867}."] = "{npc:254131} y {npc:260825} están juntos en el {area:16867}.",
	-- {quest:92500} A Bit of the Sky · {npc:256222} Ketharas
	["{quest:92500}: for {npc:256222}, later in this guide"] = "{quest:92500}: para {npc:256222}, más adelante en esta guía",

	-- Step 115: The Shrine of Aviana
	-- {area:16867} Shrine of Aviana
	["The {area:16867}"] = "El {area:16867}",

	-- Step 116: The harpy grounds
	["The harpy grounds"] = "El territorio de las arpías",
	-- {npc:256660} Thobon Sapclaw · {object:650219} Jewel of the Horizon (no name in this language: may be words) · {npc:260826} Zarrat Wormwing
	["The Wormwing harpies nest on the slopes north-west of the shrine. They drop the pinfeathers and {npc:256660}'s amulets; the bangles lie in their nests, the {object:650219} in a nest on the western slope, and {npc:260826}, who has Omnuron's spear, is among them. The corrupted knots grow on the trees just north-west of the shrine."] = "Las arpías Alagusano anidan en las laderas al noroeste del santuario. Sueltan las plumas nacientes y los amuletos de {npc:256660}; los brazaletes están en sus nidos, la Joya del Horizonte en un nido de la ladera oeste, y {npc:260826}, que tiene la lanza de Omnuron, anda entre ellas. Los nudos corruptos crecen en los árboles justo al noroeste del santuario.",

	-- Step 118: The way into the Deadwood camps
	["The way into the Deadwood camps"] = "La entrada a los campamentos Muertobosque",
	-- {area:17144} Malorne's Retreat · {area:16868} Mourning's Rest
	["The Deadwood camps fill {area:17144}, a sunken valley whose northern end runs in under the cliffs: there is no way down into it from {area:16868}. Go round to the valley's mouth in the south-east and follow it west, then north up into the camps, as players do."] = "Los campamentos Muertobosque llenan {area:17144}, un valle hundido cuyo extremo norte se mete bajo los acantilados: no hay forma de bajar a él desde {area:16868}. Rodea hasta la boca del valle, en el sureste, y síguelo al oeste y luego al norte, subiendo hasta los campamentos, como hacen los jugadores.",
	-- {area:17144} Malorne's Retreat
	["the mouth of the valley up into {area:17144}"] = "la boca del valle que sube hacia {area:17144}",

	-- Step 119: The Deadwood camps
	["The Deadwood camps"] = "Los campamentos Muertobosque",
	-- {quest:92446} Head Scratcher
	["South-west back towards Barkskin Burrow: the Deadwood camps on the slopes east of the burrow hold the Totemics and Fel-Tenders. An elite named {quest:92446} (level 60) may roam the camps' eastern end."] = "Al suroeste, de vuelta hacia Barkskin Burrow: en los campamentos Muertobosque de las laderas al este de la guarida están los totémicos y los Fel-Tenders. Un élite llamado {quest:92446} (nivel 60) puede rondar el extremo este de los campamentos.",

	-- Step 120: Head Scratcher
	-- {quest:92446} Head Scratcher · {npc:244511} Zet'gan
	["{quest:92446} is elite (level 60 in our data): grouping up is advised. Put {npc:244511}'s rabbit carcass down in the woods at the camps' eastern end, where the Horde players in our recordings fought him, and take his claws."] = "{quest:92446} es élite (nivel 60 en nuestros datos): se recomienda ir en grupo. Deja el cadáver de conejo de {npc:244511} en el bosque del extremo este de los campamentos, donde lo enfrentaron los jugadores de la Horda de nuestras grabaciones, y toma sus garras.",

	-- Step 121: Deadwood Den
	["Deadwood Den"] = "",
	-- {npc:244425} Barkskin Matriarch · {quest:91698} Barkskin Breakout · {npc:259874} Deadwood Warden · {npc:265026} Murkborn Elemental
	["North-west into Deadwood Den to the caged {npc:244425}: take {quest:91698}, kill a {npc:259874} (level 58) nearby for the key, free her and escort her out of the den.\nCareful: stay on the upper path north of the den's bottom pond, where a level 59 elite {npc:265026} patrols."] = "",
	-- {item:272936} Deadwood Key · {npc:259874} Deadwood Warden
	["{item:272936}, from {npc:259874}"] = "",
	-- {npc:244425} Barkskin Matriarch
	["escort the {npc:244425} out of Deadwood Den"] = "",

	-- Step 122: Barkskin Burrow
	-- {npc:256978} Brerufa · {quest:91696} Open Season · {npc:260661} Suma Mossmane · {npc:256660} Thobon Sapclaw
	["Back to {npc:256978} outside the burrow's mouth for {quest:91696}, then inside to the elders, {npc:260661} and {npc:256660}."] = "",

	-- Step 123: Malorne's Retreat
	-- {npc:249549} Fenwick Togglespring
	["East from Barkskin Burrow on the way back toward the Cradle: {npc:249549}, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him.\nCareful: Fenwick's tree overhangs a sheer cliff drop to the north: stay on the south side of the tree when swinging at the branch so you do not fall off the ledge."] = "",
	-- {npc:254501} Tree Branch
	["{npc:254501}, above Fenwick's head"] = "{npc:254501}, sobre la cabeza de Fenwick",

	-- Step 124: Fenwick's survival pack
	["Fenwick's survival pack"] = "La mochila de supervivencia de Fenwick",
	["His pack fell at the bottom of the cliff just north of the tree: ride around down the slope rather than jumping off the ledge. Its safety lock takes half a minute to discharge between the two hand-ins."] = "",

	-- Step 125: Galvinquam Leafsyre
	-- {area:17145} Cradle of Tranquility · {npc:267109} Galvinquam Leafsyre · {npc:255683} Shalla'kal
	["North-east into the {area:17145}: {npc:267109} rests in the ruins south of {npc:255683}, on your way."] = "Al noreste, hasta la {area:17145}: {npc:267109} descansa en las ruinas al sur de {npc:255683}, de camino.",
	-- {quest:96991} Trail Assist · {npc:264795} Marn Euhorn · {area:16849} Summit of Eternity
	["{quest:96991}: for {npc:264795} at the {area:16849}, later in this guide"] = "{quest:96991}: para {npc:264795} en la {area:16849}, más adelante en esta guía",

	-- Step 126: Jereman
	-- {npc:267158} Jereman
	["On to the old bridge over the Cradle: touch the crow effigy on it and {npc:267158} appears again."] = "Sigue hasta el puente viejo sobre la Cuna: toca la efigie de cuervo que hay en él y {npc:267158} aparece de nuevo.",
	-- {quest:96964} A Clever Creature · {npc:259695} Renalard · {area:16866} Dae'gun
	["{quest:96964}: for {npc:259695} in {area:16866}, just ahead"] = "{quest:96964}: para {npc:259695} en {area:16866}, un poco más adelante",

	-- Step 127: Johun "Punchy" Dillas
	-- {npc:249234} Johun "Punchy" Dillas · {area:16866} Dae'gun
	["North-east across the Cradle to {npc:249234}'s camp at the edge of {area:16866}."] = "Al noreste, cruzando la Cuna, hasta el campamento de {npc:249234} en el borde de {area:16866}.",

	-- Step 128: Elaena Moonwhisper, Witherbeard and Yashiro
	-- {npc:263406} Elaena Moonwhisper · {npc:249052} Witherbeard · {npc:267121} Yashiro
	["{npc:263406}, {npc:249052} and {npc:267121}"] = "{npc:263406}, {npc:249052} y {npc:267121}",
	-- {area:16866} Dae'gun · {npc:263406} Elaena Moonwhisper · {npc:249052} Witherbeard · {npc:267121} Yashiro
	["Into {area:16866}, north of the Cradle: the ruins of a Horde base, now held by demons. {npc:263406} and {npc:249052} camp at its western edge; {npc:267121}, a blademaster, waits a little east of them. Doomguards (elites, levels 58-59) walk among the demons: pull carefully."] = "Entra en {area:16866}, al norte de la Cuna: las ruinas de una base de la Horda, ahora en manos de demonios. {npc:263406} y {npc:249052} acampan en su borde oeste; {npc:267121}, un maestro de espadas, espera un poco al este de ellos. Hay guardias apocalípticos (élites, niveles 58-59) entre los demonios: atrae con cuidado.",

	-- Step 129: Maerion Thaelemaches
	-- {npc:267097} Maerion Thaelemaches · {area:16866} Dae'gun · {quest:97009} Maerion's Misery · {npc:267439} Doomguard Xarkul
	-- plural, as words: Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["North-east to {npc:267097} at the northern ruins of {area:16866}: take {quest:97009} so the Defiling Hounds drop their spikes while you work the other errands here.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps, and {npc:267439}, an elite (level 61), walks this corner: give them room."] = "Al noreste, hasta {npc:267097}, en las ruinas del norte de {area:16866}: acepta {quest:97009} para que los Defiling Hounds suelten sus púas mientras haces los otros encargos de aquí.\nCuidado: los Legion Hulks (60, élites raros) pisotean los campamentos de {area:16866}, y {npc:267439}, un élite (nivel 61), recorre esta esquina: dales espacio.",

	-- Step 130: Renalard
	-- {area:16866} Dae'gun · {npc:259695} Renalard
	["South-east across {area:16866} to {npc:259695}, the wild god, indoors at its south-eastern edge."] = "Al sureste, cruzando {area:16866}, hasta {npc:259695}, el dios salvaje, bajo techo en su borde sureste.",
	-- {quest:92335} Ashes of the Legion Ascent · {npc:256222} Ketharas
	["{quest:92335}: for {npc:256222}, later in this guide"] = "{quest:92335}: para {npc:256222}, más adelante en esta guía",

	-- Step 131: Dae'gun
	-- {area:16866} Dae'gun · {npc:259695} Renalard · {npc:265788} Kal'tinzan · {item:253249} Horde Flag · {object:656786} Troll Remains (no name in this language: may be words) · {quest:96998} Tribal Colors · {npc:255183} Jezerelle the Swaying · {npc:267439} Doomguard Xarkul
	-- plural, as words: Felguard Sentinels = {npc:249229} Felguard Sentinel · Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	-- was: ["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire, and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "Vuelve al oeste a través de {area:16866}: los Felguard Sentinels y los Defiling Hounds están por todas partes, los sabuesos llevan la esencia, y los escombros de la base de la Horda (alambre, chatarra y estiércol) están por todo el lugar. Enciende las dos hogueras de camino, explora la torre de la Horda del medio, recoge las cenizas de Azgalor al oeste de la torre y toma los suministros abandonados, unos pocos justo al noroeste de {npc:259695} y el resto en la mitad oeste: el mechón de pelaje de {npc:259695}, usado en un demonio, lo distrae mientras los tomas.\nHorda: los demonios de aquí también sueltan los Scraps of Horde Heraldry para {npc:265788}, la vieja {item:253249} está en el campamento al norte de la hoguera del sur, y los restos de trol del borde este del campamento inician {quest:96998}.\nCuidado: los Legion Hulks (60, élites raros) pisotean los campamentos de {area:16866}: dales espacio. {npc:255183} (61, rara) recorre el campamento al norte de la hoguera del sur: mantente lejos de ella.\nCuidado: hay guardias apocalípticos (élites, 58-59) entre los demonios, y {npc:267439} (élite, 61) recorre el campamento: atrae a los sabuesos y centinelas hacia ti, lejos de ellos."
	["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire (pull the Felguard Sentinels around it one at a time), and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "",
	["light it"] = "enciéndela",
	["scout the Horde tower"] = "explora la torre de la Horda",
	-- {object:656786} Troll Remains (no name in this language: may be words) · {quest:96998} Tribal Colors · {npc:244511} Zet'gan · {area:16848} Elderwild
	["{object:656786}: {quest:96998}, for {npc:244511} in {area:16848}; keep it"] = "Restos de trol: {quest:96998}, para {npc:244511} en {area:16848}; consérvala",

	-- Step 133: Drawing Down the Malevolent
	-- {npc:263394} Bethra'zel the Feeble · {npc:252457} Mazzogore · {npc:263406} Elaena Moonwhisper
	["{npc:263394} and {npc:252457} are level 60 elites until {npc:263406}'s eye drains them: drain each one first, then fight it. Drained, they are no longer elite and you can take them alone; players in our recordings killed both once drained."] = "{npc:263394} y {npc:252457} son élites de nivel 60 hasta que el ojo de {npc:263406} los drena: drena a cada uno primero y luego lucha. Drenados ya no son élites y puedes con ellos solo; los jugadores de nuestras grabaciones mataron a ambos una vez drenados.",

	-- Step 135: Bethra'zel the Feeble
	-- {npc:263394} Bethra'zel the Feeble · {npc:252457} Mazzogore · {npc:267439} Doomguard Xarkul · {area:16866} Dae'gun
	-- plural, as words: Legion Hulks = {npc:249238} Legion Hulk
	["{npc:263394} and {npc:252457} are level 60 elites until {npc:263394} is drained. {npc:267439}, a level 61 elite, patrols this corner of {area:16866}.\nLegion Hulks (level 60 rare elites) roam {area:16866}'s camps."] = "{npc:263394} y {npc:252457} son élites de nivel 60 hasta que {npc:263394} es drenado. {npc:267439}, un élite de nivel 61, recorre esta esquina de {area:16866}.\nLos Legion Hulks (élites raros de nivel 60) recorren los campamentos de {area:16866}.",

	-- Step 136: Maerion Thaelemaches
	-- {npc:267097} Maerion Thaelemaches · {area:16866} Dae'gun · {npc:263394} Bethra'zel the Feeble · {npc:267439} Doomguard Xarkul
	-- plural, as words: Defiling Hounds = {npc:249230} Defiling Hound · Legion Hulks = {npc:249238} Legion Hulk
	["North-east back to {npc:267097}, in the corner of {area:16866} where {npc:263394} stands: the Defiling Hounds around him drop any spikes you still need.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps, and {npc:267439}, an elite (level 61), walks this corner: give them room."] = "Al noreste, de vuelta con {npc:267097}, en la esquina de {area:16866} donde está {npc:263394}: los Defiling Hounds de alrededor sueltan las púas que todavía te falten.\nCuidado: los Legion Hulks (60, élites raros) pisotean los campamentos de {area:16866}, y {npc:267439}, un élite (nivel 61), recorre esta esquina: dales espacio.",

	-- Step 137: Blind Vengeance
	-- {npc:252457} Mazzogore
	["South-west to the Horde Mage Tower, on the way to {npc:252457}: climb to the top floor to signal the attack.\nCareful: Doomguards (elites, 58-59) patrol the ground around the tower's base: slip inside cleanly."] = "",
	-- plural, as words: Explosive Runeshards = {item:276145} Explosive Runeshard
	["Explosive Runeshards detonated"] = "",

	-- Step 138: Mazzogore
	-- {npc:252457} Mazzogore · {area:16866} Dae'gun · {npc:263394} Bethra'zel the Feeble
	["South-west to {npc:252457}, in the middle of {area:16866}: drain him with the eye first, as {npc:263394}, then kill him. Undrained, he is a level 60 elite.\nCareful: Doomguards (elites, 58-59) stand around him: pull him out to you."] = "Al suroeste, hasta {npc:252457}, en el medio de {area:16866}: drénalo primero con el ojo, como a {npc:263394}, y luego mátalo. Sin drenar, es un élite de nivel 60.\nCuidado: hay guardias apocalípticos (élites, 58-59) a su alrededor: atráelo hacia ti.",
	["Weaken him first"] = "",

	-- Step 139: Elaena Moonwhisper
	-- {quest:96025} As the Crow Flies · {npc:254915} Thisalee Crow
	["{quest:96025}: for {npc:254915} at the Summit"] = "{quest:96025}: para {npc:254915} en la Cumbre",

	-- Step 140: Maerion Thaelemaches
	-- {area:16866} Dae'gun · {npc:267097} Maerion Thaelemaches · {npc:259695} Renalard
	["East back across {area:16866} to {npc:267097} before heading south to {npc:259695}."] = "",

	-- Step 141: Renalard
	-- {npc:259695} Renalard
	["South-east to {npc:259695}."] = "Al sureste, hasta {npc:259695}.",

	-- Step 142: The Summit of Eternity
	-- {area:16849} Summit of Eternity
	["The {area:16849}"] = "La {area:16849}",
	-- {area:16849} Summit of Eternity · {npc:41861} Fayran Elthas · {npc:264795} Marn Euhorn · {npc:243855} Toron Rockhoof · {npc:254915} Thisalee Crow · {npc:40833} Tiala Whitemane · {npc:243815} Sebelia
	["East up to the {area:16849}, the druids' camp. {npc:41861}, the flight master, stands at its north end; {npc:264795}, {npc:243855} and {npc:254915} along the path south; {npc:40833} indoors next to Thisalee; {npc:243815}, the innkeeper, at the south-east end."] = "Al este, subiendo hasta la {area:16849}, el campamento de los druidas. {npc:41861}, el maestro de vuelo, está en su extremo norte; {npc:264795}, {npc:243855} y {npc:254915}, a lo largo del sendero hacia el sur; {npc:40833}, bajo techo junto a Thisalee; {npc:243815}, la tabernera, en el extremo sureste.",
	-- {npc:41861} Fayran Elthas
	["{npc:41861}, at the flight point"] = "{npc:41861}, en el punto de vuelo",
	-- {npc:243815} Sebelia · {quest:93197} Mending Communications · {npc:11118} Innkeeper Vizzie · {area:2255} Everlook
	["{npc:243815}: {quest:93197}: for {npc:11118} in {area:2255}, at the end"] = "{npc:243815}: {quest:93197}: para {npc:11118} en {area:2255}, al final",

	-- Step 144: As the Crow Flies
	-- {npc:254915} Thisalee Crow · {npc:263406} Elaena Moonwhisper
	["{npc:254915}, at the Summit, for {npc:263406}'s message."] = "{npc:254915}, en la Cumbre, por el mensaje de {npc:263406}.",

	-- Step 145: The Summit's Blackthorne quests
	["The Summit's Blackthorne quests"] = "Las misiones Puanegra de la Cumbre",
	-- {npc:260674} Ve'han Talongrasp
	["A group stop: the Blackthorne camps north-east of the Summit hold elite Outrunners, Priests and a Courier (60) as often as the Cultists and Adepts, with {npc:260674} (60, elite) in the middle and Ghansurok (61, elite) on the ridge. Grouping up is encouraged, look for people to do it with. Skip these if you are alone."] = "Una parada para grupo: en los campamentos Puanegra al noreste de la Cumbre hay avanzados, sacerdotes y un mensajero élites (60), tanto como cultores y adeptos, con {npc:260674} (60, élite) en el medio y Ghansurok (61, élite) en la cresta. Se recomienda ir en grupo; busca gente con quien hacerlas. Si vas solo, omítelas.",

	-- Step 146: Fly to the Tainted Foothills
	-- {npc:260626} Bluebell · {npc:249235} Kaylaena Springwhisper · {npc:256222} Ketharas
	["Fly down to {npc:260626} for {npc:249235} and {npc:256222}."] = "Vuela abajo hasta {npc:260626} por {npc:249235} y {npc:256222}.",

	-- Step 147: Kaylaena Springwhisper's workshop
	["North to the workshop. Turn the two gears and connect the two battery terminals on both sides of her glaive thrower. Ghansurok, the elite chimaera (level 61), prowls around the workshop: watch for him while you work."] = "Al norte, hasta el taller. Gira los dos engranajes y conecta los dos bornes de batería a ambos lados de su lanzaguja. Ghansurok, la quimera élite (nivel 61), ronda el taller: vigílala mientras trabajas.",

	-- Step 148: Ketharas
	["South-east to the Hermit's Abode with what the wild gods and Omnuron gave you."] = "Al sureste, hasta la Hermit's Abode, con lo que te dieron los dioses salvajes y Omnuron.",

	-- Step 152: Final Death, still not done
	-- {quest:92591} Final Death
	["{quest:92591}, still not done"] = "{quest:92591}, todavía sin terminar",
	-- {area:16868} Mourning's Rest · {quest:92591} Final Death
	["Still under 58 after the second pass through {area:16868}? Abandon {quest:92591}: the route doesn't come back for it."] = "¿Sigues por debajo del nivel 58 después de la segunda pasada por {area:16868}? Abandona {quest:92591}: la ruta no vuelve por ella.",

	-- Step 153: Final Death, still not done
	-- {quest:92592} Final Death
	["{quest:92592}, still not done"] = "{quest:92592}, todavía sin terminar",
	-- {area:16868} Mourning's Rest · {quest:92592} Final Death
	["Still under 58 after the second pass through {area:16868}? Abandon {quest:92592}: the route doesn't come back for it."] = "¿Sigues por debajo del nivel 58 después de la segunda pasada por {area:16868}? Abandona {quest:92592}: la ruta no vuelve por ella.",

	-- Step 154: Back to Elderwild
	-- {area:16848} Elderwild
	["Back to {area:16848}"] = "De vuelta a {area:16848}",
	-- {area:16848} Elderwild · {npc:265788} Kal'tinzan · {npc:244511} Zet'gan
	["Horde: ride west across the foothills and north up the valley to {area:16848}, about four minutes, for {npc:265788}'s flags, {npc:244511}'s amulet and his war paint wrap, then back up to the Summit."] = "Horda: ve al oeste cruzando las colinas y al norte subiendo por el valle hasta {area:16848}, unos cuatro minutos, por las banderas de {npc:265788}, el amuleto de {npc:244511} y su envoltorio de pintura de guerra; luego vuelve a subir a la Cumbre.",
	-- {npc:244511} Zet'gan · {quest:96999} Wrap Return · {npc:3187} Tai'tasi · {area:367} Sen'jin Village · {zone:1411} Durotar
	["{npc:244511}: {quest:96999}, for {npc:3187} in {area:367}, {zone:1411}; take it only if you'll pass by"] = "{npc:244511}: {quest:96999}, para {npc:3187} en {area:367}, {zone:1411}; tómala solo si vas a pasar por ahí",

	-- Step 155: Back to Elderwild
	-- {npc:244517} Sefira Everbright · {area:16848} Elderwild
	["Alliance: the amulet from the second pass goes to {npc:244517}: ride west across the foothills and north up the valley to {area:16848}, about four minutes, then back up to the Summit."] = "Alianza: el amuleto de la segunda pasada es para {npc:244517}: ve al oeste cruzando las colinas y al norte subiendo por el valle hasta {area:16848}, unos cuatro minutos; luego vuelve a subir a la Cumbre.",

	-- Step 157: To the Summit of Eternity
	-- {npc:244517} Sefira Everbright · {npc:254915} Thisalee Crow
	["{npc:244517}: for {npc:254915} at the Summit, next"] = "{npc:244517}: para {npc:254915} en la Cumbre, a continuación",

	-- Step 158: To the Summit of Eternity
	-- {npc:244511} Zet'gan · {npc:254915} Thisalee Crow
	["{npc:244511}: for {npc:254915} at the Summit, next"] = "{npc:244511}: para {npc:254915} en la Cumbre, a continuación",

	-- Step 159: Zet'gan
	-- {quest:92446} Head Scratcher
	["{quest:92446}'s claws"] = "Las garras de {quest:92446}",

	-- Step 160: Tiala Whitemane
	-- {area:16849} Summit of Eternity · {npc:40833} Tiala Whitemane · {npc:254915} Thisalee Crow
	["Back up to the {area:16849}: {npc:40833} waits indoors next to {npc:254915}."] = "",

	-- Step 161: Thisalee Crow
	-- {npc:254915} Thisalee Crow · {npc:40833} Tiala Whitemane
	["{npc:254915}, next to {npc:40833} at the Summit."] = "{npc:254915}, junto a {npc:40833} en la Cumbre.",

	-- Step 162: Cleansing Winds
	-- plural, as words: Mountain Squallclimbers = {npc:249491} Mountain Squallclimber · Wildbreath Chimaeroks = {npc:249490} Wildbreath Chimaerok
	["Hunt Mountain Squallclimbers (level 58) on the slopes east of the Summit camp and Wildbreath Chimaeroks (level 58) west and south-west of the Blackthorne camps, staying clear of the Blackthorne cultists and their elites to the north."] = "",

	-- Step 164: Arch Absolution
	-- {npc:264795} Marn Euhorn
	["Ride north-east to Archimonde's remains and let {npc:264795}'s incense ward the air around them, keeping west of the Blackthorne elites."] = "",

	-- Step 167: The Blackthorne camps
	["The Blackthorne camps"] = "Los campamentos Puanegra",
	-- {npc:260674} Ve'han Talongrasp · {npc:40833} Tiala Whitemane
	-- was: ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Los cultores Puanegra acampan en las laderas al noreste de la Cumbre (nivel 60, con avanzados, sacerdotes y un mensajero élites entre ellos: atrae con cuidado). {npc:260674}, un élite (nivel 60) que los dirige, está entre ellos: déjalo tranquilo. Ghansurok, una quimera élite (nivel 61), también ronda la cresta al norte de los campamentos.\nEl bastón de {npc:40833} le quita la protección a un miembro del Pacto, y los cultores y adeptos también cuentan para Thisalee. Los cultores llevan el kris y los adeptos el bastón; las semillas de espino están en el bosque de ahí, y los hipogrifos y las quimeras recorren las laderas alrededor. Todavía no está terminado en nuestras grabaciones: si algo aquí no cuadra, avísanos."
	["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff, and the thorn seeds lie in the woods there."] = "",

	-- Step 168: The Blackthorne camps
	-- {npc:260674} Ve'han Talongrasp
	-- was: ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Los cultores Puanegra acampan en las laderas al noreste de la Cumbre (nivel 60, con avanzados, sacerdotes y un mensajero élites entre ellos: atrae con cuidado). {npc:260674}, un élite (nivel 60) que los dirige, está entre ellos: déjalo tranquilo. Ghansurok, una quimera élite (nivel 61), también ronda la cresta al norte de los campamentos.\nLos cultores llevan el kris y los adeptos el bastón; las semillas de espino están en el bosque de ahí, y los hipogrifos y las quimeras recorren las laderas de alrededor. Todavía no lo terminamos en nuestras grabaciones: si algo aquí está mal, avísanos."
	["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff, and the thorn seeds lie in the woods there."] = "",

	-- Step 171: Fly to Everlook
	-- {npc:41861} Fayran Elthas · {area:2255} Everlook
	["{npc:41861} flies you to {area:2255}."] = "{npc:41861} te lleva volando a {area:2255}.",

	-- Step 172: Innkeeper Vizzie
	-- {npc:11118} Innkeeper Vizzie · {area:2255} Everlook · {zone:1452} Winterspring
	["{npc:11118} is in {area:2255}'s inn. She has more mail for you in {zone:1452}, outside this guide."] = "{npc:11118} está en la posada de {area:2255}. Tiene más correo para ti en {zone:1452}, fuera de esta guía.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A group choice: {npc:263394} and {npc:252457} are level 60 elites until {npc:263406}'s eye drains them. Drain each one first, then fight it; players in our recordings killed both once drained. Grouping up is advised."] = "Para ir en grupo: {npc:263394} y {npc:252457} son élites de nivel 60 hasta que el ojo de {npc:263406} los drena. Drena a cada uno primero y luego pelea; los jugadores de nuestras grabaciones mataron a los dos una vez drenados. Se recomienda ir en grupo.",
	-- ["Back to {npc:264089}, then the ghostly {npc:255009} at {area:16868}'s western edge, where the recording met him, on your way west."] = "De vuelta con {npc:264089}, y luego el fantasmal {npc:255009} en el borde oeste de {area:16868}, donde lo encontró la grabación, de camino al oeste.",
	-- ["Back up to the {area:16849}: {npc:260626}, at the ancients' outpost, flies there, and your Hearthstone is bound there."] = "De vuelta arriba, a la {area:16849}: {npc:260626}, en el puesto de los ancianos, vuela hasta allí, y tu piedra de hogar está vinculada ahí.",
	-- ["Fill {npc:267109}'s gourd at the falls beside the bridge. {npc:255685}, one of {npc:255683}'s kittens, plays just west of the falls: walk up to her."] = "Llena el calabacino de {npc:267109} en la cascada junto al puente. {npc:255685}, una de las crías de {npc:255683}, juega justo al oeste de la cascada: acércate a ella.",
	-- ["Four workstations stand in the Ashen camp: throw a pinecone at each, from the south up."] = "Hay cuatro estaciones de trabajo en el campamento Ashen: tira una piña a cada una, de sur a norte.",
	-- ["His pack fell just north of the tree. Its safety lock takes half a minute to discharge between the two hand-ins."] = "Su mochila cayó justo al norte del árbol. Su cierre de seguridad tarda medio minuto en descargarse entre las dos entregas.",
	-- ["His pack fell just north of the tree. Open it, then wait half a minute while its safety lock discharges before you open it again."] = "Su mochila cayó justo al norte del árbol. Ábrela y espera medio minuto a que se descargue su cierre de seguridad antes de volver a abrirla.",
	-- ["Indoors at the Summit, next to {npc:254915}."] = "Bajo techo en la Cumbre, junto a {npc:254915}.",
	-- ["Into the burrow for the elders, {npc:260661} and {npc:256660}."] = "Entra en la guarida por los ancianos, {npc:260661} y {npc:256660}.",
	-- ["New in Forever: this guide follows what players did on {area:616}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{area:616} lies south of {zone:1452}. Fly to {area:2255} (from Theramore on the Alliance route; the Horde route already ends there), bind your Hearthstone at the inn (partway through this guide {npc:256222} sends you to {area:493}, and the way there starts in {area:2255}), then ride south down the road through {area:2249} and on through {area:2256}, which leads up into {area:616}.\nCareful: elites stand along the whole way in. Frostmaul Giants and Preservers (59-60) flank the road through {area:2249}, and Hederine Slayers, Initiates and Manastalkers (57-58) line {area:2256} from its mouth to the zone line, with {npc:10201} (61) on its east side. Follow the arrows' line at full speed, never stop or fight on the way, and don't turn off it."] = "Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {area:616}. Si un paso está mal, avísanos en el Discord o el GitHub de Polestar e indica el paso.\n{area:616} está al sur de {zone:1452}. Vuela a {area:2255} (desde Theramore en la ruta de la Alianza; la ruta de la Horda ya termina ahí), vincula tu piedra de hogar en la posada (a mitad de esta guía {npc:256222} te manda a {area:493}, y el camino hasta allí empieza en {area:2255}), y luego baja al sur por el camino que cruza {area:2249} y sigue por {area:2256}, que sube hasta {area:616}.\nCuidado: hay élites a lo largo de todo el camino. Gigantes y valedores Machacahielo (59-60) flanquean el camino por {area:2249}, y Destripadores, Iniciados y Acechamaná Hederine (57-58) bordean {area:2256} desde su entrada hasta el límite de la zona, con {npc:10201} (61) en su lado este. Sigue la línea de las flechas a toda velocidad, no te detengas ni pelees en el camino y no te desvíes.",
	-- ["North-east to {npc:263394}. Drain him first: use {npc:263406}'s eye on him, and only then fight him. Undrained, he and {npc:252457} are level 60 elites. {npc:267439}, an elite (level 61), walks this corner of {area:16866}: keep out of his way.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room."] = "Al noreste, hasta {npc:263394}. Drénalo primero: usa el ojo de {npc:263406} sobre él, y solo entonces pelea. Sin drenar, él y {npc:252457} son élites de nivel 60. {npc:267439}, un élite (nivel 61), recorre esta esquina de {area:16866}: no te cruces en su camino.\nCuidado: los Legion Hulks (60, élites raros) pisotean los campamentos de {area:16866}: dales espacio.",
	-- ["South Bonfire"] = "South Bonfire",
	-- ["South down the west side of the shrub field to the ancients' outpost: kill the {npc:248395} you pass for {npc:249235}. {npc:260626}, the flight mistress, waits by the outpost; {npc:248367} and {npc:265586} stand with the ancient {npc:248366}."] = "Al sur por el lado oeste del campo de arbustos hasta el puesto de los ancianos: mata los {npc:248395} que encuentres para {npc:249235}. {npc:260626}, la maestra de vuelo, espera junto al puesto; {npc:248367} y {npc:265586} están con el anciano {npc:248366}.",
	-- ["Southeast Bonfire"] = "Southeast Bonfire",
	-- ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nThe Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Los cultores Puanegra acampan en las laderas al noreste de la Cumbre (nivel 60, con avanzados, sacerdotes y un mensajero élites entre ellos: atrae con cuidado). {npc:260674}, un élite (nivel 60) que los dirige, está entre ellos: déjalo tranquilo. Ghansurok, una quimera élite (nivel 61), también ronda la cresta al norte de los campamentos.\nLos cultores llevan el kris y los adeptos el bastón; las semillas de espino están en el bosque de ahí, y los hipogrifos y las quimeras recorren las laderas de alrededor. Todavía no lo terminamos en nuestras grabaciones: si algo aquí está mal, avísanos.",
	-- ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\nUse {npc:40833}'s staff on a Pact member to strip its ward, then kill it, ten times: pick Cultists and Adepts, whom Thisalee wants dead too. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Los cultores Puanegra acampan en las laderas al noreste de la Cumbre (nivel 60, con avanzados, sacerdotes y un mensajero élites entre ellos: atrae con cuidado). {npc:260674}, un élite (nivel 60) que los dirige, está entre ellos: déjalo tranquilo. Ghansurok, una quimera élite (nivel 61), también ronda la cresta al norte de los campamentos.\nUsa el bastón de {npc:40833} sobre un miembro del Pacto para quitarle su protección y luego mátalo, diez veces: elige cultores y adeptos, a quienes Thisalee también quiere muertos. Los cultores llevan el kris y los adeptos el bastón; las semillas de espino están en el bosque de ahí, y los hipogrifos y las quimeras recorren las laderas de alrededor. Todavía no lo terminamos en nuestras grabaciones: si algo aquí está mal, avísanos.",
	-- ["The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). {npc:260674}, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.\n{npc:40833}'s staff strips a Pact member's ward, and Cultists and Adepts count for Thisalee too. The Cultists carry the kris and the Adepts the staff; the thorn seeds lie in the woods there, and the hippogryphs and chimaeras roam the slopes all around. Not finished in our recordings yet: if something here is off, tell us."] = "Los cultores Puanegra acampan en las laderas al noreste de la Cumbre (nivel 60, con avanzados, sacerdotes y un mensajero élites entre ellos: atrae con cuidado). {npc:260674}, un élite (nivel 60) que los dirige, está entre ellos: déjalo tranquilo. Ghansurok, una quimera élite (nivel 61), también ronda la cresta al norte de los campamentos.\nEl bastón de {npc:40833} le quita la protección a un miembro del Pacto, y los cultores y adeptos también cuentan para Thisalee. Los cultores llevan el kris y los adeptos el bastón; las semillas de espino están en el bosque de ahí, y los hipogrifos y las quimeras recorren las laderas alrededor. Todavía no está terminado en nuestras grabaciones: si algo aquí no cuadra, avísanos.",
	-- ["The Hyjal Owls roost on the slopes between {npc:264089} and Barkskin Burrow: their feathers are for {area:16848}.\nCareful: Death Wailers (61, rare elites) drift over the western slopes: give them a wide berth.\nCareful: Grimroot, an elite treant (level 60), walks the slopes beside {npc:264089}. He leaves you alone unless you hit him: don't, and pull the owls away from his path."] = "Los búhos de Hyjal anidan en las laderas entre {npc:264089} y Barkskin Burrow: sus plumas son para {area:16848}.\nCuidado: los sollozadores de la muerte (61, élites raros) flotan sobre las laderas del oeste: mantente bien lejos.\nCuidado: Grimroot, un ent élite (nivel 60), recorre las laderas junto a {npc:264089}. No te ataca a menos que lo golpees: no lo hagas, y aleja a los búhos de su camino.",
	-- ["The Scourge hold the ruins of {area:16868}, east of {area:16848}: Fleshflay Raveners and Forgotten Soldiers everywhere, Eternal Sentries among them.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way.\nCareful: Grimroot, the elite treant (level 60), walks the slopes on the way in. He leaves you alone unless you hit him: give him room."] = "La Plaga ocupa las ruinas de {area:16868}, al este de {area:16848}: Fleshflay Raveners y Forgotten Soldiers por todas partes, con Eternal Sentries entre ellos.\nCuidado: los sollozadores de la muerte (61, élites raros) flotan sobre {area:16868}: no te cruces en su camino.\nCuidado: Grimroot, el ent élite (nivel 60), recorre las laderas de la entrada. No te ataca a menos que lo golpees: dale espacio.",
	-- ["The pinecones lie under the healthy trees just south of the bone pile, on the scar's south-western rim, and a few east of the Crow."] = "Las piñas están bajo los árboles sanos justo al sur de la pila de huesos, en el borde suroeste de la cicatriz, y unas pocas al este del cuervo.",
	-- ["The shrine is a pair of standing stones west of the Hermit's Abode, on the way back to the outpost: bury the remains there."] = "El santuario es un par de piedras erguidas al oeste de la Hermit's Abode, de camino de vuelta al puesto: entierra los restos ahí.",
	-- ["The slimes are thickest in the scar's south-western corner."] = "Las babosas abundan más en la esquina suroeste de la cicatriz.",
	-- ["The sun-bleached bones lie all over {area:16868}; the Fleshflay Raveners there carry the drop of stolen life.\nCareful: Death Wailers (61, rare elites) drift over {area:16868}: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them."] = "Los huesos blanqueados por el sol están por todo {area:16868}; los Fleshflay Raveners de ahí llevan la gota de vida robada.\nCuidado: los sollozadores de la muerte (61, élites raros) flotan sobre {area:16868}: no te cruces en su camino. Los Spectral Frostwyrms (61, élites) vuelan en círculos sobre los prados de alrededor: no te quedes debajo de ellos.",
	-- ["Up to the {area:16849}"] = "Sube a la {area:16849}",
	-- ["West across the slope from the scar: {npc:278305} waits alone."] = "Al oeste, cruzando la ladera desde la cicatriz: {npc:278305} espera solo.",
	-- ["West along the southern slopes to {area:17144}: {npc:249549}, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him."] = "Al oeste por las laderas del sur hasta {area:17144}: {npc:249549}, un piloto de pruebas gnomo, cuelga enredado en un árbol. Una rama firme está justo al sur de él.",
	-- ["West to the bone pile by the slime pools: throw the warlocks' bones on it, then hand the quest in at the pile itself. Handing it in wakes the {npc:264306}, an elite (level 58) that hits hard: unless you are grouped for it, hand in and ride clear at once."] = "Al oeste, hasta la pila de huesos junto a los charcos de babosas: tira encima los huesos de los brujos y luego entrega la misión en la propia pila. Al entregarla despierta el {npc:264306}, un élite (nivel 58) que pega fuerte: salvo que vayas en grupo para él, entrega y aléjate de inmediato.",
	-- ["West to the outpost."] = "Al oeste, hasta el puesto.",
	-- ["West to the overlook above the valley: the veteran's old scabbard lies there. Hand his quest in at the scabbard and take the next from it, then use the scabbard in your bags to call his spirit and listen to his story."] = "Al oeste, hasta el mirador sobre el valle: ahí está la vieja vaina del veterano. Entrega su misión en la vaina y toma la siguiente de ella; luego usa la vaina desde tus bolsas para invocar su espíritu y escuchar su historia.",
	-- ["Work west back through {area:16866}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it. Light the two bonfires on your way, scout the Horde tower in the middle, take Azgalor's ashes west of the tower, and pick up the abandoned supplies, a few just north-west of {npc:259695} and the rest in the western half: {npc:259695}'s tuft of fur, used on a demon, distracts it while you take them.\nHorde: the demons here also drop the Scraps of Horde Heraldry for {npc:265788}, the old {item:253249} stands in the camp north of the south bonfire, and the {object:656786} at the camp's eastern edge start {quest:96998}.\nCareful: Legion Hulks (60, rare elites) stomp through {area:16866}'s camps: give them room. {npc:255183} (61, rare) walks the camp north of the south bonfire: keep away from her.\nCareful: Doomguards (elites, 58-59) stand among the demons, and {npc:267439} (elite, 61) walks the camp: pull the hounds and sentinels to you, away from them."] = "Vuelve al oeste a través de {area:16866}: los Felguard Sentinels y los Defiling Hounds están por todas partes, los sabuesos llevan la esencia, y los escombros de la base de la Horda (alambre, chatarra y estiércol) están por todo el lugar. Enciende las dos hogueras de camino, explora la torre de la Horda del medio, recoge las cenizas de Azgalor al oeste de la torre y toma los suministros abandonados, unos pocos justo al noroeste de {npc:259695} y el resto en la mitad oeste: el mechón de pelaje de {npc:259695}, usado en un demonio, lo distrae mientras los tomas.\nHorda: los demonios de aquí también sueltan los Scraps of Horde Heraldry para {npc:265788}, la vieja {item:253249} está en el campamento al norte de la hoguera del sur, y los restos de trol del borde este del campamento inician {quest:96998}.\nCuidado: los Legion Hulks (60, élites raros) pisotean los campamentos de {area:16866}: dales espacio. {npc:255183} (61, rara) recorre el campamento al norte de la hoguera del sur: mantente lejos de ella.\nCuidado: hay guardias apocalípticos (élites, 58-59) entre los demonios, y {npc:267439} (élite, 61) recorre el campamento: atrae a los sabuesos y centinelas hacia ti, lejos de ellos.",
}
