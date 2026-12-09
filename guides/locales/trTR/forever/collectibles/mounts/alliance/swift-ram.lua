-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/swift-ram (forever/collectibles/mounts/alliance/swift-ram.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Ram"] = "Hızlı koç",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:4772} Ultham Ironhorn · {npc:1261} Veron Amberstill · {skill:762} Riding · {faction:47} Ironforge · {quest:99209} Swift as the Wind
	["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}). Take {npc:4772}'s quest, {quest:99209}, as you train: it sends you to {npc:1261} for your free first swift ram. Other races train it at their own race's riding trainer. More swift rams cost 200g each here."] = "{area:803}, {area:131}'un doğusunda, {zone:1432}'a giden yolun üzerinde; {npc:4772}, {npc:1261}'in koçlarının yanında duruyor. 60. seviyede {npc:4772}, Dwarf'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:47} ile Honored'da %10 daha ucuz). Eğitimi alırken {npc:4772}'un {quest:99209} görevini de al: seni ücretsiz ilk hızlı koçunu alman için {npc:1261}'e gönderir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada ek hızlı koçların her biri 200 altın.",
	-- {npc:4772} Ultham Ironhorn
	["{npc:4772}, riding trainer"] = "{npc:4772}, binicilik eğitmeni",

	-- Step 2: Your free swift ram
	["Your free swift ram"] = "Ücretsiz hızlı koçun",
	-- {npc:1261} Veron Amberstill · {quest:99209} Swift as the Wind · {quest:99210} An Epic Ride
	["{npc:1261} takes {quest:99209} and offers {quest:99210}: talk to each armored ram at the ranch, then go back to {npc:1261} and pick the one you like as your reward."] = "{npc:1261}, {quest:99209} görevini teslim alır ve {quest:99210} görevini verir: çiftlikteki her zırhlı koçla konuş, sonra {npc:1261}'e dön ve beğendiğini ödül olarak seç.",
	["pick your swift ram"] = "hızlı koçunu seç",

	-- Step 3: Ram Riding for other races
	-- {spell:826} Ram Riding
	["{spell:826} for other races"] = "Diğer ırklar için {spell:826}",
	-- {spell:826} Ram Riding · {skill:762} Riding · {npc:4772} Ultham Ironhorn · {faction:47} Ironforge
	["Any Alliance race can buy these rams, but riding one also takes {spell:826}, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "Her Alliance ırkı bu koçları satın alabilir, ama birine binmek için {spell:826} de gerekir; bunu {skill:762} ile birlikte yalnızca Dwarf'lar alır. {npc:4772}, {faction:47} ile Exalted olduklarında bunu diğer ırklara da öğretir (Ironforge itibar rehberi yolu gösterir). O zamana kadar bu karakter için koç satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:1261} Veron Amberstill
	["Your first swift ram is free through the quest above. {npc:1261} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "İlk hızlı koçun yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:1261} satar (Forever istemcisinde her biri 200 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:18785} Swift White Ram
	["{item:18785}, 200g"] = "{item:18785}, 200g",
	-- {item:18786} Swift Brown Ram
	["{item:18786}, 200g"] = "{item:18786}, 200g",
	-- {item:18787} Swift Gray Ram
	["{item:18787}, 200g"] = "{item:18787}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift ram costs 200g here."] = "{area:803}, {area:131}'un doğusunda, {zone:1432}'a giden yolun üzerinde; {npc:4772}, {npc:1261}'in koçlarının yanında duruyor. 60. seviyede {npc:4772}, Dwarf'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:47} ile Honored'da %10 daha ucuz); Blizzard'a göre bununla birlikte bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada her hızlı koç 200 altın.",
	-- ["{npc:1261} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:1261} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
}
