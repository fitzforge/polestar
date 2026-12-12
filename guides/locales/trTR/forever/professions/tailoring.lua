-- Turkish (trTR): the guide forever/professions/tailoring (forever/professions/tailoring.guide).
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

	-- Step 2: Buy 28 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 28 {item:2320}"] = "28 {item:2320} satın al",
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["For 28 Linen Belts."] = "28 Linen Belt için.",

	-- Step 3: Get 60 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 60 {item:2589}"] = "60 {item:2589} edin",
	["For 30 Bolts of Linen Cloth."] = "30 Bolt of Linen Cloth için.",

	-- Step 4: Craft 30 Bolts of Linen Cloth · keep them for the belts
	["Craft 30 Bolts of Linen Cloth · keep them for the belts"] = "30 Bolt of Linen Cloth üret · bunları kemerler için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 30."] = "Bunlar {skill:197} becerini yaklaşık 30'a çıkarır.",

	-- Step 6: Get 56 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 56 {item:2589}"] = "",
	["For 28 Bolts of Linen Cloth, if yours are gone."] = "",

	-- Step 7: Craft 28 Bolts of Linen Cloth
	["Craft 28 Bolts of Linen Cloth"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 8: Learn Linen Belt
	-- {spell:8776} Linen Belt
	["Learn {spell:8776}"] = "{spell:8776} öğren",

	-- Step 9: Craft 28 Linen Belts until 55
	-- plural, as words: Linen Belts = {item:7026} Linen Belt
	["Craft 28 Linen Belts until 55"] = "55'e kadar 28 Linen Belt üret",

	-- Step 10: Buy 82 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 82 {item:2321}"] = "82 {item:2321} satın al",
	["For the crafts to 140."] = "140'a kadarki üretimler için.",

	-- Step 11: Buy 10 Blue Dye
	-- {item:6260} Blue Dye
	["Buy 10 {item:6260}"] = "10 {item:6260} satın al",
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["For 5 Azure Silk Hoods."] = "5 Azure Silk Hood için.",

	-- Step 12: Get 111 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 111 {item:2592}"] = "111 {item:2592} edin",
	["For 37 Bolts of Woolen Cloth."] = "37 Bolt of Woolen Cloth için.",

	-- Step 13: Train Journeyman Tailoring
	-- {skill:197} Tailoring
	["Train Journeyman {skill:197}"] = "Journeyman {skill:197} eğitimini al",

	-- Step 14: Learn Bolt of Woolen Cloth
	-- {spell:2964} Bolt of Woolen Cloth
	["Learn {spell:2964}"] = "{spell:2964} öğren",

	-- Step 15: Learn Woolen Cape
	-- {spell:2402} Woolen Cape
	["Learn {spell:2402}"] = "{spell:2402} öğren",
	["For 80-95: taught now, saving a trip."] = "80-95 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 16: Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders
	["Craft 37 Bolts of Woolen Cloth · keep them for the capes and shoulders"] = "37 Bolt of Woolen Cloth üret · bunları pelerinler ve omuzluklar için sakla",
	["No points past 75 until Journeyman."] = "Journeyman eğitimini almadan 75'ten sonra puan gelmez.",

	-- Step 17: Buy 32 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 32 {item:2321}"] = "",
	["For the crafts to 100."] = "100'e kadarki üretimler için.",

	-- Step 18: Get 66 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 66 {item:2592}"] = "",
	["For 22 Bolts of Woolen Cloth, if yours are gone."] = "",

	-- Step 19: Learn Bolt of Woolen Cloth
	["Taught at 55, earlier in the guide."] = "Rehberin önceki kısmında, 55'te öğrenildi.",

	-- Step 20: Craft 22 Bolts of Woolen Cloth
	["Craft 22 Bolts of Woolen Cloth"] = "",

	-- Step 22: Craft 22 Woolen Capes until 95
	-- plural, as words: Woolen Capes = {spell:2402} Woolen Cape
	["Craft 22 Woolen Capes until 95"] = "95'e kadar 22 Woolen Cape üret",
	["These carry on from wherever the bolts left you."] = "Bunlar, kumaş toplarının seni bıraktığı yerden devam ettirir.",

	-- Step 23: Get 45 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 45 {item:2592}"] = "",
	["For 15 Bolts of Woolen Cloth, if yours are gone."] = "",

	-- Step 25: Craft 15 Bolts of Woolen Cloth
	["Craft 15 Bolts of Woolen Cloth"] = "",

	-- Step 26: Learn Double-stitched Woolen Shoulders
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Learn {spell:3848}"] = "{spell:3848} öğren",

	-- Step 27: Craft 5 Double-stitched Woolen Shoulders until 100
	-- {spell:3848} Double-stitched Woolen Shoulders
	["Craft 5 {spell:3848} until 100"] = "100'e kadar 5 kez {spell:3848} yap",

	-- Step 28: Get 220 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 220 {item:4306}"] = "220 {item:4306} edin",
	["For 55 Bolts of Silk Cloth."] = "55 Bolt of Silk Cloth için.",

	-- Step 29: Learn Bolt of Silk Cloth
	-- {spell:3839} Bolt of Silk Cloth
	["Learn {spell:3839}"] = "{spell:3839} öğren",

	-- Step 30: Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs
	["Craft 55 Bolts of Silk Cloth · keep them for the hoods and packs"] = "55 Bolt of Silk Cloth üret · bunları başlıklar ve çantalar için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 120."] = "Bunlar {skill:197} becerini yaklaşık 120'ye çıkarır.",

	-- Step 31: Buy 5 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 5 {item:2321}"] = "",

	-- Step 33: Get 40 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 40 {item:4306}"] = "",
	["For 10 Bolts of Silk Cloth, if yours are gone."] = "",

	-- Step 34: Learn Bolt of Silk Cloth
	["Taught at 100, earlier in the guide."] = "Bunu rehberde daha önce, 100'de öğrendin.",

	-- Step 35: Craft 10 Bolts of Silk Cloth
	["Craft 10 Bolts of Silk Cloth"] = "",

	-- Step 36: Learn Azure Silk Hood
	-- {spell:8760} Azure Silk Hood
	["Learn {spell:8760}"] = "{spell:8760} öğren",

	-- Step 37: Craft 5 Azure Silk Hoods until 125
	-- plural, as words: Azure Silk Hoods = {item:7048} Azure Silk Hood
	["Craft 5 Azure Silk Hoods until 125"] = "125'e kadar 5 Azure Silk Hood üret",

	-- Step 38: Buy 45 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 45 {item:2321}"] = "",
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["For 15 Small Silk Packs."] = "15 Small Silk Pack için.",

	-- Step 39: Get 30 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 30 {item:4234}"] = "30 {item:4234} edin",

	-- Step 40: Get 180 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 180 {item:4306}"] = "",
	["For 45 Bolts of Silk Cloth, if yours are gone."] = "",

	-- Step 42: Craft 45 Bolts of Silk Cloth
	["Craft 45 Bolts of Silk Cloth"] = "",

	-- Step 43: Learn Small Silk Pack
	-- {spell:3813} Small Silk Pack
	["Learn {spell:3813}"] = "{spell:3813} öğren",

	-- Step 44: Craft 15 Small Silk Packs until 140
	-- plural, as words: Small Silk Packs = {spell:3813} Small Silk Pack
	["Craft 15 Small Silk Packs until 140"] = "140'a kadar 15 Small Silk Pack üret",

	-- Step 45: Buy 40 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 40 {item:2321}"] = "40 {item:2321} satın al",
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["For 20 Crimson Silk Vests."] = "20 Crimson Silk Vest için.",

	-- Step 46: Buy 74 Red Dye
	-- {item:2604} Red Dye
	["Buy 74 {item:2604}"] = "74 {item:2604} satın al",
	["For the crafts to 200."] = "200'e kadarki üretimler için.",

	-- Step 47: Buy 100 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 100 {item:4291}"] = "100 {item:4291} satın al",

	-- Step 48: Get 115 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 115 {item:4338}"] = "115 {item:4338} edin",
	["For 23 Bolts of Mageweave."] = "23 Bolt of Mageweave için.",

	-- Step 49: Train Expert Tailoring
	-- {skill:197} Tailoring
	["Train Expert {skill:197}"] = "Expert {skill:197} eğitimini al",

	-- Step 50: Learn Bolt of Mageweave
	-- {spell:3865} Bolt of Mageweave
	["Learn {spell:3865}"] = "{spell:3865} öğren",

	-- Step 51: Craft 23 Bolts of Mageweave · keep them for the leggings at 185
	["Craft 23 Bolts of Mageweave · keep them for the leggings at 185"] = "23 Bolt of Mageweave üret · bunları 185'teki bacaklıklar için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 150."] = "Bunlar {skill:197} becerini yaklaşık 150'ye çıkarır.",

	-- Step 53: Buy 40 Red Dye
	-- {item:2604} Red Dye
	["Buy 40 {item:2604}"] = "",

	-- Step 54: Get 320 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 320 {item:4306}"] = "320 {item:4306} edin",
	["For 80 Bolts of Silk Cloth."] = "80 Bolt of Silk Cloth için.",

	-- Step 56: Craft 80 Bolts of Silk Cloth
	["Craft 80 Bolts of Silk Cloth"] = "80 Bolt of Silk Cloth üret",
	["Parts for the vests; no skill points from these."] = "Yeleklerin parçaları; bunlar beceri puanı vermez.",

	-- Step 57: Learn Crimson Silk Vest
	-- {spell:8791} Crimson Silk Vest
	["Learn {spell:8791}"] = "{spell:8791} öğren",

	-- Step 58: Craft 20 Crimson Silk Vests until 170
	-- plural, as words: Crimson Silk Vests = {item:7058} Crimson Silk Vest
	["Craft 20 Crimson Silk Vests until 170"] = "170'e kadar 20 Crimson Silk Vest üret",

	-- Step 59: Buy 34 Red Dye
	-- {item:2604} Red Dye
	["Buy 34 {item:2604}"] = "34 {item:2604} satın al",
	-- {item:7062} Crimson Silk Pantaloons
	["For 17 {item:7062}."] = "",

	-- Step 60: Buy 34 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 34 {item:4291}"] = "",

	-- Step 61: Get 272 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 272 {item:4306}"] = "272 {item:4306} edin",
	["For 68 Bolts of Silk Cloth."] = "68 Bolt of Silk Cloth için.",

	-- Step 63: Craft 68 Bolts of Silk Cloth
	["Craft 68 Bolts of Silk Cloth"] = "68 Bolt of Silk Cloth üret",
	["Parts for the pantaloons; no skill points from these."] = "Şalvarların parçaları; bunlar beceri puanı vermez.",

	-- Step 64: Learn Crimson Silk Pantaloons
	-- {spell:8799} Crimson Silk Pantaloons
	["Learn {spell:8799}"] = "{spell:8799} öğren",

	-- Step 65: Learn Black Mageweave Leggings
	-- {spell:12049} Black Mageweave Leggings
	["Learn {spell:12049}"] = "{spell:12049} öğren",
	["For 185-200: taught now, saving a trip."] = "185-200 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 66: Craft 17 Crimson Silk Pantaloons until 185
	-- {item:7062} Crimson Silk Pantaloons
	["Craft 17 {item:7062} until 185"] = "185'e kadar 17 {item:7062} üret",

	-- Step 67: Buy 66 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 66 {item:4291}"] = "",
	-- {item:9999} Black Mageweave Leggings
	["For 22 {item:9999}."] = "",

	-- Step 68: Get 105 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 105 {item:4338}"] = "105 {item:4338} edin",
	["For 21 Bolts of Mageweave."] = "21 Bolt of Mageweave için.",

	-- Step 69: Learn Bolt of Mageweave
	["Taught at 140, earlier in the guide."] = "Bunu rehberde daha önce, 140'ta öğrendin.",

	-- Step 70: Craft 21 Bolts of Mageweave
	["Craft 21 Bolts of Mageweave"] = "21 Bolt of Mageweave üret",
	["Parts for the leggings; no skill points from these."] = "Bacaklıkların parçaları; bunlar beceri puanı vermez.",

	-- Step 71: Learn Black Mageweave Leggings
	["Taught at 170, earlier in the guide."] = "Bunu rehberde daha önce, 170'te öğrendin.",

	-- Step 72: Craft 22 Black Mageweave Leggings until 200
	-- {item:9999} Black Mageweave Leggings
	["Craft 22 {item:9999} until 200"] = "200'e kadar 22 {item:9999} üret",
	["Yellow all the way: short of 200? A few more do it."] = "Baştan sona sarı: 200'e ulaşamadıysan birkaç tane daha yap, yeter.",

	-- Step 73: Buy 44 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 44 {item:8343}"] = "44 {item:8343} satın al",
	["For the crafts to 280."] = "280'e kadarki üretimler için.",

	-- Step 74: Buy 34 Red Dye
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["For 17 Red Mageweave Bags."] = "17 Red Mageweave Bag için.",

	-- Step 75: Buy 74 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 74 {item:14341}"] = "74 {item:14341} satın al",

	-- Step 76: Get 75 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 75 {item:4338}"] = "75 {item:4338} edin",
	["For 15 Bolts of Mageweave."] = "15 Bolt of Mageweave için.",

	-- Step 77: Train Artisan Tailoring
	-- {skill:197} Tailoring
	["Train Artisan {skill:197}"] = "Artisan {skill:197} eğitimini al",

	-- Step 78: Learn Black Mageweave Shoulders
	-- {spell:12074} Black Mageweave Shoulders
	["Learn {spell:12074}"] = "{spell:12074} öğren",
	["For 200-205: taught now, saving a trip."] = "200-205 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 79: Learn Red Mageweave Bag
	-- {spell:12079} Red Mageweave Bag
	["Learn {spell:12079}"] = "{spell:12079} öğren",
	["For 215-225: taught now, saving a trip."] = "215-225 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 81: Craft 15 Bolts of Mageweave
	["Craft 15 Bolts of Mageweave"] = "15 Bolt of Mageweave üret",
	["Parts for the shoulders; no skill points from these."] = "Omuzlukların parçaları; bunlar beceri puanı vermez.",

	-- Step 82: Craft 5 Black Mageweave Shoulders until 205
	-- {item:10027} Black Mageweave Shoulders
	["Craft 5 {item:10027} until 205"] = "205'e kadar 5 {item:10027} üret",

	-- Step 83: Get 115 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 115 Runecloths"] = "115 Runecloth edin",
	["For 23 Bolts of Runecloth."] = "23 Bolt of Runecloth için.",

	-- Step 84: Learn Bolt of Runecloth
	-- {spell:18401} Bolt of Runecloth
	["Learn {spell:18401}"] = "{spell:18401} öğren",

	-- Step 85: Craft 23 Bolts of Runecloth · keep them for the belts at 225
	["Craft 23 Bolts of Runecloth · keep them for the belts at 225"] = "23 Bolt of Runecloth üret · bunları 225'teki kemerler için sakla",
	-- {skill:197} Tailoring
	["They take {skill:197} to about 215."] = "Bunlar {skill:197} becerini yaklaşık 215'e çıkarır.",

	-- Step 87: Buy 34 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Buy 34 {item:8343}"] = "",

	-- Step 88: Get 340 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 340 {item:4338}"] = "340 {item:4338} edin",
	["For 68 Bolts of Mageweave."] = "68 Bolt of Mageweave için.",

	-- Step 90: Craft 68 Bolts of Mageweave
	["Craft 68 Bolts of Mageweave"] = "68 Bolt of Mageweave üret",
	["Parts for the bags; no skill points from these."] = "Çantaların parçaları; bunlar beceri puanı vermez.",

	-- Step 91: Learn Red Mageweave Bag
	["Taught at 200, earlier in the guide."] = "Bunu rehberde daha önce, 200'de öğrendin.",

	-- Step 92: Craft 17 Red Mageweave Bags until 225
	-- plural, as words: Red Mageweave Bags = {item:10051} Red Mageweave Bag
	["Craft 17 Red Mageweave Bags until 225"] = "225'e kadar 17 Red Mageweave Bag üret",
	["Yellow all the way; the belts next carry on."] = "Baştan sona sarı; sıradaki kemerler kaldığın yerden devam ettirir.",

	-- Step 93: Buy 24 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 24 {item:14341}"] = "",
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["For 24 Runecloth Belts."] = "",

	-- Step 94: Get 245 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 245 Runecloths"] = "245 Runecloth edin",
	["For 49 Bolts of Runecloth."] = "49 Bolt of Runecloth için.",

	-- Step 95: Learn Bolt of Runecloth
	["Taught at 205, earlier in the guide."] = "Bunu rehberde daha önce, 205'te öğrendin.",

	-- Step 96: Craft 49 Bolts of Runecloth
	["Craft 49 Bolts of Runecloth"] = "49 Bolt of Runecloth üret",
	["Parts for the belts; no skill points from these."] = "Kemerlerin parçaları; bunlar beceri puanı vermez.",

	-- Step 97: Learn Runecloth Belt
	-- {spell:18402} Runecloth Belt
	["Learn {spell:18402}"] = "{spell:18402} öğren",

	-- Step 98: Craft 24 Runecloth Belts until 240
	-- plural, as words: Runecloth Belts = {item:13856} Runecloth Belt
	["Craft 24 Runecloth Belts until 240"] = "240'a kadar 24 Runecloth Belt üret",
	["No points past 225 until Artisan is trained."] = "Artisan eğitimini almadan 225'ten sonra puan gelmez.",

	-- Step 99: Buy 11 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 11 {item:14341}"] = "",
	-- {item:13863} Runecloth Gloves
	["For 11 {item:13863}."] = "11 {item:13863} için.",

	-- Step 100: Get 220 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 220 Runecloths"] = "220 Runecloth edin",
	["For 44 Bolts of Runecloth."] = "44 Bolt of Runecloth için.",

	-- Step 101: Get 44 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 44 {item:8170}"] = "44 {item:8170} edin",

	-- Step 103: Craft 44 Bolts of Runecloth
	["Craft 44 Bolts of Runecloth"] = "44 Bolt of Runecloth üret",
	["Parts for the gloves; no skill points from these."] = "Eldivenlerin parçaları; bunlar beceri puanı vermez.",

	-- Step 104: Buy Pattern: Runecloth Gloves · Qia
	-- {item:14481} Pattern: Runecloth Gloves · {npc:11189} Qia
	["Buy {item:14481} · {npc:11189}"] = "{item:14481} satın al · {npc:11189}",
	-- {area:2255} Everlook · {zone:1452} Winterspring
	["In the {area:2255} bank building, {zone:1452}."] = "{area:2255} kasabasındaki banka binasında, {zone:1452}.",

	-- Step 105: Use Pattern: Runecloth Gloves
	-- {item:14481} Pattern: Runecloth Gloves
	["Use {item:14481}"] = "{item:14481} kullan",
	-- {item:13863} Runecloth Gloves
	["It teaches {item:13863}."] = "{item:13863} tarifini öğretir.",

	-- Step 106: Craft 11 Runecloth Gloves until 250
	-- {item:13863} Runecloth Gloves
	["Craft 11 {item:13863} until 250"] = "250'ye kadar 11 {item:13863} üret",

	-- Step 107: Buy 39 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 39 {item:14341}"] = "",
	-- {item:254123} Runecloth Cuffs
	["For 39 {item:254123}."] = "39 {item:254123} için.",

	-- Step 108: Get 975 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 975 Runecloths"] = "975 Runecloth edin",
	["For 195 Bolts of Runecloth."] = "195 Bolt of Runecloth için.",

	-- Step 109: Get 39 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 39 {item:14227}"] = "39 {item:14227} edin",

	-- Step 111: Craft 195 Bolts of Runecloth
	["Craft 195 Bolts of Runecloth"] = "195 Bolt of Runecloth üret",
	["Parts for the cuffs; no skill points from these."] = "Kollukların parçaları; bunlar beceri puanı vermez.",

	-- Step 112: Buy Pattern: Runecloth Cuffs · Pexmit
	-- {item:254124} Pattern: Runecloth Cuffs · {npc:266901} Pexmit
	["Buy {item:254124} · {npc:266901}"] = "{item:254124} satın al · {npc:266901}",
	-- {npc:266901} Pexmit · {zone:2482} Mount Hyjal
	["{npc:266901} roams {zone:2482}. It binds when picked up."] = "{npc:266901}, {zone:2482} bölgesinde dolaşır. Yerden alınınca sana bağlanır.",

	-- Step 113: Use Pattern: Runecloth Cuffs
	-- {item:254124} Pattern: Runecloth Cuffs
	["Use {item:254124}"] = "{item:254124} kullan",
	-- {item:254123} Runecloth Cuffs
	["It teaches {item:254123}."] = "{item:254123} tarifini öğretir.",

	-- Step 114: Craft 39 Runecloth Cuffs until 280
	-- {item:254123} Runecloth Cuffs
	["Craft 39 {item:254123} until 280"] = "280'e kadar 39 {item:254123} üret",

	-- Step 115: Buy Pattern: Runecloth Shoulders at the Auction House
	-- {item:14504} Pattern: Runecloth Shoulders
	["Buy {item:14504} at the Auction House"] = "Auction House'tan {item:14504} satın al",
	["A world drop: with it, the shoulders reach 300."] = "Dünyada rastgele düşer: bununla omuzluklar seni 300'e çıkarır.",
	["None listed, or too dear"] = "Satışta yok ya da çok pahalı",

	-- Step 116: Buy Pattern: Wizardweave Turban at the Auction House
	-- {item:14505} Pattern: Wizardweave Turban
	["Buy {item:14505} at the Auction House"] = "Auction House'tan {item:14505} satın al",
	["A rarer world drop: with it, the turbans reach 300."] = "Daha da nadir, dünyada rastgele düşer: bununla türbanlar seni 300'e çıkarır.",

	-- Step 117: Use Pattern: Runecloth Shoulders
	-- {item:14504} Pattern: Runecloth Shoulders
	["Use {item:14504}"] = "{item:14504} kullan",
	-- {item:13867} Runecloth Shoulders
	["It teaches {item:13867}."] = "{item:13867} tarifini öğretir.",

	-- Step 118: Use Pattern: Wizardweave Turban
	-- {item:14505} Pattern: Wizardweave Turban
	["Use {item:14505}"] = "{item:14505} kullan",
	-- {item:14130} Wizardweave Turban
	["It teaches {item:14130}."] = "{item:14130} tarifini öğretir.",

	-- Step 119: Buy 58 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 58 {item:14341}"] = "58 {item:14341} satın al",
	-- {item:13867} Runecloth Shoulders
	["For 58 {item:13867}."] = "58 {item:13867} için.",

	-- Step 120: Get 2030 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 2030 Runecloths"] = "2030 Runecloth edin",
	["For 406 Bolts of Runecloth."] = "406 Bolt of Runecloth için.",

	-- Step 121: Get 232 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 232 {item:8170}"] = "232 {item:8170} edin",

	-- Step 122: Get 116 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 116 {item:14227}"] = "116 {item:14227} edin",

	-- Step 124: Craft 406 Bolts of Runecloth
	["Craft 406 Bolts of Runecloth"] = "406 Bolt of Runecloth üret",

	-- Step 125: Craft 58 Runecloth Shoulders until 300
	-- {item:13867} Runecloth Shoulders
	["Craft 58 {item:13867} until 300"] = "300'e kadar 58 {item:13867} üret",

	-- Step 126: Buy 58 Rune Thread
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["For 58 Wizardweave Turbans."] = "58 Wizardweave Turban için.",

	-- Step 127: Get 1740 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 1740 Runecloths"] = "1740 Runecloth edin",
	["For 348 Bolts of Runecloth."] = "348 Bolt of Runecloth için.",

	-- Step 128: Get 58 Star Ruby
	-- {item:7910} Star Ruby
	["Get 58 {item:7910}"] = "58 {item:7910} edin",

	-- Step 129: Get 232 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 232 {item:11176} · Disenchant: Professions tab (K by default)"] = "232 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 131: Craft 348 Bolts of Runecloth
	["Craft 348 Bolts of Runecloth"] = "348 Bolt of Runecloth üret",
	["Parts for the turbans; no skill points from these."] = "Türbanların parçaları; bunlar beceri puanı vermez.",

	-- Step 132: Craft 58 Wizardweave Turbans until 300
	-- plural, as words: Wizardweave Turbans = {item:14130} Wizardweave Turban
	["Craft 58 Wizardweave Turbans until 300"] = "300'e kadar 58 Wizardweave Turban üret",

	-- Step 133: Buy 31 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 31 {item:14341}"] = "31 {item:14341} satın al",
	-- {item:254123} Runecloth Cuffs
	["For 31 {item:254123}."] = "31 {item:254123} için.",

	-- Step 134: Get 775 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 775 Runecloths"] = "775 Runecloth edin",
	["For 155 Bolts of Runecloth."] = "155 Bolt of Runecloth için.",

	-- Step 135: Get 31 Ironweb Spider Silk
	-- {item:14227} Ironweb Spider Silk
	["Get 31 {item:14227}"] = "31 {item:14227} edin",

	-- Step 137: Craft 155 Bolts of Runecloth
	["Craft 155 Bolts of Runecloth"] = "155 Bolt of Runecloth üret",
	["Parts for the last cuffs; no skill points from these."] = "Son kollukların parçaları; bunlar beceri puanı vermez.",

	-- Step 139: Use Pattern: Runecloth Cuffs
	["Taught at 250, earlier in the guide."] = "Bunu rehberde daha önce, 250'de öğrendin.",

	-- Step 140: Craft 31 Runecloth Cuffs until 290
	-- {item:254123} Runecloth Cuffs
	["Craft 31 {item:254123} until 290"] = "290'a kadar 31 {item:254123} üret",
	["Then only the two Auction House patterns reach 300."] = "Bundan sonra seni 300'e yalnızca Auction House'tan alınan iki desen çıkarır.",
}
