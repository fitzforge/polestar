-- Turkish (trTR): the guide forever/reputation/argent-dawn (forever/reputation/argent-dawn.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Argent Dawn Reputation"] = "Argent Dawn itibarı",
	-- {area:2057} Scholomance · {area:2279} Stratholme
	["Scourgestones, {area:2057} and {area:2279}: the shoulder resistance enchants and a dozen recipes."] = "Scourgestone'lar, {area:2057} ve {area:2279}: omuz direnç büyüleri (enchant) ve bir düzine tarif.",
	["Recipes for Tailors, Leatherworkers, Blacksmiths, Enchanters and Alchemists from Honored and Revered"] = "Honored ve Revered seviyelerinde Tailoring, Leatherworking, Blacksmithing, Enchanting ve Alchemy tarifleri",

	-- Step 1: Argent Dawn Commission (Alliance)
	-- {quest:5401} Argent Dawn Commission
	["{quest:5401} (Alliance)"] = "{quest:5401} (Alliance)",
	-- {npc:10840} Argent Officer Pureheart · {area:3197} Chillwind Camp · {zone:1422} Western Plaguelands · {object:2160} The Argent Dawn · {npc:11039} Duke Nicholas Zverenhoff · {area:2268} Light's Hope Chapel
	["{npc:10840} stands in {area:3197}, in the south of the {zone:1422}. {object:2160} starts at Neutral 200 for everyone. Scourgestones only drop while the Commission trinket is worn. {npc:11039} at {area:2268} gives the same Commission; only one can be taken."] = "{npc:10840}, {zone:1422} bölgesinin güneyindeki {area:3197} kampında durur. {object:2160} herkes için Neutral 200'den başlar. Scourgestone'lar yalnızca Commission trinket'ı takılıyken düşer. {area:2268} şapelindeki {npc:11039} da aynı Commission'ı verir; yalnızca birini alabilirsin.",

	-- Step 2: Argent Dawn Commission (Horde)
	-- {quest:5405} Argent Dawn Commission
	["{quest:5405} (Horde)"] = "{quest:5405} (Horde)",
	-- {npc:10839} Argent Officer Garush · {area:152} Bulwark · {zone:1420} Tirisfal Glades · {zone:1422} Western Plaguelands · {object:2160} The Argent Dawn · {npc:11039} Duke Nicholas Zverenhoff · {area:2268} Light's Hope Chapel
	["{npc:10839} stands at the {area:152}, on the road from {zone:1420} into the {zone:1422}. {object:2160} starts at Neutral 200 for everyone. Scourgestones only drop while the Commission trinket is worn. {npc:11039} at {area:2268} gives the same Commission; only one can be taken."] = "{npc:10839}, {zone:1420} bölgesinden {zone:1422} bölgesine giden yol üzerindeki {area:152} mevzisinde durur. {object:2160} herkes için Neutral 200'den başlar. Scourgestone'lar yalnızca Commission trinket'ı takılıyken düşer. {area:2268} şapelindeki {npc:11039} da aynı Commission'ı verir; yalnızca birini alabilirsin.",

	-- Step 3: Neutral to Friendly: Scourge of the Western Plaguelands
	-- {zone:1422} Western Plaguelands
	["Neutral to Friendly: Scourge of the {zone:1422}"] = "Neutral ile Friendly arası: {zone:1422} bölgesindeki Scourge",
	-- {area:199} Felstone Field · {area:200} Dalson's Tears · {area:202} Writhing Haunt · {area:201} Gahrron's Withering · {quest:5510} Minion's Scourgestones · {npc:10838} Commander Ashlam Valorfist · {area:3197} Chillwind Camp
	-- plural, as words: Scourge Cauldrons = {object:176392} Scourge Cauldron
	["Every Scourge kill in the Plaguelands gives 5 reputation (named ones 15), from the level 50 ghouls and skeletons up; at level 60 pick the level 53 and up ones, since in Classic grey mobs give only about a fifth. Neutral to Friendly is 2,800: about 560 kills, fewer with the Plaguelands quests on the way. The densest Scourge stand around the four Scourge Cauldrons: {area:199} west of Andorhal (skeletons, 50-53), {area:200} north of Andorhal (zombies and ghouls, 52-55), the {area:202} in the south (ghouls, 54-55) and {area:201} in the east (ghosts, 56-57). Keep every Scourgestone and every quest you can save: turn-ins never stop counting, kills do. {quest:5510} drop from about four in ten of these Scourge, Invader's from about a third of the level 56 and up ones. If you die, take the Commission off and put it back on: it can lose its effect. Paladins (Human and Dwarf): {npc:10838} at {area:3197} asks 20 {quest:5510} once for Dispelling Evil, 100 reputation instead of 25. The Legacy perk Diplomat adds up to 10% to every gain."] = "Plaguelands'deki her Scourge öldürmesi, 50. seviye ghoul ve iskeletlerden başlayarak 5 itibar verir (isimli olanlar 15); 60. seviyedeysen 53. seviye ve üstündekileri seç, çünkü Classic'te gri yaratıklar bunun yalnızca yaklaşık beşte birini verir. Neutral ile Friendly arası 2.800'dür: yaklaşık 560 öldürme, yoldaki Plaguelands görevleriyle daha az. En yoğun Scourge dört Scourge Cauldron çevresindedir: Andorhal'ın batısındaki {area:199} (iskeletler, 50-53), Andorhal'ın kuzeyindeki {area:200} (zombiler ve ghoul'lar, 52-55), güneydeki {area:202} (ghoul'lar, 54-55) ve doğudaki {area:201} (hayaletler, 56-57). Her Scourgestone'u ve saklayabildiğin her görevi sakla: teslimler sayılmayı hiç bırakmaz, öldürmeler bırakır. {quest:5510} bu Scourge'ların yaklaşık onda dördünden, Invader's ise 56. seviye ve üstündekilerin yaklaşık üçte birinden düşer. Ölürsen Commission'ı çıkarıp yeniden kuşan: etkisini kaybedebilir. Paladin'ler (Human ve Dwarf): {area:3197} kampındaki {npc:10838}, Dispelling Evil için bir kereliğine 20 {quest:5510} ister; 25 yerine 100 itibar. Legacy avantajı Diplomat her kazancı %10'a kadar artırır.",
	["Scourgestones drop only while you wear it"] = "",
	-- {quest:5510} Minion's Scourgestones
	["{quest:5510}: keep them"] = "{quest:5510}: sakla",
	-- {area:201} Gahrron's Withering
	-- plural, as words: Hungering Wraiths = {npc:1802} Hungering Wraith
	["Hungering Wraiths at {area:201}; any Scourge counts"] = "{area:201} alanındaki Hungering Wraith'ler; her Scourge sayılır",
	-- {area:202} Writhing Haunt
	-- plural, as words: Soulless Ghouls = {npc:1794} Soulless Ghoul
	["Soulless Ghouls at the {area:202}"] = "{area:202} alanındaki Soulless Ghoul'lar",

	-- Step 4: Plaguelands quests and the Scourge Cauldrons
	-- plural, as words: Scourge Cauldrons = {object:176392} Scourge Cauldron
	["Plaguelands quests and the Scourge Cauldrons"] = "Plaguelands görevleri ve Scourge Cauldron'lar",
	-- {npc:11053} High Priestess MacDonnell · {area:3197} Chillwind Camp · {npc:11055} Shadow Priestess Vandis · {area:152} Bulwark · {npc:1852} Araj the Summoner · {area:2268} Light's Hope Chapel · {npc:11063} Carlin Redpath · {area:2262} Darrowshire · {npc:10926} Pamela Redpath · {npc:12250} Zaeldarr the Outcast · {npc:11038} Caretaker Alen · {npc:11056} Alchemist Arbington · {npc:11057} Apothecary Dithers · {item:13370} Vitreous Focuser · {item:14047} Runecloth · {area:201} Gahrron's Withering · {item:13354} Ectoplasmic Resonator
	-- plural, as words: Arcane Quickeners = {item:13320} Arcane Quickener
	["The Plaguelands quests pay in full at 60 from level 55 up and never stop counting, about 1,500 in all; the leveling guides walk them. The cauldron chain from {npc:11053} at {area:3197} (Horde: {npc:11055} at the {area:152}): 150 per cauldron with its return, then Mission Accomplished! 200. Alas, Andorhal 150 ({npc:1852}, elite). At {area:2268}, {npc:11063}'s {area:2262} quests (Brother Carlin 50 from Chromie in Andorhal, Villains of Darrowshire 100, Marauders of Darrowshire 100) and {npc:10926}'s Hidden Treasures 200 at the end of the {area:2262} story; {npc:12250} 75 from {npc:11038}. After Mission Accomplished!, each cauldron takes a repeatable delivery: 25 reputation every time, until Exalted. {npc:11056} at {area:3197} (Horde: {npc:11057} at the {area:152}) gives you a {item:13370}, without which the reagents never drop, and sells Arcane Quickeners for 50 silver (one per delivery; it crumbles after 30 minutes, so buy it last). Each delivery also takes 4 {item:14047}. Farm {area:201}: its ghosts drop an {item:13354} about one time in four, so about 16 kills fill a delivery; the other cauldrons want 5 or 6 reagents that drop one time in ten or less. Once the Plaguelands Scourge stop counting, this earns about four times what their Scourgestones alone do."] = "55. seviye ve üstü Plaguelands görevleri 60. seviyede de tam itibar verir ve sayılmayı hiç bırakmaz, toplamda yaklaşık 1.500; seviye rehberleri bunları sırayla yaptırır. {area:3197} kampındaki {npc:11053} (Horde: {area:152} mevzisindeki {npc:11055}) kazan zincirini verir: dönüşüyle birlikte kazan başına 150, ardından Mission Accomplished! 200. Alas, Andorhal 150 ({npc:1852}, elit). {area:2268} şapelinde {npc:11063} {area:2262} görevlerini verir (Andorhal'daki Chromie'den alınan Brother Carlin 50, Villains of Darrowshire 100, Marauders of Darrowshire 100), {area:2262} hikâyesinin sonunda da {npc:10926} Hidden Treasures görevini verir (200); {npc:11038} adlı NPC'den alınan {npc:12250} 75. Mission Accomplished! görevinden sonra her kazan tekrarlanabilir bir teslimat kabul eder: Exalted olana kadar her seferinde 25 itibar. {area:3197} kampındaki {npc:11056} (Horde: {area:152} mevzisindeki {npc:11057}) sana bir {item:13370} verir, o olmadan malzemeler hiç düşmez; ayrıca Arcane Quickener'ı 50 gümüşe satar (teslimat başına bir tane; 30 dakika sonra dağılıp gider, bu yüzden en son al). Her teslimat ayrıca 4 {item:14047} ister. {area:201} alanında farm et: hayaletleri yaklaşık dört seferde bir {item:13354} düşürür, yani yaklaşık 16 öldürme bir teslimatı doldurur; diğer kazanlar onda bir ya da daha seyrek düşen 5-6 malzeme ister. Plaguelands Scourge'u sayılmayı bıraktığında bu yol, yalnızca onların Scourgestone'larının kazandırdığının yaklaşık dört katını kazandırır.",
	-- {npc:11056} Alchemist Arbington · {item:13370} Vitreous Focuser
	["{npc:11056}: ask for a {item:13370}"] = "{npc:11056}: bir {item:13370} iste",
	-- {npc:11057} Apothecary Dithers · {area:152} Bulwark · {item:13370} Vitreous Focuser
	["{npc:11057}, at the {area:152}: ask for a {item:13370}"] = "{npc:11057}, {area:152} mevzisinde: bir {item:13370} iste",
	-- plural, as words: Ectoplasmic Resonators = {item:13354} Ectoplasmic Resonator
	["Ectoplasmic Resonators: the ghosts around the cauldron"] = "Ectoplasmic Resonator'lar: kazanın çevresindeki hayaletler",
	-- {item:13320} Arcane Quickener
	["{item:13320}, 50 silver"] = "{item:13320}, 50 gümüş",
	-- {area:201} Gahrron's Withering
	["the cauldron at {area:201}: handed in from its window, never in the log"] = "{area:201} alanındaki kazan: kendi penceresinden teslim edilir, görev günlüğünde hiç görünmez",

	-- Step 5: Light's Hope Chapel quests
	-- {area:2268} Light's Hope Chapel
	["{area:2268} quests"] = "{area:2268} görevleri",
	-- {area:2268} Light's Hope Chapel · {zone:1423} Eastern Plaguelands · {faction:529} Argent Dawn · {npc:11039} Duke Nicholas Zverenhoff · {npc:11035} Betina Bigglezink · {npc:243252} Leonid Barthalomew · {area:2279} Stratholme · {area:2057} Scholomance · {object:176317} Argent Hold
	["{area:2268}, on the east side of the {zone:1423}, is the {faction:529}'s home: {npc:11039}, {npc:11035} and {npc:243252} give its dungeon quests, 100 to 200 reputation each and about 1,700 in all. They are group quests for {area:2279} and {area:2057} (level 58-60, five players): take the ones your group will run. The Duke's chain ends at the {object:176317}, a chest of {faction:529} gear."] = "{zone:1423} bölgesinin doğu tarafındaki {area:2268}, {faction:529} fraksiyonunun yuvasıdır: {npc:11039}, {npc:11035} ve {npc:243252} onun zindan görevlerini verir; her biri 100 ila 200 itibar, toplamda yaklaşık 1.700. Bunlar {area:2279} ve {area:2057} için grup görevleridir (58-60. seviye, beş oyuncu): grubunun gireceği zindanların görevlerini al. Duke'un zinciri, {faction:529} ekipmanı içeren bir sandık olan {object:176317} ile biter.",

	-- Step 6: Stratholme
	-- {area:2279} Stratholme · {zone:1423} Eastern Plaguelands · {npc:10440} Baron Rivendare · {item:12843} Corruptor's Scourgestone
	["{area:2279} is a group of five at the north end of the {zone:1423}. Its Scourge give 5 reputation a kill up to the last point of Honored, and its Scourge bosses 25 until Exalted ({npc:10440} 50), each with a {item:12843}. The Black Guard Sentries by the Baron give 5 until Exalted. The Scourge side, through the service entrance, pays far more than the Scarlet side."] = "{area:2279}, {zone:1423} bölgesinin kuzey ucunda beş kişilik bir grup zindanıdır. İçindeki Scourge, Honored seviyesinin son puanına kadar öldürme başına 5 itibar verir; Scourge boss'ları ise Exalted olana kadar 25 verir ({npc:10440} 50) ve her biri bir {item:12843} düşürür. Baron'un yanındaki Black Guard Sentry'ler Exalted olana kadar 5 verir. Hizmet girişinden girilen Scourge tarafı, Scarlet tarafından çok daha fazla kazandırır.",
	-- plural, as words: Plagued Flesh Samples = {item:13174} Plagued Flesh Sample
	["Plagued Flesh Samples: the Scourge inside"] = "Plagued Flesh Sample'lar: içerideki Scourge",
	-- {item:13180} Stratholme Holy Water
	["{item:13180}: the supply crates"] = "{item:13180}: erzak sandıkları",
	-- {npc:10811} Archivist Galford
	["{npc:10811}, Scarlet side"] = "{npc:10811}, Scarlet tarafı",
	-- {object:176245} Scarlet Archive
	["the {object:176245}: burn it, Scarlet side"] = "{object:176245}: yak, Scarlet tarafı",

	-- Step 7: Scholomance
	-- {area:2057} Scholomance · {area:2298} Caer Darrow · {zone:1422} Western Plaguelands · {item:13704} Skeleton Key · {faction:529} Argent Dawn · {quest:5508} Corruptor's Scourgestones · {npc:10508} Ras Frostwhisper · {npc:1853} Darkmaster Gandling
	["{area:2057} lies under {area:2298}, the island town in the south-east of the {zone:1422}; your side's {area:2057} quests give the {item:13704} that opens it. It is the best {faction:529} run: its mobs give 5 up to the last point of Honored, and its thirteen bosses about 375 reputation a full clear plus ten or so {quest:5508} (about 250 more). {npc:10508} and {npc:1853} give 50 each."] = "{area:2057}, {area:2298} kasabasının altındadır; bu ada kasabası {zone:1422} bölgesinin güneydoğusundadır. Tarafının {area:2057} görevleri, zindanı açan {item:13704} eşyasını verir. En iyi {faction:529} zindanıdır: yaratıkları Honored seviyesinin son puanına kadar 5 verir, on üç boss'u ise tam bir temizlikte yaklaşık 375 itibar ve on kadar {quest:5508} verir (yaklaşık 250 daha). {npc:10508} ile {npc:1853} 50'şer verir.",
	-- {quest:5529} Plagued Hatchlings
	["{quest:5529}, in the hatchery"] = "{quest:5529}, kuluçkahanede",

	-- Step 8: Back at Light's Hope Chapel
	-- {area:2268} Light's Hope Chapel
	["Back at {area:2268}"] = "Yeniden {area:2268} şapelinde",
	-- {quest:5212} The Flesh Does Not Lie · {quest:5213} The Active Agent · {item:13176} Scourge Data · {area:2279} Stratholme · {item:13209} Seal of the Dawn · {item:19812} Rune of the Dawn · {quest:5251} The Archivist · {item:13250} Head of Balnazzar · {npc:10440} Baron Rivendare · {item:13920} Healthy Dragon Scale · {quest:5529} Plagued Hatchlings · {npc:10267} Tinkee Steamboil · {zone:1428} Burning Steppes · {area:1583} Blackrock Spire · {npc:243252} Leonid Barthalomew · {npc:11035} Betina Bigglezink · {item:12368} Dawn's Gambit · {area:2057} Scholomance
	["{quest:5212} leads to {quest:5213} (the {item:13176} in a {area:2279} ziggurat), which rewards the {item:13209} or the {item:19812}: better trinkets that also make Scourgestones drop, so they can replace the Commission. {quest:5251} leads on to the {item:13250} and {npc:10440}. A {item:13920}, a rare drop (about 6%) from the {quest:5529} once {quest:5529} is done, starts a quest worth 50 each time: keep them until Revered. {npc:10267} in the {zone:1428}, at the end of her {area:1583} quests, sends you to {npc:243252} (75) and on to {npc:11035}'s {item:12368} in {area:2057} (25 and 200)."] = "{quest:5212} görevi {quest:5213} görevine götürür ({area:2279} ziggurat'larından birindeki {item:13176}); bu görev ödül olarak {item:13209} ya da {item:19812} verir: bunlar Scourgestone düşmesini de sağlayan daha iyi trinket'lardır, yani Commission'ın yerini alabilirler. {quest:5251} görevi {item:13250} ve {npc:10440} ile devam eder. {quest:5529} tamamlandıktan sonra {quest:5529} yaratıklarından nadiren (yaklaşık %6) düşen bir {item:13920}, her seferinde 50 değerinde bir görev başlatır: Revered olana kadar sakla. {zone:1428} bölgesindeki {npc:10267}, {area:1583} görevlerinin sonunda seni {npc:243252} adlı NPC'ye (75), oradan da {area:2057} içindeki {npc:11035} adlı NPC'nin {item:12368} görevine gönderir (25 ve 200).",

	-- Step 9: Friendly to Honored: stones and named Scourge
	["Friendly to Honored: stones and named Scourge"] = "Friendly ile Honored arası: taşlar ve isimli Scourge",
	-- {npc:10826} Lord Darkscythe · {npc:10821} Hed'mush the Rotting · {npc:10825} Gish the Unmoving · {area:2057} Scholomance · {area:2279} Stratholme · {npc:11039} Duke Nicholas Zverenhoff · {area:2268} Light's Hope Chapel · {area:3197} Chillwind Camp · {area:152} Bulwark · {item:12844} Argent Dawn Valor Token · {quest:5509} Invader's Scourgestones · {area:2272} Northdale · {item:12843} Corruptor's Scourgestone · {npc:1850} Putridius
	-- plural, as words: Dark Adepts = {npc:8546} Dark Adept · Dread Weavers = {npc:8528} Dread Weaver · Scourge Champions = {npc:8529} Scourge Champion · Enriched Manna Biscuits = {item:13724} Enriched Manna Biscuit
	["Normal Scourge outside the dungeons stop giving reputation halfway through Friendly (3,000 of 6,000); {npc:10826}, {npc:10821} and {npc:10825} stop at the end of Friendly. After that only Araj, the {area:2057} and {area:2279} mobs, the cauldron deliveries and Scourgestones count. Now turn in the stones you saved: {npc:11039} at {area:2268} takes all three kinds, and so do the officers at {area:3197} and the {area:152}. Every turn-in pays 25 and an {item:12844}: keep 35 tokens for the mantles at Revered and Exalted. {quest:5509} are worth twice as much per stone: the Dark Adepts, Shadowmages, Dread Weavers and Scourge Champions (level 58-60) at {area:2272}, just north of {area:2268}, drop them about a third of the time or more, next to the turn-in. The named Scourge below drop a {item:12843} half the time or more ({npc:1850} two times in three, Araj and {npc:10821} half the time) and give 15 a kill, Araj until Exalted; {npc:1850} gives no reputation, only the stone. Friendly opens the Enriched Manna Biscuits (60 silver) at the quartermasters."] = "Zindanlar dışındaki sıradan Scourge, Friendly seviyesinin yarısında (6.000'in 3.000'inde) itibar vermeyi bırakır; {npc:10826}, {npc:10821} ve {npc:10825} Friendly seviyesinin sonunda bırakır. Ondan sonra yalnızca Araj, {area:2057} ve {area:2279} yaratıkları, kazan teslimatları ve Scourgestone'lar sayılır. Şimdi sakladığın taşları teslim et: {area:2268} şapelindeki {npc:11039} üç türü de alır, {area:3197} kampındaki ve {area:152} mevzisindeki subaylar da öyle. Her teslim 25 itibar ve bir {item:12844} verir: Revered ve Exalted seviyelerindeki omuzluklar (Mantle) için 35 jeton sakla. {quest:5509} taş başına iki kat değerlidir: {area:2268} şapelinin hemen kuzeyindeki {area:2272} alanında, teslim noktasının yanı başında, Dark Adept, Shadowmage, Dread Weaver ve Scourge Champion'lar (58-60. seviye) bunları yaklaşık üçte bir ya da daha sık düşürür. Aşağıdaki isimli Scourge yarı yarıya ya da daha sık bir {item:12843} düşürür ({npc:1850} üçte iki, Araj ve {npc:10821} yarı yarıya) ve öldürme başına 15 verir, Araj Exalted olana kadar; {npc:1850} itibar vermez, yalnızca taşı düşürür. Friendly, levazımcılarda Enriched Manna Biscuit'i (60 gümüş) açar.",
	-- {item:12843} Corruptor's Scourgestone
	["{item:12843}: the named Scourge below, and dungeon bosses"] = "{item:12843}: aşağıdaki isimli Scourge ve zindan boss'ları",
	-- {area:2272} Northdale
	-- plural, as words: Dark Adepts = {npc:8546} Dark Adept
	["Dark Adepts and Shadowmages at {area:2272}"] = "{area:2272} alanındaki Dark Adept ve Shadowmage'ler",
	-- {npc:1852} Araj the Summoner
	["{npc:1852}, Andorhal"] = "{npc:1852}, Andorhal",
	-- {npc:1850} Putridius · {zone:1422} Western Plaguelands
	["{npc:1850}, {zone:1422}: the stone only"] = "{npc:1850}, {zone:1422}: yalnızca taş",
	-- {quest:5510} Minion's Scourgestones
	["{quest:5510}: 20 for 25 reputation"] = "{quest:5510}: 20 taş karşılığında 25 itibar",
	-- {quest:5509} Invader's Scourgestones
	["{quest:5509}: 10 for 25 reputation"] = "{quest:5509}: 10 taş karşılığında 25 itibar",
	-- {quest:5508} Corruptor's Scourgestones
	["{quest:5508}: 1 for 25 reputation"] = "{quest:5508}: 1 taş karşılığında 25 itibar",

	-- Step 10: Honored to Revered: dungeons and stones
	["Honored to Revered: dungeons and stones"] = "Honored ile Revered arası: zindanlar ve taşlar",
	-- {area:2057} Scholomance · {area:2279} Stratholme · {quest:5509} Invader's Scourgestones · {npc:11536} Quartermaster Miranda Breechlock · {area:2268} Light's Hope Chapel · {npc:10857} Argent Quartermaster Lightspark · {area:3197} Chillwind Camp · {npc:10856} Argent Quartermaster Hasana · {area:152} Bulwark · {item:22014} Hallowed Brazier
	["Honored to Revered is 12,000: about 2,400 {area:2057} and {area:2279} mobs, fewer with their bosses. Their mobs stop at 11,999 of 12,000 Honored; a boss or a turn-in takes you over. Solo, only Scourgestones, the cauldron deliveries and Araj count: 12,000 is 480 turn-ins, or 4,800 {quest:5509}. Keep the stones you get in the dungeons until their mobs stop counting. Honored opens recipes at all three quartermasters: {npc:11536} at {area:2268}, {npc:10857} at {area:3197}, {npc:10856} at the {area:152}. Also the {item:22014} (133 gold) for the Three Kings of Flame quest."] = "Honored ile Revered arası 12.000'dir: yaklaşık 2.400 {area:2057} ve {area:2279} yaratığı, boss'larıyla daha az. Bu yaratıklar Honored seviyesinde 12.000'in 11.999'unda durur; bir boss ya da bir teslim seni öteye geçirir. Tek başına yalnızca Scourgestone'lar, kazan teslimatları ve Araj sayılır: 12.000, 480 teslim ya da 4.800 {quest:5509} demektir. Zindanlarda aldığın taşları, oradaki yaratıklar sayılmayı bırakana kadar sakla. Honored, üç levazımcının hepsinde tarifleri açar: {area:2268} şapelinde {npc:11536}, {area:3197} kampında {npc:10857}, {area:152} mevzisinde {npc:10856}. Ayrıca Three Kings of Flame görevi için {item:22014} (133 altın).",
	-- {item:19446} Formula: Enchant Bracer - Mana Regeneration
	["{item:19446}, 3 gold"] = "{item:19446}, 3 altın",
	-- {item:19216} Pattern: Argent Boots · {skill:197} Tailoring
	["{item:19216} ({skill:197}), 2 gold 20 silver"] = "{item:19216} ({skill:197}), 2 altın 20 gümüş",
	-- {item:19328} Pattern: Dawn Treaders · {skill:165} Leatherworking
	["{item:19328} ({skill:165}), 2 gold 20 silver"] = "{item:19328} ({skill:165}), 2 altın 20 gümüş",
	-- {item:19203} Plans: Girdle of the Dawn · {skill:164} Blacksmithing
	["{item:19203} ({skill:164}), 2 gold 20 silver"] = "{item:19203} ({skill:164}), 2 altın 20 gümüş",
	-- {item:13482} Recipe: Transmute Air to Fire · {skill:171} Alchemy
	["{item:13482} ({skill:171}), 1 gold 50 silver"] = "{item:13482} ({skill:171}), 1 altın 50 gümüş",
	-- {item:19442} Formula: Powerful Anti-Venom · {skill:129} First Aid
	["{item:19442} ({skill:129}), 10 gold"] = "{item:19442} ({skill:129}), 10 altın",

	-- Step 11: Mantles of the Dawn
	-- {npc:11536} Quartermaster Miranda Breechlock · {quest:5513} Mantles of the Dawn · {faction:529} Argent Dawn · {item:18173} Shadow Mantle of the Dawn · {item:13810} Blessed Sunfruit
	-- plural, as words: Argent Dawn Valor Tokens = {item:12844} Argent Dawn Valor Token
	["At Revered, {npc:11536} takes 10 Argent Dawn Valor Tokens for {quest:5513} (100 reputation). After it, any {faction:529} quartermaster sells the five shoulder enchants for 10 gold each: Flame, Frost, Arcane, Nature and {item:18173}, +5 to that resistance. Revered also opens the {item:13810} and its juice (60 silver) and the Revered recipes."] = "Revered olunca {npc:11536}, {quest:5513} için 10 Argent Dawn Valor Token alır (100 itibar). Ondan sonra herhangi bir {faction:529} levazımcısı beş omuz büyüsünü tanesi 10 altına satar: Flame, Frost, Arcane, Nature ve {item:18173}; her biri ilgili dirence +5 verir. Revered ayrıca {item:13810} ile suyunu (60 gümüş) ve Revered tariflerini açar.",
	-- plural, as words: Argent Dawn Valor Tokens = {item:12844} Argent Dawn Valor Token
	["Argent Dawn Valor Tokens, from the stone turn-ins"] = "Argent Dawn Valor Token'lar, taş teslimlerinden",
	-- {item:18170} Frost Mantle of the Dawn
	["{item:18170}: pick the resistance you need, 10 gold"] = "{item:18170}: ihtiyacın olan direnci seç, 10 altın",
	-- {item:19447} Formula: Enchant Bracer - Healing
	["{item:19447}, 6 gold"] = "{item:19447}, 6 altın",
	-- {item:19217} Pattern: Argent Shoulders · {skill:197} Tailoring
	["{item:19217} ({skill:197}), 4 gold"] = "{item:19217} ({skill:197}), 4 altın",
	-- {item:19329} Pattern: Golden Mantle of the Dawn · {skill:165} Leatherworking
	["{item:19329} ({skill:165}), 4 gold"] = "{item:19329} ({skill:165}), 4 altın",
	-- {item:19205} Plans: Gloves of the Dawn · {skill:164} Blacksmithing
	["{item:19205} ({skill:164}), 4 gold"] = "{item:19205} ({skill:164}), 4 altın",

	-- Step 12: Revered to Exalted
	["Revered to Exalted"] = "Revered ile Exalted arası",
	-- {quest:5508} Corruptor's Scourgestones · {area:2057} Scholomance · {item:13920} Healthy Dragon Scale
	["Revered to Exalted is 21,000: 840 Scourgestone or cauldron turn-ins, or the dungeon bosses with their {quest:5508} (a full {area:2057} clear is about 600). Turn in every stone and {item:13920} you saved."] = "Revered ile Exalted arası 21.000'dir: 840 Scourgestone ya da kazan teslimi, veya {quest:5508} ile birlikte zindan boss'ları (tam bir {area:2057} temizliği yaklaşık 600). Sakladığın her taşı ve her {item:13920} eşyasını teslim et.",

	-- Step 13: Chromatic Mantle of the Dawn
	-- {npc:11536} Quartermaster Miranda Breechlock · {quest:5517} Chromatic Mantle of the Dawn
	-- plural, as words: Argent Dawn Valor Tokens = {item:12844} Argent Dawn Valor Token
	["At Exalted, {npc:11536} takes 25 Argent Dawn Valor Tokens for the {quest:5517} (150 reputation): +5 to every resistance, on your shoulders. After it, the quartermasters sell more for 40 gold each."] = "Exalted olunca {npc:11536}, {quest:5517} için 25 Argent Dawn Valor Token alır (150 itibar): omuzlarına tüm dirençlere +5 veren büyü. Ondan sonra levazımcılar yenilerini tanesi 40 altına satar.",
	-- plural, as words: Argent Dawn Valor Tokens = {item:12844} Argent Dawn Valor Token
	["Argent Dawn Valor Tokens"] = "Argent Dawn Valor Tokens",
}
