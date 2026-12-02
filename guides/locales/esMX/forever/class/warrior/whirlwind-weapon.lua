-- Spanish (Latin America) (esMX): the guide forever/class/warrior/whirlwind-weapon (forever/class/warrior/whirlwind-weapon.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:2458} Berserker Stance · {spell:1680} Whirlwind
	["{spell:2458} at 30 and a {spell:1680} axe, sword or warhammer at 40."] = "{spell:2458} a nivel 30 y un hacha, espada o martillo de guerra de {spell:1680} a nivel 40.",

	-- Step 1: The Islander (Stormwind)
	-- {npc:5479} Wu Shen · {npc:5480} Ilsa Corbin · {object:2100} Old Town · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:5479}, beside {npc:5480} in the warrior trainers' building of {object:2100}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "A nivel 30, {npc:5479}, junto a {npc:5480} en el edificio de los instructores de guerreros de {object:2100}, te manda con {npc:6236} en {area:720}, en {zone:1413}.",

	-- Step 2: The Islander (Ironforge)
	-- {npc:5113} Kelv Sternhammer · {zone:1455} Ironforge · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:5113}, the warrior trainer of {zone:1455}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "A nivel 30, {npc:5113}, el instructor de guerreros de {zone:1455}, te envía con {npc:6236} en {area:720} en {zone:1413}.",

	-- Step 3: The Islander (Orgrimmar)
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:3354} in the {object:172958} sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "A nivel 30, {npc:3354}, en {object:172958}, te envía con {npc:6236} en {area:720} en {zone:1413}.",

	-- Step 4: The Islander (Thunder Bluff)
	-- {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:3041}, the warrior trainer of {zone:1456}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "A nivel 30, {npc:3041}, el instructor de guerreros de {zone:1456}, te envía con {npc:6236} en {area:720} en {zone:1413}.",

	-- Step 5: The Islander (Undercity)
	-- {npc:4595} Baltus Fowler · {zone:1458} Undercity · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:4595}, a warrior trainer of the {zone:1458}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "A nivel 30, {npc:4595}, un instructor de guerreros de {zone:1458}, te envía con {npc:6236} en {area:720} en {zone:1413}.",

	-- Step 6: Fray Island
	-- {area:392} Ratchet · {area:391} Merchant Coast · {area:720} Fray Island · {npc:6236} Klannoc Macleod
	["Fly to {area:392} and go south along the {area:391}. {area:720} lies offshore to the south-east: wade across on the shallow sand bar; off it the water is deep and fatigue sets in. {npc:6236} stands by the arena."] = "Vuela a {area:392} y ve al sur por {area:391}. {area:720} está frente a la costa, al sureste: cruza a pie por el banco de arena poco profundo; fuera de él el agua es profunda y aparece la fatiga. {npc:6236} está junto a la arena.",

	-- Step 7: The Affray
	-- {npc:6248} Twiggy Flathead · {npc:6238} Big Will · {spell:1160} Demoralizing Shout
	["There are 10 minutes, and the grate in the middle of the crowd starts it: {npc:6248} announces the challengers (level 26-27), who come one at a time, 15-20 seconds apart, and only while you stand near the grate. Off the grate between kills there is time to eat or bandage. Six of them, then {npc:6238} (level 33, not elite) walks out; he stays neutral until attacked. {spell:1160} sends the challengers running and more of them pile in at once. If nothing starts, stepping off and on the grate again, or taking the quest again, restarts it."] = "Hay 10 minutos, y la rejilla en medio de la multitud lo inicia: {npc:6248} anuncia a los retadores (nivel 26-27), que llegan de a uno, con 15-20 segundos entre cada uno, y solo mientras estés cerca de la rejilla. Fuera de la rejilla, entre muerte y muerte, hay tiempo para comer o vendarte. Son seis, y luego sale {npc:6238} (nivel 33, no élite); se queda neutral hasta que lo atacan. {spell:1160} hace huir a los retadores y se juntan varios a la vez. Si no empieza nada, bajarte y volver a subir a la rejilla, o volver a tomar la misión, lo reinicia.",
	["the grate"] = "la rejilla",

	-- Step 8: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher · {area:272} Tarren Mill · {zone:1416} Alterac Mountains · {area:271} Southshore · {quest:1712} Cyclonian · {item:6929} Bath'rah's Parchment · {item:3357} Liferoot · {item:6851} Essence of the Exile
	-- plural, as words: Bloodscalp Tusks = {item:3901} Bloodscalp Tusk
	["{npc:6176} camps by ruins on the east bank of the river that runs past {area:272}, a short walk north-east of the town, just over the border in {zone:1416}; his cauldron stands beside him. Horde: fly to {area:272}. Alliance: fly to {area:271} and go north along the river; {area:272}'s guards are level 42 elites, so keep away from the town. Accepting {quest:1712} gives you {item:6929}, the list of what he needs: 8 {item:3357}, 30 Bloodscalp Tusks and the {item:6851} from his cauldron. The cauldron's {item:6851} is not a quest you take: it never shows in your quest log. Come back with its charms and hand them in at the cauldron."] = "{npc:6176} acampa junto a unas ruinas en la orilla este del río que pasa por {area:272}, a una caminata corta al noreste del pueblo, justo pasando la frontera de {zone:1416}; su caldero está a su lado. Horda: vuela a {area:272}. Alianza: vuela a {area:271} y ve al norte siguiendo el río; los guardias de {area:272} son élites de nivel 42, así que mantente lejos del pueblo. Al tomar {quest:1712} recibes {item:6929}, la lista de lo que necesita: 8 {item:3357}, 30 Colmillos Sangrapellejo y la {item:6851} de su caldero. La {item:6851} del caldero no es una misión que se tome: nunca aparece en tu registro de misiones. Regresa con sus talismanes y entrégalos en el caldero.",

	-- Step 9: Liferoot
	-- {item:3357} Liferoot · {zone:1437} Wetlands · {zone:1417} Arathi Highlands · {zone:1434} Stranglethorn Vale · {npc:1302} Bernard Gump · {npc:1313} Maria Lumere · {zone:1453} Stormwind · {npc:844} Antonio Perelli · {area:460} Sun Rock Retreat · {zone:1441} Thousand Needles
	["You need 8 {item:3357}. Herbalists pick it by rivers and lakes in the {zone:1437}, {zone:1417} and {zone:1434}; otherwise the auction house. Herb vendors keep only one at a time and restock every two hours: {npc:1302} and {npc:1313} in {zone:1453}, {npc:844} on the road in eastern Elwynn, Jeeda at {area:460} in Stonetalon, Montarr in {zone:1441}. Kurzen Medicine Men in northern Stranglethorn drop one about one kill in twelve."] = "Necesitas 8 {item:3357}. Los herboristas la recogen junto a ríos y lagos en {zone:1437}, {zone:1417} y {zone:1434}; si no, la casa de subastas. Los vendedores de hierbas tienen solo una a la vez y reponen cada dos horas: {npc:1302} y {npc:1313} en {zone:1453}, {npc:844} en el camino del este de Elwynn, Jeeda en {area:460}, en Sierra Espolón, y Montarr en {zone:1441}. Los curanderos Kurzen del norte de Tuercespina sueltan una más o menos una vez de cada doce.",

	-- Step 10: Bloodscalp Tusks
	-- plural, as words: Bloodscalp Tusks = {item:3901} Bloodscalp Tusk
	["Bloodscalp Tusks"] = "Colmillos Sangrapellejo",
	-- {area:117} Grom'gol Base Camp · {area:123} Bal'lal Ruins
	["You need 30 tusks. Every Bloodscalp troll (level 33-37) of north-west Stranglethorn drops one about one kill in three, so plan on some 80 kills: the camps and ruins north and north-west of {area:117} and around the {area:123} on the coast. They enrage below 30% health and the Warriors disarm; back in 5 minutes."] = "Necesitas 30 colmillos. Cualquier trol Sangrapellejo (nivel 33-37) del noroeste de Tuercespina suelta uno más o menos una vez de cada tres, así que cuenta con unas 80 muertes: los campamentos y ruinas al norte y noroeste de {area:117} y alrededor de {area:123}, en la costa. Se enfurecen por debajo del 30 % de salud y los guerreros desarman; vuelven en 5 minutos.",

	-- Step 11: The exiles of Arathi
	["The exiles of Arathi"] = "Los exiliados de Arathi",
	-- {area:334} Circle of West Binding · {area:320} Refuge Pointe · {area:336} Circle of Outer Binding · {spell:403} Lightning Bolt · {area:333} Circle of East Binding · {area:321} Hammerfall · {spell:122} Frost Nova
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile · Thundering Exiles = {npc:2762} Thundering Exile · Cresting Exiles = {npc:2761} Cresting Exile
	["The cauldron wants 8 of each charm, 24 in all, and each exile drops its charm about one kill in three, so plan on some 70 kills. All are level 38-39, not elite: the guide waits for level 38 first, and a friend helps. Burning Exiles (fire) by the {area:334} in the north-west, north-west of {area:320}; Thundering Exiles (air) by the {area:336} south-east of {area:320}, casting {spell:403} from 40 yards; Cresting Exiles (water) by the {area:333}, north-west of {area:321}, with {spell:122}. About a dozen of each, back in under 7 minutes. The charms trade and sell on the auction house; using one banishes another kind of exile for a while (Burning on Thundering, Thundering on Cresting, Cresting on Burning)."] = "El caldero pide 8 talismanes de cada tipo, 24 en total, y cada exiliado suelta su talismán aproximadamente una de cada tres veces, así que cuenta con unas 70 muertes. Todos son de nivel 38-39, no élites: la guía espera primero al nivel 38, y un amigo ayuda. Exiliados ardientes (fuego) junto a {area:334}, en el noroeste, al noroeste de {area:320}; Exiliados tronadores (aire) junto a {area:336}, al sureste de {area:320}, que lanzan {spell:403} desde 40 metros; Éxilus coronadores (agua) junto a {area:333}, al noroeste de {area:321}, con {spell:122}. Hay más o menos una docena de cada uno, y reaparecen en menos de 7 minutos. Los talismanes se pueden intercambiar y vender en la casa de subastas; usar uno destierra por un rato a otro tipo de exiliado (el ardiente al tronador, el tronador al coronador, el coronador al ardiente).",
	-- {item:4479} Burning Charm
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile
	["{item:4479}, from Burning Exiles"] = "{item:4479}, de los exiliados ardientes",
	-- {item:4480} Thundering Charm
	-- plural, as words: Thundering Exiles = {npc:2762} Thundering Exile
	["{item:4480}, from Thundering Exiles"] = "{item:4480}, de los exiliados atronadores",
	-- {item:4481} Cresting Charm
	-- plural, as words: Cresting Exiles = {npc:2761} Cresting Exile
	["{item:4481}, from Cresting Exiles"] = "{item:4481}, de los exiliados de cresta",

	-- Step 12: Essence of the Exile
	-- {object:89931} Bath'rah's Cauldron · {quest:1712} Cyclonian · {quest:1714} Essence of the Exile
	["Click {object:89931} with the 24 charms in your bags and {quest:1712} in your log. Its window asks for the charms straight away, with nothing to accept: Continue, then Complete, and it hands you the {quest:1714}."] = "Haz clic en {object:89931} con los 24 talismanes en tus bolsas y {quest:1712} en tu registro. Su ventana pide los talismanes directamente, sin nada que aceptar: Continuar y luego Completar, y te entrega la {quest:1714}.",
	-- {quest:1714} Essence of the Exile · {npc:6176} Bath'rah the Windwatcher
	["{quest:1714}, from the cauldron by {npc:6176}"] = "{quest:1714}, del caldero junto a {npc:6176}",

	-- Step 13: The Summoning
	-- {npc:6176} Bath'rah the Windwatcher · {quest:1713} The Summoning · {quest:1712} Cyclonian · {item:6052} Nature Protection Potion · {spell:10101} Knock Away · {item:6894} Whirlwind Heart
	["Back to {npc:6176}. Accepting {quest:1713} starts his ritual, and {quest:1712} appears just north of his camp. {quest:1712} is elite (level 40): grouping up is encouraged; it needs a group of two or three around level 40. It deals nature damage (a {item:6052} soaks it), whirls, and {spell:10101} throws you far while it heals itself as you run back: fight with your back to a slope or rock. The {item:6894} always drops. If the fight fails {npc:6176} stops answering: abandon {quest:1713} and take it again for a new summon; the earlier items are not needed again."] = "De vuelta con {npc:6176}. Aceptar {quest:1713} empieza su ritual, y {quest:1712} aparece justo al norte de su campamento. {quest:1712} es élite (nivel 40): se recomienda agruparse; necesita un grupo de dos o tres cerca del nivel 40. Hace daño de naturaleza (un {item:6052} lo absorbe), gira, y {spell:10101} te lanza lejos mientras se cura mientras vuelves corriendo: pelea de espaldas a una pendiente o roca. {item:6894} siempre cae. Si la pelea falla, {npc:6176} deja de responder: abandona {quest:1713} y vuelve a tomarla para una nueva invocación; los objetos anteriores no hacen falta de nuevo.",
	-- {item:6894} Whirlwind Heart · {quest:1712} Cyclonian
	["{item:6894}, from {quest:1712}"] = "{item:6894}, de {quest:1712}",
	-- {npc:6176} Bath'rah the Windwatcher · {item:6975} Whirlwind Axe
	["{npc:6176}: {item:6975}, Sword or Warhammer"] = "{npc:6176}: {item:6975}, espada o martillo de guerra",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 30, {npc:5479} in {object:2100}, beside the Pig and Whistle, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "A nivel 30, {npc:5479}, en {object:2100}, junto a la taberna El Cerdo Borracho, te envía con {npc:6236} en {area:720} en {zone:1413}.",
	-- ["Defeat the challengers and {npc:6238}"] = "Derrota a los retadores y a {npc:6238}",
	-- ["Ride south along the coast from {area:392} to {area:720}. {npc:6236} stands by the arena: step on the grate to start the fight; the challengers come one at a time, then {npc:6238} (33)."] = "Cabalga hacia el sur por la costa desde {area:392} hasta {area:720}. {npc:6236} está junto a la arena: pisa la rejilla para empezar el combate; los retadores llegan de uno en uno y luego {npc:6238} (33).",
	-- ["The Bloodscalp trolls hold the north-west of {zone:1434}; they drop the {item:3901}."] = "Los trols Sangrapellejo ocupan el noroeste de {zone:1434}; sueltan el {item:3901}.",
	-- ["The cauldron wants 8 of each charm, 24 in all, and each exile drops its charm about one kill in three, so plan on some 70 kills. All are level 38-39, not elite: the guide waits for level 37 first, and a friend helps. Burning Exiles (fire) by the {area:334} in the north-west, north-west of {area:320}; Thundering Exiles (air) by the {area:336} south-east of {area:320}, casting {spell:403} from 40 yards; Cresting Exiles (water) by the {area:333}, north-west of {area:321}, with {spell:122}. About a dozen of each, back in under 7 minutes. The charms trade and sell on the auction house; using one banishes another kind of exile for a while (Burning on Thundering, Thundering on Cresting, Cresting on Burning)."] = "El caldero pide 8 talismanes de cada tipo, 24 en total, y cada exiliado suelta su talismán aproximadamente una de cada tres veces, así que cuenta con unas 70 muertes. Todos son de nivel 38-39, no élites: la guía espera primero al nivel 37, y un amigo ayuda. Exiliados ardientes (fuego) junto a {area:334}, en el noroeste, al noroeste de {area:320}; Exiliados tronadores (aire) junto a {area:336}, al sureste de {area:320}, que lanzan {spell:403} desde 40 metros; Exiliados acuosos (agua) junto a {area:333}, al noroeste de {area:321}, con {spell:122}. Hay una docena de cada uno, y reaparecen en menos de 7 minutos. Los talismanes se pueden intercambiar y vender en la casa de subastas; usar uno destierra por un rato a otro tipo de exiliado (el ardiente al tronador, el tronador al acuoso, el acuoso al ardiente).",
	-- ["Three kinds of elemental exiles roam {zone:1417}: Burning Exiles in the north-west, Thundering Exiles in the middle, Cresting Exiles in the north-east. Each drops its charm."] = "Tres tipos de exiliados elementales recorren {zone:1417}: Exiliados ardientes en el noroeste, Exiliados tronadores en el centro y Exiliados acuosos en el noreste. Cada uno suelta su talismán.",
	-- ["You have 10 minutes. Eat and drink to full, then step onto the grate in the middle of the crowd: {npc:6248} announces the challengers (level 26-27), who come one at a time, 15-20 seconds apart, and only while you stand near the grate. After each kill, step off the grate to eat or bandage; step back on when ready for the next. Six of them, then {npc:6238} (level 33, not elite) walks out; he stays neutral until you attack him, so bandage or eat first. Do not use {spell:1160}: it sends the challengers running and more of them pile in at once. If nothing starts, step off and on the grate again, or abandon the quest and take it again."] = "Tienes 10 minutos. Come y bebe hasta llenarte y luego súbete a la rejilla en medio de la multitud: {npc:6248} anuncia a los retadores (nivel 26-27), que llegan de a uno, con 15-20 segundos entre cada uno, y solo mientras estés cerca de la rejilla. Después de cada muerte, bájate de la rejilla para comer o vendarte; vuelve a subir cuando estés listo para el siguiente. Son seis, y luego sale {npc:6238} (nivel 33, no élite); se queda neutral hasta que lo atacas, así que véndate o come antes. No uses {spell:1160}: hace huir a los retadores y entran más a la vez. Si no empieza nada, bájate y vuelve a subir a la rejilla, o abandona la misión y vuelve a tomarla.",
	-- ["{item:3357}: {skill:182}, or the auction house"] = "{item:3357}: {skill:182} o la casa de subastas",
	-- ["{item:4479} from the Burning Exiles"] = "{item:4479} de los Exiliados ardientes",
	-- ["{item:4480} from the Thundering Exiles"] = "{item:4480} de los Exiliados tronadores",
	-- ["{item:4481} from the Cresting Exiles"] = "{item:4481} de los Exiliados acuosos",
	-- ["{item:6894} from {quest:1712}"] = "{item:6894} de {quest:1712}",
	-- ["{npc:6176} camps in the south-east of {zone:1416}, above {zone:1424}; his cauldron stands beside him. He asks for a {item:3357}, a {item:3901} and the {quest:1714}, which his cauldron brews from three charms."] = "{npc:6176} acampa en el sureste de {zone:1416}, por encima de {zone:1424}; su caldera está a su lado. Pide una {item:3357}, un {item:3901} y la {quest:1714}, que su caldera prepara con tres talismanes.",
	-- ["{quest:1712} waits just north of {npc:6176}'s camp and carries the {item:6894}. {quest:1712} is elite: grouping up is advised."] = "{quest:1712} espera justo al norte del campamento de {npc:6176} y lleva el {item:6894}. {quest:1712} es élite: se recomienda ir en grupo.",
}
