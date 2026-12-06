-- German (deDE): the guide forever/professions/herbalism-mining (forever/professions/herbalism-mining.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "{skill:182} erlernen",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "Keine Stufe nötig; auch ein Buch in {zone:2521} lehrt es.",

	-- Step 2: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "{skill:186} erlernen",

	-- Step 3: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Kaufe eine {item:2901}",
	["A tool: it stays in your bags, and every vein needs it."] = "Ein Werkzeug: Es bleibt in deinen Taschen, und jede Ader braucht es.",

	-- Step 4: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "Schalte {spell:2580} an · Berufe-Reiter (Standard: K)",
	["One kind at a time; the map marks both."] = "Eine Sorte auf einmal; die Karte zeigt beide.",

	-- Step 5: Gather Peacebloom and Silverleaf and mine Copper until 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf
	["Gather {item:2447} and {item:765} and mine Copper until 15"] = "Sammle {item:2447} und {item:765} und baue Kupfer bis 15 ab",
	["Starting-area herbs and veins come back fast."] = "Kräuter und Erze im Startgebiet wachsen schnell nach.",

	-- Step 6: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 50"] = "Sammle {item:2447}, {item:765} und {item:2449} und baue Kupfer bis 50 ab",
	-- {item:2449} Earthroot
	["{item:2449} opens at 15, more points a sweep."] = "{item:2449} ist ab 15 frei, pro Durchlauf mehr Punkte.",

	-- Step 7: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Ausbildung zum Gesellen: {skill:182}",
	["Needs skill 50; starting-area trainers stop at 75."] = "Fertigkeit 50 nötig; Trainer in Startgebieten hören bei 75 auf.",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Ausbildung zum Gesellen: {skill:186}",
	-- {skill:182} Herbalism
	["Needs skill 50, as {skill:182} did."] = "Braucht Fertigkeit 50, wie {skill:182} auch.",

	-- Step 9: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 70"] = "Sammle {item:2447}, {item:765} und {item:2449} und baue Kupfer bis 70 ab",
	["The next zones hold more herbs and veins."] = "Die nächsten Zonen haben mehr Kräuter und Erze.",

	-- Step 10: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 85
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 85"] = "Sammle {item:2447}, {item:765} und {item:2450} und baue Kupfer und Zinn bis 85 ab",
	-- {item:2450} Briarthorn
	["The next zones hold {item:2450} and Tin."] = "Die nächsten Zonen enthalten {item:2450} und Zinn.",

	-- Step 11: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 100"] = "Sammle {item:2447}, {item:765} und {item:2450} und baue Kupfer und Zinn bis 100 ab",
	["Herbs outnumber veins: the veins set the pace."] = "Kräuter sind zahlreicher als Erze: Die Erze bestimmen das Tempo.",

	-- Step 12: Gather Briarthorn and Bruiseweed and mine Tin until 125
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed
	["Gather {item:2450} and {item:2453} and mine Tin until 125"] = "Sammle {item:2450} und {item:2453} und baue Zinn bis 125 ab",

	-- Step 13: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Ausbildung zum Experten: {skill:182}",
	["Needs skill 125; no points past 150 without it."] = "Braucht Fertigkeit 125; ohne sie keine Punkte über 150.",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Ausbildung zum Experten: {skill:186}",
	-- {skill:182} Herbalism
	["Needs skill 125, as {skill:182} did."] = "Braucht Fertigkeit 125, wie {skill:182} auch.",

	-- Step 15: Gather Wild Steelbloom and Kingsblood and mine Iron until 150
	-- {item:3356} Kingsblood
	["Gather Wild Steelbloom and {item:3356} and mine Iron until 150"] = "Sammle Wildstahlblume und {item:3356} und baue Eisen bis 150 ab",
	-- {item:3356} Kingsblood
	["{item:3356} and Iron open at 125."] = "{item:3356} und Eisen sind ab 125 frei.",

	-- Step 16: Gather Wild Steelbloom, Kingsblood and Liferoot and mine Iron until 175
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot
	["Gather {object:1623}, {item:3356} and {item:3357} and mine Iron until 175"] = "Sammle {object:1623}, {item:3356} und {item:3357} und baue Eisen bis 175 ab",
	["The areas get busier as both skills rise."] = "Die Gebiete werden voller, sobald beide Fertigkeiten steigen.",

	-- Step 17: Gather Liferoot, Fadeleaf and Goldthorn and mine Mithril until 185
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3818} and {item:3821} and mine Mithril until 185"] = "Sammle {item:3357}, {item:3818} und {item:3821} und baue Mithril bis 185 ab",
	["Mithril opens at 175."] = "Mithril ist ab 175 frei.",

	-- Step 18: Gather Liferoot, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 200
	-- {item:3357} Liferoot · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 200"] = "Sammle {item:3357}, {item:3821} und Khadgars Bart und baue Eisen und Mithril bis 200 ab",

	-- Step 19: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Ausbildung zum Fachmann: {skill:182}",
	["Needs skill 200; no points past 225 without it."] = "Fertigkeit 200 nötig; ohne sie keine Punkte über 225.",

	-- Step 20: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Ausbildung zum Fachmann: {skill:186}",
	-- {skill:182} Herbalism
	["Needs skill 200, as {skill:182} did."] = "Braucht Fertigkeit 200, wie {skill:182} auch.",

	-- Step 21: Gather Fadeleaf, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 210
	-- {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3818}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 210"] = "Sammle {item:3818}, {item:3821} und Khadgars Bart und baue Eisen und Mithril bis 210 ab",
	["Higher zones: their creatures ask your level."] = "Höhere Zonen: Ihre Kreaturen setzen deine Stufe voraus.",

	-- Step 22: Gather Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 230
	-- {item:3821} Goldthorn
	["Gather {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 230"] = "Sammle {item:3821} und Khadgars Bart und baue Eisen und Mithril bis 230 ab",

	-- Step 23: Gather Sungrass and mine Mithril and Truesilver until 245
	-- {item:8838} Sungrass
	["Gather {item:8838} and mine Mithril and Truesilver until 245"] = "Sammle {item:8838} und baue Mithril und Echtsilber bis 245 ab",
	-- {item:8838} Sungrass
	["{item:8838} opens at 230."] = "{item:8838} ist ab 230 frei.",

	-- Step 24: Gather Purple Lotus and Sungrass and mine Mithril and Small Thorium until 260
	-- {item:8831} Purple Lotus · {item:8838} Sungrass
	["Gather {item:8831} and {item:8838} and mine Mithril and Small Thorium until 260"] = "Sammle {item:8831} und {item:8838} und baue Mithril und Kleines Thorium bis 260 ab",
	["Small Thorium opens at 245."] = "Kleines Thorium ist ab 245 frei.",

	-- Step 25: Gather Sungrass and Golden Sansam and mine Mithril and Small Thorium until 275
	-- {item:8838} Sungrass · {item:13464} Golden Sansam
	["Gather {item:8838} and {item:13464} and mine Mithril and Small Thorium until 275"] = "Sammle {item:8838} und {item:13464} und baue Mithril und Kleines Thorium bis 275 ab",

	-- Step 26: Gather Gromsblood, Golden Sansam and Dreamfoil and mine Small Thorium and Rich Thorium until 285
	-- {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil
	["Gather {item:8846}, {item:13464} and {item:13463} and mine Small Thorium and Rich Thorium until 285"] = "Sammle {item:8846}, {item:13464} und {item:13463} und baue Kleines Thorium und Reichhaltiges Thorium bis 285 ab",
	["Rich Thorium opens at 275."] = "Reichhaltiges Thorium ist ab 275 frei.",

	-- Step 27: Gather Dreamfoil, Mountain Silversage and Plaguebloom and mine Small Thorium and Rich Thorium until 300
	-- {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom
	["Gather {item:13463}, {item:13465} and {item:13466} and mine Small Thorium and Rich Thorium until 300"] = "Sammle {item:13463}, {item:13465} und {item:13466} und baue Kleines Thorium und Reichhaltiges Thorium bis 300 ab",
}
