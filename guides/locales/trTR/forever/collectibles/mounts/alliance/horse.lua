-- Turkish (trTR): the guide forever/collectibles/mounts/alliance/horse (forever/collectibles/mounts/alliance/horse.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Horse"] = "At",

	-- Step 1: Learn to ride
	["Learn to ride"] = "Binmeyi öğren",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:97170} Learning to Ride
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}). Take his quest, {quest:97170}, as you train: it sends you to {npc:384} for your free first horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4732} ve {npc:384}'ın at ağılı, {zone:1429} bölgesinin doğusunda, {area:88}'de. 40. seviyede {npc:4732}, Human'lara 100 altın karşılığında {skill:762} öğretir ({faction:72} ile Honored'da %10 daha ucuz). Eğitimi alırken onun {quest:97170} görevini de al: seni ücretsiz ilk atını alman için {npc:384}'a gönderir. Diğer ırklar {skill:762} becerisini kendi ırklarının binicilik eğitmeninden öğrenir ve kendi ücretsiz ilk bineklerini de oradan alır.",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, binicilik eğitmeni",

	-- Step 2: Learning to Ride to Katie Hunter
	-- {quest:97170} Learning to Ride · {npc:384} Katie Hunter
	["{quest:97170} to {npc:384}"] = "{quest:97170} görevini {npc:384}'a götür",
	-- {npc:384} Katie Hunter · {quest:97170} Learning to Ride
	["{npc:384}, at the horse pen, takes {quest:97170} and then gives you your first horse for free through her quest."] = "At ağılındaki {npc:384}, {quest:97170} görevini teslim alır ve ardından kendi görevi aracılığıyla ilk atını sana ücretsiz verir.",

	-- Step 3: Your free horse
	["Your free horse"] = "Ücretsiz atın",
	-- {npc:384} Katie Hunter · {quest:97045} Your First Horse · {npc:268313} Black Stallion · {npc:1460} Unger Statforth · {area:150} Menethil Harbor
	["{npc:384}'s {quest:97045}: talk to each of the three horses in her pen, then go back to her and pick the one you like as your reward. It's one free mount per character. Want the {npc:268313}? It isn't one of hers: skip this step and take {npc:1460}'s {quest:97045} in {area:150} instead (the next-but-one step)."] = "{npc:384}'ın {quest:97045} görevi: ağılındaki üç atın her biriyle konuş, sonra ona dön ve beğendiğini ödül olarak seç. Karakter başına bir ücretsiz binek var. {npc:268313} mı istiyorsun? O, onun atlarından biri değil: bu adımı atla ve bunun yerine {area:150}'da {npc:1460}'un {quest:97045} görevini al (bir sonrakinden sonraki adım).",
	["pick your horse"] = "atını seç",

	-- Step 4: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "Diğer ırklar için {spell:824}",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "Her Alliance ırkı bu atları satın alabilir, ama birine binmek için {spell:824} de gerekir; bunu {skill:762} ile birlikte yalnızca Human'lar alır. {npc:4732}, {faction:72} ile Exalted olduklarında bunu diğer ırklara da öğretir (Stormwind itibar rehberi yolu gösterir). O zamana kadar bu karakter için at satın alma.",

	-- Step 5: Pick a colour
	["Pick a colour"] = "Bir renk seç",
	-- {npc:384} Katie Hunter
	["Your first horse is free through {npc:384}'s quest. She sells the other colours (20g each in the Forever client): buy any you want, or none."] = "İlk atın {npc:384}'ın görevi sayesinde ücretsiz. Diğer renkleri o satar (Forever istemcisinde her biri 20 altın): istediklerini al ya da hiçbirini alma.",
	-- {item:2414} Pinto Bridle
	["{item:2414}, 20g"] = "{item:2414}, 20g",
	-- {item:5655} Chestnut Mare Bridle
	["{item:5655}, 20g"] = "{item:5655}, 20g",
	-- {item:5656} Brown Horse Bridle
	["{item:5656}, 20g"] = "{item:5656}, 20g",

	-- Step 6: Your free Black Stallion
	-- {npc:268313} Black Stallion
	["Your free {npc:268313}"] = "Ücretsiz {npc:268313}",
	-- {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands · {quest:97171} Your First Horse · {npc:268313} Black Stallion · {npc:384} Katie Hunter
	["{npc:1460}, at the stables of {area:150} in the {zone:1437}, gives his own {quest:97171}, with the {npc:268313} among the choices: talk to each of his horses, then go back to him and pick it. It's the same one free mount per character, so only if you skipped {npc:384}'s."] = "{zone:1437} bölgesinde, {area:150}'ın ahırlarındaki {npc:1460}, seçenekleri arasında {npc:268313} da bulunan kendi {quest:97171} görevini verir: atlarının her biriyle konuş, sonra ona dön ve onu seç. Bu da karakter başına aynı tek ücretsiz binek, yani yalnızca {npc:384}'ınkini atladıysan.",
	-- {npc:268313} Black Stallion
	["pick the {npc:268313}"] = "{npc:268313}'ı seç",

	-- Step 7: Black Stallion in Menethil Harbor
	-- {npc:268313} Black Stallion · {area:150} Menethil Harbor
	-- was: ["{npc:5404} in {area:150}"] = "{area:150}'daki {npc:5404}"
	["{npc:268313} in {area:150}"] = "{area:150}'daki {npc:268313}",
	-- {npc:268313} Black Stallion · {npc:384} Katie Hunter · {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands
	-- was: ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "{npc:5404}, {npc:384}'da yok: onu {zone:1437} bölgesinde, {area:150}'ın ahırlarında {npc:1460} satar (Forever istemcisinde 20 altın). O rengi istemiyorsan bunu atla."
	["The {npc:268313} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "{npc:268313}, {npc:384}'da yok: onu {zone:1437} bölgesinde, {area:150}'ın ahırlarında {npc:1460} satar (Forever istemcisinde 20 altın). O rengi istemiyorsan bunu atla.",
	-- {item:2411} Black Stallion Bridle · {npc:1460} Unger Statforth
	["{item:2411}, 20g, {npc:1460}"] = "{item:2411}, 20g, {npc:1460}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "{npc:5404}, {npc:384}'da yok: onu {zone:1437} bölgesinde, {area:150}'ın ahırlarında {npc:1460} satar (Forever istemcisinde 20 altın). O rengi istemiyorsan bunu atla.",
	-- ["{npc:384} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384} diğer renkleri satar (Forever istemcisinde her biri 20 altın). İstediklerini satın al; sana verilen binek hoşuna gidiyorsa hiçbirini alma.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}), and it comes with a horse. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4732} ve {npc:384}'ın at ağılı, {zone:1429} bölgesinin doğusunda, {area:88}'de. 40. seviyede {npc:4732}, Human'lara 100 altın karşılığında {skill:762} öğretir ({faction:72} ile Honored'da %10 daha ucuz) ve bununla birlikte bir at da gelir. Diğer ırklar {skill:762} becerisini, kendi ilk binekleriyle birlikte, kendi ırklarının binicilik eğitmeninden öğrenir.",
	-- ["{npc:5404} in {area:150}"] = "{area:150}'daki {npc:5404}",
}
