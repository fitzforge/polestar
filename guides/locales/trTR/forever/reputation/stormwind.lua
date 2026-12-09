-- Turkish (trTR): the guide forever/reputation/stormwind (forever/reputation/stormwind.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Stormwind Reputation"] = "Stormwind itibarı",
	-- {zone:1422} Western Plaguelands
	["Cloth, the {zone:1422}' cauldron quests and the Elwynn hubs: the quests pay most while you level."] = "Kumaş, {zone:1422} kazan görevleri ve Elwynn görev merkezleri: görevler en çok seviye atlarken verir.",
	-- {faction:72} Stormwind
	["Exalted with {faction:72}: in Classic, other races may buy the horses"] = "{faction:72} ile Exalted: Classic'te diğer ırklar da atları satın alabilir",
	-- {faction:72} Stormwind · {area:3197} Chillwind Camp · {zone:1428} Burning Steppes
	["About 1,150 {faction:72} reputation from level 52-58 quests at {area:3197} and in the {zone:1428}"] = "{area:3197}'teki ve {zone:1428}'teki 52-58. seviye görevlerden yaklaşık 1.150 {faction:72} itibarı",
	-- {faction:72} Stormwind · {area:717} Stockade
	["About 4,500 {faction:72} reputation from low-level quests in Elwynn and the {area:717}"] = "Elwynn ve {area:717}'deki düşük seviyeli görevlerden yaklaşık 4.500 {faction:72} itibarı",

	-- Step 1: Clavicus Knavingham, the cloth quartermaster
	-- {npc:14722} Clavicus Knavingham
	["{npc:14722}, the cloth quartermaster"] = "{npc:14722}, kumaş levazımcısı",
	-- {npc:14722} Clavicus Knavingham · {faction:72} Stormwind · {item:14047} Runecloth · {quest:7796} Additional Runecloth · {zone:1436} Westfall · {zone:1431} Duskwood · {zone:1422} Western Plaguelands · {zone:1428} Burning Steppes · {area:717} Stockade · {area:87} Goldshire · {zone:1455} Ironforge · {zone:1457} Darnassus
	["{npc:14722} takes cloth for {faction:72}. The arrow leads to him; he stands upstairs inside his building. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, {quest:7796} pays 50 for every 20 {item:14047}, as often as you like. The Auction House is the quickest source of cloth. In Classic, quests pay full reputation while they are at most 5 levels below you, so do Elwynn (levels 1-10), {zone:1436} (10-18), Redridge (15-25) and {zone:1431} (20-30) while you level through them. After the donations come the level 52-58 quests of the {zone:1422} and the {zone:1428} (about 1,150), then the optional low-level hubs, best rate first: Northshire and the city errands (about 40 a minute at full value), the {area:717} (30), Eastvale and {area:87} (25). Every {faction:72} gain also gives a quarter as much to {zone:1455}, {zone:1457} and the Gnomeregan Exiles, except quests in the level 1-10 start areas. Legacy Diplomat adds up to 10% to every gain."] = "{npc:14722}, {faction:72} için kumaş alır. Ok seni ona götürür; binasının içinde, üst katta durur. 60 Wool, Silk, Mageweave ve {item:14047} için yapılan ilk bağışların her biri bir kez 150 itibar verir; {item:14047} bağışından sonra {quest:7796} görevi her 20 {item:14047} için 50 itibar verir, istediğin kadar. Kumaşı en hızlı Auction House'tan bulursun. Classic'te görevler senden en fazla 5 seviye düşükken tam itibar verir; bu yüzden Elwynn (1-10. seviyeler), {zone:1436} (10-18), Redridge (15-25) ve {zone:1431} (20-30) görevlerini bu bölgelerden seviye atlayarak geçerken yap. Bağışlardan sonra {zone:1422} ve {zone:1428} bölgelerinin 52-58. seviye görevleri gelir (yaklaşık 1.150), ardından en iyi orandan başlayarak isteğe bağlı düşük seviye görev merkezleri: Northshire ve şehir ayak işleri (tam değerde dakikada yaklaşık 40), {area:717} (30), Eastvale ve {area:87} (25). Her {faction:72} kazancı, 1-10. seviye başlangıç bölgelerindeki görevler hariç, {zone:1455}, {zone:1457} ve Gnomeregan Exiles'a da dörtte biri kadar itibar verir. Legacy Diplomat her kazanca %10'a kadar ekler.",
	-- {item:2592} Wool Cloth · {zone:1436} Westfall
	["{item:2592}: Defias, gnolls and kobolds in {zone:1436} and Redridge"] = "{item:2592}: {zone:1436} ve Redridge'deki Defias'lar, gnoll'lar ve kobold'lar",

	-- Step 2: Stormwind errands
	-- {faction:72} Stormwind
	["{faction:72} errands"] = "{faction:72} ayak işleri",
	-- {faction:72} Stormwind
	["Optional: four quick deliveries inside {faction:72} for 200 reputation in about five minutes. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {faction:72} içinde dört hızlı teslimat, yaklaşık beş dakikada 200 itibar. Forever bu eski görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",

	-- Step 3: Northshire Valley
	-- {area:87} Goldshire · {npc:823} Deputy Willem · {npc:197} Marshal McBride · {area:24} Northshire Abbey
	["Optional: the Human start valley north of {area:87}: about 1,600 reputation in 40 minutes at 60, the best rate of the hubs. {npc:823} and {npc:197} stand at {area:24}. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {area:87}'ın kuzeyindeki Human başlangıç vadisi: 60. seviyede 40 dakikada yaklaşık 1.600 itibar, merkezlerin en iyi oranı. {npc:823} ve {npc:197}, {area:24}'de durur. Forever bu eski görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",

	-- Step 4: Northshire: kobolds, wolves and bandanas
	["Northshire: kobolds, wolves and bandanas"] = "Northshire: kobold'lar, kurtlar ve bandanalar",
	-- {npc:6} Kobold Vermin · {item:247834} Nibbled-On Book
	["The {npc:6} dig at the camp north of the abbey; the wolves roam the valley; the Defias at the vineyard east of the abbey drop the bandanas. Keep any {item:247834} a kobold drops: it starts Forever's book chain."] = "{npc:6}, manastırın kuzeyindeki kampta kazı yapar; kurtlar vadide dolaşır; manastırın doğusundaki bağdaki Defias'lar bandanaları düşürür. Bir kobold'un düşürdüğü {item:247834}'u sakla: Forever'ın kitap zincirini başlatır.",
	-- {item:247834} Nibbled-On Book
	["{item:247834}, from the kobolds"] = "{item:247834}, kobold'lardan",

	-- Step 5: Northshire: back at the abbey
	["Northshire: back at the abbey"] = "Northshire: yeniden manastırda",

	-- Step 6: Northshire: the Nibbled-On Book
	-- {quest:91741} Nibbled-On Book
	["Northshire: the {quest:91741}"] = "Northshire: {quest:91741}",
	-- {quest:91741} Nibbled-On Book
	["Right-click the {quest:91741} a kobold dropped: it starts its quest."] = "Bir kobold'un düşürdüğü {quest:91741}'a sağ tıkla: görevini başlatır.",

	-- Step 7: Northshire: Brother Paxton's books
	-- {npc:951} Brother Paxton
	["Northshire: {npc:951}'s books"] = "Northshire: {npc:951}'ın kitapları",

	-- Step 8: Northshire: Echo Ridge, Garrick Padfoot and the vineyard
	-- {npc:103} Garrick Padfoot
	["Northshire: Echo Ridge, {npc:103} and the vineyard"] = "Northshire: Echo Ridge, {npc:103} ve bağ",
	-- {area:34} Echo Ridge Mine · {npc:103} Garrick Padfoot · {quest:3904} Milly's Harvest · {object:83763} Stolen Books
	-- plural, as words: Kobold Workers = {npc:257} Kobold Worker
	["The Kobold Workers are in {area:34} north of the abbey; {npc:103} stands in the Defias camp east of the vineyard; {quest:3904} crates lie in the vineyard; the rats carrying the {object:83763} run about the abbey grounds."] = "Kobold Worker'lar manastırın kuzeyindeki {area:34} madenindedir; {npc:103}, bağın doğusundaki Defias kampında durur; {quest:3904} sandıkları bağda durur; {object:83763} taşıyan fareler manastır arazisinde koşuşturur.",

	-- Step 9: Northshire: second hand-in
	["Northshire: second hand-in"] = "Northshire: ikinci teslim",

	-- Step 10: Northshire: the mine and the books
	["Northshire: the mine and the books"] = "Northshire: maden ve kitaplar",
	-- {npc:80} Kobold Laborer · {area:34} Echo Ridge Mine
	["{npc:80}, deep in {area:34}"] = "{npc:80}, {area:34} madeninin derinlerinde",

	-- Step 11: Northshire: last hand-in
	["Northshire: last hand-in"] = "Northshire: son teslim",
	-- {object:563442} Kobold Tracks
	["{object:563442}, east of the abbey"] = "{object:563442}, manastırın doğusunda",

	-- Step 12: Northshire: the books end in Goldshire
	-- {area:87} Goldshire
	["Northshire: the books end in {area:87}"] = "Northshire: kitaplar {area:87}'da biter",
	-- {npc:240} Marshal Dughan · {area:87} Goldshire · {area:57} Fargodeep Mine
	-- plural, as words: Lost Books = {item:248001} Lost Book
	["{npc:240} stands in front of the Lion's Pride Inn in {area:87}. The Lost Books drop from the kobolds of {area:57} south of {area:87}; the picture book and the two rare books from the named kobolds there."] = "{npc:240}, {area:87}'daki Lion's Pride Inn'in önünde durur. Lost Book'lar {area:87}'ın güneyindeki {area:57} madeninin kobold'larından düşer; resimli kitap ve iki nadir kitap ise oradaki isimli kobold'lardan.",
	["Arcane Explainer"] = "Arcane Explainer",
	-- {npc:951} Brother Paxton
	["{npc:951}, back at the abbey"] = "{npc:951}, yeniden manastırda",

	-- Step 13: Goldshire
	-- {area:87} Goldshire · {npc:240} Marshal Dughan · {npc:241} Remy "Two Times" · {npc:253} William Pestle
	["Optional: {area:87}, Westbrook and the farms south of {area:87}: about 1,450 reputation in an hour at 60. {npc:240}, {npc:241} and {npc:253} stand around the Lion's Pride Inn. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {area:87}, Westbrook ve {area:87}'ın güneyindeki çiftlikler: 60. seviyede bir saatte yaklaşık 1.450 itibar. {npc:240}, {npc:241} ve {npc:253}, Lion's Pride Inn'in çevresinde durur. Forever bu eski görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",

	-- Step 14: Goldshire: the mines
	-- {area:87} Goldshire
	["{area:87}: the mines"] = "{area:87}: madenler",
	-- {area:57} Fargodeep Mine · {area:87} Goldshire · {area:54} Jasperlode Mine · {item:773} Gold Dust
	["{area:57} is south of {area:87}, {area:54} north-east of it. The kobolds in both drop the candles and the {item:773}; the wolves around {area:87} the pelts."] = "{area:57} madeni {area:87}'ın güneyinde, {area:54} madeni ise kuzeydoğusundadır. İkisindeki kobold'lar da mumları ve {item:773}'u düşürür; {area:87} çevresindeki kurtlar ise postları.",

	-- Step 15: Goldshire: back at the inn
	-- {area:87} Goldshire
	["{area:87}: back at the inn"] = "{area:87}: yeniden handa",

	-- Step 16: Goldshire: Jasperlode Mine
	["walk into the mine"] = "madene yürüyerek gir",

	-- Step 17: Goldshire: Westbrook and Hogger
	-- {area:87} Goldshire · {npc:448} Hogger
	["{area:87}: Westbrook and {npc:448}"] = "{area:87}: Westbrook ve {npc:448}",
	-- {npc:448} Hogger · {area:120} Westbrook Garrison
	["{npc:448} is an elite gnoll west of {area:120}; at 60 he is no trouble. The Wanted poster hangs on the garrison."] = "{npc:448}, {area:120}'ın batısındaki elit bir gnoll'dur; 60. seviyede sorun çıkarmaz. Aranıyor ilanı garnizonda asılıdır.",
	-- {item:782} Painted Gnoll Armband
	["{item:782}, from the Riverpaw gnolls"] = "{item:782}, Riverpaw gnoll'larından",
	-- {item:1931} Huge Gnoll Claw · {npc:448} Hogger
	["{item:1931}, from {npc:448}"] = "{item:1931}, {npc:448}'dan",

	-- Step 18: The farms south of Goldshire
	-- {area:87} Goldshire
	["The farms south of {area:87}"] = "{area:87}'ın güneyindeki çiftlikler",
	-- {area:87} Goldshire · {quest:87} Goldtooth · {area:57} Fargodeep Mine · {npc:330} Princess · {area:62} Brackwell Pumpkin Patch
	["The Stonefields' farm and the Maclures' farm lie on either side of the road south of {area:87}. {quest:87} guards the back of {area:57}; {npc:330} the boar roams the {area:62}."] = "Stonefield ailesinin çiftliği ve Maclure ailesinin çiftliği, {area:87}'ın güneyindeki yolun iki yanındadır. {quest:87}, {area:57} madeninin arka tarafını korur; yaban domuzu {npc:330}, {area:62}'te dolaşır.",
	-- {item:1006} Brass Collar · {npc:330} Princess
	["{item:1006}, from {npc:330}"] = "{item:1006}, {npc:330}'ten",

	-- Step 19: Goldtooth and the kelp
	-- {quest:87} Goldtooth
	["{quest:87} and the kelp"] = "{quest:87} ve deniz yosunu",
	-- {item:981} Bernice's Necklace · {quest:87} Goldtooth
	["{item:981}, from {quest:87}"] = "{item:981}, {quest:87}'tan",
	-- {item:1256} Crystal Kelp Frond · {area:18} Crystal Lake
	["{item:1256}, from the murlocs of {area:18}"] = "{item:1256}, {area:18}'in murloc'larından",

	-- Step 20: Goldshire: last hand-in
	-- {area:87} Goldshire
	["{area:87}: last hand-in"] = "{area:87}: son teslim",

	-- Step 21: Shipment to Stormwind
	-- {npc:279} Morgan Pestle · {object:2096} Trade District
	["{npc:279}, in the {object:2096}"] = "{npc:279}, {object:2096}'te",

	-- Step 22: Eastvale
	["Eastvale"] = "Eastvale",
	-- {npc:261} Guard Thomas · {area:91} Tower of Azora
	["Optional: eastern Elwynn, around {npc:261} on the bridge and the {area:91}, about 1,000 reputation in 40 minutes at 60. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: Elwynn'in doğusu, köprüdeki {npc:261} ve {area:91} çevresi, 60. seviyede 40 dakikada yaklaşık 1.000 itibar. Forever bu eski görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",

	-- Step 23: Eastvale: the work
	["Eastvale: the work"] = "Eastvale: yapılacaklar",
	-- {area:91} Tower of Azora · {area:54} Jasperlode Mine
	-- plural, as words: Prowlers = {npc:118} Prowler · Young Forest Bears = {npc:822} Young Forest Bear · Kobold Geomancers = {npc:476} Kobold Geomancer
	["The murlocs along the river south of the bridge drop the fins; Prowlers and Young Forest Bears roam the woods; the Defias around the Brackwell farm and the {area:91} carry the bandanas; the enchanting supplies lie in their camps north of the tower; the Kobold Geomancers dig at {area:54}; the tools and the river finds lie along the river north of the logging camp."] = "Köprünün güneyinde nehir boyunca murloc'lar yüzgeçleri düşürür; Prowler'lar ve Young Forest Bear'lar ormanda dolaşır; Brackwell çiftliği ve {area:91} çevresindeki Defias'lar bandanaları taşır; Enchanting malzemeleri kulenin kuzeyindeki kamplarında durur; Kobold Geomancer'lar {area:54} madeninde kazı yapar; aletler ve nehir buluntuları kereste kampının kuzeyinde, nehir boyunca durur.",

	-- Step 24: Eastvale: hand in
	["Eastvale: hand in"] = "Eastvale: teslim et",

	-- Step 25: Eastvale: Defias Rogue Wizards
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["Eastvale: Defias Rogue Wizards"] = "Eastvale: Defias Rogue Wizard'lar",
	["opens with Thomas' report"] = "Thomas'ın raporuyla açılır",
	-- {item:780} Torn Murloc Fin
	["{item:780}, from the murlocs south of the bridge"] = "{item:780}, köprünün güneyindeki murloc'lardan",

	-- Step 26: Stockade: two quests
	-- {area:717} Stockade
	["{area:717}: two quests"] = "{area:717}: iki görev",
	-- {area:717} Stockade · {faction:72} Stormwind · {object:2101} Mage Quarter · {npc:1719} Warden Thelwater · {npc:1721} Nikova Raskol · {object:2100} Old Town · {npc:1696} Targorr the Dread · {npc:859} Guard Berton · {area:69} Lakeshire · {npc:1663} Dextren Ward · {npc:270} Councilman Millstipe · {area:42} Darkshire · {npc:639} Edwin VanCleef · {area:1581} Deadmines
	["Optional: the {area:717} is {faction:72}'s prison, a dungeon in the canals of the {object:2101}. At 60 you clear it alone in ten minutes: 300 reputation. {npc:1719} stands at the gate, {npc:1721} in {object:2100}. Two more {area:717} quests start outside the city, 100 each, if you pass by: What Comes Around... ({npc:1696}) from {npc:859} in {area:69} and Crime and Punishment ({npc:1663}) from {npc:270} in {area:42}. (The Stockade Riots, 100 more, needs the Unsent Letter from {npc:639} in the {area:1581} first.) Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {area:717}, {faction:72}'in hapishanesidir; {object:2101}'ın kanallarında bir zindan. 60. seviyede on dakikada tek başına temizlersin: 300 itibar. {npc:1719} kapıda, {npc:1721} ise {object:2100}'da durur. Yolun düşerse şehrin dışında başlayan, her biri 100 veren iki {area:717} görevi daha var: {area:69}'daki {npc:859}'dan What Comes Around... ({npc:1696}) ve {area:42}'daki {npc:270}'tan Crime and Punishment ({npc:1663}). (100 daha veren The Stockade Riots için önce {area:1581}'daki {npc:639}'ten düşen Unsent Letter gerekir.) Forever bu eski görevleri her seviyede tam öder. Bu merkezi atlamak için bu adımı atla.",

	-- Step 27: Inside the Stockade
	-- {area:717} Stockade
	["Inside the {area:717}"] = "{area:717}'in içinde",
	-- {npc:1716} Bazil Thredd
	-- plural, as words: Red Wool Bandanas = {item:2909} Red Wool Bandana
	["Kill the prisoners, convicts and insurgents in the cells; the Red Wool Bandanas drop from the Defias inside. {npc:1716} waits in the far end."] = "Hücrelerdeki mahkûmları, suçluları ve isyancıları öldür; Red Wool Bandana'lar içerideki Defias'lardan düşer. {npc:1716} en dipte bekler.",

	-- Step 28: Stockade: hand in
	-- {area:717} Stockade
	["{area:717}: hand in"] = "{area:717}: teslim et",

	-- Step 29: A Donation of Silk
	-- {item:4306} Silk Cloth · {area:94} Raven Hill
	["{item:4306} drops from humanoids level 23 to 40: Syndicate in Alterac and Arathi, the Defias of Duskwood's {area:94}, Stranglethorn's trolls."] = "{item:4306}, 23-40. seviye insansılardan düşer: Alterac ve Arathi'deki Syndicate, Duskwood'daki {area:94}'in Defias'ları, Stranglethorn'un Troll'ları.",

	-- Step 30: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {zone:1446} Tanaris · {zone:1444} Feralas · {zone:1418} Badlands
	["{item:4338} drops from humanoids level 35 to 50: the Dunemaul ogres of {zone:1446}, the Hatecrest naga of {zone:1444}, the Shadowforge dwarves of the {zone:1418}."] = "{item:4338}, 35-50. seviye insansılardan düşer: {zone:1446}'in Dunemaul ogre'ları, {zone:1444}'ın Hatecrest naga'ları, {zone:1418}'in Shadowforge Dwarf'ları.",

	-- Step 31: A Donation of Runecloth
	-- {item:14047} Runecloth · {zone:1448} Felwood · {zone:1452} Winterspring · {quest:7796} Additional Runecloth
	["{item:14047} drops from humanoids level 50 and up: the Scourge cultists and Scarlet Crusade in the Plaguelands, the Deadwood furbolgs of {zone:1448}, the Winterfall furbolgs of {zone:1452}. Keep any {item:14047} past the first 60: it all goes to {quest:7796} later."] = "{item:14047}, 50. seviye ve üstü insansılardan düşer: Plaguelands'deki Scourge tarikatçıları ve Scarlet Crusade, {zone:1448}'un Deadwood furbolgları, {zone:1452}'in Winterfall furbolgları. İlk 60'tan artan {item:14047} kumaşını sakla: hepsi sonra {quest:7796} görevine gider.",

	-- Step 32: Chillwind Camp: Clear the Way
	-- {npc:10838} Commander Ashlam Valorfist · {npc:11053} High Priestess MacDonnell · {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {faction:72} Stormwind · {object:92525} Argent Dawn
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul
	["These quests are level 52 to 58, so they pay in full at 60. {npc:10838} and {npc:11053} at {area:3197}, in the south of the {zone:1422}, send you against the four Scourge cauldrons: 820 {faction:72} reputation in all and 600 {object:92525} on the side. The Skeletal Flayers and Slavering Ghouls roam the fields north of the camp."] = "Bu görevler 52-58. seviye olduğu için 60. seviyede tam itibar verir. {zone:1422}'in güneyindeki {area:3197}'te {npc:10838} ve {npc:11053} seni dört Scourge kazanının üstüne gönderir: toplam 820 {faction:72} itibarı, yanında da 600 {object:92525} itibarı. Skeletal Flayer'lar ve Slavering Ghoul'lar kampın kuzeyindeki tarlalarda dolaşır.",

	-- Step 33: Andorhal and Felstone Field
	-- {area:199} Felstone Field
	["Andorhal and {area:199}"] = "Andorhal ve {area:199}",
	-- {npc:11075} Cauldron Lord Bilemaw · {area:199} Felstone Field · {npc:10778} Janice Felstone
	["{npc:11075} guards the cauldron at {area:199}, west of Andorhal, and {npc:10778}'s parcel is inside the Felstone farmhouse."] = "{npc:11075}, Andorhal'ın batısındaki {area:199}'da kazanı korur; {npc:10778}'un paketi de Felstone çiftlik evinin içinde.",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "{item:12815} ile {npc:10902}'ı işaretle",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "{item:12815} ile {npc:10903}'yu işaretle",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "{item:12815} ile {npc:10904}'yi işaretle",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "{item:12815} ile {npc:10905}'u işaretle",
	-- {item:13194} Felstone Field Cauldron Key · {npc:11075} Cauldron Lord Bilemaw
	["{item:13194}, from {npc:11075}"] = "{item:13194}, {npc:11075}'dan",
	-- {object:176361} Scourge Cauldron
	["the {object:176361}"] = "{object:176361}",
	-- {object:175894} Janice's Parcel
	["{object:175894}, in the farmhouse"] = "{object:175894}, çiftlik evinde",

	-- Step 35: Dalson's Tears
	-- {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears · {area:199} Felstone Field
	["{npc:11077} guards the cauldron at {area:200}, north-east of {area:199}."] = "{npc:11077}, {area:199}'in kuzeydoğusundaki {area:200} çiftliğinde kazanı korur.",
	-- {object:177289} Scourge Cauldron
	["the {object:177289}"] = "{object:177289}",

	-- Step 36: Chillwind Camp: the Writhing Haunt
	-- {area:3197} Chillwind Camp · {area:202} Writhing Haunt
	["{area:3197}: the {area:202}"] = "{area:3197}: {area:202}",

	-- Step 37: Writhing Haunt
	-- {npc:11076} Cauldron Lord Razarch · {area:202} Writhing Haunt · {area:200} Dalson's Tears
	["{npc:11076} guards the cauldron at the {area:202}, the farm east of {area:200}."] = "{npc:11076}, {area:200} çiftliğinin doğusundaki çiftlikte, {area:202}'ta kazanı korur.",
	-- {object:176393} Scourge Cauldron
	["the {object:176393}"] = "{object:176393}",

	-- Step 39: Gahrron's Withering
	-- {npc:11078} Cauldron Lord Soulwrath · {area:201} Gahrron's Withering
	["{npc:11078} guards the cauldron at {area:201}, in the east of the zone."] = "{npc:11078}, bölgenin doğusunda, {area:201}'de kazanı korur.",
	-- {object:176392} Scourge Cauldron
	["the {object:176392}"] = "{object:176392}",

	-- Step 40: Chillwind Camp: done
	-- {area:3197} Chillwind Camp
	["{area:3197}: done"] = "{area:3197}: tamam",
	-- {npc:11056} Alchemist Arbington · {area:2057} Scholomance
	["{npc:11056} in the camp also ends The Key to {area:2057} (200), after a longer chain that needs a {area:2057} group."] = "Kamptaki {npc:11056}, {area:2057} grubu gerektiren daha uzun bir zincirin ardından The Key to {area:2057} görevini de teslim alır (200).",

	-- Step 41: Stormwind: Janice Felstone's parcel
	-- {faction:72} Stormwind · {npc:10778} Janice Felstone
	["{faction:72}: {npc:10778}'s parcel"] = "{faction:72}: {npc:10778}'un paketi",
	-- {npc:10782} Royal Factor Bathrilor · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {npc:3520} Ol' Emma
	["{npc:10782} stands in the city hall on {object:2098}, beside {npc:1646}; {npc:3520} walks the canals."] = "{npc:10782}, {object:2098}'deki belediye binasında, {npc:1646}'un yanında durur; {npc:3520} kanallarda dolaşır.",

	-- Step 42: Morgan's Vigil: Dragonkin Menace
	-- {npc:9562} Helendis Riverhorn · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {quest:4183} The True Masters · {area:69} Lakeshire · {object:2117} Stormwind Keep · {faction:72} Stormwind · {zone:1457} Darnassus · {npc:7044} Black Drake · {npc:7040} Black Dragonspawn · {npc:7041} Black Wyrmkin
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["{npc:9562} at {area:2418}, in the south-east of the {zone:1428}, starts {quest:4183}: a chain to {area:69} and {object:2117}, 175 {faction:72} and 175 {zone:1457} reputation (level 54). The Black Broodlings and the {npc:7044} live on the slopes north of the Vigil; the {npc:7040} and {npc:7041} west of it, in the middle of the zone."] = "{zone:1428}'in güneydoğusundaki {area:2418}'de {npc:9562}, {quest:4183} görevini başlatır: {area:69} ve {object:2117}'e uzanan, 175 {faction:72} ve 175 {zone:1457} itibarı veren bir zincir (seviye 54). Black Broodling'ler ve {npc:7044}, Vigil'in kuzeyindeki yamaçlarda yaşar; {npc:7040} ve {npc:7041} ise onun batısında, bölgenin ortasında.",

	-- Step 43: Lakeshire: Magistrate Solomon
	-- {npc:344} Magistrate Solomon · {area:69} Lakeshire
	["{npc:344} waits in the town hall of {area:69}."] = "{npc:344}, {area:69}'ın belediye binasında bekler.",

	-- Step 44: Stormwind Keep
	-- {npc:1748} Highlord Bolvar Fordragon · {object:2117} Stormwind Keep · {npc:1749} Lady Katrana Prestor
	["{npc:1748} holds court in {object:2117} with {npc:1749} at his side: speak with her for the second of his quests."] = "{npc:1748}, yanında {npc:1749} ile {object:2117}'te divan kurar: ikinci görevi için onunla konuş.",
	-- {npc:1749} Lady Katrana Prestor
	["Speak with {npc:1749}"] = "{npc:1749} ile konuş",

	-- Step 45: Lakeshire: Solomon again
	-- {area:69} Lakeshire
	["{area:69}: Solomon again"] = "{area:69}: yine Solomon",
	-- {area:1584} Blackrock Depths · {npc:9023} Marshal Windsor · {faction:72} Stormwind · {area:1583} Blackrock Spire · {npc:11878} Nathanos Blightcaller · {zone:1423} Eastern Plaguelands · {area:2057} Scholomance
	["With a group the chain goes on into {area:1584}: {npc:9023}, Jail Break! and The Great Masquerade back in {faction:72} pay about 750 {faction:72} more, Maxwell's Mission (Lower {area:1583}) 250, Delivery to Ridgewell 135. Order Must Be Restored ({npc:11878} in the {zone:1423}) pays 200, The Key to {area:2057} 200; Onyxia's head 400 and Nefarian's 200 when the raids open."] = "Grupla zincir {area:1584}'e devam eder: {npc:9023}, Jail Break! ve yeniden {faction:72}'de The Great Masquerade yaklaşık 750 {faction:72} itibarı daha verir, Maxwell's Mission (Lower {area:1583}) 250, Delivery to Ridgewell 135. Order Must Be Restored ({zone:1423}'deki {npc:11878}) 200 verir, The Key to {area:2057} 200; raid'ler açıldığında Onyxia'nın kafası 400, Nefarian'ınki 200.",

	-- Step 46: Additional Runecloth to Honored
	-- {quest:7796} Additional Runecloth
	["{quest:7796} to Honored"] = "Honored'a kadar {quest:7796}",
	-- {quest:7796} Additional Runecloth · {item:14047} Runecloth · {faction:72} Stormwind · {zone:1436} Westfall · {area:69} Lakeshire · {zone:1431} Duskwood · {area:42} Darkshire
	["{quest:7796}: 50 reputation for 20 {item:14047}, as often as you like. After the four first donations a non-Human stands at Friendly 700 of 6,000, so Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (Humans start 900 higher: 88 turn-ins; a Skyborne's Exploring the Alliance paid 100, two fewer). The level 52-58 quests above take 23 turn-ins off; every Elwynn hub you did takes 20 to 30 more off. More quest hubs pay {faction:72}, in full while they are no more than 5 levels below you: {zone:1436} (about 2,500 in all), Redridge's {area:69} (about 3,000) and {zone:1431}'s {area:42} (about 2,900). Every city gain also gives a quarter as much to the other three Alliance cities (not counted here). Hand in all your {item:14047} at once."] = "{quest:7796}: 20 {item:14047} için 50 itibar, istediğin kadar. İlk dört bağıştan sonra Human olmayan bir karakter Friendly'de 6.000'in 700'ündedir; yani Honored'a 5.300 kalır: 106 teslim, 2.120 {item:14047} (Human'lar 900 önde başlar: 88 teslim; bir Skyborne'un Exploring the Alliance görevi 100 vermişti, iki eksik). Yukarıdaki 52-58. seviye görevler 23 teslimi düşürür; yaptığın her Elwynn merkezi 20 ila 30 teslim daha düşürür. Başka görev merkezleri de {faction:72} itibarı verir, senden en fazla 5 seviye düşük oldukları sürece tam olarak: {zone:1436} (toplam yaklaşık 2.500), Redridge'deki {area:69} (yaklaşık 3.000) ve {zone:1431}'daki {area:42} (yaklaşık 2.900). Her şehir kazancı diğer üç Alliance şehrine de dörtte biri kadar verir (burada hesaba katılmadı). Elindeki tüm {item:14047} kumaşını tek seferde teslim et.",

	-- Step 47: Additional Runecloth to Revered
	-- {quest:7796} Additional Runecloth
	["{quest:7796} to Revered"] = "Revered'e kadar {quest:7796}",
	-- {npc:384} Katie Hunter · {item:14047} Runecloth
	["Honored: in Classic Stormwind's vendors take 10% off for you, {npc:384}'s horses (20g, the swift ones 200g) included; Forever has not settled it, and guide sites report 5% at Friendly rising to 20% at Exalted. Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "Honored: Classic'te Stormwind satıcıları sana %10 indirim yapar, {npc:384}'ın atları da dahil (20 altın, hızlı olanlar 200 altın); Forever bunu henüz netleştirmedi, rehber siteleri ise Friendly'de %5'ten başlayıp Exalted'da %20'ye çıkan bir indirim bildiriyor. Honored'dan Revered'e 12.000 itibar: 240 teslim, 4.800 {item:14047}.",

	-- Step 48: Additional Runecloth to Exalted
	-- {quest:7796} Additional Runecloth
	["{quest:7796} to Exalted"] = "Exalted'a kadar {quest:7796}",
	-- {item:14047} Runecloth · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. At Exalted, {npc:384} at {area:88} sells her horses to other races in Classic; the Horse and Swift Horse guides cover them."] = "Revered'den Exalted'a 21.000 itibar: 420 teslim, 8.400 {item:14047}. Classic'te Exalted olduğunda {area:88}'teki {npc:384} atlarını diğer ırklara da satar; bunları Horse ve Swift Horse rehberleri anlatır.",
}
