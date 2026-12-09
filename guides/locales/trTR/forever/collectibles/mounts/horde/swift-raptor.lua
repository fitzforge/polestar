-- Turkish (trTR): the guide forever/collectibles/mounts/horde/swift-raptor (forever/collectibles/mounts/horde/swift-raptor.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Raptor"] = "Swift Raptor",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "Journeyman {skill:762}",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:99201} Swift as the Wind
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} to Trolls for 1,000g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:99201}, as you train: it sends you to {npc:7952} for your free first swift raptor. Other races train it at their own race's riding trainer. More swift raptors cost 200g each here."] = "{npc:7953} ve {npc:7952}'in raptor'ları {zone:1411} kıyısındaki {area:367} köyündedir. 60. seviyede {npc:7953}, Troll'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:530} ile Honored seviyesindeyken %10 daha ucuz). Eğitim alırken {npc:7953}'nin {quest:99201} görevini al: seni ücretsiz ilk swift raptor'ın için {npc:7952}'e gönderir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Buradaki diğer swift raptor'lar tanesi 200 altın.",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, binicilik eğitmeni",

	-- Step 2: Your free swift raptor
	["Your free swift raptor"] = "Ücretsiz swift raptor'ın",
	-- {npc:7952} Zjolnir · {quest:99201} Swift as the Wind · {quest:99218} An Epic Ride
	["{npc:7952} takes {quest:99201} and offers {quest:99218}: talk to each armored raptor beside him, then go back to {npc:7952} and pick the one you like as your reward."] = "{npc:7952}, {quest:99201} görevini teslim alır ve {quest:99218} görevini verir: yanındaki her zırhlı raptor ile konuş, sonra {npc:7952}'e dön ve ödül olarak beğendiğini seç.",
	["pick your swift raptor"] = "swift raptor'ını seç",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "Diğer ırklar için {spell:10861}",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "Her Horde ırkı bu raptor'ları satın alabilir, ama birine binmek için ayrıca {spell:10861} gerekir ve bunu {skill:762} ile birlikte yalnızca Troll'lar alır. {npc:7953} bunu diğer ırklara {faction:530} ile Exalted olduklarında öğretir (yolu Darkspear Trolls itibar rehberi gösterir). O zamana kadar bu karakter için raptor satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:7952} Zjolnir
	["Your first swift raptor is free through the quest above. {npc:7952} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "İlk swift raptor'ın yukarıdaki görevle ücretsiz. {npc:7952} diğer renkleri satar (Forever istemcisinde her biri 200 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:18788} Swift Blue Raptor
	["{item:18788}, 200g"] = "{item:18788}, 200g",
	-- {item:18789} Swift Olive Raptor
	["{item:18789}, 200g"] = "{item:18789}, 200g",
	-- {item:18790} Swift Orange Raptor
	["{item:18790}, 200g"] = "{item:18790}, 200g",
	-- {item:46102} Whistle of the Venomhide Ravasaur
	["{item:46102} (level 60) is in the Forever client, but its source is not known yet."] = "{item:46102} (60. seviye) Forever istemcisinde var, ama kaynağı henüz bilinmiyor.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952} diğer renkleri satar (Forever istemcisinde her biri 200 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 60 {npc:7953} teaches Journeyman {skill:762} to Trolls for 1,000g (10% less at Honored with {faction:530}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift raptor costs 200g here."] = "{npc:7953} ve {npc:7952}'in raptor'ları {zone:1411} kıyısındaki {area:367} köyündedir. 60. seviyede {npc:7953}, Troll'lara 1.000 altın karşılığında Journeyman {skill:762} öğretir ({faction:530} ile Honored seviyesindeyken %10 daha ucuz); Blizzard'a göre beraberinde bir binek de gelir. Diğer ırklar bunu kendi ırklarının binicilik eğitmeninden öğrenir. Buradaki her swift raptor 200 altın.",
}
