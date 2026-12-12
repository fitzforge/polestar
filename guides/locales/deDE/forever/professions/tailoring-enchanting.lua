-- German (deDE): the guide forever/professions/tailoring-enchanting (forever/professions/tailoring-enchanting.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Tailoring
	-- {skill:197} Tailoring
	["Learn {skill:197}"] = "Lerne {skill:197}",
	["No character level needed."] = "Es ist keine Charakterstufe erforderlich.",

	-- Step 2: Learn Enchanting
	-- {skill:333} Enchanting
	["Learn {skill:333}"] = "{skill:333} lernen",

	-- Step 3: Buy 28 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 28 {item:2320}"] = "Kaufe 28 {item:2320}",
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["For 28 Linen Belts."] = "Für 28 Leinengürtel.",

	-- Step 4: Get 60 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 60 {item:2589}"] = "Besorge 60 {item:2589}",
	["For 30 Bolts of Linen Cloth."] = "Für 30 Rollen Leinenstoff.",

	-- Step 5: Craft 30 Bolts of Linen Cloth · keep them for the belts
	["Craft 30 Bolts of Linen Cloth · keep them for the belts"] = "Stelle 30 Leinenballen her · behalte sie für die Gürtel",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 30."] = "Sie bringen {skill:197} auf etwa 30.",

	-- Step 7: Get 56 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 56 {item:2589}"] = "Besorge 56 {item:2589}",
	["For 28 Bolts of Linen Cloth, if yours are gone."] = "Für 28 Ballen Leinenstoff, falls du keine mehr hast.",

	-- Step 8: Craft 28 Bolts of Linen Cloth
	["Craft 28 Bolts of Linen Cloth"] = "Stelle 28 Ballen Leinenstoff her",
	["Only if the ones made earlier are gone."] = "Nur, wenn die zuvor hergestellten weg sind.",

	-- Step 9: Learn Linen Belt
	-- {spell:8776} Linen Belt
	["Learn {spell:8776}"] = "Lerne {spell:8776}",

	-- Step 10: Craft 28 Linen Belts until 55
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["Craft 28 Linen Belts until 55"] = "Stelle 28 Leinengürtel her, bis 55",

	-- Step 11: Buy 1 Copper Rod
	-- {item:6217} Copper Rod
	["Buy 1 {item:6217}"] = "Kaufe 1 {item:6217}",
	-- {item:6218} Runed Copper Rod
	["For 1 {item:6218}."] = "Für 1 {item:6218}.",

	-- Step 12: Buy 19 Motes of Magic
	["Buy 19 Motes of Magic"] = "Kaufe 19 Magiepartikel",
	["For the crafts to 70."] = "Für die Herstellungen bis 70.",

	-- Step 13: Craft 1 Runed Copper Rod
	-- {item:6218} Runed Copper Rod
	["Craft 1 {item:6218}"] = "Stelle 1 {item:6218} her",
	["A tool: it stays in your bags; every enchant needs it."] = "Ein Werkzeug: Es bleibt in deinen Taschen; jede Verzauberung braucht es.",

	-- Step 14: Disenchant green items until 20 · Disenchant: Professions tab (K by default)
	["Disenchant green items until 20 · Disenchant: Professions tab (K by default)"] = "Entzaubere grüne Gegenstände bis 20 · Entzaubern: Berufe-Reiter (Standard: K)",
	["Nearly every item gives a point below 20."] = "Fast jeder Gegenstand gibt unter 20 einen Punkt.",
	["from quests and mobs"] = "Aus Quests und von Mobs",
	["Disenchant greens you have"] = "Entzaubere die grünen Gegenstände, die du hast",
	["Auction House · item level 5-15"] = "Auktionshaus · Gegenstandsstufe 5–15",
	["Buy cheap greens"] = "Kaufe billige grüne Gegenstände",
	["They get you to 20"] = "Sie bringen dich auf 20",
	["Skip to the bracer enchants"] = "Spring zu den Armschienen-Verzauberungen",

	-- Step 15: Buy 18 Motes of Magic
	["Buy 18 Motes of Magic"] = "Kaufe 18 Magiepartikel",
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["For 18 {spell:7418}."] = "Für 18 {spell:7418}.",

	-- Step 16: Craft 18 Enchant Bracer - Inferior Stamina until 20
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["Craft 18 {spell:7418} until 20"] = "Stelle 18 {spell:7418} her, bis 20",
	["Only if disenchanting didn't get you to 20."] = "Nur wenn du mit Entzaubern nicht auf 20 gekommen bist.",

	-- Step 17: Get 50 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 50 {item:10940} · Disenchant: Professions tab (K by default)"] = "Besorge 50 {item:10940} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["For 50 {spell:7420}."] = "Für 50 {spell:7420}.",

	-- Step 18: Learn Enchant Chest - Inferior Stamina
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Learn {spell:7420}"] = "Lerne {spell:7420}",

	-- Step 19: Craft 50 Enchant Chest - Inferior Stamina until 70
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 50 {spell:7420} until 70"] = "Stelle 50 {spell:7420} her, bis 70",
	["Any chest piece you wear or carry takes them all."] = "Jedes Bruststück, das du trägst oder bei dir hast, nimmt sie alle an.",

	-- Step 20: Buy 82 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 82 {item:2321}"] = "Kaufe 82 {item:2321}",
	["For the crafts to 140."] = "Für die Herstellungen bis 140.",

	-- Step 21: Buy 10 Blue Dye
	-- {item:6260} Blue Dye
	["Buy 10 {item:6260}"] = "Kaufe 10 {item:6260}",
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["For 5 Azure Silk Hoods."] = "Für 5 himmelblaue Seidenhauben.",

	-- Step 22: Get 111 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 111 {item:2592}"] = "Besorge 111 {item:2592}",
	["For 37 Bolts of Woolen Cloth."] = "Für 37 Wollstoffrollen.",

	-- Step 23: Train Journeyman Tailoring
	-- {skill:197} Tailoring
	["Train Journeyman {skill:197}"] = "Ausbildung zum Gesellen: {skill:197}",

	-- Step 24: Train Journeyman Enchanting
	-- {skill:333} Enchanting
	["Train Journeyman {skill:333}"] = "Ausbildung zum Gesellen: {skill:333}",

	-- Step 25: Learn Bolt of Woolen Cloth
	-- {spell:2964} Bolt of Woolen Cloth
	["Learn {spell:2964}"] = "Lerne {spell:2964}",

	-- Step 26: Learn Woolen Cape
	-- {spell:2402} Woolen Cape
	["Learn {spell:2402}"] = "Lerne {spell:2402}",
	["For 80-95: taught now, saving a trip."] = "Für 80-95: jetzt lernen, das erspart einen Weg.",

	-- Step 27: Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders
	["Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders"] = "Stelle 37 Wollballen her · behalte sie für die Umhänge und Schultern",
	["No points past 75 until Journeyman."] = "Ab 75 gibt es keine Punkte mehr, bis du Geselle wirst.",

	-- Step 28: Buy 32 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 32 {item:2321}"] = "Kaufe 32 {item:2321}",
	["For the crafts to 100."] = "Für die Herstellungen bis 100.",

	-- Step 29: Get 66 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 66 {item:2592}"] = "Besorge 66 {item:2592}",
	["For 22 Bolts of Woolen Cloth, if yours are gone."] = "Für 22 Ballen Wollstoff, falls du keine mehr hast.",

	-- Step 30: Learn Bolt of Woolen Cloth
	["Taught at 55, earlier in the guide."] = "Du lernst das schon früher im Guide bei 55.",

	-- Step 31: Craft 22 Bolts of Woolen Cloth
	["Craft 22 Bolts of Woolen Cloth"] = "Stelle 22 Ballen Wollstoff her",

	-- Step 33: Craft 22 Woolen Capes until 95
	-- plural, as words: Woolen Capes = {spell:2402} Woolen Cape
	["Craft 22 Woolen Capes until 95"] = "Stelle 22 Wollumhänge her, bis 95",
	["These carry on from wherever the bolts left you."] = "Diese machen dort weiter, wo die Ballen aufgehört haben.",

	-- Step 34: Get 45 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 45 {item:2592}"] = "Besorge 45 {item:2592}",
	["For 15 Bolts of Woolen Cloth, if yours are gone."] = "Für 15 Ballen Wollstoff, falls du keine mehr hast.",

	-- Step 36: Craft 15 Bolts of Woolen Cloth
	["Craft 15 Bolts of Woolen Cloth"] = "Stelle 15 Ballen Wollstoff her",

	-- Step 37: Learn Double-stitched Woolen Shoulders
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Learn {spell:3848}"] = "Lerne {spell:3848}",

	-- Step 38: Craft 5 Double-stitched Woolen Shoulders until 100
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Craft 5 {spell:3848} until 100"] = "Stelle 5 {spell:3848} her, bis 100",

	-- Step 39: Get 220 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 220 {item:4306}"] = "Besorge 220 {item:4306}",
	["For 55 Bolts of Silk Cloth."] = "Für 55 Seidenballen.",

	-- Step 40: Learn Bolt of Silk Cloth
	-- {spell:3839} Bolt of Silk Cloth
	["Learn {spell:3839}"] = "Lerne {spell:3839}",

	-- Step 41: Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs
	["Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs"] = "Stelle 55 Seidenstoffrollen her · behalte sie für die Kapuzen und Beutel",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 120."] = "Sie bringen {skill:197} auf etwa 120.",

	-- Step 42: Buy 5 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 5 {item:2321}"] = "Kaufe 5 {item:2321}",

	-- Step 44: Get 40 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 40 {item:4306}"] = "Besorge 40 {item:4306}",
	["For 10 Bolts of Silk Cloth, if yours are gone."] = "Für 10 Ballen Seidenstoff, falls du keine mehr hast.",

	-- Step 45: Learn Bolt of Silk Cloth
	["Taught at 100, earlier in the guide."] = "Du lernst das schon früher im Guide bei 100.",

	-- Step 46: Craft 10 Bolts of Silk Cloth
	["Craft 10 Bolts of Silk Cloth"] = "Stelle 10 Ballen Seidenstoff her",

	-- Step 47: Learn Azure Silk Hood
	-- {spell:8760} Azure Silk Hood
	["Learn {spell:8760}"] = "Lerne {spell:8760}",

	-- Step 48: Craft 5 Azure Silk Hoods until 125
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["Craft 5 Azure Silk Hoods until 125"] = "Stelle 5 Azurblaue Seidenkapuzen her, bis 125",

	-- Step 49: Buy 45 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 45 {item:2321}"] = "Kaufe 45 {item:2321}",
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["For 15 Small Silk Packs."] = "Für 15 kleine Seidenbeutel.",

	-- Step 50: Get 30 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 30 {item:4234}"] = "Besorge 30 {item:4234}",

	-- Step 51: Get 180 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 180 {item:4306}"] = "Besorge 180 {item:4306}",
	["For 45 Bolts of Silk Cloth, if yours are gone."] = "Für 45 Ballen Seidenstoff, falls du keine mehr hast.",

	-- Step 53: Craft 45 Bolts of Silk Cloth
	["Craft 45 Bolts of Silk Cloth"] = "Stelle 45 Ballen Seidenstoff her",

	-- Step 54: Learn Small Silk Pack
	-- {spell:3813} Small Silk Pack
	["Learn {spell:3813}"] = "Lerne {spell:3813}",

	-- Step 55: Craft 15 Small Silk Packs until 140
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["Craft 15 Small Silk Packs until 140"] = "Stelle 15 Kleine Seidenpacks her, bis 140",

	-- Step 56: Buy 40 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 40 {item:2321}"] = "Kaufe 40 {item:2321}",
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["For 20 Crimson Silk Vests."] = "Für 20 scharlachrote Seidenwesten.",

	-- Step 57: Buy 74 Red Dye
	-- {item:2604} Red Dye
	["Buy 74 {item:2604}"] = "Kaufe 74 {item:2604}",
	["For the crafts to 200."] = "Für die Herstellungen bis 200.",

	-- Step 58: Buy 100 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 100 {item:4291}"] = "Kaufe 100 {item:4291}",

	-- Step 59: Get 115 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 115 {item:4338}"] = "Besorge 115 {item:4338}",
	["For 23 Bolts of Mageweave."] = "Für 23 Magierstoffballen.",

	-- Step 60: Train Expert Tailoring
	-- {skill:197} Tailoring
	["Train Expert {skill:197}"] = "Ausbildung zum Experten: {skill:197}",

	-- Step 61: Learn Bolt of Mageweave
	-- {spell:3865} Bolt of Mageweave
	["Learn {spell:3865}"] = "Lerne {spell:3865}",

	-- Step 62: Craft 23 Bolts of Mageweave · keep them for the leggings at 185
	["Craft 23 Bolts of Mageweave · keep them for the leggings at 185"] = "Stelle 23 Rollen Magiergewebe her · behalte sie für die Beinlinge bei 185",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 150."] = "Sie bringen {skill:197} auf etwa 150.",

	-- Step 63: Get 69 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 69 {item:10940} · Disenchant: Professions tab (K by default)"] = "Besorge 69 {item:10940} · Entzauberung: Berufe-Reiter (Standard: K)",
	["For the crafts to 109. Your greens give about 60."] = "Für die Herstellungen bis 109. Deine grünen Gegenstände geben etwa 60 Punkte.",

	-- Step 64: Learn Enchant Bracer - Minor Stamina
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Learn {spell:7457}"] = "Lerne {spell:7457}",
	["For 85-100: taught now, saving a trip."] = "Für 85–100: Wenn du es jetzt lernst, sparst du einen Weg.",

	-- Step 65: Learn Enchant Cloak - Minor Protection
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Learn {spell:7771}"] = "Lerne {spell:7771}",
	["For 100-109: taught now, saving a trip."] = "Für 100–109: Wenn du es jetzt lernst, sparst du einen Weg.",

	-- Step 66: Learn Enchant Chest - Inferior Stamina
	["Taught at 20, earlier in the guide."] = "Du lernst das schon früher im Guide bei 20.",

	-- Step 67: Craft 21 Enchant Chest - Inferior Stamina until 85
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 21 {spell:7420} until 85"] = "Stelle 21 {spell:7420} her, bis 85",

	-- Step 68: Craft 15 Enchant Bracer - Minor Stamina until 100
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Craft 15 {spell:7457} until 100"] = "Stelle 15 {spell:7457} her, bis 100",

	-- Step 69: Craft 9 Enchant Cloak - Minor Protection until 109
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 9 {spell:7771} until 109"] = "Stelle 9 {spell:7771} her, bis 109",
	["Any cloak you wear or carry takes them all."] = "Jeder Umhang, den du trägst oder bei dir hast, nimmt sie alle auf.",

	-- Step 70: Get 1 Shadowgem
	-- {item:1210} Shadowgem
	["Get 1 {item:1210}"] = "Besorge 1 {item:1210}",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}."] = "Für 1 {item:6339}.",

	-- Step 71: Get 1 Silver Rod
	-- {item:6338} Silver Rod
	["Get 1 {item:6338}"] = "Besorge 1 {item:6338}",

	-- Step 72: Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Lesser Magic Essences = {item:10938} Lesser Magic Essence
	["Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)"] = "Besorge 4 geringe Magieessenzen · Entzaubern: Berufe-Reiter (Standard: K)",

	-- Step 73: Get 3 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 3 {item:10940} · Disenchant: Professions tab (K by default)"] = "Besorge 3 {item:10940} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}. Your greens give about 3."] = "Für 1 {item:6339}. Deine grünen Gegenstände ergeben etwa 3.",

	-- Step 74: Learn Runed Silver Rod
	-- {spell:7795} Runed Silver Rod
	["Learn {spell:7795}"] = "Lerne {spell:7795}",

	-- Step 75: Craft 1 Runed Silver Rod
	-- {item:6339} Runed Silver Rod
	["Craft 1 {item:6339}"] = "Stelle 1 {item:6339} her",
	["A tool: the enchants from 130 need it in your bags."] = "Ein Werkzeug: Die Verzauberungen ab 130 brauchen es in deinen Taschen.",

	-- Step 76: Get 138 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 138 {item:10940} · Disenchant: Professions tab (K by default)"] = "Besorge 138 {item:10940} · Entzauberung: Berufe-Reiter (Standard: K)",
	["For the crafts to 150. Your greens give about 60."] = "Für die Herstellungen bis 150. Deine grünen Gegenstände geben etwa 60 Punkte.",

	-- Step 77: Learn Enchant Cloak - Minor Protection
	["Taught at 70, earlier in the guide."] = "Du lernst das schon früher im Guide bei 70.",

	-- Step 78: Craft 29 Enchant Cloak - Minor Protection until 130
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 29 {spell:7771} until 130"] = "Stelle 29 {spell:7771} her, bis 130",
	["Short of 130? The boots next carry on from there."] = "Reicht es nicht bis 130? Die Stiefel danach machen dort weiter.",

	-- Step 79: Learn Enchant Boots - Minor Stamina
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Learn {spell:7863}"] = "Lerne {spell:7863}",

	-- Step 80: Craft 20 Enchant Boots - Minor Stamina until 150
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Craft 20 {spell:7863} until 150"] = "Stelle 20 {spell:7863} her, bis 150",
	["Any boots you wear or carry take them all."] = "Alle Stiefel, die du trägst oder bei dir hast, nehmen sie alle an.",

	-- Step 82: Buy 40 Red Dye
	-- {item:2604} Red Dye
	["Buy 40 {item:2604}"] = "Kaufe 40 {item:2604}",

	-- Step 83: Get 320 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 320 {item:4306}"] = "Besorge 320 {item:4306}",
	["For 80 Bolts of Silk Cloth."] = "Für 80 Seidenstoffrollen.",

	-- Step 85: Craft 80 Bolts of Silk Cloth
	["Craft 80 Bolts of Silk Cloth"] = "Stelle 80 Seidenballen her",
	["Parts for the vests; no skill points from these."] = "Teile für die Westen; diese geben keine Punkte.",

	-- Step 86: Learn Crimson Silk Vest
	-- {spell:8791} Crimson Silk Vest
	["Learn {spell:8791}"] = "Lerne {spell:8791}",

	-- Step 87: Craft 20 Crimson Silk Vests until 170
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["Craft 20 Crimson Silk Vests until 170"] = "Stelle 20 scharlachrote Seidenwesten her, bis 170",

	-- Step 88: Buy 34 Red Dye
	-- {item:2604} Red Dye
	["Buy 34 {item:2604}"] = "Kaufe 34 {item:2604}",
	-- {item:7062} Crimson Silk Pantaloons
	["For 17 {item:7062}."] = "Für 17 {item:7062}.",

	-- Step 89: Buy 34 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 34 {item:4291}"] = "Kaufe 34 {item:4291}",

	-- Step 90: Get 272 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 272 {item:4306}"] = "Besorge 272 {item:4306}",
	["For 68 Bolts of Silk Cloth."] = "Für 68 Seidenballen.",

	-- Step 92: Craft 68 Bolts of Silk Cloth
	["Craft 68 Bolts of Silk Cloth"] = "Stelle 68 Seidenstoffrollen her",
	["Parts for the pantaloons; no skill points from these."] = "Teile für die Pantalons; diese geben keine Punkte.",

	-- Step 93: Learn Crimson Silk Pantaloons
	-- {spell:8799} Crimson Silk Pantaloons
	["Learn {spell:8799}"] = "Lerne {spell:8799}",

	-- Step 94: Learn Black Mageweave Leggings
	-- {spell:12049} Black Mageweave Leggings
	["Learn {spell:12049}"] = "Lerne {spell:12049}",
	["For 185-200: taught now, saving a trip."] = "Für 185–200: Wenn du es jetzt lernst, sparst du einen Weg.",

	-- Step 95: Craft 17 Crimson Silk Pantaloons until 185
	-- {item:7062} Crimson Silk Pantaloons
	["Craft 17 {item:7062} until 185"] = "Stelle 17 {item:7062} her, bis 185",

	-- Step 96: Buy 66 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 66 {item:4291}"] = "Kaufe 66 {item:4291}",
	-- {item:9999} Black Mageweave Leggings
	["For 22 {item:9999}."] = "Für 22 {item:9999}.",

	-- Step 97: Get 105 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 105 {item:4338}"] = "Besorge 105 {item:4338}",
	["For 21 Bolts of Mageweave."] = "Für 21 Magiestoffballen.",

	-- Step 98: Learn Bolt of Mageweave
	["Taught at 140, earlier in the guide."] = "Du lernst das schon früher im Guide bei 140.",

	-- Step 99: Craft 21 Bolts of Mageweave
	["Craft 21 Bolts of Mageweave"] = "Stelle 21 Rollen Magiergewebe her",
	["Parts for the leggings; no skill points from these."] = "Teile für die Beinlinge; diese geben keine Punkte.",

	-- Step 100: Learn Black Mageweave Leggings
	["Taught at 170, earlier in the guide."] = "Du lernst das schon früher im Guide bei 170.",

	-- Step 101: Craft 22 Black Mageweave Leggings until 200
	-- {item:9999} Black Mageweave Leggings
	["Craft 22 {item:9999} until 200"] = "Stelle 22 {item:9999} her, bis 200",
	["Yellow all the way: short of 200? A few more do it."] = "Gelb durchgehend: Reicht es nicht bis 200? Ein paar mehr genügen.",

	-- Step 102: Buy 44 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 44 {item:8343}"] = "Kaufe 44 {item:8343}",
	["For the crafts to 280."] = "Für die Herstellungen bis 280.",

	-- Step 103: Buy 34 Red Dye
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["For 17 Red Mageweave Bags."] = "Für 17 rote Magiergewebebeutel.",

	-- Step 104: Buy 74 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 74 {item:14341}"] = "Kaufe 74 {item:14341}",

	-- Step 105: Get 75 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 75 {item:4338}"] = "Besorge 75 {item:4338}",
	["For 15 Bolts of Mageweave."] = "Für 15 Magierstoffrollen.",

	-- Step 106: Train Artisan Tailoring
	-- {skill:197} Tailoring
	["Train Artisan {skill:197}"] = "Ausbildung zum Fachmann: {skill:197}",

	-- Step 107: Train Expert Enchanting
	-- {skill:333} Enchanting
	["Train Expert {skill:333}"] = "Ausbildung zum Experten: {skill:333}",

	-- Step 108: Learn Black Mageweave Shoulders
	-- {spell:12074} Black Mageweave Shoulders
	["Learn {spell:12074}"] = "Lerne {spell:12074}",
	["For 200-205: taught now, saving a trip."] = "Für 200–205: Wenn du es jetzt lernst, sparst du einen Weg.",

	-- Step 109: Learn Red Mageweave Bag
	-- {spell:12079} Red Mageweave Bag
	["Learn {spell:12079}"] = "Lerne {spell:12079}",
	["For 215-225: taught now, saving a trip."] = "Für 215–225: Wenn du es jetzt lernst, sparst du einen Weg.",

	-- Step 111: Craft 15 Bolts of Mageweave
	["Craft 15 Bolts of Mageweave"] = "Stelle 15 Magiestoffballen her",
	["Parts for the shoulders; no skill points from these."] = "Teile für die Schultern; diese geben keine Punkte.",

	-- Step 112: Craft 5 Black Mageweave Shoulders until 205
	-- {item:10027} Black Mageweave Shoulders
	["Craft 5 {item:10027} until 205"] = "Stelle 5 {item:10027} her, bis 205",

	-- Step 113: Get 115 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 115 Runecloths"] = "Besorge 115 Runenstoff",
	["For 23 Bolts of Runecloth."] = "Für 23 Runenstoffballen.",

	-- Step 114: Learn Bolt of Runecloth
	-- {spell:18401} Bolt of Runecloth
	["Learn {spell:18401}"] = "Lerne {spell:18401}",

	-- Step 115: Craft 23 Bolts of Runecloth · keep them for the belts at 225
	["Craft 23 Bolts of Runecloth · keep them for the belts at 225"] = "Stelle 23 Rollen Runenstoff her · behalte sie für die Gürtel bei 225",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 215."] = "Sie bringen {skill:197} auf etwa 215.",

	-- Step 117: Buy 34 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 34 {item:8343}"] = "Kaufe 34 {item:8343}",

	-- Step 118: Get 340 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 340 {item:4338}"] = "Besorge 340 {item:4338}",
	["For 68 Bolts of Mageweave."] = "Für 68 Magierstoffrollen.",

	-- Step 120: Craft 68 Bolts of Mageweave
	["Craft 68 Bolts of Mageweave"] = "Stelle 68 Rollen Magiergewebe her",
	["Parts for the bags; no skill points from these."] = "Teile für die Taschen; diese geben keine Punkte.",

	-- Step 121: Learn Red Mageweave Bag
	["Taught at 200, earlier in the guide."] = "Du lernst das schon früher im Guide bei 200.",

	-- Step 122: Craft 17 Red Mageweave Bags until 225
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["Craft 17 Red Mageweave Bags until 225"] = "Stelle 17 Rote Magierstoffbeutel her, bis 225",
	["Yellow all the way; the belts next carry on."] = "Gelb durchgehend; die Gürtel machen danach weiter.",

	-- Step 123: Buy 41 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 41 Leaded Vials"] = "Kaufe 41 Bleigefäße",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil · Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 16 Minor Mana Oils and 25 Lesser Wizard Oils."] = "Für 16 Schwache Manaöle und 25 Geringe Zauberöle.",

	-- Step 124: Buy 32 Maple Seeds
	-- plural, as words: Maple Seeds = {item:17034} Maple Seed
	["Buy 32 Maple Seeds"] = "Kaufe 32 Ahornsamen",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["For 16 Minor Mana Oils."] = "Für 16 minderwertige Manaöle.",

	-- Step 125: Buy 50 Stranglethorn Seeds
	-- plural, as words: Stranglethorn Seeds = {item:17035} Stranglethorn Seed
	["Buy 50 Stranglethorn Seeds"] = "Kaufe 50 Schlingendorntal-Samen",
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 25 Lesser Wizard Oils."] = "Für 25 Geringe Zauberöle.",

	-- Step 126: Get 1 Iridescent Pearl
	-- {item:5500} Iridescent Pearl
	["Get 1 {item:5500}"] = "Besorge 1 {item:5500}",
	-- {item:11130} Runed Golden Rod
	["For 1 {item:11130}."] = "Für 1 {item:11130}.",

	-- Step 127: Get 1 Greater Astral Essence · Disenchant: Professions tab (K by default)
	-- {item:11082} Greater Astral Essence
	["Get 1 {item:11082} · Disenchant: Professions tab (K by default)"] = "Besorge 1 {item:11082} · Entzaubern: Berufe-Reiter (Standard: K)",

	-- Step 128: Get 1 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 1 {item:11083} · Disenchant: Professions tab (K by default)"] = "Besorge 1 {item:11083} · Entzauberung: Berufe-Reiter (Standard: K)",

	-- Step 129: Get 1 Golden Rod
	-- {item:11128} Golden Rod
	["Get 1 {item:11128}"] = "Besorge 1 {item:11128}",

	-- Step 130: Learn Runed Golden Rod
	-- {spell:13628} Runed Golden Rod
	["Learn {spell:13628}"] = "Lerne {spell:13628}",

	-- Step 131: Craft 1 Runed Golden Rod
	-- {item:11130} Runed Golden Rod
	["Craft 1 {item:11130}"] = "Stelle 1 {item:11130} her",
	["A tool: the enchants from 160 need it in your bags."] = "Ein Werkzeug: Die Verzauberungen ab 160 brauchen es in deinen Taschen.",

	-- Step 132: Buy 16 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 16 Leaded Vials"] = "Kaufe {item:3372} ×16",

	-- Step 134: Get 60 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 60 {item:11083} · Disenchant: Professions tab (K by default)"] = "Besorge 60 {item:11083} · Entzaubern: Berufe-Reiter (Standard: K)",

	-- Step 135: Buy Formula: Minor Mana Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "Kaufe {item:20752} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} oder {npc:257020}",

	-- Step 136: Buy Formula: Minor Mana Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "Kaufe {item:20752} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} oder {npc:257020}",

	-- Step 137: Use Formula: Minor Mana Oil
	-- {item:20752} Formula: Minor Mana Oil
	["Use {item:20752}"] = "Benutze {item:20752}",
	-- {item:20745} Minor Mana Oil
	["It teaches {item:20745}."] = "Es bringt dir {item:20745} bei.",

	-- Step 138: Craft 16 Minor Mana Oils until 165
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["Craft 16 Minor Mana Oils until 165"] = "Stelle 16 minderwertige Manaöle her, bis 165",

	-- Step 139: Learn Enchant Boots - Lesser Agility
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Learn {spell:13637}"] = "Lerne {spell:13637}",

	-- Step 140: Craft 44 Enchant Boots - Lesser Agility until 200
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Craft 44 {spell:13637} until 200"] = "Stelle 44 {spell:13637} her, bis 200",
	["Yellow from 180: short of 200? A few more do it."] = "Gelb ab 180: Reicht es nicht bis 200? Ein paar mehr genügen.",

	-- Step 141: Get 1 Black Pearl
	-- {item:7971} Black Pearl
	["Get 1 {item:7971}"] = "Besorge 1 {item:7971}",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}."] = "Für 1 {item:11145}.",

	-- Step 142: Get 1 Greater Mystic Essence · Disenchant: Professions tab (K by default)
	-- {item:11135} Greater Mystic Essence
	["Get 1 {item:11135} · Disenchant: Professions tab (K by default)"] = "Besorge 1 {item:11135} · Entzauberung: Berufe-Reiter (Standard: K)",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}. Your greens give about 1."] = "Für 1 {item:11145}. Deine grünen Gegenstände geben etwa 1 Punkt.",

	-- Step 143: Get 1 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 1 {item:11137} · Disenchant: Professions tab (K by default)"] = "Besorge 1 {item:11137} · Entzaubern: Berufe-Reiter (Standard: K)",

	-- Step 144: Get 1 Truesilver Rod
	-- {item:11144} Truesilver Rod
	["Get 1 {item:11144}"] = "Besorge 1 {item:11144}",

	-- Step 145: Learn Runed Truesilver Rod
	-- {spell:13702} Runed Truesilver Rod
	["Learn {spell:13702}"] = "Lerne {spell:13702}",

	-- Step 146: Craft 1 Runed Truesilver Rod
	-- {item:11145} Runed Truesilver Rod
	["Craft 1 {item:11145}"] = "Stelle 1 {item:11145} her",
	["A tool: the enchants from 205 need it in your bags."] = "Ein Werkzeug: Die Verzauberungen ab 205 brauchen es in deinen Taschen.",

	-- Step 147: Buy 25 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 25 Leaded Vials"] = "Kaufe {item:3372} ×25",

	-- Step 149: Get 30 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 30 {item:11137} · Disenchant: Professions tab (K by default)"] = "Besorge 30 {item:11137} · Entzaubern: Berufe-Reiter (Standard: K)",
	["For the crafts to 225. Your greens give about 30."] = "Für die Herstellungen bis 225. Deine grünen Gegenstände ergeben etwa 30.",

	-- Step 150: Buy Formula: Lesser Wizard Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "Kaufe {item:20753} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} oder {npc:257020}",

	-- Step 151: Buy Formula: Lesser Wizard Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "Kaufe {item:20753} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} oder {npc:257020}",

	-- Step 152: Use Formula: Lesser Wizard Oil
	-- {item:20753} Formula: Lesser Wizard Oil
	["Use {item:20753}"] = "Benutze {item:20753}",
	-- {item:20746} Lesser Wizard Oil
	["It teaches {item:20746}."] = "Es bringt dir {item:20746} bei.",

	-- Step 153: Craft 25 Lesser Wizard Oils until 220
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["Craft 25 Lesser Wizard Oils until 220"] = "Stelle 25 Geringe Magieröle her, bis 220",

	-- Step 154: Learn Enchant Cloak - Greater Defense
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Learn {spell:13746}"] = "Lerne {spell:13746}",

	-- Step 155: Craft 5 Enchant Cloak - Greater Defense until 225
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Craft 5 {spell:13746} until 225"] = "Stelle 5 {spell:13746} her, bis 225",

	-- Step 156: Buy 24 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 24 {item:14341}"] = "Kaufe 24 {item:14341}",
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["For 24 Runecloth Belts."] = "Für {item:13856} ×24.",

	-- Step 157: Get 245 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 245 Runecloths"] = "Besorge 245 Runenstoff",
	["For 49 Bolts of Runecloth."] = "Für 49 Runenstoffrollen.",

	-- Step 158: Learn Bolt of Runecloth
	["Taught at 205, earlier in the guide."] = "Du lernst das schon früher im Guide bei 205.",

	-- Step 159: Craft 49 Bolts of Runecloth
	["Craft 49 Bolts of Runecloth"] = "Stelle 49 Ballen Runenstoff her",
	["Parts for the belts; no skill points from these."] = "Teile für die Gürtel; diese geben keine Punkte.",

	-- Step 160: Learn Runecloth Belt
	-- {spell:18402} Runecloth Belt
	["Learn {spell:18402}"] = "Lerne {spell:18402}",

	-- Step 161: Craft 24 Runecloth Belts until 240
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["Craft 24 Runecloth Belts until 240"] = "Stelle 24 Runenstoffgürtel her, bis 240",
	["No points past 225 until Artisan is trained."] = "Nach 225 gibt es keine Punkte mehr, bis du die Ausbildung zum Fachmann abgeschlossen hast.",

	-- Step 162: Buy 11 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 11 {item:14341}"] = "Kaufe 11 {item:14341}",
	-- {item:13863} Runecloth Gloves
	["For 11 {item:13863}."] = "Für 11 {item:13863}.",

	-- Step 163: Get 220 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 220 Runecloths"] = "Besorge 220 Runenstoff",
	["For 44 Bolts of Runecloth."] = "Für 44 Runenstoffrollen.",

	-- Step 164: Get 44 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 44 {item:8170}"] = "Besorge 44 {item:8170}",

	-- Step 166: Craft 44 Bolts of Runecloth
	["Craft 44 Bolts of Runecloth"] = "Stelle 44 Runenstoffballen her",
	["Parts for the gloves; no skill points from these."] = "Teile für die Handschuhe; diese geben keine Punkte.",

	-- Step 167: Buy Pattern: Runecloth Gloves · Qia
	-- {item:14481} Pattern: Runecloth Gloves · {npc:11189} Qia
	["Buy {item:14481} · {npc:11189}"] = "Kaufe {item:14481} · {npc:11189}",
	-- {area:2255} Everlook · {zone:1452} Winterspring
	["In the {area:2255} bank building, {zone:1452}."] = "Im Bankgebäude von {area:2255}, {zone:1452}.",

	-- Step 168: Use Pattern: Runecloth Gloves
	-- {item:14481} Pattern: Runecloth Gloves
	["Use {item:14481}"] = "Benutze {item:14481}",
	-- {item:13863} Runecloth Gloves
	["It teaches {item:13863}."] = "Es bringt dir {item:13863} bei.",

	-- Step 169: Craft 11 Runecloth Gloves until 250
	-- {item:13863} Runecloth Gloves
	["Craft 11 {item:13863} until 250"] = "Stelle 11 {item:13863} her, bis 250",

	-- Step 170: Buy 39 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 39 {item:14341}"] = "Kaufe 39 {item:14341}",
	-- {item:254123} Runecloth Cuffs
	["For 39 {item:254123}."] = "Für 39 {item:254123}.",

	-- Step 171: Get 975 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 975 Runecloths"] = "Besorge 975 Runenstoff",
	["For 195 Bolts of Runecloth."] = "Für 195 Runenstoffballen.",

	-- Step 172: Get 39 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 39 {item:14227}"] = "Besorge 39 {item:14227}",

	-- Step 174: Craft 195 Bolts of Runecloth
	["Craft 195 Bolts of Runecloth"] = "Stelle 195 Ballen Runenstoff her",
	["Parts for the cuffs; no skill points from these."] = "Teile für die Manschetten; diese geben keine Punkte.",

	-- Step 175: Buy Pattern: Runecloth Cuffs · Pexmit
	-- {item:254124} Pattern: Runecloth Cuffs · {npc:266901} Pexmit
	["Buy {item:254124} · {npc:266901}"] = "Kaufe {item:254124} · {npc:266901}",
	-- {npc:266901} Pexmit · {zone:2482} Mount Hyjal
	["{npc:266901} roams {zone:2482}. It binds when picked up."] = "{npc:266901} streift durch {zone:2482}. Er ist gebunden, sobald du ihn aufnimmst.",

	-- Step 176: Use Pattern: Runecloth Cuffs
	-- {item:254124} Pattern: Runecloth Cuffs
	["Use {item:254124}"] = "Benutze {item:254124}",
	-- {item:254123} Runecloth Cuffs
	["It teaches {item:254123}."] = "Es bringt dir {item:254123} bei.",

	-- Step 177: Craft 39 Runecloth Cuffs until 280
	-- {item:254123} Runecloth Cuffs
	["Craft 39 {item:254123} until 280"] = "Stelle 39 {item:254123} her, bis 280",

	-- Step 178: Buy Pattern: Runecloth Shoulders at the Auction House
	-- {item:14504} Pattern: Runecloth Shoulders
	["Buy {item:14504} at the Auction House"] = "Kaufe {item:14504} im Auktionshaus",
	["A world drop: with it, the shoulders reach 300."] = "Ein Welt-Drop: Damit erreichen die Schultern 300.",
	["None listed, or too dear"] = "Nicht aufgeführt oder zu teuer",

	-- Step 179: Buy Pattern: Wizardweave Turban at the Auction House
	-- {item:14505} Pattern: Wizardweave Turban
	["Buy {item:14505} at the Auction House"] = "Kaufe {item:14505} im Auktionshaus",
	["A rarer world drop: with it, the turbans reach 300."] = "Ein seltener Weltabwurf: Damit erreichen die Turbane 300.",

	-- Step 180: Use Pattern: Runecloth Shoulders
	-- {item:14504} Pattern: Runecloth Shoulders
	["Use {item:14504}"] = "Benutze {item:14504}",
	-- {item:13867} Runecloth Shoulders
	["It teaches {item:13867}."] = "Es bringt dir {item:13867} bei.",

	-- Step 181: Use Pattern: Wizardweave Turban
	-- {item:14505} Pattern: Wizardweave Turban
	["Use {item:14505}"] = "Benutze {item:14505}",
	-- {item:14130} Wizardweave Turban
	["It teaches {item:14130}."] = "Es bringt dir {item:14130} bei.",

	-- Step 182: Buy 52 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 52 Crystal Vials"] = "Kaufe 52 Kristallphiolen",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil · Wizard Oils = {item:20750} Wizard Oil
	["For 26 Lesser Mana Oils and 26 Wizard Oils."] = "Für 26 geringe Manaöle und 26 Zauberöle.",

	-- Step 183: Get 34 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 34 {item:11137} · Disenchant: Professions tab (K by default)"] = "Besorge 34 {item:11137} · Entzauberung: Berufe-Reiter (Standard: K)",
	-- {spell:13815} Enchant Gloves - Agility
	["For 34 {spell:13815}."] = "Für 34 {spell:13815}.",

	-- Step 184: Go to Uldaman
	-- {area:1517} Uldaman
	["Go to {area:1517}"] = "Gehe zu {area:1517}",
	-- {npc:11073} Annora
	["Needs level 35. Only {npc:11073} trains Artisan."] = "Erfordert Stufe 35. Nur {npc:11073} bildet zum Fachmann aus.",

	-- Step 185: Train Artisan Enchanting · Annora
	-- {skill:333} Enchanting · {npc:11073} Annora
	["Train Artisan {skill:333} · {npc:11073}"] = "Ausbildung zum Fachmann: {skill:333} · {npc:11073}",
	["She appears once her room is cleared: a group helps."] = "Sie erscheint erst, wenn ihr Raum freigeräumt ist: Eine Gruppe hilft.",

	-- Step 186: Learn Enchant Gloves - Agility
	-- {spell:13815} Enchant Gloves - Agility
	["Learn {spell:13815}"] = "Lerne {spell:13815}",

	-- Step 187: Craft 34 Enchant Gloves - Agility until 250
	-- {spell:13815} Enchant Gloves - Agility
	["Craft 34 {spell:13815} until 250"] = "Stelle 34 {spell:13815} her, bis 250",
	["Yellow from 230: short of 250? A few more do it."] = "Gelb ab 230: Reicht es nicht bis 250? Ein paar mehr genügen.",

	-- Step 188: Buy 26 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 26 Crystal Vials"] = "Kaufe {item:8925} ×26",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils."] = "Für 26 geringere Manaöle.",

	-- Step 189: Get 26 Purple Lotus
	-- {item:8831} Purple Lotus
	["Get 26 {item:8831}"] = "Besorge 26 {item:8831}",

	-- Step 190: Get 26 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 26 {item:11176} · Disenchant: Professions tab (K by default)"] = "Besorge 26 {item:11176} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils. Your greens give about 26."] = "Für 26 Geringe Manaöle. Deine grünen Gegenstände ergeben etwa 26.",

	-- Step 191: Buy Formula: Lesser Mana Oil · Kania
	-- {item:20754} Formula: Lesser Mana Oil · {npc:15419} Kania
	["Buy {item:20754} · {npc:15419}"] = "Kaufe {item:20754} · {npc:15419}",

	-- Step 192: Use Formula: Lesser Mana Oil
	-- {item:20754} Formula: Lesser Mana Oil
	["Use {item:20754}"] = "Benutze {item:20754}",
	-- {item:20747} Lesser Mana Oil
	["It teaches {item:20747}."] = "Es bringt dir {item:20747} bei.",

	-- Step 193: Craft 26 Lesser Mana Oils until 270
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["Craft 26 Lesser Mana Oils until 270"] = "Stelle 26 Geringe Manaöle her, bis 270",

	-- Step 194: Get 30 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 30 {item:11176} · Disenchant: Professions tab (K by default)"] = "Besorge 30 {item:11176} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 5 {spell:20017}."] = "Für 5 {spell:20017}.",

	-- Step 195: Buy Formula: Enchant Shield - Greater Stamina · Mythrin'dir
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4229} Mythrin'dir
	["Buy {item:16217} · {npc:4229}"] = "Kaufe {item:16217} bei {npc:4229}",

	-- Step 196: Buy Formula: Enchant Shield - Greater Stamina · Daniel Bartlett
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4561} Daniel Bartlett
	["Buy {item:16217} · {npc:4561}"] = "Kaufe {item:16217} · {npc:4561}",

	-- Step 197: Use Formula: Enchant Shield - Greater Stamina
	-- {item:16217} Formula: Enchant Shield - Greater Stamina
	["Use {item:16217}"] = "Benutze {item:16217}",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["It teaches {spell:20017}."] = "Es bringt dir {spell:20017} bei.",

	-- Step 198: Craft 5 Enchant Shield - Greater Stamina until 275
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 5 {spell:20017} until 275"] = "Stelle 5 {spell:20017} her, bis 275",
	["Any shield takes them all; they come back at 295."] = "Jeder Schild eignet sich dafür; ab 295 bringen sie wieder Punkte.",

	-- Step 199: Buy 26 Crystal Vials
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils."] = "Für 26 Zauberöle.",

	-- Step 200: Get 52 Firebloom
	-- {object:2866} Firebloom
	["Get 52 {object:2866}"] = "Besorge 52 {object:2866}",

	-- Step 201: Get 78 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 78 {item:16204} · Disenchant: Professions tab (K by default)"] = "Besorge 78 {item:16204} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils. Your greens give about 44."] = "Für 26 Zauberöle. Deine grünen Gegenstände ergeben etwa 44.",

	-- Step 202: Buy Formula: Wizard Oil · Kania
	-- {item:20755} Formula: Wizard Oil · {npc:15419} Kania
	["Buy {item:20755} · {npc:15419}"] = "Kaufe {item:20755} · {npc:15419}",

	-- Step 203: Use Formula: Wizard Oil
	-- {item:20755} Formula: Wizard Oil
	["Use {item:20755}"] = "Benutze {item:20755}",
	-- {item:20750} Wizard Oil
	["It teaches {item:20750}."] = "Es bringt dir {item:20750} bei.",

	-- Step 204: Craft 26 Wizard Oils until 295
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["Craft 26 Wizard Oils until 295"] = "Stelle 26 Zauberöle her, bis 295",

	-- Step 205: Get 48 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 48 {item:11176} · Disenchant: Professions tab (K by default)"] = "Besorge 48 {item:11176} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 8 {spell:20017}."] = "Für 8 {spell:20017}.",

	-- Step 208: Use Formula: Enchant Shield - Greater Stamina
	["Taught at 270, earlier in the guide."] = "Wird bei 270 beigebracht, weiter vorne im Guide.",

	-- Step 209: Craft 8 Enchant Shield - Greater Stamina until 299
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 8 {spell:20017} until 299"] = "Stelle 8 {spell:20017} her, bis 299",
	["No use for the rod yet? One more shield does it."] = "Noch keine Verwendung für den Stab? Ein weiterer Schild genügt.",

	-- Step 210: Get 1 Golden Pearl
	-- {item:13926} Golden Pearl
	["Get 1 {item:13926}"] = "Besorge 1 {item:13926}",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}."] = "Für 1 {item:16207}.",

	-- Step 211: Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Small Brilliant Shards = {item:14343} Small Brilliant Shard
	["Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)"] = "Besorge 4 Kleine glänzende Splitter · Entzauberung: Berufe-Reiter (Standard: K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 2."] = "Für 1 {item:16207}. Deine grünen Gegenstände geben etwa 2 Punkte.",

	-- Step 212: Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)"] = "Besorge 2 große Strahlende Splitter · Entzaubern: Berufe-Reiter (Standard: K)",

	-- Step 213: Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Greater Eternal Essences = {item:16203} Greater Eternal Essence
	["Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)"] = "Besorge 4 Große Ewige Essenzen · Entzaubern: Berufe-Reiter (Standard: K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 4."] = "Für 1 {item:16207}. Deine grünen Gegenstände ergeben etwa 4.",

	-- Step 214: Get 10 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 10 {item:16204} · Disenchant: Professions tab (K by default)"] = "Besorge 10 {item:16204} · Entzaubern: Berufe-Reiter (Standard: K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 10."] = "Für 1 {item:16207}. Deine grünen Gegenstände ergeben etwa 10.",

	-- Step 215: Get 1 Arcanite Rod
	-- {item:16206} Arcanite Rod
	["Get 1 {item:16206}"] = "Besorge 1 {item:16206}",

	-- Step 216: Buy Formula: Runed Arcanite Rod · Lorelae Wintersong
	-- {item:16243} Formula: Runed Arcanite Rod · {npc:12022} Lorelae Wintersong
	["Buy {item:16243} · {npc:12022}"] = "Kaufe {item:16243} · {npc:12022}",

	-- Step 217: Use Formula: Runed Arcanite Rod
	-- {item:16243} Formula: Runed Arcanite Rod
	["Use {item:16243}"] = "Benutze {item:16243}",
	-- {item:16207} Runed Arcanite Rod
	["It teaches {item:16207}."] = "Es bringt dir {item:16207} bei.",

	-- Step 218: Craft 1 Runed Arcanite Rod until 300
	-- {item:16207} Runed Arcanite Rod
	["Craft 1 {item:16207} until 300"] = "Stelle 1 {item:16207} her, bis 300",
	["A tool: many enchants at 300 need this rod."] = "Ein Werkzeug: Viele Verzauberungen bei 300 brauchen diese Rute.",

	-- Step 219: Buy 58 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 58 {item:14341}"] = "Kaufe 58 {item:14341}",
	-- {item:13867} Runecloth Shoulders
	["For 58 {item:13867}."] = "Für 58 {item:13867}.",

	-- Step 220: Get 2030 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 2030 Runecloths"] = "Besorge 2030 Runenstoff",
	["For 406 Bolts of Runecloth."] = "Für 406 Runenstoffballen.",

	-- Step 221: Get 232 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 232 {item:8170}"] = "Besorge 232 {item:8170}",

	-- Step 222: Get 116 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 116 {item:14227}"] = "Besorge 116 {item:14227}",

	-- Step 224: Craft 406 Bolts of Runecloth
	["Craft 406 Bolts of Runecloth"] = "Stelle 406 Ballen Runenstoff her",

	-- Step 225: Craft 58 Runecloth Shoulders until 300
	-- {item:13867} Runecloth Shoulders
	["Craft 58 {item:13867} until 300"] = "Stelle 58 {item:13867} her, bis 300",

	-- Step 226: Buy 58 Rune Thread
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["For 58 Wizardweave Turbans."] = "Für 58 Zauberstoffturbane.",

	-- Step 227: Get 1740 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 1740 Runecloths"] = "Besorge 1740 Runenstoff",
	["For 348 Bolts of Runecloth."] = "Für 348 Ballen Runenstoff.",

	-- Step 228: Get 58 Star Ruby
	-- {item:7910} Star Ruby
	["Get 58 {item:7910}"] = "Besorge 58 {item:7910}",

	-- Step 229: Get 232 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 232 {item:11176} · Disenchant: Professions tab (K by default)"] = "Besorge 232 {item:11176} · Entzaubern: Berufe-Reiter (Standard: K)",

	-- Step 231: Craft 348 Bolts of Runecloth
	["Craft 348 Bolts of Runecloth"] = "Stelle 348 Rollen Runenstoff her",
	["Parts for the turbans; no skill points from these."] = "Teile für die Turbane; diese geben keine Punkte.",

	-- Step 232: Craft 58 Wizardweave Turbans until 300
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["Craft 58 Wizardweave Turbans until 300"] = "Stelle 58 Hexerzwirnturbane her, bis 300",

	-- Step 233: Buy 31 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 31 {item:14341}"] = "Kaufe 31 {item:14341}",
	-- {item:254123} Runecloth Cuffs
	["For 31 {item:254123}."] = "Für 31 {item:254123}.",

	-- Step 234: Get 775 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 775 Runecloths"] = "Besorge 775 Runenstoff",
	["For 155 Bolts of Runecloth."] = "Für 155 Runenstoffballen.",

	-- Step 235: Get 31 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 31 {item:14227}"] = "Besorge 31 {item:14227}",

	-- Step 237: Craft 155 Bolts of Runecloth
	["Craft 155 Bolts of Runecloth"] = "Stelle 155 Rollen Runenstoff her",
	["Parts for the last cuffs; no skill points from these."] = "Teile für die letzten Manschetten; diese geben keine Punkte.",

	-- Step 239: Use Pattern: Runecloth Cuffs
	["Taught at 250, earlier in the guide."] = "Du lernst das schon früher im Guide bei 250.",

	-- Step 240: Craft 31 Runecloth Cuffs until 290
	-- {item:254123} Runecloth Cuffs
	["Craft 31 {item:254123} until 290"] = "Stelle 31 {item:254123} her, bis 290",
	["Then only the two Auction House patterns reach 300."] = "Dann kommst du nur mit den zwei Schnittmustern aus dem Auktionshaus auf 300.",
}
