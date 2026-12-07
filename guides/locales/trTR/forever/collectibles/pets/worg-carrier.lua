-- Turkish (trTR): the guide forever/collectibles/pets/worg-carrier (forever/collectibles/pets/worg-carrier.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kibler at Flame Crest
	-- {npc:10260} Kibler · {area:251} Flame Crest
	["{npc:10260} at {area:251}"] = "{area:251}'teki {npc:10260}",
	-- {npc:10260} Kibler · {area:251} Flame Crest · {zone:1428} Burning Steppes · {area:254} Blackrock Mountain · {item:12262} Empty Worg Pup Cage · {item:12529} Smolderweb Carrier
	["{npc:10260} stands inside the cave at {area:251}, the camp in northern {zone:1428} east of {area:254}. He gives you an {item:12262}. He also gives En-Ay-Es-Tee-Why (the {item:12529}): take both, they are done in the same run."] = "{npc:10260}, {zone:1428} bölgesinin kuzeyinde, {area:254} dağının doğusundaki kamp {area:251}'te, mağaranın içinde durur. Sana bir {item:12262} verir. Ayrıca En-Ay-Es-Tee-Why görevini de verir ({item:12529}): ikisini de al, aynı girişte biterler.",

	-- Step 2: Lower Blackrock Spire: Halycon's pups
	-- {area:1583} Blackrock Spire
	["Lower {area:1583}: Halycon's pups"] = "Lower {area:1583}: Halycon'un yavruları",
	-- {npc:10584} Urok Doomhowl
	["Halycon's pups are deep in Lower Blackrock Spire (not Upper), beyond {npc:10584}'s ogres: a group dungeon for five, level 55-60. The cage works only on a living pup, and taking damage interrupts it."] = "Halycon'un yavruları Lower Blackrock Spire'ın derinliklerindedir (Upper değil), {npc:10584}'un ogre'lerinin ötesinde: beş kişilik, 55-60. seviye bir grup zindanı. Kafes yalnızca canlı bir yavruda işe yarar ve hasar almak onu yarıda keser.",
	-- {area:1583} Blackrock Spire
	["Lower {area:1583}"] = "Lower {area:1583}",

	-- Step 3: Back to Kibler
	-- {npc:10260} Kibler
	["Back to {npc:10260}"] = "{npc:10260}'a dön",
}
