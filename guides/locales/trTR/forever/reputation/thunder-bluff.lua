-- Turkish (trTR): the guide forever/reputation/thunder-bluff (forever/reputation/thunder-bluff.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Thunder Bluff Reputation"] = "Thunder Bluff itibarı",
	-- {zone:1412} Mulgore · {zone:1452} Winterspring · {item:11040} Morrowgrain · {item:14047} Runecloth
	["{zone:1412} quests while you level, {zone:1452} quests and {item:11040} from 55, then {item:14047} to Exalted."] = "Seviye atlarken {zone:1412} görevleri, 55'ten itibaren {zone:1452} görevleri ve {item:11040}, sonra Exalted'a kadar {item:14047}.",
	-- {faction:81} Thunder Bluff
	["Exalted with {faction:81}"] = "{faction:81} ile Exalted",

	-- Step 1: Thunder Bluff: how it works
	-- {faction:81} Thunder Bluff
	["{faction:81}: how it works"] = "{faction:81}: nasıl işler",
	-- {faction:81} Thunder Bluff · {item:11040} Morrowgrain · {npc:14728} Rumstag Proudstrider · {quest:7825} Additional Runecloth · {item:14047} Runecloth · {zone:1454} Orgrimmar · {zone:1458} Undercity · {zone:1412} Mulgore · {area:378} Camp Taurajo · {zone:1441} Thousand Needles
	["{faction:81} reputation comes from quests, {item:11040} and cloth. {npc:14728}, the cloth quartermaster, stands on the central rise among the leatherworkers' and tailors' tents. He takes four one-time donations of 60 cloth (150 each) and then {quest:7825}, 20 {item:14047} for 50, as often as you like. Every point you earn with {faction:81} also gives a quarter as much to {zone:1454}, the {zone:1458} and the Darkspear Trolls. While you level, do {faction:81}'s quests within 5 levels of them: {zone:1412} at 1 to 12, {area:378} and the Crossroads at 13 to 22, {zone:1441} at 25 to 30. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored Thunder Bluff's merchants sell to you for 10% less (the Classic rule), the kodo vendor included; at Exalted other races can buy the kodos: 20 gold for a level 40 kodo, 200 gold for a great kodo at level 60, once you have mount training. {faction:81} has no tabard or other reward."] = "{faction:81} itibarı görevlerden, {item:11040}'den ve kumaştan gelir. Kumaş levazımcısı {npc:14728}, merkez tepede deri işçilerinin ve terzilerin çadırları arasında duruyor. Dört kez tek seferlik 60 kumaş bağışı alır (her biri 150), ardından {quest:7825}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. {faction:81} ile kazandığın her puan {zone:1454}, {zone:1458} ve Darkspear Trolls itibarına da dörtte biri kadar ekler. Seviye atlarken {faction:81} görevlerini, görevle aranızda en fazla 5 seviye fark varken yap: {zone:1412} 1-12, {area:378} ve Crossroads 13-22, {zone:1441} 25-30. Diplomat adlı Legacy perk'i %10'a kadar ek itibar sağlar. Ödüller: Honored'da Thunder Bluff satıcıları sana %10 daha ucuza satar (Classic kuralı), kodo satıcısı da dahil; Exalted'da diğer ırklar da kodo satın alabilir: binek eğitimin varsa 40. seviyede bir kodo için 20 altın, 60. seviyede büyük kodo için 200 altın. {faction:81}'ın tabard'ı ya da başka bir ödülü yok.",
	["his donations are handed in from his window and never enter the log"] = "bağışları onun penceresinden teslim edilir ve görev günlüğüne hiç girmez",

	-- Step 2: Camp Narache (optional hub)
	-- {area:221} Camp Narache
	["{area:221} (optional hub)"] = "{area:221} (isteğe bağlı merkez)",
	-- {area:221} Camp Narache · {zone:1412} Mulgore · {faction:81} Thunder Bluff · {npc:2980} Grull Hawkwind · {npc:2981} Chief Hawkwind · {npc:3209} Brave Windfeather
	["Forever pays these old quests in full at any level. {area:221}, at the south end of {zone:1412}: about 1,100 {faction:81} reputation in 25 minutes. Starting-zone quests give the other cities no share. {npc:2980} and {npc:2981} stand in the camp, {npc:3209} at its edge."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {zone:1412}'un güney ucundaki {area:221}: 25 dakikada yaklaşık 1.100 {faction:81} itibarı. Başlangıç bölgesi görevleri diğer şehirlere pay vermez. {npc:2980} ve {npc:2981} kampta, {npc:3209} kampın kenarında duruyor.",

	-- Step 3: Greatmother Hawkwind and the plains
	-- {npc:2991} Greatmother Hawkwind
	["{npc:2991} and the plains"] = "{npc:2991} ve ovalar",
	-- {npc:2991} Greatmother Hawkwind
	["{npc:2991}'s tent is south-east of the camp; the water pitcher stands at the well beside it. Plainstriders graze all around."] = "{npc:2991}'in çadırı kampın güneydoğusunda; su testisi hemen yanındaki kuyunun başında duruyor. Plainstrider'lar her yanda otluyor.",

	-- Step 4: Camp Narache: hand in
	-- {area:221} Camp Narache
	["{area:221}: hand in"] = "{area:221}: teslim et",

	-- Step 5: Seer Graytongue and the cougars
	-- {npc:2982} Seer Graytongue
	["{npc:2982} and the cougars"] = "{npc:2982} ve pumalar",
	-- {npc:2982} Seer Graytongue
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:2982} sits on the hill south of the camp; the Mountain Cougars live in those hills."] = "{npc:2982} kampın güneyindeki tepede oturuyor; Mountain Cougars o tepelerde yaşıyor.",

	-- Step 6: Camp Narache: the Battleboars
	-- {area:221} Camp Narache
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["{area:221}: the Battleboars"] = "{area:221}: Battleboar'lar",

	-- Step 7: Brambleblade Ravine
	-- {quest:780} The Battleboars · {npc:8554} Chief Sharptusk Thornmantle · {area:358} Brambleblade Ravine · {item:4851} Dirt-stained Map · {quest:781} Attack on Camp Narache
	["{quest:780} graze east of the camp; the Bristleback quilboar and {npc:8554} hold {area:358} beyond them. A {item:4851} lies in the ravine: reading it starts {quest:781}."] = "{quest:780} kampın doğusunda otluyor; onların ötesindeki {area:358} vadisini Bristleback quilboar'ları ve {npc:8554} tutuyor. Vadide bir {item:4851} duruyor: okuyunca {quest:781} görevi başlar.",

	-- Step 8: Camp Narache: last hand-in
	-- {area:221} Camp Narache
	["{area:221}: last hand-in"] = "{area:221}: son teslim",
	-- {quest:763} Rites of the Earthmother · {npc:2993} Baine Bloodhoof
	["{quest:763}, +75: to {npc:2993}"] = "{quest:763}, +75: {npc:2993}'a",

	-- Step 10: Bloodhoof Village (optional hub)
	-- {area:222} Bloodhoof Village
	["{area:222} (optional hub)"] = "{area:222} (isteğe bağlı merkez)",
	-- {area:222} Bloodhoof Village · {zone:1412} Mulgore · {faction:81} Thunder Bluff · {npc:2993} Baine Bloodhoof · {npc:2947} Harken Windtotem · {npc:2985} Ruul Eagletalon · {npc:3222} Brave Wildrunner · {npc:2988} Morin Cloudstalker
	["Forever pays these old quests in full at any level. {area:222} and eastern {zone:1412}: about 1,000 {faction:81} reputation in 45 minutes. {npc:2993} stands in the middle of the village; {npc:2947}, {npc:2985} and {npc:3222} close by; {npc:2988} waits east of the village by the road."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:222} ve doğu {zone:1412}: 45 dakikada yaklaşık 1.000 {faction:81} itibarı. {npc:2993} köyün ortasında duruyor; {npc:2947}, {npc:2985} ve {npc:3222} yakınlarda; {npc:2988} köyün doğusunda, yolun kenarında bekliyor.",

	-- Step 11: Eastern Mulgore
	-- {zone:1412} Mulgore
	["Eastern {zone:1412}"] = "Doğu {zone:1412}",
	-- {quest:99079} Longwalker Malah · {object:2908} Sealed Supply Crate
	["{quest:99079} waits by the eastern border. The {object:2908} of the ravaged caravan lies north-east of the village: open it to start the next quest."] = "{quest:99079} doğu sınırının yanında bekliyor. Yağmalanmış kervandan kalan {object:2908} köyün kuzeydoğusunda duruyor: sonraki görevi başlatmak için onu aç.",
	-- {object:2908} Sealed Supply Crate
	["the {object:2908}"] = "{object:2908}",

	-- Step 12: Bloodhoof Village: hand in
	-- {area:222} Bloodhoof Village
	["{area:222}: hand in"] = "{area:222}: teslim et",

	-- Step 13: The mine, the centaurs and the plains
	["The mine, the centaurs and the plains"] = "Maden, centaur'lar ve ovalar",
	-- {quest:765} Supervisor Fizsprocket · {item:281031} Mulgore Expansion Plans · {quest:98424} Fizsprocket's Notes · {zone:1412} Mulgore
	["Back to the mine for the workers, supervisors and {quest:765} in the back: his {item:281031} start {quest:98424}, and its other pages lie inside the mine. The Galak centaurs and Herak camp east of the village. Swoops fly all over {zone:1412}; the Windfury harpies roost south-east of the village; the Palemane gnolls camp west of it."] = "İşçiler, ustabaşılar ve arkadaki {quest:765} için madene geri dön: onun {item:281031} eşyası {quest:98424} görevini başlatır, diğer sayfaları da madenin içinde duruyor. Galak centaur'ları ve Herak köyün doğusunda kamp kurmuş. Swoop'lar {zone:1412}'un her yanında uçuyor; Windfury harpy'leri köyün güneydoğusunda tünüyor; Palemane gnoll'ları köyün batısında kamp kurmuş.",
	-- {item:281031} Mulgore Expansion Plans · {quest:765} Supervisor Fizsprocket
	["{item:281031}, from {quest:765}"] = "{item:281031}, {quest:765}'ten",
	-- {item:281035} Shredder Operation Instructions
	["{item:281035}, inside the mine"] = "{item:281035}, madenin içinde",

	-- Step 14: Morin Cloudstalker
	-- {quest:98427} Ceasing Operations · {quest:98424} Fizsprocket's Notes
	["{quest:98427}, +150: needs {quest:98424}"] = "{quest:98427}, +150: {quest:98424} görevi gerekir",

	-- Step 15: The Venture Co. Mine: the Clearcutter
	-- {area:360} The Venture Co. Mine
	["{area:360}: the Clearcutter"] = "{area:360}: Clearcutter",
	-- {npc:272173} Venture Co. Clearclutter · {quest:98427} Ceasing Operations
	["The elite shredder {npc:272173} works deep inside the mine, beyond where Fizsprocket stood: its key is for {quest:98427}."] = "Elit shredder {npc:272173}, madenin derinlerinde, Fizsprocket'in durduğu yerin ötesinde çalışıyor: düşürdüğü anahtar {quest:98427} görevi için gerekli.",

	-- Step 16: Bloodhoof Village: last hand-in
	-- {area:222} Bloodhoof Village
	["{area:222}: last hand-in"] = "{area:222}: son teslim",
	-- {quest:99082} The High Chieftain · {npc:3057} Cairne Bloodhoof · {faction:81} Thunder Bluff
	["{quest:99082}, +10: to {npc:3057} in {faction:81}"] = "{quest:99082}, +10: {faction:81}'taki {npc:3057}'a",

	-- Step 18: Gloomrise (optional hub)
	-- {area:17044} Gloomrise
	["{area:17044} (optional hub)"] = "{area:17044} (isteğe bağlı merkez)",
	-- {area:17045} Skywatcher Plateau · {faction:81} Thunder Bluff · {zone:1454} Orgrimmar · {npc:259118} Muln Earthfury · {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem
	["Forever pays these old quests in full at any level. The Earthen Ring camp on the {area:17045}, north-west of {faction:81}: 300 {faction:81} reputation in 20 minutes, plus 100 each for {zone:1454} and the Darkspear Trolls and 450 Earthen Ring. {npc:259118}, {npc:264074} and {npc:264072} stand in the camp."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {faction:81}'ın kuzeybatısındaki {area:17045} platosunda bulunan Earthen Ring kampı: 20 dakikada 300 {faction:81} itibarı, ayrıca {zone:1454} ve Darkspear Trolls için 100'er itibar ve 450 Earthen Ring itibarı. {npc:259118}, {npc:264074} ve {npc:264072} kampta duruyor.",
	-- {npc:259118} Muln Earthfury · {quest:96259} Defending the Dead · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96259}, +100 ({quest:96261} comes once it is handed in)"] = "{npc:259118}: {quest:96259}, +100 ({quest:96261} görevi bu teslim edilince gelir)",
	-- {npc:264074} Mazu'kon · {quest:96241} Talkin' bout Toxins, Mon
	["{npc:264074}: {quest:96241} (Darkspear +100)"] = "{npc:264074}: {quest:96241} (Darkspear +100)",

	-- Step 19: Gloomrise
	-- {area:17044} Gloomrise · {faction:81} Thunder Bluff · {npc:264082} Broodmother Valraxx · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{area:17044} is the tauren burial ground north of {faction:81}. {npc:264082} is at its heart, and her body carries a {item:273658} that starts {quest:96294}."] = "{area:17044}, {faction:81}'ın kuzeyindeki tauren mezarlığı. {npc:264082} tam ortasında; cesedinde {quest:96294} görevini başlatan bir {item:273658} var.",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}, Gloomrise Spinner'lardan",

	-- Step 20: The Skywatcher camp: hand in
	["The Skywatcher camp: hand in"] = "Skywatcher kampı: teslim et",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118}, {quest:96261} görevini ancak {quest:96259} teslim edildikten sonra verir.",

	-- Step 21: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise
	["{npc:264082}, at the heart of {area:17044}"] = "{npc:264082}, {area:17044}'ın tam ortasında",

	-- Step 23: Rumstag Proudstrider: A Donation of Wool
	-- {npc:14728} Rumstag Proudstrider · {item:14047} Runecloth · {quest:7825} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14728} offers the {item:14047} donation, and {quest:7825} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Buradan sonrası kumaş. {npc:14728} {item:14047} bağışını teklif etmeden önce Wool, Silk ve Mageweave'in hepsi teslim edilmiş olmalı; {quest:7825} için de {item:14047} bağışı gerekir. Kumaşı Auction House'tan al ya da farm et: insansılar düşürür; Wool 15-25. seviye, Silk 25-40, Mageweave 40-50, {item:14047} 50 ve üzeri. 60. seviyede 52 ya da daha yüksek seviyeli yaratıkları farm et: daha düşük olanlar gri.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: Thistlefur furbolg'ları yaklaşık dört öldürmede bir düşürür",

	-- Step 24: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Silk: {area:287} ve Alterac'taki Syndicate yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: Syndicate",

	-- Step 25: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Mageweave: güney {zone:1448}'daki Jadefire satyr'ları ve {zone:1446}'teki Dunemaul ogre'ları yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: Jadefire satyr'ları",

	-- Step 26: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: {zone:1423}'deki {area:2266}'de bulunan Scarlet'ler, {zone:1444}'ta {area:2577}'un dışındaki Gordok ogre'ları ve {zone:1451}'taki Twilight kampları yaklaşık üç öldürmede bir düşürür. Altının varsa Auction House daha hızlı.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: {area:2266}'in dışındaki Scarlet'ler",

	-- Step 27: Everlook: Storm Shadowhoof
	-- {npc:10303} Storm Shadowhoof · {faction:81} Thunder Bluff · {npc:10806} Ursius · {area:2255} Everlook
	["{npc:10303}'s four quests are level 56 to 60, so they pay in full: 400 {faction:81} reputation. {npc:10806}, an elite bear, walks a loop over the four hills north of {area:2255}: wait on a hilltop for him."] = "{npc:10303}'un dört görevi 56-60. seviye, bu yüzden ödülü tam verir: 400 {faction:81} itibarı. Elit bir ayı olan {npc:10806}, {area:2255}'un kuzeyindeki dört tepenin üzerinde bir tur atıyor: onu bir tepenin üstünde bekle.",
	-- {npc:10806} Ursius
	["{npc:10806}, elite"] = "{npc:10806}, elit",

	-- Step 28: Brumeran and Shy-Rotam
	-- {npc:10807} Brumeran · {quest:5056} Shy-Rotam
	["{npc:10807} and {quest:5056}"] = "{npc:10807} ve {quest:5056}",
	-- {npc:10807} Brumeran · {area:2255} Everlook · {quest:5056} Shy-Rotam · {item:12733} Sacred Frostsaber Meat · {object:103819} Stone of Shy-Rotam · {npc:10306} Trull Failbane · {zone:1454} Orgrimmar · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets · {faction:81} Thunder Bluff
	["{npc:10807}, an elite chimera, spawns south of {area:2255}. For {quest:5056}, kill frostsabers north of {area:2255} until one drops {item:12733} (about one in ten), then use the meat at the {object:103819}, far to the north, and kill the great cat that comes. If you have done {npc:10306}'s Wild Guardians quests (the {zone:1454} guide), the Crazed, Moontouched and Berserk owlbeasts around {area:2255} sometimes drop a {item:12558}: it starts {quest:4882}, 50 {zone:1454} and then 100 {faction:81} reputation in full."] = "Elit bir chimera olan {npc:10807}, {area:2255}'un güneyinde doğar. {quest:5056} için {area:2255}'un kuzeyindeki frostsaber'ları, biri {item:12733} düşürene kadar öldür (yaklaşık onda bir), sonra eti çok kuzeydeki {object:103819}'da kullan ve gelen büyük kediyi öldür. {npc:10306}'in Wild Guardians görevlerini yaptıysan ({zone:1454} rehberi), {area:2255} çevresindeki Crazed, Moontouched ve Berserk owlbeast'ler bazen {item:12558} düşürür: {quest:4882} görevini başlatır; tam ödülle önce 50 {zone:1454}, sonra 100 {faction:81} itibarı.",
	-- {npc:10807} Brumeran
	["{npc:10807}, elite"] = "{npc:10807}, elit",
	-- {item:12733} Sacred Frostsaber Meat
	["{item:12733}, from the frostsabers"] = "{item:12733}, frostsaber'lardan",
	-- {object:103819} Stone of Shy-Rotam · {quest:5056} Shy-Rotam
	["At the {object:103819}: summons {quest:5056}"] = "{object:103819} yanında: {quest:5056} çağırılır",

	-- Step 29: Bloodvenom Post: Trull Failbane
	-- {npc:10306} Trull Failbane · {area:1997} Bloodvenom Post · {zone:1452} Winterspring
	["{npc:10306} stands at {area:1997}, through the Timbermaw tunnel south of {zone:1452}."] = "{npc:10306}, {zone:1452}'in güneyindeki Timbermaw tünelinden geçince, {area:1997}'ta duruyor.",
	-- {quest:4882} Guarding Secrets · {npc:5770} Nara Wildmane · {faction:81} Thunder Bluff
	["{quest:4882}, +100: to {npc:5770} in {faction:81}"] = "{quest:4882}, +100: {faction:81}'taki {npc:5770}'e",

	-- Step 31: Thunder Bluff: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770}, {area:1639}'da, {npc:5769}'in yanında duruyor.",

	-- Step 32: Morrowgrain (optional)
	-- {item:11040} Morrowgrain
	["{item:11040} (optional)"] = "{item:11040} (isteğe bağlı)",
	-- {quest:3804} Morrowgrain to Thunder Bluff · {item:11040} Morrowgrain · {item:11020} Evergreen Pouch · {quest:3761} Un'Goro Soil · {npc:6746} Innkeeper Pala · {npc:5769} Arch Druid Hamuul Runetotem · {area:1639} Elder Rise
	["{quest:3804} takes 10 {item:11040} for 50, as often as you like, and pays in full at 60, but it is slow: the {item:11020} grows one casing every 10 minutes and a casing holds about one {item:11040} on average, so each hand-in takes about 90 minutes of waiting, 18 {quest:3761} and 9 seed packets (90 silver). It runs beside whatever else you do: a little over 30 reputation an hour. The chain before it is level 50. {npc:6746} sends you to {npc:5769} on {area:1639}; he wants 20 {quest:3761}."] = "{quest:3804} görevi 50 itibar karşılığında 10 {item:11040} alır; istediğin kadar tekrarlayabilirsin ve 60'ta da ödülü tam verir, ama yavaştır: {item:11020} her 10 dakikada bir kabuk yetiştirir ve bir kabuktan ortalama yaklaşık bir {item:11040} çıkar; yani her teslim yaklaşık 90 dakika bekleme, 18 {quest:3761} ve 9 tohum paketi (90 gümüş) demek. Sen başka işlerle uğraşırken arka planda ilerler: saatte 30'un biraz üzerinde itibar. Öncesindeki zincir 50. seviye. {npc:6746} seni {area:1639}'daki {npc:5769}'e gönderir; o da 20 {quest:3761} istiyor.",

	-- Step 33: Un'Goro Crater: Un'Goro Soil
	-- {quest:3761} Un'Goro Soil · {item:11040} Morrowgrain
	["Nearly every beast, plant and silithid in the crater drops {quest:3761}, about one kill in three (the Bloodpetals and the Gorishi wasps about one in two), and the dirt mounds give it too. Take far more than 20: every casing uses 2, about 18 for each {item:11040} hand-in."] = "Kraterdeki neredeyse her hayvan, bitki ve silithid {quest:3761} düşürür, yaklaşık üç öldürmede bir (Bloodpetal'lar ve Gorishi eşek arıları yaklaşık iki öldürmede bir); toprak tümsekleri de verir. 20'den çok daha fazlasını al: her kabuk 2 tane kullanır, her {item:11040} teslimi için yaklaşık 18.",

	-- Step 34: Thunder Bluff: Morrowgrain Research
	-- {npc:9076} Ghede · {item:11020} Evergreen Pouch · {item:11024} Evergreen Herb Casing · {quest:3761} Un'Goro Soil · {item:11040} Morrowgrain
	["{npc:9076} takes the soil. The {item:11020} grows an {item:11024} from a seed packet and 2 {quest:3761} once every 10 minutes, and about one casing in three holds 1 to 5 {item:11040}, the rest common herbs."] = "Toprağı {npc:9076} alır. {item:11020} 10 dakikada bir, bir tohum paketi ve 2 {quest:3761} ile bir {item:11024} yetiştirir; yaklaşık üç kılıftan birinden 1 ila 5 {item:11040} çıkar, gerisinden sıradan bitkiler.",
	-- {item:11020} Evergreen Pouch
	["{item:11020}, 1 gold"] = "{item:11020}, 1 altın",
	-- {item:11022} Packet of Tharlendris Seeds
	["{item:11022}, 10 silver each"] = "{item:11022}, tanesi 10 gümüş",

	-- Step 35: Morrowgrain as you go
	-- {item:11040} Morrowgrain
	["{item:11040} as you go"] = "Yol boyunca {item:11040}",
	-- {item:11040} Morrowgrain · {npc:9087} Bashana Runetotem
	["{item:11040}: use the pouch every 10 minutes and open the casings; {npc:9087} takes it"] = "{item:11040}: keseyi her 10 dakikada bir kullan ve kabukları aç; {npc:9087} alır",

	-- Step 36: Bashana Runetotem: Morrowgrain Research
	-- {npc:9087} Bashana Runetotem · {area:1639} Elder Rise · {item:11040} Morrowgrain
	["{npc:9087} stands on {area:1639}. If your 10 {item:11040} are not ready yet, skip this step and go on with the cloth: the cloth steps below list the {item:11040} hand-in too."] = "{npc:9087}, {area:1639}'da duruyor. 10 {item:11040}'in henüz hazır değilse bu adımı atla ve kumaşla devam et: aşağıdaki kumaş adımlarında {item:11040} teslimi de yer alıyor.",

	-- Step 37: Additional Runecloth to Honored
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Honored"] = "Honored'a kadar {quest:7825}",
	-- {quest:7825} Additional Runecloth · {item:14047} Runecloth
	["{quest:7825}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (a tauren starts at Friendly 1,000: 100 hand-ins; an Undead at Neutral 500 first needs 50 more to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7825}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. Friendly'den Honored'a 6.000: 120 teslim, 2.400 {item:14047}, görevlerden aldığın itibar bundan düşülür (bir tauren Friendly 1.000'den başlar: 100 teslim; Neutral 500'den başlayan bir Undead'in Friendly'ye ulaşmak için önce 50 teslim daha yapması gerekir). Üzerinde kaç tane 20'lik varsa hepsini art arda teslim et.",
	-- {item:11040} Morrowgrain · {npc:9087} Bashana Runetotem
	["{item:11040}, if you grow it: {npc:9087} takes it"] = "{item:11040}, yetiştiriyorsan: {npc:9087} alır",

	-- Step 38: Additional Runecloth to Revered
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Revered"] = "Revered'a kadar {quest:7825}",
	-- {item:14047} Runecloth · {item:11040} Morrowgrain · {area:1584} Blackrock Depths · {area:340} Kargath · {npc:9017} Lord Incendius
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}, fewer if you also hand in {item:11040}. {area:1584} pays too: Disharmony of Flame and Disharmony of Fire from Thunderheart at {area:340} ({npc:9017}, 150 in full)."] = "Honored'dan Revered'a 12.000: 240 teslim, 4.800 {item:14047}; {item:11040} de teslim edersen daha az. {area:1584} de itibar verir: {area:340}'taki Thunderheart'tan Disharmony of Flame ve Disharmony of Fire ({npc:9017}, tam ödülle 150).",
	-- {item:11040} Morrowgrain
	["{item:11040}, if you grow it"] = "{item:11040}, yetiştiriyorsan",

	-- Step 39: Additional Runecloth to Exalted
	-- {quest:7825} Additional Runecloth
	["{quest:7825} to Exalted"] = "Exalted'a kadar {quest:7825}",
	-- {item:14047} Runecloth · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. For The Horde! (Rend's head) and The Lord of Blackrock (Nefarian's head) pay 200 to every Horde city. At Exalted, {npc:3685} in {area:222} sells the kodos to every Horde race: 20 gold for a level 40 kodo, 200 gold for a great kodo at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "Revered'dan Exalted'a 21.000: 420 teslim, 8.400 {item:14047}. For The Horde! (Rend'in kafası) ve The Lord of Blackrock (Nefarian'ın kafası) her Horde şehrine 200 verir. Exalted'da {area:222} köyündeki {npc:3685} kodoları her Horde ırkına satar: 40. seviyede bir kodo için 20 altın, 60. seviyede büyük kodo için 200 altın (Forever'ın fiyatları); Classic'te diğer ırkların bunları alabilmesi için Exalted gerekiyordu.",
	-- {npc:3685} Harb Clawhoof
	["{npc:3685}: the kodos"] = "{npc:3685}: kodolar",
}
