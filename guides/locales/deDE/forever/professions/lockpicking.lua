-- German (deDE): the guide forever/professions/lockpicking (forever/professions/lockpicking.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Reach level 16
	["Reach level 16"] = "Erreiche Stufe 16",
	-- {spell:1804} Pick Lock
	["{spell:1804} needs level 16."] = "{spell:1804} braucht Stufe 16.",

	-- Step 2: Learn Pick Lock
	-- {spell:1804} Pick Lock
	["Learn {spell:1804}"] = "Lerne {spell:1804}",
	-- {skill:633} Lockpicking
	["Any Rogue trainer teaches it; it starts {skill:633}."] = "Jeder Schurkenlehrer bringt es bei; damit beginnt {skill:633}.",

	-- Step 3: Buy Thieves' Tools
	-- {item:5060} Thieves' Tools
	["Buy {item:5060}"] = "Kaufe {item:5060}",
	-- {spell:1804} Pick Lock
	["A tool: {spell:1804} needs it in your bags."] = "Ein Werkzeug: {spell:1804} braucht es im Rucksack.",

	-- Step 4: Pick the Buccaneer's Strongboxes until 80 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 80 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "Knack die Kassetten der Freibeuter bis 80 auf · das Piratenschiff bei {area:392} · {spell:1804}: Zauberbuch (Standard: P)",
	["Back in seconds; the hold's Jewel spawns a deadly mob."] = "In Sekunden wieder da; das Juwel im Laderaum ruft einen tödlichen Gegner.",
	-- {area:392} Ratchet
	["the pirate ship near {area:392}"] = "das Piratenschiff bei {area:392}",

	-- Step 5: Pick the Practice Lockboxes until 80 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 80 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Knack die Übungskassetten bis 80 auf · nördlich von {area:68}, Redridge · {spell:1804}: Zauberbuch (Standard: P)",
	["They come back within seconds."] = "Sie kommen innerhalb von Sekunden zurück.",
	-- {area:68} Lake Everstill
	["north of {area:68}, Redridge"] = "nördlich von {area:68}, Redridge",

	-- Step 6: Reach level 20
	["Reach level 20"] = "Erreiche Stufe 20",
	["Needs level 20: the skill stops at 5 times it."] = "Braucht Stufe 20: Die Fertigkeit endet beim Fünffachen davon.",

	-- Step 7: Pick the Buccaneer's Strongboxes until 100 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 100 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "Knack die Kassetten der Freibeuter bis 100 auf · das Piratenschiff bei {area:392} · {spell:1804}: Zauberbuch (Standard: P)",

	-- Step 8: Pick the Practice Lockboxes until 100 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 100 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "Knack die Übungskassetten bis 100 auf · nördlich von {area:68}, Redridge · {spell:1804}: Zauberbuch (Standard: P)",

	-- Step 9: Reach level 30
	["Reach level 30"] = "Erreiche Stufe 30",
	["Needs level 30: the skill stops at 5 times it."] = "Braucht Stufe 30: Die Fertigkeit endet beim Fünffachen davon.",

	-- Step 10: Pick the Waterlogged Footlockers until 150 · Zoram Strand shore, Ashenvale · Pick Lock: Spellbook (P by default)
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale · {spell:1804} Pick Lock
	-- plural, as words: Waterlogged Footlockers = {object:179487} Waterlogged Footlocker
	["Pick the Waterlogged Footlockers until 150 · {area:414} shore, {zone:1440} · {spell:1804}: Spellbook (P by default)"] = "Knack die durchnässten Schließkisten bis 150 auf · Ufer von {area:414}, {zone:1440} · {spell:1804}: Zauberbuch (Standard: P)",
	["From 110 the ones in the water work too."] = "Ab 110 funktionieren auch die im Wasser.",
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale
	["{area:414} shore, {zone:1440}"] = "Ufer von {area:414}, {zone:1440}",

	-- Step 11: Reach level 45
	["Reach level 45"] = "Erreiche Stufe 45",
	["Needs level 45: the skill stops at 5 times it."] = "Braucht Stufe 45: Die Fertigkeit endet beim Fünffachen davon.",

	-- Step 12: Pick the Battered Footlockers until 225 · Angor Fortress, Badlands · Pick Lock: Spellbook (P by default)
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {spell:1804} Pick Lock
	-- plural, as words: Battered Footlockers = {object:179486} Battered Footlocker
	["Pick the Battered Footlockers until 225 · {area:338}, {zone:1418} · {spell:1804}: Spellbook (P by default)"] = "Knack die ramponierten Schließkisten bis 225 auf · {area:338}, {zone:1418} · {spell:1804}: Zauberbuch (Standard: P)",
	["From 175 Dented ones count too, a point each to 215."] = "Ab 175 zählen auch die verbeulten, je einen Punkt bis 215.",

	-- Step 13: Reach level 60
	["Reach level 60"] = "Erreiche Stufe 60",
	["Needs level 60: the skill stops at 5 times it."] = "Braucht Stufe 60: Die Fertigkeit endet beim Fünffachen davon.",

	-- Step 14: Pick the Dented Footlockers until 300 · The Slag Pit, Searing Gorge or Lost Rigger Cove, Tanaris · Pick Lock: Spellbook (P by default)
	-- {area:1443} The Slag Pit · {zone:1427} Searing Gorge · {area:1336} Lost Rigger Cove · {zone:1446} Tanaris · {spell:1804} Pick Lock
	-- plural, as words: Dented Footlockers = {object:179492} Dented Footlocker
	["Pick the Dented Footlockers until 300 · {area:1443}, {zone:1427} or {area:1336}, {zone:1446} · {spell:1804}: Spellbook (P by default)"] = "Knack die verbeulten Schließkisten bis 300 auf · {area:1443}, {zone:1427} oder {area:1336}, {zone:1446} · {spell:1804}: Zauberbuch (Standard: P)",
	["Points to 300; past 290 they come less often."] = "Punkte bis 300; nach 290 kommen sie seltener.",
}
