-- Turkish (trTR): the guide forever/horde/50-60/05-eastern-plaguelands (forever/horde/50-60/05-eastern-plaguelands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1448} Felwood
	["Western & {zone:1423} & {zone:1448}"] = "Western & {zone:1423} & {zone:1448}",
	-- {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood · {zone:1452} Winterspring
	-- was: ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152} ve iki Plaguelands, ardından {zone:1448} ve {zone:1452}."
	["{area:152} and both Plaguelands, then {area:1237}, {zone:1448} and {zone:1452}."] = "",

	-- Step 1: The Bulwark
	-- {area:199} Felstone Field · {area:152} The Bulwark · {npc:11055} Shadow Priestess Vandis
	["Back west along the road from {area:199} to the {area:152}: {npc:11055} takes the cauldron's report."] = "{area:199}'den yol boyunca batıya, {area:152}'a geri dön: kazanın raporunu {npc:11055} alır.",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: his termites are in {area:2627}, later in this guide"] = "{npc:11615}: termitleri {area:2627}'de, bu rehberin ilerisinde",

	-- Step 2: Dalson's Tears
	-- {area:199} Felstone Field · {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears
	["East along the road past {area:199}, {npc:11077} carries the key to the cauldron at {area:200}."] = "Yoldan doğuya, {area:199}'ı geçince {area:200}'daki kazanın anahtarını {npc:11077} taşır.",

	-- Step 4: Dalson's Tears farmhouse
	-- {area:200} Dalson's Tears
	["{area:200} farmhouse"] = "{area:200} çiftlik evi",
	-- {area:200} Dalson's Tears · {npc:10816} Wandering Skeleton · {npc:10836} Farmer Dalson
	["While at {area:200}, the diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} (55) carries the outhouse key; {npc:10836} (56) comes out when you open the outhouse and carries the cabinet key."] = "",

	-- Step 6: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152}."] = "Batıya, {area:152}'a.",

	-- Step 7: Mulgris Deepriver
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Rotanın buraya önceki ziyaretinde bunu kaçırdın: şimdi ilk sırada. Kısa sürer ve sonraki görevleri açar.",
	["Inside"] = "İçeride",

	-- Step 10: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} The Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Ride east past {area:200} to the {area:202} farmhouse: {npc:10739} waits inside, and his bears roam the hills north and east of it. Leave {npc:11076} (56) until after Andorhal."] = "",

	-- Step 11: Diseased Grizzlies
	["Diseased Grizzlies"] = "Diseased Grizzlies",
	["Careful: the grizzlies are 55-56: pull them one at a time."] = "Dikkat: grizzly'ler 55-56: onları tek tek çek.",

	-- Step 12: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{npc:10739}: {quest:4987}, for {npc:5770} in {zone:1456} later in this guide"] = "",

	-- Step 13: Sorrow Hill
	-- {area:202} The Writhing Haunt · {area:197} Sorrow Hill · {npc:10927} Marlene Redpath · {npc:10926} Pamela Redpath · {area:2262} Darrowshire
	["Ride south from the {area:202} to {area:197}: {npc:10927} stands upstairs in the house by the road and sends you across the bridge to {npc:10926} in {area:2262}."] = "",
	-- {npc:10927} Marlene Redpath
	["{npc:10927}, upstairs"] = "{npc:10927}, üst katta",

	-- Step 14: Pamela Redpath
	-- {zone:1423} Eastern Plaguelands · {area:2262} Darrowshire · {npc:10926} Pamela Redpath
	["Cross the Thondroril bridge east into the {zone:1423} and follow the southern edge to {area:2262}: {npc:10926}'s ghost stands in the ruins."] = "",

	-- Step 15: Pamela's Doll
	-- {npc:10926} Pamela Redpath
	["The doll's head and its two sides are in the houses around {npc:10926}."] = "Bebeğin kafası ve iki yan parçası {npc:10926} çevresindeki evlerde.",

	-- Step 16: Pamela Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["a message for {npc:11063} at {area:2268}"] = "{area:2268}'daki {npc:11063} için bir mesaj",

	-- Step 17: Sorrow Hill
	-- {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {npc:10936} Joseph Redpath
	["Ride back west across the bridge to {npc:10927} at {area:197}; {npc:10936}'s monument is in the graveyard behind her house."] = "",

	-- Step 18: Andorhal watchtowers and silos
	["Andorhal watchtowers and silos"] = "Andorhal gözetleme kuleleri ve siloları",
	-- {npc:10667} Chromie · {quest:4971} A Matter of Time · {quest:5154} The Annals of Darrowshire · {item:12815} Beacon Torch · {npc:10996} Fallen Hero
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord
	["Ride north-west into Andorhal: {npc:10667} waits upstairs in the ruined inn on the west side of town. Turn in Joseph's monument and take both {quest:4971} and {quest:5154}, then mark the four towers with the {item:12815} and summon Temporal Parasites (55-57) by the northern silos.\nCareful: a {npc:10996} (58-59 elite) can stand north of the town hall; keep to the south-west doorway for the Annals. Skeletal Warlords (56-57 elites) stand by the first and second towers: mark from the far side once they turn away."] = "",
	-- {npc:10667} Chromie
	["{npc:10667}, upstairs"] = "{npc:10667}, üst katta",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "{item:12815} ile {npc:10903}'yu işaretle",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "{item:12815} ile {npc:10904}'yi işaretle",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "{item:12815} ile {npc:10905}'u işaretle",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "{item:12815} ile {npc:10902}'ı işaretle",

	-- Step 19: The Annals of Darrowshire
	-- {npc:10996} Fallen Hero
	-- plural, as words: Musty Tomes = {object:176150} Musty Tome
	["Enter Andorhal's town hall from the south-west side, clear of the {npc:10996} north of the hall, and open Musty Tomes until you find the Annals."] = "",

	-- Step 20: Chromie
	["Upstairs"] = "Üst kat",

	-- Step 21: Counting Out Time
	-- {npc:10667} Chromie · {npc:1805} Flesh Golem
	["The lockboxes sit in Andorhal's ruined houses around {npc:10667}'s inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A {npc:1805}, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it."] = "Kilitli kutular, Andorhal'da {npc:10667}'nin hanının çevresindeki yıkık evlerde durur. Dikkat: Ghoul'lar ve iskeletler genellikle kutuların yanında durur ve yaklaştığında saldırır. Searing ghoul'lar ayrıca yakındaki herkese hasar verir ve gizliliği (stealth) bozar. 56-57. seviye elit bir {npc:1805}, hanın hemen doğusundaki evlerin arasında durur: önce batı yakasındaki kutuları al ve ondan uzak dur.",

	-- Step 23: Target: Writhing Haunt
	-- {area:202} The Writhing Haunt · {npc:11076} Cauldron Lord Razarch
	["Ride just east from Andorhal to the {area:202} cauldron: {npc:11076} (56) guards it."] = "",
	-- {npc:11055} Shadow Priestess Vandis · {area:152} The Bulwark
	["from the cauldron, for {npc:11055} at the {area:152}"] = "",

	-- Step 24: The Bulwark
	-- {area:152} The Bulwark · {zone:1423} Eastern Plaguelands · {area:201} Gahrron's Withering
	["Ride west to the {area:152} to turn in the towers and cauldron before heading east into the {zone:1423}. {area:201} (level 58 Cauldron Lord) is optional if you are under 57."] = "",
	-- {area:201} Gahrron's Withering
	["{area:201} (optional if under 57)"] = "",

	-- Step 25: Apothecary Dithers
	-- {quest:838} Scholomance · {area:152} The Bulwark
	["Derrington's {quest:838} is offered from level 55: still under 55 here, the next {area:152} stop offers it again."] = "Derrington'ın {quest:838} görevi 55. seviyeden itibaren veriliyor: burada hâlâ 55'in altındaysan, sonraki {area:152} durağında yine verilir.",

	-- Step 26: Skeletal Fragments
	-- {area:152} The Bulwark
	["The skeletons on the fields east of the {area:152} drop the fragments: take them on the ride east."] = "{area:152}'ın doğusundaki tarlalarda dolaşan iskeletler parçaları düşürür: doğuya giderken topla.",

	-- Step 27: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "{zone:1423} bölgesine",

	-- Step 28: Tirion Fordring
	-- {zone:1423} Eastern Plaguelands · {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride east along the road into the {zone:1423}. {npc:1855} lives in a small house by the {area:2619}, just north of the road at the border; his three hunts are on this guide's ground."] = "Yoldan doğuya, {zone:1423} bölgesine git. {npc:1855}, sınırda yolun hemen kuzeyinde, {area:2619} kıyısındaki küçük bir evde yaşar; üç av görevi de bu rehberin güzergâhında.",

	-- Step 30: Light's Hope Chapel
	-- {zone:1423} Eastern Plaguelands · {object:92525} Argent Dawn
	["Follow the road east across the {zone:1423} to the {object:92525}'s chapel in the far east."] = "",
	-- {quest:5211} Defenders of Darrowshire · {area:2264} Corin's Crossing · {npc:11063} Carlin Redpath · {area:190} Hearthglen
	["{quest:5211}'s spirits come with {area:2264} later in this guide; {npc:11063}'s Heroes of Darrowshire needs a group in {area:190}, leave it."] = "",

	-- Step 31: Caretaker Alen
	-- {npc:11038} Caretaker Alen · {quest:5281} The Restless Souls
	["{npc:11038} offers {quest:5281} from level 55."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}: for {npc:11140} in {area:2627} later in this guide"] = "{npc:11038}: bu rehberin ilerisinde {area:2627}'deki {npc:11140} için",

	-- Step 32: Zaeldarr the Outcast
	-- {area:2262} Darrowshire
	["Ride south-west past {area:2262}: Zaeldarr lurks in the crypt just west of town."] = "",
	["Below ground"] = "Yer altında",

	-- Step 33: Eastern Plaguelands: kill these as you meet them
	-- {zone:1423} Eastern Plaguelands
	["{zone:1423}: kill these as you meet them"] = "{zone:1423}: karşına çıktıkça bunları öldür",
	-- {item:12957} Shattered Sword of Marduk · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The {item:12957} lies at the bottom of the gorge west of {area:2264}. Careful: the biggest Plaguehounds are 56, pull them one at a time."] = "Plaguehound'lar ve yavruları şapelin güneybatısındaki gölün kıyılarında dolaşır; Plaguebat'ler ve Carrion Grub'lar da aynı alandadır. {item:12957}, {area:2264}'in batısındaki dar vadinin dibinde durur. Dikkat: en büyük Plaguehound'lar 56, onları tek tek çek.",
	-- {area:2264} Corin's Crossing
	["At the bottom of the gorge west of {area:2264}"] = "{area:2264}'in batısındaki dar vadinin dibinde",

	-- Step 34: Pestilent Scar
	-- {area:2622} Pestilent Scar · {npc:10411} Eye of Naxxramas
	-- plural, as words: Blighted Horrors = {npc:8521} Blighted Horror · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	-- was: ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Dikkat: {npc:10411} savaş dışındayken görünmez olur ve savaş başlayınca Rockwing Gargoyle'ları çağırır. Yalnızca 3 tane var ve 15 dakikada bir yeniden doğarlar."
	["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "",
	["Underwater"] = "Su altında",
	["Scourgestones drop only while you wear it"] = "",

	-- Step 35: Nathanos Blightcaller
	-- {npc:15193} The Banshee Queen · {area:2260} Marris Stead · {area:2261} Undercroft
	["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it."] = "{npc:15193}'in şampiyonu, {area:2261}'un kuzeyindeki {area:2260} çiftlik evini tutuyor. Onun Ranger avı (Ranger'lar 59-60, kuzeyde) bu turda senin seviyenin üstünde: bırak.",

	-- Step 36: Corin's Crossing
	-- {item:15447} Living Rot
	-- plural, as words: Unseen Servants = {npc:8538} Unseen Servant
	["{item:15447} spoils within ten minutes. Unseen Servants call for help within 25 yd at 40% health and turn invisible out of combat, so a call inside the town can pull many mobs."] = "{item:15447} on dakika içinde bozulur. Unseen Servant'lar %40 canda 25 yard içinden yardım çağırır ve savaş dışında görünmez olur, bu yüzden kasabanın içindeki bir yardım çağrısı birçok yaratığı üstüne çekebilir.",
	-- {npc:8530} Cannibal Ghoul · {npc:8531} Gibbering Ghoul · {npc:8532} Diseased Flayer
	["each spirit rises where a {npc:8530}, {npc:8531} or {npc:8532} dies: talk to it before it fades"] = "her ruh bir {npc:8530}, {npc:8531} ya da {npc:8532} öldüğü yerde belirir: kaybolmadan önce onunla konuş",
	-- plural, as words: Darrowshire Spirits = {npc:11064} Darrowshire Spirit
	["Free Darrowshire Spirits: talk to them"] = "Darrowshire Spirit'leri serbest bırak: onlarla konuş",
	-- {npc:8530} Cannibal Ghoul · {npc:11064} Darrowshire Spirit
	["{npc:8530}: a {npc:11064} rises where one dies"] = "{npc:8530}: biri öldüğü yerde bir {npc:11064} belirir",
	-- {npc:8531} Gibbering Ghoul
	["{npc:8531}: leaves a spirit too"] = "{npc:8531}: o da bir ruh bırakır",
	-- {npc:8532} Diseased Flayer
	["{npc:8532}: leaves a spirit too"] = "{npc:8532}: o da bir ruh bırakır",

	-- Step 37: Carlin Redpath
	-- {area:2268} Light's Hope Chapel
	["Ride east along the road to {area:2268}."] = "Yoldan doğuya, {area:2268}'a git.",

	-- Step 38: Nathanos Blightcaller
	-- {area:2260} Marris Stead · {quest:6022} To Kill With Purpose · {area:2627} Terrordale
	["Ride back west along the road to the {area:2260} to turn in {quest:6022} before heading north to {area:2627}."] = "",

	-- Step 39: Eastern Plaguelands: kill these as you meet them
	-- {area:2260} Marris Stead · {area:2627} Terrordale
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehound Runts and Plaguebats roam the hills north of the {area:2260}, Carrion Grubs crawl among them; work north toward {area:2627}."] = "Plaguehound Runt'lar ve Plaguebat'ler {area:2260}'in kuzeyindeki tepelerde dolaşır, Carrion Grub'lar da aralarında sürünür; {area:2627}'e doğru kuzeye ilerleyerek avla.",

	-- Step 40: Egan
	-- {npc:11140} Egan · {area:2627} Terrordale · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit · Crypt Horrors = {npc:8557} Crypt Horror · Crypt Walkers = {npc:8556} Crypt Walker
	-- was: ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "Hayalet {npc:11140}, kuzeybatı köşesinde, {area:2627}'deki bir kulübenin yanında durur; {npc:12384} kulübenin içinde oturur.\nDikkat: Terrordale Spirit'ler (59-60) {npc:11140}'ın kulübesinin hemen kuzeyinde, kuzeybatı köşesinde süzülür; Crypt Horror'lar (57-58) ve Crypt Walker'lar (55-56) kulübenin çevresinde durur; bazıları seni köklendirir (root). Yavaşça ilerle ve tek tek çek.\nDikkat: bir {npc:16184} (60, elit) {area:2627}'de ve onun güneybatısındaki {area:2626}'de dolaşır. İçeri girmeden önce onu ara ve geçip gitmesini bekle."
	["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "",

	-- Step 41: Terrordale: Plague Termites
	-- {area:2627} Terrordale
	["{area:2627}: Plague Termites"] = "",
	-- {area:2627} Terrordale · {npc:16117} Plagued Swine
	-- plural, as words: Ziggurat Protectors = {npc:12262} Ziggurat Protector
	["The undead in {area:2627} are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town. Gather Plague Termites from the mounds on the eastern side of {area:2627} clear of the level-60 {npc:16117} to the west."] = "",
	-- {item:12841} Invader's Scourgestone · {area:2627} Terrordale · {item:12846} Argent Dawn Commission
	["{item:12841}: {area:2627}'s undead drop them while you wear the {item:12846}"] = "",
	-- {area:152} The Bulwark · {npc:11610} Kirsta Deepshadow · {area:2277} Plaguewood
	["Take the termites west to the {area:152} and clear {npc:11610}'s Scarlets now so you hit 56+ before {area:2277} and Mercutio."] = "",

	-- Step 42: Kirsta Deepshadow
	-- {area:2627} Terrordale · {zone:1422} Western Plaguelands · {npc:11610} Kirsta Deepshadow · {area:192} Northridge Lumber Camp · {area:152} The Bulwark
	-- was: ["Ride west from {npc:1855}'s hut into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "{npc:1855}'in kulübesinden batıya, {zone:1422} bölgesine git: {npc:11610}, {area:152}'a giden yol üzerinde, {area:192}'in kuzeydoğusundaki tepede saklanır."
	["Ride west from {area:2627} into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "",
	-- {npc:11615} Mickey Levine · {area:152} The Bulwark
	["Her Scarlets wait until {npc:11615} has given you the termite barrel at the {area:152}: the barrel goes down in the same lumber mill."] = "Onun Scarlet görevleri, {npc:11615} sana {area:152}'ta termit fıçısını verene kadar bekler: fıçı da aynı kereste değirmenine bırakılır.",

	-- Step 44: The Bulwark
	-- {area:152} The Bulwark
	["On west to the {area:152}."] = "Batıya devam et, {area:152}'a.",

	-- Step 48: High Executor Derrington
	-- {area:152} The Bulwark · {quest:838} Scholomance · {quest:964} Skeletal Fragments · {area:201} Gahrron's Withering
	["Under 55 on the first {area:152} stop? Derrington's {quest:838} is offered now: Dithers' {quest:964} come from the skeletons on the ride back west from {area:201}."] = "İlk {area:152} durağında 55'in altında mıydın? Derrington'ın {quest:838} görevi şimdi veriliyor: Dithers'ın {quest:964} görevinin parçaları {area:201}'den batıya dönüş yolundaki iskeletlerden düşer.",

	-- Step 50: Scarlet Crusade
	["Scarlet Crusade"] = "Scarlet Crusade",
	-- {area:192} Northridge Lumber Camp · {npc:11615} Mickey Levine · {object:177491} Termite Barrel · {quest:5902} A Plague Upon Thee · {npc:10996} Fallen Hero · {zone:1422} Western Plaguelands
	["Back north-east at the {area:192}, knights and magi work the camp, and the medics and hunters camp south of it. {npc:11615}'s barrel of termites goes on the crate in the middle of the lumber mill, and the {object:177491} that appears finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}."] = "Kuzeydoğuya, {area:192}'e dönünce kampta şövalyeler ve büyücüler çalışır; sıhhiyeciler ve avcılar kampın güneyinde konaklar. {npc:11615}'in termit fıçısı kereste değirmeninin ortasındaki sandığın üstüne konur; ortaya çıkan {object:177491} {quest:5902} görevini tamamlar ve {npc:11615} için sonraki bölümü verir. Dikkat: 58-59. seviye elit bir {npc:10996}, {zone:1422} bölgesinin pek çok başka noktasında olduğu gibi kereste kampında da durabilir.",

	-- Step 52: Radley and Durgen
	["Radley and Durgen"] = "Radley ve Durgen",
	-- {npc:11613} Huntsman Radley · {npc:11611} Cavalier Durgen · {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11613} stands east of the lumber camp; {npc:11611} guards the road north-east of {npc:11610}, toward {area:190}.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} kereste kampının doğusunda durur; {npc:11611}, {npc:11610}'nun kuzeydoğusunda, {area:190}'e giden yolu korur.\nDikkat: Kulenin dibinde muhafızlar durur, bir tanesi de çevresinde devriye gezer. Durgen'e saldırmadan önce onları temizle ki savaşa katılmasınlar.",

	-- Step 53: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11610}'s last errand looks over {area:190}, among Scarlets of 58-60: leave it."] = "{npc:11610}'nun son görevi, 58-60. seviye Scarlet'lerin arasından {area:190}'i gözetlemek: bırak.",

	-- Step 54: Plaguewood: kill these as you meet them
	-- {area:2277} Plaguewood
	["{area:2277}: kill these as you meet them"] = "{area:2277}: karşına çıktıkça bunları öldür",
	-- {area:2277} Plaguewood · {area:2272} Northdale · {area:2271} Eastwall Tower · {area:2273} Zul'Mashar
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound · Noxious Plaguebats = {npc:8601} Noxious Plaguebat · Monstrous Plaguebats = {npc:8602} Monstrous Plaguebat
	-- was: ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "Frenzied Plaguehound'lar {area:2273}'ın güneyinde, {area:2272} ve {area:2271} çevresindeki tarlalarda dolaşır; Noxious Plaguebat'ler kuzeydeki tarlaların üzerinde, Monstrous Plaguebat'ler ise {area:2272} ve {area:2271} çevresinde uçar. Dikkat: köpekler 57-58, Monstrous Plaguebat'ler 58'e kadar: 57'leri tek tek al, 58'leri bırak."
	["Ride back east across the river into {area:2277} now that you are 56+. Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "",

	-- Step 55: Nathanos Blightcaller
	-- {area:2260} Marris Stead
	["Ride south-west back to the {area:2260}."] = "",

	-- Step 56: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride north-west to {npc:1855}'s hut by the {area:2619} and hear him out."] = "Kuzeybatıya, {area:2619} kıyısındaki {npc:1855}'in kulübesine git ve onu dinle.",

	-- Step 57: Undercroft
	-- {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft · {area:2260} Marris Stead
	["{npc:11886} lurks in the {area:2261}, the crypt just south of the {area:2260}.\nCareful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "{npc:11886}, {area:2260}'in hemen güneyindeki mahzen olan {area:2261}'ta pusuda bekler.\nDikkat: Mercutio ile birlikte yaklaşık dört elit olmayan yardımcı gelir. Anında belirmezler, mezara yürüyerek gelirler.",

	-- Step 58: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Back north-west to {npc:1855}'s hut."] = "Kuzeybatıya, {npc:1855}'in kulübesine geri dön.",
	-- {quest:5845} Of Lost Honor · {area:2272} Northdale
	["{quest:5845}: the symbol lies under {area:2272}'s lake to the north-east"] = "",

	-- Step 59: Of Lost Honor
	-- {area:2272} Northdale · {item:14625} Symbol of Lost Honor
	["Ride north-east to the lake beside {area:2272} and dive in from the south shore for the {item:14625}, keeping clear of the trolls around the village."] = "",

	-- Step 60: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Ride south back to {npc:1855}'s hut by the river."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow
	["{quest:5846}: {npc:11936} on {area:2298}"] = "",

	-- Step 61: Artist Renfray
	-- {area:2298} Caer Darrow · {npc:11936} Artist Renfray
	["Ride south-west across the river and lake to {area:2298}: {npc:11936} stands outside the south gate of the island."] = "",

	-- Step 62: Augustus the Touched
	-- {area:2627} Terrordale · {npc:12384} Augustus the Touched · {npc:11140} Egan
	["Swing north-east back past {area:2627} on your final ride west: {npc:12384} sits inside {npc:11140}'s hut, and his receipt book lies upstairs in the inn across the road."] = "",
	-- {npc:12384} Augustus the Touched
	["{npc:12384}, inside"] = "{npc:12384}, içeride",

	-- Step 63: Target: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {area:2298} Caer Darrow · {npc:11078} Cauldron Lord Soulwrath · {area:152} The Bulwark
	["Optional if under 57: {area:201} is the farm under the eastern hills to the north of {area:2298}, and {npc:11078} (58) carries the key to its cauldron. Clear the ghouls around the cauldron before pulling him, or skip it and continue to the {area:152}."] = "",

	-- Step 64: Skeletal Fragments
	-- {area:200} Dalson's Tears · {area:199} Felstone Field
	["On the ride back west, the skeletons on the fields around {area:200} and {area:199} (50-53) drop the fragments."] = "Batıya dönüş yolunda, {area:200} ve {area:199} çevresindeki tarlalardaki iskeletler (50-53) parçaları düşürür.",

	-- Step 66: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152} one last time."] = "Son kez batıya, {area:152}'a.",

	-- Step 68: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Train before the flight."] = "{area:152}'tan Hearthstone ile {zone:1454}'a dön: Hearthstone önceki rehberin {zone:1454} durağından beri hâlâ oraya bağlı (Mage'ler ışınlanır). Uçmadan önce eğitim al.",

	-- Step 69: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {area:1638} Thunder Bluff · {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {quest:1000} The New Frontier
	["Fly briefly to {area:1638} to hand {npc:10739}'s {quest:4987} to {npc:5770} on {area:1639} (and take {quest:1000} if still open)."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 70: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:1000} The New Frontier · {area:1237} Valormok
	["Only if {area:1638}'s {quest:1000} is still open for you: fly there before {area:1237}."] = "",

	-- Step 71: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "{area:1237}'a uç",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then fly to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",

	-- Step 72: Fly to Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop. Then the flight master."] = "{area:152}'tan Hearthstone ile {zone:1454}'a dön: Hearthstone önceki rehberin {zone:1454} durağından beri hâlâ oraya bağlı. Ardından uçuş ustasına git.",

	-- Step 73: Thunder Bluff
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} (Druids) trains on {area:1639}, {npc:246344} (Paladins) in the city too."] = "{npc:3033} (Druid'ler) {area:1639}'da eğitim verir, {npc:246344} (Paladin'ler) de şehirde.",
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{area:1639}'da {npc:3033}; {npc:246344}",

	-- Step 74: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770}, {area:1639}'da, {npc:5769}'in yanında duruyor.",

	-- Step 75: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {area:1641} Hunter Rise
	["{npc:10881} stands on {area:1641}."] = "{npc:10881}, {area:1641}'da durur.",

	-- Step 76: Arch Druid Hamuul Runetotem
	-- {area:1639} Elder Rise
	["Hamuul is on {area:1639}."] = "Hamuul, {area:1639}'da.",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} is in {zone:1450}, later in this guide."] = "{quest:1123} görevi {zone:1450} bölgesinde, bu rehberin ilerisinde.",

	-- Step 77: Fly to Valormok
	-- {zone:1456} Thunder Bluff · {area:1237} Valormok · {zone:1448} Felwood
	["Fly from {zone:1456} to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 78: Jediga: Andron's Payment
	-- {npc:8587} Jediga
	["{npc:8587}: Andron's Payment"] = "",
	-- {npc:8587} Jediga · {area:1237} Valormok · {zone:1448} Felwood
	["Hand Andron's payment back to {npc:8587} in {area:1237}, then ride west straight into {zone:1448}."] = "",

	-- Step 79: A Final Blow
	-- {zone:1447} Azshara · {zone:1448} Felwood · {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "{npc:9861}, {npc:9860} ve {npc:9517} (57), {area:1763}'ın kuzeyindeki mağara {area:1770}'un en arkasında bekler. Giderken tüneli temizle. Dikkat: üç boss grup olarak dövüşür: fazladan düşman çekmemek için önce yakındaki yaratıkları öldür. Kültistler Corrupted Soul Shard'ları yalnızca üzerinde bir {item:11511} varken düşürür; bunu da Cleansing Felwood tamamlandıktan sonra istersen {npc:9529} verir: o olmadan parçaları elde edemezsin."
	["Ride west out of {zone:1447} into {zone:1448} and north to {area:1763}'s {area:1770}. {npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The {area:1770} cultists also drop the {item:13140} for {npc:11018}'s rescue on the way out. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "",
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Corrupted Soul Shards from the cultists, for {npc:9529}' Salve via Hunting"] = "Tarikatçılardan Corrupted Soul Shard'lar, {npc:9529}'in Salve via Hunting görevi için",

	-- Step 80: A Strange Red Key
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold · {npc:11018} Arko'narin
	["Use the {item:13140} from {area:1770}'s cultists to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "",

	-- Step 81: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, below ground"] = "{npc:11016}, yerin altında",
	-- {npc:11016} Captured Arko'narin · {area:1770} Shadow Hold
	["{npc:11016}: lead her out of {area:1770}"] = "{npc:11016}: onu {area:1770}'dan dışarı çıkar",

	-- Step 82: Rescue From Jaedenar
	-- {npc:11018} Arko'narin · {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary
	["Escort {npc:11018}: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. {npc:11019} takes her report at the {area:2479}, next."] = "{npc:11018}'e eskortluk et: önce Lightforge'un ve kendi eşyalarının tutulduğu yere gider, sonra mağaradan dışarı çıkar. Onu hayatta tut: senin yanında savaşır ve girerken temizlemediğin kültistler ikinize birden saldırır. Raporunu bir sonraki adımda {area:2479}'de {npc:11019} alır.",
	-- {area:1770} Shadow Hold
	["out of {area:1770}, at its mouth"] = "{area:1770}'un dışında, girişinde",

	-- Step 83: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["Back south to the Sanctuary: {npc:9529} takes the shards on the west side of the camp."] = "Güneye, Sanctuary'ye geri dön: parçaları kampın batı yakasında {npc:9529} alır."
	["Back south to the Sanctuary: {npc:9529} takes six Corrupted Soul Shards on the west side of the camp (optional)."] = "",

	-- Step 85: Jessir Moonbow
	-- {npc:11019} Jessir Moonbow · {npc:11018} Arko'narin · {area:1770} Shadow Hold · {npc:9518} Rakaiah
	["{npc:11019}, at the Sanctuary's east side, takes {npc:11018}'s report and sends you back into {area:1770} for {npc:9518}."] = "",

	-- Step 86: Rakaiah
	-- {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9518} Rakaiah · {npc:11020} Remains of Trey Lightforge · {npc:11019} Jessir Moonbow
	["Ride north back into {area:1763} and {area:1770} for {npc:9518} (56), then turn in at the {npc:11020} right beside her and take the follow-up for {npc:11019}."] = "",

	-- Step 87: Jessir Moonbow: Trey Lightforge
	-- {npc:11019} Jessir Moonbow
	["{npc:11019}: Trey Lightforge"] = "",
	-- {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary · {area:1997} Bloodvenom Post · {area:2255} Everlook
	["Back south to {npc:11019} at the {area:2479} before flying from {area:1997} to {area:2255}."] = "",

	-- Step 88: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "{area:2255}'a uç",
	-- {area:1997} Bloodvenom Post · {area:2255} Everlook · {npc:10468} Felnok Steelspring · {npc:11751} Rilan Howard · {quest:4842} Strange Sources
	["Ride north to {area:1997} and fly east to {area:2255} for {npc:10468}, {npc:11751}, Umi's horns and {quest:4842}."] = "",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "{area:1997} uçuş ustası",

	-- Step 89: Felnok Steelspring
	-- {area:2255} Everlook · {quest:4808} Felnok Steelspring · {quest:4809} Chillwind Horns · {area:2251} Lake Kel'Theril
	["In {area:2255}, {quest:4808} takes Tinkee's letter and sends you for {quest:4809} beside {area:2251}."] = "",

	-- Step 90: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["Ride west to {npc:9298} at {area:2246} to pick up {quest:4842} ({area:2256}) on the way to the chimaeras."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: {area:2256} to the south"] = "",

	-- Step 91: Chillwind chimaeras
	["Chillwind chimaeras"] = "Chillwind chimaera'ları",
	-- {area:2251} Lake Kel'Theril · {npc:9298} Donova Snowden · {area:2245} Mazthoril
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["The Fledgling Chillwinds (53-55) roam the hills beside {area:2251}, just east of {npc:9298}. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "",

	-- Step 92: Rilan Howard
	-- {area:2255} Everlook · {npc:11751} Rilan Howard · {area:2241} Frostsaber Rock
	-- plural, as words: Chillwind Ravagers = {npc:7449} Chillwind Ravager · Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["Ride north out of {area:2255} to {npc:11751} at {area:2241}'s southern ridge: his Chillwind Ravagers share the slopes right beside the Moontouched Owlbeasts."] = "",

	-- Step 93: Frostsaber slopes: Owlbeasts and Ravagers
	["Frostsaber slopes: Owlbeasts and Ravagers"] = "",
	-- {area:2241} Frostsaber Rock · {area:2255} Everlook
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast · Chillwind Ravagers = {npc:7449} Chillwind Ravager
	["Work the Moontouched Owlbeasts (57-58) and Chillwind Ravagers (57-59) across the northern slopes around {area:2241}, pulling them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "",

	-- Step 95: Pristine Yeti Horns
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Pristine Yeti Horns"] = "Pristine Yeti Horns",
	-- {area:2255} Everlook
	["Ride south past {area:2255} to the yeti hills south-east of town for Umi's horns. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "",

	-- Step 96: Darkwhisper Gorge
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge · {quest:4842} Strange Sources
	["Ride south down {area:2249} to the mouth of {area:2256} to finish {quest:4842}. The Frostmaul giants along the gorge are level 59-60 elites: stay mounted in the middle and ride straight back north once the objective ticks."] = "",

	-- Step 98: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["Quick ride west to {npc:9298} at {area:2246} to turn in {quest:4842}, then return east to {area:2255} for {zone:2482}."] = "",
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring · {zone:1451} Silithus
	["{zone:2482} is next: its way in starts right back in {area:2255}, followed by {zone:1448}/{zone:1452} cleanup and {zone:1451}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {item:13140} dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "Bir {item:13140} düştü: Shadow Hold'daki Jaedenar Enforcer, Darkweaver, Warlock ve Legionnaire'ler arada bir taşır. Görevi başlatmak için onu kullan, sonra çıkarken mağaranın güney ucundaki kafesinden {npc:11018}'i serbest bırak.",
	-- ["Back south to the Sanctuary, a short ride."] = "Güneye, Sanctuary'ye geri dön; kısa bir yol.",
	-- ["Back south to the Sanctuary: {npc:9529} takes the shards on the west side of the camp."] = "Güneye, Sanctuary'ye geri dön: parçaları kampın batı yakasında {npc:9529} alır.",
	-- ["Back to {area:2268}"] = "{area:2268}'a geri dön",
	-- ["Both quests lead to {zone:1451}: keep them."] = "İki görev de {zone:1451} bölgesine götürür: elinde tut.",
	-- ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "Dikkat: {npc:10411} savaş dışındayken görünmez olur ve savaş başlayınca Rockwing Gargoyle'ları çağırır. Yalnızca 3 tane var ve 15 dakikada bir yeniden doğarlar.",
	-- ["East past {area:200} to the {area:202}: {npc:11076} guards its cauldron."] = "{area:200}'ı geçerek doğuya, {area:202}'a: kazanını {npc:11076} korur.",
	-- ["Fly to {area:2268}"] = "{area:2268}'a uç",
	-- ["Fly to {area:272}"] = "{area:272} kasabasına uç",
	-- ["Fly to {area:431}"] = "{area:431}'a uç",
	-- ["Follow the road east from the {zone:1422}, over the river and across the whole {zone:1423}, to the {object:92525}'s chapel in the far east."] = "{zone:1422} bölgesinden yolu doğuya izle; nehri geç, tüm {zone:1423} bölgesini aşarak en doğudaki {object:92525} şapeline ulaş.",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "Frenzied Plaguehound'lar {area:2273}'ın güneyinde, {area:2272} ve {area:2271} çevresindeki tarlalarda dolaşır; Noxious Plaguebat'ler kuzeydeki tarlaların üzerinde, Monstrous Plaguebat'ler ise {area:2272} ve {area:2271} çevresinde uçar. Dikkat: köpekler 57-58, Monstrous Plaguebat'ler 58'e kadar: 57'leri tek tek al, 58'leri bırak.",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "Tünelin {zone:1452} çıkışından güneye, {area:2246}'e git.",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}.\n{npc:11801} offers {quest:5527} only after you have been inside {area:2577} once: if he doesn't offer it, carry on without it."] = "{area:1769}'dan geç ve tünelin {zone:1450} koluna sap. {npc:11801}, {area:2361}'da.\n{npc:11801}, {quest:5527} görevini yalnızca {area:2577}'a bir kez girdikten sonra verir: vermezse görev olmadan devam et.",
	-- ["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then the flight master."] = "{area:152}'tan Hearthstone ile {zone:1454}'a dön: Hearthstone önceki rehberin {zone:1454} durağından beri hâlâ oraya bağlı (Mage'ler ışınlanır). Ardından uçuş ustasına git.",
	-- ["Keep the termites: {npc:11615} at the {area:152} takes them on this guide's ride back west."] = "Termitleri sakla: bunları bu rehberin batıya dönüş yolunda {area:152}'taki {npc:11615} alır.",
	-- ["Keep {quest:5152}: {npc:10927} lives at {area:197} in the {zone:1422}."] = "{quest:5152} görevini elinde tut: {npc:10927}, {zone:1422} bölgesindeki {area:197}'de yaşar.",
	-- ["Moontouched Owlbeasts"] = "Moontouched Owlbeast'ler",
	-- ["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw (the {area:1769} reputation guide gets you there): {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Yalnızca sana bir {quest:8471} düştüyse ve Timbermaw ile Neutral isen ({area:1769} itibar rehberi seni oraya getirir): {npc:11558}, {area:1769}'un {zone:1448} girişinde bekler.",
	-- ["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw: {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "Yalnızca sana bir {quest:8471} düştüyse ve Timbermaw ile Neutral isen: {npc:11558}, {area:1769}'un {zone:1448} girişinde bekler.",
	-- ["Only if {area:1638}'s {quest:1000} is still open for you (the {zone:1452} guide's stop offers it from level 54): it opens {quest:1123} in {zone:1450} and her {zone:1451} chain, so fly there first."] = "Yalnızca {area:1638}'taki {quest:1000} görevi senin için hâlâ açıksa ({zone:1452} rehberinin durağı onu 54. seviyeden itibaren verir): bu görev {zone:1450} bölgesindeki {quest:1123} görevini ve onun {zone:1451} görev zincirini açar, bu yüzden önce oraya uç.",
	-- ["Ride back south to {area:272} and fly to {area:2268}."] = "Güneye, {area:272}'e geri dön ve {area:2268}'a uç.",
	-- ["Ride back west along the road to the {area:2260}."] = "Yoldan batıya, {area:2260}'e geri dön.",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Careful: they are 57-58: pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "Doğuya, {area:2255}'a git ve oradan kuzeye çık; Moontouched Owlbeast'ler {area:2241}'un güney yamaçlarındaki tepelerde dolaşır. Dikkat: 57-58. seviyedeler: onları tek tek çek.\nDikkat: 60. seviye elit Hailspite'lar {area:2255}'un güneydoğusundaki kar alanlarında toplanır; orada birkaç Moontouched Owlbeast de dolaşır: kasabanın kuzeyindeki yamaçlarda kal.",
	-- ["Ride north up the road from {area:272}. {npc:10927}'s house stands by the road at {area:197}, and {npc:10936}'s monument is in the graveyard behind it."] = "{area:272}'den yoldan kuzeye git. {npc:10927}'in evi {area:197}'de yolun kenarında durur; {npc:10936}'in anıtı da evin arkasındaki mezarlıktadır.",
	-- ["Ride north up the whole {zone:1448} road, past {area:1997}. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "{zone:1448} yolunu baştan sona kuzeye izle, {area:1997}'u geç. Kazan, {area:1769}'un hemen güneybatısındaki {area:1762}'de durur; oradaki Deadwood furbolg'ları düşmandır.",
	-- ["Ride north-west along the road out of {zone:1440} into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "Yoldan kuzeybatıya, {zone:1440} bölgesinden {zone:1448} bölgesine git. {area:2479}, sınırın hemen ötesindeki druid kampıdır.",
	-- ["Ride north-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges."] = "Kuzeybatıya, Andorhal'a git. {npc:10667} kasabanın batı yakasındaki yıkık handa bekliyor; içerideki iskeletler 54-57, bu yüzden kenarlardan ilerle.",
	-- ["Ride south-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the {item:12815} to mark it; keep to the edges of town. Use the {item:12627} by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room.\nCareful: Skeletal Warlords, level 56-57 elites, stand by the first and second towers (the south-western and the western one): mark those towers from the far side of the doorway once the Warlord has turned away, and never pull one. Putridius (58, rare) walks among the silos."] = "Güneybatıya, Andorhal'a git. {npc:10667} kasabanın batı yakasındaki yıkık handa bekliyor. {item:12815} yanındayken dört kulenin her birinin kapı eşiğinde durarak kuleyi işaretle; kasabanın kenarlarından ilerle. Kasabanın kuzey yakasındaki her tahıl silosunun yanında, silodan siloya {item:12627}'ı kullanarak Temporal Parasite'leri (55-57) ortaya çıkar: onlarla tek tek savaş ve en büyüğünü bırak.\nDikkat: 58-59. seviye elit bir {npc:10996}, {zone:1422} bölgesinin pek çok başka noktasında olduğu gibi Andorhal'da da durabilir: ondan uzak dur.\nDikkat: 56-57. seviye elit Skeletal Warlord'lar birinci ve ikinci kulenin (güneybatıdaki ve batıdaki) yanında durur: bu kuleleri, Warlord arkasını döndüğünde kapı eşiğinin uzak tarafından işaretle ve asla birini çekme. Putridius (58, nadir) silolar arasında dolaşır.",
	-- ["Ride west from {npc:1855}'s hut into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "{npc:1855}'in kulübesinden batıya, {zone:1422} bölgesine git: {npc:11610}, {area:152}'a giden yol üzerinde, {area:192}'in kuzeydoğusundaki tepede saklanır.",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room."] = "Annals, Andorhal belediye binasındaki Musty Tome'ların arasında; doğrusunu bulana kadar onları aç.\nDikkat: 58-59. seviye elit bir {npc:10996}, {zone:1422} bölgesinin pek çok başka noktasında olduğu gibi Andorhal'da da durabilir: ondan uzak dur.",
	-- ["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "Kafatası {area:2622}'da, Blighted Horror'ların ve Plague Monstrosity'lerin arasında durur.",
	-- ["The undead in {area:2627} are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town."] = "{area:2627} içindeki undead'ler 54-56. seviyedir; kasabanın doğusundaki ve kuzeydoğusundaki ziggurat'ları 58. seviye elit Ziggurat Protector'lar korur.",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["To {area:197}"] = "{area:197}'e",
	-- ["Umi's horns, carried from your last {area:2255} stop: the yeti hills start just south-east of {area:2255}. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "Umi'nin boynuzları, son {area:2255} durağından beri yanında: yeti tepeleri {area:2255}'un hemen güneydoğusunda başlar. Yalnızca Matriarch'lar ve Patriarch'lar boynuz düşürür; Patriarch'lar 58'e kadar çıkar: onları tek tek çek.",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it. {zone:2482} is next: its way in starts here in {area:2255}; {area:976}, Linken's sword and {zone:1451} follow it."] = "Umi'nin üçüncü şakası {area:976}, Un'Goro ve {area:2255}'taki goblinleri hedef alır: elinde tut. Sırada {zone:2482} var: yolu burada, {area:2255}'ta başlar; ardından {area:976}, Linken'in kılıcı ve {zone:1451} gelir.",
	-- ["Zaeldarr lurks just west of {area:2262}."] = "Zaeldarr, {area:2262}'ın hemen batısında pusuda bekler.",
	-- ["from the cauldron, for {npc:11055} at the {area:152}: on the way back west, after the {zone:1423}"] = "kazandan, {area:152}'taki {npc:11055} için: {zone:1423} bölgesinden sonra batıya dönüş yolunda",
	-- ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152} ve iki Plaguelands, ardından {zone:1448} ve {zone:1452}.",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's {item:12906}."] = "{area:1770}, çoğu zaman birbirine bağlı gruplar halinde duran 53-55. seviye Shadow Council yaratıklarıyla dolu ve birçoğu sersemletebilir (stun). Mangallar Greta'nın {item:12906} eşyasını alır.",
	-- ["{area:201} is the farm under the eastern hills to the south-east, and {npc:11078} (58) carries the key to its cauldron.\nCareful: Soulwrath is about two levels over you here, and ghouls stand around the cauldron."] = "{area:201}, güneydoğuda, doğudaki tepelerin altındaki çiftlik; kazanının anahtarını {npc:11078} (58) taşır.\nDikkat: Soulwrath burada senden yaklaşık iki seviye yüksek ve kazanın çevresinde ghoul'lar durur.",
	-- ["{area:2268} flight master"] = "{area:2268} uçuş ustası",
	-- ["{area:2627}: kill these as you meet them"] = "{area:2627}: bunlarla karşılaştıkça öldür",
	-- ["{area:272} flight master"] = "{area:272} uçuş ustası",
	-- ["{npc:10739} waits inside the farmhouse at the {area:202}, by the cauldron; his bears roam the hills north and east of it, towards the {zone:1423}."] = "{npc:10739}, {area:202}'taki çiftlik evinin içinde, kazanın yanında bekliyor; ayıları evin kuzeyindeki ve doğusundaki tepelerde, {zone:1423} bölgesine doğru dolaşır.",
	-- ["{npc:10922}: the Cleansed Water from Islen in the {zone:1413}"] = "{npc:10922}: {zone:1413} bölgesindeki Islen'den gelen Cleansed Water",
	-- ["{npc:10926}'s ghost stands in the ruins of {area:2262}, in the south-west."] = "{npc:10926}'in hayaleti güneybatıdaki {area:2262} harabelerinde duruyor.",
	-- ["{npc:11019}, at the Sanctuary's east side, takes {npc:11018}'s report."] = "Sanctuary'nin doğu yakasındaki {npc:11019}, {npc:11018}'in raporunu alır.",
	-- ["{npc:11019}: {npc:9518}, in {area:1763}, on the last guide's ride north through {zone:1448}"] = "{npc:11019}: {npc:9518}, {area:1763}'da, son rehberin {zone:1448} boyunca kuzeye gidişinde",
	-- ["{npc:11038} offers {quest:5281} from level 55; under it, the next {spell:437801} stop offers it again."] = "{npc:11038}, {quest:5281} görevini 55. seviyeden itibaren verir; daha düşüksen sonraki {spell:437801} durağında yine verir.",
	-- ["{npc:11038}, if you didn't take {quest:5281} on the last stop"] = "{npc:11038}, son durakta {quest:5281} görevini almadıysan",
	-- ["{npc:11063}'s Heroes of Darrowshire needs a group in {area:190} and a ride back here at the end: leave it."] = "{npc:11063}'in Heroes of Darrowshire görevi {area:190}'de bir grup ve sonunda buraya dönüş gerektirir: bırak.",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "Hayalet {npc:11140}, kuzeybatı köşesinde, {area:2627}'deki bir kulübenin yanında durur; {npc:12384} kulübenin içinde oturur.\nDikkat: Terrordale Spirit'ler (59-60) {npc:11140}'ın kulübesinin hemen kuzeyinde, kuzeybatı köşesinde süzülür; Crypt Horror'lar (57-58) ve Crypt Walker'lar (55-56) kulübenin çevresinde durur; bazıları seni köklendirir (root). Yavaşça ilerle ve tek tek çek.\nDikkat: bir {npc:16184} (60, elit) {area:2627}'de ve onun güneybatısındaki {area:2626}'de dolaşır. İçeri girmeden önce onu ara ve geçip gitmesini bekle.",
	-- ["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} burada dolaşır: haritadaki çemberin içine bak",
	-- ["{npc:1855}'s next errand, Of Lost Honor, leads into the Mossflayer trolls (57-59) of the far north-east: leave it."] = "{npc:1855}'in sonraki görevi Of Lost Honor, en kuzeydoğudaki Mossflayer trollerine (57-59) götürür: bırak.",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "{npc:9861}, {npc:9860} ve {npc:9517} (57), {area:1763}'ın kuzeyindeki mağara {area:1770}'un en arkasında bekler. Giderken tüneli temizle. Dikkat: üç boss grup olarak dövüşür: fazladan düşman çekmemek için önce yakındaki yaratıkları öldür. Kültistler Corrupted Soul Shard'ları yalnızca üzerinde bir {item:11511} varken düşürür; bunu da Cleansing Felwood tamamlandıktan sonra istersen {npc:9529} verir: o olmadan parçaları elde edemezsin.",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086} görevi {zone:1448} bölgesinde, daha sonraki bir yolculukta: elinde tut.",
	-- ["{quest:5211}'s spirits come with the {area:2264} stop later in this guide: keep it."] = "{quest:5211} görevinin ruhları bu rehberin ilerisindeki {area:2264} durağında: görevi elinde tut.",
	-- ["{quest:5510}: the {area:2627} undead drop them while you wear the {item:12846}"] = "{quest:5510}: {item:12846} kuşanıkken {area:2627} ölümsüzleri bunları düşürür",
}
