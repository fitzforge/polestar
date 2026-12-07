-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/swift-saber (forever/collectibles/mounts/alliance/swift-saber.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Saber"] = "Hızlı saber",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:99205} Swift as the Wind
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:99205}, as you train: it sends you to {npc:4730} for your free first swift saber. Other races train it at their own race's riding trainer. More swift sabers cost 200g each here."] = "{npc:4753} ve {npc:4730}'nin saber'ları, {faction:69}'taki {area:1658}'in binicilik alanında. 60. seviyede {npc:4753}, Night Elf'lere 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:69} ile Honored'da %10 daha ucuz). Eğitimi alırken {npc:4753}'ın {quest:99205} görevini de al: seni ücretsiz ilk hızlı saber'ını alman için {npc:4730}'ye gönderir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada ek hızlı saber'ların her biri 200 altın.",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753}, binicilik eğitmeni",

	-- Step 2: Your free swift saber
	["Your free swift saber"] = "Ücretsiz hızlı saber'ın",
	-- {npc:4730} Lelanai · {quest:99205} Swift as the Wind · {quest:99214} An Epic Ride
	["{npc:4730} takes {quest:99205} and offers {quest:99214}: talk to each armored saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward."] = "{npc:4730}, {quest:99205} görevini teslim alır ve {quest:99214} görevini verir: binicilik alanındaki her zırhlı saber ile konuş, sonra {npc:4730}'ye dön ve beğendiğini ödül olarak seç.",
	["pick your swift saber"] = "hızlı saber'ını seç",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "Diğer ırklar için {spell:828}",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "Her Alliance ırkı bu saber'ları satın alabilir, ama birine binmek için {spell:828} de gerekir; bunu {skill:762} ile birlikte yalnızca Night Elf'ler alır. {npc:4753}, {faction:69} ile Exalted olduklarında bunu diğer ırklara da öğretir (Darnassus itibar rehberi yolu gösterir). O zamana kadar bu karakter için saber satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:4730} Lelanai
	["Your first swift saber is free through the quest above. {npc:4730} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "İlk hızlı saber'ın yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:4730} satar (Forever istemcisinde her biri 200 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:18766} Reins of the Swift Frostsaber
	["{item:18766}, 200g"] = "{item:18766}, 200g",
	-- {item:18767} Reins of the Swift Mistsaber
	["{item:18767}, 200g"] = "{item:18767}, 200g",
	-- {item:18902} Reins of the Swift Stormsaber
	["{item:18902}, 200g"] = "{item:18902}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:4730} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift saber costs 200g here."] = "{npc:4753} ve {npc:4730}'nin saber'ları, {faction:69}'taki {area:1658}'in binicilik alanında. 60. seviyede {npc:4753}, Night Elf'lere 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:69} ile Honored'da %10 daha ucuz); Blizzard'a göre bununla birlikte bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada her hızlı saber 200 altın.",
}
