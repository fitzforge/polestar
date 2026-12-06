-- Turkish (trTR): the guide forever/reputation/brood-of-nozdormu (forever/reputation/brood-of-nozdormu.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Brood of Nozdormu Reputation"] = "Brood of Nozdormu itibarı",
	["The Bronze Dragonflight's ring, upgraded at every standing; a long climb from Hated, mostly in raids."] = "Bronze Dragonflight'ın yüzüğü, her itibar seviyesinde yükseltilir; Hated seviyesinden başlayan, çoğu raid'lerde geçen uzun bir tırmanış.",
	-- {item:21175} The Scepter of the Shifting Sands
	["{item:21175} quest chain"] = "{item:21175} görev zinciri",

	-- Step 1: Baristolth in Cenarion Hold
	-- {area:3425} Cenarion Hold
	["Baristolth in {area:3425}"] = "{area:3425} kalesinde Baristolth",
	-- {faction:910} Brood of Nozdormu · {npc:15192} Anachronos · {npc:15180} Baristolth of the Shifting Sands · {area:3425} Cenarion Hold · {area:2677} Blackwing Lair · {area:16076} Temple of Ahn'Qiraj
	["The {faction:910} is not in your reputation list until you meet {npc:15192}. {npc:15180}, in the main building of {area:3425}, sends you to him. Meeting him sets you at Hated, 0 of 36,000: Neutral is 42,000 reputation away, and almost all of it comes from raids. {area:2677} and the {area:16076} are not among the first raids Blizzard has announced for Forever: until one of them opens, the 100 from Baristolth's first quest is all the Brood reputation there is. The Legacy perk Diplomat adds up to 10% to every gain; the numbers in this guide are without it."] = "{npc:15192} ile tanışana kadar {faction:910} itibar listende görünmez. {area:3425} kalesinin ana binasındaki {npc:15180} seni ona gönderir. Onunla tanışmak seni Hated seviyesine, 36.000'in 0'ına koyar: Neutral 42.000 itibar uzaktadır ve neredeyse tamamı raid'lerden gelir. {area:2677} ve {area:16076}, Blizzard'ın Forever için duyurduğu ilk raid'ler arasında değil: biri açılana kadar, Baristolth'un ilk görevinden gelen 100 itibar, alınabilecek tek Brood itibarıdır. Legacy avantajı Diplomat her kazancı %10'a kadar artırır; bu rehberdeki sayılar onsuzdur.",

	-- Step 2: Anachronos at the Caverns of Time
	-- {npc:15192} Anachronos · {area:2300} Caverns of Time
	["{npc:15192} at the {area:2300}"] = "{area:2300} girişinde {npc:15192}",
	-- {npc:15192} Anachronos · {area:2300} Caverns of Time · {zone:1446} Tanaris · {area:976} Gadgetzan
	["{npc:15192}, a bronze dragon in elf form, stands at the mouth of the {area:2300} in eastern {zone:1446}, south-east of {area:976}. Walk up to him."] = "Elf kılığındaki bronz bir ejderha olan {npc:15192}, {zone:1446} bölgesinin doğusunda, {area:976} kasabasının güneydoğusundaki {area:2300} girişinde durur. Yanına yürü.",
	-- {npc:15192} Anachronos
	["Meet {npc:15192}"] = "{npc:15192} ile tanış",

	-- Step 3: Back to Baristolth
	["Back to Baristolth"] = "Baristolth'a geri dön",
	-- {quest:8288} Only One May Rise · {npc:12017} Broodlord Lashlayer · {area:2677} Blackwing Lair · {area:254} Blackrock Mountain · {quest:8286} What Tomorrow Brings
	["{quest:8288} wants the head of {npc:12017}, the third boss of {area:2677} (a 40-player raid in {area:254}). Everything after it needs the head, the fragment turn-ins included: until you have it, {quest:8286} is all the Brood reputation there is, solo or not."] = "{quest:8288} görevi, {area:2677} raid'inin ({area:254} içinde, 40 kişilik) üçüncü boss'u olan {npc:12017}'ın kafasını ister. Ondan sonraki her şey, parça teslimleri dahil, bu kafayı gerektirir: o sende olana kadar, tek başına olsun olmasın, {quest:8286} alınabilecek tek Brood itibarıdır.",

	-- Step 4: Broodlord Lashlayer
	-- {area:2677} Blackwing Lair · {area:254} Blackrock Mountain · {npc:12017} Broodlord Lashlayer
	["{area:2677} is a 40-player raid at the top of {area:254}. {npc:12017} always drops his head."] = "{area:2677}, {area:254} dağının tepesinde 40 kişilik bir raid'dir. {npc:12017} kafasını her zaman düşürür.",
	-- {item:20383} Head of the Broodlord Lashlayer
	["{item:20383}: raid of 40"] = "{item:20383}: 40 kişilik raid",

	-- Step 5: The Path of the Righteous
	-- {quest:8301} The Path of the Righteous · {area:3425} Cenarion Hold · {area:2743} Hive'Zora · {area:2744} Hive'Regal
	-- plural, as words: Silithid Carapace Fragments = {item:20384} Silithid Carapace Fragment · Hive'Ashi Workers = {npc:11721} Hive'Ashi Worker
	["{quest:8301} wants 200 Silithid Carapace Fragments. Every hive silithid drops one to three on most kills: the Hive'Ashi Workers, Stingers, Swarmers and Defenders north and north-west of {area:3425}, and those of {area:2743} in the west and {area:2744} in the south. Almost all of them are elites of level 57 to 60: one at a time solo, faster in a group."] = "{quest:8301} görevi 200 Silithid Carapace Fragment ister. Her kovan silithid'i çoğu öldürmede bir ila üç tane düşürür: {area:3425} kalesinin kuzeyindeki ve kuzeybatısındaki Hive'Ashi Worker, Stinger, Swarmer ve Defender'lar, ayrıca batıdaki {area:2743} ve güneydeki {area:2744} kovanlarındakiler. Neredeyse hepsi 57-60. seviye elitlerdir: tek başına teker teker, grupla daha hızlı.",

	-- Step 6: Hated to Neutral
	["Hated to Neutral"] = "Hated ile Neutral arası",
	-- {quest:8302} The Hand of the Righteous · {area:16076} Temple of Ahn'Qiraj · {item:21230} Ancient Qiraji Artifact · {item:21229} Qiraji Lord's Insignia
	["After The Path, Baristolth takes 200 more fragments for {quest:8302}: 200 reputation, again and again, but only until Neutral. From Hated 500 that is 208 turn-ins, 41,600 fragments, 20,000 to 30,000 elite kills: the only way without the Temple, and a very long one. With the {area:16076} open (a 40-player raid) it is far quicker: every Temple trash mob gives 100 until 2,999 of 3,000 Neutral, about 9,500 a full clear, so four to five clears reach Neutral. Save every {item:21230} and {item:21229} you loot until the trash stops counting: they pay the same later."] = "The Path görevinden sonra Baristolth, {quest:8302} için 200 parça daha alır: tekrar tekrar 200 itibar, ama yalnızca Neutral olana kadar. Hated 500'den bu, 208 teslim, 41.600 parça, 20.000 ila 30.000 elit öldürme demektir: Temple olmadan tek yol, hem de çok uzun bir yol. {area:16076} açıksa (40 kişilik bir raid) çok daha hızlıdır: her Temple trash yaratığı (sıradan düşmanlar), Neutral seviyesinde 3.000'in 2.999'una kadar 100 verir, tam bir temizlik yaklaşık 9.500 eder; yani dört beş temizlik Neutral seviyesine ulaştırır. Trash sayılmayı bırakana kadar topladığın her {item:21230} ve {item:21229} eşyasını sakla: sonra da aynı itibarı verirler.",
	-- {quest:8302} The Hand of the Righteous
	["{quest:8302}: 200 fragments, 200"] = "{quest:8302}: 200 parça, 200",

	-- Step 7: Anachronos's quests
	-- {quest:8303} Anachronos
	["{quest:8303}'s quests"] = "{quest:8303}'un görevleri",
	-- {quest:8303} Anachronos
	["Neutral opens the rest of the Scepter of the Shifting Sands chain. Baristolth sends you back to {quest:8303}."] = "Neutral, Scepter of the Shifting Sands zincirinin geri kalanını açar. Baristolth seni yeniden {quest:8303}'a gönderir.",

	-- Step 9: The Crystalline Tear
	-- {object:180633} Crystalline Tear
	["The {object:180633}"] = "{object:180633}",
	-- {object:180633} Crystalline Tear · {area:3428} Ahn'Qiraj · {zone:1451} Silithus
	["The {object:180633} is a small red crystal on the ground just outside the gates of {area:3428}, in the far south-west of {zone:1451}. Click it, then stay and watch the vision of the War of the Shifting Sands to its end. If it is cut short, abandon the quest and click the Tear again."] = "{object:180633}, {zone:1451} bölgesinin en güneybatısında, {area:3428} kapılarının hemen dışında yerde duran küçük kırmızı bir kristaldir. Ona tıkla, sonra kal ve War of the Shifting Sands görüntüsünü sonuna kadar izle. Yarıda kesilirse görevi iptal et ve Tear'a yeniden tıkla.",
	["Watch the vision"] = "Görüntüyü izle",

	-- Step 10: The Charge of the Dragonflights
	-- {npc:15192} Anachronos · {item:21200} Signet Ring of the Bronze Dragonflight · {quest:8555} The Charge of the Dragonflights
	["{npc:15192} now offers the {item:21200} in three kinds: the Path of the Protector (tanks), of the Conqueror (melee fighters) or of the Invoker (casters). Take one: the other two close. Each standing from Friendly to Exalted brings an upgrade of the same ring, 100 reputation each. {quest:8555} sends you after the three shards of the Scepter of the Shifting Sands."] = "{npc:15192} artık {item:21200} yüzüğünü üç türde sunar: The Path of the Protector (tank'lar), The Path of the Conqueror (yakın dövüşçüler) ya da The Path of the Invoker (büyücüler). Birini al: diğer ikisi kapanır. Friendly ile Exalted arasındaki her itibar seviyesi aynı yüzüğün bir yükseltmesini getirir, her biri 100 itibar. {quest:8555} görevi seni Scepter of the Shifting Sands'in üç parçasının peşine gönderir.",
	["Pick one: The Path of the Protector, the Conqueror or the Invoker, 100"] = "Birini seç: The Path of the Protector, the Conqueror ya da the Invoker, 100",

	-- Step 11: The red shard: Vaelastrasz
	["The red shard: Vaelastrasz"] = "Kırmızı parça: Vaelastrasz",
	-- {npc:13020} Vaelastrasz the Corrupt · {area:2677} Blackwing Lair · {quest:8730} Nefarius's Corruption · {item:21138} Red Scepter Shard
	["The red shard: {npc:13020}, the second boss of {area:2677}, gives {quest:8730} before his fight; Nefarian, the last boss, drops the {item:21138} for one raider on the quest each kill. The quest lasts five hours."] = "Kırmızı parça: {area:2677} raid'inin ikinci boss'u {npc:13020}, savaşından önce {quest:8730} görevini verir; son boss Nefarian, her öldürülüşünde görevdeki bir raid üyesi için {item:21138} düşürür. Görev beş saat sürer.",
	-- {npc:13020} Vaelastrasz the Corrupt · {area:2677} Blackwing Lair
	["{npc:13020}, {area:2677}: raid of 40"] = "{npc:13020}, {area:2677}: 40 kişilik raid",
	-- {item:21138} Red Scepter Shard
	["{item:21138}, Nefarian"] = "{item:21138}, Nefarian",

	-- Step 12: The blue shard: Azuregos's ledger
	["The blue shard: Azuregos's ledger"] = "Mavi parça: Azuregos'un defteri",
	-- {npc:15481} Spirit of Azuregos · {zone:1447} Azshara · {npc:11811} Narain Soothfancy · {zone:1446} Tanaris
	["The {npc:15481} stands on the south coast of {zone:1447}. His ledger starts {npc:11811}'s long chain in {zone:1446}."] = "{npc:15481}, {zone:1447} bölgesinin güney kıyısında durur. Defteri, {zone:1446} bölgesinde {npc:11811} ile süren uzun zinciri başlatır.",

	-- Step 13: Narain Soothfancy
	-- {npc:11811} Narain Soothfancy · {area:976} Gadgetzan · {zone:1421} Silverpine Forest · {zone:1446} Tanaris · {npc:8125} Dirge Quikcleave
	["{npc:11811}, a goblin seer, lives in a hut north-east of {area:976}. He sends you three ways at once: to Stewvul's crate in {zone:1421}, to an island off the south coast of {zone:1446}, and to {npc:8125} in {area:976}."] = "Goblin bir kâhin olan {npc:11811}, {area:976} kasabasının kuzeydoğusundaki bir kulübede yaşar. Seni aynı anda üç yöne gönderir: {zone:1421} bölgesindeki Stewvul'un sandığına, {zone:1446} bölgesinin güney kıyısı açığındaki bir adaya ve {area:976} kasabasındaki {npc:8125}'e.",

	-- Step 14: Stewvul's crate
	["Stewvul's crate"] = "Stewvul'un sandığı",
	-- {object:180642} Inconspicuous Crate · {area:230} Greymane Wall · {zone:1421} Silverpine Forest
	["The {object:180642} leans on the {area:230} at the south end of {zone:1421}, left of the closed gate."] = "{object:180642}, {zone:1421} bölgesinin güney ucundaki {area:230} duvarına, kapalı kapının soluna yaslanmış durur.",

	-- Step 15: Meridith the Mermaiden
	-- {object:180652} Freshly Dug Dirt · {area:987} Land's End Beach · {npc:15526} Meridith the Mermaiden · {quest:8599} Love Song for Narain
	["The {object:180652} lies on the farther of two islands south of {area:987}, past the fatigue line. {npc:15526}, on the sea floor south of the beach's crashed gyrocopter, gives {quest:8599} and a three-minute swim-speed blessing that gets you across."] = "{object:180652}, {area:987} kumsalının güneyindeki iki adadan uzakta olanında, yorgunluk (fatigue) sınırının ötesindedir. Kumsaldaki düşmüş gyrocopter'ın güneyinde, deniz tabanında duran {npc:15526}, {quest:8599} görevini ve seni karşıya geçiren üç dakikalık bir yüzme hızı kutsaması verir.",

	-- Step 16: The island off Land's End Beach
	-- {area:987} Land's End Beach
	["The island off {area:987}"] = "{area:987} açığındaki ada",

	-- Step 17: Back to Narain Soothfancy
	-- {npc:11811} Narain Soothfancy
	["Back to {npc:11811}"] = "{npc:11811}'ye geri dön",
	-- {quest:8606} Decoy! · {npc:11811} Narain Soothfancy · {area:2255} Everlook · {zone:1452} Winterspring · {npc:15554} Number Two
	["{quest:8606} sends you, disguised with {npc:11811}'s turban, to a drop-off point south of {area:2255} in {zone:1452}. Leave the bag of gold there: {npc:15554}, a level 61 elite, comes for it (group of 3 to 5)."] = "{quest:8606} görevi seni, {npc:11811}'nin sarığıyla kılık değiştirmiş halde, {zone:1452} bölgesinde {area:2255} kasabasının güneyindeki bir bırakma noktasına gönderir. Altın kesesini oraya bırak: 61. seviye bir elit olan {npc:15554} onu almaya gelir (3 ila 5 kişilik grup).",

	-- Step 18: Decoy!
	-- {npc:15554} Number Two
	["{npc:15554}, elite: group of 3 to 5"] = "{npc:15554}, elit: 3 ila 5 kişilik grup",

	-- Step 19: Dirge Quikcleave
	-- {npc:8125} Dirge Quikcleave · {area:976} Gadgetzan · {area:1121} Isle of Dread · {zone:1444} Feralas
	["{npc:8125} cooks in {area:976}. He sends you to the {area:1121} off southern {zone:1444} for a Chimaerok feast."] = "{npc:8125}, {area:976} kasabasında aşçılık yapar. Bir Chimaerok ziyafeti için seni güney {zone:1444} açığındaki {area:1121} adasına gönderir.",

	-- Step 20: The Isle of Dread
	-- {area:1121} Isle of Dread
	["The {area:1121}"] = "{area:1121}",
	-- {npc:12803} Lord Lakmaeran · {area:1121} Isle of Dread
	["{npc:12803} and the Chimaerok on the {area:1121} are elites of level 60 to 62 that respawn every ten minutes: a raid's work. The Chimaerok drop a tenderloin about half the time, Lakmaeran two to four now and then."] = "{area:1121} adasındaki {npc:12803} ve Chimaerok'lar, her on dakikada bir yeniden doğan 60-62. seviye elitlerdir: raid işi. Chimaerok'lar yaklaşık yarı yarıya bir tenderloin düşürür, Lakmaeran ise arada bir iki ila dört tane.",
	-- {item:21027} Lakmaeran's Carcass · {npc:12803} Lord Lakmaeran
	["{item:21027}, {npc:12803}: raid"] = "{item:21027}, {npc:12803}: raid",

	-- Step 21: Draconic for Dummies, Volume II
	-- {quest:8597} Draconic for Dummies
	["{quest:8597}, Volume II"] = "{quest:8597}, Volume II",
	-- {quest:8620} The Only Prescription · {quest:8597} Draconic for Dummies · {npc:15552} Doctor Weavil · {area:2079} Alcaz Island · {zone:1419} Blasted Lands · {area:2255} Everlook · {zone:1458} Undercity
	-- plural, as words: Felguard Elites = {npc:8717} Felguard Elite · Doomguard Commanders = {npc:12396} Doomguard Commander
	-- was: ["{quest:8620} needs the eight chapters of {quest:8597}, Volume II: from {npc:15552} in his house on {area:2079} (a level 63 elite with guards, raid), the Felguard Elites, Doomguard Commanders and Dreadlords of the {zone:1419}, the Hederine south of {area:2255}, and a book in the {zone:1458}. {npc:11811} hands out the binding when you accept."] = "{quest:8620} braucht die acht Kapitel von {quest:8597}, Band II: von {npc:15552} in seinem Haus auf {area:2079} (eine Elite der Stufe 63 mit Wachen, Schlachtzug), den Eliteteufelswachen, Kommandanten der Verdammniswache und Schreckenslords der {zone:1419}, der Hederine südlich von {area:2255} und einem Buch in der {zone:1458}. {npc:11811} gibt dir beim Annehmen den Einband."
	["{quest:8620} needs the eight chapters of {quest:8597}, Volume II. They come from {npc:15552} in his house on {area:2079} (a level 63 elite with guards, raid content), the Felguard Elites, Doomguard Commanders and Dreadlords of the {zone:1419}, the Hederine south of {area:2255}, and a book in the {zone:1458}."] = "{quest:8620} görevi {quest:8597}, Volume II kitabının sekiz bölümünü ister. Bunlar şuralardan çıkar: {area:2079} adasındaki evinde {npc:15552} (muhafızlı 63. seviye bir elit, raid içeriği), {zone:1419} bölgesindeki Felguard Elite, Doomguard Commander ve Dreadlord'lar, {area:2255} kasabasının güneyindeki Hederine'ler ve {zone:1458} içindeki bir kitap.",
	-- {quest:8597} Draconic for Dummies
	["{quest:8597}: Volume II"] = "{quest:8597}: Volume II",

	-- Step 22: Dirge Quikcleave's Chops
	-- {npc:8125} Dirge Quikcleave
	["{npc:8125}'s Chops"] = "{npc:8125}'in pirzolaları",
	-- {npc:8125} Dirge Quikcleave · {item:9061} Goblin Rocket Fuel · {item:8150} Deeprock Salt · {npc:11811} Narain Soothfancy · {item:18562} Elementium Ore · {item:21136} Arcanite Buoy · {object:180669} Swirling Maelstrom · {zone:1447} Azshara · {area:1227} Bay of Storms · {npc:15571} Maws · {item:21137} Blue Scepter Shard
	-- plural, as words: Arcanite Bars = {item:12360} Arcanite Bar · Azerothian Diamonds = {item:12800} Azerothian Diamond · Blue Sapphires = {item:12361} Blue Sapphire
	["{npc:8125} wants 20 {item:9061} and 20 {item:8150} with the meat. {npc:11811} then wants 20 Arcanite Bars, 10 {item:18562}, 10 Azerothian Diamonds and 10 Blue Sapphires, and gives you an {item:21136}: placed at the {object:180669} in {zone:1447}'s {area:1227}, it calls up {npc:15571}, a level 63 boss for a raid. {npc:15571} drops the {item:21137} for one raider on the quest each kill."] = "{npc:8125} etle birlikte 20 {item:9061} ve 20 {item:8150} ister. Ardından {npc:11811} 20 Arcanite Bar, 10 {item:18562}, 10 Azerothian Diamond ve 10 Blue Sapphire ister ve sana bir {item:21136} verir: {zone:1447} bölgesindeki {area:1227} koyunda {object:180669} noktasına yerleştirilince, raid gerektiren 63. seviye bir boss olan {npc:15571} ortaya çıkar. {npc:15571} her öldürülüşünde görevdeki bir raid üyesi için {item:21137} düşürür.",
	-- {item:12360} Arcanite Bar
	["{item:12360}: Alchemists, or the auction house"] = "{item:12360}: Alchemy yapanlar ya da Auction House",
	-- {item:18562} Elementium Ore · {area:2677} Blackwing Lair
	["{item:18562}: {area:2677}, or the auction house"] = "{item:18562}: {area:2677} ya da Auction House",

	-- Step 23: Maws
	-- {item:21137} Blue Scepter Shard · {npc:15571} Maws
	["{item:21137}, {npc:15571}: raid"] = "{item:21137}, {npc:15571}: raid",

	-- Step 24: The green shard: Eranikus
	["The green shard: Eranikus"] = "Yeşil parça: Eranikus",
	-- {npc:15362} Malfurion Stormrage · {npc:5709} Shade of Eranikus · {area:1477} Temple of Atal'Hakkar · {npc:15624} Forest Wisp · {zone:1457} Darnassus · {npc:11832} Keeper Remulos · {zone:1450} Moonglade
	["{npc:15362} appears beside the {npc:5709} at the bottom of the {area:1477} (a five-player dungeon). He sends you to a {npc:15624} outside {zone:1457} (Horde players walk past the city's guards), then to {npc:11832} in {zone:1450}."] = "{npc:15362}, {area:1477} zindanının (beş kişilik bir zindan) dibinde {npc:5709}'un yanında belirir. Seni {zone:1457} dışındaki bir {npc:15624}'e (Horde oyuncuları şehrin muhafızlarının yanından yürüyerek geçer), ardından {zone:1450} bölgesindeki {npc:11832}'a gönderir.",
	-- {npc:15362} Malfurion Stormrage · {area:1477} Temple of Atal'Hakkar
	["{npc:15362}, inside the {area:1477}"] = "{npc:15362}, {area:1477} içinde",

	-- Step 25: The Forest Wisp
	-- {npc:15624} Forest Wisp
	["The {npc:15624}"] = "{npc:15624}",
	-- {npc:15624} Forest Wisp
	["{npc:15624}: 25 (and 25 Cenarion Circle)"] = "{npc:15624}: 25 (ve 25 Cenarion Circle)",

	-- Step 26: Keeper Remulos
	-- {quest:8735} The Nightmare's Corruption · {npc:235289} Dragons of Nightmare · {zone:1440} Ashenvale · {zone:1444} Feralas · {zone:1425} Hinterlands · {npc:15625} Twilight Corrupter · {zone:1431} Duskwood
	["{quest:8735} wants a fragment from each of the four {npc:235289} portals: elite dragonkin at the {zone:1440}, {zone:1444} and {zone:1425} portals (5% each) and the {npc:15625} in {zone:1431}. Raid content."] = "{quest:8735} görevi dört {npc:235289} portalının her birinden bir parça ister: {zone:1440}, {zone:1444} ve {zone:1425} portallarındaki elit dragonkin'ler (her biri %5) ve {zone:1431} bölgesindeki {npc:15625}. Raid içeriği.",
	["10 (and 100 Cenarion Circle)"] = "10 (ve 100 Cenarion Circle)",

	-- Step 27: The Ashenvale portal
	-- {zone:1440} Ashenvale
	["The {zone:1440} portal"] = "{zone:1440} portalı",
	["The four dream portals sit in groves guarded by elite dragonkin of level 60 to 62 that respawn every 30 minutes; each drops the portal's fragment one time in twenty. Raid content."] = "Dört rüya portalı, her 30 dakikada bir yeniden doğan 60-62. seviye elit dragonkin'lerin koruduğu korulardadır; her biri yirmide bir ihtimalle portalın parçasını düşürür. Raid içeriği.",

	-- Step 28: The Duskwood portal
	-- {zone:1431} Duskwood
	["The {zone:1431} portal"] = "{zone:1431} portalı",
	-- {npc:15625} Twilight Corrupter
	["The {npc:15625} (level 63 boss) always drops its fragment."] = "{npc:15625} (63. seviye boss) parçasını her zaman düşürür.",

	-- Step 29: The Feralas portal
	-- {zone:1444} Feralas
	["The {zone:1444} portal"] = "{zone:1444} portalı",

	-- Step 30: Hinterlands portal
	-- {zone:1425} Hinterlands
	["{zone:1425} portal"] = "{zone:1425} portalı",

	-- Step 31: The Nightmare Manifests
	-- {npc:11832} Keeper Remulos · {area:2361} Nighthaven
	["A raid event: follow {npc:11832} toward {area:2361} and keep him alive against Eranikus and his nightmare adds until Tyrande arrives and redeems Eranikus. Do not kill Eranikus."] = "Bir raid olayı: {npc:11832}'u takip ederek {area:2361} kasabasına doğru git ve Tyrande gelip Eranikus'u kurtarana kadar onu Eranikus'a ve kâbus yaratıklarına (add) karşı hayatta tut. Eranikus'u öldürme.",
	["100 (and 100 Cenarion Circle)"] = "100 (ve 100 Cenarion Circle)",
	["The Redemption of Eranikus: raid"] = "The Redemption of Eranikus: raid",
	["200 (and 200 Cenarion Circle)"] = "200 (ve 200 Cenarion Circle)",

	-- Step 32: The Scepter of the Shifting Sands
	-- {npc:15192} Anachronos · {object:180717} Scarab Gong · {area:3428} Ahn'Qiraj
	["With the three shards, {npc:15192} makes the Scepter of the Shifting Sands. In Classic its first holder rings the {object:180717} once for the whole realm, opening the gates of {area:3428}, and those who finish within ten hours earn the black qiraji crystal mount; whether Forever's realms get that event is not known."] = "Üç parçayla {npc:15192}, Scepter of the Shifting Sands'i yapar. Classic'te onun ilk sahibi tüm realm için {object:180717}'u bir kez çalar ve {area:3428} kapılarını açardı; on saat içinde bitirenler siyah qiraji kristal bineğini kazanırdı; Forever realm'lerinin bu olayı yaşayıp yaşamayacağı bilinmiyor.",

	-- Step 33: Scarab Gong
	-- {object:180717} Scarab Gong · {area:3428} Ahn'Qiraj · {npc:15693} Jonathan the Revelator · {quest:8745} Treasure of the Timeless One
	["{object:180717} hangs before the gates of {area:3428}. {npc:15693} appears beside it once the gong has been rung, with {quest:8745}: a weapon and 200 reputation."] = "{object:180717}, {area:3428} kapılarının önünde asılıdır. Gong çalındıktan sonra yanında {npc:15693} belirir ve {quest:8745} görevini verir: bir silah ve 200 itibar.",

	-- Step 34: Neutral to Friendly in the Temple
	["Neutral to Friendly in the Temple"] = "Tapınakta Neutral ile Friendly arası",
	-- {area:16076} Temple of Ahn'Qiraj · {area:2737} Scarab Wall · {item:21230} Ancient Qiraji Artifact · {npc:15502} Andorgos · {item:21229} Qiraji Lord's Insignia · {npc:15503} Kandrostrasz · {area:3454} Ruins of Ahn'Qiraj
	["Neutral to Friendly is 3,000 reputation. Every trash mob of the {area:16076} (a 40-player raid behind the {area:2737}) gives 100, and the Twin Emperors 210 each, until 2,999 of 3,000 Neutral, one point short of Friendly; there they stop. Then hand in one saved {item:21230} (1,000, to {npc:15502}) or {item:21229} (500, to {npc:15503}) to tip you over. The shoulder and boot exchanges of the Temple's tier set need no standing: the token, two idols and ten scarabs to {npc:15502} (shoulders) or {npc:15503} (boots) pay 200 each. The {area:3454} (20 players) give a little from bosses: Kurinnaxx, Moam, Buru and Ayamiss 50 each, Rajaxx 34, Ossirian 100, to Exalted."] = "Neutral ile Friendly arası 3.000 itibardır. {area:16076} ({area:2737} arkasında 40 kişilik bir raid) içindeki her trash yaratığı 100, Twin Emperors ise her biri 210 verir; bu, Neutral seviyesinde 3.000'in 2.999'una, yani Friendly'ye bir puan kalana kadar sürer; orada durur. Sonra seni öteye geçirmek için sakladığın bir {item:21230} ({npc:15502} adlı NPC'ye, 1.000) ya da {item:21229} ({npc:15503} adlı NPC'ye, 500) teslim et. Tapınağın tier setindeki omuzluk ve bot takasları itibar seviyesi istemez: jeton, iki idol ve on scarab'ı {npc:15502} (omuzluk) ya da {npc:15503} (bot) adlı NPC'ye vermek her biri 200 itibar kazandırır. {area:3454} (20 oyuncu) boss'lardan biraz verir: Kurinnaxx, Moam, Buru ve Ayamiss her biri 50, Rajaxx 34, Ossirian 100, Exalted olana kadar.",
	-- {item:21229} Qiraji Lord's Insignia
	["{item:21229}, Temple bosses"] = "{item:21229}, Temple boss'ları",
	-- {npc:15503} Kandrostrasz
	["{npc:15503}: 500, handed in from his window"] = "{npc:15503}: 500, onun penceresinden teslim edilir",

	-- Step 35: The ring at Friendly
	["The ring at Friendly"] = "Friendly seviyesinde yüzük",
	-- {npc:15192} Anachronos
	["At Friendly, {npc:15192} upgrades the ring of the path you chose: The Path of the Protector, Conqueror or Invoker. Bring the ring you wear; 100 reputation."] = "Friendly olunca {npc:15192}, seçtiğin yolun yüzüğünü yükseltir: The Path of the Protector, Conqueror ya da Invoker. Taktığın yüzüğü getir; 100 itibar.",
	-- {npc:15192} Anachronos
	["{npc:15192}: the Friendly ring quest of your path"] = "{npc:15192}: yolunun Friendly yüzük görevi",

	-- Step 36: Friendly to Honored: the turn-ins
	["Friendly to Honored: the turn-ins"] = "Friendly ile Honored arası: teslimler",
	-- {item:21230} Ancient Qiraji Artifact · {quest:8784} Secrets of the Qiraji · {npc:15502} Andorgos · {item:21229} Qiraji Lord's Insignia · {npc:15503} Kandrostrasz · {quest:8595} Mortal Champions · {npc:15727} C'Thun
	["Now hand in what you saved. Each {item:21230} (any Temple trash, 1% to 9%) starts {quest:8784}: 1,000 reputation from {npc:15502}, one of the three bronze dragons inside the Temple. Each {item:21229} (nearly every Temple boss) goes to {npc:15503} for {quest:8595}: 500 here and 100 Cenarion Circle. {npc:15727} gives 2,500, to Exalted. Friendly to Honored is 6,000: six artifacts or twelve insignias. Friendly also opens the helm and leg exchanges of the Temple's tier set (200 reputation each) at {npc:15502} and {npc:15503}."] = "Şimdi sakladıklarını teslim et. Her {item:21230} (herhangi bir Temple trash yaratığından, %1 ila %9) {quest:8784} görevini başlatır: tapınağın içindeki üç bronz ejderhadan biri olan {npc:15502} adlı NPC'den 1.000 itibar. Her {item:21229} (neredeyse her Temple boss'undan) {quest:8595} için {npc:15503} adlı NPC'ye gider: burada 500 ve 100 Cenarion Circle itibarı. {npc:15727} Exalted olana kadar 2.500 verir. Friendly ile Honored arası 6.000'dir: altı artifact ya da on iki insignia. Friendly ayrıca {npc:15502} ve {npc:15503} adlı NPC'lerde tapınağın tier setindeki miğfer ve bacak takaslarını açar (her biri 200 itibar).",
	-- {item:21230} Ancient Qiraji Artifact · {npc:15502} Andorgos
	["{item:21230}: right-click it, then {npc:15502}"] = "{item:21230}: sağ tıkla, sonra {npc:15502}",
	-- {quest:8595} Mortal Champions
	["{quest:8595}: 1 insignia, 500"] = "{quest:8595}: 1 insignia, 500",

	-- Step 37: The ring at Honored
	["The ring at Honored"] = "Honored seviyesinde yüzük",
	-- {npc:15192} Anachronos
	["At Honored, {npc:15192} upgrades the ring of the path you chose: The Path of the Protector, Conqueror or Invoker. Bring the ring you wear; 100 reputation."] = "Honored olunca {npc:15192}, seçtiğin yolun yüzüğünü yükseltir: The Path of the Protector, Conqueror ya da Invoker. Taktığın yüzüğü getir; 100 itibar.",
	-- {npc:15192} Anachronos
	["{npc:15192}: the Honored ring quest of your path"] = "{npc:15192}: yolunun Honored yüzük görevi",

	-- Step 38: Honored to Revered
	["Honored to Revered"] = "Honored ile Revered arası",
	-- {npc:15727} C'Thun · {quest:8595} Mortal Champions · {quest:8789} Imperial Qiraji Armaments · {npc:15380} Arygos · {npc:15378} Merithra of the Dream · {item:18562} Elementium Ore
	["Honored to Revered is 12,000: twelve artifacts, 24 insignias, or a mix with {npc:15727} (2,500). After the first, each insignia is the repeatable {quest:8595}. Every Temple boss sometimes drops an {quest:8789} or Regalia (about one time in twenty): {npc:15380} and {npc:15378}, inside the Temple once {npc:15727} is dead, take it with 3 {item:18562} for 200 and a weapon. Honored opens the chest exchange of the tier set (200)."] = "Honored ile Revered arası 12.000'dir: on iki artifact, 24 insignia ya da {npc:15727} (2.500) ile bir karışım. İlkinden sonra her insignia, tekrarlanabilir {quest:8595} görevidir. Her Temple boss'u bazen bir {quest:8789} ya da Regalia düşürür (yaklaşık yirmide bir): {npc:15727} öldükten sonra tapınağın içinde beliren {npc:15380} ve {npc:15378}, bunu 3 {item:18562} ile birlikte alır ve karşılığında 200 itibar ve bir silah verir. Honored, tier setinin göğüslük takasını açar (200).",
	-- {item:18562} Elementium Ore · {area:2677} Blackwing Lair
	["{item:18562}, {area:2677} or the auction house"] = "{item:18562}, {area:2677} ya da Auction House",
	-- {npc:15380} Arygos · {item:18562} Elementium Ore
	["{npc:15380}: Armaments and 3 {item:18562}, 200"] = "{npc:15380}: Armaments ve 3 {item:18562}, 200",
	-- {npc:15378} Merithra of the Dream · {item:18562} Elementium Ore
	["{npc:15378}: Regalia and 3 {item:18562}, 200"] = "{npc:15378}: Regalia ve 3 {item:18562}, 200",

	-- Step 39: The ring at Revered
	["The ring at Revered"] = "Revered seviyesinde yüzük",
	-- {npc:15192} Anachronos
	["At Revered, {npc:15192} upgrades the ring of the path you chose: The Path of the Protector, Conqueror or Invoker. Bring the ring you wear; 100 reputation."] = "Revered olunca {npc:15192}, seçtiğin yolun yüzüğünü yükseltir: The Path of the Protector, Conqueror ya da Invoker. Taktığın yüzüğü getir; 100 itibar.",
	-- {npc:15192} Anachronos
	["{npc:15192}: the Revered ring quest of your path"] = "{npc:15192}: yolunun Revered yüzük görevi",

	-- Step 40: Revered to Exalted
	["Revered to Exalted"] = "Revered ile Exalted arası",
	-- {npc:15727} C'Thun · {quest:8801} C'Thun's Legacy · {npc:15379} Caelestrasz
	["Revered to Exalted is 21,000: 21 artifacts or 42 insignias, with {npc:15727}'s 2,500 a week. {npc:15727}'s eye starts {quest:8801} for {npc:15379} (200, and 200 Cenarion Circle). At Exalted Anachronos gives the last ring: The Protector of Kalimdor, The Qiraji Conqueror or The Grand Invoker."] = "Revered ile Exalted arası 21.000'dir: {npc:15727}'un haftalık 2.500 itibarıyla birlikte 21 artifact ya da 42 insignia. {npc:15727}'un gözü, {npc:15379} için {quest:8801} görevini başlatır (200 ve 200 Cenarion Circle). Exalted olunca Anachronos son yüzüğü verir: The Protector of Kalimdor, The Qiraji Conqueror ya da The Grand Invoker.",

	-- Step 41: The Exalted ring
	["The Exalted ring"] = "Exalted yüzüğü",
	-- {npc:15192} Anachronos
	["At Exalted, {npc:15192} gives the last ring of your path: The Protector of Kalimdor, The Qiraji Conqueror or The Grand Invoker. Bring the Revered ring; 100 reputation."] = "Exalted olunca {npc:15192} yolunun son yüzüğünü verir: The Protector of Kalimdor, The Qiraji Conqueror ya da The Grand Invoker. Revered yüzüğünü getir; 100 itibar.",
	-- {npc:15192} Anachronos
	["{npc:15192}: the Exalted ring quest of your path"] = "{npc:15192}: yolunun Exalted yüzük görevi",
}
