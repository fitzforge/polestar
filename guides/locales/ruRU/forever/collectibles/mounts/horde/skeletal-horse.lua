-- Russian (ruRU): the guide forever/collectibles/mounts/horde/skeletal-horse (forever/collectibles/mounts/horde/skeletal-horse.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn to ride
	["Learn to ride"] = "Научитесь ездить верхом",
	-- {npc:4773} Velma Warnam · {npc:4731} Zachariah Post · {area:159} Brill · {zone:1420} Tirisfal Glades · {skill:762} Riding · {faction:68} Undercity · {quest:97203} Learning to Ride
	["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} to Undead for 100g (10% less at Honored with {faction:68}). Take {npc:4773}'s quest, {quest:97203}, as you train: it sends you to {npc:4731} for your free first skeletal horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, учитель верховой езды",

	-- Step 2: Your free skeletal horse
	["Your free skeletal horse"] = "",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731} takes {quest:97203} and offers {quest:96997}: talk to each skeletal horse at the stable, then go back to {npc:4731} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your skeletal horse"] = "",

	-- Step 3: Undead Horsemanship for other races
	-- {spell:10906} Undead Horsemanship
	["{spell:10906} for other races"] = "",
	-- {spell:10906} Undead Horsemanship · {skill:762} Riding · {npc:4773} Velma Warnam · {faction:68} Undercity
	["Any Horde race can buy these skeletal horses, but riding one also takes {spell:10906}, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите масть",
	-- {npc:4731} Zachariah Post
	["Your first skeletal horse is free through the quest above. {npc:4731} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:13331} Red Skeletal Horse
	["{item:13331}, 20g"] = "{item:13331}, 20 з",
	-- {item:13332} Blue Skeletal Horse
	["{item:13332}, 20g"] = "{item:13332}, 20 з",
	-- {item:13333} Brown Skeletal Horse
	["{item:13333}, 20g"] = "{item:13333}, 20 з",
	["new in Forever, 20g; beta players found it here"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:267354} is a new Forever horse (level 40) whose source is not known yet."] = "{npc:267354} — новый конь Forever (уровень 40), источник которого пока неизвестен.",
	-- ["{npc:4731} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4731} продает коней других мастей (по 20 з в клиенте Forever). Купите любой, какой хотите, или ни одного, если вам нравится полученный.",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "Конюшня {npc:4773} и {npc:4731} — здесь: {area:159}, {zone:1420}. На 40-м уровне {npc:4773} обучает навыку {skill:762} (100 з по данным разработчиков Blizzard), а его изучение дает транспорт. Клиент Forever позволяет ездить на них всем расам Орды.",
}
