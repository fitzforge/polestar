-- Turkish (trTR): the guide forever/professions/mining-blacksmithing (forever/professions/mining-blacksmithing.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Blacksmithing
	-- {skill:164} Blacksmithing
	["Learn {skill:164}"] = "{skill:164} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Buy a Blacksmith Hammer
	-- {item:5956} Blacksmith Hammer
	["Buy a {item:5956}"] = "Bir {item:5956} satın al",
	["A tool: it stays in your bags; most recipes need it."] = "Bir alet: çantanda kalır; çoğu tarif onu ister.",

	-- Step 3: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "{skill:186} öğren",

	-- Step 4: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Bir {item:2901} satın al",
	["A tool: it stays in your bags, and mining needs it."] = "Bir alet: çantanda kalır ve kazmak için gerekir.",

	-- Step 5: Mine Chunk of Amber and Copper until Mining 50
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 50"] = "{skill:186} 50 olana kadar Chunk of Amber ve Copper kaz",
	["Part of what the next crafts need; the rest after."] = "Sıradaki üretimlerin ihtiyacının bir kısmı; kalanı sonra.",

	-- Step 6: Mine Chunk of Amber and Copper until Mining 65
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 65"] = "{skill:186} 65 olana kadar Chunk of Amber ve Copper kaz",

	-- Step 7: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Journeyman {skill:186} eğitimini al",

	-- Step 8: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "{spell:2659} öğren",

	-- Step 9: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "{spell:3304} öğren",

	-- Step 10: Mine Copper and Tin until Mining 125
	-- {skill:186} Mining
	["Mine Copper and Tin until {skill:186} 125"] = "{skill:186} 125 olana kadar Copper ve Tin kaz",

	-- Step 11: Mine 198 Rough Stone
	-- {item:2835} Rough Stone
	["Mine 198 {item:2835}"] = "198 {item:2835} kaz",
	["For the crafts to 75."] = "75'e kadarki üretimler için.",

	-- Step 12: Craft 30 Rough Sharpening Stones until 25
	-- plural, as words: Rough Sharpening Stones = {spell:2660} Rough Sharpening Stone
	["Craft 30 Rough Sharpening Stones until 25"] = "25'e kadar 30 Rough Sharpening Stone üret",

	-- Step 13: Learn Rough Grinding Stone
	-- {spell:3320} Rough Grinding Stone
	["Learn {spell:3320}"] = "{spell:3320} öğren",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Expert {skill:186} eğitimini al",

	-- Step 15: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "{spell:3307} öğren",

	-- Step 16: Craft 84 Rough Grinding Stones until 75
	-- plural, as words: Rough Grinding Stones = {spell:3320} Rough Grinding Stone
	["Craft 84 Rough Grinding Stones until 75"] = "75'e kadar 84 Rough Grinding Stone üret",

	-- Step 17: Mine Tin, Silver and Iron until Mining 155
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 155"] = "{skill:186} 155 olana kadar Tin, Silver ve Iron kaz",

	-- Step 18: Mine Tin, Silver and Iron until Mining 175
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 175"] = "{skill:186} 175 olana kadar Tin, Silver ve Iron kaz",

	-- Step 19: Mine 120 Coarse Stone
	-- {item:2836} Coarse Stone
	["Mine 120 {item:2836}"] = "120 {item:2836} kaz",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 60 Coarse Grinding Stones."] = "60 Coarse Grinding Stone için.",

	-- Step 20: Train Journeyman Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Journeyman {skill:164}"] = "Journeyman {skill:164} öğren",

	-- Step 21: Learn Smelt Gold
	-- {spell:3308} Smelt Gold
	["Learn {spell:3308}"] = "{spell:3308} öğren",

	-- Step 22: Learn Coarse Grinding Stone
	-- {spell:3326} Coarse Grinding Stone
	["Learn {spell:3326}"] = "{spell:3326} öğren",

	-- Step 23: Craft 60 Coarse Grinding Stones · keep them for the bracers and gauntlets
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 60 Coarse Grinding Stones · keep them for the bracers and gauntlets"] = "60 Coarse Grinding Stone üret · bilezikler ve eldivenler için sakla",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 84."] = "Bunlar {skill:164} seviyeni yaklaşık 84'e çıkarır.",

	-- Step 24: Mine 46 Copper Ore and 46 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 46 {item:2770} and 46 {item:2771}"] = "46 {item:2770} ve 46 {item:2771} kaz",
	["For the crafts to 100."] = "100'e kadarki üretimler için.",

	-- Step 25: Learn Smelt Tin
	-- {skill:186} Mining
	["Taught at {skill:186} 65, earlier in the guide."] = "Bunu rehberde daha önce, {skill:186} 65'te öğrendin.",

	-- Step 27: Go to a forge
	["Go to a forge"] = "Bir demirci ocağına git",
	["Smelting needs a forge."] = "Eritmek için demirci ocağı gerekir.",
	["Forge"] = "Demirci ocağı",

	-- Step 28: Smelt 46 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 46 Copper Bars · Professions tab (K by default)"] = "46 Copper Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 29: Smelt 46 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 46 Tin Bars · Professions tab (K by default)"] = "46 Tin Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 30: Smelt 46 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 46 Bronze Bars · Professions tab (K by default)"] = "46 Bronze Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 31: Learn Rough Bronze Leggings
	-- {spell:2668} Rough Bronze Leggings
	["Learn {spell:2668}"] = "{spell:2668} öğren",

	-- Step 32: Go to an anvil
	["Go to an anvil"] = "Bir örse git",
	["Anvil"] = "Örs",

	-- Step 33: Craft 11 Rough Bronze Leggings until 95
	-- {spell:2668} Rough Bronze Leggings
	["Craft 11 {spell:2668} until 95"] = "95'e kadar 11 {spell:2668} üret",
	["These carry on from wherever the stones left you."] = "Bunlar, taşların seni bıraktığı yerden devam ettirir.",

	-- Step 34: Get 20 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 20 {item:2836}"] = "",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 10 Coarse Grinding Stones, if yours are gone."] = "",

	-- Step 35: Learn Coarse Grinding Stone
	["Taught at 75, earlier in the guide."] = "Bunu rehberde daha önce, 75'te öğrendin.",

	-- Step 36: Craft 10 Coarse Grinding Stones
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 10 Coarse Grinding Stones"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 37: Learn Patterned Bronze Bracers
	-- {spell:2672} Patterned Bronze Bracers
	["Learn {spell:2672}"] = "{spell:2672} öğren",

	-- Step 39: Craft 5 Patterned Bronze Bracers until 100
	-- {spell:2672} Patterned Bronze Bracers
	["Craft 5 {spell:2672} until 100"] = "100'e kadar 5 {spell:2672} üret",

	-- Step 40: Mine 90 Heavy Stone
	-- {item:2838} Heavy Stone
	["Mine 90 {item:2838}"] = "90 {item:2838} kaz",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 30 Heavy Grinding Stones."] = "30 Heavy Grinding Stone için.",

	-- Step 41: Learn Heavy Grinding Stone
	-- {spell:3337} Heavy Grinding Stone
	["Learn {spell:3337}"] = "{spell:3337} öğren",

	-- Step 42: Craft 30 Heavy Grinding Stones · keep them for the bracers at 185
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 30 Heavy Grinding Stones · keep them for the bracers at 185"] = "30 Heavy Grinding Stone üret · 185'teki bilezikler için sakla",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 115."] = "Bunlar {skill:164} seviyeni yaklaşık 115'e çıkarır.",

	-- Step 43: Mine 25 Copper Ore and 25 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 25 {item:2770} and 25 {item:2771}"] = "25 {item:2770} ve 25 {item:2771} kaz",
	-- {spell:2672} Patterned Bronze Bracers
	["For 10 {spell:2672}."] = "10 kez {spell:2672} için.",

	-- Step 47: Smelt 25 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 25 Copper Bars · Professions tab (K by default)"] = "25 Copper Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 48: Smelt 25 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 25 Tin Bars · Professions tab (K by default)"] = "25 Tin Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 49: Smelt 25 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 25 Bronze Bars · Professions tab (K by default)"] = "25 Bronze Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 50: Get 40 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 40 {item:2836}"] = "",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 20 Coarse Grinding Stones, if yours are gone."] = "",

	-- Step 52: Craft 20 Coarse Grinding Stones
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 20 Coarse Grinding Stones"] = "",

	-- Step 53: Learn Patterned Bronze Bracers
	["Taught at 95, earlier in the guide."] = "Rehberin önceki kısmında, 95'te öğrenildi.",

	-- Step 55: Craft 10 Patterned Bronze Bracers until 125
	-- {spell:2672} Patterned Bronze Bracers
	["Craft 10 {spell:2672} until 125"] = "125'e kadar 10 {spell:2672} üret",

	-- Step 56: Mine 60 Copper Ore and 60 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 60 {item:2770} and 60 {item:2771}"] = "60 {item:2770} ve 60 {item:2771} kaz",
	-- {spell:3333} Silvered Bronze Gauntlets
	["For 15 {spell:3333}."] = "15 {spell:3333} için.",

	-- Step 60: Smelt 60 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 60 Copper Bars · Professions tab (K by default)"] = "60 Copper Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 61: Smelt 60 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 60 Tin Bars · Professions tab (K by default)"] = "60 Tin Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 62: Smelt 60 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 60 Bronze Bars · Professions tab (K by default)"] = "60 Bronze Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 63: Get 15 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 15 Silver Bars"] = "15 Silver Bar edin",

	-- Step 64: Get 60 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 60 {item:2836}"] = "",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 30 Coarse Grinding Stones, if yours are gone."] = "",

	-- Step 66: Craft 30 Coarse Grinding Stones
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 30 Coarse Grinding Stones"] = "",

	-- Step 67: Learn Silvered Bronze Gauntlets
	-- {spell:3333} Silvered Bronze Gauntlets
	["Learn {spell:3333}"] = "{spell:3333} öğren",

	-- Step 69: Craft 15 Silvered Bronze Gauntlets until 140
	-- {spell:3333} Silvered Bronze Gauntlets
	["Craft 15 {spell:3333} until 140"] = "140'a kadar 15 {spell:3333} üret",
	-- {item:2842} Silver Bar
	-- plural, as words: Bronze Warhammers = {item:7956} Bronze Warhammer
	["{item:2842} dear? 15 Bronze Warhammers reach 140 too."] = "{item:2842} pahalı mı? 15 Bronze Warhammer da 140'a ulaştırır.",

	-- Step 70: Buy 40 Green Dye
	-- {item:2605} Green Dye
	["Buy 40 {item:2605}"] = "40 {item:2605} satın al",
	-- {spell:3501} Green Iron Bracers
	["For 40 {spell:3501}."] = "40 {spell:3501} için.",

	-- Step 71: Mine Iron, Gold and Mithril until Mining 200
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 200"] = "{skill:186} 200 olana kadar Iron, Gold ve Mithril kaz",

	-- Step 72: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Artisan {skill:186} eğitimini al",

	-- Step 73: Mine Iron, Gold and Mithril until Mining 230
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 230"] = "{skill:186} 230 olana kadar Iron, Gold ve Mithril kaz",

	-- Step 74: Mine 240 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 240 {item:2772}"] = "240 {item:2772} kaz",

	-- Step 75: Learn Smelt Iron
	-- {skill:186} Mining
	["Taught at {skill:186} 125, earlier in the guide."] = "Bunu rehberde daha önce, {skill:186} 125'te öğrendin.",

	-- Step 77: Smelt 240 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 240 Iron Bars · Professions tab (K by default)"] = "240 Iron Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 78: Train Expert Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Expert {skill:164}"] = "Expert {skill:164} öğren",

	-- Step 79: Learn Green Iron Bracers
	-- {spell:3501} Green Iron Bracers
	["Learn {spell:3501}"] = "{spell:3501} öğren",

	-- Step 81: Craft 40 Green Iron Bracers until 175
	-- {spell:3501} Green Iron Bracers
	["Craft 40 {spell:3501} until 175"] = "175'e kadar 40 {spell:3501} üret",

	-- Step 82: Mine 60 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 60 {item:7912}"] = "60 {item:7912} kaz",
	["For the crafts to 185."] = "185'e kadarki üretimler için.",

	-- Step 83: Learn Solid Grinding Stone
	-- {spell:9920} Solid Grinding Stone
	["Learn {spell:9920}"] = "{spell:9920} öğren",

	-- Step 84: Learn Solid Sharpening Stone
	-- {spell:9918} Solid Sharpening Stone
	["Learn {spell:9918}"] = "{spell:9918} öğren",
	["For 180-185: taught now, saving a trip."] = "180-185 için: şimdi öğren, bir yolculuktan kurtulursun.",

	-- Step 85: Learn Golden Scale Bracers
	-- {spell:7223} Golden Scale Bracers
	["Learn {spell:7223}"] = "{spell:7223} öğren",
	["For 185-195: taught now, saving a trip."] = "185-195 için: şimdi öğren, bir yolculuktan kurtulursun.",

	-- Step 86: Craft 8 Solid Grinding Stones · keep them for 210
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 8 Solid Grinding Stones · keep them for 210"] = "8 Solid Grinding Stone üret · 210 için sakla",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 180."] = "Bunlar {skill:164} seviyeni yaklaşık 180'e çıkarır.",

	-- Step 87: Craft 28 Solid Sharpening Stones until 185
	-- plural, as words: Solid Sharpening Stones = {item:7964} Solid Sharpening Stone
	["Craft 28 Solid Sharpening Stones until 185"] = "185'e kadar 28 Solid Sharpening Stone üret",
	["Green from 180: short of 185? A few more do it."] = "180'den itibaren yeşil: 185'e ulaşamadın mı? Birkaç tane daha yeter.",

	-- Step 88: Buy 75 Coal
	["Buy 75 Coal"] = "75 Coal satın al",
	-- {item:3859} Steel Bar
	["Smelting {item:3859} takes 1 Coal a bar."] = "{item:3859} eritmek külçe başına 1 Coal ister.",

	-- Step 89: Learn Smelt Steel
	-- {spell:3569} Smelt Steel
	["Learn {spell:3569}"] = "{spell:3569} öğren",
	["The bars next are smelted from what you mine."] = "Sıradaki külçeler kazdıklarından eritilir.",

	-- Step 90: Mine 75 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 75 {item:2772}"] = "75 {item:2772} kaz",
	-- {item:6040} Golden Scale Bracers
	["For 15 {item:6040}."] = "15 {item:6040} için.",

	-- Step 92: Learn Smelt Steel
	-- {skill:186} Mining
	["Taught at {skill:186} 165, earlier in the guide."] = "Bunu rehberde daha önce, {skill:186} 165'te öğrendin.",

	-- Step 94: Smelt 75 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 75 Iron Bars · Professions tab (K by default)"] = "75 Iron Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 95: Smelt 75 Steel Bars · Professions tab (K by default)
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Smelt 75 Steel Bars · Professions tab (K by default)"] = "75 Steel Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 96: Get 90 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 90 {item:2838}"] = "90 {item:2838} edin",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 30 Heavy Grinding Stones, if yours are gone."] = "",

	-- Step 97: Learn Heavy Grinding Stone
	["Taught at 100, earlier in the guide."] = "Bunu rehberde daha önce, 100'de öğrendin.",

	-- Step 98: Craft 30 Heavy Grinding Stones
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 30 Heavy Grinding Stones"] = "",

	-- Step 99: Learn Golden Scale Bracers
	["Taught at 175, earlier in the guide."] = "Rehberin önceki kısmında, 175'te öğrenildi.",

	-- Step 101: Craft 15 Golden Scale Bracers until 195
	-- {item:6040} Golden Scale Bracers
	["Craft 15 {item:6040} until 195"] = "195'e kadar 15 {item:6040} üret",
	["The Alliance Armorsmithing quest asks for 6 of these."] = "Alliance Armorsmithing görevi bunlardan 6 tane ister.",

	-- Step 102: Learn Smelt Mithril
	-- {spell:10097} Smelt Mithril
	["Learn {spell:10097}"] = "{spell:10097} öğren",

	-- Step 103: Mine Gold, Mithril and Truesilver until Mining 245
	-- {skill:186} Mining
	["Mine Gold, Mithril and Truesilver until {skill:186} 245"] = "{skill:186} 245 olana kadar Gold, Mithril ve Truesilver kaz",

	-- Step 104: Mine Mithril, Truesilver and Small Thorium until Mining 275
	-- {skill:186} Mining
	["Mine Mithril, Truesilver and Small Thorium until {skill:186} 275"] = "{skill:186} 275 olana kadar Mithril, Truesilver ve Small Thorium kaz",

	-- Step 105: Mine 204 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 204 {item:3858}"] = "204 {item:3858} kaz",
	-- {item:7920} Mithril Plate Pants
	["For 17 {item:7920}."] = "17 {item:7920} için.",

	-- Step 106: Learn Smelt Mithril
	-- {skill:186} Mining
	["Taught at {skill:186} 175, earlier in the guide."] = "Bunu rehberde daha önce, {skill:186} 175'te öğrendin.",

	-- Step 108: Smelt 204 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 204 Mithril Bars · Professions tab (K by default)"] = "204 Mithril Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 109: Learn Mithril Plate Pants
	-- {spell:9931} Mithril Plate Pants
	["Learn {spell:9931}"] = "{spell:9931} öğren",

	-- Step 111: Craft 17 Mithril Plate Pants until 210
	-- {item:7920} Mithril Plate Pants
	["Craft 17 {item:7920} until 210"] = "210'a kadar 17 {item:7920} üret",

	-- Step 112: Choose your specialisation
	["Choose your specialisation"] = "Uzmanlığını seç",
	["Plate armour, best for tanks"] = "Plate zırh, tank'lar için en iyisi",
	["Weapon recipes, then a master"] = "Silah planları, ardından bir ustalık",
	["Not now"] = "Şimdi değil",
	-- {skill:164} Blacksmithing
	["Final once you finish its quest. Unlearning {skill:164} resets it."] = "Görevini bitirince kesinleşir. {skill:164} becerisini unutmak bunu sıfırlar.",

	-- Step 113: Reach level 40
	["Reach level 40"] = "40. seviyeye ulaş",
	["The quests ask for level 40."] = "Görevler 40. seviye ister.",

	-- Step 114: Accept The Art of the Armorsmith
	-- {quest:5283} The Art of the Armorsmith
	["Accept {quest:5283}"] = "{quest:5283} görevini al",

	-- Step 115: Accept The Origins of Smithing
	-- {quest:2758} The Origins of Smithing
	["Accept {quest:2758}"] = "{quest:2758} görevini al",

	-- Step 116: Get 30 Coal
	["Get 30 Coal"] = "30 Coal edin",

	-- Step 117: Get 30 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 30 Steel Bars"] = "30 Steel Bar edin",
	-- {item:6040} Golden Scale Bracers
	["For 6 {item:6040}."] = "6 {item:6040} için.",

	-- Step 118: Get 36 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 36 {item:2838}"] = "36 {item:2838} edin",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 12 Heavy Grinding Stones."] = "12 Heavy Grinding Stone için.",

	-- Step 120: Craft 12 Heavy Grinding Stones
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 12 Heavy Grinding Stones"] = "12 Heavy Grinding Stone üret",

	-- Step 123: Craft 6 Golden Scale Bracers
	-- {item:6040} Golden Scale Bracers
	["Craft 6 {item:6040}"] = "6 {item:6040} üret",

	-- Step 124: Hand in The Origins of Smithing
	-- {quest:2758} The Origins of Smithing
	["Hand in {quest:2758}"] = "{quest:2758} görevini teslim et",

	-- Step 125: Accept In Search of Galvan
	-- {quest:2759} In Search of Galvan
	["Accept {quest:2759}"] = "{quest:2759} görevini al",

	-- Step 126: Hand in In Search of Galvan
	-- {quest:2759} In Search of Galvan
	["Hand in {quest:2759}"] = "{quest:2759} görevini teslim et",

	-- Step 127: Accept The Art of the Armorsmith
	-- {quest:5301} The Art of the Armorsmith
	["Accept {quest:5301}"] = "{quest:5301} görevini al",

	-- Step 128: Accept The Old Ways
	-- {quest:2756} The Old Ways
	["Accept {quest:2756}"] = "{quest:2756} görevini al",

	-- Step 129: Get 120 Coal
	["Get 120 Coal"] = "120 Coal edin",

	-- Step 130: Get 120 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 120 Steel Bars"] = "120 Steel Bar edin",
	-- plural, as words: Steel Breastplates = {item:7963} Steel Breastplate
	["For 4 Steel Breastplates."] = "4 Steel Breastplate için.",

	-- Step 132: Get 16 Solid Stone
	-- {item:7912} Solid Stone
	["Get 16 {item:7912}"] = "16 {item:7912} edin",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 4 Solid Grinding Stones."] = "4 Solid Grinding Stone için.",

	-- Step 136: Craft 4 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 4 Solid Grinding Stones"] = "4 Solid Grinding Stone üret",

	-- Step 137: Learn Steel Breastplate
	-- {spell:9916} Steel Breastplate
	["Learn {spell:9916}"] = "{spell:9916} öğren",

	-- Step 139: Craft 4 Steel Breastplates
	-- plural, as words: Steel Breastplates = {item:7963} Steel Breastplate
	["Craft 4 Steel Breastplates"] = "4 Steel Breastplate üret",

	-- Step 140: Learn Steel Plate Helm
	-- {spell:9935} Steel Plate Helm
	["Learn {spell:9935}"] = "{spell:9935} öğren",

	-- Step 142: Craft 4 Steel Plate Helms
	-- plural, as words: Steel Plate Helms = {item:7922} Steel Plate Helm
	["Craft 4 Steel Plate Helms"] = "4 Steel Plate Helm üret",

	-- Step 143: Hand in The Old Ways
	-- {quest:2756} The Old Ways
	["Hand in {quest:2756}"] = "{quest:2756} görevini teslim et",

	-- Step 144: Accept Booty Bay or Bust!
	-- {quest:2757} Booty Bay or Bust!
	["Accept {quest:2757}"] = "{quest:2757} görevini al",

	-- Step 145: Hand in Booty Bay or Bust!
	-- {quest:2757} Booty Bay or Bust!
	["Hand in {quest:2757}"] = "{quest:2757} görevini teslim et",

	-- Step 146: Accept The Mithril Order
	-- {quest:2760} The Mithril Order
	["Accept {quest:2760}"] = "{quest:2760} görevini al",

	-- Step 147: Hand in The Mithril Order
	-- {quest:2760} The Mithril Order
	["Hand in {quest:2760}"] = "{quest:2760} görevini teslim et",

	-- Step 148: Accept Smelt On, Smelt Off
	-- {quest:2761} Smelt On, Smelt Off
	["Accept {quest:2761}"] = "{quest:2761} görevini al",

	-- Step 149: Accept The Great Silver Deceiver
	-- {quest:2762} The Great Silver Deceiver
	["Accept {quest:2762}"] = "{quest:2762} görevini al",

	-- Step 150: Accept The Art of the Imbue
	-- {quest:2763} The Art of the Imbue
	["Accept {quest:2763}"] = "{quest:2763} görevini al",

	-- Step 151: Get 40 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 40 Iron Bars"] = "40 Iron Bar edin",
	-- {quest:2761} Smelt On, Smelt Off
	["For {quest:2761}."] = "{quest:2761} görevi için.",

	-- Step 152: Get 120 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 120 Mithril Bars"] = "120 Mithril Bar edin",

	-- Step 153: Get 5 Truesilver Bars
	-- plural, as words: Truesilver Bars = {item:6037} Truesilver Bar
	["Get 5 Truesilver Bars"] = "5 Truesilver Bar edin",
	-- {quest:2762} The Great Silver Deceiver
	["For {quest:2762}."] = "{quest:2762} görevi için.",

	-- Step 154: Get 4 Citrine
	-- {item:3864} Citrine
	["Get 4 {item:3864}"] = "4 {item:3864} edin",
	-- {quest:2763} The Art of the Imbue
	["For {quest:2763}."] = "{quest:2763} görevi için.",

	-- Step 155: Hand in Smelt On, Smelt Off
	-- {quest:2761} Smelt On, Smelt Off
	["Hand in {quest:2761}"] = "{quest:2761} görevini teslim et",

	-- Step 156: Hand in The Great Silver Deceiver
	-- {quest:2762} The Great Silver Deceiver
	["Hand in {quest:2762}"] = "{quest:2762} görevini teslim et",

	-- Step 157: Hand in The Art of the Imbue
	-- {quest:2763} The Art of the Imbue
	["Hand in {quest:2763}"] = "{quest:2763} görevini teslim et",

	-- Step 158: Accept Galvan's Finest Pupil
	-- {quest:2764} Galvan's Finest Pupil
	["Accept {quest:2764}"] = "{quest:2764} görevini al",

	-- Step 159: Hand in Galvan's Finest Pupil
	-- {quest:2764} Galvan's Finest Pupil
	["Hand in {quest:2764}"] = "{quest:2764} görevini teslim et",

	-- Step 160: Accept A Good Head On Your Shoulders
	-- {quest:2771} A Good Head On Your Shoulders
	["Accept {quest:2771}"] = "{quest:2771} görevini al",

	-- Step 161: Accept The World At Your Feet
	-- {quest:2772} The World At Your Feet
	["Accept {quest:2772}"] = "{quest:2772} görevini al",

	-- Step 162: Accept The Mithril Kid
	-- {quest:2773} The Mithril Kid
	["Accept {quest:2773}"] = "{quest:2773} görevini al",

	-- Step 164: Accept The Way of the Weaponsmith
	-- {quest:5284} The Way of the Weaponsmith
	["Accept {quest:5284}"] = "{quest:5284} görevini al",

	-- Step 165: Accept The Way of the Weaponsmith
	-- {quest:5302} The Way of the Weaponsmith
	["Accept {quest:5302}"] = "{quest:5302} görevini al",

	-- Step 166: Get 32 Coal
	["Get 32 Coal"] = "32 Coal edin",

	-- Step 167: Get 32 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 32 Steel Bars"] = "32 Steel Bar edin",
	-- plural, as words: Moonsteel Broadswords = {spell:3496} Moonsteel Broadsword
	["For 4 Moonsteel Broadswords."] = "4 Moonsteel Broadsword için.",

	-- Step 168: Get 48 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 48 {item:2838}"] = "48 {item:2838} edin",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 16 Heavy Grinding Stones."] = "16 Heavy Grinding Stone için.",

	-- Step 169: Get 12 Lesser Moonstone
	-- {item:1705} Lesser Moonstone
	["Get 12 {item:1705}"] = "12 {item:1705} edin",

	-- Step 170: Get 28 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 28 {item:4234}"] = "28 {item:4234} edin",

	-- Step 171: Get 56 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 56 Iron Bars"] = "56 Iron Bar edin",
	-- plural, as words: Massive Iron Axes = {spell:3498} Massive Iron Axe
	["For 4 Massive Iron Axes."] = "4 Massive Iron Axe için.",

	-- Step 172: Get 16 Gold Bars
	-- plural, as words: Gold Bars = {item:3577} Gold Bar
	["Get 16 Gold Bars"] = "16 Gold Bar edin",

	-- Step 173: Get 56 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 56 Mithril Bars"] = "56 Mithril Bar edin",
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["For 2 Heavy Mithril Axes."] = "2 Heavy Mithril Axe için.",

	-- Step 176: Get 2 Black Pearls
	-- plural, as words: Black Pearls = {item:7971} Black Pearl
	["Get 2 Black Pearls"] = "2 Black Pearl edin",
	-- plural, as words: Big Black Maces = {item:7945} Big Black Mace
	["For 2 Big Black Maces."] = "2 Big Black Mace için.",

	-- Step 177: Get 8 Shadowgem
	-- {item:1210} Shadowgem
	["Get 8 {item:1210}"] = "8 {item:1210} edin",

	-- Step 178: Get 4 Thick Leather
	-- {item:4304} Thick Leather
	["Get 4 {item:4304}"] = "4 {item:4304} edin",

	-- Step 179: Get 16 Strong Flux
	-- {item:3466} Strong Flux
	["Get 16 {item:3466}"] = "16 {item:3466} edin",

	-- Step 181: Craft 16 Heavy Grinding Stones
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 16 Heavy Grinding Stones"] = "16 Heavy Grinding Stone üret",

	-- Step 184: Buy Plans: Moonsteel Broadsword · Zarena Cromwind
	-- {item:12163} Plans: Moonsteel Broadsword · {npc:2482} Zarena Cromwind
	["Buy {item:12163} · {npc:2482}"] = "{item:12163} satın al · {npc:2482}",

	-- Step 185: Use Plans: Moonsteel Broadsword
	-- {item:12163} Plans: Moonsteel Broadsword
	["Use {item:12163}"] = "{item:12163} kullan",

	-- Step 187: Craft 4 Moonsteel Broadswords
	-- plural, as words: Moonsteel Broadswords = {spell:3496} Moonsteel Broadsword
	["Craft 4 Moonsteel Broadswords"] = "4 Moonsteel Broadsword üret",

	-- Step 188: Buy Plans: Massive Iron Axe · Jaquilina Dramet
	-- {item:12164} Plans: Massive Iron Axe · {npc:2483} Jaquilina Dramet
	["Buy {item:12164} · {npc:2483}"] = "{item:12164} satın al · {npc:2483}",

	-- Step 189: Buy Plans: Massive Iron Axe · Vharr or Jaquilina Dramet
	-- {item:12164} Plans: Massive Iron Axe · {npc:1146} Vharr · {npc:2483} Jaquilina Dramet
	["Buy {item:12164} · {npc:1146} or {npc:2483}"] = "{item:12164} satın al · {npc:1146} ya da {npc:2483}",

	-- Step 190: Use Plans: Massive Iron Axe
	-- {item:12164} Plans: Massive Iron Axe
	["Use {item:12164}"] = "{item:12164} kullan",

	-- Step 192: Craft 4 Massive Iron Axes
	-- plural, as words: Massive Iron Axes = {spell:3498} Massive Iron Axe
	["Craft 4 Massive Iron Axes"] = "4 Massive Iron Axe üret",

	-- Step 193: Learn Heavy Mithril Axe
	-- {spell:9993} Heavy Mithril Axe
	["Learn {spell:9993}"] = "{spell:9993} öğren",

	-- Step 195: Craft 2 Heavy Mithril Axes
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["Craft 2 Heavy Mithril Axes"] = "2 Heavy Mithril Axe üret",

	-- Step 196: Learn Big Black Mace
	-- {spell:10001} Big Black Mace
	["Learn {spell:10001}"] = "{spell:10001} öğren",

	-- Step 198: Craft 2 Big Black Maces
	-- plural, as words: Big Black Maces = {item:7945} Big Black Mace
	["Craft 2 Big Black Maces"] = "2 Big Black Mace üret",

	-- Step 199: Hand in The Way of the Weaponsmith
	-- {quest:5284} The Way of the Weaponsmith
	["Hand in {quest:5284}"] = "{quest:5284} görevini teslim et",

	-- Step 200: Hand in The Way of the Weaponsmith
	-- {quest:5302} The Way of the Weaponsmith
	["Hand in {quest:5302}"] = "{quest:5302} görevini teslim et",

	-- Step 201: Train Artisan Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Artisan {skill:164}"] = "Artisan {skill:164} öğren",

	-- Step 202: Buy Plans: Mithril Spurs at the Auction House
	-- {item:7989} Plans: Mithril Spurs
	["Buy {item:7989} at the Auction House"] = "Auction House'tan {item:7989} satın al",
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Saves about 130 Thorium and 150 Mithril Bars."] = "Yaklaşık 130 Thorium ve 150 Mithril Bar tasarruf ettirir.",
	["None listed, or too dear"] = "Satışta yok ya da çok pahalı",

	-- Step 203: Use Plans: Mithril Spurs
	-- {item:7989} Plans: Mithril Spurs
	["Use {item:7989}"] = "{item:7989} kullan",
	-- {item:7969} Mithril Spurs
	["It teaches {item:7969}."] = "{item:7969} yapımını öğretir.",

	-- Step 204: Mine 148 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 148 {item:7912}"] = "148 {item:7912} kaz",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 37 Solid Grinding Stones."] = "37 Solid Grinding Stone için.",

	-- Step 205: Mine 264 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 264 {item:3858}"] = "264 {item:3858} kaz",
	-- {item:7969} Mithril Spurs
	["For 15 {item:7969}."] = "15 {item:7969} için.",

	-- Step 208: Smelt 60 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 60 Mithril Bars · Professions tab (K by default)"] = "60 Mithril Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 210: Craft 37 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 37 Solid Grinding Stones"] = "37 Solid Grinding Stone üret",
	["Parts for the spurs; no skill points from these."] = "Mahmuzların parçaları; bunlar beceri puanı vermez.",

	-- Step 212: Craft 15 Mithril Spurs until 225
	-- {item:7969} Mithril Spurs
	["Craft 15 {item:7969} until 225"] = "225'e kadar 15 {item:7969} üret",

	-- Step 213: Mine 16 Dense Stone
	-- {item:12365} Dense Stone
	["Mine 16 {item:12365}"] = "16 {item:12365} kaz",
	-- plural, as words: Dense Sharpening Stones = {item:12404} Dense Sharpening Stone
	["For 16 Dense Sharpening Stones."] = "16 Dense Sharpening Stone için.",

	-- Step 214: Learn Dense Sharpening Stone
	-- {spell:16641} Dense Sharpening Stone
	["Learn {spell:16641}"] = "{spell:16641} öğren",

	-- Step 215: Craft 16 Dense Sharpening Stones until 235
	-- plural, as words: Dense Sharpening Stones = {item:12404} Dense Sharpening Stone
	["Craft 16 Dense Sharpening Stones until 235"] = "235'e kadar 16 Dense Sharpening Stone üret",

	-- Step 216: Mine 336 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 336 {item:7912}"] = "336 {item:7912} kaz",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 84 Solid Grinding Stones."] = "84 Solid Grinding Stone için.",

	-- Step 217: Mine 112 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 112 {item:3858}"] = "112 {item:3858} kaz",
	-- {item:7969} Mithril Spurs
	["For 28 {item:7969}."] = "28 {item:7969} için.",

	-- Step 220: Smelt 112 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 112 Mithril Bars · Professions tab (K by default)"] = "112 Mithril Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 222: Craft 84 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 84 Solid Grinding Stones"] = "84 Solid Grinding Stone üret",

	-- Step 224: Craft 28 Mithril Spurs until 245
	-- {item:7969} Mithril Spurs
	["Craft 28 {item:7969} until 245"] = "245'e kadar 28 {item:7969} üret",

	-- Step 225: Mine 276 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 276 {item:3858}"] = "276 {item:3858} kaz",
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["For 6 Heavy Mithril Axes."] = "6 Heavy Mithril Axe için.",

	-- Step 228: Smelt 72 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 72 Mithril Bars · Professions tab (K by default)"] = "72 Mithril Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 229: Get 12 Citrine
	-- {item:3864} Citrine
	["Get 12 {item:3864}"] = "12 {item:3864} edin",

	-- Step 230: Get 24 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 24 {item:4234}"] = "24 {item:4234} edin",

	-- Step 231: Get 24 Solid Stone
	-- {item:7912} Solid Stone
	["Get 24 {item:7912}"] = "",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 6 Solid Grinding Stones, if yours are gone."] = "",

	-- Step 233: Craft 6 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 6 Solid Grinding Stones"] = "",

	-- Step 236: Craft 6 Heavy Mithril Axes until 215
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["Craft 6 Heavy Mithril Axes until 215"] = "215'e kadar 6 Heavy Mithril Axe üret",
	["The Weaponsmithing quest asks for 2 of these."] = "Weaponsmithing görevi bunlardan 2 tane ister.",

	-- Step 237: Mine 100 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 100 {item:3858}"] = "100 {item:3858} kaz",
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["For 10 Mithril Coifs."] = "10 Mithril Coif için.",

	-- Step 240: Smelt 100 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 100 Mithril Bars · Professions tab (K by default)"] = "100 Mithril Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 241: Get 60 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 60 {item:4338}"] = "60 {item:4338} edin",

	-- Step 242: Learn Mithril Coif
	-- {spell:9961} Mithril Coif
	["Learn {spell:9961}"] = "{spell:9961} öğren",

	-- Step 244: Craft 10 Mithril Coifs until 225
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["Craft 10 Mithril Coifs until 225"] = "225'e kadar 10 Mithril Coif üret",
	["The Armorsmithing quest asks for 2 of these."] = "Armorsmithing görevi bunlardan 2 tane ister.",

	-- Step 248: Mine 154 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 154 {item:3858}"] = "154 {item:3858} kaz",
	-- {item:7933} Heavy Mithril Boots
	["For 11 {item:7933}."] = "11 {item:7933} için.",

	-- Step 251: Smelt 154 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 154 Mithril Bars · Professions tab (K by default)"] = "154 Mithril Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 252: Get 44 Thick Leather
	-- {item:4304} Thick Leather
	["Get 44 {item:4304}"] = "44 {item:4304} edin",

	-- Step 253: Learn Heavy Mithril Boots
	-- {spell:9968} Heavy Mithril Boots
	["Learn {spell:9968}"] = "{spell:9968} öğren",

	-- Step 255: Craft 11 Heavy Mithril Boots until 240
	-- {item:7933} Heavy Mithril Boots
	["Craft 11 {item:7933} until 240"] = "240'a kadar 11 {item:7933} üret",

	-- Step 256: Get 5 Aquamarine
	-- {item:7909} Aquamarine
	["Get 5 {item:7909}"] = "5 {item:7909} edin",
	-- plural, as words: Imperial Plate Belts = {quest:7653} Imperial Plate Belt
	["For 5 Imperial Plate Belts."] = "5 Imperial Plate Belt için.",

	-- Step 257: Get 30 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 30 {item:8170}"] = "30 {item:8170} edin",

	-- Step 258: Learn Smelt Thorium
	-- {spell:16153} Smelt Thorium
	["Learn {spell:16153}"] = "{spell:16153} öğren",

	-- Step 259: Mine Truesilver, Small Thorium and Rich Thorium until Mining 300
	-- {skill:186} Mining
	["Mine Truesilver, Small Thorium and Rich Thorium until {skill:186} 300"] = "{skill:186} 300 olana kadar Truesilver, Small Thorium ve Rich Thorium kaz",

	-- Step 260: Mine 150 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 150 {item:10620}"] = "150 {item:10620} kaz",
	-- plural, as words: Imperial Plate Belts = {quest:7653} Imperial Plate Belt
	["For 5 Imperial Plate Belts and the plans."] = "5 Imperial Plate Belt ve planlar için.",

	-- Step 261: Learn Smelt Thorium
	-- {skill:186} Mining
	["Taught at {skill:186} 250, earlier in the guide."] = "Bunu rehberde daha önce, {skill:186} 250'de öğrendin.",

	-- Step 263: Smelt 150 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 150 Thorium Bars · Professions tab (K by default)"] = "150 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 264: Reach level 50
	["Reach level 50"] = "50. seviyeye ulaş",
	-- {quest:7652} A Blue Light Bargain
	["{quest:7652} asks for level 50."] = "{quest:7652} görevi 50. seviye ister.",

	-- Step 265: Hand in A Blue Light Bargain
	-- {quest:7652} A Blue Light Bargain
	["Hand in {quest:7652}"] = "{quest:7652} görevini teslim et",

	-- Step 266: Hand in Imperial Plate Belt
	-- {quest:7653} Imperial Plate Belt
	["Hand in {quest:7653}"] = "{quest:7653} görevini teslim et",

	-- Step 267: Hand in Imperial Plate Bracer
	-- {quest:7655} Imperial Plate Bracer
	["Hand in {quest:7655}"] = "{quest:7655} görevini teslim et",

	-- Step 268: Use Plans: Imperial Plate Belt
	-- {item:12688} Plans: Imperial Plate Belt
	["Use {item:12688}"] = "{item:12688} kullan",
	-- {quest:7653} Imperial Plate Belt
	["It teaches {quest:7653}."] = "{quest:7653} yapımını öğretir.",

	-- Step 270: Craft 5 Imperial Plate Belts until 245
	-- plural, as words: Imperial Plate Belts = {item:12424} Imperial Plate Belt
	["Craft 5 Imperial Plate Belts until 245"] = "245'e kadar 5 Imperial Plate Belt üret",

	-- Step 271: Get 114 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 114 Mithril Bars"] = "114 Mithril Bar edin",
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["For 2 Mithril Coifs."] = "2 Mithril Coif için.",

	-- Step 272: Get 18 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 18 {item:4338}"] = "18 {item:4338} edin",

	-- Step 273: Get 14 Thick Leather
	-- {item:4304} Thick Leather
	["Get 14 {item:4304}"] = "14 {item:4304} edin",
	-- {item:7933} Heavy Mithril Boots
	["For 2 {item:7933}."] = "2 {item:7933} için.",

	-- Step 274: Get 3 Truesilver Bars
	-- plural, as words: Truesilver Bars = {item:6037} Truesilver Bar
	["Get 3 Truesilver Bars"] = "3 Truesilver Bar edin",
	-- {item:7928} Ornate Mithril Shoulders
	["For 1 {item:7928}."] = "1 {item:7928} için.",

	-- Step 275: Get 1 Aquamarine
	-- {item:7909} Aquamarine
	["Get 1 {item:7909}"] = "1 {item:7909} edin",
	-- {item:7926} Ornate Mithril Pants
	["For 1 {item:7926}."] = "1 {item:7926} için.",

	-- Step 276: Get 8 Solid Stone
	-- {item:7912} Solid Stone
	["Get 8 {item:7912}"] = "8 {item:7912} edin",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 2 Solid Grinding Stones."] = "2 Solid Grinding Stone için.",

	-- Step 278: Craft 2 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 2 Solid Grinding Stones"] = "2 Solid Grinding Stone üret",

	-- Step 281: Craft 2 Mithril Coifs
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["Craft 2 Mithril Coifs"] = "2 Mithril Coif üret",

	-- Step 284: Craft 2 Heavy Mithril Boots
	-- {item:7933} Heavy Mithril Boots
	["Craft 2 {item:7933}"] = "2 {item:7933} üret",

	-- Step 285: Learn Heavy Mithril Breastplate
	-- {spell:9959} Heavy Mithril Breastplate
	["Learn {spell:9959}"] = "{spell:9959} öğren",

	-- Step 287: Craft 2 Heavy Mithril Breastplates
	-- plural, as words: Heavy Mithril Breastplates = {item:7930} Heavy Mithril Breastplate
	["Craft 2 Heavy Mithril Breastplates"] = "2 Heavy Mithril Breastplate üret",

	-- Step 288: Use Plans: Ornate Mithril Shoulders
	-- {item:7985} Plans: Ornate Mithril Shoulders
	["Use {item:7985}"] = "{item:7985} kullan",

	-- Step 290: Craft 1 Ornate Mithril Shoulders
	-- {item:7928} Ornate Mithril Shoulders
	["Craft 1 {item:7928}"] = "1 {item:7928} üret",

	-- Step 291: Use Plans: Ornate Mithril Pants
	-- {item:7983} Plans: Ornate Mithril Pants
	["Use {item:7983}"] = "{item:7983} kullan",

	-- Step 293: Craft 1 Ornate Mithril Pants
	-- {item:7926} Ornate Mithril Pants
	["Craft 1 {item:7926}"] = "1 {item:7926} üret",

	-- Step 294: Use Plans: Ornate Mithril Gloves
	-- {item:7984} Plans: Ornate Mithril Gloves
	["Use {item:7984}"] = "{item:7984} kullan",

	-- Step 296: Craft 1 Ornate Mithril Gloves
	-- {item:7927} Ornate Mithril Gloves
	["Craft 1 {item:7927}"] = "1 {item:7927} üret",

	-- Step 297: Hand in A Good Head On Your Shoulders
	-- {quest:2771} A Good Head On Your Shoulders
	["Hand in {quest:2771}"] = "{quest:2771} görevini teslim et",

	-- Step 298: Hand in The World At Your Feet
	-- {quest:2772} The World At Your Feet
	["Hand in {quest:2772}"] = "{quest:2772} görevini teslim et",

	-- Step 299: Hand in The Mithril Kid
	-- {quest:2773} The Mithril Kid
	["Hand in {quest:2773}"] = "{quest:2773} görevini teslim et",

	-- Step 300: Get 108 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 108 Mithril Bars"] = "108 Mithril Bar edin",
	-- plural, as words: Ornate Mithril Helms = {item:7937} Ornate Mithril Helm
	["For 4 Ornate Mithril Helms."] = "4 Ornate Mithril Helm için.",

	-- Step 301: Get 18 Truesilver Bars
	-- plural, as words: Truesilver Bars = {item:6037} Truesilver Bar
	["Get 18 Truesilver Bars"] = "18 Truesilver Bar edin",

	-- Step 302: Get 4 Black Pearls
	-- plural, as words: Black Pearls = {item:7971} Black Pearl
	["Get 4 Black Pearls"] = "4 Black Pearl edin",

	-- Step 303: Get 8 Thick Leather
	-- {item:4304} Thick Leather
	["Get 8 {item:4304}"] = "8 {item:4304} edin",
	-- {item:7936} Ornate Mithril Boots
	["For 2 {item:7936}."] = "2 {item:7936} için.",

	-- Step 304: Get 2 Aquamarine
	-- {item:7909} Aquamarine
	["Get 2 {item:7909}"] = "2 {item:7909} edin",

	-- Step 305: Get 1 Heart of Fire
	-- {item:7077} Heart of Fire
	["Get 1 {item:7077}"] = "1 {item:7077} edin",
	-- {item:7935} Ornate Mithril Breastplate
	["For 1 {item:7935}."] = "1 {item:7935} için.",

	-- Step 306: Get 28 Solid Stone
	-- {item:7912} Solid Stone
	["Get 28 {item:7912}"] = "28 {item:7912} edin",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 7 Solid Grinding Stones."] = "7 Solid Grinding Stone için.",

	-- Step 308: Craft 7 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 7 Solid Grinding Stones"] = "7 Solid Grinding Stone üret",

	-- Step 310: Craft 4 Ornate Mithril Helms
	-- plural, as words: Ornate Mithril Helms = {item:7937} Ornate Mithril Helm
	["Craft 4 Ornate Mithril Helms"] = "4 Ornate Mithril Helm üret",

	-- Step 311: Craft 2 Ornate Mithril Boots
	-- {item:7936} Ornate Mithril Boots
	["Craft 2 {item:7936}"] = "2 {item:7936} üret",

	-- Step 312: Craft 1 Ornate Mithril Breastplate
	-- {item:7935} Ornate Mithril Breastplate
	["Craft 1 {item:7935}"] = "1 {item:7935} üret",

	-- Step 313: Hand in The Art of the Armorsmith
	-- {quest:5283} The Art of the Armorsmith
	["Hand in {quest:5283}"] = "{quest:5283} görevini teslim et",

	-- Step 314: Hand in The Art of the Armorsmith
	-- {quest:5301} The Art of the Armorsmith
	["Hand in {quest:5301}"] = "{quest:5301} görevini teslim et",

	-- Step 315: Get 27 Star Ruby
	-- {item:7910} Star Ruby
	["Get 27 {item:7910}"] = "27 {item:7910} edin",
	-- {item:12425} Imperial Plate Bracers
	["For 27 {item:12425}."] = "27 {item:12425} için.",

	-- Step 318: Mine 560 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 560 {item:10620}"] = "560 {item:10620} kaz",
	-- {item:12425} Imperial Plate Bracers
	["For 27 {item:12425} and the plans."] = "27 {item:12425} ve planlar için.",

	-- Step 321: Smelt 560 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 560 Thorium Bars · Professions tab (K by default)"] = "560 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 325: Use Plans: Imperial Plate Bracers
	-- {item:12690} Plans: Imperial Plate Bracers
	["Use {item:12690}"] = "{item:12690} kullan",
	-- {item:12425} Imperial Plate Bracers
	["It teaches {item:12425}."] = "{item:12425} yapımını öğretir.",

	-- Step 327: Craft 27 Imperial Plate Bracers until 270
	-- {item:12425} Imperial Plate Bracers
	["Craft 27 {item:12425} until 270"] = "270'e kadar 27 {item:12425} üret",

	-- Step 328: Choose your weapon mastery
	["Choose your weapon mastery"] = "Silah ustalığını seç",
	-- {area:1583} Blackrock Spire
	["Axes, after {area:1583}"] = "Baltalar, {area:1583} sonrası",
	-- {area:2279} Stratholme
	["Hammers, after {area:2279}"] = "Çekiçler, {area:2279} sonrası",
	-- {area:2279} Stratholme
	["Swords, after {area:2279}"] = "Kılıçlar, {area:2279} sonrası",
	["Final once you finish its dungeon quest."] = "Zindan görevini bitirince kesinleşir.",

	-- Step 329: Accept Snakestone of the Shadow Huntress
	-- {quest:5306} Snakestone of the Shadow Huntress
	["Accept {quest:5306}"] = "{quest:5306} görevini al",

	-- Step 330: Complete Snakestone of the Shadow Huntress
	-- {quest:5306} Snakestone of the Shadow Huntress
	["Complete {quest:5306}"] = "{quest:5306} görevini tamamla",
	["A boss in Lower Blackrock Spire; a group of five."] = "Lower Blackrock Spire'da bir boss; beş kişilik grup.",

	-- Step 331: Hand in Snakestone of the Shadow Huntress
	-- {quest:5306} Snakestone of the Shadow Huntress
	["Hand in {quest:5306}"] = "{quest:5306} görevini teslim et",

	-- Step 332: Accept Sweet Serenity
	-- {quest:5305} Sweet Serenity
	["Accept {quest:5305}"] = "{quest:5305} görevini al",

	-- Step 333: Complete Sweet Serenity
	-- {quest:5305} Sweet Serenity
	["Complete {quest:5305}"] = "{quest:5305} görevini tamamla",
	-- {area:2279} Stratholme
	["A boss in {area:2279}; a group of five."] = "{area:2279}'da bir boss; beş kişilik grup.",

	-- Step 334: Hand in Sweet Serenity
	-- {quest:5305} Sweet Serenity
	["Hand in {quest:5305}"] = "{quest:5305} görevini teslim et",

	-- Step 335: Accept Corruption
	["Accept Corruption"] = "Corruption görevini al",

	-- Step 336: Complete Corruption
	["Complete Corruption"] = "Corruption görevini tamamla",

	-- Step 337: Hand in Corruption
	["Hand in Corruption"] = "Corruption görevini teslim et",

	-- Step 338: Buy Plans: Radiant Boots at the Auction House
	-- {item:12697} Plans: Radiant Boots
	["Buy {item:12697} at the Auction House"] = "Auction House'tan {item:12697} satın al",
	["The cheapest way to 300 when both plans are listed."] = "İki plan da satıştaysa 300'e giden en ucuz yol.",

	-- Step 339: Buy Plans: Radiant Leggings at the Auction House
	-- {item:12713} Plans: Radiant Leggings
	["Buy {item:12713} at the Auction House"] = "Auction House'tan {item:12713} satın al",

	-- Step 340: Buy Plans: Thorium Leggings at the Auction House
	-- {item:12704} Plans: Thorium Leggings
	["Buy {item:12704} at the Auction House"] = "Auction House'tan {item:12704} satın al",
	["Next cheapest; the plans are learned at 275."] = "Bir sonraki en ucuz yol; plan 275'te öğrenilir.",

	-- Step 341: Use Plans: Radiant Boots
	-- {item:12697} Plans: Radiant Boots
	["Use {item:12697}"] = "{item:12697} kullan",
	-- {item:12419} Radiant Boots
	["It teaches {item:12419}."] = "{item:12419} yapımını öğretir.",

	-- Step 342: Get 88 Hearts of Fire
	["Get 88 Hearts of Fire"] = "88 Heart of Fire edin",
	-- {item:12419} Radiant Boots
	["For 22 {item:12419}."] = "22 {item:12419} için.",

	-- Step 343: Mine 868 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 868 {item:10620}"] = "868 {item:10620} kaz",

	-- Step 346: Smelt 308 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 308 Thorium Bars · Professions tab (K by default)"] = "308 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 348: Craft 22 Radiant Boots until 290
	-- {item:12419} Radiant Boots
	["Craft 22 {item:12419} until 290"] = "290'a kadar 22 {item:12419} üret",

	-- Step 349: Get 40 Hearts of Fire
	["Get 40 Hearts of Fire"] = "40 Heart of Fire edin",
	-- {item:12420} Radiant Leggings
	["For 10 {item:12420}."] = "10 {item:12420} için.",

	-- Step 350: Mine 200 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 200 {item:10620}"] = "200 {item:10620} kaz",

	-- Step 353: Smelt 200 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 200 Thorium Bars · Professions tab (K by default)"] = "200 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 354: Use Plans: Radiant Leggings
	-- {item:12713} Plans: Radiant Leggings
	["Use {item:12713}"] = "{item:12713} kullan",
	-- {item:12420} Radiant Leggings
	["It teaches {item:12420}."] = "{item:12420} yapımını öğretir.",

	-- Step 356: Craft 10 Radiant Leggings until 300
	-- {item:12420} Radiant Leggings
	["Craft 10 {item:12420} until 300"] = "300'e kadar 10 {item:12420} üret",

	-- Step 364: Get 20 Star Ruby
	-- {item:7910} Star Ruby
	["Get 20 {item:7910}"] = "20 {item:7910} edin",
	-- {quest:7658} Imperial Plate Leggings
	["For 10 {quest:7658}."] = "10 {quest:7658} için.",

	-- Step 365: Mine 500 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 500 {item:10620}"] = "500 {item:10620} kaz",
	-- {quest:7658} Imperial Plate Leggings
	["For 10 {quest:7658} and the plans."] = "10 {quest:7658} ve planlar için.",

	-- Step 368: Smelt 500 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 500 Thorium Bars · Professions tab (K by default)"] = "500 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 369: Hand in Imperial Plate Leggings
	-- {quest:7658} Imperial Plate Leggings
	["Hand in {quest:7658}"] = "{quest:7658} görevini teslim et",

	-- Step 370: Use Plans: Imperial Plate Leggings
	-- {item:12715} Plans: Imperial Plate Leggings
	["Use {item:12715}"] = "{item:12715} kullan",
	-- {quest:7658} Imperial Plate Leggings
	["It teaches {quest:7658}."] = "{quest:7658} yapımını öğretir.",

	-- Step 372: Craft 10 Imperial Plate Leggings until 300
	-- {item:12429} Imperial Plate Leggings
	["Craft 10 {item:12429} until 300"] = "300'e kadar 10 {item:12429} üret",

	-- Step 373: Get 11 Star Ruby
	-- {item:7910} Star Ruby
	["Get 11 {item:7910}"] = "11 {item:7910} edin",
	-- {item:12425} Imperial Plate Bracers
	["For 11 {item:12425}."] = "11 {item:12425} için.",

	-- Step 374: Mine 780 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 780 {item:10620}"] = "780 {item:10620} kaz",

	-- Step 377: Smelt 220 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 220 Thorium Bars · Professions tab (K by default)"] = "220 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 378: Use Plans: Imperial Plate Bracers
	["Taught at 245, earlier in the guide."] = "Rehberin önceki kısmında, 245'te öğrenildi.",

	-- Step 380: Craft 11 Imperial Plate Bracers until 275
	-- {item:12425} Imperial Plate Bracers
	["Craft 11 {item:12425} until 275"] = "275'e kadar 11 {item:12425} üret",

	-- Step 381: Get 108 Red Power Crystals
	-- plural, as words: Red Power Crystals = {item:11186} Red Power Crystal
	["Get 108 Red Power Crystals"] = "108 Red Power Crystal edin",
	-- {item:12414} Thorium Leggings
	["For 27 {item:12414}."] = "27 {item:12414} için.",

	-- Step 382: Mine 702 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 702 {item:10620}"] = "702 {item:10620} kaz",

	-- Step 385: Smelt 702 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 702 Thorium Bars · Professions tab (K by default)"] = "702 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 386: Use Plans: Thorium Leggings
	-- {item:12704} Plans: Thorium Leggings
	["Use {item:12704}"] = "{item:12704} kullan",
	-- {item:12414} Thorium Leggings
	["It teaches {item:12414}."] = "{item:12414} yapımını öğretir.",

	-- Step 388: Craft 27 Thorium Leggings until 300
	-- {item:12414} Thorium Leggings
	["Craft 27 {item:12414} until 300"] = "300'e kadar 27 {item:12414} üret",

	-- Step 389: Get 20 Aquamarine
	-- {item:7909} Aquamarine
	["Get 20 {item:7909}"] = "20 {item:7909} edin",
	-- {quest:7654} Imperial Plate Boots
	["For 20 {quest:7654}."] = "20 {quest:7654} için.",

	-- Step 391: Mine 1280 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 1280 {item:10620}"] = "1280 {item:10620} kaz",
	-- {quest:7654} Imperial Plate Boots
	["For 20 {quest:7654} and the plans."] = "20 {quest:7654} ve planlar için.",

	-- Step 394: Smelt 720 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 720 Thorium Bars · Professions tab (K by default)"] = "720 Thorium Bar erit · Professions sekmesi (varsayılan K)",

	-- Step 395: Hand in Imperial Plate Boots
	-- {quest:7654} Imperial Plate Boots
	["Hand in {quest:7654}"] = "{quest:7654} görevini teslim et",

	-- Step 396: Use Plans: Imperial Plate Boots
	-- {item:12700} Plans: Imperial Plate Boots
	["Use {item:12700}"] = "{item:12700} kullan",
	-- {quest:7654} Imperial Plate Boots
	["It teaches {quest:7654}."] = "{quest:7654} yapımını öğretir.",

	-- Step 398: Craft 20 Imperial Plate Boots until 290
	-- {item:12426} Imperial Plate Boots
	["Craft 20 {item:12426} until 290"] = "290'a kadar 20 {item:12426} üret",
}
