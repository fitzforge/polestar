-- Spanish (Latin America) (esMX): the guide forever/professions/lockpicking (forever/professions/lockpicking.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Reach level 16
	["Reach level 16"] = "Llega a nivel 16",
	-- {spell:1804} Pick Lock
	["{spell:1804} needs level 16."] = "{spell:1804} requiere nivel 16.",

	-- Step 2: Learn Pick Lock
	-- {spell:1804} Pick Lock
	["Learn {spell:1804}"] = "Aprende {spell:1804}",
	-- {skill:633} Lockpicking
	["Any Rogue trainer teaches it; it starts {skill:633}."] = "Lo enseña cualquier instructor de pícaros; inicia {skill:633}.",

	-- Step 3: Buy Thieves' Tools
	-- {item:5060} Thieves' Tools
	["Buy {item:5060}"] = "Compra {item:5060}",
	-- {spell:1804} Pick Lock
	["A tool: {spell:1804} needs it in your bags."] = "Una herramienta: {spell:1804} la necesita en tus bolsas.",

	-- Step 4: Pick the Buccaneer's Strongboxes until 80 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 80 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "Fuerza las cajas fuertes de bucanero hasta 80 · el barco pirata cerca de {area:392} · {spell:1804}: libro de hechizos (P por defecto)",
	["Back in seconds; the hold's Jewel spawns a deadly mob."] = "Vuelven en segundos; la Joya de la bodega hace aparecer un enemigo mortal.",
	-- {area:392} Ratchet
	["the pirate ship near {area:392}"] = "el barco pirata cerca de {area:392}",

	-- Step 5: Pick the Practice Lockboxes until 80 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 80 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Fuerza las cajas de práctica hasta 80 · al norte de {area:68}, Crestagrana · {spell:1804}: libro de hechizos (P por defecto)",
	["They come back within seconds."] = "Vuelven en pocos segundos.",
	-- {area:68} Lake Everstill
	["north of {area:68}, Redridge"] = "al norte de {area:68}, Crestagrana",

	-- Step 6: Reach level 20
	["Reach level 20"] = "Llega a nivel 20",
	["Needs level 20: the skill stops at 5 times it."] = "Requiere nivel 20: la habilidad no pasa de 5 veces tu nivel.",

	-- Step 7: Pick the Buccaneer's Strongboxes until 100 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 100 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "Fuerza las cajas fuertes de bucanero hasta 100 · el barco pirata cerca de {area:392} · {spell:1804}: libro de hechizos (P por defecto)",

	-- Step 8: Pick the Practice Lockboxes until 100 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 100 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Fuerza las cajas de práctica hasta 100 · al norte de {area:68}, Crestagrana · {spell:1804}: libro de hechizos (P por defecto)",

	-- Step 9: Reach level 30
	["Reach level 30"] = "Llega a nivel 30",
	["Needs level 30: the skill stops at 5 times it."] = "Requiere nivel 30: la habilidad no pasa de 5 veces tu nivel.",

	-- Step 10: Pick the Waterlogged Footlockers until 150 · Zoram Strand shore, Ashenvale · Pick Lock: Spellbook (P by default)
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale · {spell:1804} Pick Lock
	-- plural, as words: Waterlogged Footlockers = {object:179487} Waterlogged Footlocker
	["Pick the Waterlogged Footlockers until 150 · {area:414} shore, {zone:1440} · {spell:1804}: Spellbook (P by default)"] = "Fuerza los baúles encharcados hasta 150 · orilla de {area:414}, {zone:1440} · {spell:1804}: libro de hechizos (P por defecto)",
	["From 110 the ones in the water work too."] = "Desde 110 también sirven los que están en el agua.",
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale
	["{area:414} shore, {zone:1440}"] = "orilla de {area:414}, {zone:1440}",

	-- Step 11: Reach level 45
	["Reach level 45"] = "Llega a nivel 45",
	["Needs level 45: the skill stops at 5 times it."] = "Requiere nivel 45: la habilidad no pasa de 5 veces tu nivel.",

	-- Step 12: Pick the Battered Footlockers until 225 · Angor Fortress, Badlands · Pick Lock: Spellbook (P by default)
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {spell:1804} Pick Lock
	-- plural, as words: Battered Footlockers = {object:179486} Battered Footlocker
	["Pick the Battered Footlockers until 225 · {area:338}, {zone:1418} · {spell:1804}: Spellbook (P by default)"] = "Fuerza los baúles maltrechos hasta 225 · {area:338}, {zone:1418} · {spell:1804}: libro de hechizos (P por defecto)",
	["From 175 Dented ones count too, a point each to 215."] = "Desde 175 también cuentan los abollados, un punto cada uno hasta 215.",

	-- Step 13: Reach level 60
	["Reach level 60"] = "Llega a nivel 60",
	["Needs level 60: the skill stops at 5 times it."] = "Requiere nivel 60: la habilidad no pasa de 5 veces tu nivel.",

	-- Step 14: Pick the Dented Footlockers until 300 · The Slag Pit, Searing Gorge or Lost Rigger Cove, Tanaris · Pick Lock: Spellbook (P by default)
	-- {area:1443} The Slag Pit · {zone:1427} Searing Gorge · {area:1336} Lost Rigger Cove · {zone:1446} Tanaris · {spell:1804} Pick Lock
	-- plural, as words: Dented Footlockers = {object:179492} Dented Footlocker
	["Pick the Dented Footlockers until 300 · {area:1443}, {zone:1427} or {area:1336}, {zone:1446} · {spell:1804}: Spellbook (P by default)"] = "Fuerza los baúles abollados hasta 300 · {area:1443}, {zone:1427} o {area:1336}, {zone:1446} · {spell:1804}: libro de hechizos (P por defecto)",
	["Points to 300; past 290 they come less often."] = "Dan puntos hasta 300; pasado 290 aparecen con menos frecuencia.",
}
