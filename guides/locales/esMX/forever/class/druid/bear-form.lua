-- Spanish (Latin America) (esMX): the guide forever/class/druid/bear-form (forever/class/druid/bear-form.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:5487} Bear Form · {area:493} Moonglade
	["{spell:5487} and {area:493}"] = "{spell:5487} y {area:493}",
	-- {spell:5487} Bear Form · {area:493} Moonglade
	["Your tanking form: Forever no longer trains {spell:5487}, these quests give it. Opens {area:493} too."] = "Tu forma de tanque: en Forever ya no se entrena {spell:5487}; la dan estas misiones. También abre {area:493}.",

	-- Step 1: Heeding the Call
	-- {npc:3602} Kal · {area:186} Dolanaar · {zone:1457} Darnassus · {zone:1453} Stormwind · {npc:4217} Mathrengyl Bearwalker
	["At 10 a druid's call reaches you: {npc:3602} in {area:186}, Denatharion in {zone:1457} or Theridran in {zone:1453}. Any one of them sends you to {npc:4217} in the Cenarion Enclave of Darnassus."] = "A nivel 10 te llega el llamado de un druida: {npc:3602} en {area:186}, Denatharion en {zone:1457} o Theridran en {zone:1453}. Cualquiera te envía con {npc:4217} en el Enclave Cenarion de Darnassus.",
	-- {npc:3602} Kal · {area:186} Dolanaar
	["{npc:3602}, {area:186}; Denatharion's and Theridran's letters lead to the same place"] = "{npc:3602}, {area:186}; las cartas de Denatharion y Theridran llevan al mismo lugar",

	-- Step 2: Cenarion Enclave
	-- {npc:4217} Mathrengyl Bearwalker · {area:1658} Cenarion Enclave · {spell:18960} Teleport: Moonglade
	["{npc:4217} stands upstairs in the druids' building of the {area:1658}. He teaches you {spell:18960} with the quest (it stays in your spellbook, Balance tab)."] = "{npc:4217} está en el piso de arriba del edificio de los druidas de {area:1658}. Te enseña {spell:18960} con la misión (queda en tu libro de hechizos, pestaña Equilibrio).",

	-- Step 6: Mathrengyl Bearwalker
	["or whichever of the three letters you carry"] = "o cualquiera de las tres cartas que lleves",

	-- Step 7: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {quest:5929} Great Bear Spirit · {area:2361} Nighthaven · {area:493} Moonglade · {npc:10897} Sindrayl · {npc:11800} Silva Fil'naveth · {area:702} Rut'theran Village · {zone:1457} Darnassus
	["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs, past the armor vendor. The {quest:5929} sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from {area:2361} go west along the foot of the northern mountains, through the gap between the trees and the hills. If {npc:11802} is missing when you return, step outside and cast {spell:18960} again. Learn the {area:493} flight path ({npc:10897}, south of the lake) for later, then take {npc:11800}'s flight from the middle of {area:2361}: she flies druids straight to {area:702}, no flight path needed. Take the portal up to {zone:1457}."] = "Lanza {spell:18960}: te deja junto al edificio donde {npc:11802} está en el piso de arriba, pasando al vendedor de armaduras. {quest:5929} está en el bosque del noroeste. Háblale y recorre todas sus palabras (lo que representa, la fuerza del cuerpo, la fuerza del corazón, y luego pide su bendición): la charla es el objetivo, no hay pelea. Se confunde con el suelo, no tiene marca de misión y da un leve brillo gris azulado junto a un grupo de tres árboles: desde {area:2361} ve al oeste por el pie de las montañas del norte, por el hueco entre los árboles y las colinas. Si {npc:11802} no está cuando vuelves, sal afuera y vuelve a lanzar {spell:18960}. Aprende la ruta de vuelo de {area:493} ({npc:10897}, al sur del lago) para más adelante, luego toma el vuelo de {npc:11800} desde el centro de {area:2361}: lleva a los druidas directo a {area:702}, no hace falta ruta de vuelo. Toma el portal hacia arriba a {zone:1457}.",
	-- {quest:5929} Great Bear Spirit
	["Speak with the {quest:5929}"] = "Habla con el {quest:5929}",

	-- Step 10: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "{object:177525}",
	-- {object:177525} Moonkin Stone · {area:442} Auberdine · {item:15208} Cenarion Moondust
	["The {object:177525} stands inside the nearest moonkin cave east of {area:442}: the northern of two small rock-pile caves where the {area:442} road meets the main north-south road. Moonkin (level 11-13) stand outside, and the cave is empty. The {item:15208} calls Lunaclaw (level 12-13), who stays three minutes, and the talk with her spirit afterwards, asking for the strength of her body and heart, is the credit. Another druid's Lunaclaw gives you the spirit too."] = "{object:177525} está dentro de la cueva de lechúcicos lunares más cercana al este de {area:442}: la del norte de dos pequeñas cuevas de rocas donde el camino de {area:442} se une con el camino principal de norte a sur. Hay lechúcicos lunares (nivel 11-13) afuera, y la cueva está vacía. El {item:15208} llama a Garraluna (nivel 12-13), que se queda tres minutos, y la conversación con su espíritu después, pidiendo la fuerza de su cuerpo y su corazón, es el crédito. La Garraluna de otro druida también te da el espíritu.",

	-- Step 11: Body and Heart
	-- {area:702} Rut'theran Village · {npc:4217} Mathrengyl Bearwalker
	["Fly back to {area:702} and take the portal up to {npc:4217}."] = "Regresa en vuelo a {area:702} y toma el portal para subir con {npc:4217}.",

	-- Step 12: Heeding the Call
	-- {npc:3064} Gennia Runetotem · {area:222} Bloodhoof Village · {npc:6746} Innkeeper Pala · {zone:1456} Thunder Bluff · {npc:6929} Innkeeper Gryshka · {zone:1454} Orgrimmar · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["At 10 a druid's call reaches you: {npc:3064} in {area:222} or {npc:6746} in {zone:1456} ({npc:6929}'s letter in {zone:1454} works too). Any one of them sends you to {npc:3033} on {area:1639} in {zone:1456}."] = "A nivel 10 te llega el llamado de un druida: {npc:3064} en {area:222} o {npc:6746} en {zone:1456} (la carta de {npc:6929} en {zone:1454} también sirve). Cualquiera te envía con {npc:3033} en {area:1639}, en {zone:1456}.",
	-- {npc:3064} Gennia Runetotem · {area:222} Bloodhoof Village
	["{npc:3064}, {area:222}; Pala's and Gryshka's letters lead to the same place"] = "{npc:3064}, {area:222}; las cartas de Pala y Gryshka llevan al mismo lugar",

	-- Step 15: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:18960} Teleport: Moonglade
	["{npc:3033} stands in the druids' hut on {area:1639}, over the rope bridges east of the lifts. He teaches you {spell:18960} with the quest (it stays in your spellbook, Balance tab)."] = "{npc:3033} está en la choza de los druidas en {area:1639}, cruzando los puentes de cuerda al este de los elevadores. Te enseña {spell:18960} con la misión (queda en tu libro de hechizos, pestaña Equilibrio).",

	-- Step 16: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {quest:5930} Great Bear Spirit · {area:2361} Nighthaven · {quest:5922} Moonglade · {npc:12740} Faustron · {npc:11798} Bunthen Plainswind · {area:1638} Thunder Bluff
	["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs. The {quest:5930} sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from {area:2361} go west along the foot of the northern mountains, through the gap between the trees and the hills. If {npc:11802} is missing when you return, step outside and cast {spell:18960} again. Learn the {quest:5922} flight path ({npc:12740}, south-west of the lake); {npc:11798} in {area:2361} flies druids to {area:1638}."] = "Lanza {spell:18960}: te deja junto al edificio donde {npc:11802} está en el piso de arriba. {quest:5930} está en el bosque del noroeste. Háblale y recorre todas sus palabras (lo que representa, la fuerza del cuerpo, la fuerza del corazón, y luego pide su bendición): la charla es el objetivo, no hay pelea. Se confunde con el suelo, no tiene marca de misión y da un leve brillo gris azulado junto a un grupo de tres árboles: desde {area:2361} ve al oeste por el pie de las montañas del norte, por el hueco entre los árboles y las colinas. Si {npc:11802} no está cuando vuelves, sal afuera y vuelve a lanzar {spell:18960}. Aprende la ruta de vuelo de {quest:5922} ({npc:12740}, al suroeste del lago); {npc:11798}, en {area:2361}, lleva a los druidas a {area:1638}.",
	-- {quest:5930} Great Bear Spirit
	["Speak with the {quest:5930}"] = "Habla con el {quest:5930}",

	-- Step 18: The Moonkin Stone
	-- {object:177525} Moonkin Stone · {zone:1413} Barrens · {area:378} Camp Taurajo · {zone:1412} Mulgore · {item:15710} Cenarion Lunardust
	["The {object:177525} stands in the {zone:1413} just south-west of {area:378}, by the road out of {zone:1412}. Level 20 Thunderheads roam close by. The {item:15710} calls Lunaclaw (level 12-13) for three minutes, and the talk with her spirit afterwards, asking for the strength of her body and heart, is the credit. After a death in the fight, Lunaclaw stays by the stone."] = "{object:177525} está en {zone:1413}, justo al suroeste de {area:378}, junto al camino que sale de {zone:1412}. Hay tronatestas de nivel 20 cerca. El {item:15710} llama a Garraluna (nivel 12-13) durante tres minutos, y la conversación con su espíritu después, pidiendo la fuerza de su cuerpo y su corazón, es el crédito. Si mueres en la pelea, Garraluna se queda junto a la piedra.",

	-- Step 19: Body and Heart
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["Back to {npc:3033} on {area:1639}."] = "Regresa con {npc:3033} en {area:1639}.",

	-- Step 20: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "Barco celeste desde {area:279}",
	-- {spell:5487} Bear Form · {zone:2521} Zephras Isle · {area:279} Dalaran
	["{spell:5487} is taught on {zone:2521}. Skip this if you are still on the isle; otherwise take the skyboat from the north side of {area:279}."] = "{spell:5487} se enseña en {zone:2521}. Omite esto si sigues en la isla; si no, toma el barco celeste desde el lado norte de {area:279}.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "Barco celeste a {zone:2521}",

	-- Step 21: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "Barco celeste desde {zone:1456}",
	-- {spell:5487} Bear Form · {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff
	["{spell:5487} is taught on {zone:2521}. Skip this if you are still on the isle; otherwise take the skyboat from the cliffs south of {area:17045}, north of {zone:1456}."] = "{spell:5487} se enseña en {zone:2521}. Omite esto si sigues en la isla; si no, toma el barco celeste desde los acantilados al sur de {area:17045}, al norte de {zone:1456}.",

	-- Step 22: Lotheluum Starbreeze
	-- {npc:252359} Lotheluum Starbreeze · {area:16638} Valanaar
	["{npc:252359} stands in {area:16638}."] = "{npc:252359} está en {area:16638}.",

	-- Step 23: Urs'endris and Ur'endra
	-- {npc:255853} Urs'endris · {npc:258443} Ur'endra
	["{npc:255853} and {npc:258443}"] = "{npc:255853} y {npc:258443}",
	-- {npc:255853} Urs'endris · {area:16629} Shrine of Akir · {area:16638} Valanaar · {npc:258443} Ur'endra · {area:16623} Shen'dar Highlands · {area:16626} Gustberry Lowlands
	["{npc:255853} waits by the waterfall below the {area:16629}, north-east of {area:16638}. {npc:258443} (the bear you must defeat) lairs in an unmarked cave high on the cliff face west of him, where the {area:16623} meet the {area:16626}: take the path west out of {area:16638} (not north), cross the river on the log bridge and reach the cave from the cliff's upper, northern side. The cave at the foot of the cliffs and the foggy cave are the wrong ones."] = "{npc:255853} espera junto a la cascada debajo de {area:16629}, al noreste de {area:16638}. {npc:258443} (el oso al que tienes que vencer) tiene su guarida en una cueva sin marcar en lo alto de la pared del acantilado al oeste de él, donde {area:16623} se une con {area:16626}: toma el camino al oeste saliendo de {area:16638} (no al norte), cruza el río por el puente de tronco y llega a la cueva desde el lado superior, norte, del acantilado. La cueva al pie de los acantilados y la cueva con niebla no son.",

	-- Step 24: Strength and Mercy
	-- {npc:255853} Urs'endris
	["Back to {npc:255853} by the falls."] = "Regresa con {npc:255853} junto a la cascada.",

	-- Step 25: Skycutter to Mulgore
	-- {zone:1412} Mulgore
	["Skycutter to {zone:1412}"] = "Cortacielos a {zone:1412}",
	-- {npc:259118} Muln Earthfury · {zone:1412} Mulgore · {zone:2521} Zephras Isle · {area:16628} Valanaar Skydocks · {area:16638} Valanaar
	["{npc:259118} is in {zone:1412}, where the skycutter from {zone:2521} lands. Board it at the {area:16628} on the village's south-west edge: go down through {area:16638} on its paths, not over the cliffs around it, which drop off the isle."] = "{npc:259118} está en {zone:1412}, donde aterriza el cortacielos de {zone:2521}. Súbete en {area:16628}, en el borde suroeste del poblado: baja por {area:16638} siguiendo sus senderos, no por los acantilados de alrededor, que caen de la isla.",

	-- Step 26: Child of Nature
	-- {npc:259118} Muln Earthfury · {zone:2521} Zephras Isle · {zone:1412} Mulgore · {zone:1456} Thunder Bluff
	["{npc:259118} waits where the airship from {zone:2521} lands, in northern {zone:1412} beside {zone:1456}."] = "{npc:259118} espera donde aterriza la aeronave de {zone:2521}, al norte de {zone:1412}, junto a {zone:1456}.",

	-- Step 27: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:18960} Teleport: Moonglade
	["{npc:3033} trains druids in the druids' hut on {area:1639}, over the rope bridges east of the lifts. He teaches you {spell:18960} with the next quest (it stays in your spellbook, Balance tab)."] = "{npc:3033} entrena a los druidas en la choza de los druidas en {area:1639}, cruzando los puentes de cuerda al este de los elevadores. Te enseña {spell:18960} con la siguiente misión (queda en tu libro de hechizos, pestaña Equilibrio).",

	-- Step 28: Child of Nature
	-- {npc:270459} Alfina Nightgaze · {npc:259084} Denaaris Stargale · {area:279} Dalaran · {zone:2521} Zephras Isle · {npc:2543} Archmage Ansirem Runeweaver
	["{npc:270459} stands beside {npc:259084} and the Skyborne Portal, west of {area:279}, where the skycutter from {zone:2521} lands. {npc:2543} offers the same quest."] = "{npc:270459} está junto a {npc:259084} y el portal Cielonato, al oeste de {area:279}, donde aterriza el aerocorte de {zone:2521}. {npc:2543} ofrece la misma misión.",

	-- Step 29: Sheldras Moontree
	-- {zone:1453} Stormwind · {npc:5504} Sheldras Moontree · {spell:18960} Teleport: Moonglade
	["The Skyborne Portal takes you to {zone:1453}. {npc:5504} is the city's druid trainer (the arrow points at him); he teaches you {spell:18960} with the next quest (it stays in your spellbook, Balance tab)."] = "El portal Skyborne te lleva a {zone:1453}. {npc:5504} es el instructor de druidas de la ciudad (la flecha lo señala); te enseña {spell:18960} con la siguiente misión (queda en tu libro de hechizos, pestaña Equilibrio).",

	-- Step 30: Dendrite Starblaze
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:493} Moonglade · {npc:12740} Faustron · {npc:10897} Sindrayl
	["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs, in {area:2361}. Learn the {area:493} flight path while you are here ({npc:12740} for the Horde, south-west of the lake; {npc:10897} for the Alliance, south of it)."] = "Lanza {spell:18960}: te deja junto al edificio donde {npc:11802} está en el piso de arriba, en {area:2361}. Aprende la ruta de vuelo de {area:493} mientras estás aquí ({npc:12740} para la Horda, al suroeste del lago; {npc:10897} para la Alianza, al sur).",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}. Learn the {area:493} flight path while you are here."] = "Lanza {spell:18960}. {npc:11802} está en {area:2361}. Aprende la ruta de vuelo de {area:493} mientras estás aquí.",
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5929} sits in the woods to the north-west. Learn the {area:493} flight path, then fly to {area:702} (by way of {area:442}) and take the portal up to {zone:1457}."] = "Lanza {spell:18960}. {npc:11802} está en {area:2361}; {quest:5929} está en el bosque al noroeste. Aprende la ruta de vuelo de {area:493}, luego vuela a {area:702} (pasando por {area:442}) y toma el portal hacia {zone:1457}.",
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the woods to the north-west. {npc:11798} in {area:2361} flies druids to {area:1638}."] = "Lanza {spell:18960}. {npc:11802} está en {area:2361}; {quest:5930} está en el bosque al noroeste. {npc:11798}, en {area:2361}, lleva a los druidas volando a {area:1638}.",
	-- ["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs, in {area:2361}. Learn the {area:493} flight path while you are here (Faustron for the Horde, south-west of the lake; {npc:10897} for the Alliance, south of it)."] = "Lanza {spell:18960}: te deja junto al edificio donde {npc:11802} está en el piso de arriba, en {area:2361}. Aprende la ruta de vuelo de {area:493} mientras estás aquí (Faustron para la Horda, al suroeste del lago; {npc:10897} para la Alianza, al sur).",
	-- ["Cast {spell:18960}: it lands you beside the building where {npc:11802} stands upstairs. The {quest:5930} sits in the woods to the north-west. Speak to it and go through all of its words (what it represents, the strength of the body, the strength of the heart, then ask for its blessing): the talk is the objective, there is no fight. It blends into the ground, has no quest mark and gives off a faint blue-grey glow by a group of three trees: from {area:2361} go west along the foot of the northern mountains, through the gap between the trees and the hills. If {npc:11802} is missing when you return, step outside and cast {spell:18960} again. Learn the {quest:5922} flight path (Faustron, south-west of the lake); {npc:11798} in {area:2361} flies druids to {area:1638}."] = "Lanza {spell:18960}: te deja junto al edificio donde {npc:11802} está en el piso de arriba. {quest:5930} está en el bosque del noroeste. Háblale y recorre todas sus palabras (lo que representa, la fuerza del cuerpo, la fuerza del corazón, y luego pide su bendición): la charla es el objetivo, no hay pelea. Se confunde con el suelo, no tiene marca de misión y da un leve brillo gris azulado junto a un grupo de tres árboles: desde {area:2361} ve al oeste por el pie de las montañas del norte, por el hueco entre los árboles y las colinas. Si {npc:11802} no está cuando vuelves, sal afuera y vuelve a lanzar {spell:18960}. Aprende la ruta de vuelo de {quest:5922} (Faustron, al suroeste del lago); {npc:11798}, en {area:2361}, lleva a los druidas a {area:1638}.",
	-- ["Fly from {area:702} to {area:442}. The {object:177525} stands in the hills just east of the village: use the {item:15208} there, defeat Lunaclaw and speak to the {npc:12144}."] = "Vuela de {area:702} a {area:442}. {object:177525} está en las colinas justo al este del pueblo: usa ahí el {item:15208}, derrota a Garraluna y habla con {npc:12144}.",
	-- ["Fly from {area:702} to {area:442}. The {object:177525} stands inside the nearest moonkin cave east of the village: the northern of two small rock-pile caves where the {area:442} road meets the main north-south road. Moonkin (level 11-13) stand outside, the cave is empty: slip past them. Use the {item:15208} by the stone: Lunaclaw (level 12-13) walks in towards you and stays three minutes. Kill her, then speak to the {npc:12144} that appears and ask for the strength of her body and heart: the talk is the credit. Another druid's Lunaclaw gives you the spirit too."] = "Vuela de {area:702} a {area:442}. {object:177525} está dentro de la cueva de lechúcicos lunares más cercana al este del pueblo: la del norte de dos pequeñas cuevas de pilas de rocas donde el camino de {area:442} se junta con el camino principal norte-sur. Hay lechúcicos lunares (nivel 11-13) afuera, la cueva está vacía: pasa a escondidas. Usa {item:15208} junto a la piedra: Garraluna (nivel 12-13) camina hacia ti y se queda tres minutos. Mátala, luego habla con el {npc:12144} que aparece y pídele la fuerza de su cuerpo y su corazón: la charla es el crédito. La Garraluna de otro druida también te da el espíritu.",
	-- ["The Skyborne Portal takes you to {zone:1453}. {npc:5504} is the city's druid trainer."] = "El portal Cielonato te lleva a {zone:1453}. {npc:5504} es el instructor de druidas de la ciudad.",
	-- ["The {object:177525} stands in the pass from {zone:1412} into the {zone:1413}. Use the {item:15710} there, defeat Lunaclaw and speak to the {npc:12144}."] = "{object:177525} está en el paso de {zone:1412} a {zone:1413}. Usa ahí el {item:15710}, derrota a Garraluna y habla con {npc:12144}.",
	-- ["The {object:177525} stands in the {zone:1413} just south-west of {area:378}, by the road out of {zone:1412}. Level 20 Thunderheads roam close by: clear the way first. Use the {item:15710} by the stone: Lunaclaw (level 12-13) appears for three minutes. Kill her, then speak to the {npc:12144} that appears and ask for the strength of her body and heart: the talk is the credit. Die in the fight? Lunaclaw stays by the stone: run back and finish her."] = "{object:177525} está en {zone:1413}, justo al suroeste de {area:378}, junto al camino que sale de {zone:1412}. Cabezatruenos de nivel 20 rondan cerca: despeja el camino antes. Usa {item:15710} junto a la piedra: Garraluna (nivel 12-13) aparece durante tres minutos. Mátala, luego habla con el {npc:12144} que aparece y pídele la fuerza de su cuerpo y su corazón: la charla es el crédito. ¿Mueres en la pelea? Garraluna se queda junto a la piedra: vuelve corriendo y remátala.",
	-- ["{npc:255853} waits by the falls north-east of {area:16638}. {npc:258443} prowls the {area:16623}, west of {area:16638}."] = "{npc:255853} espera junto a la cascada al noreste de {area:16638}. {npc:258443} merodea por {area:16623}, al oeste de {area:16638}.",
	-- ["{npc:3033} stands on {area:1639}."] = "{npc:3033} está en {area:1639}.",
	-- ["{npc:3033} trains druids on {area:1639}."] = "{npc:3033} entrena druidas en {area:1639}.",
	-- ["{npc:4217} stands in the {area:1658}."] = "{npc:4217} está en {area:1658}.",
}
