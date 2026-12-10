-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/saber (forever/collectibles/mounts/alliance/saber.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Saber"] = "Saber",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:97074} Learning to Ride
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 40 {npc:4753} teaches {skill:762} to Night Elves for 100g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:97074}, as you train: it sends you to {npc:4730} for your free first saber. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4753} ve {npc:4730}'nin saber'ları, {faction:69}'taki {area:1658}'in binicilik alanında. 40. seviyede {npc:4753}, Night Elf'lere 100 altın karşılığında {skill:762} öğretir ({faction:69} ile Honored'da %10 daha ucuz). Eğitimi alırken {npc:4753}'ın {quest:97074} görevini de al: seni ücretsiz ilk saber'ını alman için {npc:4730}'ye gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve kendi ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753}, binicilik eğitmeni",

	-- Step 2: Your free saber
	["Your free saber"] = "Ücretsiz saber'ın",
	-- {npc:4730} Lelanai · {quest:97074} Learning to Ride · {quest:95511} Your First Feline Friend
	["{npc:4730} takes {quest:97074} and offers {quest:95511}: talk to each saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward. It's one free mount per character."] = "{npc:4730}, {quest:97074} görevini teslim alır ve {quest:95511} görevini verir: binicilik alanındaki her saber ile konuş, sonra {npc:4730}'ye dön ve beğendiğini ödül olarak seç. Karakter başına bir ücretsiz binek var.",
	["pick your saber"] = "saber'ını seç",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "Diğer ırklar için {spell:828}",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "Her Alliance ırkı bu saber'ları satın alabilir, ama birine binmek için {spell:828} de gerekir; bunu {skill:762} ile birlikte yalnızca Night Elf'ler alır. {npc:4753}, {faction:69} ile Exalted olduklarında bunu diğer ırklara da öğretir (Darnassus itibar rehberi yolu gösterir). O zamana kadar bu karakter için saber satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:4730} Lelanai
	["Your first saber is free through the quest above. {npc:4730} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk saber'ın yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:4730} satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:8629} Reins of the Striped Nightsaber
	["{item:8629}, 20g"] = "{item:8629}, 20g",
	-- {item:8631} Reins of the Striped Frostsaber
	["{item:8631}, 20g"] = "{item:8631}, 20g",
	-- {item:8632} Reins of the Spotted Frostsaber
	["{item:8632}, 20g"] = "{item:8632}, 20g",
	["new in Forever, 20g; beta players found it here"] = "Forever'da yeni, 20g; beta oyuncuları onu burada buldu",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:4730} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 40 {npc:4753} teaches {skill:762} to Night Elves for 100g (10% less at Honored with {faction:69}), and it comes with a saber. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4753} ve {npc:4730}'nin saber'ları, {faction:69}'taki {area:1658}'in binicilik alanında. 40. seviyede {npc:4753}, Night Elf'lere 100 altın karşılığında {skill:762} öğretir ({faction:69} ile Honored'da %10 daha ucuz) ve bununla birlikte bir saber da gelir. Diğer ırklar {skill:762} becerisini, kendi ilk binekleriyle birlikte, kendi ırklarının binicilik eğitmeninden öğrenir.",
}
