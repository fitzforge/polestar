-- Turkish (trTR): the guide forever/collectibles/mounts/horde/great-kodo (forever/collectibles/mounts/horde/great-kodo.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Great Kodo"] = "Great Kodo",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {npc:3690} Kar Stormsinger · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village · {zone:1412} Mulgore · {skill:762} Riding · {faction:81} Thunder Bluff · {quest:99202} Swift as the Wind
	["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} to Tauren for 1,000g (10% less at Honored with {faction:81}). Take {npc:3690}'s quest, {quest:99202}, as you train: it sends you to {npc:3685} for your free first great kodo. Other races train it at their own race's riding trainer. More great kodos cost 200g each here."] = "{npc:3690} ve {npc:3685}'un kodoları {zone:1412} bölgesinde, {area:222} köyündedir. 60. seviyede {npc:3690}, Tauren'lere 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:81} ile Honored seviyesindeyken %10 daha ucuz). Eğitimi alırken {npc:3690}'ın {quest:99202} görevini de al: seni ücretsiz ilk great kodonu alman için {npc:3685}'a gönderir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada ek great kodoların her biri 200 altın.",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, binicilik eğitmeni",

	-- Step 2: Your free great kodo
	["Your free great kodo"] = "Ücretsiz great kodon",
	-- {npc:3685} Harb Clawhoof · {quest:99202} Swift as the Wind · {quest:99217} An Epic Ride
	["{npc:3685} takes {quest:99202} and offers {quest:99217}: talk to each armored kodo beside him, then go back to {npc:3685} and pick the one you like as your reward."] = "{npc:3685}, {quest:99202} görevini teslim alır ve {quest:99217} görevini verir: yanındaki her zırhlı kodoyla konuş, sonra {npc:3685}'a dön ve beğendiğini ödül olarak seç.",
	["pick your great kodo"] = "great kodonu seç",

	-- Step 3: Kodo Riding for other races
	-- {spell:18995} Kodo Riding
	["{spell:18995} for other races"] = "Diğer ırklar için {spell:18995}",
	-- {spell:18995} Kodo Riding · {skill:762} Riding · {npc:3690} Kar Stormsinger · {faction:81} Thunder Bluff
	["Any Horde race can buy these kodos, but riding one also takes {spell:18995}, which only Tauren get with {skill:762}. {npc:3690} teaches it to other races once they are Exalted with {faction:81} (the Thunder Bluff Reputation guide shows the way). Until then, don't buy a kodo for this character."] = "Her Horde ırkı bu kodoları satın alabilir, ama birine binmek için ayrıca {spell:18995} gerekir ve bunu {skill:762} ile birlikte yalnızca Tauren'ler alır. {npc:3690} bunu diğer ırklara {faction:81} ile Exalted olduklarında öğretir (yolu Thunder Bluff itibar rehberi gösterir). O zamana kadar bu karakter için kodo satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:3685} Harb Clawhoof
	["Your first great kodo is free through the quest above. {npc:3685} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "İlk great kodon yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:3685} satar (Forever istemcisinde her biri 200 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:18793} Great White Kodo
	["{item:18793}, 200g"] = "{item:18793}, 200g",
	-- {item:18794} Great Brown Kodo
	["{item:18794}, 200g"] = "{item:18794}, 200g",
	-- {item:18795} Great Gray Kodo
	["{item:18795}, 200g"] = "{item:18795}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3685} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3685} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} to Tauren for 1,000g (10% less at Honored with {faction:81}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each great kodo costs 200g here."] = "{npc:3690} ve {npc:3685}'un kodoları {zone:1412} bölgesinde, {area:222} köyündedir. 60. seviyede {npc:3690}, Tauren'lere 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:81} ile Honored seviyesindeyken %10 daha ucuz); Blizzard'a göre beraberinde bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Buradaki her great kodo 200 altın.",
}
