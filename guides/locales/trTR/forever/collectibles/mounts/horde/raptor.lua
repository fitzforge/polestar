-- Turkish (trTR): the guide forever/collectibles/mounts/horde/raptor (forever/collectibles/mounts/horde/raptor.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Raptor"] = "Raptor",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:97200} Learning to Ride
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:97200}, as you train: it sends you to {npc:7952} for your free first raptor. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:7953} ve {npc:7952}'in raptor'ları {zone:1411} kıyısındaki {area:367} köyündedir. 40. seviyede {npc:7953}, Troll'lara 100 altın karşılığında {skill:762} öğretir ({faction:530} ile Honored seviyesindeyken %10 daha ucuz). Eğitimi alırken {npc:7953}'nin {quest:97200} görevini de al: seni ücretsiz ilk raptor'unu alman için {npc:7952}'e gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve kendi ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, binicilik eğitmeni",

	-- Step 2: Your free raptor
	["Your free raptor"] = "Ücretsiz raptor'un",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride · {quest:96989} Your First Riding Raptor
	["{npc:7952} takes {quest:97200} and offers {quest:96989}: talk to each raptor beside him, then go back to {npc:7952} and pick the one you like as your reward. It's one free mount per character."] = "{npc:7952}, {quest:97200} görevini teslim alır ve {quest:96989} görevini verir: yanındaki her raptor ile konuş, sonra {npc:7952}'e dön ve beğendiğini ödül olarak seç. Karakter başına bir ücretsiz binek var.",
	["pick your raptor"] = "raptor'unu seç",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "Diğer ırklar için {spell:10861}",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "Her Horde ırkı bu raptor'ları satın alabilir, ama birine binmek için ayrıca {spell:10861} gerekir ve bunu {skill:762} ile birlikte yalnızca Troll'lar alır. {npc:7953} bunu diğer ırklara {faction:530} ile Exalted olduklarında öğretir (yolu Darkspear Trolls itibar rehberi gösterir). O zamana kadar bu karakter için raptor satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:7952} Zjolnir
	["Your first raptor is free through the quest above. {npc:7952} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk raptor'un yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:7952} satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:8588} Whistle of the Emerald Raptor
	["{item:8588}, 20g"] = "{item:8588}, 20g",
	-- {item:8591} Whistle of the Turquoise Raptor
	["{item:8591}, 20g"] = "{item:8591}, 20g",
	-- {item:8592} Whistle of the Violet Raptor
	["{item:8592}, 20g"] = "{item:8592}, 20g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}), and it comes with a raptor. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:7953} ve {npc:7952}'in raptor'ları {zone:1411} kıyısındaki {area:367} köyündedir. 40. seviyede {npc:7953}, Troll'lara 100 altın karşılığında {skill:762} öğretir ({faction:530} ile Honored seviyesindeyken %10 daha ucuz) ve beraberinde bir raptor da gelir. Diğer ırklar {skill:762} becerisini ilk binekleriyle birlikte kendi ırklarının binicilik eğitmeninden öğrenir.",
}
