-- Turkish (trTR): the guide forever/reputation/undercity (forever/reputation/undercity.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Undercity Reputation"] = "Undercity itibarı",
	-- {item:14047} Runecloth
	["Tirisfal quests while you level, the Plaguelands quests from 55, then {item:14047} to Exalted."] = "Seviye atlarken Tirisfal görevleri, 55'ten itibaren Plaguelands görevleri, sonra Exalted'a kadar {item:14047}.",
	-- {faction:68} Undercity
	["Exalted with the {faction:68}"] = "{faction:68} ile Exalted",

	-- Step 1: Undercity: how it works
	-- {faction:68} Undercity
	["{faction:68}: how it works"] = "{faction:68}: nasıl işler",
	-- {faction:68} Undercity · {npc:14729} Ralston Farnsley · {object:36082} Magic Quarter · {quest:7819} Additional Runecloth · {item:14047} Runecloth · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {area:287} Hillsbrad · {area:272} Tarren Mill · {object:1661} The Undercity
	["{faction:68} reputation comes from quests and cloth. {npc:14729}, the cloth quartermaster, stands in the {object:36082} beside the tailors. He takes four one-time donations of 60 cloth (150 each) and then {quest:7819}, 20 {item:14047} for 50, as often as you like. Every point you earn with the {faction:68} also gives a quarter as much to {zone:1454}, {zone:1456} and the Darkspear Trolls. While you level, do the {faction:68}'s quests within 5 levels of them: Tirisfal at 1 to 12, Silverpine at 10 to 20, {area:287} and {area:272} at 20 to 33. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored the {faction:68}'s merchants sell to you for 10% less (the Classic rule), the horse vendor included; at Exalted other races can buy the skeletal horses: 20 gold for a level 40 horse, 200 gold for a level 60 warhorse, once you have mount training. {object:1661} has no tabard or other reward."] = "{faction:68} itibarı görevlerden ve kumaştan gelir. Kumaş levazımcısı {npc:14729}, {object:36082}'da terzilerin yanında duruyor. Dört kez tek seferlik 60 kumaş bağışı alır (her biri 150), ardından {quest:7819}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. {faction:68} ile kazandığın her puan {zone:1454}, {zone:1456} ve Darkspear Trolls itibarına da dörtte biri kadar ekler. Seviye atlarken {faction:68} görevlerini, görevle aranızda en fazla 5 seviye fark varken yap: Tirisfal 1-12, Silverpine 10-20, {area:287} ve {area:272} 20-33. Diplomat adlı Legacy perk'i %10'a kadar ek itibar sağlar. Ödüller: Honored'da {faction:68} satıcıları sana %10 daha ucuza satar (Classic kuralı), at satıcısı da dahil; Exalted'da diğer ırklar da iskelet atları satın alabilir: binek eğitimin varsa 40. seviyede bir at için 20 altın, 60. seviyede bir savaş atı için 200 altın. {object:1661}'nin tabard'ı ya da başka bir ödülü yok.",
	["his donations are handed in from his window and never enter the log"] = "bağışları onun penceresinden teslim edilir ve görev günlüğüne hiç girmez",

	-- Step 2: Deathknell (optional hub)
	-- {area:154} Deathknell
	["{area:154} (optional hub)"] = "{area:154} (isteğe bağlı merkez)",
	-- {area:154} Deathknell · {faction:68} Undercity · {npc:1661} Novice Elreth · {npc:1570} Executor Arren · {npc:1740} Deathguard Saltain
	["Forever pays these old quests in full at any level. {area:154}, the Forsaken start at the west end of Tirisfal: about 900 {faction:68} reputation in 25 minutes. Starting-zone quests give the other cities no share. {npc:1661}, {npc:1570} and {npc:1740} stand in the village."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. Tirisfal'ın batı ucundaki Forsaken başlangıç noktası {area:154}: 25 dakikada yaklaşık 900 {faction:68} itibarı. Başlangıç bölgesi görevleri diğer şehirlere pay vermez. {npc:1661}, {npc:1570} ve {npc:1740} köyde duruyor.",

	-- Step 3: Deathknell: the next quests
	-- {area:154} Deathknell
	["{area:154}: the next quests"] = "{area:154}: sonraki görevler",

	-- Step 4: Around Deathknell
	-- {area:154} Deathknell
	["Around {area:154}"] = "{area:154} çevresi",
	-- {object:164662} Equipment Boxes · {quest:380} Night Web's Hollow · {npc:271961} Webbed Forsaken · {npc:1919} Samuel Fipps · {object:178090} Marla's Grave
	["The {object:164662} are all around the village. {quest:380} is the mine to the north-west, with the {npc:271961} inside. {npc:1919} is at the ruined camp by the road to the north-east, and {object:178090} is in the front row of the village graveyard."] = "{object:164662} köyün her yanında. {quest:380} kuzeybatıdaki maden; {npc:271961} içeride. {npc:1919} kuzeydoğudaki yolun yanındaki yıkık kampta, {object:178090} ise köy mezarlığının ön sırasında.",
	-- {npc:271961} Webbed Forsaken
	["{npc:271961} freed"] = "{npc:271961} kurtarıldı",
	-- {object:178090} Marla's Grave · {item:16333} Samuel's Remains
	["{object:178090}, with {item:16333}"] = "{object:178090}, {item:16333} ile",

	-- Step 5: Deathknell: hand in
	-- {area:154} Deathknell
	["{area:154}: hand in"] = "{area:154}: teslim et",

	-- Step 6: The Scarlet camp
	["The Scarlet camp"] = "Scarlet kampı",
	-- {area:154} Deathknell · {npc:1667} Meven Korgal
	["The Scarlet camp is south-east of {area:154}. {npc:1667} leads it."] = "Scarlet kampı {area:154}'in güneydoğusunda. Kampın lideri {npc:1667}.",
	-- {item:2885} Scarlet Crusade Documents · {npc:1667} Meven Korgal
	["{item:2885}, from {npc:1667}"] = "{item:2885}, {npc:1667}'dan",
	-- {quest:383} Vital Intelligence · {npc:1515} Executor Zygand · {area:159} Brill
	["{quest:383}, +75: to {npc:1515} in {area:159}"] = "{quest:383}, +75: {area:159}'deki {npc:1515}'a",

	-- Step 8: Brill (optional hub)
	-- {area:159} Brill
	["{area:159} (optional hub)"] = "{area:159} (isteğe bağlı merkez)",
	-- {area:159} Brill · {faction:68} Undercity · {npc:1515} Executor Zygand · {npc:1499} Magistrate Sevren · {npc:1518} Apothecary Johaan · {npc:1496} Deathguard Dillinger · {npc:1500} Coleman Farthing
	["Forever pays these old quests in full at any level. {area:159} and the fields around it: about 1,100 {faction:68} reputation in 45 minutes. {npc:1515}, {npc:1499}, {npc:1518}, {npc:1496} and {npc:1500} are in the town."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:159} ve çevresindeki tarlalar: 45 dakikada yaklaşık 1.100 {faction:68} itibarı. {npc:1515}, {npc:1499}, {npc:1518}, {npc:1496} ve {npc:1500} kasabada.",

	-- Step 9: Around Brill
	-- {area:159} Brill
	["Around {area:159}"] = "{area:159} çevresi",
	-- {area:159} Brill · {npc:10666} Gordo · {npc:1525} Rotting Dead
	["The Deathguards are around {area:159}: Dillinger west of town, Kristof at the waystation east of it and {npc:10666} on the road. The Rot Hide gnolls dig at the mass grave north of {area:159}, the {npc:1525} walk around the old bridge west of it with the dry branches under the trees there, and Darkhounds roam everywhere."] = "Deathguard'lar {area:159} çevresinde: Dillinger kasabanın batısında, Kristof doğusundaki mola yerinde, {npc:10666} da yolda. Rot Hide gnoll'ları {area:159}'in kuzeyindeki toplu mezarda kazı yapıyor; {npc:1525} kasabanın batısındaki eski köprünün çevresinde dolaşıyor, kuru dallar da oradaki ağaçların altında; Darkhound'lar ise her yerde.",
	-- {area:159} Brill
	["Motivate 5 Deathguards: the Deathguards around {area:159}"] = "5 Deathguard'ı harekete geçir: {area:159} çevresindeki Deathguard'lar",

	-- Step 10: Agamand Mills
	-- {npc:1657} Devlin Agamand · {area:157} Agamand Mills
	["{npc:1657} walks the road to {area:157}; Nissa waits upstairs in the first house, Gregor and Thurman further on in the mills."] = "{npc:1657} {area:157}'e giden yolda dolaşıyor; Nissa ilk evin üst katında, Gregor ve Thurman daha ileride, değirmenlerde bekliyor.",

	-- Step 11: Brill: hand in
	-- {area:159} Brill
	["{area:159}: hand in"] = "{area:159}: teslim et",

	-- Step 12: Agamand Mills again
	-- {area:157} Agamand Mills
	["{area:157} again"] = "Yine {area:157}",
	-- {area:157} Agamand Mills
	-- plural, as words: Darkeye Bonecasters = {npc:1522} Darkeye Bonecaster
	["The skeletons of {area:157} drop the ribs; the Darkeye Bonecasters the skulls."] = "{area:157}'deki iskeletler kaburgaları, Darkeye Bonecasters kafatasları düşürür.",

	-- Step 13: Ralston Farnsley: A Donation of Wool
	-- {npc:14729} Ralston Farnsley · {item:14047} Runecloth · {quest:7819} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14729} offers the {item:14047} donation, and {quest:7819} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Buradan sonrası kumaş. {npc:14729} {item:14047} bağışını teklif etmeden önce Wool, Silk ve Mageweave'in hepsi teslim edilmiş olmalı; {quest:7819} için de {item:14047} bağışı gerekir. Kumaşı Auction House'tan al ya da farm et: insansılar düşürür; Wool 15-25. seviye, Silk 25-40, Mageweave 40-50, {item:14047} 50 ve üzeri. 60. seviyede 52 ya da daha yüksek seviyeli yaratıkları farm et: daha düşük olanlar gri.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: Thistlefur furbolg'ları yaklaşık dört öldürmede bir düşürür",

	-- Step 14: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Silk: {area:287} ve Alterac'taki Syndicate yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: Syndicate",

	-- Step 15: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Mageweave: güney {zone:1448}'daki Jadefire satyr'ları ve {zone:1446}'teki Dunemaul ogre'ları yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: Jadefire satyr'ları",

	-- Step 16: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: {zone:1423}'deki {area:2266}'de bulunan Scarlet'ler, {zone:1444}'ta {area:2577}'un dışındaki Gordok ogre'ları ve {zone:1451}'taki Twilight kampları yaklaşık üç öldürmede bir düşürür. Altının varsa Auction House daha hızlı.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: {area:2266}'in dışındaki Scarlet'ler",

	-- Step 17: Undercity: Harbinger Balthazad
	-- {area:152} Bulwark · {npc:10879} Harbinger Balthazad · {faction:68} Undercity · {object:36126} Royal Quarter · {quest:5961} The Champion of the Banshee Queen · {npc:11878} Nathanos Blightcaller · {quest:6136} The Corpulent One
	["The level 55 to 60 quests pay in full. First the {area:152}: {npc:10879}, by the {faction:68}'s elevators, sends you there. Lady Sylvanas in the {object:36126} gives {quest:5961}, an introduction to {npc:11878}: {quest:6136}, his last quest here, needs it handed in."] = "55-60. seviye görevler ödülü tam verir. Önce {area:152}: {faction:68}'nin asansörlerinin yanındaki {npc:10879} seni oraya gönderir. {object:36126}'daki Lady Sylvanas, {npc:11878} için bir tanıtım görevi olan {quest:5961} görevini verir: onun buradaki son görevi {quest:6136} için bunu teslim etmiş olman gerekir.",

	-- Step 18: Bulwark: Scarlet Diversions
	-- {area:152} Bulwark · {zone:1422} Western Plaguelands · {npc:10837} High Executor Derrington · {faction:68} Undercity
	["{area:152} is the Forsaken camp on the road from Tirisfal into the {zone:1422}. {npc:10837}'s chain against the Scourge cauldrons is worth about 820 {faction:68} reputation."] = "{area:152}, Tirisfal'dan {zone:1422}'e giden yoldaki Forsaken kampı. {npc:10837}'un Scourge kazanlarına karşı görev zinciri yaklaşık 820 {faction:68} itibarı değerinde.",
	-- {quest:5096} Scarlet Diversions
	["{quest:5096}, +100 (level 53)"] = "{quest:5096}, +100 (53. seviye)",
	-- {object:176088} Scarlet Crusade Forward Camp
	["the {object:176088}"] = "{object:176088}",

	-- Step 19: Bulwark: the cauldrons
	-- {area:152} Bulwark
	["{area:152}: the cauldrons"] = "{area:152}: kazanlar",
	-- {quest:5229} Target: Felstone Field
	["{quest:5229}, +100 (level 53)"] = "{quest:5229}, +100 (53. seviye)",

	-- Step 20: Felstone Field and the Andorhal towers
	-- {area:199} Felstone Field
	["{area:199} and the Andorhal towers"] = "{area:199} ve Andorhal kuleleri",
	-- {npc:11075} Cauldron Lord Bilemaw · {area:199} Felstone Field
	["{npc:11075} guards the cauldron at {area:199}."] = "{npc:11075}, {area:199}'daki kazanı koruyor.",
	-- {object:176361} Scourge Cauldron
	["the {object:176361}"] = "{object:176361}",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["{npc:10902}: use the {item:12815} at the door"] = "{npc:10902}: kapıda {item:12815}'u kullan",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "{item:12815} ile {npc:10902}'ı işaretle",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "{item:12815} ile {npc:10903}'yu işaretle",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "{item:12815} ile {npc:10904}'yi işaretle",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "{item:12815} ile {npc:10905}'u işaretle",

	-- Step 22: Dalson's Tears
	-- {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears
	["{npc:11077} guards the cauldron at {area:200}."] = "{npc:11077}, {area:200}'deki kazanı koruyor.",
	-- {object:177289} Scourge Cauldron
	["the {object:177289}"] = "{object:177289}",

	-- Step 23: Bulwark: the Writhing Haunt
	-- {area:152} Bulwark · {area:202} Writhing Haunt
	["{area:152}: the {area:202}"] = "{area:152}: {area:202}",

	-- Step 24: Writhing Haunt
	-- {npc:11076} Cauldron Lord Razarch · {area:202} Writhing Haunt
	["{npc:11076} guards the cauldron at the {area:202}."] = "{npc:11076}, {area:202}'taki kazanı koruyor.",
	-- {object:176393} Scourge Cauldron
	["the {object:176393}"] = "{object:176393}",

	-- Step 26: Gahrron's Withering
	-- {npc:11078} Cauldron Lord Soulwrath · {area:201} Gahrron's Withering
	["{npc:11078} guards the cauldron at {area:201}."] = "{npc:11078}, {area:201}'deki kazanı koruyor.",
	-- {object:176392} Scourge Cauldron
	["the {object:176392}"] = "{object:176392}",

	-- Step 27: Bulwark: done
	-- {area:152} Bulwark
	["{area:152}: done"] = "{area:152}: tamamlandı",
	-- {area:152} Bulwark · {area:2057} Scholomance · {npc:10136} Chemist Fuely · {faction:68} Undercity · {zone:1448} Felwood · {zone:1449} Un'Goro Crater
	["{area:152} is also where The Key to {area:2057} ends (200), after a longer chain. {npc:10136} in the {faction:68}'s Apothecarium pays about 290 more for oozes from {zone:1448} and {zone:1449}."] = "Daha uzun bir zincirin sonunda The Key to {area:2057} görevi de {area:152}'ta biter (200). {faction:68}'nin Apothecarium'undaki {npc:10136}, {zone:1448} ve {zone:1449}'dan getirilen ooze'lar için yaklaşık 290 daha verir.",

	-- Step 28: Nathanos Blightcaller
	-- {npc:11878} Nathanos Blightcaller · {zone:1423} Eastern Plaguelands · {faction:68} Undercity
	["{npc:11878}, the Ranger Lord, keeps his camp on the western edge of the {zone:1423}. His quests are level 58 to 60 and pay in full: 525 {faction:68} reputation with Sylvanas's introduction."] = "Ranger Lord {npc:11878}'ın kampı {zone:1423}'in batı kenarında. Görevleri 58-60. seviye ve ödülü tam verir: Sylvanas'ın tanıtımıyla 525 {faction:68} itibarı.",

	-- Step 29: Plaguebats, Quel'Lithien Lodge and Corin's Crossing
	-- {area:2276} Quel'Lithien Lodge · {area:2264} Corin's Crossing
	["Plaguebats, {area:2276} and {area:2264}"] = "Plaguebat'lar, {area:2276} ve {area:2264}",
	-- {area:2276} Quel'Lithien Lodge · {item:15847} Quel'Thalas Registry · {area:2268} Light's Hope Chapel · {area:2264} Corin's Crossing · {item:15447} Living Rot
	-- plural, as words: Noxious Plaguebats = {npc:8601} Noxious Plaguebat · Monstrous Plaguebats = {npc:8602} Monstrous Plaguebat
	["Noxious Plaguebats fly in the south of the zone and Monstrous Plaguebats further north-west. {area:2276}, with the {item:15847} inside, is north-west of {area:2268}. The Scourge at {area:2264} drop {item:15447}, which lasts only 10 minutes."] = "Noxious Plaguebats bölgenin güneyinde, Monstrous Plaguebats daha kuzeybatıda uçuyor. İçinde {item:15847} bulunan {area:2276}, {area:2268}'ın kuzeybatısında. {area:2264}'deki Scourge {item:15447} düşürür; bu da yalnızca 10 dakika dayanır.",
	-- {item:15448} Coagulated Rot · {item:15447} Living Rot · {item:15454} Mortar and Pestle
	["{item:15448}: 7 {item:15447} and the {item:15454}"] = "{item:15448}: 7 {item:15447} ve {item:15454}",

	-- Step 30: Nathanos Blightcaller: hand in
	-- {npc:11878} Nathanos Blightcaller
	["{npc:11878}: hand in"] = "{npc:11878}: teslim et",

	-- Step 31: Duskwing and Borelgore
	-- {npc:11897} Duskwing · {npc:11896} Borelgore
	["{npc:11897} and {npc:11896}"] = "{npc:11897} ve {npc:11896}",
	-- {npc:11897} Duskwing · {area:2260} Marris Stead · {npc:11896} Borelgore · {area:2272} Northdale
	["{npc:11897}, an elite bat, roams the fields north of {area:2260}. {npc:11896} paces a long valley west of {area:2272}."] = "Elit bir yarasa olan {npc:11897}, {area:2260}'in kuzeyindeki tarlalarda dolaşıyor. {npc:11896}, {area:2272}'in batısındaki uzun bir vadide volta atıyor.",
	-- {npc:11878} Nathanos Blightcaller · {faction:68} Undercity · {area:2279} Stratholme · {npc:12337} Crimson Courier
	["{npc:11878}: 525 {faction:68} reputation with Sylvanas's introduction. His {area:2279} quests (The {npc:12337}, The Scarlet Oracle, Demetria, Ramstein) need a group."] = "{npc:11878}: Sylvanas'ın tanıtımıyla 525 {faction:68} itibarı. {area:2279} görevleri (The {npc:12337}, The Scarlet Oracle, Demetria, Ramstein) grup gerektirir.",

	-- Step 32: The Spider God (optional chain)
	-- {quest:2936} The Spider God
	["{quest:2936} (optional chain)"] = "{quest:2936} (isteğe bağlı zincir)",
	-- {zone:1425} Hinterlands · {area:272} Tarren Mill · {area:367} Sen'jin Village · {area:978} Zul'Farrak · {faction:68} Undercity · {quest:2937} Summoning Shadra · {quest:2938} Venom to the Undercity · {quest:2933} Venom Bottles
	["Six quests across the {zone:1425}, {area:272}, {area:367}, {area:978} and the {faction:68}: 600 {faction:68} and 225 Darkspear reputation. {quest:2937} and {quest:2938} are level 55 and pay 400 in full at 60; the four before them are level 43 to 45 and pay in full too. Allow about 90 minutes with the travel. The {quest:2933} stand on the tables of the Witherbark village in the west of the {zone:1425}: click one to start."] = "{zone:1425}, {area:272}, {area:367}, {area:978} ve {faction:68} arasında altı görev: 600 {faction:68} ve 225 Darkspear itibarı. {quest:2937} ve {quest:2938} 55. seviye ve 60'ta tam ödülle 400 verir; öncesindeki dördü 43-45. seviye ve onlar da ödülü tam verir. Yolculukla birlikte yaklaşık 90 dakika ayır. {quest:2933}, {zone:1425}'in batısındaki Witherbark köyünün masalarında duruyor: başlamak için birine tıkla.",

	-- Step 34: Shadra'Alor: an Undamaged Venom Sac
	-- {area:353} Shadra'Alor · {quest:2934} Undamaged Venom Sac
	["{area:353}: an {quest:2934}"] = "{area:353}: bir {quest:2934}",
	-- {area:353} Shadra'Alor · {zone:1425} Hinterlands
	-- plural, as words: Witherbark Broodguards = {npc:2686} Witherbark Broodguard
	["The Witherbark Broodguards crawl around {area:353} in the south-west of the {zone:1425}; about one in ten carries an undamaged sac."] = "Witherbark Broodguards, {zone:1425}'in güneybatısındaki {area:353} çevresinde dolaşıyor; yaklaşık onda birinde hasarsız bir kese var.",
	-- {quest:2934} Undamaged Venom Sac
	-- plural, as words: Witherbark Broodguards = {npc:2686} Witherbark Broodguard
	["{quest:2934}, from Witherbark Broodguards"] = "{quest:2934}, Witherbark Broodguard'lardan",

	-- Step 35: Tarren Mill, then Sen'jin Village
	-- {area:272} Tarren Mill · {area:367} Sen'jin Village
	["{area:272}, then {area:367}"] = "{area:272}, sonra {area:367}",
	-- {quest:2935} Consult Master Gadrin
	["{quest:2935}, +75 Darkspear"] = "{quest:2935}, +75 Darkspear",
	-- {npc:3188} Master Gadrin · {area:367} Sen'jin Village
	["{npc:3188}, in {area:367}"] = "{npc:3188}, {area:367}'de",
	-- {quest:2936} The Spider God
	["{quest:2936}, +150 Darkspear"] = "{quest:2936}, +150 Darkspear",

	-- Step 36: Zul'Farrak: the Tablet of Theka
	-- {area:978} Zul'Farrak · {object:142715} Tablet of Theka
	["{area:978}: the {object:142715}"] = "{area:978}: {object:142715}",
	-- {area:978} Zul'Farrak · {zone:1446} Tanaris · {npc:7272} Theka the Martyr · {object:142715} Tablet of Theka
	["{area:978} is a level 44 to 54 dungeon in northern {zone:1446}; a level 60 can clear the way alone, or bring a group. {npc:7272}, an elite troll, guards his tomb and the {object:142715} in the instance."] = "{area:978}, kuzey {zone:1446}'te 44-54. seviye bir zindan; 60. seviyedeki biri yolu tek başına temizleyebilir, ya da bir grup getir. Elit bir troll olan {npc:7272}, zindanda mezarını ve {object:142715}'yı koruyor.",
	-- {object:142715} Tablet of Theka
	["read the {object:142715}"] = "{object:142715}'yı oku",

	-- Step 38: Shadra'Alor: Shadra
	-- {npc:2707} Shadra
	["{npc:2707}, an elite level 55 spider, always drops her venom."] = "Elit, 55. seviye bir örümcek olan {npc:2707} zehrini her seferinde düşürür.",
	-- {item:9324} Shadra's Venom · {npc:2707} Shadra
	["{item:9324}, from {npc:2707}"] = "{item:9324}, {npc:2707}'dan",

	-- Step 39: Tarren Mill and the Undercity
	-- {area:272} Tarren Mill · {faction:68} Undercity
	["{area:272} and the {faction:68}"] = "{area:272} ve {faction:68}",
	-- {npc:2055} Master Apothecary Faranell
	["{npc:2055}, in the Apothecarium"] = "{npc:2055}, Apothecarium'da",

	-- Step 40: Additional Runecloth to Honored
	-- {quest:7819} Additional Runecloth
	["{quest:7819} to Honored"] = "Honored'a kadar {quest:7819}",
	-- {quest:7819} Additional Runecloth · {item:14047} Runecloth
	["{quest:7819}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (an Undead starts at Friendly 1,000: 100 hand-ins; every other race starts at Neutral 500 and first needs 50 hand-ins, 1,000 {item:14047}, to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7819}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. Friendly'den Honored'a 6.000: 120 teslim, 2.400 {item:14047}, görevlerden aldığın itibar bundan düşülür (bir Undead Friendly 1.000'den başlar: 100 teslim; diğer bütün ırklar Neutral 500'den başlar ve Friendly'ye ulaşmak için önce 50 teslim, yani 1.000 {item:14047} gerekir). Üzerindeki her 20'yi art arda teslim et.",

	-- Step 41: Additional Runecloth to Revered
	-- {quest:7819} Additional Runecloth
	["{quest:7819} to Revered"] = "Revered'a kadar {quest:7819}",
	-- {item:14047} Runecloth · {item:12358} Darkstone Tablet · {area:1584} Blackrock Depths
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}. The {item:12358} ({area:1584}) pays 150 in full."] = "Honored'dan Revered'a 12.000: 240 teslim, 4.800 {item:14047}. {item:12358} ({area:1584}) tam ödülle 150 verir.",

	-- Step 42: Additional Runecloth to Exalted
	-- {quest:7819} Additional Runecloth
	["{quest:7819} to Exalted"] = "Exalted'a kadar {quest:7819}",
	-- {item:14047} Runecloth · {npc:4731} Zachariah Post · {area:159} Brill
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. For The Horde! (Rend's head) and The Lord of Blackrock (Nefarian's head) pay 200 to every Horde city. At Exalted, {npc:4731} in {area:159} sells the skeletal horses to every Horde race: 20 gold for a level 40 horse, 200 gold for a level 60 warhorse (Forever's prices); in Classic other races needed Exalted to buy them."] = "Revered'dan Exalted'a 21.000: 420 teslim, 8.400 {item:14047}. For The Horde! (Rend'in kafası) ve The Lord of Blackrock (Nefarian'ın kafası) her Horde şehrine 200 verir. Exalted'da {area:159}'deki {npc:4731} iskelet atları her Horde ırkına satar: 40. seviyede bir at için 20 altın, 60. seviyede bir savaş atı için 200 altın (Forever'ın fiyatları); Classic'te diğer ırkların bunları alabilmesi için Exalted gerekiyordu.",
	-- {npc:4731} Zachariah Post
	["{npc:4731}: the skeletal horses"] = "{npc:4731}: iskelet atlar",
}
