-- Turkish (trTR): the guide forever/exploration/zephras-isle (forever/exploration/zephras-isle.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:2521} Zephras Isle
	["Exploration: {zone:2521}"] = "Keşif: {zone:2521}",

	-- Step 1: Zephras Isle (1/3)
	-- {zone:2521} Zephras Isle · {area:17221} Skywall
	["{zone:2521} is the Skyborne starting island, a world of its own in {area:17221}; anyone may visit. 20 areas to discover here, levels 3-12."] = "{zone:2521}, Skyborne'un başlangıç adasıdır ve {area:17221} içinde kendi başına bir dünyadır; herkes ziyaret edebilir. Burada keşfedilecek 20 alan var, 3-12. seviyeler.",
	["Skyborne start here. Everyone else takes a skyboat, about every five minutes; either faction may take either one."] = "Skyborne'lar burada başlar. Diğer herkes yaklaşık her beş dakikada bir kalkan bir gök gemisine biner; iki taraf da ikisine de binebilir.",
	-- {area:279} Dalaran · {zone:1416} Alterac Mountains · {zone:1456} Thunder Bluff
	["The skyboat leaves the north side of {area:279} in the {zone:1416} (another flies from north of {zone:1456})."] = "Gök gemisi {zone:1416} bölgesindeki {area:279}'ın kuzey tarafından kalkar (bir diğeri {zone:1456}'ın kuzeyinden uçar).",
	-- {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["The skyboat leaves the cliffs south of {area:17045}, north of {zone:1456} (another flies from {area:279})."] = "Gök gemisi {zone:1456}'ın kuzeyinde, {area:17045} platosunun güneyindeki kayalıklardan kalkar (bir diğeri {area:279}'dan uçar).",
	["any one of these names counts"] = "bu adlardan herhangi biri sayılır",
}
