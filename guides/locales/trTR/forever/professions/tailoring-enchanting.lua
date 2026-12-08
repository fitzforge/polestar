-- Turkish (trTR): the guide forever/professions/tailoring-enchanting (forever/professions/tailoring-enchanting.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Tailoring
	-- {skill:197} Tailoring
	["Learn {skill:197}"] = "{skill:197} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Learn Enchanting
	-- {skill:333} Enchanting
	["Learn {skill:333}"] = "{skill:333} öğren",

	-- Step 3: Buy 28 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 28 {item:2320}"] = "28 {item:2320} satın al",
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["For 28 Linen Belts."] = "28 Linen Belt için.",

	-- Step 4: Get 60 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 60 {item:2589}"] = "60 {item:2589} edin",
	["For 30 Bolts of Linen Cloth."] = "30 Bolt of Linen Cloth için.",

	-- Step 5: Craft 30 Bolts of Linen Cloth · keep them for the belts
	["Craft 30 Bolts of Linen Cloth · keep them for the belts"] = "30 Bolt of Linen Cloth üret · bunları kemerler için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 30."] = "Bunlar {skill:197} becerini yaklaşık 30'a çıkarır.",

	-- Step 7: Get 56 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 56 {item:2589}"] = "",
	["For 28 Bolts of Linen Cloth, if yours are gone."] = "",

	-- Step 8: Craft 28 Bolts of Linen Cloth
	["Craft 28 Bolts of Linen Cloth"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 9: Learn Linen Belt
	-- {spell:8776} Linen Belt
	["Learn {spell:8776}"] = "{spell:8776} öğren",

	-- Step 10: Craft 28 Linen Belts until 55
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["Craft 28 Linen Belts until 55"] = "55'e kadar 28 Linen Belt üret",

	-- Step 11: Buy 1 Copper Rod
	-- {item:6217} Copper Rod
	["Buy 1 {item:6217}"] = "1 {item:6217} satın al",
	-- {item:6218} Runed Copper Rod
	["For 1 {item:6218}."] = "1 {item:6218} için.",

	-- Step 12: Buy 19 Motes of Magic
	["Buy 19 Motes of Magic"] = "19 Mote of Magic satın al",
	["For the crafts to 70."] = "70'e kadarki üretimler için.",

	-- Step 13: Craft 1 Runed Copper Rod
	-- {item:6218} Runed Copper Rod
	["Craft 1 {item:6218}"] = "1 {item:6218} üret",
	["A tool: it stays in your bags; every enchant needs it."] = "Bir alet: çantanda kalır; her enchant bunu ister.",

	-- Step 14: Disenchant green items until 20 · Disenchant: Professions tab (K by default)
	["Disenchant green items until 20 · Disenchant: Professions tab (K by default)"] = "20'ye kadar yeşil eşyaları disenchant et · Disenchant: Professions sekmesi (varsayılan K)",
	["Nearly every item gives a point below 20."] = "20'nin altında neredeyse her eşya bir puan verir.",
	["from quests and mobs"] = "görevlerden ve yaratıklardan",
	["Disenchant greens you have"] = "Elindeki yeşil eşyaları disenchant et",
	["Auction House · item level 5-15"] = "Auction House · eşya seviyesi 5-15",
	["Buy cheap greens"] = "Ucuz yeşil eşyalar satın al",
	["They get you to 20"] = "Seni 20'ye çıkarırlar",
	["Skip to the bracer enchants"] = "Bracer enchantlarına geç",

	-- Step 15: Buy 18 Motes of Magic
	["Buy 18 Motes of Magic"] = "",
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["For 18 {spell:7418}."] = "",

	-- Step 16: Craft 18 Enchant Bracer - Inferior Stamina until 20
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["Craft 18 {spell:7418} until 20"] = "20'ye kadar 18 kez {spell:7418} yap",
	["Only if disenchanting didn't get you to 20."] = "Yalnızca disenchant seni 20'ye çıkarmadıysa.",

	-- Step 17: Get 50 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 50 {item:10940} · Disenchant: Professions tab (K by default)"] = "50 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["For 50 {spell:7420}."] = "50 kez {spell:7420} için.",

	-- Step 18: Learn Enchant Chest - Inferior Stamina
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Learn {spell:7420}"] = "{spell:7420} öğren",

	-- Step 19: Craft 50 Enchant Chest - Inferior Stamina until 70
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 50 {spell:7420} until 70"] = "70'e kadar 50 kez {spell:7420} yap",
	["Any chest piece you wear or carry takes them all."] = "Giydiğin ya da taşıdığın herhangi bir göğüslüğe hepsini yapabilirsin.",

	-- Step 20: Buy 82 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 82 {item:2321}"] = "82 {item:2321} satın al",
	["For the crafts to 140."] = "140'a kadarki üretimler için.",

	-- Step 21: Buy 10 Blue Dye
	-- {item:6260} Blue Dye
	["Buy 10 {item:6260}"] = "10 {item:6260} satın al",
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["For 5 Azure Silk Hoods."] = "5 Azure Silk Hood için.",

	-- Step 22: Get 111 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 111 {item:2592}"] = "111 {item:2592} edin",
	["For 37 Bolts of Woolen Cloth."] = "37 Bolt of Woolen Cloth için.",

	-- Step 23: Train Journeyman Tailoring
	-- {skill:197} Tailoring
	["Train Journeyman {skill:197}"] = "Journeyman {skill:197} eğitimini al",

	-- Step 24: Train Journeyman Enchanting
	-- {skill:333} Enchanting
	["Train Journeyman {skill:333}"] = "Journeyman {skill:333} eğitimini al",

	-- Step 25: Learn Bolt of Woolen Cloth
	-- {spell:2964} Bolt of Woolen Cloth
	["Learn {spell:2964}"] = "{spell:2964} öğren",

	-- Step 26: Learn Woolen Cape
	-- {spell:2402} Woolen Cape
	["Learn {spell:2402}"] = "{spell:2402} öğren",
	["For 80-95: taught now, saving a trip."] = "80-95 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 27: Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders
	["Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders"] = "37 Bolt of Woolen Cloth üret · bunları pelerinler ve omuzluklar için sakla",
	["No points past 75 until Journeyman."] = "Journeyman eğitimini almadan 75'ten sonra puan gelmez.",

	-- Step 28: Buy 32 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 32 {item:2321}"] = "",
	["For the crafts to 100."] = "100'e kadarki üretimler için.",

	-- Step 29: Get 66 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 66 {item:2592}"] = "",
	["For 22 Bolts of Woolen Cloth, if yours are gone."] = "",

	-- Step 30: Learn Bolt of Woolen Cloth
	["Taught at 55, earlier in the guide."] = "Rehberin önceki kısmında, 55'te öğrenildi.",

	-- Step 31: Craft 22 Bolts of Woolen Cloth
	["Craft 22 Bolts of Woolen Cloth"] = "",

	-- Step 33: Craft 22 Woolen Capes until 95
	-- plural, as words: Woolen Capes = {spell:2402} Woolen Cape
	["Craft 22 Woolen Capes until 95"] = "95'e kadar 22 Woolen Cape üret",
	["These carry on from wherever the bolts left you."] = "Bunlar, kumaş toplarının seni bıraktığı yerden devam ettirir.",

	-- Step 34: Get 45 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 45 {item:2592}"] = "",
	["For 15 Bolts of Woolen Cloth, if yours are gone."] = "",

	-- Step 36: Craft 15 Bolts of Woolen Cloth
	["Craft 15 Bolts of Woolen Cloth"] = "",

	-- Step 37: Learn Double-stitched Woolen Shoulders
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Learn {spell:3848}"] = "{spell:3848} öğren",

	-- Step 38: Craft 5 Double-stitched Woolen Shoulders until 100
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Craft 5 {spell:3848} until 100"] = "100'e kadar 5 kez {spell:3848} yap",

	-- Step 39: Get 220 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 220 {item:4306}"] = "220 {item:4306} edin",
	["For 55 Bolts of Silk Cloth."] = "55 Bolt of Silk Cloth için.",

	-- Step 40: Learn Bolt of Silk Cloth
	-- {spell:3839} Bolt of Silk Cloth
	["Learn {spell:3839}"] = "{spell:3839} öğren",

	-- Step 41: Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs
	["Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs"] = "55 Bolt of Silk Cloth üret · bunları başlıklar ve çantalar için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 120."] = "Bunlar {skill:197} becerini yaklaşık 120'ye çıkarır.",

	-- Step 42: Buy 5 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 5 {item:2321}"] = "",

	-- Step 44: Get 40 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 40 {item:4306}"] = "",
	["For 10 Bolts of Silk Cloth, if yours are gone."] = "",

	-- Step 45: Learn Bolt of Silk Cloth
	["Taught at 100, earlier in the guide."] = "Bunu rehberde daha önce, 100'de öğrendin.",

	-- Step 46: Craft 10 Bolts of Silk Cloth
	["Craft 10 Bolts of Silk Cloth"] = "",

	-- Step 47: Learn Azure Silk Hood
	-- {spell:8760} Azure Silk Hood
	["Learn {spell:8760}"] = "{spell:8760} öğren",

	-- Step 48: Craft 5 Azure Silk Hoods until 125
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["Craft 5 Azure Silk Hoods until 125"] = "125'e kadar 5 Azure Silk Hood üret",

	-- Step 49: Buy 45 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 45 {item:2321}"] = "",
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["For 15 Small Silk Packs."] = "15 Small Silk Pack için.",

	-- Step 50: Get 30 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 30 {item:4234}"] = "30 {item:4234} edin",

	-- Step 51: Get 180 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 180 {item:4306}"] = "",
	["For 45 Bolts of Silk Cloth, if yours are gone."] = "",

	-- Step 53: Craft 45 Bolts of Silk Cloth
	["Craft 45 Bolts of Silk Cloth"] = "",

	-- Step 54: Learn Small Silk Pack
	-- {spell:3813} Small Silk Pack
	["Learn {spell:3813}"] = "{spell:3813} öğren",

	-- Step 55: Craft 15 Small Silk Packs until 140
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["Craft 15 Small Silk Packs until 140"] = "140'a kadar 15 Small Silk Pack üret",

	-- Step 56: Buy 40 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 40 {item:2321}"] = "40 {item:2321} satın al",
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["For 20 Crimson Silk Vests."] = "20 Crimson Silk Vest için.",

	-- Step 57: Buy 74 Red Dye
	-- {item:2604} Red Dye
	["Buy 74 {item:2604}"] = "74 {item:2604} satın al",
	["For the crafts to 200."] = "200'e kadarki üretimler için.",

	-- Step 58: Buy 100 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 100 {item:4291}"] = "100 {item:4291} satın al",

	-- Step 59: Get 115 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 115 {item:4338}"] = "115 {item:4338} edin",
	["For 23 Bolts of Mageweave."] = "23 Bolt of Mageweave için.",

	-- Step 60: Train Expert Tailoring
	-- {skill:197} Tailoring
	["Train Expert {skill:197}"] = "Expert {skill:197} eğitimini al",

	-- Step 61: Learn Bolt of Mageweave
	-- {spell:3865} Bolt of Mageweave
	["Learn {spell:3865}"] = "{spell:3865} öğren",

	-- Step 62: Craft 23 Bolts of Mageweave · keep them for the leggings at 185
	["Craft 23 Bolts of Mageweave · keep them for the leggings at 185"] = "23 Bolt of Mageweave üret · bunları 185'teki bacaklıklar için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 150."] = "Bunlar {skill:197} becerini yaklaşık 150'ye çıkarır.",

	-- Step 63: Get 69 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 69 {item:10940} · Disenchant: Professions tab (K by default)"] = "69 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 109. Your greens give about 60."] = "109'a kadarki üretimler için. Yeşillerinden yaklaşık 60 tane çıkar.",

	-- Step 64: Learn Enchant Bracer - Minor Stamina
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Learn {spell:7457}"] = "{spell:7457} öğren",
	["For 85-100: taught now, saving a trip."] = "85-100 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 65: Learn Enchant Cloak - Minor Protection
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Learn {spell:7771}"] = "{spell:7771} öğren",
	["For 100-109: taught now, saving a trip."] = "100-109 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 66: Learn Enchant Chest - Inferior Stamina
	["Taught at 20, earlier in the guide."] = "Bunu rehberde daha önce, 20'de öğrendin.",

	-- Step 67: Craft 21 Enchant Chest - Inferior Stamina until 85
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 21 {spell:7420} until 85"] = "85'e kadar 21 kez {spell:7420} yap",

	-- Step 68: Craft 15 Enchant Bracer - Minor Stamina until 100
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Craft 15 {spell:7457} until 100"] = "100'e kadar 15 kez {spell:7457} yap",

	-- Step 69: Craft 9 Enchant Cloak - Minor Protection until 109
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 9 {spell:7771} until 109"] = "109'a kadar 9 kez {spell:7771} yap",
	["Any cloak you wear or carry takes them all."] = "Giydiğin ya da taşıdığın herhangi bir pelerine hepsini yapabilirsin.",

	-- Step 70: Get 1 Shadowgem
	-- {item:1210} Shadowgem
	["Get 1 {item:1210}"] = "1 {item:1210} edin",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}."] = "1 {item:6339} için.",

	-- Step 71: Get 1 Silver Rod
	-- {item:6338} Silver Rod
	["Get 1 {item:6338}"] = "1 {item:6338} edin",

	-- Step 72: Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Lesser Magic Essences = {item:10938} Lesser Magic Essence
	["Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)"] = "4 Lesser Magic Essence edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 73: Get 3 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 3 {item:10940} · Disenchant: Professions tab (K by default)"] = "3 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}. Your greens give about 3."] = "1 {item:6339} için. Yeşillerinden yaklaşık 3 tane çıkar.",

	-- Step 74: Learn Runed Silver Rod
	-- {spell:7795} Runed Silver Rod
	["Learn {spell:7795}"] = "{spell:7795} öğren",

	-- Step 75: Craft 1 Runed Silver Rod
	-- {item:6339} Runed Silver Rod
	["Craft 1 {item:6339}"] = "1 {item:6339} üret",
	["A tool: the enchants from 130 need it in your bags."] = "Bir alet: 130'dan itibaren enchantlar bunun çantanda olmasını ister.",

	-- Step 76: Get 138 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 138 {item:10940} · Disenchant: Professions tab (K by default)"] = "138 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 150. Your greens give about 60."] = "150'ye kadarki üretimler için. Yeşillerinden yaklaşık 60 tane çıkar.",

	-- Step 77: Learn Enchant Cloak - Minor Protection
	["Taught at 70, earlier in the guide."] = "Bunu rehberde daha önce, 70'te öğrendin.",

	-- Step 78: Craft 29 Enchant Cloak - Minor Protection until 130
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 29 {spell:7771} until 130"] = "130'a kadar 29 kez {spell:7771} yap",
	["Short of 130? The boots next carry on from there."] = "130'a ulaşamadıysan sıradaki bot enchantları kaldığın yerden devam ettirir.",

	-- Step 79: Learn Enchant Boots - Minor Stamina
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Learn {spell:7863}"] = "{spell:7863} öğren",

	-- Step 80: Craft 20 Enchant Boots - Minor Stamina until 150
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Craft 20 {spell:7863} until 150"] = "150'ye kadar 20 kez {spell:7863} yap",
	["Any boots you wear or carry take them all."] = "Giydiğin ya da taşıdığın herhangi bir bota hepsini yapabilirsin.",

	-- Step 82: Buy 40 Red Dye
	-- {item:2604} Red Dye
	["Buy 40 {item:2604}"] = "",

	-- Step 83: Get 320 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 320 {item:4306}"] = "320 {item:4306} edin",
	["For 80 Bolts of Silk Cloth."] = "80 Bolt of Silk Cloth için.",

	-- Step 85: Craft 80 Bolts of Silk Cloth
	["Craft 80 Bolts of Silk Cloth"] = "80 Bolt of Silk Cloth üret",
	["Parts for the vests; no skill points from these."] = "Yeleklerin parçaları; bunlar beceri puanı vermez.",

	-- Step 86: Learn Crimson Silk Vest
	-- {spell:8791} Crimson Silk Vest
	["Learn {spell:8791}"] = "{spell:8791} öğren",

	-- Step 87: Craft 20 Crimson Silk Vests until 170
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["Craft 20 Crimson Silk Vests until 170"] = "170'e kadar 20 Crimson Silk Vest üret",

	-- Step 88: Buy 34 Red Dye
	-- {item:2604} Red Dye
	["Buy 34 {item:2604}"] = "34 {item:2604} satın al",
	-- {item:7062} Crimson Silk Pantaloons
	["For 17 {item:7062}."] = "",

	-- Step 89: Buy 34 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 34 {item:4291}"] = "",

	-- Step 90: Get 272 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 272 {item:4306}"] = "272 {item:4306} edin",
	["For 68 Bolts of Silk Cloth."] = "68 Bolt of Silk Cloth için.",

	-- Step 92: Craft 68 Bolts of Silk Cloth
	["Craft 68 Bolts of Silk Cloth"] = "68 Bolt of Silk Cloth üret",
	["Parts for the pantaloons; no skill points from these."] = "Şalvarların parçaları; bunlar beceri puanı vermez.",

	-- Step 93: Learn Crimson Silk Pantaloons
	-- {spell:8799} Crimson Silk Pantaloons
	["Learn {spell:8799}"] = "{spell:8799} öğren",

	-- Step 94: Learn Black Mageweave Leggings
	-- {spell:12049} Black Mageweave Leggings
	["Learn {spell:12049}"] = "{spell:12049} öğren",
	["For 185-200: taught now, saving a trip."] = "185-200 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 95: Craft 17 Crimson Silk Pantaloons until 185
	-- {item:7062} Crimson Silk Pantaloons
	["Craft 17 {item:7062} until 185"] = "185'e kadar 17 {item:7062} üret",

	-- Step 96: Buy 66 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 66 {item:4291}"] = "",
	-- {item:9999} Black Mageweave Leggings
	["For 22 {item:9999}."] = "",

	-- Step 97: Get 105 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 105 {item:4338}"] = "105 {item:4338} edin",
	["For 21 Bolts of Mageweave."] = "21 Bolt of Mageweave için.",

	-- Step 98: Learn Bolt of Mageweave
	["Taught at 140, earlier in the guide."] = "Bunu rehberde daha önce, 140'ta öğrendin.",

	-- Step 99: Craft 21 Bolts of Mageweave
	["Craft 21 Bolts of Mageweave"] = "21 Bolt of Mageweave üret",
	["Parts for the leggings; no skill points from these."] = "Bacaklıkların parçaları; bunlar beceri puanı vermez.",

	-- Step 100: Learn Black Mageweave Leggings
	["Taught at 170, earlier in the guide."] = "Bunu rehberde daha önce, 170'te öğrendin.",

	-- Step 101: Craft 22 Black Mageweave Leggings until 200
	-- {item:9999} Black Mageweave Leggings
	["Craft 22 {item:9999} until 200"] = "200'e kadar 22 {item:9999} üret",
	["Yellow all the way: short of 200? A few more do it."] = "Baştan sona sarı: 200'e ulaşamadıysan birkaç tane daha yap, yeter.",

	-- Step 102: Buy 44 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 44 {item:8343}"] = "44 {item:8343} satın al",
	["For the crafts to 280."] = "280'e kadarki üretimler için.",

	-- Step 103: Buy 34 Red Dye
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["For 17 Red Mageweave Bags."] = "17 Red Mageweave Bag için.",

	-- Step 104: Buy 74 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 74 {item:14341}"] = "74 {item:14341} satın al",

	-- Step 105: Get 75 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 75 {item:4338}"] = "75 {item:4338} edin",
	["For 15 Bolts of Mageweave."] = "15 Bolt of Mageweave için.",

	-- Step 106: Train Artisan Tailoring
	-- {skill:197} Tailoring
	["Train Artisan {skill:197}"] = "Artisan {skill:197} eğitimini al",

	-- Step 107: Train Expert Enchanting
	-- {skill:333} Enchanting
	["Train Expert {skill:333}"] = "Expert {skill:333} eğitimini al",

	-- Step 108: Learn Black Mageweave Shoulders
	-- {spell:12074} Black Mageweave Shoulders
	["Learn {spell:12074}"] = "{spell:12074} öğren",
	["For 200-205: taught now, saving a trip."] = "200-205 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 109: Learn Red Mageweave Bag
	-- {spell:12079} Red Mageweave Bag
	["Learn {spell:12079}"] = "{spell:12079} öğren",
	["For 215-225: taught now, saving a trip."] = "215-225 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 111: Craft 15 Bolts of Mageweave
	["Craft 15 Bolts of Mageweave"] = "15 Bolt of Mageweave üret",
	["Parts for the shoulders; no skill points from these."] = "Omuzlukların parçaları; bunlar beceri puanı vermez.",

	-- Step 112: Craft 5 Black Mageweave Shoulders until 205
	-- {item:10027} Black Mageweave Shoulders
	["Craft 5 {item:10027} until 205"] = "205'e kadar 5 {item:10027} üret",

	-- Step 113: Get 115 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 115 Runecloths"] = "115 Runecloth edin",
	["For 23 Bolts of Runecloth."] = "23 Bolt of Runecloth için.",

	-- Step 114: Learn Bolt of Runecloth
	-- {spell:18401} Bolt of Runecloth
	["Learn {spell:18401}"] = "{spell:18401} öğren",

	-- Step 115: Craft 23 Bolts of Runecloth · keep them for the belts at 225
	["Craft 23 Bolts of Runecloth · keep them for the belts at 225"] = "23 Bolt of Runecloth üret · bunları 225'teki kemerler için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 215."] = "Bunlar {skill:197} becerini yaklaşık 215'e çıkarır.",

	-- Step 117: Buy 34 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 34 {item:8343}"] = "",

	-- Step 118: Get 340 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 340 {item:4338}"] = "340 {item:4338} edin",
	["For 68 Bolts of Mageweave."] = "68 Bolt of Mageweave için.",

	-- Step 120: Craft 68 Bolts of Mageweave
	["Craft 68 Bolts of Mageweave"] = "68 Bolt of Mageweave üret",
	["Parts for the bags; no skill points from these."] = "Çantaların parçaları; bunlar beceri puanı vermez.",

	-- Step 121: Learn Red Mageweave Bag
	["Taught at 200, earlier in the guide."] = "Bunu rehberde daha önce, 200'de öğrendin.",

	-- Step 122: Craft 17 Red Mageweave Bags until 225
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["Craft 17 Red Mageweave Bags until 225"] = "225'e kadar 17 Red Mageweave Bag üret",
	["Yellow all the way; the belts next carry on."] = "Baştan sona sarı; sıradaki kemerler kaldığın yerden devam ettirir.",

	-- Step 123: Buy 41 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 41 Leaded Vials"] = "41 Leaded Vial satın al",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil · Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 16 Minor Mana Oils and 25 Lesser Wizard Oils."] = "16 Minor Mana Oil ve 25 Lesser Wizard Oil için.",

	-- Step 124: Buy 32 Maple Seeds
	-- plural, as words: Maple Seeds = {item:17034} Maple Seed
	["Buy 32 Maple Seeds"] = "32 Maple Seed satın al",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["For 16 Minor Mana Oils."] = "16 Minor Mana Oil için.",

	-- Step 125: Buy 50 Stranglethorn Seeds
	-- plural, as words: Stranglethorn Seeds = {item:17035} Stranglethorn Seed
	["Buy 50 Stranglethorn Seeds"] = "50 Stranglethorn Seed satın al",
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 25 Lesser Wizard Oils."] = "25 Lesser Wizard Oil için.",

	-- Step 126: Get 1 Iridescent Pearl
	-- {item:5500} Iridescent Pearl
	["Get 1 {item:5500}"] = "1 {item:5500} edin",
	-- {item:11130} Runed Golden Rod
	["For 1 {item:11130}."] = "1 {item:11130} için.",

	-- Step 127: Get 1 Greater Astral Essence · Disenchant: Professions tab (K by default)
	-- {item:11082} Greater Astral Essence
	["Get 1 {item:11082} · Disenchant: Professions tab (K by default)"] = "1 {item:11082} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 128: Get 1 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 1 {item:11083} · Disenchant: Professions tab (K by default)"] = "1 {item:11083} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 129: Get 1 Golden Rod
	-- {item:11128} Golden Rod
	["Get 1 {item:11128}"] = "1 {item:11128} edin",

	-- Step 130: Learn Runed Golden Rod
	-- {spell:13628} Runed Golden Rod
	["Learn {spell:13628}"] = "{spell:13628} öğren",

	-- Step 131: Craft 1 Runed Golden Rod
	-- {item:11130} Runed Golden Rod
	["Craft 1 {item:11130}"] = "1 {item:11130} üret",
	["A tool: the enchants from 160 need it in your bags."] = "Bir alet: 160'tan itibaren enchantlar bunun çantanda olmasını ister.",

	-- Step 132: Buy 16 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 16 Leaded Vials"] = "",

	-- Step 134: Get 60 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 60 {item:11083} · Disenchant: Professions tab (K by default)"] = "60 {item:11083} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 135: Buy Formula: Minor Mana Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "{item:20752} satın al · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} veya {npc:257020}",

	-- Step 136: Buy Formula: Minor Mana Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "{item:20752} satın al · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} veya {npc:257020}",

	-- Step 137: Use Formula: Minor Mana Oil
	-- {item:20752} Formula: Minor Mana Oil
	["Use {item:20752}"] = "{item:20752} kullan",
	-- {item:20745} Minor Mana Oil
	["It teaches {item:20745}."] = "{item:20745} tarifini öğretir.",

	-- Step 138: Craft 16 Minor Mana Oils until 165
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["Craft 16 Minor Mana Oils until 165"] = "165'e kadar 16 Minor Mana Oil üret",

	-- Step 139: Learn Enchant Boots - Lesser Agility
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Learn {spell:13637}"] = "{spell:13637} öğren",

	-- Step 140: Craft 44 Enchant Boots - Lesser Agility until 200
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Craft 44 {spell:13637} until 200"] = "200'e kadar 44 kez {spell:13637} yap",
	["Yellow from 180: short of 200? A few more do it."] = "180'de sarıya döner: 200'e ulaşamadıysan birkaç tane daha yap, yeter.",

	-- Step 141: Get 1 Black Pearl
	-- {item:7971} Black Pearl
	["Get 1 {item:7971}"] = "1 {item:7971} edin",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}."] = "1 {item:11145} için.",

	-- Step 142: Get 1 Greater Mystic Essence · Disenchant: Professions tab (K by default)
	-- {item:11135} Greater Mystic Essence
	["Get 1 {item:11135} · Disenchant: Professions tab (K by default)"] = "1 {item:11135} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}. Your greens give about 1."] = "1 {item:11145} için. Yeşillerinden yaklaşık 1 tane çıkar.",

	-- Step 143: Get 1 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 1 {item:11137} · Disenchant: Professions tab (K by default)"] = "1 {item:11137} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 144: Get 1 Truesilver Rod
	-- {item:11144} Truesilver Rod
	["Get 1 {item:11144}"] = "1 {item:11144} edin",

	-- Step 145: Learn Runed Truesilver Rod
	-- {spell:13702} Runed Truesilver Rod
	["Learn {spell:13702}"] = "{spell:13702} öğren",

	-- Step 146: Craft 1 Runed Truesilver Rod
	-- {item:11145} Runed Truesilver Rod
	["Craft 1 {item:11145}"] = "1 {item:11145} üret",
	["A tool: the enchants from 205 need it in your bags."] = "Bir alet: 205'ten itibaren enchantlar bunun çantanda olmasını ister.",

	-- Step 147: Buy 25 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 25 Leaded Vials"] = "",

	-- Step 149: Get 30 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 30 {item:11137} · Disenchant: Professions tab (K by default)"] = "30 {item:11137} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 225. Your greens give about 30."] = "225'e kadarki üretimler için. Yeşillerinden yaklaşık 30 tane çıkar.",

	-- Step 150: Buy Formula: Lesser Wizard Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "{item:20753} satın al · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} veya {npc:257020}",

	-- Step 151: Buy Formula: Lesser Wizard Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "{item:20753} satın al · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} veya {npc:257020}",

	-- Step 152: Use Formula: Lesser Wizard Oil
	-- {item:20753} Formula: Lesser Wizard Oil
	["Use {item:20753}"] = "{item:20753} kullan",
	-- {item:20746} Lesser Wizard Oil
	["It teaches {item:20746}."] = "{item:20746} tarifini öğretir.",

	-- Step 153: Craft 25 Lesser Wizard Oils until 220
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["Craft 25 Lesser Wizard Oils until 220"] = "220'ye kadar 25 Lesser Wizard Oil üret",

	-- Step 154: Learn Enchant Cloak - Greater Defense
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Learn {spell:13746}"] = "{spell:13746} öğren",

	-- Step 155: Craft 5 Enchant Cloak - Greater Defense until 225
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Craft 5 {spell:13746} until 225"] = "225'e kadar 5 kez {spell:13746} yap",

	-- Step 156: Buy 24 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 24 {item:14341}"] = "",
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["For 24 Runecloth Belts."] = "",

	-- Step 157: Get 245 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 245 Runecloths"] = "245 Runecloth edin",
	["For 49 Bolts of Runecloth."] = "49 Bolt of Runecloth için.",

	-- Step 158: Learn Bolt of Runecloth
	["Taught at 205, earlier in the guide."] = "Bunu rehberde daha önce, 205'te öğrendin.",

	-- Step 159: Craft 49 Bolts of Runecloth
	["Craft 49 Bolts of Runecloth"] = "49 Bolt of Runecloth üret",
	["Parts for the belts; no skill points from these."] = "Kemerlerin parçaları; bunlar beceri puanı vermez.",

	-- Step 160: Learn Runecloth Belt
	-- {spell:18402} Runecloth Belt
	["Learn {spell:18402}"] = "{spell:18402} öğren",

	-- Step 161: Craft 24 Runecloth Belts until 240
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["Craft 24 Runecloth Belts until 240"] = "240'a kadar 24 Runecloth Belt üret",
	["No points past 225 until Artisan is trained."] = "Artisan eğitimini almadan 225'ten sonra puan gelmez.",

	-- Step 162: Buy 11 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 11 {item:14341}"] = "",
	-- {item:13863} Runecloth Gloves
	["For 11 {item:13863}."] = "11 {item:13863} için.",

	-- Step 163: Get 220 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 220 Runecloths"] = "220 Runecloth edin",
	["For 44 Bolts of Runecloth."] = "44 Bolt of Runecloth için.",

	-- Step 164: Get 44 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 44 {item:8170}"] = "44 {item:8170} edin",

	-- Step 166: Craft 44 Bolts of Runecloth
	["Craft 44 Bolts of Runecloth"] = "44 Bolt of Runecloth üret",
	["Parts for the gloves; no skill points from these."] = "Eldivenlerin parçaları; bunlar beceri puanı vermez.",

	-- Step 167: Buy Pattern: Runecloth Gloves · Qia
	-- {item:14481} Pattern: Runecloth Gloves · {npc:11189} Qia
	["Buy {item:14481} · {npc:11189}"] = "{item:14481} satın al · {npc:11189}",
	-- {area:2255} Everlook · {zone:1452} Winterspring
	["In the {area:2255} bank building, {zone:1452}."] = "{area:2255} kasabasındaki banka binasında, {zone:1452}.",

	-- Step 168: Use Pattern: Runecloth Gloves
	-- {item:14481} Pattern: Runecloth Gloves
	["Use {item:14481}"] = "{item:14481} kullan",
	-- {item:13863} Runecloth Gloves
	["It teaches {item:13863}."] = "{item:13863} tarifini öğretir.",

	-- Step 169: Craft 11 Runecloth Gloves until 250
	-- {item:13863} Runecloth Gloves
	["Craft 11 {item:13863} until 250"] = "250'ye kadar 11 {item:13863} üret",

	-- Step 170: Buy 39 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 39 {item:14341}"] = "",
	-- {item:254123} Runecloth Cuffs
	["For 39 {item:254123}."] = "39 {item:254123} için.",

	-- Step 171: Get 975 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 975 Runecloths"] = "975 Runecloth edin",
	["For 195 Bolts of Runecloth."] = "195 Bolt of Runecloth için.",

	-- Step 172: Get 39 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 39 {item:14227}"] = "39 {item:14227} edin",

	-- Step 174: Craft 195 Bolts of Runecloth
	["Craft 195 Bolts of Runecloth"] = "195 Bolt of Runecloth üret",
	["Parts for the cuffs; no skill points from these."] = "Kollukların parçaları; bunlar beceri puanı vermez.",

	-- Step 175: Buy Pattern: Runecloth Cuffs · Pexmit
	-- {item:254124} Pattern: Runecloth Cuffs · {npc:266901} Pexmit
	["Buy {item:254124} · {npc:266901}"] = "{item:254124} satın al · {npc:266901}",
	-- {npc:266901} Pexmit · {zone:2482} Mount Hyjal
	["{npc:266901} roams {zone:2482}. It binds when picked up."] = "{npc:266901}, {zone:2482} bölgesinde dolaşır. Yerden alınınca sana bağlanır.",

	-- Step 176: Use Pattern: Runecloth Cuffs
	-- {item:254124} Pattern: Runecloth Cuffs
	["Use {item:254124}"] = "{item:254124} kullan",
	-- {item:254123} Runecloth Cuffs
	["It teaches {item:254123}."] = "{item:254123} tarifini öğretir.",

	-- Step 177: Craft 39 Runecloth Cuffs until 280
	-- {item:254123} Runecloth Cuffs
	["Craft 39 {item:254123} until 280"] = "280'e kadar 39 {item:254123} üret",

	-- Step 178: Buy Pattern: Runecloth Shoulders at the Auction House
	-- {item:14504} Pattern: Runecloth Shoulders
	["Buy {item:14504} at the Auction House"] = "Auction House'tan {item:14504} satın al",
	["A world drop: with it, the shoulders reach 300."] = "Dünyada rastgele düşer: bununla omuzluklar seni 300'e çıkarır.",
	["None listed, or too dear"] = "Satışta yok ya da çok pahalı",

	-- Step 179: Buy Pattern: Wizardweave Turban at the Auction House
	-- {item:14505} Pattern: Wizardweave Turban
	["Buy {item:14505} at the Auction House"] = "Auction House'tan {item:14505} satın al",
	["A rarer world drop: with it, the turbans reach 300."] = "Daha da nadir, dünyada rastgele düşer: bununla türbanlar seni 300'e çıkarır.",

	-- Step 180: Use Pattern: Runecloth Shoulders
	-- {item:14504} Pattern: Runecloth Shoulders
	["Use {item:14504}"] = "{item:14504} kullan",
	-- {item:13867} Runecloth Shoulders
	["It teaches {item:13867}."] = "{item:13867} tarifini öğretir.",

	-- Step 181: Use Pattern: Wizardweave Turban
	-- {item:14505} Pattern: Wizardweave Turban
	["Use {item:14505}"] = "{item:14505} kullan",
	-- {item:14130} Wizardweave Turban
	["It teaches {item:14130}."] = "{item:14130} tarifini öğretir.",

	-- Step 182: Buy 52 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 52 Crystal Vials"] = "52 Crystal Vial satın al",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil · Wizard Oils = {item:20750} Wizard Oil
	["For 26 Lesser Mana Oils and 26 Wizard Oils."] = "26 Lesser Mana Oil ve 26 Wizard Oil için.",

	-- Step 183: Get 34 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 34 {item:11137} · Disenchant: Professions tab (K by default)"] = "34 {item:11137} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:13815} Enchant Gloves - Agility
	["For 34 {spell:13815}."] = "34 kez {spell:13815} için.",

	-- Step 184: Go to Uldaman
	-- {area:1517} Uldaman
	["Go to {area:1517}"] = "{area:1517}'a git",
	-- {npc:11073} Annora
	["Needs level 35. Only {npc:11073} trains Artisan."] = "35. seviye gerekir. Artisan eğitimini yalnızca {npc:11073} verir.",

	-- Step 185: Train Artisan Enchanting · Annora
	-- {skill:333} Enchanting · {npc:11073} Annora
	["Train Artisan {skill:333} · {npc:11073}"] = "Artisan {skill:333} eğitimini al · {npc:11073}",
	["She appears once her room is cleared: a group helps."] = "Odası temizlenince ortaya çıkar: grupla gitmek işini kolaylaştırır.",

	-- Step 186: Learn Enchant Gloves - Agility
	-- {spell:13815} Enchant Gloves - Agility
	["Learn {spell:13815}"] = "{spell:13815} öğren",

	-- Step 187: Craft 34 Enchant Gloves - Agility until 250
	-- {spell:13815} Enchant Gloves - Agility
	["Craft 34 {spell:13815} until 250"] = "250'ye kadar 34 kez {spell:13815} yap",
	["Yellow from 230: short of 250? A few more do it."] = "230'da sarıya döner: 250'ye ulaşamadıysan birkaç tane daha yap, yeter.",

	-- Step 188: Buy 26 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 26 Crystal Vials"] = "",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils."] = "26 Lesser Mana Oil için.",

	-- Step 189: Get 26 Purple Lotus
	-- {item:8831} Purple Lotus
	["Get 26 {item:8831}"] = "26 {item:8831} edin",

	-- Step 190: Get 26 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 26 {item:11176} · Disenchant: Professions tab (K by default)"] = "26 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils. Your greens give about 26."] = "26 Lesser Mana Oil için. Yeşillerinden yaklaşık 26 tane çıkar.",

	-- Step 191: Buy Formula: Lesser Mana Oil · Kania
	-- {item:20754} Formula: Lesser Mana Oil · {npc:15419} Kania
	["Buy {item:20754} · {npc:15419}"] = "{item:20754} satın al · {npc:15419}",

	-- Step 192: Use Formula: Lesser Mana Oil
	-- {item:20754} Formula: Lesser Mana Oil
	["Use {item:20754}"] = "{item:20754} kullan",
	-- {item:20747} Lesser Mana Oil
	["It teaches {item:20747}."] = "{item:20747} tarifini öğretir.",

	-- Step 193: Craft 26 Lesser Mana Oils until 270
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["Craft 26 Lesser Mana Oils until 270"] = "270'e kadar 26 Lesser Mana Oil üret",

	-- Step 194: Get 30 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 30 {item:11176} · Disenchant: Professions tab (K by default)"] = "30 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 5 {spell:20017}."] = "5 kez {spell:20017} için.",

	-- Step 195: Buy Formula: Enchant Shield - Greater Stamina · Mythrin'dir
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4229} Mythrin'dir
	["Buy {item:16217} · {npc:4229}"] = "{item:16217} satın al · {npc:4229}",

	-- Step 196: Buy Formula: Enchant Shield - Greater Stamina · Daniel Bartlett
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4561} Daniel Bartlett
	["Buy {item:16217} · {npc:4561}"] = "{item:16217} satın al · {npc:4561}",

	-- Step 197: Use Formula: Enchant Shield - Greater Stamina
	-- {item:16217} Formula: Enchant Shield - Greater Stamina
	["Use {item:16217}"] = "{item:16217} kullan",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["It teaches {spell:20017}."] = "{spell:20017} öğretir.",

	-- Step 198: Craft 5 Enchant Shield - Greater Stamina until 275
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 5 {spell:20017} until 275"] = "275'e kadar 5 kez {spell:20017} yap",
	["Any shield takes them all; they come back at 295."] = "Hepsini herhangi bir kalkana yapabilirsin; 295'te bunlara geri döneceksin.",

	-- Step 199: Buy 26 Crystal Vials
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils."] = "26 Wizard Oil için.",

	-- Step 200: Get 52 Firebloom
	-- {object:2866} Firebloom
	["Get 52 {object:2866}"] = "52 {object:2866} edin",

	-- Step 201: Get 78 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 78 {item:16204} · Disenchant: Professions tab (K by default)"] = "78 {item:16204} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils. Your greens give about 44."] = "26 Wizard Oil için. Yeşillerinden yaklaşık 44 tane çıkar.",

	-- Step 202: Buy Formula: Wizard Oil · Kania
	-- {item:20755} Formula: Wizard Oil · {npc:15419} Kania
	["Buy {item:20755} · {npc:15419}"] = "{item:20755} satın al · {npc:15419}",

	-- Step 203: Use Formula: Wizard Oil
	-- {item:20755} Formula: Wizard Oil
	["Use {item:20755}"] = "{item:20755} kullan",
	-- {item:20750} Wizard Oil
	["It teaches {item:20750}."] = "{item:20750} tarifini öğretir.",

	-- Step 204: Craft 26 Wizard Oils until 295
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["Craft 26 Wizard Oils until 295"] = "295'e kadar 26 Wizard Oil üret",

	-- Step 205: Get 48 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 48 {item:11176} · Disenchant: Professions tab (K by default)"] = "48 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 8 {spell:20017}."] = "8 kez {spell:20017} için.",

	-- Step 208: Use Formula: Enchant Shield - Greater Stamina
	["Taught at 270, earlier in the guide."] = "Bunu rehberde daha önce, 270'te öğrendin.",

	-- Step 209: Craft 8 Enchant Shield - Greater Stamina until 299
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 8 {spell:20017} until 299"] = "299'a kadar 8 kez {spell:20017} yap",
	["No use for the rod yet? One more shield does it."] = "Çubuğa henüz ihtiyacın yoksa bir kalkan daha yap, yeter.",

	-- Step 210: Get 1 Golden Pearl
	-- {item:13926} Golden Pearl
	["Get 1 {item:13926}"] = "1 {item:13926} edin",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}."] = "1 {item:16207} için.",

	-- Step 211: Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Small Brilliant Shards = {item:14343} Small Brilliant Shard
	["Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)"] = "4 Small Brilliant Shard edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 2."] = "1 {item:16207} için. Yeşillerinden yaklaşık 2 tane çıkar.",

	-- Step 212: Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)"] = "2 Large Brilliant Shard edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 213: Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Greater Eternal Essences = {item:16203} Greater Eternal Essence
	["Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)"] = "4 Greater Eternal Essence edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 4."] = "1 {item:16207} için. Yeşillerinden yaklaşık 4 tane çıkar.",

	-- Step 214: Get 10 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 10 {item:16204} · Disenchant: Professions tab (K by default)"] = "10 {item:16204} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}. Your greens give about 10."] = "1 {item:16207} için. Yeşillerinden yaklaşık 10 tane çıkar.",

	-- Step 215: Get 1 Arcanite Rod
	-- {item:16206} Arcanite Rod
	["Get 1 {item:16206}"] = "1 {item:16206} edin",

	-- Step 216: Buy Formula: Runed Arcanite Rod · Lorelae Wintersong
	-- {item:16243} Formula: Runed Arcanite Rod · {npc:12022} Lorelae Wintersong
	["Buy {item:16243} · {npc:12022}"] = "{item:16243} satın al · {npc:12022}",

	-- Step 217: Use Formula: Runed Arcanite Rod
	-- {item:16243} Formula: Runed Arcanite Rod
	["Use {item:16243}"] = "{item:16243} kullan",
	-- {item:16207} Runed Arcanite Rod
	["It teaches {item:16207}."] = "{item:16207} tarifini öğretir.",

	-- Step 218: Craft 1 Runed Arcanite Rod until 300
	-- {item:16207} Runed Arcanite Rod
	["Craft 1 {item:16207} until 300"] = "300'e kadar 1 {item:16207} üret",
	["A tool: many enchants at 300 need this rod."] = "Bir alet: 300'deki birçok enchant bu çubuğu ister.",

	-- Step 219: Buy 58 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 58 {item:14341}"] = "58 {item:14341} satın al",
	-- {item:13867} Runecloth Shoulders
	["For 58 {item:13867}."] = "58 {item:13867} için.",

	-- Step 220: Get 2030 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 2030 Runecloths"] = "2030 Runecloth edin",
	["For 406 Bolts of Runecloth."] = "406 Bolt of Runecloth için.",

	-- Step 221: Get 232 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 232 {item:8170}"] = "232 {item:8170} edin",

	-- Step 222: Get 116 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 116 {item:14227}"] = "116 {item:14227} edin",

	-- Step 224: Craft 406 Bolts of Runecloth
	["Craft 406 Bolts of Runecloth"] = "406 Bolt of Runecloth üret",

	-- Step 225: Craft 58 Runecloth Shoulders until 300
	-- {item:13867} Runecloth Shoulders
	["Craft 58 {item:13867} until 300"] = "300'e kadar 58 {item:13867} üret",

	-- Step 226: Buy 58 Rune Thread
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["For 58 Wizardweave Turbans."] = "58 Wizardweave Turban için.",

	-- Step 227: Get 1740 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 1740 Runecloths"] = "1740 Runecloth edin",
	["For 348 Bolts of Runecloth."] = "348 Bolt of Runecloth için.",

	-- Step 228: Get 58 Star Ruby
	-- {item:7910} Star Ruby
	["Get 58 {item:7910}"] = "58 {item:7910} edin",

	-- Step 229: Get 232 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 232 {item:11176} · Disenchant: Professions tab (K by default)"] = "232 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 231: Craft 348 Bolts of Runecloth
	["Craft 348 Bolts of Runecloth"] = "348 Bolt of Runecloth üret",
	["Parts for the turbans; no skill points from these."] = "Türbanların parçaları; bunlar beceri puanı vermez.",

	-- Step 232: Craft 58 Wizardweave Turbans until 300
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["Craft 58 Wizardweave Turbans until 300"] = "300'e kadar 58 Wizardweave Turban üret",

	-- Step 233: Buy 31 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 31 {item:14341}"] = "31 {item:14341} satın al",
	-- {item:254123} Runecloth Cuffs
	["For 31 {item:254123}."] = "31 {item:254123} için.",

	-- Step 234: Get 775 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 775 Runecloths"] = "775 Runecloth edin",
	["For 155 Bolts of Runecloth."] = "155 Bolt of Runecloth için.",

	-- Step 235: Get 31 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 31 {item:14227}"] = "31 {item:14227} edin",

	-- Step 237: Craft 155 Bolts of Runecloth
	["Craft 155 Bolts of Runecloth"] = "155 Bolt of Runecloth üret",
	["Parts for the last cuffs; no skill points from these."] = "Son kollukların parçaları; bunlar beceri puanı vermez.",

	-- Step 239: Use Pattern: Runecloth Cuffs
	["Taught at 250, earlier in the guide."] = "Bunu rehberde daha önce, 250'de öğrendin.",

	-- Step 240: Craft 31 Runecloth Cuffs until 290
	-- {item:254123} Runecloth Cuffs
	["Craft 31 {item:254123} until 290"] = "290'a kadar 31 {item:254123} üret",
	["Then only the two Auction House patterns reach 300."] = "Bundan sonra seni 300'e yalnızca Auction House'tan alınan iki desen çıkarır.",
}
