-- Turkish (trTR): the guide forever/reputation/cenarion-circle (forever/reputation/cenarion-circle.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Cenarion Circle Reputation"] = "Cenarion Circle itibarı",
	-- {zone:1451} Silithus
	["Nature resistance enchants and patterns, badge gear and Forever's new {zone:1451} patterns, from {zone:1451}'s camps."] = "{zone:1451}'un kamplarından: Nature Resistance efsunları ve desenleri, nişan ekipmanı ve Forever'ın yeni {zone:1451} desenleri.",
	-- {zone:1451} Silithus
	["Forever's new {zone:1451} patterns for Tailors, Leatherworkers and Blacksmiths, Friendly and Honored"] = "Tailoring, Leatherworking ve Blacksmithing için Forever'ın yeni {zone:1451} desenleri, Friendly ve Honored",

	-- Step 1: The emissary in Ironforge
	-- {zone:1455} Ironforge
	["The emissary in {zone:1455}"] = "{zone:1455}'daki elçi",
	-- {npc:15187} Cenarion Emissary Jademoon · {zone:1451} Silithus · {quest:8275} Taking Back Silithus
	["Optional, and needed only for the Dredge quests later: {npc:15187} sends you to {zone:1451} with {quest:8275}, a 10-reputation letter. Skip it if you are already in {zone:1451}."] = "İsteğe bağlı, yalnızca ilerideki Dredge görevleri için gerekli: {npc:15187} seni 10 itibarlık bir mektup olan {quest:8275} göreviyle {zone:1451}'a gönderir. Zaten {zone:1451}'taysan atla.",

	-- Step 2: The emissary in Orgrimmar
	-- {zone:1454} Orgrimmar
	["The emissary in {zone:1454}"] = "{zone:1454}'daki elçi",
	-- {npc:15188} Cenarion Emissary Blackhoof · {zone:1451} Silithus · {quest:8276} Taking Back Silithus
	["Optional, and needed only for the Dredge quests later: {npc:15188} sends you to {zone:1451} with {quest:8276}, a 10-reputation letter. Skip it if you are already in {zone:1451}."] = "İsteğe bağlı, yalnızca ilerideki Dredge görevleri için gerekli: {npc:15188} seni 10 itibarlık bir mektup olan {quest:8276} göreviyle {zone:1451}'a gönderir. Zaten {zone:1451}'taysan atla.",

	-- Step 3: Cenarion Hold
	-- {area:3425} Cenarion Hold · {zone:1451} Silithus · {faction:609} Cenarion Circle · {npc:15270} Huum Wildmane · {quest:8318} Secret Communication · {item:20404} Encrypted Twilight Text
	["{area:3425} is the walled druid camp in north-central {zone:1451}, with flight points for both sides. Everyone starts Neutral with the {faction:609} (druids at 2,000 of 3,000). Bor and {npc:15270} stand together in the main building. {quest:8318} opens the {item:20404} turn-ins for good. The Legacy perk Diplomat adds up to 10% to every gain; the numbers in this guide are without it."] = "{area:3425}, {zone:1451}'un orta kuzeyindeki surlarla çevrili Druid kampıdır; iki taraf için de uçuş noktası vardır. Herkes {faction:609} ile Neutral başlar (Druid'ler 3.000'in 2.000'inde). Bor ve {npc:15270} ana binada yan yana durur. {quest:8318} görevi {item:20404} teslimlerini kalıcı olarak açar. Legacy avantajı Diplomat her kazanca %10'a kadar ekler; bu rehberdeki sayılar onsuzdur.",
	-- {npc:15270} Huum Wildmane
	["{npc:15270}, level 60"] = "{npc:15270}, seviye 60",

	-- Step 4: The cultist camp west of Cenarion Hold
	-- {area:3425} Cenarion Hold
	["The cultist camp west of {area:3425}"] = "{area:3425}'un batısındaki tarikatçı kampı",
	-- {item:20404} Encrypted Twilight Text · {npc:11804} Twilight Keeper Havunth
	-- plural, as words: Wind Stones = {object:180461} Wind Stone
	["The nearest Twilight's Hammer camp lies just south-west of the Hold. Avengers, Geolords and Stonecallers (level 57 to 59) each drop an {item:20404} about a third of the time, and every cultist kill is 1 reputation. {npc:11804} walks the edge of the camp. Keep every cultist robe, cowl and mantle you loot: they are the Twilight Trappings for the Wind Stones later."] = "En yakın Twilight's Hammer kampı Hold'un hemen güneybatısındadır. Avenger, Geolord ve Stonecaller'lar (seviye 57-59) yaklaşık üçte bir ihtimalle {item:20404} düşürür ve öldürdüğün her tarikatçı 1 itibar verir. {npc:11804} kampın kenarında dolaşır. Topladığın her tarikatçı cüppesini, kukuletasını ve omuzluğunu (Robe, Cowl, Mantle) sakla: bunlar ileride Wind Stone'lar için gereken Twilight Trappings parçalarıdır.",

	-- Step 5: Back to Cenarion Hold
	-- {area:3425} Cenarion Hold
	["Back to {area:3425}"] = "{area:3425}'a dön",

	-- Step 6: Cultists until the top of Friendly, texts saved
	["Cultists until the top of Friendly, texts saved"] = "Friendly'nin sonuna kadar tarikatçı kes, metinleri sakla",
	-- {npc:11880} Twilight Avenger · {item:20404} Encrypted Twilight Text · {area:2742} Hive'Ashi · {npc:15308} Twilight Prophet · {npc:15306} Bor Wildmane
	["Neutral to Honored is 9,000 reputation (7,000 for druids). Every {npc:11880}, Geolord, Stonecaller, Master and Overlord gives 1 reputation until 5,999 of 6,000 Friendly, one point short of Honored; there they stop. Save every {item:20404} and leave the quests of the next steps for later: each kill below that point is a free point on top of its text, and the texts and quests pay the same at any standing. A text drops about every third kill, so 30 kills make 30 reputation and 10 texts (100 reputation later). Four camps: south-west of the Hold (39,44), the far west (26,34), the far south-west (19,84) and the north-east below {area:2742} (66,18: Overlords, and Flamereavers that count until the top of Honored). The {npc:15308} (87% text) walks between 18,31 and 23,69. Texts sell on the auction house if you would rather buy. At 5,999 Friendly the last point into Honored comes from a Flamereaver, Twilight Keeper or Marauder, or from your first 10 texts at {npc:15306}."] = "Neutral'dan Honored'a 9.000 itibar var (Druid'ler için 7.000). Her {npc:11880}, Geolord, Stonecaller, Master ve Overlord, Friendly'de 6.000'in 5.999'una, yani Honored'ın bir puan altına kadar 1 itibar verir; orada durur. Her {item:20404}'i sakla ve sonraki adımların görevlerini sonraya bırak: o noktanın altındaki her öldürme, metninin üstüne bedava bir puandır; metinler ve görevler ise her itibar seviyesinde aynı öder. Yaklaşık her üç öldürmede bir metin düşer, yani 30 öldürme 30 itibar ve 10 metin (sonradan 100 itibar) eder. Dört kamp var: Hold'un güneybatısı (39,44), uzak batı (26,34), uzak güneybatı (19,84) ve kuzeydoğuda {area:2742} kovanının altı (66,18: Overlord'lar ve Honored'ın sonuna kadar sayılan Flamereaver'lar). {npc:15308} (%87 metin) 18,31 ile 23,69 arasında dolaşır. Satın almayı tercih edersen metinler Auction House'ta satılır. Friendly'de 5.999'dayken Honored'a geçiren son puan bir Flamereaver, Twilight Keeper ya da Marauder'dan veya {npc:15306}'e teslim ettiğin ilk 10 metinden gelir.",
	["Kills alone to the top of Friendly is 8,999 kills (6,999 for druids), but the texts they drop (about 3,000) are worth 30,000 more: most of the way to Exalted."] = "Friendly'nin sonuna yalnızca öldürerek varmak 8.999 öldürme demek (Druid'ler için 6.999), ama düşürdükleri metinler (yaklaşık 3.000) 30.000 itibar daha eder: Exalted'a giden yolun büyük kısmı.",
	-- {item:20732} Formula: Enchant Cloak - Greater Fire Resistance · {item:22251} Cenarion Herb Bag · {item:22758} Sylvan Shoulders
	["Friendly (3,000) opens Kania's {item:20732} (10g), Mishta's {item:22251} (2g) and {item:22758} (5g), and Forever's new Friendly gloves patterns (7g 50s)."] = "Friendly (3.000) şunları açar: Kania'dan {item:20732} (10 altın), Mishta'dan {item:22251} (2 altın) ve {item:22758} (5 altın), ayrıca Forever'ın yeni Friendly eldiven desenleri (7 altın 50 gümüş).",
	-- {item:20404} Encrypted Twilight Text
	["{item:20404}: save them"] = "{item:20404}: sakla",
	-- {npc:15201} Twilight Flamereaver
	["{npc:15201}: still counts at 5,999 Friendly"] = "{npc:15201}: Friendly 5.999'da hâlâ sayılır",
	-- {npc:15306} Bor Wildmane
	["{npc:15306}: 10 texts, 100, for the last point"] = "{npc:15306}: 10 metin, 100, son puan için",

	-- Step 7: Vyral the Vile
	-- {quest:8321} Vyral the Vile · {area:3446} Twilight's Run · {zone:1451} Silithus
	-- plural, as words: Twilight Masters = {npc:11883} Twilight Master
	["{quest:8321} (level 61, not elite) waits at the back of {area:3446}, the cave in the north-east of {zone:1451}. Flamereavers and Twilight Masters guard the way: the Flamereavers count until the top of Honored, the Masters stop at the top of Friendly like the other cultists."] = "{quest:8321} (seviye 61, elit değil), {zone:1451}'un kuzeydoğusundaki {area:3446} mağarasının dibinde bekler. Yolu Flamereaver'lar ve Twilight Master'lar korur: Flamereaver'lar Honored'ın sonuna kadar sayılır, Master'lar ise diğer tarikatçılar gibi Friendly'nin sonunda durur.",

	-- Step 8: Silithus quests at Cenarion Hold
	-- {zone:1451} Silithus · {area:3425} Cenarion Hold
	["{zone:1451} quests at {area:3425}"] = "{area:3425}'da {zone:1451} görevleri",
	-- {quest:8280} Securing the Supply Lines · {quest:8275} Taking Back Silithus · {npc:15196} Deathclasp · {npc:15174} Calandrath · {quest:8307} Desert Recipe · {item:20452} Smoked Desert Dumplings · {npc:15189} Beetix Ficklespragg
	["Now cash in the one-time quests: about 1,700 reputation alone, 2,400 with the group quests. They are level 55 to 60, so they pay in full at 60. {quest:8280} needs {quest:8275} first. {npc:15196} is an elite scorpid with two guards (group of 2 or 3). {npc:15174}'s {quest:8307} is for Cooks: its recipe makes the {item:20452} he wants. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Şimdi tek seferlik görevlerin itibarını topla: tek başına yapılanlarla yaklaşık 1.700 itibar, grup görevleriyle 2.400. Seviyeleri 55-60 arası, yani 60. seviyede tam öderler. {quest:8280} görevi önce {quest:8275} görevini ister. {npc:15196}, iki korumalı elit bir akrep (2-3 kişilik grup). {npc:15174}'ın {quest:8307} görevi Cooking yapanlar için: tarifi, istediği {item:20452} yemeğini yapar. {npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {npc:15191} Windcaller Proudhorn · {quest:8275} Taking Back Silithus
	["{npc:15191}, after {quest:8275}"] = "{npc:15191}, {quest:8275} görevinden sonra",
	-- {npc:15196} Deathclasp
	["Wanted poster: {npc:15196}, elite"] = "Aranıyor ilanı: {npc:15196}, elit",
	-- {npc:15174} Calandrath
	["{npc:15174}, for Cooks"] = "{npc:15174}, Cooking yapanlar için",

	-- Step 9: Around Cenarion Hold
	-- {area:3425} Cenarion Hold
	["Around {area:3425}"] = "{area:3425} çevresi",
	-- {object:180503} Sandy Cookbook
	-- plural, as words: Stonelash Scorpids = {npc:11735} Stonelash Scorpid · Sand Skitterers = {npc:11738} Sand Skitterer · Dredge Strikers = {npc:11740} Dredge Striker
	["Stonelash Scorpids and Sand Skitterers roam the sands around the Hold; Dredge Strikers dig north-east of it. The {object:180503} lies in the cultist camp south-west of the Hold."] = "Stonelash Scorpid'ler ve Sand Skitterer'lar Hold'un çevresindeki kumlarda dolaşır; Dredge Striker'lar kuzeydoğusunda kazı yapar. {object:180503}, Hold'un güneybatısındaki tarikatçı kampında durur.",

	-- Step 10: Back at the Hold
	["Back at the Hold"] = "Yeniden Hold'da",
	-- {npc:15189} Beetix Ficklespragg
	["{npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 11: Stonelash and Dredge Crushers
	-- plural, as words: Dredge Crushers = {npc:11741} Dredge Crusher
	["Stonelash and Dredge Crushers"] = "Stonelash ve Dredge Crusher'lar",
	-- plural, as words: Stonelash Flayers = {npc:11737} Stonelash Flayer · Rock Stalkers = {npc:11739} Rock Stalker · Dredge Crushers = {npc:11741} Dredge Crusher
	["Stonelash Flayers, Pincers and Rock Stalkers live south and south-west of the Hold; their stingers and fangs drop about one time in ten. Dredge Crushers dig south and west of the Hold."] = "Stonelash Flayer, Pincer ve Rock Stalker'lar Hold'un güneyinde ve güneybatısında yaşar; iğneleri ve dişleri yaklaşık on seferde bir düşer. Dredge Crusher'lar Hold'un güneyinde ve batısında kazı yapar.",
	-- {item:20452} Smoked Desert Dumplings · {object:180503} Sandy Cookbook
	["{item:20452}, from the {object:180503}"] = "{item:20452}, {object:180503}'tan",
	-- {item:20452} Smoked Desert Dumplings · {item:20424} Sandworm Meat · {item:3713} Soothing Spices
	["{item:20452}, from {item:20424} and {item:3713}"] = "{item:20452}, {item:20424} ve {item:3713} ile",

	-- Step 12: Noggle Ficklespragg and Proudhorn
	-- {npc:15190} Noggle Ficklespragg
	["{npc:15190} and Proudhorn"] = "{npc:15190} ve Proudhorn",
	-- {npc:15189} Beetix Ficklespragg · {npc:15190} Noggle Ficklespragg
	["{npc:15189} and {npc:15190} stand upstairs in their building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15189} ve {npc:15190} binalarının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 13: The Ravaged Twilight Camp
	-- {area:3100} Ravaged Twilight Camp
	["The {area:3100}"] = "{area:3100}",
	-- {zone:1451} Silithus
	-- plural, as words: Twilight Tablet Fragments = {item:20378} Twilight Tablet Fragment
	["The broken camp in the far north-west of {zone:1451}: the Twilight Tablet Fragments lie on the ground among the ruins."] = "{zone:1451}'un en kuzeybatısındaki yıkık kamp: Twilight Tablet Fragment'lar harabelerin arasında yerde durur.",

	-- Step 14: Larksbane
	["Larksbane"] = "Larksbane",

	-- Step 15: Hermit Ortell
	-- {npc:15194} Hermit Ortell · {zone:1451} Silithus · {quest:8319} Encrypted Twilight Texts · {quest:8349} Bor Wildmane
	["{npc:15194} hides in the hills of eastern {zone:1451}. He also decodes {quest:8319} for a chance at a scroll of beckoning, but {quest:8349} pays the reputation: keep the texts for Bor."] = "{npc:15194}, {zone:1451}'un doğusundaki tepelerde saklanır. {quest:8319} görevinde metinleri bir çağırma parşömeni (scroll of beckoning) şansı karşılığında da çözer, ama itibarı {quest:8349} görevi verir: metinleri Bor için sakla.",

	-- Step 16: The three Twilight Keepers
	["The three Twilight Keepers"] = "Üç Twilight Keeper",
	["Each Keeper is a level 60, not elite, alone at a camp edge, and always drops its chapter: Mayna in the far west camp, Havunth in the camp south-west of the Hold, Exeter in the far south-west camp beside the Twilight Lord."] = "Her Keeper 60. seviye, elit değil, bir kampın kenarında tek başınadır ve kendi bölümünü (Chapter) her zaman düşürür: Mayna uzak batı kampında, Havunth Hold'un güneybatısındaki kampta, Exeter ise uzak güneybatı kampında Twilight Lord'un yanında.",

	-- Step 17: Back to Ortell
	["Back to Ortell"] = "Ortell'e dön",

	-- Step 18: Bronzebeard's Encampment
	["Bronzebeard's Encampment"] = "Bronzebeard's Encampment",
	-- {zone:1451} Silithus · {npc:15171} Frankal Stonebridge · {npc:15170} Rutgar Glyphshaper · {quest:8304} Dearest Natalia · {item:20379} Noggle's Satchel · {npc:15196} Deathclasp · {spell:10101} Knock Away
	["The dwarves' camp is in the south of {zone:1451}, and {npc:15171}'s and {npc:15170}'s whole stories count for {quest:8304}. {item:20379} lies on the mountain south-east of the camp. {npc:15196} lives up the trail east of the camp: an elite, and his {spell:10101} can throw you off the cliff."] = "Dwarf kampı {zone:1451} bölgesinin güneyindedir; {npc:15171} ve {npc:15170}'ın hikâyelerinin tamamı {quest:8304} görevine sayılır. {item:20379}, kampın güneydoğusundaki dağda durur. {npc:15196} kampın doğusundaki patikanın yukarısında yaşar: elittir ve {spell:10101} becerisi seni uçurumdan aşağı atabilir.",
	-- {npc:15171} Frankal Stonebridge · {npc:15170} Rutgar Glyphshaper
	["{npc:15171} and {npc:15170}"] = "{npc:15171} ve {npc:15170}",
	-- {item:20385} Deathclasp's Pincer
	["{item:20385}, elite: group of 2 or 3"] = "{item:20385}, elit: 2-3 kişilik grup",

	-- Step 19: Back to Cenarion Hold with news
	-- {area:3425} Cenarion Hold
	["Back to {area:3425} with news"] = "Haberlerle {area:3425}'a dön",
	-- {npc:15190} Noggle Ficklespragg
	["{npc:15190} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15190} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	["Natalia, elite: group up"] = "Natalia, elit: grup kur",

	-- Step 20: Rubbings and brains
	["Rubbings and brains"] = "Kopyalar ve beyinler",
	-- {object:210337} Glyphed Crystal · {item:20453} Geologist's Transcription Kit · {area:2742} Hive'Ashi · {area:2743} Hive'Zora · {area:2744} Hive'Regal · {quest:8308} Brann Bronzebeard's Lost Letter
	["Rutgar and Frankal hand out the next two quests at their camp. Each hive has a {object:210337} to rub with the {item:20453}, and its silithid drop the brains: {area:2742} north of the Hold, {area:2743} in the west, {area:2744} in the south. Inside {area:2744} waits Mistress Natalia (level 62 elite, mind control and fear; group of 3 to 5). Now and then a hive silithid drops {quest:8308}: it starts a quest for Rutgar worth 100."] = "Rutgar ve Frankal sonraki iki görevi kamplarında verir. Her kovanda {item:20453} ile kopyasını çıkaracağın bir {object:210337} vardır ve kovanın silithid'leri beyinleri düşürür: Hold'un kuzeyinde {area:2742}, batıda {area:2743}, güneyde {area:2744}. {area:2744} kovanının içinde Mistress Natalia bekler (62. seviye elit, zihin kontrolü ve korku; 3-5 kişilik grup). Arada bir kovan silithid'i {quest:8308} düşürür: Rutgar için 100 değerinde bir görev başlatır.",
	-- {item:20456} Hive'Regal Rubbing · {area:2744} Hive'Regal
	["{item:20456}, deep in {area:2744}"] = "{item:20456}, {area:2744} kovanının derinlerinde",
	-- {quest:8308} Brann Bronzebeard's Lost Letter
	["{quest:8308}, a rare drop"] = "{quest:8308}, nadiren düşer",

	-- Step 21: Mistress Natalia
	["Mistress Natalia"] = "Mistress Natalia",
	-- {area:2744} Hive'Regal · {zone:1451} Silithus
	["Optional: Natalia waits deep in {area:2744}, the hive in the south of {zone:1451}. She is a level 62 elite who mind-controls, fears and heals herself below half health: bring a group of 3 to 5 and interrupt her heals."] = "İsteğe bağlı: Natalia, {zone:1451}'un güneyindeki {area:2744} kovanının derinlerinde bekler. Zihin kontrolü yapan, korkutan ve canı yarının altına düşünce kendini iyileştiren 62. seviye bir elittir: 3-5 kişilik bir grup getir ve iyileştirmelerini kes.",
	["Mistress Natalia: group of 3 to 5"] = "Mistress Natalia: 3-5 kişilik grup",

	-- Step 22: The Calling
	-- {quest:8314} Unraveling the Mystery · {quest:8315} The Calling · {npc:15183} Geologist Larksbane · {area:3257} Bones of Grakkarond · {npc:14862} Emissary Roman'khan
	["{quest:8314} leads to {quest:8315}: {npc:15183} sends you to the {area:3257} to summon {npc:14862}, a level 63 boss for a raid of about 20. Take it only with a raid."] = "{quest:8314} görevi {quest:8315} görevine götürür: {npc:15183} seni {npc:14862}'ı çağırmak için {area:3257}'a gönderir; o, yaklaşık 20 kişilik raid isteyen 63. seviye bir boss. Bu görevi yalnızca bir raid ile al.",
	["raid of 20"] = "20 kişilik raid",
	-- {item:20465} Crystal Unlocking Mechanism · {npc:14862} Emissary Roman'khan
	["{item:20465}, {npc:14862}: raid of 20"] = "{item:20465}, {npc:14862}: 20 kişilik raid",

	-- Step 23: The New Frontier, Thunder Bluff
	-- {quest:1123} Rabine Saturna · {npc:10881} Bluff Runner Windstrider · {npc:5769} Arch Druid Hamuul Runetotem · {area:1639} Elder Rise · {area:2361} Nighthaven · {zone:1450} Moonglade
	["Optional: {quest:1123}'s chain pays 525 Cenarion reputation over seven quests of level 55 to 57, full at 60. {npc:10881} sends you to {npc:5769} on {area:1639}, who sends you to {quest:1123} in {area:2361}, {zone:1450}."] = "İsteğe bağlı: {quest:1123} görev zinciri, 55-57. seviye yedi görev boyunca 525 Cenarion itibarı verir; 60. seviyede tam. {npc:10881} seni {area:1639}'daki {npc:5769}'e, o da {zone:1450} bölgesinde {area:2361}'daki {quest:1123}'ya gönderir.",

	-- Step 24: The New Frontier, Darnassus
	-- {quest:6762} Rabine Saturna · {npc:10878} Herald Moonstalker · {npc:3516} Arch Druid Fandral Staghelm · {npc:4217} Mathrengyl Bearwalker · {area:2361} Nighthaven · {zone:1450} Moonglade
	["Optional: {quest:6762}'s chain pays 525 Cenarion reputation over seven quests of level 55 to 57, full at 60. {npc:10878} sends you to {npc:3516}, who sends you to {npc:4217}, who sends you to {quest:6762} in {area:2361}, {zone:1450}."] = "İsteğe bağlı: {quest:6762} görev zinciri, 55-57. seviye yedi görev boyunca 525 Cenarion itibarı verir; 60. seviyede tam. {npc:10878} seni {npc:3516}'e, o {npc:4217}'a, o da {zone:1450} bölgesinde {area:2361}'daki {quest:6762}'ya gönderir.",

	-- Step 25: Rabine Saturna
	-- {quest:1123} Rabine Saturna · {area:2361} Nighthaven · {npc:13220} Layo Starstrike · {area:3077} Valor's Rest · {zone:1451} Silithus
	["{quest:1123} lives in {area:2361}. She sends you to {npc:13220} at {area:3077}, the camp in the north-east corner of {zone:1451}."] = "{quest:1123}, {area:2361}'da yaşar. Seni {zone:1451}'un kuzeydoğu köşesindeki {area:3077} kampında bulunan {npc:13220}'a gönderir.",

	-- Step 26: Southwind Village
	-- {area:2738} Southwind Village · {area:3425} Cenarion Hold · {object:178553} Hive'Ashi Pod
	-- plural, as words: Tortured Druids = {npc:12178} Tortured Druid
	["The Tortured Druids and Sentinels roam the ruins of {area:2738}, south-east of {area:3425}; the {object:178553} sits on the top floor of its wasp-circled tower."] = "Tortured Druid ve Sentinel'ler {area:3425}'un güneydoğusundaki {area:2738} harabelerinde dolaşır; {object:178553}, eşekarılarının çevrelediği kulesinin en üst katında durur.",

	-- Step 27: Umber in Nighthaven
	-- {npc:11939} Umber · {area:2361} Nighthaven
	["{npc:11939} in {area:2361}"] = "{area:2361}'daki {npc:11939}",

	-- Step 28: Quests elsewhere
	["Quests elsewhere"] = "Başka yerlerdeki görevler",
	-- {faction:609} Cenarion Circle · {zone:1414} Kalimdor · {npc:10739} Mulgris Deepriver · {zone:1422} Western Plaguelands · {area:2100} Maraudon · {quest:1123} Rabine Saturna · {item:18501} Felvine Shard · {area:2577} Dire Maul
	["The {faction:609}'s other quests are spread over {zone:1414} and the Plaguelands. Forever pays them in full at any level: The Wildlife Suffers Too ({npc:10739}, {zone:1422}, levels 54 and 56) 75 and 75, Corruption of Earth and Seed ({area:2100}, level 51) 150. Shards of the Felvine ({quest:1123}, level 60, the {item:18501} from Alzzin in {area:2577}) pays 150 and its Reliquary 100 at any level."] = "{faction:609}'ın diğer görevleri {zone:1414} ve Plaguelands bölgelerine dağılmıştır. Forever bunları her seviyede tam öder: The Wildlife Suffers Too ({npc:10739}, {zone:1422}, seviye 54 ve 56) 75 ve 75, Corruption of Earth and Seed ({area:2100}, seviye 51) 150. Shards of the Felvine ({quest:1123}, seviye 60, {area:2577}'daki Alzzin'den {item:18501}) 150, Reliquary görevi ise her seviyede 100 öder.",
	-- {zone:1422} Western Plaguelands · {area:2100} Maraudon
	["Do the {zone:1422} and {area:2100} quests while you level; at 60 they may pay a fraction."] = "{zone:1422} ve {area:2100} görevlerini seviye atlarken yap; 60. seviyede ödüllerinin yalnızca bir kısmını verebilirler.",

	-- Step 29: Encrypted Twilight Texts to Revered
	-- {quest:8319} Encrypted Twilight Texts
	["{quest:8319} to Revered"] = "Revered'e kadar {quest:8319}",
	-- {npc:15306} Bor Wildmane · {quest:8319} Encrypted Twilight Texts · {npc:14479} Twilight Lord Everun · {item:20733} Formula: Enchant Cloak - Greater Nature Resistance · {item:22773} Pattern: Sylvan Crown
	["Honored to Revered is 12,000 reputation. {npc:15306} takes 10 {quest:8319} for 100 reputation, again and again, until Exalted: 120 turn-ins (1,200 texts) to Revered without the quests, or about 950 texts after them. Hand in the texts you saved now. The cultists no longer count, but the Flamereavers, Twilight Keepers, Marauders and Templars count until 11,999 of 12,000 Honored, and the {npc:14479} and Prophet until Exalted. Honored opens Kania's {item:20733} (10g), Mishta's {item:22773} (5g) and Forever's new Honored patterns (7g 50s each)."] = "Honored'dan Revered'e 12.000 itibar var. {npc:15306}, 100 itibar karşılığında 10 {quest:8319} alır, Exalted'a kadar tekrar tekrar: görevler olmadan Revered'e 120 teslim (1.200 metin), görevlerden sonra ise yaklaşık 950 metin. Sakladığın metinleri şimdi teslim et. Tarikatçılar artık sayılmaz, ama Flamereaver, Twilight Keeper, Marauder ve Templar'lar Honored'da 12.000'in 11.999'una kadar, {npc:14479} ve Prophet ise Exalted'a kadar sayılır. Honored şunları açar: Kania'dan {item:20733} (10 altın), Mishta'dan {item:22773} (5 altın) ve Forever'ın yeni Honored desenleri (tanesi 7 altın 50 gümüş).",
	-- {npc:15306} Bor Wildmane
	["{npc:15306}: 10 texts, 100"] = "{npc:15306}: 10 metin, 100",

	-- Step 30: Field Duty, level 60
	-- {quest:8507} Field Duty
	["{quest:8507}, level 60"] = "{quest:8507}, seviye 60",
	-- {npc:15540} Windcaller Kaldon · {area:3425} Cenarion Hold · {quest:8507} Field Duty · {npc:15440} Captain Blackanvil · {area:2743} Hive'Zora · {npc:15612} Krug Skullsplit · {area:2744} Hive'Regal · {item:20809} Tactical Assignment · {item:7936} Ornate Mithril Boots · {npc:15542} Twilight Marauder · {quest:9338} Allegiance to Cenarion Circle
	-- plural, as words: Heavy Runecloth Bandages = {item:14530} Heavy Runecloth Bandage
	-- was: ["{npc:15540} stands by the moonwell of {area:3425}. {quest:8507} (25 reputation, repeatable) sends you with unsigned papers to your side's captain: {npc:15440}'s Ironforge Brigade outside {area:2743} (Alliance) or {npc:15612}'s Orgrimmar Legion outside {area:2744} (Horde). Use the papers first, then talk to the captain: a level 60 elite silithid attacks; keep the captain alive and he signs. Kaldon then lets you pick a Combat, Logistics or {item:20809}, each holding a random briefing worth 50 reputation and a badge: 30 hive silithid kills (elites), goods such as 30 Heavy Runecloth Bandages or 3 {item:7936}, or one Templar, {npc:15542} or scout report. One badge of each kind buys {quest:9338} at Kaldon: 200 reputation, repeatable. A full round is about 375 reputation."] = "{npc:15540} steht am Mondbrunnen von {area:3425}. {quest:8507} (25 Ruf, wiederholbar) schickt dich mit ungezeichneten Papieren zum Hauptmann deiner Seite: zur Eisenschmiede-Brigade von {npc:15440} vor {area:2743} (Allianz) oder zur Orgrimmar-Legion von {npc:15612} vor {area:2744} (Horde). Benutze zuerst die Papiere und sprich dann mit dem Hauptmann: Ein Stockinsektoid der Stufe 60 (Elite) greift an; halte den Hauptmann am Leben, dann unterschreibt er. Kaldon lässt dich dann eine Combat-, Logistics- oder {item:20809} wählen, jede mit einer zufälligen Einweisung im Wert von 50 Ruf und einem Abzeichen: 30 Kills von Stockinsektoiden (Elites), Waren wie 30 schwere Runenstoffverbände oder 3 {item:7936}, oder ein Bericht über einen Templar, {npc:15542} oder Späher. Ein Abzeichen jeder Art kauft bei Kaldon {quest:9338}: 200 Ruf, wiederholbar. Eine volle Runde bringt etwa 375 Ruf."
	["{npc:15540} stands by the moonwell of {area:3425}. {quest:8507} (25 reputation, repeatable) sends you with unsigned papers to your side's captain: {npc:15440}'s Ironforge Brigade outside {area:2743} (Alliance) or {npc:15612}'s Orgrimmar Legion outside {area:2744} (Horde). The captain signs the papers once they are prepared, after a level 60 elite silithid attacks and he survives it. Kaldon then lets you pick a Combat, Logistics or {item:20809}, each holding a random briefing worth 50 reputation and a badge: 30 hive silithid kills (elites), goods such as 30 Heavy Runecloth Bandages or 3 {item:7936}, or one Templar, {npc:15542} or scout report. One badge of each kind buys {quest:9338} at Kaldon: 200 reputation, repeatable. A full round is about 375 reputation."] = "{npc:15540}, {area:3425}'un ay kuyusunun (moonwell) yanında durur. {quest:8507} (25 itibar, tekrarlanabilir) seni imzasız evrakla kendi tarafının kaptanına gönderir: {area:2743} kovanının dışında {npc:15440}'ın Ironforge Brigade'i (Alliance) ya da {area:2744} kovanının dışında {npc:15612}'in Orgrimmar Legion'ı (Horde). Evrak hazırlandıktan sonra 60. seviye elit bir silithid saldırır; kaptan bu saldırıdan sağ çıkınca evrakı imzalar. Ardından Kaldon bir Combat, Logistics ya da {item:20809} seçmene izin verir; her biri 50 itibar değerinde rastgele bir brifing ve bir nişan içerir: 30 kovan silithid'i öldürmek (elitler), 30 Heavy Runecloth Bandage ya da 3 {item:7936} gibi mallar, ya da bir Templar, bir {npc:15542} veya bir keşif raporu. Her türden birer nişan, Kaldon'da {quest:9338} görevine yeter: 200 itibar, tekrarlanabilir. Tam bir tur yaklaşık 375 itibar eder.",
	["Allegiance: one Combat, Logistics and Tactical badge, 200"] = "Allegiance: birer Combat, Logistics ve Tactical nişanı, 200",
	-- {quest:8800} Cenarion Battlegear · {npc:15176} Vargus
	["{quest:8800}: {npc:15176}'s badge gear"] = "{quest:8800}: {npc:15176}'un nişan ekipmanı",

	-- Step 31: Templars and the Abyssal Council
	["Templars and the Abyssal Council"] = "Templar'lar ve Abyssal Council",
	-- {object:180456} Lesser Wind Stone · {item:20513} Abyssal Crest · {quest:8361} Abyssal Contacts · {npc:15270} Huum Wildmane · {quest:8331} Aurel Goldleaf · {item:14344} Large Brilliant Shard · {object:180461} Wind Stone · {item:20514} Abyssal Signet
	["Wearing a full set of Twilight Trappings (cultist Cowl, Mantle and Robe, about 8%, 8% and 6% per cultist) lets you use a {object:180456}: two stand in each of the three western camps. A random Abyssal Templar appears: a level 60 elite for 1 to 3 players, 5 reputation until the top of Honored and an {item:20513} 93% of the time. The summon uses up the set (and later the medallion and ring too), and if the elemental gets away they are gone: summon only when you can win. {quest:8361} pays 100 for the first crest; after that Bor takes 3 crests for 50. From Friendly, {npc:15270} sends you to {quest:8331}: 3 crests and a {item:14344} buy the Medallion of Station that, worn with a set, opens the larger {object:180461} for a Duke (level 62 elite, group of 5; 25 reputation, {item:20514} 85%)."] = "Tam bir Twilight Trappings seti giymek (tarikatçı Cowl, Mantle ve Robe; tarikatçı başına yaklaşık %8, %8 ve %6) bir {object:180456} kullanmanı sağlar: batıdaki üç kampın her birinde iki tane vardır. Rastgele bir Abyssal Templar belirir: 1-3 oyuncu için 60. seviye bir elit; Honored'ın sonuna kadar 5 itibar ve %93 ihtimalle bir {item:20513}. Çağırma seti (ve ileride madalyonu ve yüzüğü de) harcar ve elemental kaçarsa bunlar gider: yalnızca kazanabileceğin zaman çağır. {quest:8361} ilk arma için 100 öder; ondan sonra Bor 50 karşılığında 3 arma alır. Friendly'den itibaren {npc:15270} seni {quest:8331}'e gönderir: 3 arma ve bir {item:14344} ile Medallion of Station alınır; bu madalyon bir setle birlikte takılınca bir Duke için daha büyük {object:180461}'u açar (62. seviye elit, 5 kişilik grup; 25 itibar, %85 {item:20514}).",
	-- {item:20513} Abyssal Crest
	["{item:20513}: Templar, group of 1 to 3"] = "{item:20513}: Templar, 1-3 kişilik grup",
	-- {npc:15270} Huum Wildmane
	["{npc:15270}, Friendly"] = "{npc:15270}, Friendly",
	-- {item:14344} Large Brilliant Shard
	["3 crests and a {item:14344}: the Medallion of Station"] = "3 arma ve bir {item:14344}: Medallion of Station",
	-- {item:20514} Abyssal Signet
	["{item:20514}: Duke, group of 5"] = "{item:20514}: Duke, 5 kişilik grup",

	-- Step 32: Signets and scepters to Exalted
	["Signets and scepters to Exalted"] = "Exalted'a kadar mühürler ve asalar",
	-- {quest:8363} Abyssal Signets · {npc:15282} Aurel Goldleaf · {item:20515} Abyssal Scepter · {quest:9248} A Humble Offering · {quest:8343} Goldleaf's Discovery · {quest:8341} Lords of the Council · {object:180466} Greater Wind Stone · {item:22252} Satchel of Cenarius · {item:22660} Gaea's Embrace · {item:22756} Sylvan Vest · {npc:15176} Vargus
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Revered to Exalted is 21,000 reputation: 210 text turn-ins (2,100 texts), or less with the rest. From Honored, Bor takes 3 {quest:8363} for 100 (each Duke also gives 25, to Exalted), and {npc:15282} takes one {item:20515} for {quest:9248} (200, once). From Revered, {quest:8343} leads to {quest:8341}: 3 signets and 5 Large Brilliant Shards buy the Ring of Lordship, and set, medallion and ring open the {object:180466} for an Abyssal Lord: a level 63 boss for a raid of about 20, 50 reputation, and an {item:20515}. Bor pays 200 for the first scepter and 150 for each 3 after. Revered opens Mishta's {item:22252} (5g), {item:22660} (9g) and {item:22756} (5g); Exalted is the standing for Champion's Battlegear at {npc:15176}."] = "Revered'den Exalted'a 21.000 itibar var: 210 metin teslimi (2.100 metin), diğerleriyle daha az. Honored'dan itibaren Bor 100 karşılığında 3 {quest:8363} alır (her Duke ayrıca Exalted'a kadar 25 verir) ve {npc:15282}, {quest:9248} görevi için bir {item:20515} alır (200, bir kez). Revered'den itibaren {quest:8343} görevi {quest:8341} görevine götürür: 3 mühür ve 5 Large Brilliant Shard ile Ring of Lordship alınır; set, madalyon ve yüzük bir Abyssal Lord için {object:180466}'u açar: yaklaşık 20 kişilik raid isteyen 63. seviye bir boss, 50 itibar ve bir {item:20515}. Bor ilk asa için 200, sonraki her 3 asa için 150 öder. Revered şunları açar: Mishta'dan {item:22252} (5 altın), {item:22660} (9 altın) ve {item:22756} (5 altın); Exalted ise {npc:15176}'un sattığı Champion's Battlegear için gereken itibar seviyesidir.",
	["10 texts: 100"] = "10 metin: 100",
	-- {quest:8363} Abyssal Signets
	["3 {quest:8363}: 100, Honored"] = "3 {quest:8363}: 100, Honored",
	-- {item:20515} Abyssal Scepter
	["{item:20515}: Lord, raid of 20"] = "{item:20515}: Lord, 20 kişilik raid",
	-- {npc:15270} Huum Wildmane
	["{npc:15270}, Revered"] = "{npc:15270}, Revered",
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["3 signets and 5 Large Brilliant Shards: the Ring of Lordship"] = "3 mühür ve 5 Large Brilliant Shard: Ring of Lordship",
	-- {quest:8364} Abyssal Scepters
	["3 {quest:8364}: 150, Revered"] = "3 {quest:8364}: 150, Revered",

	-- Step 33: The Ruins of Ahn'Qiraj, when they open
	-- {area:3454} Ruins of Ahn'Qiraj
	["The {area:3454}, when they open"] = "{area:3454}, açıldığında",
	-- {area:2737} Scarab Wall · {zone:1451} Silithus · {quest:8791} The Fall of Ossirian · {npc:15185} Brood of Nozdormu · {npc:15498} Windcaller Yessendra · {npc:15500} Keyl Swiftclaw · {npc:15499} Warden Haro · {npc:16091} Dirk Thunderwood · {quest:9023} The Perfect Poison · {item:22217} Kurinnaxx's Venom Sac · {area:19} Zul'Gurub · {npc:15471} Lieutenant General Andorov · {item:22219} Plans: Jagged Obsidian Shield · {item:22191} Obsidian Mail Tunic
	["A 20-player raid behind the {area:2737} in the far south-west of {zone:1451}. A full clear is about 1,600 Cenarion reputation: the trash 3 each until 20,999 of 21,000 Revered, Kurinnaxx, Moam, Buru and Ayamiss 150 each and Ossirian 300, to Exalted. Ossirian's head starts {quest:8791} (200 here and 200 {npc:15185}). Their drops buy the ring (Honored), cloak (Revered) and weapon (Exalted) quests of {npc:15498}, {npc:15500} and {npc:15499} in the Hold, 100 reputation each. {npc:16091} in the Hold pays 100 once for {quest:9023}: {item:22217} from here and Venoxis's from {area:19}. {npc:15471} sells {item:22219} (Revered, 5g) and {item:22191} (Exalted, 8g) inside."] = "{zone:1451}'un en güneybatısında, {area:2737}'ın arkasında 20 kişilik bir raid. Tam temizlik yaklaşık 1.600 Cenarion itibarı verir: trash (sıradan düşmanlar) Revered'de 21.000'in 20.999'una kadar tanesi 3; Kurinnaxx, Moam, Buru ve Ayamiss tanesi 150, Ossirian 300 verir, bunlar Exalted'a kadar. Ossirian'ın kafası {quest:8791} görevini başlatır (burada 200 ve {npc:15185} için 200). Hold'da {npc:15498}, {npc:15500} ve {npc:15499} bu düşen eşyalarla yüzük (Honored), pelerin (Revered) ve silah (Exalted) görevleri verir; her biri 100 itibar. Hold'daki {npc:16091}, {quest:9023} görevi için bir kez 100 öder: buradan {item:22217} ve {area:19}'dan Venoxis'inki. {npc:15471} içeride {item:22219} (Revered, 5 altın) ve {item:22191} (Exalted, 8 altın) satar.",

	-- Step 34: Venoxis's Venom Sac, Zul'Gurub
	-- {quest:9023} The Perfect Poison · {npc:14507} High Priest Venoxis · {area:19} Zul'Gurub · {zone:1434} Stranglethorn Vale
	["Optional, for {quest:9023}: {npc:14507} is the first boss of {area:19}, a 20-player raid in north-east {zone:1434}."] = "İsteğe bağlı, {quest:9023} görevi için: {npc:14507}, {zone:1434}'in kuzeydoğusundaki 20 kişilik raid {area:19}'un ilk boss'udur.",
	-- {item:22216} Venoxis's Venom Sac
	["{item:22216}: raid of 20"] = "{item:22216}: 20 kişilik raid",
}
