-- Spanish (Latin America) (esMX): the guide forever/class/shaman/call-of-air-alliance (forever/class/shaman/call-of-air-alliance.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:94789} Call of Air
	["{quest:94789} and the Tempest's Weapons (Alliance)"] = "{quest:94789} y las armas de la Tempestad (Alianza)",
	-- {item:5178} Air Totem
	["The {item:5178} that lets you place air totems, then a weapon of your choice at 40."] = "El {item:5178} que te permite colocar tótems de aire, y luego un arma a tu elección a nivel 40.",

	-- Step 1: Eldrun Stormbreaker
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {npc:259023} Veyric Thunderhame · {zone:1417} Arathi Highlands · {spell:10596} Nature Resistance · {item:5178} Air Totem
	["At 30 {npc:258098}, the shaman trainer in {zone:1455}, sends you to {npc:259023} in {zone:1417}. Your level 30 air totems (Grounding, {spell:10596}) need the {item:5178} he gives."] = "A nivel 30, {npc:258098}, el instructor de chamanes en {zone:1455}, te manda con {npc:259023} en {zone:1417}. Tus tótems de aire de nivel 30 (Derribo, {spell:10596}) necesitan {item:5178}, que te da él.",

	-- Step 2: Veyric Thunderhame
	-- {npc:259023} Veyric Thunderhame · {area:321} Hammerfall · {area:320} Refuge Pointe
	["{npc:259023} camps in the hills just west of {area:321}, the Horde town in the north-east of Arathi: mind its guards. Fly to {area:320} and head north-east."] = "{npc:259023} acampa en las colinas justo al oeste de {area:321}, el pueblo de la Horda en el noreste de Arathi: cuidado con sus guardias. Vuela a {area:320} y ve al noreste.",
	-- {npc:259023} Veyric Thunderhame · {item:5178} Air Totem
	["{npc:259023}: your {item:5178}"] = "{npc:259023}: tu {item:5178}",

	-- Step 3: Veyric Thunderhame
	-- {quest:96264} Elemental Aid · {npc:4421} Charlga Razorflank · {area:1717} Razorfen Kraul · {npc:259023} Veyric Thunderhame
	["{quest:96264} sends you to {npc:4421}, a level 33 elite at the end of {area:1717}: {npc:259023}'s next quest waits for 32."] = "{quest:96264} te envía con {npc:4421}, una élite de nivel 33 al final de {area:1717}: la siguiente misión de {npc:259023} espera el nivel 32.",

	-- Step 4: Charlga Razorflank
	-- {area:1717} Razorfen Kraul · {zone:1413} Barrens · {npc:4421} Charlga Razorflank · {spell:8292} Chain Bolt · {spell:139} Renew · {item:274463} Tattered Note
	["{area:1717} is a five-player dungeon at the southern edge of the {zone:1413} (the arrow points at its entrance); {npc:4421} (level 33 elite) is its last boss. She casts {spell:8292}, {spell:139} on her allies and Purity; the {item:274463} drops only from her."] = "{area:1717} es una mazmorra de cinco jugadores en el borde sur de {zone:1413} (la flecha señala su entrada); {npc:4421} (élite de nivel 33) es su último jefe. Lanza {spell:8292}, {spell:139} sobre sus aliados y Pureza; {item:274463} solo lo suelta ella.",
	-- {item:274463} Tattered Note · {npc:4421} Charlga Razorflank
	["{item:274463}, from {npc:4421}"] = "{item:274463}, de {npc:4421}",

	-- Step 6: Twisted Fire Totems
	-- plural, as words: Twisted Fire Totems = {item:274044} Twisted Fire Totem
	["Twisted Fire Totems"] = "Tótems de fuego retorcidos",
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {npc:3560} Healing Ward
	-- plural, as words: Twisted Fire Totems = {item:274044} Twisted Fire Totem · Fire Nova Totems = {npc:5879} Fire Nova Totem
	["Five Twisted Fire Totems. The Stonevault troggs (Skullthumpers, Bonesnappers and Shamans, level 37-41) south of {area:338} in the {zone:1418} carry them; the Shamans drop Fire Nova Totems and a {npc:3560}, the Bonesnappers run for help when hurt. Respawn about five minutes."] = "Cinco Tótems de fuego retorcidos. Los troggs Cámara de Piedra (aplastacráneos, cascahuesos y chamanes, nivel 37-41) al sur de {area:338}, en {zone:1418}, los llevan; los chamanes ponen Tótems de nova de fuego y un {npc:3560}, y los cascahuesos huyen a pedir ayuda cuando están heridos. Reaparecen en unos cinco minutos.",

	-- Step 7: Twisted Earth Totems
	-- plural, as words: Twisted Earth Totems = {item:274045} Twisted Earth Totem
	["Twisted Earth Totems"] = "Tótems de tierra retorcidos",
	-- {area:75} Stonard · {zone:1435} Swamp of Sorrows
	-- plural, as words: Twisted Earth Totems = {item:274045} Twisted Earth Totem · The Lost Ones = {npc:256028} The Lost One
	["Five Twisted Earth Totems. The Lost Ones (murlocs, level 34-39) north and north-east of {area:75} in the {zone:1435} carry them; most run for help when hurt."] = "Cinco Tótems de tierra retorcidos. Los Perdidos (múrlocs, nivel 34-39) al norte y noreste de {area:75}, en {zone:1435}, los llevan; la mayoría huye a pedir ayuda cuando está herida.",

	-- Step 8: Twisted Water Totems
	-- plural, as words: Twisted Water Totems = {item:274046} Twisted Water Totem
	["Twisted Water Totems"] = "Tótems de agua retorcidos",
	-- {area:496} Brackenwall Village · {zone:1445} Dustwallow Marsh
	-- plural, as words: Twisted Water Totems = {item:274046} Twisted Water Totem
	["Five Twisted Water Totems. The Mirefin murlocs (level 35-38) north-east of {area:496} in northern {zone:1445} carry them."] = "Cinco Tótems de agua retorcidos. Los múrlocs Aleta Fango (nivel 35-38) al noreste de {area:496}, en el norte de {zone:1445}, los llevan.",

	-- Step 9: Twisted Air Totems
	-- plural, as words: Twisted Air Totems = {item:274047} Twisted Air Totem
	["Twisted Air Totems"] = "Tótems de aire retorcidos",
	-- {area:2408} Shadowprey Village · {zone:1443} Desolace · {spell:9654} Jumping Lightning
	-- plural, as words: Twisted Air Totems = {item:274047} Twisted Air Totem
	["Five Twisted Air Totems. The Maraudine centaurs (level 36-40) north and north-east of {area:2408} in western {zone:1443} carry them; the Scouts drop one nearly every other kill. Wranglers Net and Disarm, Windchasers heal, Stormers throw {spell:9654}: pull one at a time. Respawn about five minutes."] = "Cinco Tótems de aire retorcidos. Los centauros Maraudine (nivel 36-40) al norte y noreste de {area:2408}, en el oeste de {zone:1443}, los llevan; los exploradores sueltan uno casi en una de cada dos muertes. Los domadores lanzan red y desarman, los cazavientos curan y los tormenteros lanzan {spell:9654}: atráelos de a uno. Reaparecen en unos cinco minutos.",

	-- Step 11: The steam pools
	["The steam pools"] = "Las pozas de vapor",
	-- {npc:259023} Veyric Thunderhame · {item:268582} Corrupted Totems · {zone:1441} Thousand Needles · {area:489} Thalanaar · {zone:1444} Feralas · {area:484} Freewind Post · {npc:216474} Ravaging Tempest · {item:212792} Eye of the Tempest
	-- was: ["{npc:259023} hands you the {item:268582}. {zone:1441} is far: the boat to Theramore and the road west, or fly to {area:489} on the {zone:1444} border and head east into the canyon. Place the {item:268582} at the steam pools north-west of {area:484} to call the corrupted elementals and then the {npc:216474}; Razormane quilboar join the fight while the ritual runs. A group quest: bring at least one or two friends. The {item:212792} drops about every other kill, and every group member can loot it."] = "{npc:259023} te da {item:268582}. {zone:1441} está lejos: el barco a Theramore y el camino al oeste, o vuela a {area:489}, en la frontera con {zone:1444}, y ve al este hacia el cañón. Coloca {item:268582} en las pozas de vapor al noroeste de {area:484} para llamar a los elementales corrompidos y luego a la {npc:216474}; los jabaespines Crines de Acero se unen a la pelea mientras dura el ritual. Es una misión de grupo: lleva al menos uno o dos amigos. {item:212792} cae más o menos en una de cada dos muertes, y todos los del grupo pueden saquearlo."
	["{npc:259023} hands over the {item:268582}. {zone:1441} is far: the boat to Theramore and the road west, or the flight to {area:489} on the {zone:1444} border and east into the canyon. The totems at the steam pools north-west of {area:484} call the corrupted elementals and then the {npc:216474}; Razormane quilboar join the fight while the ritual runs. A group quest: one or two friends at least. The {item:212792} drops about every other kill, and every group member can loot it."] = "{npc:259023} entrega {item:268582}. {zone:1441} está lejos: el barco a Theramore y el camino al oeste, o el vuelo a {area:489}, en la frontera con {zone:1444}, y al este hacia el cañón. Los tótems en las pozas de vapor al noroeste de {area:484} llaman a los elementales corrompidos y luego a la {npc:216474}; los jabaespines Crines de Acero se unen a la pelea mientras dura el ritual. Es una misión de grupo: uno o dos amigos como mínimo. {item:212792} cae más o menos en una de cada dos muertes, y todos los del grupo pueden saquearlo.",
	-- {item:212792} Eye of the Tempest · {npc:216474} Ravaging Tempest
	["{item:212792}, from the {npc:216474}"] = "{item:212792}, de {npc:216474}",

	-- Step 13: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher · {zone:1416} Alterac Mountains · {area:272} Tarren Mill · {item:280607} Lightning's Grasp · {item:280605} Tidebringer's Claw · {item:280604} Rage of the Storm
	["{npc:6176} camps in the ruins in the east of {zone:1416}: from {area:272} follow the river east of town north into the hills. Pick your weapon: {item:280607}, {item:280605} or {item:280604}."] = "{npc:6176} acampa en las ruinas del este de {zone:1416}: desde {area:272} sigue el río al este del pueblo hacia el norte, hasta las colinas. Elige tu arma: {item:280607}, {item:280605} o {item:280604}.",
	-- {npc:6176} Bath'rah the Windwatcher · {item:280696} Elementalist's Guard
	["{npc:6176}: the {item:280696} and your weapon"] = "{npc:6176}: {item:280696} y tu arma",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 30 {npc:258098}, the shaman trainer in {zone:1455}, sends you to {npc:259023} in {zone:1417}."] = "A nivel 30, {npc:258098}, el instructor de chamanes de {zone:1455}, te envía con {npc:259023} en {zone:1417}.",
	-- ["The Lost Ones in the north of the {zone:1435} carry the Twisted Earth Totems."] = "Los perdidos del norte de {zone:1435} llevan los tótems de tierra retorcidos.",
	-- ["The Maraudine centaurs of western {zone:1443} carry the Twisted Air Totems."] = "Los centauros Maraudine del oeste de {zone:1443} llevan los tótems de aire retorcidos.",
	-- ["The Mirefin murlocs of northern {zone:1445} carry the Twisted Water Totems."] = "Los múrlocs Ancalodo del norte de {zone:1445} llevan los tótems de agua retorcidos.",
	-- ["The Stonevault troggs in the south of the {zone:1418} carry the Twisted Fire Totems."] = "Los troggs Grutacanto del sur de {zone:1418} llevan los tótems de fuego retorcidos.",
	-- ["{area:1717} is a dungeon at the southern edge of the {zone:1413} (the arrow points at its entrance); {npc:4421} is its last boss. Bring a group."] = "{area:1717} es un calabozo en el extremo sur de {zone:1413} (la flecha apunta a su entrada); {npc:4421} es su último jefe. Lleva un grupo.",
	-- ["{npc:259023} camps in the northern hills of {zone:1417}."] = "{npc:259023} acampa en las colinas del norte de {zone:1417}.",
	-- ["{npc:259023} hands you the {item:268582}. {zone:1441} is far: the boat to Theramore and the road west, or fly to {area:489} on the {zone:1444} border and head east into the canyon. Place the {item:268582} at the steam pools north-west of {area:484} to call the corrupted elementals and then the {npc:216474}; Razormane quilboar join the fight while the ritual runs. A group quest: bring at least one or two friends. The {item:212792} drops about every other kill, and every group member can loot it."] = "{npc:259023} te da {item:268582}. {zone:1441} está lejos: el barco a Theramore y el camino al oeste, o vuela a {area:489}, en la frontera con {zone:1444}, y ve al este hacia el cañón. Coloca {item:268582} en las pozas de vapor al noroeste de {area:484} para llamar a los elementales corrompidos y luego a la {npc:216474}; los jabaespines Crines de Acero se unen a la pelea mientras dura el ritual. Es una misión de grupo: lleva al menos uno o dos amigos. {item:212792} cae más o menos en una de cada dos muertes, y todos los del grupo pueden saquearlo.",
	-- ["{npc:259023} hands you the {item:268582}: place them at the steam pools of {zone:1441} and defeat the {npc:216474} they call. {quest:96135} is an elite quest: grouping up is advised."] = "{npc:259023} te entrega {item:268582}: colócalos en las pozas de vapor de {zone:1441} y derrota a {npc:216474} que invocan. {quest:96135} es una misión élite: se recomienda ir en grupo.",
	-- ["{npc:6176} camps in the east of {zone:1416}, north-east of {area:272}."] = "{npc:6176} acampa en el este de {zone:1416}, al noreste de {area:272}.",
}
