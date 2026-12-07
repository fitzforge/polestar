-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/swift-mechanostrider (forever/collectibles/mounts/alliance/swift-mechanostrider.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Mechanostrider"] = "Hızlı mechanostrider",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {area:189} Steelgrill's Depot · {area:131} Kharanos · {npc:7954} Binjy Featherwhistle · {npc:7955} Milli Featherwhistle · {skill:762} Riding · {faction:54} Gnomeregan Exiles · {quest:99207} Swift as the Wind
	["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} to Gnomes for 1,000g (10% less at Honored with {faction:54}). Take {npc:7954}'s quest, {quest:99207}, as you train: it sends you to {npc:7955} for your free first swift mechanostrider. Other races train it at their own race's riding trainer. More swift mechanostriders cost 200g each here."] = "{area:189}, {area:131}'un hemen doğusunda; {npc:7954}, {npc:7955}'ın mechanostrider'larının yanında duruyor. 60. seviyede {npc:7954}, Gnome'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:54} ile Honored'da %10 daha ucuz). Eğitimi alırken {npc:7954}'ın {quest:99207} görevini de al: seni ücretsiz ilk hızlı mechanostrider'ını alman için {npc:7955}'a gönderir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada ek hızlı mechanostrider'ların her biri 200 altın.",
	-- {npc:7954} Binjy Featherwhistle
	["{npc:7954}, riding trainer"] = "{npc:7954}, binicilik eğitmeni",

	-- Step 2: Your free swift mechanostrider
	["Your free swift mechanostrider"] = "Ücretsiz hızlı mechanostrider'ın",
	-- {npc:7955} Milli Featherwhistle · {quest:99207} Swift as the Wind · {quest:99212} An Epic Ride
	["{npc:7955} takes {quest:99207} and offers {quest:99212}: talk to each armored mechanostrider at the depot, then go back to {npc:7955} and pick the one you like as your reward."] = "{npc:7955}, {quest:99207} görevini teslim alır ve {quest:99212} görevini verir: depodaki her zırhlı mechanostrider ile konuş, sonra {npc:7955}'a dön ve beğendiğini ödül olarak seç.",
	["pick your swift mechanostrider"] = "hızlı mechanostrider'ını seç",

	-- Step 3: Mechanostrider Piloting for other races
	-- {spell:10907} Mechanostrider Piloting
	["{spell:10907} for other races"] = "Diğer ırklar için {spell:10907}",
	-- {spell:10907} Mechanostrider Piloting · {skill:762} Riding · {npc:7954} Binjy Featherwhistle · {faction:54} Gnomeregan Exiles
	["Any Alliance race can buy these mechanostriders, but riding one also takes {spell:10907}, which only Gnomes get with {skill:762}. {npc:7954} teaches it to other races once they are Exalted with {faction:54} (the Gnomeregan Exiles Reputation guide shows the way). Until then, don't buy a mechanostrider for this character."] = "Her Alliance ırkı bu mechanostrider'ları satın alabilir, ama birine binmek için {spell:10907} de gerekir; bunu {skill:762} ile birlikte yalnızca Gnome'lar alır. {npc:7954}, {faction:54} ile Exalted olduklarında bunu diğer ırklara da öğretir (Gnomeregan Exiles itibar rehberi yolu gösterir). O zamana kadar bu karakter için mechanostrider satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:7955} Milli Featherwhistle
	["Your first swift mechanostrider is free through the quest above. {npc:7955} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "İlk hızlı mechanostrider'ın yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:7955} satar (Forever istemcisinde her biri 200 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:18772} Swift Green Mechanostrider
	["{item:18772}, 200g"] = "{item:18772}, 200g",
	-- {item:18773} Swift White Mechanostrider
	["{item:18773}, 200g"] = "{item:18773}, 200g",
	-- {item:18774} Swift Yellow Mechanostrider
	["{item:18774}, 200g"] = "{item:18774}, 200g",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} to Gnomes for 1,000g (10% less at Honored with {faction:54}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift mechanostrider costs 200g here."] = "{area:189}, {area:131}'un hemen doğusunda; {npc:7954}, {npc:7955}'ın mechanostrider'larının yanında duruyor. 60. seviyede {npc:7954}, Gnome'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:54} ile Honored'da %10 daha ucuz); Blizzard'a göre bununla birlikte bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Burada her hızlı mechanostrider 200 altın.",
	-- ["{npc:7955} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7955} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
}
