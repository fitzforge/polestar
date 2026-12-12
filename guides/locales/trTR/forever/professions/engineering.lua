-- Turkish (trTR): the guide forever/professions/engineering (forever/professions/engineering.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Engineering
	-- {skill:202} Engineering
	["Learn {skill:202}"] = "{skill:202} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Buy a Blacksmith Hammer
	-- {item:5956} Blacksmith Hammer
	["Buy a {item:5956}"] = "Bir {item:5956} satın al",
	["A tool: it stays in your bags; most recipes need it."] = "Bir alet: çantanda kalır; çoğu tarif onu ister.",

	-- Step 3: Get 56 Rough Stone
	-- {item:2835} Rough Stone
	["Get 56 {item:2835}"] = "56 {item:2835} edin",
	-- {spell:3918} Rough Blasting Powder
	["For 56 {spell:3918}."] = "56 kez {spell:3918} için.",

	-- Step 4: Craft 56 Rough Blasting Powder · keep them for the bombs at 56
	-- {spell:3918} Rough Blasting Powder
	["Craft 56 {spell:3918} · keep them for the bombs at 56"] = "56 kez {spell:3918} yap · bunları 56'daki bombalar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 35."] = "Bunlar {skill:202} becerini yaklaşık 35'e çıkarır.",

	-- Step 5: Get 34 Copper Bars
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Get 34 Copper Bars"] = "34 Copper Bar edin",
	-- {item:6219} Arclight Spanner
	["For 28 Handfuls of Copper Bolts and 1 {item:6219}."] = "28 Handful of Copper Bolts ve 1 {item:6219} için.",

	-- Step 6: Learn Handful of Copper Bolts
	-- {spell:3922} Handful of Copper Bolts
	["Learn {spell:3922}"] = "{spell:3922} öğren",

	-- Step 7: Go to an anvil
	["Go to an anvil"] = "Bir örse git",
	["Anvil"] = "Örs",

	-- Step 8: Craft 28 Handfuls of Copper Bolts · keep them for the bombs at 56
	["Craft 28 Handfuls of Copper Bolts · keep them for the bombs at 56"] = "28 Handful of Copper Bolts üret · bunları 56'daki bombalar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 55."] = "Bunlar {skill:202} becerini yaklaşık 55'e çıkarır.",

	-- Step 9: Learn Arclight Spanner
	-- {spell:7430} Arclight Spanner
	["Learn {spell:7430}"] = "{spell:7430} öğren",

	-- Step 11: Craft 1 Arclight Spanner
	-- {item:6219} Arclight Spanner
	["Craft 1 {item:6219}"] = "1 {item:6219} üret",
	["A tool: it stays in your bags; many recipes need it."] = "Bir alet: çantanda kalır; birçok tarif bunu ister.",

	-- Step 12: Buy 25 Weak Flux
	-- {item:2880} Weak Flux
	["Buy 25 {item:2880}"] = "25 {item:2880} satın al",
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["For 25 Bronze Tubes."] = "25 Bronze Tube için.",

	-- Step 13: Get 28 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 28 {item:2589}"] = "28 {item:2589} edin",
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["For 28 Rough Copper Bombs."] = "28 Rough Copper Bomb için.",

	-- Step 14: Get 28 Copper Bars
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Get 28 Copper Bars"] = "28 Copper Bar edin",
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["For 28 Rough Copper Bombs. The bars, not the ore."] = "28 Rough Copper Bomb için. Cevher değil, külçe gerekiyor.",

	-- Step 15: Train Journeyman Engineering
	-- {skill:202} Engineering
	["Train Journeyman {skill:202}"] = "Journeyman {skill:202} eğitimini al",

	-- Step 16: Learn Rough Copper Bomb
	-- {spell:3923} Rough Copper Bomb
	["Learn {spell:3923}"] = "{spell:3923} öğren",

	-- Step 17: Get 56 Rough Stone
	-- {spell:3918} Rough Blasting Powder
	["For 56 {spell:3918}, if yours are gone."] = "",

	-- Step 18: Craft 56 Rough Blasting Powder
	-- {spell:3918} Rough Blasting Powder
	["Craft 56 {spell:3918}"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 19: Get 28 Copper Bars
	["For 28 Handfuls of Copper Bolts, if yours are gone."] = "",

	-- Step 20: Learn Handful of Copper Bolts
	["Taught at 35, earlier in the guide."] = "",

	-- Step 22: Craft 28 Handfuls of Copper Bolts
	["Craft 28 Handfuls of Copper Bolts"] = "",

	-- Step 24: Craft 28 Rough Copper Bombs until 75
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["Craft 28 Rough Copper Bombs until 75"] = "75'e kadar 28 Rough Copper Bomb üret",

	-- Step 25: Get 51 Coarse Stone
	-- {item:2836} Coarse Stone
	["Get 51 {item:2836}"] = "51 {item:2836} edin",
	-- {spell:3929} Coarse Blasting Powder
	["For 51 {spell:3929}."] = "51 kez {spell:3929} için.",

	-- Step 26: Learn Coarse Blasting Powder
	-- {spell:3929} Coarse Blasting Powder
	["Learn {spell:3929}"] = "{spell:3929} öğren",

	-- Step 27: Learn Coarse Dynamite
	-- {spell:3931} Coarse Dynamite
	["Learn {spell:3931}"] = "{spell:3931} öğren",
	["For 90-100: taught now, saving a trip."] = "90-100 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 28: Craft 51 Coarse Blasting Powder · keep them for the dynamite at 90
	-- {spell:3929} Coarse Blasting Powder
	["Craft 51 {spell:3929} · keep them for the dynamite at 90"] = "51 kez {spell:3929} yap · bunları 90'daki dinamitler için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 90."] = "Bunlar {skill:202} becerini yaklaşık 90'a çıkarır.",

	-- Step 29: Get 17 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 17 {item:2589}"] = "17 {item:2589} edin",
	-- plural, as words: Coarse Dynamites = {spell:3931} Coarse Dynamite
	["For 17 Coarse Dynamites."] = "17 Coarse Dynamite için.",

	-- Step 30: Get 51 Coarse Stone
	-- {spell:3929} Coarse Blasting Powder
	["For 51 {spell:3929}, if yours are gone."] = "",

	-- Step 31: Learn Coarse Blasting Powder
	["Taught at 75, earlier in the guide."] = "Bunu rehberde daha önce, 75'te öğrendin.",

	-- Step 32: Craft 51 Coarse Blasting Powder
	-- {spell:3929} Coarse Blasting Powder
	["Craft 51 {spell:3929}"] = "",

	-- Step 34: Craft 17 Coarse Dynamites until 100
	-- plural, as words: Coarse Dynamites = {spell:3931} Coarse Dynamite
	["Craft 17 Coarse Dynamites until 100"] = "100'e kadar 17 Coarse Dynamite üret",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Green from 97; the Silver Contacts next carry on."] = "97'de yeşile döner; sıradaki Silver Contact'lar kaldığın yerden devam ettirir.",

	-- Step 35: Get 5 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 5 Silver Bars"] = "5 Silver Bar edin",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["For 5 Silver Contacts."] = "5 Silver Contact için.",

	-- Step 36: Learn Silver Contact
	-- {spell:3973} Silver Contact
	["Learn {spell:3973}"] = "{spell:3973} öğren",

	-- Step 37: Craft 5 Silver Contacts until 105
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Craft 5 Silver Contacts until 105"] = "105'e kadar 5 Silver Contact üret",

	-- Step 39: Get 50 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 50 Bronze Bars"] = "50 Bronze Bar edin",
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["For 25 Bronze Tubes. The bars, not the ore."] = "25 Bronze Tube için. Cevher değil, külçe gerekiyor.",

	-- Step 40: Learn Bronze Tube
	-- {spell:3938} Bronze Tube
	["Learn {spell:3938}"] = "{spell:3938} öğren",

	-- Step 42: Craft 25 Bronze Tubes · keep 10 for the scopes at 125
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["Craft 25 Bronze Tubes · keep 10 for the scopes at 125"] = "25 Bronze Tube üret · 10 tanesini 125'teki dürbünler için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 125."] = "Bunlar {skill:202} becerini yaklaşık 125'e çıkarır.",

	-- Step 43: Get 10 Moss Agate
	-- {item:1206} Moss Agate
	["Get 10 {item:1206}"] = "10 {item:1206} edin",
	-- plural, as words: Standard Scopes = {spell:3978} Standard Scope
	["For 10 Standard Scopes."] = "10 Standard Scope için.",

	-- Step 44: Get 20 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 20 Bronze Bars"] = "20 Bronze Bar edin",
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["For 10 Bronze Tubes, if yours are gone."] = "",

	-- Step 45: Buy 10 Weak Flux
	-- {item:2880} Weak Flux
	["Buy 10 {item:2880}"] = "",

	-- Step 46: Learn Bronze Tube
	["Taught at 105, earlier in the guide."] = "",

	-- Step 48: Craft 10 Bronze Tubes
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["Craft 10 Bronze Tubes"] = "",

	-- Step 49: Learn Standard Scope
	-- {spell:3978} Standard Scope
	["Learn {spell:3978}"] = "{spell:3978} öğren",

	-- Step 50: Learn Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Learn {spell:3945}"] = "{spell:3945} öğren",
	["For parts later: taught now, saving a trip."] = "Sonraki parçalar için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 51: Learn Whirring Bronze Gizmo
	-- {spell:3942} Whirring Bronze Gizmo
	["Learn {spell:3942}"] = "{spell:3942} öğren",
	["For 135-150: taught now, saving a trip."] = "135-150 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 52: Craft 10 Standard Scopes until 135
	-- plural, as words: Standard Scopes = {spell:3978} Standard Scope
	["Craft 10 Standard Scopes until 135"] = "135'e kadar 10 Standard Scope üret",

	-- Step 53: Get 40 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 40 {item:2838}"] = "40 {item:2838} edin",
	-- {spell:3945} Heavy Blasting Powder
	["For 40 {spell:3945}."] = "40 kez {spell:3945} için.",

	-- Step 54: Get 15 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 15 {item:2592}"] = "15 {item:2592} edin",
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["For 15 Whirring Bronze Gizmos."] = "15 Whirring Bronze Gizmo için.",

	-- Step 55: Get 30 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 30 Bronze Bars"] = "30 Bronze Bar edin",
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["For 15 Whirring Bronze Gizmos. The bars, not the ore."] = "15 Whirring Bronze Gizmo için. Cevher değil, külçe gerekiyor.",

	-- Step 56: Learn Heavy Blasting Powder
	["Taught at 125, earlier in the guide."] = "Bunu rehberde daha önce, 125'te öğrendin.",

	-- Step 57: Craft 40 Heavy Blasting Powder · keep them for the sheep and grenades
	-- {spell:3945} Heavy Blasting Powder
	["Craft 40 {spell:3945} · keep them for the sheep and grenades"] = "40 kez {spell:3945} yap · bunları koyunlar ve el bombaları için sakla",
	["These give points too."] = "Bunlar da puan verir.",

	-- Step 60: Craft 15 Whirring Bronze Gizmos · keep them for the sheep at 160
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 15 Whirring Bronze Gizmos · keep them for the sheep at 160"] = "15 Whirring Bronze Gizmo üret · bunları 160'taki koyunlar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 150."] = "Bunlar {skill:202} becerini yaklaşık 150'ye çıkarır.",

	-- Step 61: Get 15 Medium Leather
	-- {item:2319} Medium Leather
	["Get 15 {item:2319}"] = "15 {item:2319} edin",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 15 Bronze Frameworks."] = "15 Bronze Framework için.",

	-- Step 63: Get 30 Bronze Bars
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 15 Bronze Frameworks. The bars, not the ore."] = "15 Bronze Framework için. Cevher değil, külçe gerekiyor.",

	-- Step 64: Train Expert Engineering
	-- {skill:202} Engineering
	["Train Expert {skill:202}"] = "Expert {skill:202} eğitimini al",

	-- Step 65: Learn Bronze Framework
	-- {spell:3953} Bronze Framework
	["Learn {spell:3953}"] = "{spell:3953} öğren",

	-- Step 66: Learn Explosive Sheep
	-- {spell:3955} Explosive Sheep
	["Learn {spell:3955}"] = "{spell:3955} öğren",
	["For 160-175: taught now, saving a trip."] = "160-175 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 67: Craft 15 Bronze Frameworks · keep them for the sheep next
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 15 Bronze Frameworks · keep them for the sheep next"] = "15 Bronze Framework üret · bunları sıradaki koyunlar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 160."] = "Bunlar {skill:202} becerini yaklaşık 160'a çıkarır.",

	-- Step 68: Get 30 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 30 {item:2592}"] = "30 {item:2592} edin",
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["For 15 Explosive Sheeps."] = "15 Explosive Sheep için.",

	-- Step 69: Get 30 Bronze Bars
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["For 15 Whirring Bronze Gizmos, if yours are gone."] = "",

	-- Step 73: Craft 15 Whirring Bronze Gizmos
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 15 Whirring Bronze Gizmos"] = "",

	-- Step 74: Get 30 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 30 {item:2838}"] = "30 {item:2838} edin",
	-- {spell:3945} Heavy Blasting Powder
	["For 30 {spell:3945}, if yours are gone."] = "",

	-- Step 76: Craft 30 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 30 {spell:3945}"] = "30 kez {spell:3945} yap",

	-- Step 77: Get 30 Bronze Bars
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 15 Bronze Frameworks, if yours are gone."] = "",

	-- Step 80: Learn Bronze Framework
	["Taught at 150, earlier in the guide."] = "Bunu rehberde daha önce, 150'de öğrendin.",

	-- Step 81: Craft 15 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 15 Bronze Frameworks"] = "",

	-- Step 84: Craft 15 Explosive Sheeps until 175
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["Craft 15 Explosive Sheeps until 175"] = "175'e kadar 15 Explosive Sheep üret",
	-- {quest:3526} Goblin Engineering
	["{quest:3526} at 200 asks for 5 of these."] = "200'deki {quest:3526} görevi bunlardan 5 tane ister.",

	-- Step 85: Get 122 Solid Stone
	-- {item:7912} Solid Stone
	["Get 122 {item:7912}"] = "122 {item:7912} edin",
	-- {item:10505} Solid Blasting Powder
	["For 61 {item:10505}."] = "61 {item:10505} için.",

	-- Step 86: Learn Solid Blasting Powder
	-- {spell:12585} Solid Blasting Powder
	["Learn {spell:12585}"] = "{spell:12585} öğren",

	-- Step 87: Learn Gyromatic Micro-Adjustor
	-- {spell:12590} Gyromatic Micro-Adjustor
	["Learn {spell:12590}"] = "{spell:12590} öğren",
	["For 193-194: taught now, saving a trip."] = "193-194 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 88: Learn Iron Grenade
	-- {spell:3962} Iron Grenade
	["Learn {spell:3962}"] = "{spell:3962} öğren",
	["For 194-195: taught now, saving a trip."] = "194-195 için: şimdi öğren, bir daha gelmene gerek kalmaz.",

	-- Step 89: Craft 61 Solid Blasting Powder · keep them for the triggers and bombs
	-- {item:10505} Solid Blasting Powder
	["Craft 61 {item:10505} · keep them for the triggers and bombs"] = "61 {item:10505} üret · bunları tetikler ve bombalar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 193."] = "Bunlar {skill:202} becerini yaklaşık 193'e çıkarır.",

	-- Step 90: Buy 4 Coal
	["Buy 4 Coal"] = "4 Coal satın al",
	-- {item:3859} Steel Bar
	["Smelting {item:3859} takes 1 Coal a bar."] = "{item:3859} eritmek külçe başına 1 Coal ister.",

	-- Step 91: Get 4 Steel Bars
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Get 4 Steel Bars"] = "4 Steel Bar edin",
	-- {item:10498} Gyromatic Micro-Adjustor
	["For 1 {item:10498}. The bars, not the ore."] = "1 {item:10498} için. Cevher değil, külçe gerekiyor.",

	-- Step 92: Learn Gyromatic Micro-Adjustor
	["Taught at 175, earlier in the guide."] = "Rehberin önceki kısmında, 175'te öğrenildi.",

	-- Step 94: Craft 1 Gyromatic Micro-Adjustor until 194
	-- {item:10498} Gyromatic Micro-Adjustor
	["Craft 1 {item:10498} until 194"] = "194'e kadar 1 {item:10498} üret",
	-- {skill:202} Engineering
	["A tool: some {skill:202} recipes need it in your bags."] = "Bir alet: bazı {skill:202} tarifleri bunun çantanda olmasını ister.",

	-- Step 95: Get 3 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 3 Iron Bars"] = "3 Iron Bar edin",
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["For 3 Iron Grenades. The bars, not the ore."] = "3 Iron Grenade için. Cevher değil, külçe gerekiyor.",

	-- Step 96: Get 3 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 3 {item:4306}"] = "3 {item:4306} edin",
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["For 3 Iron Grenades."] = "3 Iron Grenade için.",

	-- Step 97: Get 3 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 3 {item:2838}"] = "",
	-- {spell:3945} Heavy Blasting Powder
	["For 3 {spell:3945}, if yours are gone."] = "",

	-- Step 99: Craft 3 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 3 {spell:3945}"] = "",

	-- Step 102: Craft 3 Iron Grenades until 195
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["Craft 3 Iron Grenades until 195"] = "195'e kadar 3 Iron Grenade üret",

	-- Step 103: Get 18 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 18 Mithril Bars"] = "18 Mithril Bar edin",
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["For 6 Mithril Tubes. The bars, not the ore."] = "6 Mithril Tube için. Cevher değil, külçe gerekiyor.",

	-- Step 104: Learn Mithril Tube
	-- {spell:12589} Mithril Tube
	["Learn {spell:12589}"] = "{spell:12589} öğren",

	-- Step 106: Craft 6 Mithril Tubes until 200
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["Craft 6 Mithril Tubes until 200"] = "200'e kadar 6 Mithril Tube üret",
	-- {spell:20220} Gnomish Engineering
	["{spell:20220} at 200 asks for 6 of these."] = "200'deki {spell:20220} bunlardan 6 tane ister.",

	-- Step 107: Choose your specialisation
	["Choose your specialisation"] = "Uzmanlığını seç",
	-- {area:976} Gadgetzan
	["Gadgets, {area:976} teleporter"] = "Cihazlar, {area:976} ışınlayıcısı",
	-- {area:2255} Everlook
	["Bombs, {area:2255} teleporter"] = "Bombalar, {area:2255} ışınlayıcısı",
	["Not now"] = "Şimdi değil",
	-- {skill:202} Engineering
	["Final once you finish its quest. Unlearning {skill:202} resets it."] = "Görevini bitirince seçimin kesinleşir. {skill:202} mesleğini unutursan sıfırlanır.",

	-- Step 108: Reach level 30
	["Reach level 30"] = "30. seviyeye ulaş",
	["The quests ask for level 30."] = "Görevler 30. seviye ister.",

	-- Step 109: Accept Gnome Engineering
	-- {quest:3632} Gnome Engineering
	["Accept {quest:3632}"] = "{quest:3632} görevini al",

	-- Step 110: Hand in Gnome Engineering
	-- {quest:3632} Gnome Engineering
	["Hand in {quest:3632}"] = "{quest:3632} görevini teslim et",

	-- Step 111: Accept The Pledge of Secrecy
	-- {quest:3640} The Pledge of Secrecy
	["Accept {quest:3640}"] = "{quest:3640} görevini al",

	-- Step 112: Use Overspark's Pledge of Secrecy
	-- {item:10793} Overspark's Pledge of Secrecy
	["Use {item:10793}"] = "{item:10793} kullan",

	-- Step 113: Hand in The Pledge of Secrecy
	-- {quest:3640} The Pledge of Secrecy
	["Hand in {quest:3640}"] = "{quest:3640} görevini teslim et",

	-- Step 114: Accept Show Your Work
	-- {quest:3641} Show Your Work
	["Accept {quest:3641}"] = "{quest:3641} görevini al",

	-- Step 115: Accept Gnome Engineering
	-- {quest:3637} Gnome Engineering
	["Accept {quest:3637}"] = "{quest:3637} görevini al",

	-- Step 116: Hand in Gnome Engineering
	-- {quest:3637} Gnome Engineering
	["Hand in {quest:3637}"] = "{quest:3637} görevini teslim et",

	-- Step 117: Accept The Pledge of Secrecy
	-- {quest:3642} The Pledge of Secrecy
	["Accept {quest:3642}"] = "{quest:3642} görevini al",

	-- Step 118: Use Oglethorpe's Pledge of Secrecy
	-- {item:10794} Oglethorpe's Pledge of Secrecy
	["Use {item:10794}"] = "{item:10794} kullan",

	-- Step 119: Hand in The Pledge of Secrecy
	-- {quest:3642} The Pledge of Secrecy
	["Hand in {quest:3642}"] = "{quest:3642} görevini teslim et",

	-- Step 120: Accept Show Your Work
	-- {quest:3643} Show Your Work
	["Accept {quest:3643}"] = "{quest:3643} görevini al",

	-- Step 121: Get 18 Mithril Bars
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["For 6 Mithril Tubes."] = "6 Mithril Tube için.",

	-- Step 124: Craft 6 Mithril Tubes
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["Craft 6 Mithril Tubes"] = "6 Mithril Tube üret",

	-- Step 125: Get 6 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 6 Bronze Bars"] = "6 Bronze Bar edin",
	-- {spell:3938} Bronze Tube
	["For 1 {spell:3938}."] = "1 kez {spell:3938} için.",

	-- Step 126: Get 1 Weak Flux
	-- {item:2880} Weak Flux
	["Get 1 {item:2880}"] = "1 {item:2880} edin",

	-- Step 127: Get 1 Jade
	-- {item:1529} Jade
	["Get 1 {item:1529}"] = "1 {item:1529} edin",
	-- {spell:3979} Accurate Scope
	["For 1 {spell:3979}."] = "1 kez {spell:3979} için.",

	-- Step 128: Get 1 Citrine
	-- {item:3864} Citrine
	["Get 1 {item:3864}"] = "1 {item:3864} edin",

	-- Step 129: Get 6 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 6 Iron Bars"] = "6 Iron Bar edin",
	-- plural, as words: Iron Struts = {spell:3958} Iron Strut
	["For 2 Iron Struts."] = "2 Iron Strut için.",

	-- Step 130: Get 1 Gold Bar
	-- {item:3577} Gold Bar
	["Get 1 {item:3577}"] = "1 {item:3577} edin",
	-- {item:10558} Gold Power Core
	["For 1 {item:10558}."] = "1 {item:10558} için.",

	-- Step 131: Get 2 Medium Leather
	-- {item:2319} Medium Leather
	["Get 2 {item:2319}"] = "2 {item:2319} edin",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 2 Bronze Frameworks."] = "2 Bronze Framework için.",

	-- Step 132: Get 2 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 2 {item:2592}"] = "2 {item:2592} edin",

	-- Step 133: Get 8 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 8 {item:4234}"] = "8 {item:4234} edin",
	["For 2 Advanced Target Dummies."] = "2 Advanced Target Dummy için.",

	-- Step 136: Craft 1 Bronze Tube
	-- {spell:3938} Bronze Tube
	["Craft 1 {spell:3938}"] = "1 kez {spell:3938} yap",

	-- Step 137: Buy Schematic: Accurate Scope · Mazk Snipeshot
	-- {item:13310} Schematic: Accurate Scope · {npc:2685} Mazk Snipeshot
	["Buy {item:13310} · {npc:2685}"] = "{item:13310} satın al · {npc:2685}",

	-- Step 138: Use Schematic: Accurate Scope
	-- {item:13310} Schematic: Accurate Scope
	["Use {item:13310}"] = "{item:13310} kullan",

	-- Step 139: Craft 1 Accurate Scope
	-- {spell:3979} Accurate Scope
	["Craft 1 {spell:3979}"] = "1 kez {spell:3979} yap",

	-- Step 140: Learn Iron Strut
	-- {spell:3958} Iron Strut
	["Learn {spell:3958}"] = "{spell:3958} öğren",

	-- Step 142: Craft 2 Iron Struts
	-- plural, as words: Iron Struts = {spell:3958} Iron Strut
	["Craft 2 Iron Struts"] = "2 Iron Strut üret",

	-- Step 144: Craft 2 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 2 Bronze Frameworks"] = "2 Bronze Framework üret",

	-- Step 145: Learn Gold Power Core
	-- {spell:12584} Gold Power Core
	["Learn {spell:12584}"] = "{spell:12584} öğren",

	-- Step 147: Craft 1 Gold Power Core
	-- {item:10558} Gold Power Core
	["Craft 1 {item:10558}"] = "1 {item:10558} üret",

	-- Step 148: Learn Gyrochronatom
	-- {spell:3961} Gyrochronatom
	["Learn {spell:3961}"] = "{spell:3961} öğren",

	-- Step 150: Craft 2 Gyrochronatoms
	-- plural, as words: Gyrochronatoms = {spell:3961} Gyrochronatom
	["Craft 2 Gyrochronatoms"] = "2 Gyrochronatom üret",

	-- Step 151: Learn Advanced Target Dummy
	-- {spell:3965} Advanced Target Dummy
	["Learn {spell:3965}"] = "{spell:3965} öğren",

	-- Step 153: Craft 2 Advanced Target Dummies
	["Craft 2 Advanced Target Dummies"] = "2 Advanced Target Dummy üret",

	-- Step 154: Hand in Show Your Work
	-- {quest:3641} Show Your Work
	["Hand in {quest:3641}"] = "{quest:3641} görevini teslim et",

	-- Step 155: Hand in Show Your Work
	-- {quest:3643} Show Your Work
	["Hand in {quest:3643}"] = "{quest:3643} görevini teslim et",

	-- Step 157: Accept Goblin Engineering
	-- {quest:4181} Goblin Engineering
	["Accept {quest:4181}"] = "{quest:4181} görevini al",

	-- Step 158: Accept Goblin Engineering
	-- {quest:3633} Goblin Engineering
	["Accept {quest:3633}"] = "{quest:3633} görevini al",

	-- Step 159: Hand in Goblin Engineering
	-- {quest:4181} Goblin Engineering
	["Hand in {quest:4181}"] = "{quest:4181} görevini teslim et",

	-- Step 160: Hand in Goblin Engineering
	-- {quest:3633} Goblin Engineering
	["Hand in {quest:3633}"] = "{quest:3633} görevini teslim et",

	-- Step 161: Accept The Pledge of Secrecy
	-- {quest:3638} The Pledge of Secrecy
	["Accept {quest:3638}"] = "{quest:3638} görevini al",

	-- Step 162: Use Nixx's Pledge of Secrecy
	-- {item:10792} Nixx's Pledge of Secrecy
	["Use {item:10792}"] = "{item:10792} kullan",

	-- Step 163: Hand in The Pledge of Secrecy
	-- {quest:3638} The Pledge of Secrecy
	["Hand in {quest:3638}"] = "{quest:3638} görevini teslim et",

	-- Step 164: Accept Show Your Work
	-- {quest:3639} Show Your Work
	["Accept {quest:3639}"] = "{quest:3639} görevini al",

	-- Step 165: Get 30 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 30 Iron Bars"] = "30 Iron Bar edin",
	-- plural, as words: Big Iron Bombs = {spell:3967} Big Iron Bomb
	["For 10 Big Iron Bombs."] = "10 Big Iron Bomb için.",

	-- Step 166: Get 30 Heavy Stone
	-- {spell:3945} Heavy Blasting Powder
	["For 30 {spell:3945}."] = "30 kez {spell:3945} için.",

	-- Step 167: Get 2 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 2 Silver Bars"] = "2 Silver Bar edin",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["For 2 Silver Contacts."] = "2 Silver Contact için.",

	-- Step 168: Get 20 Solid Stone
	-- {item:7912} Solid Stone
	["Get 20 {item:7912}"] = "20 {item:7912} edin",
	-- {item:10505} Solid Blasting Powder
	["For 10 {item:10505}."] = "10 {item:10505} için.",

	-- Step 169: Get 10 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 10 {item:4306}"] = "10 {item:4306} edin",
	-- plural, as words: Solid Dynamites = {item:10507} Solid Dynamite
	["For 10 Solid Dynamites."] = "10 Solid Dynamite için.",

	-- Step 173: Craft 2 Silver Contacts
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Craft 2 Silver Contacts"] = "2 Silver Contact üret",

	-- Step 174: Learn Big Iron Bomb
	-- {spell:3967} Big Iron Bomb
	["Learn {spell:3967}"] = "{spell:3967} öğren",

	-- Step 176: Craft 10 Big Iron Bombs
	-- plural, as words: Big Iron Bombs = {spell:3967} Big Iron Bomb
	["Craft 10 Big Iron Bombs"] = "10 Big Iron Bomb üret",

	-- Step 178: Craft 10 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 10 {item:10505}"] = "10 {item:10505} üret",

	-- Step 179: Learn Solid Dynamite
	-- {spell:12586} Solid Dynamite
	["Learn {spell:12586}"] = "{spell:12586} öğren",

	-- Step 180: Craft 10 Solid Dynamites
	-- plural, as words: Solid Dynamites = {item:10507} Solid Dynamite
	["Craft 10 Solid Dynamites"] = "10 Solid Dynamite üret",

	-- Step 181: Get 10 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 10 {item:2838}"] = "10 {item:2838} edin",
	-- {spell:3945} Heavy Blasting Powder
	["For 10 {spell:3945}."] = "10 kez {spell:3945} için.",

	-- Step 182: Get 20 Bronze Bars
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 5 Bronze Frameworks."] = "5 Bronze Framework için.",

	-- Step 183: Get 5 Medium Leather
	-- {item:2319} Medium Leather
	["Get 5 {item:2319}"] = "5 {item:2319} edin",

	-- Step 184: Get 20 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 20 {item:2592}"] = "20 {item:2592} edin",

	-- Step 186: Craft 10 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 10 {spell:3945}"] = "10 kez {spell:3945} yap",

	-- Step 188: Craft 5 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 5 Bronze Frameworks"] = "5 Bronze Framework üret",

	-- Step 191: Craft 5 Whirring Bronze Gizmos
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 5 Whirring Bronze Gizmos"] = "5 Whirring Bronze Gizmo üret",

	-- Step 194: Craft 5 Explosive Sheeps
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["Craft 5 Explosive Sheeps"] = "5 Explosive Sheep üret",

	-- Step 195: Hand in Show Your Work
	-- {quest:3639} Show Your Work
	["Hand in {quest:3639}"] = "{quest:3639} görevini teslim et",

	-- Step 196: Get 21 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 21 Mithril Bars"] = "21 Mithril Bar edin",
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["For 21 Unstable Triggers. The bars, not the ore."] = "21 Unstable Trigger için. Cevher değil, külçe gerekiyor.",

	-- Step 197: Get 21 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 21 {item:4338}"] = "21 {item:4338} edin",
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["For 21 Unstable Triggers."] = "21 Unstable Trigger için.",

	-- Step 198: Train Artisan Engineering
	-- {skill:202} Engineering
	["Train Artisan {skill:202}"] = "Artisan {skill:202} eğitimini al",

	-- Step 199: Learn Unstable Trigger
	-- {spell:12591} Unstable Trigger
	["Learn {spell:12591}"] = "{spell:12591} öğren",

	-- Step 200: Get 42 Solid Stone
	-- {item:7912} Solid Stone
	["Get 42 {item:7912}"] = "",
	-- {item:10505} Solid Blasting Powder
	["For 21 {item:10505}, if yours are gone."] = "",

	-- Step 202: Craft 21 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 21 {item:10505}"] = "",

	-- Step 204: Craft 21 Unstable Triggers · keep 20 for the bombs at 238
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["Craft 21 Unstable Triggers · keep 20 for the bombs at 238"] = "21 Unstable Trigger üret · 20 tanesini 238'deki bombalar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 215."] = "Bunlar {skill:202} becerini yaklaşık 215'e çıkarır.",

	-- Step 205: Get 120 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 120 Mithril Bars"] = "120 Mithril Bar edin",
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["For 40 Mithril Casings. The bars, not the ore."] = "40 Mithril Casing için. Cevher değil, külçe gerekiyor.",

	-- Step 206: Learn Mithril Casing
	-- {spell:12599} Mithril Casing
	["Learn {spell:12599}"] = "{spell:12599} öğren",

	-- Step 208: Craft 40 Mithril Casings · keep them for the bombs at 238
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["Craft 40 Mithril Casings · keep them for the bombs at 238"] = "40 Mithril Casing üret · bunları 238'deki bombalar için sakla",
	-- {skill:202} Engineering
	["They take {skill:202} to about 238."] = "Bunlar {skill:202} becerini yaklaşık 238'e çıkarır.",

	-- Step 209: Get 20 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 20 Mithril Bars"] = "",
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["For 20 Unstable Triggers, if yours are gone."] = "",

	-- Step 210: Get 20 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 20 {item:4338}"] = "",

	-- Step 211: Get 40 Solid Stone
	-- {item:7912} Solid Stone
	["Get 40 {item:7912}"] = "",
	-- {item:10505} Solid Blasting Powder
	["For 20 {item:10505}, if yours are gone."] = "",

	-- Step 213: Craft 20 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 20 {item:10505}"] = "",

	-- Step 214: Learn Unstable Trigger
	["Taught at 200, earlier in the guide."] = "Bunu rehberde daha önce, 200'de öğrendin.",

	-- Step 216: Craft 20 Unstable Triggers
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["Craft 20 Unstable Triggers"] = "",

	-- Step 217: Get 120 Mithril Bars
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["For 40 Mithril Casings, if yours are gone."] = "",

	-- Step 218: Learn Mithril Casing
	["Taught at 215, earlier in the guide."] = "",

	-- Step 220: Craft 40 Mithril Casings
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["Craft 40 Mithril Casings"] = "",

	-- Step 221: Get 80 Solid Stone
	-- {item:7912} Solid Stone
	["Get 80 {item:7912}"] = "",
	-- {item:10505} Solid Blasting Powder
	["For 40 {item:10505}, if yours are gone."] = "",

	-- Step 223: Craft 40 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 40 {item:10505}"] = "",

	-- Step 224: Learn Hi-Explosive Bomb
	-- {spell:12619} Hi-Explosive Bomb
	["Learn {spell:12619}"] = "{spell:12619} öğren",

	-- Step 226: Craft 20 Hi-Explosive Bombs until 250
	-- plural, as words: Hi-Explosive Bombs = {item:10562} Hi-Explosive Bomb
	["Craft 20 Hi-Explosive Bombs until 250"] = "250'ye kadar 20 Hi-Explosive Bomb üret",

	-- Step 227: Get 88 Dense Stone
	-- {item:12365} Dense Stone
	["Get 88 {item:12365}"] = "88 {item:12365} edin",
	-- {item:15992} Dense Blasting Powder
	["For 44 {item:15992}."] = "44 {item:15992} için.",

	-- Step 228: Learn Dense Blasting Powder
	-- {spell:19788} Dense Blasting Powder
	["Learn {spell:19788}"] = "{spell:19788} öğren",

	-- Step 229: Craft 44 Dense Blasting Powder until 260
	-- {item:15992} Dense Blasting Powder
	["Craft 44 {item:15992} until 260"] = "260'a kadar 44 {item:15992} üret",
	-- {item:15997} Thorium Shells
	["The {item:15997} at 286 use 14, with those plans."] = "O şemayı alırsan 286'daki {item:15997} bunlardan 14 tane kullanır.",

	-- Step 230: Get 84 Thorium Bars
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Get 84 Thorium Bars"] = "84 Thorium Bar edin",
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["For 28 Thorium Widgets. The bars, not the ore."] = "28 Thorium Widget için. Cevher değil, külçe gerekiyor.",

	-- Step 231: Get 28 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 28 Runecloths"] = "28 Runecloth edin",
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["For 28 Thorium Widgets."] = "28 Thorium Widget için.",

	-- Step 232: Buy Schematic: Thorium Widget · Gearcutter Cogspinner
	-- {item:16042} Schematic: Thorium Widget · {npc:5175} Gearcutter Cogspinner
	["Buy {item:16042} · {npc:5175}"] = "{item:16042} satın al · {npc:5175}",

	-- Step 233: Buy Schematic: Thorium Widget · Sovik
	-- {item:16042} Schematic: Thorium Widget · {npc:3413} Sovik
	["Buy {item:16042} · {npc:3413}"] = "{item:16042} satın al · {npc:3413}",

	-- Step 234: Use Schematic: Thorium Widget
	-- {item:16042} Schematic: Thorium Widget
	["Use {item:16042}"] = "{item:16042} kullan",
	-- {item:15994} Thorium Widget
	["It teaches {item:15994}."] = "{item:15994} tarifini öğretir.",

	-- Step 236: Craft 28 Thorium Widgets until 286
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["Craft 28 Thorium Widgets until 286"] = "286'ya kadar 28 Thorium Widget üret",

	-- Step 237: Buy Schematic: Thorium Shells at the Auction House
	-- {item:16051} Schematic: Thorium Shells
	["Buy {item:16051} at the Auction House"] = "Auction House'tan {item:16051} satın al",
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Saves 62 Thorium Bars; each craft makes 200 shells."] = "62 Thorium Bar kazandırır; her üretim 200 mermi yapar.",
	["None listed, or too dear"] = "Satışta yok ya da çok pahalı",

	-- Step 238: Use Schematic: Thorium Shells
	-- {item:16051} Schematic: Thorium Shells
	["Use {item:16051}"] = "{item:16051} kullan",
	-- {item:15997} Thorium Shells
	["It teaches {item:15997}."] = "{item:15997} tarifini öğretir.",

	-- Step 239: Get 28 Thorium Bars
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Get 28 Thorium Bars"] = "28 Thorium Bar edin",
	-- {item:15997} Thorium Shells
	["For 14 {item:15997}. The bars, not the ore."] = "14 {item:15997} için. Cevher değil, külçe gerekiyor.",

	-- Step 240: Get 28 Dense Stone
	-- {item:12365} Dense Stone
	["Get 28 {item:12365}"] = "",
	-- {item:15992} Dense Blasting Powder
	["For 14 {item:15992}, if yours are gone."] = "",

	-- Step 241: Learn Dense Blasting Powder
	["Taught at 250, earlier in the guide."] = "Bunu rehberde daha önce, 250'de öğrendin.",

	-- Step 242: Craft 14 Dense Blasting Powder
	-- {item:15992} Dense Blasting Powder
	["Craft 14 {item:15992}"] = "",

	-- Step 244: Craft 14 Thorium Shells until 300
	-- {item:15997} Thorium Shells
	["Craft 14 {item:15997} until 300"] = "300'e kadar 14 {item:15997} üret",

	-- Step 245: Get 90 Thorium Bars
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Get 90 Thorium Bars"] = "90 Thorium Bar edin",
	-- plural, as words: Thorium Tubes = {item:16000} Thorium Tube
	["For 15 Thorium Tubes. The bars, not the ore."] = "15 Thorium Tube için. Cevher değil, külçe gerekiyor.",

	-- Step 246: Buy Schematic: Thorium Tube · Xizzer Fizzbolt or Kor'gar
	-- {item:16047} Schematic: Thorium Tube · {npc:11185} Xizzer Fizzbolt · {npc:260565} Kor'gar
	["Buy {item:16047} · {npc:11185} or {npc:260565}"] = "{item:16047} satın al · {npc:11185} veya {npc:260565}",

	-- Step 247: Buy Schematic: Thorium Tube · Xizzer Fizzbolt
	-- {item:16047} Schematic: Thorium Tube · {npc:11185} Xizzer Fizzbolt
	["Buy {item:16047} · {npc:11185}"] = "{item:16047} satın al · {npc:11185}",

	-- Step 248: Use Schematic: Thorium Tube
	-- {item:16047} Schematic: Thorium Tube
	["Use {item:16047}"] = "{item:16047} kullan",
	-- {item:16000} Thorium Tube
	["It teaches {item:16000}."] = "{item:16000} tarifini öğretir.",

	-- Step 250: Craft 15 Thorium Tubes until 300
	-- plural, as words: Thorium Tubes = {item:16000} Thorium Tube
	["Craft 15 Thorium Tubes until 300"] = "300'e kadar 15 Thorium Tube üret",
	["Yellow from 295: short of 300? A few more do it."] = "295'te sarıya döner: 300'e ulaşamadıysan birkaç tane daha yap, yeter.",
}
