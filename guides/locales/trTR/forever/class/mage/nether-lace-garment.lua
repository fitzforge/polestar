-- Turkish (trTR): the guide forever/class/mage/nether-lace-garment (forever/class/mage/nether-lace-garment.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["A robe or a tunic for Horde mages in their late 20s."] = "20'li seviyelerinin sonlarındaki Horde Mage'leri için bir cüppe ya da tunik.",

	-- Step 1: Anastasia Hartwell
	-- {npc:4568} Anastasia Hartwell · {zone:1458} Undercity · {object:36082} Magic Quarter · {spell:3563} Teleport: Undercity · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades
	["{npc:4568} stands in the {zone:1458}'s {object:36082}. Orcs and Trolls use {spell:3563} or take the zeppelin from {zone:1454} to {zone:1420} for her."] = "{npc:4568}, {zone:1458}'nin {object:36082} bölümünde durur. Orc'lar ve Troll'lar ona ulaşmak için {spell:3563} kullanır ya da {zone:1454}'dan {zone:1420}'e zeplinle gider.",

	-- Step 2: Deino
	-- {zone:1454} Orgrimmar · {spell:3567} Teleport: Orgrimmar · {object:173161} Darkbriar Lodge · {npc:5885} Deino · {object:172961} Valley of Spirits · {item:7269} Deino's Flask
	["Take the zeppelin to {zone:1454} (or use {spell:3567}, which lands you on the upper floor of {object:173161}). {npc:5885} stands with the mage trainers on the lower floor of {object:173161} in the {object:172961}. She hands you {item:7269}."] = "Zeplinle {zone:1454}'a git (ya da seni {object:173161}'un üst katına indiren {spell:3567} büyüsünü kullan). {npc:5885}, {object:172961}'teki {object:173161}'un alt katında Mage eğitmenleriyle birlikte durur. Sana {item:7269} verir.",

	-- Step 3: The Xavian Waterfall
	-- {object:174797} Xavian Waterfall
	["The {object:174797}"] = "{object:174797}",
	-- {area:431} Splintertree Post · {area:429} Xavian
	["Fly to {area:431} and swim north up the river past the big lake to its far northern end, where the zone text reads {area:429}; satyrs hold the ruins around it and a few river beasts are in the way. Swim right in under the highest waterfall until you touch the rock wall, then use the flask (you can stay in the water). The waterfalls on the western Falfarren fork do not work."] = "{area:431}'a uç ve nehirden kuzeye, büyük gölü geçip en kuzey ucuna kadar yüz; orada bölge yazısında {area:429} görünür. Çevredeki harabeleri satyr'lar tutar ve yolda birkaç nehir hayvanı vardır. En yüksek şelalenin tam altına, kaya duvara dokunana kadar yüz, sonra şişeyi kullan (suda kalabilirsin). Batıdaki Falfarren kolundaki şelaleler işe yaramaz.",
	-- {item:7269} Deino's Flask
	["{item:7269}, under the falls"] = "{item:7269}, şelalenin altında",

	-- Step 4: Back to Deino
	-- {npc:5885} Deino
	["Back to {npc:5885}"] = "{npc:5885}'ya dön",

	-- Step 5: The Laughing Sisters
	-- {quest:1945} Laughing Sisters
	["The {quest:1945}"] = "{quest:1945}",
	-- {quest:1945} Laughing Sisters · {area:426} Raynewood Retreat · {zone:1440} Ashenvale
	["The {quest:1945}, dryads of level 24-25, roam around the {area:426} in central {zone:1440}; every one drops a hair and they come back after 5 minutes. They often resist fire (and some frost and shadow): arcane spells land best. Each runs for help at low health. Keep clear of the guards by the white tower of the retreat, who hit hard."] = "24-25. seviye driyadlar olan {quest:1945}, {zone:1440}'in ortasındaki {area:426} çevresinde dolaşır; her biri bir saç teli düşürür ve 5 dakika sonra geri gelirler. Çoğu zaman ateşe (bazıları buza ve gölgeye de) direnirler: en iyi arcane büyüleri işler. Her biri canı azalınca yardım çağırmak için kaçar. Retreat'in beyaz kulesinin yanındaki muhafızlardan uzak dur, sert vururlar.",

	-- Step 6: Kil'hala
	-- {npc:3484} Kil'hala
	["{npc:3484}, a troll tailor, works at the Crossroads. The robe gives intellect, stamina and spirit; the tunic more intellect and stamina but no spirit."] = "Troll bir terzi olan {npc:3484}, Crossroads'da çalışır. Cüppe Intellect, Stamina ve Spirit verir; tunik daha fazla Intellect ve Stamina verir ama Spirit vermez.",
}
