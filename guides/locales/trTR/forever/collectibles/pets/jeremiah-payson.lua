-- Turkish (trTR): the guide forever/collectibles/pets/jeremiah-payson (forever/collectibles/pets/jeremiah-payson.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {npc:8403} Jeremiah Payson
	["{npc:8403}'s Cockroaches"] = "{npc:8403}'ın Cockroach'ları",

	-- Step 1: Jeremiah Payson
	-- {npc:8403} Jeremiah Payson · {zone:1458} Undercity
	["{npc:8403} sells three cockroaches in the {zone:1458} (50s each, 1g 50s for all three); the Plagued and Undercity Cockroaches are new in Forever. Each pet item teaches its companion when you use it; the goals stay ticked afterwards."] = "{npc:8403}, {zone:1458}'de üç hamamböceği satar (her biri 50 gümüş, üçü birden 1 altın 50 gümüş); Plagued ve Undercity Cockroaches Forever'da yenidir. Her evcil hayvan eşyasını kullandığında o evcil hayvanı öğrenirsin; hedefler sonrasında da işaretli kalır.",
	-- {item:10393} Cockroach
	["{item:10393}, 50s"] = "{item:10393}, 50s",
	["50s"] = "50 gümüş",
}
