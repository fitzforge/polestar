-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/ram (forever/collectibles/mounts/alliance/ram.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Ram"] = "Koç",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:4772} Ultham Ironhorn · {npc:1261} Veron Amberstill · {skill:762} Riding · {faction:47} Ironforge · {quest:97018} Learning to Ride
	["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 40 {npc:4772} teaches {skill:762} to Dwarves for 100g (10% less at Honored with {faction:47}). Take {npc:4772}'s quest, {quest:97018}, as you train: it sends you to {npc:1261} for your free first ram. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{area:803}, {area:131}'un doğusunda, {zone:1432}'a giden yolun üzerinde; {npc:4772}, {npc:1261}'in koçlarının yanında duruyor. 40. seviyede {npc:4772}, Dwarf'lara 100 altın karşılığında {skill:762} öğretir ({faction:47} ile Honored'da %10 daha ucuz). Eğitimi alırken {npc:4772}'un {quest:97018} görevini de al: seni ücretsiz ilk koçunu alman için {npc:1261}'e gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve kendi ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:4772} Ultham Ironhorn
	["{npc:4772}, riding trainer"] = "{npc:4772}, binicilik eğitmeni",

	-- Step 2: Your free ram
	["Your free ram"] = "Ücretsiz koçun",
	-- {npc:1261} Veron Amberstill · {quest:97018} Learning to Ride · {quest:97017} Your First Riding Ram
	["{npc:1261} takes {quest:97018} and offers {quest:97017}: talk to each ram at the ranch, then go back to {npc:1261} and pick the one you like as your reward. It's one free mount per character."] = "{npc:1261}, {quest:97018} görevini teslim alır ve {quest:97017} görevini verir: çiftlikteki her koçla konuş, sonra {npc:1261}'e dön ve beğendiğini ödül olarak seç. Karakter başına bir ücretsiz binek var.",
	["pick your ram"] = "koçunu seç",

	-- Step 3: Ram Riding for other races
	-- {spell:826} Ram Riding
	["{spell:826} for other races"] = "Diğer ırklar için {spell:826}",
	-- {spell:826} Ram Riding · {skill:762} Riding · {npc:4772} Ultham Ironhorn · {faction:47} Ironforge
	["Any Alliance race can buy these rams, but riding one also takes {spell:826}, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "Her Alliance ırkı bu koçları satın alabilir, ama birine binmek için {spell:826} de gerekir; bunu {skill:762} ile birlikte yalnızca Dwarf'lar alır. {npc:4772}, {faction:47} ile Exalted olduklarında bunu diğer ırklara da öğretir (Ironforge itibar rehberi yolu gösterir). O zamana kadar bu karakter için koç satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:1261} Veron Amberstill
	["Your first ram is free through the quest above. {npc:1261} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk koçun yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:1261} satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:5864} Gray Ram
	["{item:5864}, 20g"] = "{item:5864}, 20g",
	-- {item:5872} Brown Ram
	["{item:5872}, 20g"] = "{item:5872}, 20g",
	-- {item:5873} White Ram
	["{item:5873}, 20g"] = "{item:5873}, 20g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 40 {npc:4772} teaches {skill:762} to Dwarves for 100g (10% less at Honored with {faction:47}), and it comes with a ram. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{area:803}, {area:131}'un doğusunda, {zone:1432}'a giden yolun üzerinde; {npc:4772}, {npc:1261}'in koçlarının yanında duruyor. 40. seviyede {npc:4772}, Dwarf'lara 100 altın karşılığında {skill:762} öğretir ({faction:47} ile Honored'da %10 daha ucuz) ve bununla birlikte bir koç da gelir. Diğer ırklar {skill:762} becerisini, kendi ilk binekleriyle birlikte, kendi ırklarının binicilik eğitmeninden öğrenir.",
	-- ["{npc:1261} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:1261} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
}
