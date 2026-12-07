-- Turkish (trTR): the guide forever/reputation/gnomeregan-exiles (forever/reputation/gnomeregan-exiles.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Gnomeregan Exiles Reputation"] = "Gnomeregan Exiles itibarı",
	-- {npc:9616} Laris Geardawdle · {zone:1426} Dun Morogh · {zone:1455} Ironforge
	["Cloth, {npc:9616}'s ooze quests and the {zone:1426} hubs, which pay {zone:1455} too: best done while leveling."] = "Kumaş, {npc:9616}'ın ooze görevleri ve {zone:1426} görev merkezleri (bunlar {zone:1455} itibarı da verir): en iyisi seviye atlarken yapmak.",
	-- {faction:54} Gnomeregan Exiles
	["Exalted with {faction:54}: in Classic, other races may buy the mechanostriders"] = "{faction:54} ile Exalted: Classic'te diğer ırklar mechanostrider'ları satın alabilir",
	-- {area:133} Gnomeregan · {npc:9616} Laris Geardawdle · {quest:4262} Overmaster Pyron
	["400 {area:133} reputation from {npc:9616}'s ooze jars and {quest:4262} (level 52-54)"] = "{npc:9616}'ın ooze kavanozlarından ve {quest:4262}'dan 400 {area:133} itibarı (52-54. seviye)",
	-- {area:133} Gnomeregan · {zone:1426} Dun Morogh · {zone:1455} Ironforge
	["About 3,000 {area:133} reputation from low-level quests in {zone:1426}, paid to {zone:1455} too"] = "{zone:1426}'daki düşük seviyeli görevlerden yaklaşık 3.000 {area:133} itibarı, {zone:1455}'a da verilir",

	-- Step 1: Bubulo Acerbus, the cloth quartermaster
	-- {npc:14724} Bubulo Acerbus
	["{npc:14724}, the cloth quartermaster"] = "{npc:14724}, kumaş levazımcısı",
	-- {npc:14724} Bubulo Acerbus · {faction:54} Gnomeregan Exiles · {object:171524} Tinker Town · {zone:1455} Ironforge · {item:14047} Runecloth · {quest:7812} Additional Runecloth · {zone:1426} Dun Morogh · {npc:4077} Gaxim Rustfizzle · {npc:9616} Laris Geardawdle · {quest:4262} Overmaster Pyron · {area:132} Coldridge Valley · {area:131} Kharanos · {area:133} Gnomeregan · {zone:1453} Stormwind · {zone:1457} Darnassus
	["{npc:14724} takes cloth for the {faction:54}; he stands in {object:171524} in {zone:1455}, by the tram. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, {quest:7812} pays 50 for every 20 {item:14047}, as often as you like. The Auction House in the Commons is the quickest source of cloth. In Classic, quests pay full reputation while they are at most 5 levels below you, so do {zone:1426} (levels 1-12) and {npc:4077}'s quests in Stonetalon (20-25) while you level. After the donations come {npc:9616}'s ooze quests and {quest:4262} (400), then the optional {zone:1426} hubs, best rate first: {area:132} (about 38 a minute at full value), {area:131} (26), the quarry (17). Every {area:133} gain also gives a quarter as much to {zone:1453}, {zone:1455} and {zone:1457}, except quests in the level 1-10 start areas. Legacy Diplomat adds up to 10% to every gain."] = "{npc:14724}, {faction:54} için kumaş kabul eder; {zone:1455}'daki {object:171524}'da, tram'ın yanında duruyor. 60 Wool, Silk, Mageweave ve {item:14047} ile yapılan her ilk bağış bir kez 150 itibar verir; {item:14047} bağışından sonra {quest:7812} her 20 {item:14047} için 50 itibar verir, istediğin kadar. Kumaş için en hızlı kaynak Commons'daki Auction House. Classic'te görevler senden en fazla 5 seviye düşük olduğu sürece tam itibar verir, bu yüzden seviye atlarken {zone:1426} (1-12. seviyeler) ve Stonetalon'daki {npc:4077} görevlerini (20-25) yap. Bağışlardan sonra {npc:9616}'ın ooze görevleri ve {quest:4262} (400) gelir, ardından en iyi orandan başlayarak isteğe bağlı {zone:1426} merkezleri: {area:132} (tam değerde dakikada yaklaşık 38), {area:131} (26), taş ocağı (17). Her {area:133} kazancı, 1-10. seviye başlangıç bölgelerindeki görevler hariç, {zone:1453}, {zone:1455} ve {zone:1457}'a da dörtte biri kadar itibar verir. Legacy Diplomat her kazanca %10'a kadar ekler.",
	-- {item:2592} Wool Cloth · {zone:1432} Loch Modan · {zone:1437} Wetlands
	["{item:2592}: troggs, gnolls and kobolds in {zone:1432} and the {zone:1437}"] = "{item:2592}: {zone:1432} ve {zone:1437} bölgelerindeki trogg, gnoll ve kobold'lar",

	-- Step 2: Coldridge Valley
	-- {area:131} Kharanos · {npc:658} Sten Stoutarm · {npc:713} Balir Frosthammer · {area:77} Anvilmar
	["Optional: the Dwarf and Gnome start valley south-west of {area:131}, about 1,150 reputation in 30 minutes at 60. {npc:658} and {npc:713} stand at {area:77}. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {area:131}'un güneybatısındaki Dwarf ve Gnome başlangıç vadisi, 60. seviyede 30 dakikada yaklaşık 1.150 itibar. {npc:658} ve {npc:713}, {area:77}'da duruyor. Forever bu eski görevlerin itibarını her seviyede tam verir. Bu merkezi atlamak için bu adımı atla.",

	-- Step 3: Coldridge: wolves, troggs and Felix Whindlebolt's things
	-- {npc:8416} Felix Whindlebolt
	["Coldridge: wolves, troggs and {npc:8416}'s things"] = "Coldridge: kurtlar, trogg'lar ve {npc:8416}'un eşyaları",
	-- {area:77} Anvilmar · {npc:8416} Felix Whindlebolt
	["The wolves roam the valley floor; the troggs dig in the camps east of {area:77}; {npc:8416}'s box, chest and bucket lie in the trogg camps."] = "Kurtlar vadi tabanında dolaşır; trogg'lar {area:77}'ın doğusundaki kamplarda kazı yapar; {npc:8416}'un kutusu, sandığı ve kovası trogg kamplarında duruyor.",

	-- Step 4: Coldridge: Anvilmar and Talin Keeneye
	-- {area:77} Anvilmar · {npc:714} Talin Keeneye
	["Coldridge: {area:77} and {npc:714}"] = "Coldridge: {area:77} ve {npc:714}",

	-- Step 5: Coldridge: Grelin Whitebeard and the troll cave
	-- {npc:786} Grelin Whitebeard
	["Coldridge: {npc:786} and the troll cave"] = "Coldridge: {npc:786} ve troll mağarası",
	-- {npc:786} Grelin Whitebeard · {area:77} Anvilmar
	["{npc:786} camps south of {area:77}, at the mouth of the troll cave; the journal lies at the back of the cave."] = "{npc:786}, {area:77}'ın güneyinde, troll mağarasının ağzında kamp kurmuş; günlük mağaranın arka tarafında duruyor.",

	-- Step 6: Coldridge: the hot Mornbrew
	["Coldridge: the hot Mornbrew"] = "Coldridge: sıcak Mornbrew",
	-- {npc:836} Durnan Furcutter · {area:77} Anvilmar
	["The Scalding Mornbrew cools in five minutes: run straight to {npc:836} at {area:77}."] = "Scalding Mornbrew beş dakikada soğur: doğruca {area:77}'daki {npc:836}'a koş.",

	-- Step 7: Coldridge: on to Kharanos
	-- {area:131} Kharanos
	["Coldridge: on to {area:131}"] = "Coldridge: {area:131}'a doğru",
	-- {npc:1252} Senir Whitebeard · {area:131} Kharanos
	["{npc:1252}, in {area:131}"] = "{npc:1252}, {area:131}'ta",
	-- {npc:6806} Tannok Frosthammer
	["{npc:6806}, in the inn"] = "{npc:6806}, handa",

	-- Step 8: Kharanos
	-- {area:131} Kharanos · {area:133} Gnomeregan · {area:2102} Thunderbrew Distillery · {area:189} Steelgrill's Depot
	["Optional: {area:131} and the Brewnall and {area:133} roads around it, about 1,300 reputation in 50 minutes at 60. Most givers stand in and around the {area:2102} and at {area:189} east of it. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {area:131} ve çevresindeki Brewnall ve {area:133} yolları, 60. seviyede 50 dakikada yaklaşık 1.300 itibar. Görev verenlerin çoğu {area:2102}'nin içinde ve çevresinde, bir de doğusundaki {area:189}'da duruyor. Forever bu eski görevlerin itibarını her seviyede tam verir. Bu merkezi atlamak için bu adımı atla.",

	-- Step 9: Kharanos: the hills and the depot
	-- {area:131} Kharanos
	["{area:131}: the hills and the depot"] = "{area:131}: tepeler ve depo",
	-- {area:131} Kharanos · {area:136} Grizzled Den · {area:133} Gnomeregan
	["The boars and bears roam around {area:131}; the wendigos live in the {area:136} south-west of town; the leper gnomes at the {area:133} road carry the cogs and gears; Rumbleshot's ammo lies at his camp west of town."] = "Yaban domuzları ve ayılar {area:131} çevresinde dolaşır; wendigo'lar kasabanın güneybatısındaki {area:136}'de yaşar; {area:133} yolundaki leper gnome'lar dişlileri ve çarkları taşır; Rumbleshot'ın cephanesi kasabanın batısındaki kampında duruyor.",

	-- Step 10: Kharanos: back in town
	-- {area:131} Kharanos
	["{area:131}: back in town"] = "{area:131}: kasabaya dönüş",

	-- Step 11: Kharanos: Brewnall and Frostmane Hold
	-- {area:131} Kharanos · {quest:287} Frostmane Hold
	["{area:131}: Brewnall and {quest:287}"] = "{area:131}: Brewnall ve {quest:287}",
	-- {npc:1374} Rejold Barleybrew · {area:137} Brewnall Village · {area:131} Kharanos · {quest:287} Frostmane Hold
	["{npc:1374} stands by {area:137} on the lake north-west of {area:131}; {quest:287} is the troll cave west of it."] = "{npc:1374}, {area:131}'un kuzeybatısındaki gölün kıyısında, {area:137}'in yanında duruyor; {quest:287} onun batısındaki troll mağarası.",
	["walk to the back of the cave"] = "mağaranın arka tarafına yürü",

	-- Step 12: Kharanos: last hand-in
	-- {area:131} Kharanos
	["{area:131}: last hand-in"] = "{area:131}: son teslim",

	-- Step 13: The quarry and Amberstill Ranch
	-- {area:803} Amberstill Ranch
	["The quarry and {area:803}"] = "Taş ocağı ve {area:803}",
	-- {zone:1426} Dun Morogh · {npc:264936} Earthseer Farsen · {area:134} Gol'Bolar Quarry · {area:803} Amberstill Ranch
	["Optional: eastern {zone:1426}, from {npc:264936}'s camp to the {area:134} and {area:803}, about 500 reputation in 30 minutes at 60. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {zone:1426}'un doğusu, {npc:264936}'in kampından {area:134}'ye ve {area:803}'e kadar, 60. seviyede 30 dakikada yaklaşık 500 itibar. Forever bu eski görevlerin itibarını her seviyede tam verir. Bu merkezi atlamak için bu adımı atla.",

	-- Step 14: The quarry: troggs, spies and Vagash
	-- {npc:1388} Vagash
	["The quarry: troggs, spies and {npc:1388}"] = "Taş ocağı: trogg'lar, casuslar ve {npc:1388}",
	-- {area:134} Gol'Bolar Quarry · {npc:1388} Vagash · {area:803} Amberstill Ranch
	["The Dark Iron Spies lurk around Farsen's camp; the troggs dig in the {area:134}; {npc:1388}, a big snow leopard, prowls the hills above {area:803}."] = "Dark Iron Spy'lar Farsen'in kampının çevresinde pusuda bekler; trogg'lar {area:134}'de kazı yapar; büyük bir kar leoparı olan {npc:1388}, {area:803}'in yukarısındaki tepelerde dolaşır.",

	-- Step 15: The Reports
	-- {npc:1274} Senator Barin Redstone
	["{npc:1274}, in the throne room"] = "{npc:1274}, taht odasında",

	-- Step 16: A Donation of Silk
	-- {item:4306} Silk Cloth · {zone:1437} Wetlands
	["{item:4306} drops from humanoids level 23 to 40: the Dragonmaw of the {zone:1437}, the Syndicate of Alterac and Arathi, Stranglethorn's trolls."] = "{item:4306}, 23-40. seviye insansılardan düşer: {zone:1437} bölgesindeki Dragonmaw'lar, Alterac ve Arathi'deki Syndicate, Stranglethorn'un trolleri.",

	-- Step 17: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {object:147516} Dark Iron · {zone:1418} Badlands · {zone:1427} Searing Gorge · {zone:1446} Tanaris · {zone:1444} Feralas
	["{item:4338} drops from humanoids level 35 to 50: the Shadowforge and {object:147516} dwarves of the {zone:1418} and {zone:1427}, the Dunemaul ogres of {zone:1446}, the Hatecrest naga of {zone:1444}."] = "{item:4338}, 35-50. seviye insansılardan düşer: {zone:1418} ve {zone:1427} bölgelerindeki Shadowforge ve {object:147516} cüceleri, {zone:1446}'in Dunemaul ogre'ları, {zone:1444}'ın Hatecrest naga'ları.",

	-- Step 18: A Donation of Runecloth
	-- {item:14047} Runecloth · {zone:1448} Felwood · {zone:1452} Winterspring · {quest:7812} Additional Runecloth
	["{item:14047} drops from humanoids level 50 and up: the Scourge cultists and Scarlet Crusade in the Plaguelands, the Deadwood furbolgs of {zone:1448}, the Winterfall furbolgs of {zone:1452}. Keep any {item:14047} past the first 60 for {quest:7812}."] = "{item:14047}, 50. seviye ve üstü insansılardan düşer: Plaguelands'in Scourge tarikatçıları ve Scarlet Crusade'i, {zone:1448}'un Deadwood furbolg'ları, {zone:1452}'in Winterfall furbolg'ları. İlk 60'ın üstündeki her {item:14047} eşyasını {quest:7812} için sakla.",

	-- Step 19: Tinker Town: Laris Geardawdle
	-- {npc:9616} Laris Geardawdle · {object:171524} Tinker Town · {area:133} Gnomeregan
	["{npc:9616} in {object:171524} wants ooze samples for her research: 150 {area:133} reputation for each of her two quests (level 52 and 54: in Classic 60 and 120 of it at 60). She hands you the empty jars."] = "{object:171524}'daki {npc:9616}, araştırması için ooze örnekleri istiyor: iki görevinin her biri için 150 {area:133} itibarı (52. ve 54. seviye: Classic'te 60. seviyede bunun 60'ı ve 120'si). Boş kavanozları sana verir.",

	-- Step 20: Felwood: Cursed and Tainted Oozes
	-- {zone:1448} Felwood
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["{zone:1448}: Cursed and Tainted Oozes"] = "{zone:1448}: Cursed ve Tainted Ooze'lar",
	-- {area:1763} Jaedenar · {area:1765} Bloodvenom Falls
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["Cursed and Tainted Oozes are found around the streams and fel pools near {area:1763} and {area:1765}."] = "Cursed ve Tainted Ooze'lar {area:1763} ve {area:1765} yakınındaki dereler ile fel havuzlarının çevresinde bulunur.",

	-- Step 21: Tinker Town: the second jars
	-- {object:171524} Tinker Town
	["{object:171524}: the second jars"] = "{object:171524}: ikinci kavanozlar",

	-- Step 22: Un'Goro Crater: Primal Oozes
	-- {zone:1449} Un'Goro Crater
	-- plural, as words: Primal Oozes = {npc:6557} Primal Ooze
	["{zone:1449}: Primal Oozes"] = "{zone:1449}: Primal Ooze'lar",
	-- {area:537} Fire Plume Ridge
	-- plural, as words: Primal Oozes = {npc:6557} Primal Ooze · Glutinous Oozes = {npc:6559} Glutinous Ooze
	["Primal Oozes live in the pools around {area:537} in the middle of the crater. Muculent and Glutinous Oozes also fill the jars."] = "Primal Ooze'lar kraterin ortasındaki {area:537} çevresindeki havuzlarda yaşar. Muculent ve Glutinous Ooze'lar da kavanozları doldurur.",

	-- Step 23: Tinker Town: hand in
	-- {object:171524} Tinker Town
	["{object:171524}: hand in"] = "{object:171524}: teslim",

	-- Step 24: Morgan's Vigil: Jalinda Sprig
	-- {npc:9561} Jalinda Sprig · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {quest:4262} Overmaster Pyron · {area:133} Gnomeregan · {area:1584} Blackrock Depths
	["{npc:9561} at {area:2418}, in the south-east of the {zone:1428}, wants {quest:4262} dead: 100 {area:133} reputation (level 52: in Classic 40 at 60). Her next quest, Incendius!, needs a {area:1584} group: 100 more, in full."] = "{zone:1428} bölgesinin güneydoğusundaki {area:2418}'deki {npc:9561}, {quest:4262}'un ölmesini istiyor: 100 {area:133} itibarı (52. seviye: Classic'te 60. seviyede 40). Bir sonraki görevi Incendius! bir {area:1584} grubu gerektirir: 100 daha, tam değerinde.",

	-- Step 25: Blackrock Mountain: Overmaster Pyron
	-- {area:254} Blackrock Mountain · {zone:1428} Burning Steppes · {quest:4262} Overmaster Pyron · {area:1584} Blackrock Depths
	["{area:254} stands in the west of the {zone:1428}. {quest:4262}, a fire elemental, walks the lava paths inside it, near the door of {area:1584} but outside the dungeon: at 60 you take him alone."] = "{area:254}, {zone:1428} bölgesinin batısında yükselir. Bir ateş elementali olan {quest:4262}, dağın içindeki lav yollarında, {area:1584}'in kapısının yakınında ama zindanın dışında dolaşır: 60. seviyede onu tek başına halledersin.",

	-- Step 26: Morgan's Vigil: hand in
	-- {area:2418} Morgan's Vigil
	["{area:2418}: hand in"] = "{area:2418}: teslim",

	-- Step 27: Additional Runecloth to Honored
	-- {quest:7812} Additional Runecloth
	["{quest:7812} to Honored"] = "Honored'a kadar {quest:7812}",
	-- {quest:7812} Additional Runecloth · {item:14047} Runecloth · {npc:9616} Laris Geardawdle · {npc:9561} Jalinda Sprig · {zone:1426} Dun Morogh · {npc:4077} Gaxim Rustfizzle · {object:171524} Tinker Town · {area:133} Gnomeregan
	["{quest:7812}: 50 reputation for 20 {item:14047}, as often as you like. After the four first donations a Human, Dwarf or Night Elf stands at Friendly 700 of 6,000, so Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (Gnomes start 900 higher: 88 turn-ins; Skyborne start at Neutral 2,000, so 6,400 away: 128, two fewer after Exploring the Alliance). {npc:9616}'s and {npc:9561}'s quests above take 8 turn-ins off; each {zone:1426} hub you did takes 10 to 26 more off. Outside Dun Morogh Gnomeregan pays little: {npc:4077}'s quests in Stonetalon (about 500) and {object:171524}'s {area:133} dungeon quests. Every city gain also gives a quarter as much to the other three Alliance cities (not counted here). Hand in all your {item:14047} at once."] = "{quest:7812}: 20 {item:14047} için 50 itibar, istediğin kadar. Dört ilk bağıştan sonra bir Human, Dwarf ya da Night Elf Friendly 700/6.000'de olur, yani Honored'a 5.300 kalır: 106 teslim, 2.120 {item:14047} (Gnome'lar 900 yukarıdan başlar: 88 teslim; Skyborne'lar Neutral 2.000'den başlar, yani 6.400 uzaktadır: 128, Exploring the Alliance'tan sonra iki eksik). Yukarıdaki {npc:9616} ve {npc:9561} görevleri 8 teslimi düşürür; yaptığın her {zone:1426} merkezi 10-26 teslim daha düşürür. Dun Morogh dışında Gnomeregan az itibar verir: Stonetalon'daki {npc:4077} görevleri (yaklaşık 500) ve {object:171524}'daki {area:133} zindan görevleri. Her şehir kazancı diğer üç Alliance şehrine de dörtte biri kadar verir (burada hesaba katılmadı). Tüm {item:14047} eşyalarını tek seferde teslim et.",

	-- Step 28: Additional Runecloth to Revered
	-- {quest:7812} Additional Runecloth
	["{quest:7812} to Revered"] = "Revered'a kadar {quest:7812}",
	-- {faction:54} Gnomeregan Exiles · {npc:7955} Milli Featherwhistle · {item:14047} Runecloth
	["Honored: in Classic the {faction:54}' vendors take 10% off for you, {npc:7955}'s mechanostriders (20g, the swift ones 200g) included; Forever has not settled it, and guide sites report 5% at Friendly rising to 20% at Exalted. Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "Honored: Classic'te {faction:54} satıcıları sana %10 indirim yapar, {npc:7955}'ın mechanostrider'ları (20 altın, hızlı olanlar 200 altın) da dahil; Forever'da bu henüz netleşmedi, rehber siteleri Friendly'de %5'ten başlayıp Exalted'da %20'ye çıkan bir indirim bildiriyor. Honored'dan Revered'a 12.000 itibar: 240 teslim, 4.800 {item:14047}.",

	-- Step 29: Additional Runecloth to Exalted
	-- {quest:7812} Additional Runecloth
	["{quest:7812} to Exalted"] = "Exalted'a kadar {quest:7812}",
	-- {item:14047} Runecloth · {npc:7955} Milli Featherwhistle · {area:189} Steelgrill's Depot · {zone:1426} Dun Morogh
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. At Exalted, {npc:7955} at {area:189} in {zone:1426} sells her mechanostriders to other races in Classic; the Mechanostrider and Swift Mechanostrider guides cover them."] = "Revered'dan Exalted'a 21.000 itibar: 420 teslim, 8.400 {item:14047}. Exalted'da, Classic'te {zone:1426}'daki {area:189}'da bulunan {npc:7955} mechanostrider'larını diğer ırklara da satar; Mechanostrider ve Hızlı mechanostrider rehberleri bunları anlatır.",
}
