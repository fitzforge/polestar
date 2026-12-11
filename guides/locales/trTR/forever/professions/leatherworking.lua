-- Turkish (trTR): the guide forever/professions/leatherworking (forever/professions/leatherworking.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Leatherworking
	-- {skill:165} Leatherworking
	["Learn {skill:165}"] = "{skill:165} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Buy 10 Salt
	["Buy 10 Salt"] = "10 Salt satın al",
	-- plural, as words: Cured Light Hides = {spell:3816} Cured Light Hide
	["For 10 Cured Light Hides."] = "10 Cured Light Hide için.",

	-- Step 3: Buy 40 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 40 {item:2320}"] = "40 {item:2320} satın al",
	-- {spell:3756} Embossed Leather Gloves
	["For 20 {spell:3756}."] = "20 kez {spell:3756} için.",

	-- Step 4: Get 105 Ruined Leather Scraps
	-- {item:2934} Ruined Leather Scraps
	["Get 105 {item:2934}"] = "105 {item:2934} edin",
	-- {item:2318} Light Leather
	["For 35 {item:2318}."] = "35 {item:2318} için.",

	-- Step 5: Craft 35 Light Leather · keep it for the gloves
	-- {item:2318} Light Leather
	["Craft 35 {item:2318} · keep it for the gloves"] = "35 {item:2318} üret · eldivenler için sakla",
	-- {skill:165} Leatherworking
	["They take {skill:165} to about 30."] = "Bunlar {skill:165} becerini yaklaşık 30'a çıkarır.",

	-- Step 7: Get 10 Light Hides
	-- plural, as words: Light Hides = {item:783} Light Hide
	["Get 10 Light Hides"] = "10 Light Hide edin",

	-- Step 8: Learn Cured Light Hide
	-- {spell:3816} Cured Light Hide
	["Learn {spell:3816}"] = "{spell:3816} öğren",

	-- Step 9: Craft 10 Cured Light Hides · keep them for the pants at 70
	-- plural, as words: Cured Light Hides = {spell:3816} Cured Light Hide
	["Craft 10 Cured Light Hides · keep them for the pants at 70"] = "10 Cured Light Hide üret · bunları 70'teki pantolonlar için sakla",
	-- {skill:165} Leatherworking
	["They take {skill:165} to about 40."] = "Bunlar {skill:165} becerini yaklaşık 40'a çıkarır.",

	-- Step 11: Get 25 Light Leather
	-- {item:2318} Light Leather
	["Get 25 {item:2318}"] = "25 {item:2318} edin",
	-- {spell:3756} Embossed Leather Gloves
	["For 20 {spell:3756}; your 35 count too."] = "",

	-- Step 12: Learn Embossed Leather Gloves
	-- {spell:3756} Embossed Leather Gloves
	["Learn {spell:3756}"] = "{spell:3756} öğren",

	-- Step 13: Craft 20 Embossed Leather Gloves until 60
	-- {spell:3756} Embossed Leather Gloves
	["Craft 20 {spell:3756} until 60"] = "60'a kadar 20 kez {spell:3756} yap",

	-- Step 14: Buy 84 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 84 {item:2320}"] = "84 {item:2320} satın al",
	["For the crafts to 150."] = "150'ye kadarki üretimler için.",

	-- Step 15: Buy 95 Salt
	["Buy 95 Salt"] = "95 Salt satın al",
	-- plural, as words: Cured Medium Hides = {spell:3817} Cured Medium Hide · Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["For 20 Cured Medium Hides and 25 Cured Heavy Hides."] = "20 Cured Medium Hide ve 25 Cured Heavy Hide için.",

	-- Step 16: Buy 72 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 72 {item:2321}"] = "72 {item:2321} satın al",

	-- Step 17: Buy 20 Gray Dye
	-- {item:4340} Gray Dye
	["Buy 20 {item:4340}"] = "20 {item:4340} satın al",
	-- plural, as words: Dark Leather Belts = {spell:3766} Dark Leather Belt
	["For 20 Dark Leather Belts."] = "20 Dark Leather Belt için.",

	-- Step 18: Get 90 Light Leather
	-- {item:2318} Light Leather
	["Get 90 {item:2318}"] = "90 {item:2318} edin",
	["For the crafts to 80."] = "80'e kadarki üretimler için.",

	-- Step 19: Train Journeyman Leatherworking
	-- {skill:165} Leatherworking
	["Train Journeyman {skill:165}"] = "Journeyman {skill:165} eğitimini al",

	-- Step 20: Learn Embossed Leather Pants
	-- {spell:3759} Embossed Leather Pants
	["Learn {spell:3759}"] = "{spell:3759} öğren",
	["For 70-80: taught now, saving a trip."] = "70-80 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 21: Learn Fine Leather Belt
	-- {spell:3763} Fine Leather Belt
	["Learn {spell:3763}"] = "{spell:3763} öğren",
	["For 95-105: taught now, saving a trip."] = "95-105 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 22: Learn Embossed Leather Gloves
	["Taught at 40, earlier in the guide."] = "Bunu rehberde daha önce, 40'ta öğrendin.",

	-- Step 23: Craft 10 Embossed Leather Gloves until 70
	-- {spell:3756} Embossed Leather Gloves
	["Craft 10 {spell:3756} until 70"] = "70'e kadar 10 kez {spell:3756} yap",

	-- Step 24: Get 10 Light Hides
	-- plural, as words: Cured Light Hides = {spell:3816} Cured Light Hide
	["For 10 Cured Light Hides, if yours are gone."] = "",

	-- Step 26: Learn Cured Light Hide
	["Taught at 30, earlier in the guide."] = "",

	-- Step 27: Craft 10 Cured Light Hides
	-- plural, as words: Cured Light Hides = {spell:3816} Cured Light Hide
	["Craft 10 Cured Light Hides"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 28: Craft 10 Embossed Leather Pants until 80
	-- {spell:3759} Embossed Leather Pants
	["Craft 10 {spell:3759} until 80"] = "80'e kadar 10 kez {spell:3759} yap",
	["No points past 75 until Journeyman is trained."] = "Journeyman öğrenilene kadar 75'ten sonra puan gelmez.",

	-- Step 29: Buy 20 Salt
	["Buy 20 Salt"] = "",
	-- plural, as words: Cured Medium Hides = {spell:3817} Cured Medium Hide
	["For 20 Cured Medium Hides."] = "20 Cured Medium Hide için.",

	-- Step 30: Get 20 Medium Hides
	-- plural, as words: Medium Hides = {item:4232} Medium Hide
	["Get 20 Medium Hides"] = "20 Medium Hide edin",

	-- Step 31: Learn Cured Medium Hide
	-- {spell:3817} Cured Medium Hide
	["Learn {spell:3817}"] = "{spell:3817} öğren",

	-- Step 32: Craft 20 Cured Medium Hides · keep them for the belts at 105
	-- plural, as words: Cured Medium Hides = {spell:3817} Cured Medium Hide
	["Craft 20 Cured Medium Hides · keep them for the belts at 105"] = "20 Cured Medium Hide üret · bunları 105'teki kemerler için sakla",
	-- {skill:165} Leatherworking
	["They take {skill:165} to about 95."] = "Bunlar {skill:165} becerini yaklaşık 95'e çıkarır.",

	-- Step 33: Buy 44 Coarse Thread
	-- {item:2320} Coarse Thread
	["Buy 44 {item:2320}"] = "",
	-- plural, as words: Fine Leather Belts = {spell:3763} Fine Leather Belt
	["For 22 Fine Leather Belts."] = "22 Fine Leather Belt için.",

	-- Step 34: Get 132 Light Leather
	-- {item:2318} Light Leather
	["Get 132 {item:2318}"] = "132 {item:2318} edin",

	-- Step 35: Learn Fine Leather Belt
	["Taught at 60, earlier in the guide."] = "Bunu rehberde daha önce, 60'ta öğrendin.",

	-- Step 36: Craft 22 Fine Leather Belts · keep 20 for the Dark Leather Belts
	-- plural, as words: Fine Leather Belts = {spell:3763} Fine Leather Belt · Dark Leather Belts = {spell:3766} Dark Leather Belt
	["Craft 22 Fine Leather Belts · keep 20 for the Dark Leather Belts"] = "22 Fine Leather Belt üret · 20 tanesini Dark Leather Belt'ler için sakla",
	-- {skill:165} Leatherworking
	["They take {skill:165} to about 105."] = "Bunlar {skill:165} becerini yaklaşık 105'e çıkarır.",

	-- Step 37: Buy 40 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 40 {item:2321}"] = "40 {item:2321} satın al",

	-- Step 39: Get 20 Medium Hides
	-- plural, as words: Cured Medium Hides = {spell:3817} Cured Medium Hide
	["For 20 Cured Medium Hides, if yours are gone."] = "",

	-- Step 41: Learn Cured Medium Hide
	["Taught at 80, earlier in the guide."] = "",

	-- Step 42: Craft 20 Cured Medium Hides
	-- plural, as words: Cured Medium Hides = {spell:3817} Cured Medium Hide
	["Craft 20 Cured Medium Hides"] = "",

	-- Step 43: Get 120 Light Leather
	-- {item:2318} Light Leather
	["Get 120 {item:2318}"] = "",
	-- plural, as words: Fine Leather Belts = {spell:3763} Fine Leather Belt
	["For 20 Fine Leather Belts, if yours are gone."] = "",

	-- Step 46: Craft 20 Fine Leather Belts
	-- plural, as words: Fine Leather Belts = {spell:3763} Fine Leather Belt
	["Craft 20 Fine Leather Belts"] = "",

	-- Step 47: Learn Dark Leather Belt
	-- {spell:3766} Dark Leather Belt
	["Learn {spell:3766}"] = "{spell:3766} öğren",

	-- Step 48: Craft 20 Dark Leather Belts until 125
	-- plural, as words: Dark Leather Belts = {spell:3766} Dark Leather Belt
	["Craft 20 Dark Leather Belts until 125"] = "125'e kadar 20 Dark Leather Belt üret",

	-- Step 49: Get 40 Medium Leather
	-- {item:2319} Medium Leather
	["Get 40 {item:2319}"] = "40 {item:2319} edin",
	-- {item:4234} Heavy Leather
	["For 8 {item:4234}."] = "8 {item:4234} için.",

	-- Step 50: Learn Heavy Leather
	-- {spell:20649} Heavy Leather
	["Learn {spell:20649}"] = "{spell:20649} öğren",

	-- Step 51: Learn Cured Heavy Hide
	-- {spell:3818} Cured Heavy Hide
	["Learn {spell:3818}"] = "{spell:3818} öğren",
	["For 130-143: taught now, saving a trip."] = "130-143 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 52: Learn Hillman's Leather Gloves
	-- {spell:3764} Hillman's Leather Gloves
	["Learn {spell:3764}"] = "{spell:3764} öğren",
	["For 143-150: taught now, saving a trip."] = "143-150 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 53: Craft 8 Heavy Leather · keep it for the shoulders at 150
	-- {item:4234} Heavy Leather
	["Craft 8 {item:4234} · keep it for the shoulders at 150"] = "8 {item:4234} üret · 150'deki omuzluklar için sakla",
	-- {skill:165} Leatherworking
	["They take {skill:165} to about 130."] = "Bunlar {skill:165} becerini yaklaşık 130'a çıkarır.",

	-- Step 54: Buy 75 Salt
	["Buy 75 Salt"] = "",
	-- plural, as words: Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["For 25 Cured Heavy Hides."] = "25 Cured Heavy Hide için.",

	-- Step 55: Get 25 Heavy Hides
	-- plural, as words: Heavy Hides = {item:4235} Heavy Hide
	["Get 25 Heavy Hides"] = "25 Heavy Hide edin",

	-- Step 56: Learn Cured Heavy Hide
	["Taught at 125, earlier in the guide."] = "Bunu rehberde daha önce, 125'te öğrendin.",

	-- Step 57: Craft 25 Cured Heavy Hides · keep them for the shoulders and gloves
	-- plural, as words: Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["Craft 25 Cured Heavy Hides · keep them for the shoulders and gloves"] = "25 Cured Heavy Hide üret · bunları omuzluklar ve eldivenler için sakla",
	-- {skill:165} Leatherworking
	["They take {skill:165} to about 143."] = "Bunlar {skill:165} becerini yaklaşık 143'e çıkarır.",

	-- Step 58: Buy 32 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 32 {item:2321}"] = "",
	-- {spell:3764} Hillman's Leather Gloves
	["For 8 {spell:3764}."] = "8 kez {spell:3764} için.",

	-- Step 59: Get 112 Medium Leather
	-- {item:2319} Medium Leather
	["Get 112 {item:2319}"] = "112 {item:2319} edin",

	-- Step 61: Craft 8 Hillman's Leather Gloves until 150
	-- {spell:3764} Hillman's Leather Gloves
	["Craft 8 {spell:3764} until 150"] = "150'ye kadar 8 kez {spell:3764} yap",

	-- Step 62: Buy 50 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 50 {item:2321}"] = "50 {item:2321} satın al",
	-- {item:5964} Barbaric Shoulders · {item:5739} Barbaric Harness
	["For 15 {item:5964} and 10 {item:5739}."] = "15 {item:5964} ve 10 {item:5739} için.",

	-- Step 63: Buy 54 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 54 {item:4291}"] = "54 {item:4291} satın al",
	-- {item:5966} Guardian Gloves
	-- plural, as words: Nightscape Headbands = {item:8176} Nightscape Headband
	["For 10 {item:5966} and 22 Nightscape Headbands."] = "10 {item:5966} ve 22 Nightscape Headband için.",

	-- Step 64: Get 152 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 152 {item:4234}"] = "152 {item:4234} edin",
	-- {item:5964} Barbaric Shoulders · {item:5966} Guardian Gloves
	["For 15 {item:5964} and 10 {item:5966}."] = "15 {item:5964} ve 10 {item:5966} için.",

	-- Step 65: Train Expert Leatherworking
	-- {skill:165} Leatherworking
	["Train Expert {skill:165}"] = "Expert {skill:165} eğitimini al",

	-- Step 66: Learn Barbaric Shoulders
	-- {spell:7151} Barbaric Shoulders
	["Learn {spell:7151}"] = "{spell:7151} öğren",

	-- Step 67: Get 15 Heavy Hides
	-- plural, as words: Heavy Hides = {item:4235} Heavy Hide
	["Get 15 Heavy Hides"] = "",
	-- plural, as words: Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["For 15 Cured Heavy Hides, if yours are gone."] = "",

	-- Step 68: Buy 45 Salt
	["Buy 45 Salt"] = "",

	-- Step 70: Craft 15 Cured Heavy Hides
	-- plural, as words: Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["Craft 15 Cured Heavy Hides"] = "",

	-- Step 71: Craft 15 Barbaric Shoulders until 165
	-- {item:5964} Barbaric Shoulders
	["Craft 15 {item:5964} until 165"] = "165'e kadar 15 {item:5964} üret",

	-- Step 72: Get 10 Heavy Hides
	-- plural, as words: Heavy Hides = {item:4235} Heavy Hide
	["Get 10 Heavy Hides"] = "",
	-- plural, as words: Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["For 10 Cured Heavy Hides, if yours are gone."] = "",

	-- Step 73: Buy 30 Salt
	["Buy 30 Salt"] = "",

	-- Step 75: Craft 10 Cured Heavy Hides
	-- plural, as words: Cured Heavy Hides = {spell:3818} Cured Heavy Hide
	["Craft 10 Cured Heavy Hides"] = "",

	-- Step 76: Learn Guardian Gloves
	-- {spell:7156} Guardian Gloves
	["Learn {spell:7156}"] = "{spell:7156} öğren",

	-- Step 77: Learn Barbaric Harness
	-- {spell:6661} Barbaric Harness
	["Learn {spell:6661}"] = "{spell:6661} öğren",
	["For 175-185: taught now, saving a trip."] = "175-185 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 78: Craft 10 Guardian Gloves until 175
	-- {item:5966} Guardian Gloves
	["Craft 10 {item:5966} until 175"] = "175'e kadar 10 {item:5966} üret",
	["Orange to 185: they can stand in for the harness."] = "185'e kadar turuncu: koşumun yerine bunlar da olur.",

	-- Step 79: Buy 20 Fine Thread
	-- {item:2321} Fine Thread
	["Buy 20 {item:2321}"] = "",
	-- {item:5739} Barbaric Harness
	["For 10 {item:5739}."] = "10 {item:5739} için.",

	-- Step 80: Get 140 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 140 {item:4234}"] = "140 {item:4234} edin",

	-- Step 81: Get 10 Iron Buckles
	-- plural, as words: Iron Buckles = {item:7071} Iron Buckle
	["Get 10 Iron Buckles"] = "10 Iron Buckle edin",

	-- Step 82: Learn Barbaric Harness
	["Taught at 165, earlier in the guide."] = "Bunu rehberde daha önce, 165'te öğrendin.",

	-- Step 83: Craft 10 Barbaric Harness until 185
	-- {item:5739} Barbaric Harness
	["Craft 10 {item:5739} until 185"] = "185'e kadar 10 {item:5739} üret",

	-- Step 84: Buy 44 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 44 {item:4291}"] = "",
	-- plural, as words: Nightscape Headbands = {item:8176} Nightscape Headband
	["For 22 Nightscape Headbands."] = "22 Nightscape Headband için.",

	-- Step 85: Get 110 Thick Leather
	-- {item:4304} Thick Leather
	["Get 110 {item:4304}"] = "110 {item:4304} edin",

	-- Step 86: Learn Nightscape Headband
	-- {spell:10507} Nightscape Headband
	["Learn {spell:10507}"] = "{spell:10507} öğren",

	-- Step 87: Craft 22 Nightscape Headbands until 205
	-- plural, as words: Nightscape Headbands = {item:8176} Nightscape Headband
	["Craft 22 Nightscape Headbands until 205"] = "205'e kadar 22 Nightscape Headband üret",

	-- Step 88: Buy 144 Silken Thread
	-- {item:4291} Silken Thread
	["Buy 144 {item:4291}"] = "144 {item:4291} satın al",
	-- {item:8193} Nightscape Pants
	["For 36 {item:8193}."] = "36 {item:8193} için.",

	-- Step 89: Buy 36 Black Dye
	-- {item:2325} Black Dye
	["Buy 36 {item:2325}"] = "36 {item:2325} satın al",
	-- {item:15083} Wicked Leather Gauntlets
	["For 36 {item:15083}."] = "36 {item:15083} için.",

	-- Step 90: Buy 85 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 85 {item:14341}"] = "85 {item:14341} satın al",
	["For the crafts to 300."] = "300'e kadarki üretimler için.",

	-- Step 91: Get 504 Thick Leather
	-- {item:4304} Thick Leather
	["Get 504 {item:4304}"] = "504 {item:4304} edin",

	-- Step 92: Train Artisan Leatherworking
	-- {skill:165} Leatherworking
	["Train Artisan {skill:165}"] = "Artisan {skill:165} eğitimini al",

	-- Step 93: Learn Nightscape Pants
	-- {spell:10548} Nightscape Pants
	["Learn {spell:10548}"] = "{spell:10548} öğren",

	-- Step 94: Craft 36 Nightscape Pants until 235
	-- {item:8193} Nightscape Pants
	["Craft 36 {item:8193} until 235"] = "235'e kadar 36 {item:8193} üret",
	["No points past 225 until Artisan is trained."] = "Artisan eğitimini almadan 225'ten sonra puan gelmez.",

	-- Step 95: Choose your specialisation
	["Choose your specialisation"] = "Uzmanlığını seç",
	["Mail for hunters and shamans"] = "Hunter'lar ve Shaman'lar için mail zırh",
	["Fire and nature resistance"] = "Ateş ve doğa direnci",
	-- {item:8345} Wolfshead Helm
	["Druid leather, {item:8345}"] = "Druid deri zırhları, {item:8345}",
	["Not now"] = "Şimdi değil",
	-- {skill:165} Leatherworking
	["Final once you finish its quest. Unlearning {skill:165} resets it."] = "Görevini bitirince seçimin kesinleşir. {skill:165} mesleğini unutursan sıfırlanır.",

	-- Step 96: Reach level 40
	["Reach level 40"] = "40. seviyeye ulaş",
	["The quests ask for level 40."] = "Görevler 40. seviye ister.",

	-- Step 97: Accept Dragonscale Leatherworking
	-- {quest:5141} Dragonscale Leatherworking
	["Accept {quest:5141}"] = "{quest:5141} görevini al",

	-- Step 98: Accept Dragonscale Leatherworking
	-- {quest:5145} Dragonscale Leatherworking
	["Accept {quest:5145}"] = "{quest:5145} görevini al",

	-- Step 99: Get 1 Pattern: Tough Scorpid Breastplate
	-- {item:8395} Pattern: Tough Scorpid Breastplate
	["Get 1 {item:8395}"] = "1 {item:8395} edin",

	-- Step 100: Get 1 Pattern: Tough Scorpid Gloves
	-- {item:8398} Pattern: Tough Scorpid Gloves
	["Get 1 {item:8398}"] = "1 {item:8398} edin",

	-- Step 101: Get 36 Thick Leather
	-- {item:4304} Thick Leather
	["Get 36 {item:4304}"] = "36 {item:4304} edin",
	-- plural, as words: Tough Scorpid Breastplates = {item:8203} Tough Scorpid Breastplate
	["For 2 Tough Scorpid Breastplates."] = "2 Tough Scorpid Breastplate için.",

	-- Step 102: Get 40 Scorpid Scales
	-- plural, as words: Scorpid Scales = {item:8154} Scorpid Scale
	["Get 40 Scorpid Scales"] = "40 Scorpid Scale edin",

	-- Step 103: Get 12 Silken Thread
	-- {item:4291} Silken Thread
	["Get 12 {item:4291}"] = "12 {item:4291} edin",

	-- Step 104: Use Pattern: Tough Scorpid Breastplate
	-- {item:8395} Pattern: Tough Scorpid Breastplate
	["Use {item:8395}"] = "{item:8395} kullan",

	-- Step 105: Craft 2 Tough Scorpid Breastplates
	-- plural, as words: Tough Scorpid Breastplates = {item:8203} Tough Scorpid Breastplate
	["Craft 2 Tough Scorpid Breastplates"] = "2 Tough Scorpid Breastplate üret",

	-- Step 106: Use Pattern: Tough Scorpid Gloves
	-- {item:8398} Pattern: Tough Scorpid Gloves
	["Use {item:8398}"] = "{item:8398} kullan",

	-- Step 107: Craft 2 Tough Scorpid Gloves
	-- {item:8204} Tough Scorpid Gloves
	["Craft 2 {item:8204}"] = "2 {item:8204} üret",

	-- Step 108: Get 10 Worn Dragonscales
	-- plural, as words: Worn Dragonscales = {item:8165} Worn Dragonscale
	["Get 10 Worn Dragonscales"] = "10 Worn Dragonscale edin",
	-- {quest:5141} Dragonscale Leatherworking
	["For {quest:5141}."] = "{quest:5141} görevi için.",

	-- Step 109: Hand in Dragonscale Leatherworking
	-- {quest:5141} Dragonscale Leatherworking
	["Hand in {quest:5141}"] = "{quest:5141} görevini teslim et",

	-- Step 110: Hand in Dragonscale Leatherworking
	-- {quest:5145} Dragonscale Leatherworking
	["Hand in {quest:5145}"] = "{quest:5145} görevini teslim et",

	-- Step 112: Accept Elemental Leatherworking
	-- {quest:5144} Elemental Leatherworking
	["Accept {quest:5144}"] = "{quest:5144} görevini al",

	-- Step 113: Accept Elemental Leatherworking
	-- {quest:5146} Elemental Leatherworking
	["Accept {quest:5146}"] = "{quest:5146} görevini al",

	-- Step 114: Get 2 Hearts of Fire
	["Get 2 Hearts of Fire"] = "2 Heart of Fire edin",
	-- {quest:5144} Elemental Leatherworking
	["For {quest:5144}."] = "{quest:5144} görevi için.",

	-- Step 115: Get 2 Globes of Water
	["Get 2 Globes of Water"] = "2 Globe of Water edin",

	-- Step 116: Get 2 Cores of Earth
	["Get 2 Cores of Earth"] = "2 Core of Earth edin",

	-- Step 117: Get 2 Breaths of Wind
	["Get 2 Breaths of Wind"] = "2 Breath of Wind edin",

	-- Step 118: Hand in Elemental Leatherworking
	-- {quest:5144} Elemental Leatherworking
	["Hand in {quest:5144}"] = "{quest:5144} görevini teslim et",

	-- Step 119: Hand in Elemental Leatherworking
	-- {quest:5146} Elemental Leatherworking
	["Hand in {quest:5146}"] = "{quest:5146} görevini teslim et",

	-- Step 120: Accept Wild Leather Armor
	-- {quest:2847} Wild Leather Armor
	["Accept {quest:2847}"] = "{quest:2847} görevini al",

	-- Step 121: Get 10 Thick Leather
	-- {item:4304} Thick Leather
	["Get 10 {item:4304}"] = "10 {item:4304} edin",
	-- {quest:2847} Wild Leather Armor
	["For {quest:2847}."] = "{quest:2847} görevi için.",

	-- Step 122: Hand in Wild Leather Armor
	-- {quest:2847} Wild Leather Armor
	["Hand in {quest:2847}"] = "{quest:2847} görevini teslim et",

	-- Step 123: Accept Wild Leather Shoulders
	-- {quest:2848} Wild Leather Shoulders
	["Accept {quest:2848}"] = "{quest:2848} görevini al",

	-- Step 124: Accept Wild Leather Vest
	-- {quest:2849} Wild Leather Vest
	["Accept {quest:2849}"] = "{quest:2849} görevini al",

	-- Step 125: Accept Wild Leather Helmet
	-- {quest:2850} Wild Leather Helmet
	["Accept {quest:2850}"] = "{quest:2850} görevini al",

	-- Step 126: Get 78 Thick Leather
	-- {item:4304} Thick Leather
	["Get 78 {item:4304}"] = "78 {item:4304} edin",
	-- plural, as words: Thick Armor Kits = {item:8173} Thick Armor Kit
	["For 6 Thick Armor Kits."] = "6 Thick Armor Kit için.",

	-- Step 127: Get 14 Silken Thread
	-- {item:4291} Silken Thread
	["Get 14 {item:4291}"] = "14 {item:4291} edin",

	-- Step 128: Get 4 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Get 4 {item:8343}"] = "4 {item:8343} edin",
	-- plural, as words: Turtle Scale Breastplates = {item:8189} Turtle Scale Breastplate
	["For 2 Turtle Scale Breastplates."] = "2 Turtle Scale Breastplate için.",

	-- Step 129: Get 40 Turtle Scales
	-- plural, as words: Turtle Scales = {item:8167} Turtle Scale
	["Get 40 Turtle Scales"] = "40 Turtle Scale edin",

	-- Step 130: Get 3 Wildvine
	-- {item:8153} Wildvine
	["Get 3 {item:8153}"] = "3 {item:8153} edin",
	-- {quest:2848} Wild Leather Shoulders
	["For {quest:2848}."] = "{quest:2848} görevi için.",

	-- Step 131: Learn Thick Armor Kit
	-- {spell:10487} Thick Armor Kit
	["Learn {spell:10487}"] = "{spell:10487} öğren",

	-- Step 132: Craft 6 Thick Armor Kits
	-- plural, as words: Thick Armor Kits = {item:8173} Thick Armor Kit
	["Craft 6 Thick Armor Kits"] = "6 Thick Armor Kit üret",

	-- Step 133: Learn Turtle Scale Breastplate
	-- {spell:10511} Turtle Scale Breastplate
	["Learn {spell:10511}"] = "{spell:10511} öğren",

	-- Step 134: Craft 2 Turtle Scale Breastplates
	-- plural, as words: Turtle Scale Breastplates = {item:8189} Turtle Scale Breastplate
	["Craft 2 Turtle Scale Breastplates"] = "2 Turtle Scale Breastplate üret",

	-- Step 135: Buy Pattern: Turtle Scale Gloves · Pratt McGrubben
	-- {item:8385} Pattern: Turtle Scale Gloves · {npc:7852} Pratt McGrubben
	["Buy {item:8385} · {npc:7852}"] = "{item:8385} satın al · {npc:7852}",

	-- Step 136: Buy Pattern: Turtle Scale Gloves · Jangdor Swiftstrider
	-- {item:8385} Pattern: Turtle Scale Gloves · {npc:7854} Jangdor Swiftstrider
	["Buy {item:8385} · {npc:7854}"] = "{item:8385} satın al · {npc:7854}",

	-- Step 137: Use Pattern: Turtle Scale Gloves
	-- {item:8385} Pattern: Turtle Scale Gloves
	["Use {item:8385}"] = "{item:8385} kullan",

	-- Step 138: Craft 2 Turtle Scale Gloves
	-- {item:8187} Turtle Scale Gloves
	["Craft 2 {item:8187}"] = "2 {item:8187} üret",

	-- Step 139: Learn Nightscape Tunic
	-- {spell:10499} Nightscape Tunic
	["Learn {spell:10499}"] = "{spell:10499} öğren",

	-- Step 140: Craft 2 Nightscape Tunics
	-- plural, as words: Nightscape Tunics = {item:8175} Nightscape Tunic
	["Craft 2 Nightscape Tunics"] = "2 Nightscape Tunic üret",

	-- Step 142: Craft 2 Nightscape Headbands
	-- plural, as words: Nightscape Headbands = {item:8176} Nightscape Headband
	["Craft 2 Nightscape Headbands"] = "2 Nightscape Headband üret",

	-- Step 143: Hand in Wild Leather Shoulders
	-- {quest:2848} Wild Leather Shoulders
	["Hand in {quest:2848}"] = "{quest:2848} görevini teslim et",

	-- Step 144: Hand in Wild Leather Vest
	-- {quest:2849} Wild Leather Vest
	["Hand in {quest:2849}"] = "{quest:2849} görevini teslim et",

	-- Step 145: Hand in Wild Leather Helmet
	-- {quest:2850} Wild Leather Helmet
	["Hand in {quest:2850}"] = "{quest:2850} görevini teslim et",

	-- Step 146: Accept Wild Leather Boots
	-- {quest:2851} Wild Leather Boots
	["Accept {quest:2851}"] = "{quest:2851} görevini al",

	-- Step 147: Accept Wild Leather Leggings
	-- {quest:2852} Wild Leather Leggings
	["Accept {quest:2852}"] = "{quest:2852} görevini al",

	-- Step 148: Get 104 Thick Leather
	-- {item:4304} Thick Leather
	["Get 104 {item:4304}"] = "104 {item:4304} edin",
	-- {item:8193} Nightscape Pants
	["For 2 {item:8193}."] = "2 {item:8193} için.",

	-- Step 149: Get 8 Silken Thread
	-- {item:4291} Silken Thread
	["Get 8 {item:4291}"] = "8 {item:4291} edin",

	-- Step 150: Get 8 Heavy Silken Thread
	-- {item:8343} Heavy Silken Thread
	["Get 8 {item:8343}"] = "8 {item:8343} edin",
	-- {item:8197} Nightscape Boots
	["For 2 {item:8197}."] = "2 {item:8197} için.",

	-- Step 151: Get 72 Turtle Scales
	-- plural, as words: Turtle Scales = {item:8167} Turtle Scale
	["Get 72 Turtle Scales"] = "72 Turtle Scale edin",
	-- plural, as words: Turtle Scale Helms = {item:8191} Turtle Scale Helm
	["For 2 Turtle Scale Helms."] = "2 Turtle Scale Helm için.",

	-- Step 152: Get 4 Wildvine
	-- {item:8153} Wildvine
	["Get 4 {item:8153}"] = "4 {item:8153} edin",
	-- {quest:2851} Wild Leather Boots
	["For {quest:2851}."] = "{quest:2851} görevi için.",

	-- Step 154: Craft 2 Nightscape Pants
	-- {item:8193} Nightscape Pants
	["Craft 2 {item:8193}"] = "2 {item:8193} üret",

	-- Step 155: Learn Nightscape Boots
	-- {spell:10558} Nightscape Boots
	["Learn {spell:10558}"] = "{spell:10558} öğren",

	-- Step 156: Craft 2 Nightscape Boots
	-- {item:8197} Nightscape Boots
	["Craft 2 {item:8197}"] = "2 {item:8197} üret",

	-- Step 157: Learn Turtle Scale Helm
	-- {spell:10552} Turtle Scale Helm
	["Learn {spell:10552}"] = "{spell:10552} öğren",

	-- Step 158: Craft 2 Turtle Scale Helms
	-- plural, as words: Turtle Scale Helms = {item:8191} Turtle Scale Helm
	["Craft 2 Turtle Scale Helms"] = "2 Turtle Scale Helm üret",

	-- Step 159: Learn Turtle Scale Bracers
	-- {spell:10518} Turtle Scale Bracers
	["Learn {spell:10518}"] = "{spell:10518} öğren",

	-- Step 160: Craft 2 Turtle Scale Bracers
	-- {item:8198} Turtle Scale Bracers
	["Craft 2 {item:8198}"] = "2 {item:8198} üret",

	-- Step 161: Hand in Wild Leather Boots
	-- {quest:2851} Wild Leather Boots
	["Hand in {quest:2851}"] = "{quest:2851} görevini teslim et",

	-- Step 162: Hand in Wild Leather Leggings
	-- {quest:2852} Wild Leather Leggings
	["Hand in {quest:2852}"] = "{quest:2852} görevini teslim et",

	-- Step 163: Accept Master of the Wild Leather
	-- {quest:2853} Master of the Wild Leather
	["Accept {quest:2853}"] = "{quest:2853} görevini al",

	-- Step 164: Hand in Master of the Wild Leather
	-- {quest:2853} Master of the Wild Leather
	["Hand in {quest:2853}"] = "{quest:2853} görevini teslim et",

	-- Step 166: Accept Tribal Leatherworking
	-- {quest:5143} Tribal Leatherworking
	["Accept {quest:5143}"] = "{quest:5143} görevini al",

	-- Step 167: Get 22 Thick Leather
	-- {item:4304} Thick Leather
	["Get 22 {item:4304}"] = "22 {item:4304} edin",
	-- {quest:2849} Wild Leather Vest
	["For 1 {quest:2849}."] = "1 {quest:2849} için.",

	-- Step 169: Get 2 Thick Hides
	-- plural, as words: Thick Hides = {item:8169} Thick Hide
	["Get 2 Thick Hides"] = "2 Thick Hide edin",
	-- plural, as words: Cured Thick Hides = {item:8172} Cured Thick Hide
	["For 2 Cured Thick Hides."] = "2 Cured Thick Hide için.",

	-- Step 170: Get 2 Deeprock Salt
	-- {item:8150} Deeprock Salt
	["Get 2 {item:8150}"] = "2 {item:8150} edin",

	-- Step 171: Learn Cured Thick Hide
	-- {spell:10482} Cured Thick Hide
	["Learn {spell:10482}"] = "{spell:10482} öğren",

	-- Step 172: Craft 2 Cured Thick Hides
	-- plural, as words: Cured Thick Hides = {item:8172} Cured Thick Hide
	["Craft 2 Cured Thick Hides"] = "2 Cured Thick Hide üret",

	-- Step 173: Use Pattern: Wild Leather Vest
	-- {item:8404} Pattern: Wild Leather Vest
	["Use {item:8404}"] = "{item:8404} kullan",

	-- Step 174: Craft 1 Wild Leather Vest
	-- {item:8211} Wild Leather Vest
	["Craft 1 {item:8211}"] = "1 {item:8211} üret",

	-- Step 175: Use Pattern: Wild Leather Helmet
	-- {item:8405} Pattern: Wild Leather Helmet
	["Use {item:8405}"] = "{item:8405} kullan",

	-- Step 176: Craft 1 Wild Leather Helmet
	-- {item:8214} Wild Leather Helmet
	["Craft 1 {item:8214}"] = "1 {item:8214} üret",

	-- Step 177: Hand in Tribal Leatherworking
	-- {quest:5143} Tribal Leatherworking
	["Hand in {quest:5143}"] = "{quest:5143} görevini teslim et",

	-- Step 178: Accept Wild Leather Armor
	-- {quest:2854} Wild Leather Armor
	["Accept {quest:2854}"] = "{quest:2854} görevini al",

	-- Step 180: Hand in Wild Leather Armor
	-- {quest:2854} Wild Leather Armor
	["Hand in {quest:2854}"] = "{quest:2854} görevini teslim et",

	-- Step 181: Accept Wild Leather Shoulders
	-- {quest:2855} Wild Leather Shoulders
	["Accept {quest:2855}"] = "{quest:2855} görevini al",

	-- Step 182: Accept Wild Leather Vest
	-- {quest:2856} Wild Leather Vest
	["Accept {quest:2856}"] = "{quest:2856} görevini al",

	-- Step 183: Accept Wild Leather Helmet
	-- {quest:2857} Wild Leather Helmet
	["Accept {quest:2857}"] = "{quest:2857} görevini al",

	-- Step 201: Hand in Wild Leather Shoulders
	-- {quest:2855} Wild Leather Shoulders
	["Hand in {quest:2855}"] = "{quest:2855} görevini teslim et",

	-- Step 202: Hand in Wild Leather Vest
	-- {quest:2856} Wild Leather Vest
	["Hand in {quest:2856}"] = "{quest:2856} görevini teslim et",

	-- Step 203: Hand in Wild Leather Helmet
	-- {quest:2857} Wild Leather Helmet
	["Hand in {quest:2857}"] = "{quest:2857} görevini teslim et",

	-- Step 204: Accept Wild Leather Boots
	-- {quest:2858} Wild Leather Boots
	["Accept {quest:2858}"] = "{quest:2858} görevini al",

	-- Step 205: Accept Wild Leather Leggings
	-- {quest:2859} Wild Leather Leggings
	["Accept {quest:2859}"] = "{quest:2859} görevini al",

	-- Step 219: Hand in Wild Leather Boots
	-- {quest:2858} Wild Leather Boots
	["Hand in {quest:2858}"] = "{quest:2858} görevini teslim et",

	-- Step 220: Hand in Wild Leather Leggings
	-- {quest:2859} Wild Leather Leggings
	["Hand in {quest:2859}"] = "{quest:2859} görevini teslim et",

	-- Step 221: Accept Master of the Wild Leather
	-- {quest:2860} Master of the Wild Leather
	["Accept {quest:2860}"] = "{quest:2860} görevini al",

	-- Step 222: Hand in Master of the Wild Leather
	-- {quest:2860} Master of the Wild Leather
	["Hand in {quest:2860}"] = "{quest:2860} görevini teslim et",

	-- Step 223: Accept Tribal Leatherworking
	-- {quest:5148} Tribal Leatherworking
	["Accept {quest:5148}"] = "{quest:5148} görevini al",

	-- Step 234: Hand in Tribal Leatherworking
	-- {quest:5148} Tribal Leatherworking
	["Hand in {quest:5148}"] = "{quest:5148} görevini teslim et",

	-- Step 236: Buy 36 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 36 {item:14341}"] = "",

	-- Step 237: Get 288 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 288 {item:8170}"] = "288 {item:8170} edin",

	-- Step 238: Buy Pattern: Wicked Leather Gauntlets · Leonard Porter
	-- {item:15725} Pattern: Wicked Leather Gauntlets · {npc:12942} Leonard Porter
	["Buy {item:15725} · {npc:12942}"] = "{item:15725} satın al · {npc:12942}",
	["It binds when picked up."] = "Alındığında bağlanır.",

	-- Step 239: Buy Pattern: Wicked Leather Gauntlets · Werg Thickblade
	-- {item:15725} Pattern: Wicked Leather Gauntlets · {npc:12943} Werg Thickblade
	["Buy {item:15725} · {npc:12943}"] = "{item:15725} satın al · {npc:12943}",

	-- Step 240: Use Pattern: Wicked Leather Gauntlets
	-- {item:15725} Pattern: Wicked Leather Gauntlets
	["Use {item:15725}"] = "{item:15725} kullan",
	-- {item:15083} Wicked Leather Gauntlets
	["It teaches {item:15083}."] = "{item:15083} tarifini öğretir.",

	-- Step 241: Craft 36 Wicked Leather Gauntlets until 265
	-- {item:15083} Wicked Leather Gauntlets
	["Craft 36 {item:15083} until 265"] = "265'e kadar 36 {item:15083} üret",

	-- Step 242: Buy 49 Rune Thread
	-- {item:14341} Rune Thread
	["Buy 49 {item:14341}"] = "",
	-- plural, as words: Runic Leather Headbands = {item:15094} Runic Leather Headband
	["For 49 Runic Leather Headbands."] = "49 Runic Leather Headband için.",

	-- Step 243: Get 686 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 686 {item:8170}"] = "686 {item:8170} edin",

	-- Step 244: Get 490 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 490 Runecloths"] = "490 Runecloth edin",

	-- Step 245: Buy Pattern: Runic Leather Headband · Jase Farlane
	-- {item:15756} Pattern: Runic Leather Headband · {npc:12941} Jase Farlane
	["Buy {item:15756} · {npc:12941}"] = "{item:15756} satın al · {npc:12941}",
	-- {area:2268} Light's Hope Chapel
	["At {area:2268}. It binds when picked up."] = "{area:2268}'de. Yerden alınınca sana bağlanır.",

	-- Step 246: Use Pattern: Runic Leather Headband
	-- {item:15756} Pattern: Runic Leather Headband
	["Use {item:15756}"] = "{item:15756} kullan",
	-- {item:15094} Runic Leather Headband
	["It teaches {item:15094}."] = "{item:15094} tarifini öğretir.",

	-- Step 247: Craft 49 Runic Leather Headbands until 300
	-- plural, as words: Runic Leather Headbands = {item:15094} Runic Leather Headband
	["Craft 49 Runic Leather Headbands until 300"] = "300'e kadar 49 Runic Leather Headband üret",
	["Yellow from 285, green from 295."] = "285'te sarıya, 295'te yeşile döner.",
}
