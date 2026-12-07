-- Russian (ruRU): the guide forever/collectibles/mounts/horde/raptor (forever/collectibles/mounts/horde/raptor.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Raptor"] = "Ящер",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Научитесь ездить верхом",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:97200} Learning to Ride
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:97200}, as you train: it sends you to {npc:7952} for your free first raptor. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, учитель верховой езды",

	-- Step 2: Your free raptor
	["Your free raptor"] = "",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride · {quest:96989} Your First Riding Raptor
	["{npc:7952} takes {quest:97200} and offers {quest:96989}: talk to each raptor beside him, then go back to {npc:7952} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your raptor"] = "",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Выберите окрас",
	-- {npc:7952} Zjolnir
	["Your first raptor is free through the quest above. {npc:7952} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:8588} Whistle of the Emerald Raptor
	["{item:8588}, 20g"] = "{item:8588}, 20 з",
	-- {item:8591} Whistle of the Turquoise Raptor
	["{item:8591}, 20g"] = "{item:8591}, 20 з",
	-- {item:8592} Whistle of the Violet Raptor
	["{item:8592}, 20g"] = "{item:8592}, 20 з",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952} продает ящеров других окрасов (по 20 з в клиенте Forever). Купите любой, какой хотите, или ни одного, если вам нравится полученный.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "Ящеры {npc:7953} и {npc:7952} — здесь: {area:367}, на побережье зоны {zone:1411}. На 40-м уровне {npc:7953} обучает навыку {skill:762} (100 з по данным разработчиков Blizzard), а его изучение дает транспорт. Клиент Forever позволяет ездить на них всем расам Орды.",
}
