-- Turkish (trTR): the guide forever/collectibles/pets/shadowgale-squirrel (forever/collectibles/pets/shadowgale-squirrel.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "{area:279}'dan gök gemisi",
	-- {zone:2521} Zephras Isle · {area:279} Dalaran · {zone:1456} Thunder Bluff
	["{zone:2521} is the Skyborne starting island; by beta reports anyone may visit. A skyboat leaves the north side of {area:279} about every five minutes (another flies from north of {zone:1456}; either faction may take either)."] = "{zone:2521}, Skyborne'un başlangıç adasıdır; beta raporlarına göre herkes ziyaret edebilir. {area:279}'ın kuzey tarafından yaklaşık her beş dakikada bir gök gemisi kalkar (bir diğeri {zone:1456}'ın kuzeyinden uçar; iki taraf da ikisine de binebilir).",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "{zone:2521}'a gök gemisi",

	-- Step 2: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "{zone:1456}'tan gök gemisi",
	-- {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["{zone:2521} is the Skyborne starting island; by beta reports anyone may visit. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes (another flies from {area:279}; either faction may take either)."] = "{zone:2521}, Skyborne'un başlangıç adasıdır; beta raporlarına göre herkes ziyaret edebilir. {zone:1456}'ın kuzeyinde, {area:17045} platosunun güneyindeki kayalıklardan yaklaşık her beş dakikada bir gök gemisi kalkar (bir diğeri {area:279}'dan uçar; iki taraf da ikisine de binebilir).",

	-- Step 3: Revered with the Nightclaw Druids
	-- {faction:2758} Nightclaw Druids
	["Revered with the {faction:2758}"] = "{faction:2758} ile Revered",
	-- {npc:254151} Vayn Moongaze · {area:16631} Shadowgale Forest · {npc:257944} Elegael Thornpaw · {faction:2758} Nightclaw Druids
	-- plural, as words: Al'Aketh Cultist's Ears = {item:258771} Al'Aketh Cultist's Ear · Nightclaw Druids = {npc:254152} Nightclaw Druid
	["{npc:254151}, the druids' quartermaster, waits inside their den in the {area:16631}, the cave just north-east of {npc:257944}'s camp. He sells the squirrel (50s) once you are Revered with the {faction:2758}. Get there young: the Shadowgale storyline and {npc:254151}'s first ear quest take you to Friendly, and his repeatable pays 1000 for five Al'Aketh Cultist's Ears up to level 18 but, by Classic's rules, only 200 from level 22. From Friendly to Revered that is about 80 ears at level 18 and about 400 at 22 or above. The Nightclaw Druids Reputation guide walks you through it."] = "Druid'lerin levazımcısı {npc:254151}, {area:16631} içindeki inlerinde, {npc:257944}'nun kampının hemen kuzeydoğusundaki mağarada bekler. {faction:2758} ile Revered olduğunda sincabı satar (50 gümüş). Oraya düşük seviyedeyken git: Shadowgale hikâye görevleri ve {npc:254151}'in ilk kulak görevi seni Friendly'ye taşır; tekrarlanabilir görevi 18. seviyeye kadar beş Al'Aketh Cultist's Ear için 1000 itibar verir, ama Classic kurallarına göre 22. seviyeden itibaren yalnızca 200. Friendly'den Revered'a bu, 18. seviyede yaklaşık 80 kulak, 22 ve üzerinde yaklaşık 400 kulak eder. Nightclaw Druids Reputation rehberi sana adım adım yol gösterir.",
	["50s"] = "50 gümüş",
}
