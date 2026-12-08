-- Turkish (trTR): the guide forever/professions/first-aid (forever/professions/first-aid.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn First Aid
	-- {skill:129} First Aid
	["Learn {skill:129}"] = "{skill:129} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Get 144 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 144 {item:2589}"] = "144 {item:2589} edin",
	-- plural, as words: Linen Bandages = {item:1251} Linen Bandage · Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["For 50 Linen Bandages and 47 Heavy Linen Bandages."] = "50 Linen Bandage ve 47 Heavy Linen Bandage için.",

	-- Step 3: Craft 50 Linen Bandages until 40
	-- plural, as words: Linen Bandages = {item:1251} Linen Bandage
	["Craft 50 Linen Bandages until 40"] = "40'a kadar 50 Linen Bandage üret",

	-- Step 4: Learn Heavy Linen Bandage
	-- {spell:3276} Heavy Linen Bandage
	["Learn {spell:3276}"] = "{spell:3276} öğren",

	-- Step 5: Craft 47 Heavy Linen Bandages until 75
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["Craft 47 Heavy Linen Bandages until 75"] = "75'e kadar 47 Heavy Linen Bandage üret",

	-- Step 6: Get 26 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 26 {item:2589}"] = "26 {item:2589} edin",
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["For 13 Heavy Linen Bandages."] = "13 Heavy Linen Bandage için.",

	-- Step 7: Train Journeyman First Aid
	-- {skill:129} First Aid
	["Train Journeyman {skill:129}"] = "Journeyman {skill:129} eğitimini al",

	-- Step 8: Learn Heavy Linen Bandage
	["Taught at 40, earlier in the guide."] = "Bunu rehberde daha önce, 40'ta öğrendin.",

	-- Step 9: Craft 13 Heavy Linen Bandages until 80
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["Craft 13 Heavy Linen Bandages until 80"] = "80'e kadar 13 Heavy Linen Bandage üret",

	-- Step 10: Get 154 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 154 {item:2592}"] = "154 {item:2592} edin",
	-- plural, as words: Wool Bandages = {spell:3277} Wool Bandage · Heavy Wool Bandages = {spell:3278} Heavy Wool Bandage
	["For 52 Wool Bandages and 51 Heavy Wool Bandages."] = "52 Wool Bandage ve 51 Heavy Wool Bandage için.",

	-- Step 11: Learn Wool Bandage
	-- {spell:3277} Wool Bandage
	["Learn {spell:3277}"] = "{spell:3277} öğren",

	-- Step 12: Craft 52 Wool Bandages until 115
	-- plural, as words: Wool Bandages = {spell:3277} Wool Bandage
	["Craft 52 Wool Bandages until 115"] = "115'e kadar 52 Wool Bandage üret",

	-- Step 13: Learn Heavy Wool Bandage
	-- {spell:3278} Heavy Wool Bandage
	["Learn {spell:3278}"] = "{spell:3278} öğren",

	-- Step 14: Craft 51 Heavy Wool Bandages until 150
	-- plural, as words: Heavy Wool Bandages = {spell:3278} Heavy Wool Bandage
	["Craft 51 Heavy Wool Bandages until 150"] = "150'ye kadar 51 Heavy Wool Bandage üret",

	-- Step 15: Get 132 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 132 {item:4306}"] = "132 {item:4306} edin",
	-- plural, as words: Silk Bandages = {item:6450} Silk Bandage · Heavy Silk Bandages = {item:6451} Heavy Silk Bandage
	["For 44 Silk Bandages and 44 Heavy Silk Bandages."] = "44 Silk Bandage ve 44 Heavy Silk Bandage için.",

	-- Step 16: Learn Silk Bandage
	-- {spell:7928} Silk Bandage
	["Learn {spell:7928}"] = "{spell:7928} öğren",
	["The trainers teach it, not the book's seller."] = "Bunu kitabın satıcısı değil, eğitmenler öğretir.",

	-- Step 17: Buy Expert First Aid - Under Wraps · Deneb Walker
	-- {item:16084} Expert First Aid - Under Wraps · {npc:2805} Deneb Walker
	["Buy {item:16084} · {npc:2805}"] = "{item:16084} satın al · {npc:2805}",

	-- Step 18: Buy Expert First Aid - Under Wraps · Balai Lok'Wein
	-- {item:16084} Expert First Aid - Under Wraps · {npc:13476} Balai Lok'Wein
	["Buy {item:16084} · {npc:13476}"] = "{item:16084} satın al · {npc:13476}",

	-- Step 19: Read Expert First Aid - Under Wraps
	-- {item:16084} Expert First Aid - Under Wraps
	["Read {item:16084}"] = "{item:16084} oku",
	-- {skill:129} First Aid
	["It teaches Expert {skill:129} from your bags."] = "Çantandan okununca Expert {skill:129} öğretir.",

	-- Step 20: Buy Manual: Heavy Silk Bandage · Deneb Walker
	-- {item:16112} Manual: Heavy Silk Bandage · {npc:2805} Deneb Walker
	["Buy {item:16112} · {npc:2805}"] = "{item:16112} satın al · {npc:2805}",

	-- Step 21: Buy Manual: Heavy Silk Bandage · Balai Lok'Wein
	-- {item:16112} Manual: Heavy Silk Bandage · {npc:13476} Balai Lok'Wein
	["Buy {item:16112} · {npc:13476}"] = "{item:16112} satın al · {npc:13476}",

	-- Step 22: Buy Manual: Mageweave Bandage · Deneb Walker
	-- {item:16113} Manual: Mageweave Bandage · {npc:2805} Deneb Walker
	["Buy {item:16113} · {npc:2805}"] = "{item:16113} satın al · {npc:2805}",

	-- Step 23: Buy Manual: Mageweave Bandage · Balai Lok'Wein
	-- {item:16113} Manual: Mageweave Bandage · {npc:13476} Balai Lok'Wein
	["Buy {item:16113} · {npc:13476}"] = "{item:16113} satın al · {npc:13476}",

	-- Step 24: Craft 44 Silk Bandages until 180
	-- plural, as words: Silk Bandages = {item:6450} Silk Bandage
	["Craft 44 Silk Bandages until 180"] = "180'e kadar 44 Silk Bandage üret",

	-- Step 25: Use Manual: Heavy Silk Bandage
	-- {item:16112} Manual: Heavy Silk Bandage
	["Use {item:16112}"] = "{item:16112} kullan",
	-- {item:6451} Heavy Silk Bandage
	["It teaches {item:6451}."] = "{item:6451} tarifini öğretir.",

	-- Step 26: Craft 44 Heavy Silk Bandages until 210
	-- plural, as words: Heavy Silk Bandages = {item:6451} Heavy Silk Bandage
	["Craft 44 Heavy Silk Bandages until 210"] = "210'a kadar 44 Heavy Silk Bandage üret",

	-- Step 27: Get 19 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 19 {item:4338}"] = "19 {item:4338} edin",
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["For 19 Mageweave Bandages."] = "19 Mageweave Bandage için.",

	-- Step 30: Use Manual: Mageweave Bandage
	-- {item:16113} Manual: Mageweave Bandage
	["Use {item:16113}"] = "{item:16113} kullan",
	-- {item:8544} Mageweave Bandage
	["It teaches {item:8544}."] = "{item:8544} tarifini öğretir.",

	-- Step 31: Craft 19 Mageweave Bandages until 225
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["Craft 19 Mageweave Bandages until 225"] = "225'e kadar 19 Mageweave Bandage üret",

	-- Step 32: Get 86 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 86 {item:4338}"] = "86 {item:4338} edin",
	["For the crafts to 260."] = "260'a kadarki üretimler için.",

	-- Step 33: Reach level 35
	["Reach level 35"] = "35. seviyeye ulaş",
	-- {quest:6622} Triage
	["{quest:6622} asks for level 35."] = "{quest:6622} görevi 35. seviye ister.",

	-- Step 34: Accept Triage
	-- {quest:6624} Triage
	["Accept {quest:6624}"] = "{quest:6624} görevini al",

	-- Step 35: Complete Triage
	-- {quest:6624} Triage
	["Complete {quest:6624}"] = "{quest:6624} görevini tamamla",
	["His bandages, not yours: 15 saved wins, 6 deaths fail."] = "Kendi sargıların değil, onun verdikleri kullanılır: 15 yaralıyı kurtarırsan kazanırsın, 6 ölümde görev başarısız olur.",

	-- Step 36: Hand in Triage
	-- {quest:6624} Triage
	["Hand in {quest:6624}"] = "{quest:6624} görevini teslim et",
	-- {skill:129} First Aid
	["It teaches Artisan {skill:129}."] = "Artisan {skill:129} öğretir.",

	-- Step 37: Accept Triage
	-- {quest:6622} Triage
	["Accept {quest:6622}"] = "{quest:6622} görevini al",

	-- Step 38: Complete Triage
	-- {quest:6622} Triage
	["Complete {quest:6622}"] = "{quest:6622} görevini tamamla",

	-- Step 39: Hand in Triage
	-- {quest:6622} Triage
	["Hand in {quest:6622}"] = "{quest:6622} görevini teslim et",

	-- Step 42: Use Manual: Mageweave Bandage
	["Taught at 210, earlier in the guide."] = "Bunu rehberde daha önce, 210'da öğrendin.",

	-- Step 43: Craft 26 Mageweave Bandages until 240
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["Craft 26 Mageweave Bandages until 240"] = "240'a kadar 26 Mageweave Bandage üret",
	["The doctor teaches the next ones at 240, 260 and 290."] = "Doktor sonrakileri 240, 260 ve 290'da öğretir.",

	-- Step 44: Learn Heavy Mageweave Bandage
	-- {spell:10841} Heavy Mageweave Bandage
	["Learn {spell:10841}"] = "{spell:10841} öğren",

	-- Step 45: Craft 30 Heavy Mageweave Bandages until 260
	-- plural, as words: Heavy Mageweave Bandages = {item:8545} Heavy Mageweave Bandage
	["Craft 30 Heavy Mageweave Bandages until 260"] = "260'a kadar 30 Heavy Mageweave Bandage üret",

	-- Step 46: Get 71 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 71 Runecloths"] = "71 Runecloth edin",
	["For the crafts to 300."] = "300'e kadarki üretimler için.",

	-- Step 47: Learn Runecloth Bandage
	-- {spell:18629} Runecloth Bandage
	["Learn {spell:18629}"] = "{spell:18629} öğren",

	-- Step 48: Craft 47 Runecloth Bandages until 290
	-- plural, as words: Runecloth Bandages = {item:14529} Runecloth Bandage
	["Craft 47 Runecloth Bandages until 290"] = "290'a kadar 47 Runecloth Bandage üret",

	-- Step 49: Learn Heavy Runecloth Bandage
	-- {spell:18630} Heavy Runecloth Bandage
	["Learn {spell:18630}"] = "{spell:18630} öğren",

	-- Step 50: Craft 12 Heavy Runecloth Bandages until 300
	-- plural, as words: Heavy Runecloth Bandages = {item:14530} Heavy Runecloth Bandage
	["Craft 12 Heavy Runecloth Bandages until 300"] = "300'e kadar 12 Heavy Runecloth Bandage üret",
}
