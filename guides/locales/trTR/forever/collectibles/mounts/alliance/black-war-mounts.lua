-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/black-war-mounts (forever/collectibles/mounts/alliance/black-war-mounts.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Black War Mounts"] = "Black War binekleri",

	-- Step 1: PvP rank 11
	["PvP rank 11"] = "PvP rütbesi 11",
	-- {spell:1299382} Rank Points · {skill:762} Riding
	["{spell:1299382} come from battlegrounds, PvP quests and the season's weekly tasks, with a weekly cap; Commander (rank 11) unlocks the Black War mounts. The Player vs. Player tab of your character pane shows your rank and what you may buy. {skill:762} one at full speed needs Journeyman {skill:762} (level 60). Polestar cannot read your rank, so this step waits for level 60 and Journeyman {skill:762}."] = "{spell:1299382} savaş alanlarından (battleground), PvP görevlerinden ve sezonun haftalık görevlerinden gelir, haftalık bir üst sınırı vardır; Commander (rütbe 11) Black War bineklerinin kilidini açar. Karakter penceresindeki Player vs. Player sekmesi rütbeni ve neler satın alabileceğini gösterir. Birini tam hızda {skill:762} ile sürmek için Journeyman {skill:762} (60. seviye) gerekir. Polestar rütbeni okuyamaz, bu yüzden bu adım 60. seviyeyi ve Journeyman {skill:762} becerisini bekler.",

	-- Step 2: Lieutenant Karter
	-- {npc:12783} Lieutenant Karter · {zone:1453} Stormwind · {object:2100} Old Town · {area:2918} Champions' Hall
	["{npc:12783} sells the mounts in {zone:1453}'s {object:2100} by the {area:2918}, beside the other honor quartermasters. The Forever client lists each at 100g. Each one also needs its kind's riding: Humans ride the steed, Night Elves the tiger, Gnomes the battlestrider, Dwarves the ram. A Skyborne, or anyone choosing another race's mount, first needs that riding from its trainer (Exalted with the race's city)."] = "{npc:12783}, binekleri {zone:1453}'in {object:2100} kısmında, {area:2918}'un yanında, diğer onur levazımcılarının yanında satar. Forever istemcisi her birini 100 altın olarak gösterir. Her biri kendi türünün binicilik becerisini de gerektirir: Human'lar steed'e, Night Elf'ler tiger'a, Gnome'lar battlestrider'a, Dwarf'lar ram'e biner. Bir Skyborne ya da başka bir ırkın bineğini seçen herkes önce o binicilik becerisini ilgili eğitmenden almalıdır (o ırkın şehriyle Exalted).",
	-- {npc:14332} Black War Steed · {spell:824} Horse Riding
	["{npc:14332}, {spell:824}, 100g"] = "{npc:14332}, {spell:824}, 100g",
	-- {spell:22723} Black War Tiger · {spell:828} Tiger Riding
	["{spell:22723}, {spell:828}, 100g"] = "{spell:22723}, {spell:828}, 100g",
	-- {item:18243} Black Battlestrider · {spell:10907} Mechanostrider Piloting
	["{item:18243}, {spell:10907}, 100g"] = "{item:18243}, {spell:10907}, 100g",
	-- {item:18244} Black War Ram · {spell:826} Ram Riding
	["{item:18244}, {spell:826}, 100g"] = "{item:18244}, {spell:826}, 100g",
}
