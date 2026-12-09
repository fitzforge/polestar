-- Turkish (trTR): the guide forever/collectibles/pets/halpa (forever/collectibles/pets/halpa.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:8401} Halpa
	-- plural, as words: Prairie Dogs = {npc:2620} Prairie Dog
	["{npc:8401}'s Prairie Dogs"] = "{npc:8401}'nın Prairie Dog'ları",

	-- Step 1: Halpa
	-- {npc:8401} Halpa · {zone:1456} Thunder Bluff
	["{npc:8401} sells three whistles in {zone:1456} (50s each, 1g 50s for all three); the two ground squirrels are new in Forever. Each pet item teaches its companion when you use it; the goals stay ticked afterwards."] = "{npc:8401}, {zone:1456}'ta üç düdük satar (her biri 50 gümüş, üçü birden 1 altın 50 gümüş); iki yer sincabı Forever'da yenidir. Her evcil hayvan eşyasını kullandığında o evcil hayvanı öğrenirsin; hedefler sonrasında da işaretli kalır.",
	-- {item:10394} Prairie Dog Whistle
	["{item:10394}, 50s"] = "{item:10394}, 50s",
	["50s"] = "50 gümüş",
}
