-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/swift-horse (forever/collectibles/mounts/alliance/swift-horse.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Horse"] = "Hızlı at",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:99206} Swift as the Wind
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} to Humans for 1,000g (10% less at Honored with {faction:72}). Take {npc:4732}'s quest, {quest:99206}, as you train: it sends you to {npc:384} for your free first swift horse. Other races train it at their own race's riding trainer. More swift horses cost 200g each here."] = "{npc:4732} ve {npc:384}'ın at ağılı, {zone:1429} bölgesinin doğusunda, {area:88}'de. 60. seviyede {npc:4732}, Human'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:72} ile Honored'da %10 daha ucuz). Eğitimi alırken {npc:4732}'ın {quest:99206} görevini de al: seni ücretsiz ilk hızlı atını alman için {npc:384}'a gönderir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada ek hızlı atların her biri 200 altın.",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, binicilik eğitmeni",

	-- Step 2: Your free swift horse
	["Your free swift horse"] = "Ücretsiz hızlı atın",
	-- {npc:384} Katie Hunter · {quest:99206} Swift as the Wind · {quest:99213} An Epic Ride
	["{npc:384} takes {quest:99206} and offers {quest:99213}: talk to each armored horse in her pen, then go back to {npc:384} and pick the one you like as your reward."] = "{npc:384}, {quest:99206} görevini teslim alır ve {quest:99213} görevini verir: ağılındaki her zırhlı atla konuş, sonra {npc:384}'a dön ve beğendiğini ödül olarak seç.",
	["pick your swift horse"] = "hızlı atını seç",

	-- Step 3: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "Diğer ırklar için {spell:824}",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "Her Alliance ırkı bu atları satın alabilir, ama birine binmek için {spell:824} de gerekir; bunu {skill:762} ile birlikte yalnızca Human'lar alır. {npc:4732}, {faction:72} ile Exalted olduklarında bunu diğer ırklara da öğretir (Stormwind itibar rehberi yolu gösterir). O zamana kadar bu karakter için at satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:384} Katie Hunter
	["Your first swift horse is free through the quest above. {npc:384} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "İlk hızlı atın yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:384} satar (Forever istemcisinde her biri 200 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:18776} Swift Palomino
	["{item:18776}, 200g"] = "{item:18776}, 200g",
	-- {item:18777} Swift Brown Steed
	["{item:18777}, 200g"] = "{item:18777}, 200g",
	-- {item:18778} Swift White Steed
	["{item:18778}, 200g"] = "{item:18778}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:384} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} to Humans for 1,000g (10% less at Honored with {faction:72}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift horse costs 200g here."] = "{npc:4732} ve {npc:384}'ın at ağılı, {zone:1429} bölgesinin doğusunda, {area:88}'de. 60. seviyede {npc:4732}, Human'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:72} ile Honored'da %10 daha ucuz); Blizzard'a göre bununla birlikte bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada her hızlı at 200 altın.",
}
