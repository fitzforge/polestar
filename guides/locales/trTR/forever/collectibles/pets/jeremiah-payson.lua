-- Turkish (trTR): the guide forever/collectibles/pets/jeremiah-payson (forever/collectibles/pets/jeremiah-payson.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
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
