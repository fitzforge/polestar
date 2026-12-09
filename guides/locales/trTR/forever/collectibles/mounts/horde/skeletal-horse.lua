-- Turkish (trTR): the guide forever/collectibles/mounts/horde/skeletal-horse (forever/collectibles/mounts/horde/skeletal-horse.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {npc:4773} Velma Warnam · {npc:4731} Zachariah Post · {area:159} Brill · {zone:1420} Tirisfal Glades · {skill:762} Riding · {faction:68} Undercity · {quest:97203} Learning to Ride
	["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} to Undead for 100g (10% less at Honored with {faction:68}). Take {npc:4773}'s quest, {quest:97203}, as you train: it sends you to {npc:4731} for your free first skeletal horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4773} ve {npc:4731}'un ahırı {zone:1420} bölgesinde, {area:159}'dedir. 40. seviyede {npc:4773}, Undead'lere 100 altın karşılığında {skill:762} öğretir ({faction:68} ile Honored seviyesindeyken %10 daha ucuz). Eğitimi alırken {npc:4773}'ın {quest:97203} görevini de al: seni ücretsiz ilk iskelet atını alman için {npc:4731}'a gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve kendi ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, binicilik eğitmeni",

	-- Step 2: Your free skeletal horse
	["Your free skeletal horse"] = "Ücretsiz iskelet atın",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731} takes {quest:97203} and offers {quest:96997}: talk to each skeletal horse at the stable, then go back to {npc:4731} and pick the one you like as your reward. It's one free mount per character."] = "{npc:4731}, {quest:97203} görevini teslim alır ve {quest:96997} görevini verir: ahırdaki her iskelet atla konuş, sonra {npc:4731}'a dön ve beğendiğini ödül olarak seç. Karakter başına bir ücretsiz binek var.",
	["pick your skeletal horse"] = "iskelet atını seç",

	-- Step 3: Undead Horsemanship for other races
	-- {spell:10906} Undead Horsemanship
	["{spell:10906} for other races"] = "Diğer ırklar için {spell:10906}",
	-- {spell:10906} Undead Horsemanship · {skill:762} Riding · {npc:4773} Velma Warnam · {faction:68} Undercity
	["Any Horde race can buy these skeletal horses, but riding one also takes {spell:10906}, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "Her Horde ırkı bu iskelet atları satın alabilir, ama birine binmek için ayrıca {spell:10906} gerekir ve bunu {skill:762} ile birlikte yalnızca Undead'ler alır. {npc:4773} bunu diğer ırklara {faction:68} ile Exalted olduklarında öğretir (yolu Undercity itibar rehberi gösterir). O zamana kadar bu karakter için iskelet at satın alma.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:4731} Zachariah Post
	["Your first skeletal horse is free through the quest above. {npc:4731} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk iskelet atın yukarıdaki görev sayesinde ücretsiz. Diğer renkleri {npc:4731} satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:13331} Red Skeletal Horse
	["{item:13331}, 20g"] = "{item:13331}, 20g",
	-- {item:13332} Blue Skeletal Horse
	["{item:13332}, 20g"] = "{item:13332}, 20g",
	-- {item:13333} Brown Skeletal Horse
	["{item:13333}, 20g"] = "{item:13333}, 20g",
	["new in Forever, 20g; beta players found it here"] = "Forever'da yeni, 20g; beta oyuncuları onu burada buldu",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:4731} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4731} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini al ya da sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 40 {npc:4773} teaches {skill:762} to Undead for 100g (10% less at Honored with {faction:68}), and it comes with a skeletal horse. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4773} ve {npc:4731}'un ahırı {zone:1420} bölgesinde, {area:159}'dedir. 40. seviyede {npc:4773}, Undead'lere 100 altın karşılığında {skill:762} öğretir ({faction:68} ile Honored seviyesindeyken %10 daha ucuz) ve beraberinde bir iskelet at da gelir. Diğer ırklar {skill:762} becerisini ilk binekleriyle birlikte kendi ırklarının binicilik eğitmeninden öğrenir.",
}
