-- Turkish (trTR): the guide forever/reputation/darnassus (forever/reputation/darnassus.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Darnassus Reputation"] = "Darnassus itibarı",
	-- {item:11040} Morrowgrain · {zone:1438} Teldrassil · {zone:1439} Darkshore
	["Cloth, {item:11040} and the {zone:1438} and {zone:1439} hubs: the quests pay most while you level."] = "Kumaş, {item:11040} ve {zone:1438} ile {zone:1439} görev merkezleri: görevler seviye atlarken en çok kazandırır.",
	-- {faction:69} Darnassus
	["Exalted with {faction:69}: in Classic, other races may buy the nightsabers"] = "{faction:69} ile Exalted: Classic'te diğer ırklar nightsaber'ları satın alabilir",
	-- {quest:3803} Morrowgrain to Darnassus · {item:11040} Morrowgrain
	["{quest:3803}: 50 reputation for every 10 {item:11040}, as often as you like"] = "{quest:3803}: her 10 {item:11040} için 50 itibar, istediğin kadar",
	-- {faction:69} Darnassus · {zone:1438} Teldrassil · {zone:1439} Darkshore
	["About 3,700 {faction:69} reputation from low-level quests in {zone:1438} and {zone:1439}"] = "{zone:1438} ve {zone:1439}'daki düşük seviyeli görevlerden yaklaşık 3.700 {faction:69} itibarı",

	-- Step 1: Raedon Duskstriker, the cloth quartermaster
	-- {npc:14725} Raedon Duskstriker
	["{npc:14725}, the cloth quartermaster"] = "{npc:14725}, kumaş levazımcısı",
	-- {npc:14725} Raedon Duskstriker · {faction:69} Darnassus · {area:1659} Craftsmen's Terrace · {item:14047} Runecloth · {quest:7801} Additional Runecloth · {area:1662} Tradesmen's Terrace · {zone:1438} Teldrassil · {zone:1439} Darkshore · {zone:1440} Ashenvale · {quest:4183} The True Masters · {zone:1428} Burning Steppes · {item:11040} Morrowgrain · {area:188} Shadowglen · {area:186} Dolanaar · {area:442} Auberdine · {zone:1453} Stormwind · {zone:1455} Ironforge
	["{npc:14725} takes cloth for {faction:69}; he stands in the {area:1659}, in the north-east of {faction:69}, by the tailors. Each first donation of 60 Wool, Silk, Mageweave and {item:14047} pays 150 reputation once; after the {item:14047} one, {quest:7801} pays 50 for every 20 {item:14047}, as often as you like. The Auction House in the {area:1662} is the quickest source of cloth. In Classic, quests pay full reputation while they are at most 5 levels below you, so do {zone:1438} (levels 1-12), {zone:1439} (11-20) and {zone:1440} (18-30) while you level through them. After the donations come {quest:4183} in the {zone:1428} and {item:11040}, a second repeatable turn-in; then the optional hubs, best rate first: {area:188} (about 35 a minute at full value), {area:186} (28), {area:442} (23). Every {faction:69} gain also gives a quarter as much to {zone:1453}, {zone:1455} and the Gnomeregan Exiles, except quests in the level 1-10 start areas. Legacy Diplomat adds up to 10% to every gain."] = "{npc:14725}, {faction:69} için kumaş kabul eder; {faction:69}'un kuzeydoğusundaki {area:1659}'te, terzilerin yanında duruyor. 60 Wool, Silk, Mageweave ve {item:14047} ile yapılan her ilk bağış bir kez 150 itibar verir; {item:14047} bağışından sonra {quest:7801} her 20 {item:14047} için 50 itibar verir, istediğin kadar. Kumaş için en hızlı kaynak {area:1662}'teki Auction House. Classic'te görevler senden en fazla 5 seviye düşük olduğu sürece tam itibar verir, bu yüzden {zone:1438} (1-12. seviyeler), {zone:1439} (11-20) ve {zone:1440} (18-30) bölgelerinden geçerken görevlerini yap. Bağışlardan sonra {zone:1428}'teki {quest:4183} ve ikinci tekrarlanabilir teslim olan {item:11040} gelir; ardından en iyi orandan başlayarak isteğe bağlı merkezler: {area:188} (tam değerde dakikada yaklaşık 35), {area:186} (28), {area:442} (23). Her {faction:69} kazancı, 1-10. seviye başlangıç bölgelerindeki görevler hariç, {zone:1453}, {zone:1455} ve Gnomeregan Exiles'a da dörtte biri kadar itibar verir. Legacy Diplomat her kazanca %10'a kadar ekler.",
	-- {item:2592} Wool Cloth · {zone:1439} Darkshore · {zone:1440} Ashenvale
	["{item:2592}: furbolgs, satyrs and naga in {zone:1439} and {zone:1440}"] = "{item:2592}: {zone:1439} ve {zone:1440}'deki furbolg, satyr ve naga'lar",

	-- Step 2: Shadowglen
	-- {zone:1438} Teldrassil · {area:256} Aldrassil
	["Optional: the Night Elf start glade in north-east {zone:1438}, about 1,050 reputation in 30 minutes at 60. The givers stand around {area:256}, the great tree. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {zone:1438}'in kuzeydoğusundaki Night Elf başlangıç vadisi, 60. seviyede 30 dakikada yaklaşık 1.050 itibar. Görev verenler büyük ağaç {area:256}'in çevresinde durur. Forever bu eski görevlerin itibarını her seviyede tam verir. Bu merkezi atlamak için bu adımı atla.",

	-- Step 3: Shadowglen: the glade and the spider den
	-- {area:188} Shadowglen
	["{area:188}: the glade and the spider den"] = "{area:188}: vadi ve örümcek ini",
	-- {area:256} Aldrassil · {item:3297} Fel Moss · {npc:8584} Iverron
	["The nightsabers and boars roam the glade; the grells around {area:256} drop the {item:3297}; the totems stand in the furbolg camp north-west of the tree; the Webwood spiders live in the cave north of the glade. {npc:8584} waits outside that cave."] = "Nightsaber'lar ve yaban domuzları vadide dolaşır; {area:256} çevresindeki grell'ler {item:3297} düşürür; totemler ağacın kuzeybatısındaki furbolg kampında durur; Webwood örümcekleri vadinin kuzeyindeki mağarada yaşar. {npc:8584} o mağaranın dışında bekliyor.",

	-- Step 4: Shadowglen: first hand-in
	-- {area:188} Shadowglen
	["{area:188}: first hand-in"] = "{area:188}: ilk teslim",

	-- Step 5: Shadowglen: the egg and the antidote
	-- {area:188} Shadowglen
	["{area:188}: the egg and the antidote"] = "{area:188}: yumurta ve panzehir",
	-- {quest:917} Webwood Egg · {item:10640} Webwood Ichor
	-- plural, as words: Webwood Lurkers = {npc:1998} Webwood Lurker
	["The {quest:917} lies at the back of the spider cave; the mushrooms grow by the trees, the lilies by the pools, and the {item:10640} drops from the Webwood Lurkers."] = "{quest:917} örümcek mağarasının arka tarafında duruyor; mantarlar ağaçların, zambaklar havuzların yanında yetişir, {item:10640} ise Webwood Lurker'lardan düşer.",

	-- Step 6: Shadowglen: last hand-in
	-- {area:188} Shadowglen
	["{area:188}: last hand-in"] = "{area:188}: son teslim",
	-- {npc:8584} Iverron
	["{npc:8584}, outside the spider cave"] = "{npc:8584}, örümcek mağarasının dışında",

	-- Step 7: Dolanaar
	-- {faction:69} Darnassus · {npc:2151} Moon Priestess Amara
	["Optional: the village on the road to {faction:69}, about 1,250 reputation in 45 minutes at 60. Forever pays these old quests in full at any level. Skip this step to skip the hub.\n{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her."] = "İsteğe bağlı: {faction:69} yolundaki köy, 60. seviyede 45 dakikada yaklaşık 1.250 itibar. Forever bu eski görevlerin itibarını her seviyede tam verir. Bu merkezi atlamak için bu adımı atla.\n{npc:2151} köyün batısındaki yolda devriye gezer: okun gösterdiği yerde değilse onunla karşılaşana kadar yolu takip et.",

	-- Step 8: Dolanaar: Denalan and the lake
	-- {area:186} Dolanaar · {npc:2080} Denalan
	["{area:186}: {npc:2080} and the lake"] = "{area:186}: {npc:2080} ve göl",
	-- {npc:2080} Denalan · {area:259} Lake Al'Ameth · {npc:2107} Gaerolas Talvethren · {area:260} Starbreeze Village · {area:186} Dolanaar
	["{npc:2080} tends his garden on the south-east shore of {area:259}; {npc:2107} stands upstairs in a house in {area:260}, east of {area:186}: go up inside, the arrow cannot tell the floors apart."] = "{npc:2080}, {area:259}'in güneydoğu kıyısındaki bahçesiyle ilgileniyor; {npc:2107}, {area:186}'ın doğusundaki {area:260}'de bir evin üst katında duruyor: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 9: Dolanaar: the woods around the village
	-- {area:186} Dolanaar
	["{area:186}: the woods around the village"] = "{area:186}: köyün çevresindeki ormanlar",
	-- {faction:69} Darnassus · {npc:2038} Lord Melenas · {area:258} Fel Rock · {npc:2107} Gaerolas Talvethren
	-- plural, as words: Gnarlpine Ambushers = {npc:2152} Gnarlpine Ambusher
	["The timberlings by the lake drop seeds and sprouts; the Gnarlpine Ambushers lurk on the road west to {faction:69}; {npc:2038} waits deep in {area:258}, north-west of the village; the dreamcatcher lies in the furbolg camp east of the village, by {npc:2107}; the Nightsabers west of the village carry the pelts."] = "Gölün yanındaki timberling'ler tohum ve filiz düşürür; Gnarlpine Ambusher'lar batıya, {faction:69}'a giden yolda pusuda bekler; {npc:2038}, köyün kuzeybatısındaki {area:258}'un derinliklerinde bekliyor; düş kapanı köyün doğusundaki furbolg kampında, {npc:2107}'in yanında duruyor; köyün batısındaki Nightsaber'lar postları taşır.",

	-- Step 10: Dolanaar: first hand-in
	-- {area:186} Dolanaar
	["{area:186}: first hand-in"] = "{area:186}: ilk teslim",
	-- {npc:2151} Moon Priestess Amara
	["{npc:2151} patrols the road west of the village: if she isn't at the arrow, follow the road until you meet her."] = "{npc:2151}, köyün batısındaki yolda devriye gezer: okun gösterdiği yerde değilse onu bulana kadar yolu takip et.",

	-- Step 11: Dolanaar: the Ban'ethil Barrow Den's entrance
	-- {area:186} Dolanaar · {area:262} Ban'ethil Barrow Den
	["{area:186}: the {area:262}'s entrance"] = "{area:186}: {area:262}'in girişi",

	-- Step 12: Dolanaar: the relics and Ferocitas
	-- {area:186} Dolanaar
	["{area:186}: the relics and Ferocitas"] = "{area:186}: kalıntılar ve Ferocitas",
	-- {area:262} Ban'ethil Barrow Den · {area:186} Dolanaar
	-- plural, as words: Gnarlpine Mystics = {npc:7235} Gnarlpine Mystic
	["The four relics of Wakening lie in the {area:262}, south-west of {area:186}; Ferocitas and the Gnarlpine Mystics camp east of the village."] = "Dört Wakening kalıntısı {area:186}'ın güneybatısındaki {area:262}'de duruyor; Ferocitas ve Gnarlpine Mystic'ler köyün doğusunda kamp kurmuş.",
	-- {item:8050} Tallonkai's Jewel · {quest:2459} Ferocitas the Dream Eater
	["{item:8050}, from {quest:2459}"] = "{item:8050}, {quest:2459}'dan",

	-- Step 13: Dolanaar: Ursal the Mauler
	-- {quest:486} Ursal the Mauler · {area:478} Pools of Arlithrien · {zone:1438} Teldrassil
	["{quest:486}, a big bear, roams the {area:478} in south-west {zone:1438}."] = "Büyük bir ayı olan {quest:486}, {zone:1438}'in güneybatısındaki {area:478}'de dolaşır.",

	-- Step 14: Auberdine
	-- {area:442} Auberdine · {zone:1439} Darkshore · {area:702} Rut'theran Village
	["Optional: {area:442} in {zone:1439}, a boat trip from {area:702}, about 1,400 reputation in an hour at 60. The givers stand along the town's street and pier. Forever pays these old quests in full at any level. Skip this step to skip the hub."] = "İsteğe bağlı: {zone:1439} bölgesindeki {area:442} kasabası, {area:702}'den bir gemi yolculuğu uzaklıkta; 60. seviyede bir saatte yaklaşık 1.400 itibar. Görev verenler kasabanın caddesi ve iskelesi boyunca durur. Forever bu eski görevlerin itibarını her seviyede tam verir. Bu merkezi atlamak için bu adımı atla.",

	-- Step 15: Auberdine: the coast and the woods
	-- {area:442} Auberdine
	["{area:442}: the coast and the woods"] = "{area:442}: kıyı ve ormanlar",
	-- {area:445} Cliffspring Falls
	-- plural, as words: Rabid Thistle Bears = {npc:2164} Rabid Thistle Bear
	["The furbolg camp and the Rabid Thistle Bears are in the woods south of town, and the bones lie on the beach south of town. The relics come from the Highborne ghosts of the Ruins of Ameth'Aran to the south-east, where Anaya's ghost also walks, and the mushrooms grow in the {area:445} cave to the north-east."] = "Furbolg kampı ve Rabid Thistle Bear'lar kasabanın güneyindeki ormanda, kemikler de kasabanın güneyindeki sahilde. Kalıntılar güneydoğudaki Ruins of Ameth'Aran'ın Highborne hayaletlerinden çıkar (Anaya'nın hayaleti de orada dolaşır), mantarlar ise kuzeydoğudaki {area:445} mağarasında yetişir.",
	["the corrupt furbolg camp south of town"] = "kasabanın güneyindeki bozulmuş furbolg kampı",
	-- {npc:2164} Rabid Thistle Bear · {item:7586} Tharnariun's Hope · {npc:3701} Tharnariun Treetender
	-- was: ["{npc:2164}: use {quest:2139} on it and lead it back to {npc:3701}"] = "{npc:2164}: benutze {quest:2139} an ihm und führe ihn zurück zu {npc:3701}"
	["{npc:2164}: use {item:7586} on it and lead it back to {npc:3701}"] = "{npc:2164}: üzerinde {item:7586} kullan ve onu {npc:3701}'a geri götür",
	-- {npc:2164} Rabid Thistle Bear
	["Capture a {npc:2164}"] = "Bir {npc:2164} yakala",
	-- {quest:954} Bashal'Aran
	["the blue aura in the ruins of {quest:954}"] = "{quest:954} harabelerindeki mavi aura",

	-- Step 16: Auberdine: first hand-in
	-- {area:442} Auberdine
	["{area:442}: first hand-in"] = "{area:442}: ilk teslim",

	-- Step 17: Auberdine: the furbolgs, the bears and the grells
	-- {area:442} Auberdine
	["{area:442}: the furbolgs, the bears and the grells"] = "{area:442}: furbolg'lar, ayılar ve grell'ler",
	-- {quest:955} Bashal'Aran
	["The Blackwood furbolgs camp south of town; the grells of {quest:955}, east of town, drop the earrings; the sea turtle remains lie on the beach west of town."] = "Blackwood furbolg'ları kasabanın güneyinde kamp kurmuş; kasabanın doğusundaki {quest:955}'ın grell'leri küpeleri düşürür; deniz kaplumbağası kalıntıları kasabanın batısındaki kumsalda durur.",

	-- Step 18: Auberdine: second hand-in
	-- {area:442} Auberdine
	["{area:442}: second hand-in"] = "{area:442}: ikinci teslim",

	-- Step 19: Auberdine: the seal, the Den Mother and the pelts
	-- {area:442} Auberdine · {npc:6788} Den Mother
	["{area:442}: the seal, the {npc:6788} and the pelts"] = "{area:442}: mühür, {npc:6788} ve postlar",
	-- {item:5338} Ancient Moonstone Seal · {quest:956} Bashal'Aran · {npc:6788} Den Mother · {zone:1439} Darkshore
	-- plural, as words: Moonstalker Sires = {npc:2237} Moonstalker Sire
	["The {item:5338} drops from the satyrs of {quest:956}. The {npc:6788} lairs north-east of {quest:956}, and Moonstalker Sires and Matriarchs roam southern {zone:1439}."] = "{item:5338}, {quest:956}'ın satyr'larından düşer. {npc:6788}'ın ini {quest:956}'ın kuzeydoğusunda; Moonstalker Sire ve Matriarch'lar {zone:1439}'un güneyinde dolaşır.",
	["the seal at the ancient flame"] = "kadim alevdeki mühür",

	-- Step 20: A Donation of Silk
	-- {item:4306} Silk Cloth · {zone:1440} Ashenvale
	["{item:4306} drops from humanoids level 23 to 40: the satyrs and furbolgs of {zone:1440}, the Thistlefur and Foulweald camps, the Grimtotem of Stonetalon."] = "{item:4306}, 23-40. seviye insansılardan düşer: {zone:1440}'in satyr ve furbolg'ları, Thistlefur ve Foulweald kampları, Stonetalon'daki Grimtotem'ler.",

	-- Step 21: A Donation of Mageweave
	-- {item:4338} Mageweave Cloth · {zone:1444} Feralas · {zone:1446} Tanaris
	["{item:4338} drops from humanoids level 35 to 50: the Hatecrest naga and Gordunni ogres of {zone:1444}, the Dunemaul ogres of {zone:1446}."] = "{item:4338}, 35-50. seviye insansılardan düşer: {zone:1444}'ın Hatecrest naga'ları ve Gordunni ogre'ları, {zone:1446}'in Dunemaul ogre'ları.",

	-- Step 22: A Donation of Runecloth
	-- {item:14047} Runecloth · {zone:1448} Felwood · {zone:1452} Winterspring · {quest:7801} Additional Runecloth
	["{item:14047} drops from humanoids level 50 and up: the Deadwood furbolgs of {zone:1448}, the Winterfall furbolgs of {zone:1452}, the Scourge cultists of the Plaguelands. Keep any {item:14047} past the first 60 for {quest:7801}."] = "{item:14047}, 50. seviye ve üstü insansılardan düşer: {zone:1448}'un Deadwood furbolg'ları, {zone:1452}'in Winterfall furbolg'ları, Plaguelands'in Scourge tarikatçıları. İlk 60'ın üstündeki her {item:14047} eşyasını {quest:7801} için sakla.",

	-- Step 23: Morgan's Vigil: Dragonkin Menace
	-- {npc:9562} Helendis Riverhorn · {area:2418} Morgan's Vigil · {zone:1428} Burning Steppes · {quest:4183} The True Masters · {faction:69} Darnassus · {object:2117} Stormwind Keep · {zone:1453} Stormwind · {npc:7044} Black Drake · {npc:7040} Black Dragonspawn · {npc:7041} Black Wyrmkin
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["{npc:9562} at {area:2418}, in the south-east of the {zone:1428}, starts {quest:4183}: 175 {faction:69} reputation for two quests (level 54: in Classic 140 at 60), and the chain goes on to {object:2117} for 175 {zone:1453}. The Black Broodlings and the {npc:7044} live on the slopes north of the Vigil; the {npc:7040} and {npc:7041} west of it, in the middle of the zone."] = "{zone:1428} bölgesinin güneydoğusundaki {area:2418}'deki {npc:9562}, {quest:4183} görevini başlatır: iki görev için 175 {faction:69} itibarı (54. seviye: Classic'te 60. seviyede 140) ve zincir 175 {zone:1453} itibarı için {object:2117}'e kadar devam eder. Black Broodling'ler ve {npc:7044}'ler Vigil'in kuzeyindeki yamaçlarda yaşar; {npc:7040} ve {npc:7041}'ler ise batısında, bölgenin ortasında.",

	-- Step 24: Lakeshire: Magistrate Solomon
	-- {npc:344} Magistrate Solomon · {area:69} Lakeshire · {object:2117} Stormwind Keep · {zone:1453} Stormwind · {faction:69} Darnassus · {npc:7916} Erelas Ambersky · {area:702} Rut'theran Village · {zone:1452} Winterspring · {zone:1448} Felwood · {area:2479} Emerald Sanctuary · {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt · {zone:1422} Western Plaguelands · {item:12663} Glyphed Oaken Branch
	["{npc:344} waits in the town hall of {area:69}; his next quest takes you to {object:2117} (the {zone:1453} guide follows it). Other {faction:69} quests at this level, for when you pass by: {npc:7916} in {area:702} has a wildkin chain into {zone:1452} (325 in all, with Ranshalla's escort), Arei's escort in {zone:1448} pays 150 after the {area:2479}'s chain, {npc:10739} at the {area:202} in the {zone:1422} 100 for the {item:12663}, and Put Her Down in Upper Blackrock Spire 100 with a group."] = "{npc:344}, {area:69}'ın belediye binasında bekliyor; bir sonraki görevi seni {object:2117}'e götürür ({zone:1453} rehberi bunu takip eder). Bu seviyede, yolun düştüğünde yapabileceğin diğer {faction:69} görevleri: {area:702}'deki {npc:7916}'ın {zone:1452}'e uzanan bir wildkin zinciri var (Ranshalla'nın eskortuyla birlikte toplam 325), {zone:1448}'daki Arei eskortu {area:2479}'nin zincirinden sonra 150 verir, {zone:1422} bölgesindeki {area:202}'teki {npc:10739} {item:12663} için 100 verir, Upper Blackrock Spire'daki Put Her Down da grupla 100 verir.",

	-- Step 25: Morrowgrain (optional)
	-- {item:11040} Morrowgrain
	["{item:11040} (optional)"] = "{item:11040} (isteğe bağlı)",
	-- {quest:3803} Morrowgrain to Darnassus · {item:11040} Morrowgrain · {npc:6735} Innkeeper Saelienne · {npc:3516} Arch Druid Fandral Staghelm · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil · {zone:1453} Stormwind · {zone:1455} Ironforge
	["{quest:3803} takes 10 {item:11040} for 50, as often as you like, and pays in full at 60. The chain before it is level 50: 220. {npc:6735} sends you to {npc:3516} in the {area:1658}; he wants 20 {quest:3764}. (The innkeepers of {zone:1453} and {zone:1455} give the same start.)"] = "{quest:3803}, 10 {item:11040} karşılığında 50 itibar verir, istediğin kadar, ve 60. seviyede tam öder. Ondan önceki zincir 50. seviyedir ve 220 itibar verir. {npc:6735} seni {area:1658}'deki {npc:3516}'e gönderir; o da 20 {quest:3764} ister. ({zone:1453} ve {zone:1455}'un hancıları da aynı başlangıcı verir.)",

	-- Step 28: Un'Goro Crater: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {item:11040} Morrowgrain
	["Dig {quest:3764} from the dirt mounds all over the crater; most of the crater's beasts and the Gorishi silithids drop it too, about one kill in three. Take far more than 20: every pouch use takes 2, about 18 for each 10 {item:11040}."] = "Kraterin her yerindeki toprak yığınlarından {quest:3764} kaz; kraterdeki hayvanların çoğu ve Gorishi silithid'leri de yaklaşık üç öldürmede bir düşürür. 20'den çok daha fazlasını al: keseyi her kullanışın 2 tane harcar, her 10 {item:11040} için yaklaşık 18.",

	-- Step 29: Darnassus: Morrowgrain Research
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047}, beside Fandral in the {area:1658}, takes the soil."] = "Toprağı, {area:1658} içinde Fandral'ın yanında duran {npc:9047} alır.",

	-- Step 33: Darnassus: Morrowgrain Research
	-- {quest:3764} Un'Goro Soil · {item:11040} Morrowgrain
	["Each casing needs a seed packet and 2 {quest:3764}, only about one in three holds {item:11040} (1 to 5), and the pouch works once every 10 minutes."] = "Her kılıf bir tohum paketi ve 2 {quest:3764} ister; yalnızca yaklaşık üçte birinden {item:11040} çıkar (1 ila 5 tane) ve kese 10 dakikada bir kullanılabilir.",
	-- {item:11040} Morrowgrain
	["{item:11040}: grow it here and open the casings"] = "{item:11040}: burada yetiştir ve kılıfları aç",

	-- Step 34: Morrowgrain to Darnassus
	-- {item:11040} Morrowgrain · {npc:4217} Mathrengyl Bearwalker · {quest:3764} Un'Goro Soil · {item:14047} Runecloth · {npc:7879} Quintis Jonespyre · {area:1116} Feathermoon Stronghold · {zone:1444} Feralas
	["Every 10 {item:11040}: 50 reputation at {npc:4217}. Keep the pouch and buy seeds as you go. It is slow: about 9 casings, 90 minutes of pouch waits, 18 {quest:3764} and 9 seed packets for each hand-in, a little over 30 reputation an hour, so run it beside the {item:14047}. {npc:7879} at {area:1116} in {zone:1444} takes {item:11040} at the same rate, 25 for 5, after his own quest."] = "Her 10 {item:11040}: {npc:4217}'da 50 itibar. Keseyi sakla ve ilerledikçe tohum satın al. Yavaştır: her teslim için yaklaşık 9 kılıf, 90 dakika kese beklemesi, 18 {quest:3764} ve 9 tohum paketi, saatte 30'dan biraz fazla itibar; bu yüzden {item:14047} ile birlikte yürüt. {zone:1444} bölgesindeki {area:1116}'da {npc:7879} da kendi görevinden sonra {item:11040} eşyasını aynı oranda alır, 5 için 25.",

	-- Step 35: Additional Runecloth to Honored
	-- {quest:7801} Additional Runecloth
	["{quest:7801} to Honored"] = "Honored'a kadar {quest:7801}",
	-- {quest:7801} Additional Runecloth · {item:14047} Runecloth · {quest:4183} The True Masters · {item:11040} Morrowgrain · {faction:69} Darnassus · {zone:1439} Darkshore · {area:415} Astranaar · {zone:1440} Ashenvale · {zone:1444} Feralas
	["{quest:7801}: 50 reputation for 20 {item:14047}, as often as you like. After the four first donations a Human, Dwarf or Gnome stands at Friendly 700 of 6,000, so Honored is 5,300 away: 106 turn-ins, 2,120 {item:14047} (Night Elves start 900 higher: 88 turn-ins; Skyborne start at Neutral 500, so 7,900 away: 158, two fewer after Exploring the Alliance). {quest:4183} and the {item:11040} chain above take 8 turn-ins off, and every 10 {item:11040} you hand in counts as one more; each hub you did takes 20 to 28 more off. More quests pay {faction:69}, in full while they are no more than 5 levels below you: the rest of {zone:1439} (about 3,400 more), {area:415} in {zone:1440} (about 3,900) and Feathermoon in {zone:1444} (about 1,700). Every city gain also gives a quarter as much to the other three Alliance cities (not counted here). Hand in all your {item:14047} at once."] = "{quest:7801}: 20 {item:14047} için 50 itibar, istediğin kadar. Dört ilk bağıştan sonra bir Human, Dwarf ya da Gnome Friendly 700/6.000'de olur, yani Honored'a 5.300 kalır: 106 teslim, 2.120 {item:14047} (Night Elf'ler 900 yukarıdan başlar: 88 teslim; Skyborne'lar Neutral 500'den başlar, yani 7.900 uzaktadır: 158, Exploring the Alliance'tan sonra iki eksik). Yukarıdaki {quest:4183} ve {item:11040} zinciri 8 teslimi düşürür, teslim ettiğin her 10 {item:11040} de bir teslim daha sayılır; yaptığın her merkez 20-28 teslim daha düşürür. Başka görevler de {faction:69} itibarı verir, senden en fazla 5 seviye düşük oldukları sürece tam olarak: {zone:1439}'un geri kalanı (yaklaşık 3.400 daha), {zone:1440} bölgesindeki {area:415} (yaklaşık 3.900) ve {zone:1444} bölgesindeki Feathermoon (yaklaşık 1.700). Her şehir kazancı diğer üç Alliance şehrine de dörtte biri kadar verir (burada hesaba katılmadı). Tüm {item:14047} eşyalarını tek seferde teslim et.",

	-- Step 36: Additional Runecloth to Revered
	-- {quest:7801} Additional Runecloth
	["{quest:7801} to Revered"] = "Revered'a kadar {quest:7801}",
	-- {item:14047} Runecloth
	["Honored: in Classic Darnassus's vendors take 10% off for you, Lelanai's nightsabers (20g, the swift ones 200g) included; Forever has not settled it, and guide sites report 5% at Friendly rising to 20% at Exalted. Honored to Revered is 12,000 reputation: 240 turn-ins, 4,800 {item:14047}."] = "Honored: Classic'te Darnassus satıcıları sana %10 indirim yapar, Lelanai'nin nightsaber'ları (20 altın, hızlı olanlar 200 altın) da dahil; Forever'da bu henüz netleşmedi, rehber siteleri Friendly'de %5'ten başlayıp Exalted'da %20'ye çıkan bir indirim bildiriyor. Honored'dan Revered'a 12.000 itibar: 240 teslim, 4.800 {item:14047}.",

	-- Step 37: Additional Runecloth to Exalted
	-- {quest:7801} Additional Runecloth
	["{quest:7801} to Exalted"] = "Exalted'a kadar {quest:7801}",
	-- {item:14047} Runecloth · {area:1658} Cenarion Enclave · {faction:69} Darnassus
	["Revered to Exalted is 21,000 reputation: 420 turn-ins, 8,400 {item:14047}. At Exalted, Lelanai at the {area:1658} in {faction:69} sells her nightsabers to other races in Classic; the Saber and Swift Saber guides cover them."] = "Revered'dan Exalted'a 21.000 itibar: 420 teslim, 8.400 {item:14047}. Exalted'da, Classic'te {faction:69}'taki {area:1658}'de bulunan Lelanai nightsaber'larını diğer ırklara da satar; Saber ve Hızlı saber rehberleri bunları anlatır.",
}
