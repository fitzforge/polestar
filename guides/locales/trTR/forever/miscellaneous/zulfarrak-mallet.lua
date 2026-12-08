-- Turkish (trTR): the guide forever/miscellaneous/zulfarrak-mallet (forever/miscellaneous/zulfarrak-mallet.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Zul'Farrak Mallet"] = "Zul'Farrak Tokmağı",
	-- {npc:7273} Gahz'rilla · {area:978} Zul'Farrak
	["Make the mallet used to summon {npc:7273} in {area:978}."] = "{area:978} içinde {npc:7273} çağırmak için kullanılan tokmağı yap.",

	-- Step 1: The Sacred Mallet
	-- {item:9241} Sacred Mallet
	["The {item:9241}"] = "{item:9241}",
	-- {npc:7996} Qiaga the Keeper · {area:355} Altar of Zul · {zone:1425} The Hinterlands
	["There is no quest to accept for the mallet. {npc:7996} stands at the top of the {area:355} in {zone:1425}. The level 50 elite keepers and nearby trolls make a group advisable."] = "Tokmak için alınacak bir görev yok. {npc:7996}, {zone:1425} bölgesindeki {area:355} tepesinde duruyor. 50. seviye elit bekçiler ve yakındaki troller yüzünden grup ile gitmen tavsiye edilir.",

	-- Step 2: Create the Mallet of Zul'Farrak
	-- {item:9240} Mallet of Zul'Farrak
	["Create the {item:9240}"] = "{item:9240} yap",
	-- {area:354} Jintha'Alor · {area:355} Altar of Zul · {item:9241} Sacred Mallet
	["{area:354} lies east of the {area:355}. The ramps and stairs lead through the terraces to the altar at the top, outside the cave. The {item:9241} turns into the finished mallet here."] = "{area:354}, {area:355} doğusunda yer alır. Rampalar ve merdivenler teraslardan geçerek mağaranın dışındaki tepedeki sunağa çıkar. {item:9241} burada bitmiş tokmağa dönüşür.",

	-- Step 3: Summoning Gahz'rilla
	-- {npc:7273} Gahz'rilla
	["Summoning {npc:7273}"] = "{npc:7273} çağırma",
	-- {npc:7273} Gahz'rilla · {npc:4453} Wizzle Brassbolts · {area:2240} Mirage Raceway · {zone:1441} Thousand Needles · {item:11122} Carrot on a Stick
	["One player with the mallet is enough for the group, and it can be reused on later runs. The {npc:7273} quest from {npc:4453} at the {area:2240} in {zone:1441} rewards a {item:11122}."] = "Grupta tokmağı olan bir oyuncu yeterlidir ve tokmak sonraki girişlerde tekrar kullanılabilir. {zone:1441} bölgesindeki {area:2240} alanında {npc:4453} tarafından verilen {npc:7273} görevi ödül olarak {item:11122} verir.",
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {npc:7273} Gahz'rilla
	["Take the mallet to {area:978} in {zone:1446}. Clear the trolls around {npc:7273}'s pool, then click the gong beside the pool with the mallet in your bags to summon him."] = "Tokmağı {zone:1446} bölgesindeki {area:978} içine götür. {npc:7273} havuzunun etrafındaki trolleri temizle, ardından tokmak çantandayken havuzun yanındaki gonga tıklayarak onu çağır.",
}
