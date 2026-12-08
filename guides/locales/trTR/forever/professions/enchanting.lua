-- Turkish (trTR): the guide forever/professions/enchanting (forever/professions/enchanting.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Enchanting
	-- {skill:333} Enchanting
	["Learn {skill:333}"] = "{skill:333} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Buy 1 Copper Rod
	-- {item:6217} Copper Rod
	["Buy 1 {item:6217}"] = "1 {item:6217} satın al",
	-- {item:6218} Runed Copper Rod
	["For 1 {item:6218}."] = "1 {item:6218} için.",

	-- Step 3: Buy 19 Motes of Magic
	["Buy 19 Motes of Magic"] = "19 Mote of Magic satın al",
	["For the crafts to 70."] = "70'e kadarki üretimler için.",

	-- Step 4: Craft 1 Runed Copper Rod
	-- {item:6218} Runed Copper Rod
	["Craft 1 {item:6218}"] = "1 {item:6218} üret",
	["A tool: it stays in your bags; every enchant needs it."] = "Bir alet: çantanda kalır; her enchant bunu ister.",

	-- Step 5: Disenchant green items until 20 · Disenchant: Professions tab (K by default)
	["Disenchant green items until 20 · Disenchant: Professions tab (K by default)"] = "20'ye kadar yeşil eşyaları disenchant et · Disenchant: Professions sekmesi (varsayılan K)",
	["Nearly every item gives a point below 20."] = "20'nin altında neredeyse her eşya bir puan verir.",
	["from quests and mobs"] = "görevlerden ve yaratıklardan",
	["Disenchant greens you have"] = "Elindeki yeşil eşyaları disenchant et",
	["Auction House · item level 5-15"] = "Auction House · eşya seviyesi 5-15",
	["Buy cheap greens"] = "Ucuz yeşil eşyalar satın al",
	["They get you to 20"] = "Seni 20'ye çıkarırlar",
	["Skip to the bracer enchants"] = "Bracer enchantlarına geç",

	-- Step 6: Buy 18 Motes of Magic
	["Buy 18 Motes of Magic"] = "",
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["For 18 {spell:7418}."] = "",

	-- Step 7: Craft 18 Enchant Bracer - Inferior Stamina until 20
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["Craft 18 {spell:7418} until 20"] = "20'ye kadar 18 kez {spell:7418} yap",
	["Only if disenchanting didn't get you to 20."] = "Yalnızca disenchant seni 20'ye çıkarmadıysa.",

	-- Step 8: Get 50 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 50 {item:10940} · Disenchant: Professions tab (K by default)"] = "50 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["For 50 {spell:7420}."] = "50 kez {spell:7420} için.",

	-- Step 9: Learn Enchant Chest - Inferior Stamina
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Learn {spell:7420}"] = "{spell:7420} öğren",

	-- Step 10: Craft 50 Enchant Chest - Inferior Stamina until 70
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 50 {spell:7420} until 70"] = "70'e kadar 50 kez {spell:7420} yap",
	["Any chest piece you wear or carry takes them all."] = "Giydiğin ya da taşıdığın herhangi bir göğüslüğe hepsini yapabilirsin.",

	-- Step 11: Get 69 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 69 {item:10940} · Disenchant: Professions tab (K by default)"] = "69 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 109."] = "109'a kadarki üretimler için.",

	-- Step 12: Train Journeyman Enchanting
	-- {skill:333} Enchanting
	["Train Journeyman {skill:333}"] = "Journeyman {skill:333} eğitimini al",

	-- Step 13: Learn Enchant Bracer - Minor Stamina
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Learn {spell:7457}"] = "{spell:7457} öğren",
	["For 85-100: taught now, saving a trip."] = "85-100 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 14: Learn Enchant Cloak - Minor Protection
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Learn {spell:7771}"] = "{spell:7771} öğren",
	["For 100-109: taught now, saving a trip."] = "100-109 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 15: Learn Enchant Chest - Inferior Stamina
	["Taught at 20, earlier in the guide."] = "Bunu rehberde daha önce, 20'de öğrendin.",

	-- Step 16: Craft 21 Enchant Chest - Inferior Stamina until 85
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 21 {spell:7420} until 85"] = "85'e kadar 21 kez {spell:7420} yap",

	-- Step 17: Craft 15 Enchant Bracer - Minor Stamina until 100
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Craft 15 {spell:7457} until 100"] = "100'e kadar 15 kez {spell:7457} yap",

	-- Step 18: Craft 9 Enchant Cloak - Minor Protection until 109
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 9 {spell:7771} until 109"] = "109'a kadar 9 kez {spell:7771} yap",
	["Any cloak you wear or carry takes them all."] = "Giydiğin ya da taşıdığın herhangi bir pelerine hepsini yapabilirsin.",

	-- Step 19: Get 1 Shadowgem
	-- {item:1210} Shadowgem
	["Get 1 {item:1210}"] = "1 {item:1210} edin",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}."] = "1 {item:6339} için.",

	-- Step 20: Get 1 Silver Rod
	-- {item:6338} Silver Rod
	["Get 1 {item:6338}"] = "1 {item:6338} edin",

	-- Step 21: Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Lesser Magic Essences = {item:10938} Lesser Magic Essence
	["Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)"] = "4 Lesser Magic Essence edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 22: Get 3 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 3 {item:10940} · Disenchant: Professions tab (K by default)"] = "3 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 23: Learn Runed Silver Rod
	-- {spell:7795} Runed Silver Rod
	["Learn {spell:7795}"] = "{spell:7795} öğren",

	-- Step 24: Craft 1 Runed Silver Rod
	-- {item:6339} Runed Silver Rod
	["Craft 1 {item:6339}"] = "1 {item:6339} üret",
	["A tool: the enchants from 130 need it in your bags."] = "Bir alet: 130'dan itibaren enchantlar bunun çantanda olmasını ister.",

	-- Step 25: Get 138 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 138 {item:10940} · Disenchant: Professions tab (K by default)"] = "138 {item:10940} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 150."] = "150'ye kadarki üretimler için.",

	-- Step 26: Learn Enchant Cloak - Minor Protection
	["Taught at 70, earlier in the guide."] = "Bunu rehberde daha önce, 70'te öğrendin.",

	-- Step 27: Craft 29 Enchant Cloak - Minor Protection until 130
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 29 {spell:7771} until 130"] = "130'a kadar 29 kez {spell:7771} yap",
	["Short of 130? The boots next carry on from there."] = "130'a ulaşamadıysan sıradaki bot enchantları kaldığın yerden devam ettirir.",

	-- Step 28: Learn Enchant Boots - Minor Stamina
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Learn {spell:7863}"] = "{spell:7863} öğren",

	-- Step 29: Craft 20 Enchant Boots - Minor Stamina until 150
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Craft 20 {spell:7863} until 150"] = "150'ye kadar 20 kez {spell:7863} yap",
	["Any boots you wear or carry take them all."] = "Giydiğin ya da taşıdığın herhangi bir bota hepsini yapabilirsin.",

	-- Step 30: Buy 41 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 41 Leaded Vials"] = "41 Leaded Vial satın al",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil · Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 16 Minor Mana Oils and 25 Lesser Wizard Oils."] = "16 Minor Mana Oil ve 25 Lesser Wizard Oil için.",

	-- Step 31: Buy 32 Maple Seeds
	-- plural, as words: Maple Seeds = {item:17034} Maple Seed
	["Buy 32 Maple Seeds"] = "32 Maple Seed satın al",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["For 16 Minor Mana Oils."] = "16 Minor Mana Oil için.",

	-- Step 32: Buy 50 Stranglethorn Seeds
	-- plural, as words: Stranglethorn Seeds = {item:17035} Stranglethorn Seed
	["Buy 50 Stranglethorn Seeds"] = "50 Stranglethorn Seed satın al",
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 25 Lesser Wizard Oils."] = "25 Lesser Wizard Oil için.",

	-- Step 33: Get 1 Iridescent Pearl
	-- {item:5500} Iridescent Pearl
	["Get 1 {item:5500}"] = "1 {item:5500} edin",
	-- {item:11130} Runed Golden Rod
	["For 1 {item:11130}."] = "1 {item:11130} için.",

	-- Step 34: Get 1 Greater Astral Essence · Disenchant: Professions tab (K by default)
	-- {item:11082} Greater Astral Essence
	["Get 1 {item:11082} · Disenchant: Professions tab (K by default)"] = "1 {item:11082} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 35: Get 1 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 1 {item:11083} · Disenchant: Professions tab (K by default)"] = "1 {item:11083} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 36: Get 1 Golden Rod
	-- {item:11128} Golden Rod
	["Get 1 {item:11128}"] = "1 {item:11128} edin",

	-- Step 37: Train Expert Enchanting
	-- {skill:333} Enchanting
	["Train Expert {skill:333}"] = "Expert {skill:333} eğitimini al",

	-- Step 38: Learn Runed Golden Rod
	-- {spell:13628} Runed Golden Rod
	["Learn {spell:13628}"] = "{spell:13628} öğren",

	-- Step 39: Craft 1 Runed Golden Rod
	-- {item:11130} Runed Golden Rod
	["Craft 1 {item:11130}"] = "1 {item:11130} üret",
	["A tool: the enchants from 160 need it in your bags."] = "Bir alet: 160'tan itibaren enchantlar bunun çantanda olmasını ister.",

	-- Step 40: Buy 16 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 16 Leaded Vials"] = "",

	-- Step 42: Get 60 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 60 {item:11083} · Disenchant: Professions tab (K by default)"] = "60 {item:11083} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 200."] = "200'e kadarki üretimler için.",

	-- Step 43: Buy Formula: Minor Mana Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "{item:20752} satın al · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} veya {npc:257020}",

	-- Step 44: Buy Formula: Minor Mana Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "{item:20752} satın al · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} veya {npc:257020}",

	-- Step 45: Use Formula: Minor Mana Oil
	-- {item:20752} Formula: Minor Mana Oil
	["Use {item:20752}"] = "{item:20752} kullan",
	-- {item:20745} Minor Mana Oil
	["It teaches {item:20745}."] = "{item:20745} tarifini öğretir.",

	-- Step 46: Craft 16 Minor Mana Oils until 165
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["Craft 16 Minor Mana Oils until 165"] = "165'e kadar 16 Minor Mana Oil üret",

	-- Step 47: Learn Enchant Boots - Lesser Agility
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Learn {spell:13637}"] = "{spell:13637} öğren",

	-- Step 48: Craft 44 Enchant Boots - Lesser Agility until 200
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Craft 44 {spell:13637} until 200"] = "200'e kadar 44 kez {spell:13637} yap",
	["Yellow from 180: short of 200? A few more do it."] = "180'de sarıya döner: 200'e ulaşamadıysan birkaç tane daha yap, yeter.",

	-- Step 49: Get 1 Black Pearl
	-- {item:7971} Black Pearl
	["Get 1 {item:7971}"] = "1 {item:7971} edin",
	-- {item:11145} Runed Truesilver Rod
	["For 1 {item:11145}."] = "1 {item:11145} için.",

	-- Step 50: Get 1 Greater Mystic Essence · Disenchant: Professions tab (K by default)
	-- {item:11135} Greater Mystic Essence
	["Get 1 {item:11135} · Disenchant: Professions tab (K by default)"] = "1 {item:11135} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 51: Get 1 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 1 {item:11137} · Disenchant: Professions tab (K by default)"] = "1 {item:11137} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 52: Get 1 Truesilver Rod
	-- {item:11144} Truesilver Rod
	["Get 1 {item:11144}"] = "1 {item:11144} edin",

	-- Step 53: Learn Runed Truesilver Rod
	-- {spell:13702} Runed Truesilver Rod
	["Learn {spell:13702}"] = "{spell:13702} öğren",

	-- Step 54: Craft 1 Runed Truesilver Rod
	-- {item:11145} Runed Truesilver Rod
	["Craft 1 {item:11145}"] = "1 {item:11145} üret",
	["A tool: the enchants from 205 need it in your bags."] = "Bir alet: 205'ten itibaren enchantlar bunun çantanda olmasını ister.",

	-- Step 55: Buy 25 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 25 Leaded Vials"] = "",

	-- Step 57: Get 30 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 30 {item:11137} · Disenchant: Professions tab (K by default)"] = "30 {item:11137} edin · Disenchant: Professions sekmesi (varsayılan K)",
	["For the crafts to 225."] = "225'e kadarki üretimler için.",

	-- Step 58: Buy Formula: Lesser Wizard Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "{item:20753} satın al · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} veya {npc:257020}",

	-- Step 59: Buy Formula: Lesser Wizard Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "{item:20753} satın al · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} veya {npc:257020}",

	-- Step 60: Use Formula: Lesser Wizard Oil
	-- {item:20753} Formula: Lesser Wizard Oil
	["Use {item:20753}"] = "{item:20753} kullan",
	-- {item:20746} Lesser Wizard Oil
	["It teaches {item:20746}."] = "{item:20746} tarifini öğretir.",

	-- Step 61: Craft 25 Lesser Wizard Oils until 220
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["Craft 25 Lesser Wizard Oils until 220"] = "220'ye kadar 25 Lesser Wizard Oil üret",

	-- Step 62: Learn Enchant Cloak - Greater Defense
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Learn {spell:13746}"] = "{spell:13746} öğren",

	-- Step 63: Craft 5 Enchant Cloak - Greater Defense until 225
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Craft 5 {spell:13746} until 225"] = "225'e kadar 5 kez {spell:13746} yap",

	-- Step 64: Buy 52 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 52 Crystal Vials"] = "52 Crystal Vial satın al",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil · Wizard Oils = {item:20750} Wizard Oil
	["For 26 Lesser Mana Oils and 26 Wizard Oils."] = "26 Lesser Mana Oil ve 26 Wizard Oil için.",

	-- Step 65: Get 34 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 34 {item:11137} · Disenchant: Professions tab (K by default)"] = "34 {item:11137} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:13815} Enchant Gloves - Agility
	["For 34 {spell:13815}."] = "34 kez {spell:13815} için.",

	-- Step 66: Go to Uldaman
	-- {area:1517} Uldaman
	["Go to {area:1517}"] = "{area:1517}'a git",
	-- {npc:11073} Annora
	["Needs level 35. Only {npc:11073} trains Artisan."] = "35. seviye gerekir. Artisan eğitimini yalnızca {npc:11073} verir.",

	-- Step 67: Train Artisan Enchanting · Annora
	-- {skill:333} Enchanting · {npc:11073} Annora
	["Train Artisan {skill:333} · {npc:11073}"] = "Artisan {skill:333} eğitimini al · {npc:11073}",
	["She appears once her room is cleared: a group helps."] = "Odası temizlenince ortaya çıkar: grupla gitmek işini kolaylaştırır.",

	-- Step 68: Learn Enchant Gloves - Agility
	-- {spell:13815} Enchant Gloves - Agility
	["Learn {spell:13815}"] = "{spell:13815} öğren",

	-- Step 69: Craft 34 Enchant Gloves - Agility until 250
	-- {spell:13815} Enchant Gloves - Agility
	["Craft 34 {spell:13815} until 250"] = "250'ye kadar 34 kez {spell:13815} yap",
	["Yellow from 230: short of 250? A few more do it."] = "230'da sarıya döner: 250'ye ulaşamadıysan birkaç tane daha yap, yeter.",

	-- Step 70: Buy 26 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 26 Crystal Vials"] = "",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils."] = "26 Lesser Mana Oil için.",

	-- Step 71: Get 26 Purple Lotus
	-- {item:8831} Purple Lotus
	["Get 26 {item:8831}"] = "26 {item:8831} edin",

	-- Step 72: Get 26 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 26 {item:11176} · Disenchant: Professions tab (K by default)"] = "26 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 73: Buy Formula: Lesser Mana Oil · Kania
	-- {item:20754} Formula: Lesser Mana Oil · {npc:15419} Kania
	["Buy {item:20754} · {npc:15419}"] = "{item:20754} satın al · {npc:15419}",

	-- Step 74: Use Formula: Lesser Mana Oil
	-- {item:20754} Formula: Lesser Mana Oil
	["Use {item:20754}"] = "{item:20754} kullan",
	-- {item:20747} Lesser Mana Oil
	["It teaches {item:20747}."] = "{item:20747} tarifini öğretir.",

	-- Step 75: Craft 26 Lesser Mana Oils until 270
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["Craft 26 Lesser Mana Oils until 270"] = "270'e kadar 26 Lesser Mana Oil üret",

	-- Step 76: Get 30 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 30 {item:11176} · Disenchant: Professions tab (K by default)"] = "30 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 5 {spell:20017}."] = "5 kez {spell:20017} için.",

	-- Step 77: Buy Formula: Enchant Shield - Greater Stamina · Mythrin'dir
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4229} Mythrin'dir
	["Buy {item:16217} · {npc:4229}"] = "{item:16217} satın al · {npc:4229}",

	-- Step 78: Buy Formula: Enchant Shield - Greater Stamina · Daniel Bartlett
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4561} Daniel Bartlett
	["Buy {item:16217} · {npc:4561}"] = "{item:16217} satın al · {npc:4561}",

	-- Step 79: Use Formula: Enchant Shield - Greater Stamina
	-- {item:16217} Formula: Enchant Shield - Greater Stamina
	["Use {item:16217}"] = "{item:16217} kullan",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["It teaches {spell:20017}."] = "{spell:20017} öğretir.",

	-- Step 80: Craft 5 Enchant Shield - Greater Stamina until 275
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 5 {spell:20017} until 275"] = "275'e kadar 5 kez {spell:20017} yap",
	["Any shield takes them all; they come back at 295."] = "Hepsini herhangi bir kalkana yapabilirsin; 295'te bunlara geri döneceksin.",

	-- Step 81: Buy 26 Crystal Vials
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils."] = "26 Wizard Oil için.",

	-- Step 82: Get 52 Firebloom
	-- {object:2866} Firebloom
	["Get 52 {object:2866}"] = "52 {object:2866} edin",

	-- Step 83: Get 78 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 78 {item:16204} · Disenchant: Professions tab (K by default)"] = "78 {item:16204} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 84: Buy Formula: Wizard Oil · Kania
	-- {item:20755} Formula: Wizard Oil · {npc:15419} Kania
	["Buy {item:20755} · {npc:15419}"] = "{item:20755} satın al · {npc:15419}",

	-- Step 85: Use Formula: Wizard Oil
	-- {item:20755} Formula: Wizard Oil
	["Use {item:20755}"] = "{item:20755} kullan",
	-- {item:20750} Wizard Oil
	["It teaches {item:20750}."] = "{item:20750} tarifini öğretir.",

	-- Step 86: Craft 26 Wizard Oils until 295
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["Craft 26 Wizard Oils until 295"] = "295'e kadar 26 Wizard Oil üret",

	-- Step 87: Get 48 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 48 {item:11176} · Disenchant: Professions tab (K by default)"] = "48 {item:11176} edin · Disenchant: Professions sekmesi (varsayılan K)",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 8 {spell:20017}."] = "8 kez {spell:20017} için.",

	-- Step 90: Use Formula: Enchant Shield - Greater Stamina
	["Taught at 270, earlier in the guide."] = "Bunu rehberde daha önce, 270'te öğrendin.",

	-- Step 91: Craft 8 Enchant Shield - Greater Stamina until 299
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 8 {spell:20017} until 299"] = "299'a kadar 8 kez {spell:20017} yap",
	["No use for the rod yet? One more shield does it."] = "Çubuğa henüz ihtiyacın yoksa bir kalkan daha yap, yeter.",

	-- Step 92: Get 1 Golden Pearl
	-- {item:13926} Golden Pearl
	["Get 1 {item:13926}"] = "1 {item:13926} edin",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}."] = "1 {item:16207} için.",

	-- Step 93: Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Small Brilliant Shards = {item:14343} Small Brilliant Shard
	["Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)"] = "4 Small Brilliant Shard edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 94: Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)"] = "2 Large Brilliant Shard edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 95: Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Greater Eternal Essences = {item:16203} Greater Eternal Essence
	["Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)"] = "4 Greater Eternal Essence edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 96: Get 10 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 10 {item:16204} · Disenchant: Professions tab (K by default)"] = "10 {item:16204} edin · Disenchant: Professions sekmesi (varsayılan K)",

	-- Step 97: Get 1 Arcanite Rod
	-- {item:16206} Arcanite Rod
	["Get 1 {item:16206}"] = "1 {item:16206} edin",

	-- Step 98: Buy Formula: Runed Arcanite Rod · Lorelae Wintersong
	-- {item:16243} Formula: Runed Arcanite Rod · {npc:12022} Lorelae Wintersong
	["Buy {item:16243} · {npc:12022}"] = "{item:16243} satın al · {npc:12022}",

	-- Step 99: Use Formula: Runed Arcanite Rod
	-- {item:16243} Formula: Runed Arcanite Rod
	["Use {item:16243}"] = "{item:16243} kullan",
	-- {item:16207} Runed Arcanite Rod
	["It teaches {item:16207}."] = "{item:16207} tarifini öğretir.",

	-- Step 100: Craft 1 Runed Arcanite Rod until 300
	-- {item:16207} Runed Arcanite Rod
	["Craft 1 {item:16207} until 300"] = "300'e kadar 1 {item:16207} üret",
	["A tool: many enchants at 300 need this rod."] = "Bir alet: 300'deki birçok enchant bu çubuğu ister.",
}
