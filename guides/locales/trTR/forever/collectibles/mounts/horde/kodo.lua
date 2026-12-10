-- Turkish (trTR): the guide forever/collectibles/mounts/horde/kodo (forever/collectibles/mounts/horde/kodo.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Kodo"] = "Kodo",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {npc:3690} Kar Stormsinger · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village · {zone:1412} Mulgore · {skill:762} Riding · {faction:81} Thunder Bluff · {quest:97204} Learning to Ride
	["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 40 {npc:3690} teaches {skill:762} to Tauren for 100g (10% less at Honored with {faction:81}). Take {npc:3690}'s quest, {quest:97204}, as you train: it sends you to {npc:3685} for your free first kodo. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:3690} ve {npc:3685}'un kodoları {zone:1412} bölgesinde, {area:222} köyündedir. 40. seviyede {npc:3690}, Tauren'lere 100 altın karşılığında {skill:762} öğretir ({faction:81} ile Honored seviyesindeyken %10 daha ucuz). Eğitimi alırken {npc:3690}'ın {quest:97204} görevini de al: seni ücretsiz ilk kodonu alman için {npc:3685}'a gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve kendi ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, binicilik eğitmeni",

	-- Step 2: Your free kodo
	["Your free kodo"] = "Ücretsiz kodon",
	-- {npc:3685} Harb Clawhoof · {quest:97204} Learning to Ride · {quest:96982} Your First Riding Kodo
	["{npc:3685} takes {quest:97204} and offers {quest:96982}: talk to each kodo beside him, then go back to {npc:3685} and pick the one you like as your reward. It's one free mount per character."] = "{npc:3685}, {quest:97204} görevini teslim alır ve {quest:96982} görevini verir: yanındaki her kodoyla konuş, sonra {npc:3685}'a dön ve beğendiğini ödül olarak seç. Karakter başına bir ücretsiz binek var.",
	["pick your kodo"] = "kodonu seç",

	-- Step 3: Kodo Riding for other races
	-- {spell:18995} Kodo Riding
	["{spell:18995} for other races"] = "Diğer ırklar için {spell:18995}",
	-- {spell:18995} Kodo Riding · {skill:762} Riding · {npc:3690} Kar Stormsinger · {faction:81} Thunder Bluff
	["Any Horde race can buy these kodos, but riding one also takes {spell:18995}, which only Tauren get with {skill:762}. {npc:3690} teaches it to other races once they are Exalted with {faction:81} (the Thunder Bluff Reputation guide shows the way). Until then, don't buy a kodo for this character."] = "Her Horde ırkı bu kodoları satın alabilir, ama birine binmek için ayrıca {spell:18995} gerekir ve bunu {skill:762} ile birlikte yalnızca Tauren'ler alır. {npc:3690} bunu diğer ırklara {faction:81} ile Exalted olduklarında öğretir (yolu Thunder Bluff itibar rehberi gösterir). O zamana kadar bu karakter için kodo satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:3685} Harb Clawhoof
	["Your first kodo is free through the quest above. {npc:3685} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk kodon yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:3685} satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:15277} Gray Kodo
	["{item:15277}, 20g"] = "{item:15277}, 20g",
	-- {item:15290} Brown Kodo
	["{item:15290}, 20g"] = "{item:15290}, 20g",
	["new in Forever, 20g; beta players found it here"] = "Forever'da yeni, 20g; beta oyuncuları onu burada buldu",
	-- {item:277960} Lavender Kodo
	["{item:277960} is a new Forever kodo (level 40, 20g in the client) whose source is not known yet."] = "{item:277960}, kaynağı henüz bilinmeyen yeni bir Forever kodosudur (40. seviye, istemcide 20 altın).",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3685} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3685} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 40 {npc:3690} teaches {skill:762} to Tauren for 100g (10% less at Honored with {faction:81}), and it comes with a kodo. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:3690} ve {npc:3685}'un kodoları {zone:1412} bölgesinde, {area:222} köyündedir. 40. seviyede {npc:3690}, Tauren'lere 100 altın karşılığında {skill:762} öğretir ({faction:81} ile Honored seviyesindeyken %10 daha ucuz) ve beraberinde bir kodo da gelir. Diğer ırklar {skill:762} becerisini ilk binekleriyle birlikte kendi ırklarının binicilik eğitmeninden öğrenir.",
}
