-- Turkish (trTR): the guide forever/collectibles/mounts/horde/skeletal-warhorse (forever/collectibles/mounts/horde/skeletal-warhorse.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Skeletal Warhorse"] = "Skeletal Warhorse",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {npc:4773} Velma Warnam · {npc:4731} Zachariah Post · {area:159} Brill · {zone:1420} Tirisfal Glades · {skill:762} Riding · {faction:68} Undercity
	["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 60 {npc:4773} teaches Journeyman {skill:762} to Undead for 1,000g (10% less at Honored with {faction:68}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each skeletal warhorse costs 200g here."] = "{npc:4773} ve {npc:4731}'un ahırı {zone:1420} bölgesinde, {area:159}'dedir. 60. seviyede {npc:4773}, Undead'lere 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:68} ile Honored seviyesindeyken %10 daha ucuz); Blizzard'a göre beraberinde bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Buradaki her iskelet savaş atı 200 altın.",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, binicilik eğitmeni",

	-- Step 2: Undead Horsemanship for other races
	-- {spell:10906} Undead Horsemanship
	["{spell:10906} for other races"] = "Diğer ırklar için {spell:10906}",
	-- {spell:10906} Undead Horsemanship · {skill:762} Riding · {npc:4773} Velma Warnam · {faction:68} Undercity
	["Any Horde race can buy these skeletal horses, but riding one also takes {spell:10906}, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "Her Horde ırkı bu iskelet atları satın alabilir, ama birine binmek için ayrıca {spell:10906} gerekir ve bunu {skill:762} ile birlikte yalnızca Undead'ler alır. {npc:4773} bunu diğer ırklara {faction:68} ile Exalted olduklarında öğretir (yolu Undercity itibar rehberi gösterir). O zamana kadar bu karakter için iskelet at satın alma.",

	-- Step 3: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:4731} Zachariah Post
	["{npc:4731} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4731} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- {item:13334} Green Skeletal Warhorse
	["{item:13334}, 200g"] = "{item:13334}, 200g",
	-- {item:18791} Purple Skeletal Warhorse
	["{item:18791}, 200g"] = "{item:18791}, 200g",
	-- {npc:265653} Ochre Skeletal Warhorse
	-- plural, as words: Purple Skeletal Horses = {item:265840} Purple Skeletal Horse
	["The new Forever Green, Dark and Purple Skeletal Horses and the {npc:265653} (level 60) have no known source yet."] = "Forever'ın yeni Green, Dark ve Purple Skeletal Horses ile {npc:265653} (60. seviye) için henüz bilinen bir kaynak yok.",
}
