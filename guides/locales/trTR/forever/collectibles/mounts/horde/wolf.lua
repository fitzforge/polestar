-- Turkish (trTR): the guide forever/collectibles/mounts/horde/wolf (forever/collectibles/mounts/horde/wolf.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Wolf"] = "Wolf",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:97194} Learning to Ride
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} to Orcs for 100g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:97194}, as you train: it sends you to {npc:3362} for your free first wolf. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4752} ve {npc:3362}'ın kurt barınağı {faction:76}'ın {object:172958} kesimindedir. 40. seviyede {npc:4752}, Orc'lara 100 altın karşılığında {skill:762} öğretir ({faction:76} ile Honored seviyesindeyken %10 daha ucuz). Eğitim alırken {npc:4752}'ın {quest:97194} görevini al: seni ücretsiz ilk kurdun için {npc:3362}'a gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, binicilik eğitmeni",

	-- Step 2: Your free wolf
	["Your free wolf"] = "Ücretsiz kurdun",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride · {quest:96994} Your First Riding Wolf
	["{npc:3362} takes {quest:97194} and offers {quest:96994}: talk to each wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward. It's one free mount per character."] = "{npc:3362}, {quest:97194} görevini teslim alır ve {quest:96994} görevini verir: barınaktaki her kurt ile konuş, sonra {npc:3362}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ücretsiz binek.",
	["pick your wolf"] = "kurdunu seç",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "Diğer ırklar için {spell:825}",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "Her Horde ırkı bu kurtları satın alabilir, ama birine binmek için ayrıca {spell:825} gerekir ve bunu {skill:762} ile birlikte yalnızca Orc'lar alır. {npc:4752} bunu diğer ırklara {faction:76} ile Exalted olduklarında öğretir (yolu Orgrimmar itibar rehberi gösterir). O zamana kadar bu karakter için kurt satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first wolf is free through the quest above. {npc:3362} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk kurdun yukarıdaki görevle ücretsiz. {npc:3362} diğer renkleri satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:1132} Horn of the Timber Wolf
	["{item:1132}, 20g"] = "{item:1132}, 20g",
	-- {item:5665} Horn of the Dire Wolf
	["{item:5665}, 20g"] = "{item:5665}, 20g",
	-- {item:5668} Horn of the Brown Wolf
	["{item:5668}, 20g"] = "{item:5668}, 20g",
	-- {item:1041} Horn of the Black Wolf
	["{item:1041} is in the client (20g) but our data has no vendor selling it."] = "{item:1041} istemcide var (20 altın), ama verilerimizde onu satan bir satıcı yok.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} to Orcs for 100g (10% less at Honored with {faction:76}), and it comes with a wolf. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4752} ve {npc:3362}'ın kurt barınağı {faction:76}'ın {object:172958} kesimindedir. 40. seviyede {npc:4752}, Orc'lara 100 altın karşılığında {skill:762} öğretir ({faction:76} ile Honored seviyesindeyken %10 daha ucuz) ve beraberinde bir kurt da gelir. Diğer ırklar {skill:762} becerisini ilk binekleriyle birlikte kendi ırklarının binicilik eğitmeninden öğrenir.",
}
