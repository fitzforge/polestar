-- Russian (ruRU): the guide forever/miscellaneous/zulfarrak-mallet (forever/miscellaneous/zulfarrak-mallet.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Zul'Farrak Mallet"] = "Молот Зул'Фаррака",
	-- {npc:7273} Gahz'rilla · {area:978} Zul'Farrak
	["Make the mallet used to summon {npc:7273} in {area:978}."] = "Изготовьте молот, с помощью которого призывается {npc:7273} в локации {area:978}.",

	-- Step 1: The Sacred Mallet
	-- {item:9241} Sacred Mallet
	["The {item:9241}"] = "{item:9241}",
	-- {npc:7996} Qiaga the Keeper · {area:355} Altar of Zul · {zone:1425} The Hinterlands
	["There is no quest to accept for the mallet. {npc:7996} stands at the top of the {area:355} in {zone:1425}. The level 50 elite keepers and nearby trolls make a group advisable."] = "Задания на молот брать не нужно. {npc:7996} стоит на вершине: {area:355} ({zone:1425}). Из-за элитных хранителей 50-го уровня и троллей поблизости лучше собрать группу.",

	-- Step 2: Create the Mallet of Zul'Farrak
	-- {item:9240} Mallet of Zul'Farrak
	["Create the {item:9240}"] = "Создайте: {item:9240}",
	-- {area:354} Jintha'Alor · {area:355} Altar of Zul · {item:9241} Sacred Mallet
	["{area:354} lies east of the {area:355}. The ramps and stairs lead through the terraces to the altar at the top, outside the cave. The {item:9241} turns into the finished mallet here."] = "{area:354} находится к востоку от места {area:355}. Пандусы и лестницы ведут через террасы к алтарю на вершине, снаружи пещеры. Здесь {item:9241} превращается в готовый молот.",

	-- Step 3: Summoning Gahz'rilla
	-- {npc:7273} Gahz'rilla
	["Summoning {npc:7273}"] = "Призыв: {npc:7273}",
	-- {npc:7273} Gahz'rilla · {npc:4453} Wizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles · {item:11122} Carrot on a Stick
	["One player with the mallet is enough for the group, and it can be reused on later runs. The {npc:7273} quest from {npc:4453} at the {area:2240} in {zone:1441} rewards a {item:11122}."] = "Достаточно, чтобы молот был у одного игрока группы, и его можно использовать повторно в следующих походах. Задание «{npc:7273}», которое выдает {npc:4453} ({area:2240}, {zone:1441}), дает в награду предмет {item:11122}.",
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {npc:7273} Gahz'rilla
	["Take the mallet to {area:978} in {zone:1446}. Clear the trolls around {npc:7273}'s pool, then click the gong beside the pool with the mallet in your bags to summon him."] = "Отнесите молот в {area:978} ({zone:1446}). Расчистите троллей вокруг водоема, где обитает {npc:7273}, затем, держа молот в сумках, ударьте в гонг рядом с водоемом, чтобы призвать его.",
}
