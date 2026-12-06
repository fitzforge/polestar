-- Turkish (trTR): the guide forever/collectibles/pets/dark-whelpling (forever/collectibles/pets/dark-whelpling.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Black whelps
	["Black whelps"] = "Siyah ejderha yavruları",
	-- {area:511} Wyrmbog · {zone:1445} Dustwallow Marsh · {zone:1418} Badlands
	-- plural, as words: Searing Whelps = {npc:4324} Searing Whelp · Scalding Whelps = {npc:2725} Scalding Whelp
	["The Searing Whelps of the {area:511} in southern {zone:1445} (level 42-43) and the Scalding Whelps of eastern {zone:1418} (level 41-43) drop it about once in 900 kills. The waypoint is the {area:511}, where the whelps stand thickest; the {zone:1418} whelps are the same grind. The whelpling can be traded, so the Auction House may be quicker."] = "{zone:1445} bölgesinin güneyindeki {area:511} bataklığında Searing Whelps (42-43. seviye) ve {zone:1418} bölgesinin doğusundaki Scalding Whelps (41-43. seviye) bunu yaklaşık 900 öldürmede bir düşürür. Hedef noktası, yavruların en yoğun olduğu {area:511}; {zone:1418} bölgesindeki yavrular da aynı derecede uzun bir avdır. Bu evcil hayvan takas edilebilir, bu yüzden Auction House daha hızlı olabilir.",
	-- {area:511} Wyrmbog
	["The {area:511}"] = "{area:511}",
}
