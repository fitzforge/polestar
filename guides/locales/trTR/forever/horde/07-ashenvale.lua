-- Turkish (trTR): the guide forever/horde/07-ashenvale (forever/horde/07-ashenvale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Zoram'gar Outpost
	-- {area:2897} Zoram'gar Outpost
	["Fly to {area:2897}"] = "{area:2897} karakoluna uç",
	-- {area:392} Ratchet · {area:378} Camp Taurajo · {area:2897} Zoram'gar Outpost
	["From {area:392}'s flight master (or from the Crossroads / {area:378}), fly to {area:2897}."] = "",

	-- Step 2: Zoram'gar Outpost
	-- {npc:12736} Je'neu Sancrea · {npc:12757} Karang Amakkar · {npc:12721} Mitsuwa
	["{npc:12736}, {npc:12757} and {npc:12721} stand in the outpost."] = "{npc:12736}, {npc:12757} ve {npc:12721} karakolda durur.",
	-- {npc:12721} Mitsuwa
	["{npc:12721}: the troll charms are in Thistlefur Hold, east of the outpost"] = "{npc:12721}: troll tılsımları karakolun doğusundaki Thistlefur Hold'da",

	-- Step 3: Je'neu Sancrea
	-- {area:2797} Blackfathom Deeps · {npc:12736} Je'neu Sancrea
	["For your {area:2797} run, in the same tunnels as the Sapphires: {npc:12736}'s ruins errand. Look for a group now if you have none yet."] = "Sapphire'larla aynı tünellerdeki {area:2797} zindanı için: {npc:12736}'nın harabe görevi. Henüz grubun yoksa şimdi grup aramaya başla.",

	-- Step 4: Blackfathom Deeps ruins
	-- {area:2797} Blackfathom Deeps
	["{area:2797} ruins"] = "{area:2797} harabeleri",
	["The way to the Sapphires is through the sunken ruins at the north end of the strand: go down the stairs into the pit."] = "Sapphire'lara giden yol kıyının kuzey ucundaki batık harabelerden geçer: merdivenlerden çukura in.",

	-- Step 5: Sapphires of Aku'Mai
	["Sapphires of Aku'Mai"] = "Sapphires of Aku'Mai",
	-- {area:2797} Blackfathom Deeps
	["The Sapphires are blue crystals on the walls of the tunnels leading to the {area:2797} portal, underground and outside the instance: swim down from the pit, under the wall, into the cave. The satyrs and naga in the tunnels are elite: grouping up is advised. The crystals respawn quickly, so there is no need to go deep."] = "Sapphire'lar, {area:2797} portalına giden tünellerin duvarlarındaki mavi kristallerdir; yer altında ve zindanın dışındadır: çukurdan aşağı yüz, duvarın altından geçip mağaraya gir. Tünellerdeki satyr ve nagalar elittir: grup kurman önerilir. Kristaller hızla yeniden doğar, bu yüzden derine inmene gerek yok.",

	-- Step 6: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {object:177964} Fathom Stone · {item:16762} Fathom Core · {quest:6922} Baron Aquanis · {item:16782} Strange Water Globe · {item:16790} Damp Note · {npc:12736} Je'neu Sancrea · {npc:4787} Argent Guard Thaelrid · {npc:4832} Twilight Lord Kelris · {npc:9087} Bashana Runetotem · {zone:1456} Thunder Bluff · {area:1639} Elder Rise
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside, the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway, among crabs, and opening it for the {item:16762} brings {quest:6922}. His {item:16782} and the {item:16790} the Tide Priestesses sometimes drop each start a quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797}, beş kişilik bir grup için, yaklaşık 22-30. seviyelere yönelik bir zindandır; tam bir tur yaklaşık bir saat sürer. Portalı, bulunduğun tünellerde Sapphire'ları geçince biraz daha ileridedir.\nİçeride {object:177964}, Moonshrine Ruins havuzunun suyunun altında, yürüme yolunun altında, yengeçlerin arasında durur; {item:16762} için onu açınca {quest:6922} gelir. Onun düşürdüğü {item:16782} ve Tide Priestess'lerin bazen düşürdüğü {item:16790}, her biri {npc:12736} için bir görev başlatır. Ghamoo-ra'nın odasının yanındaki su altı odasında, bir kamp ateşinin başındaki {npc:4787} Blackfathom Villainy görevini verir ({zone:1456} şehrinin {area:1639} bölümündeki {npc:9087} için {npc:4832}'in kafası).",
	-- {quest:6921} Amongst the Ruins · {item:16762} Fathom Core · {object:177964} Fathom Stone
	["{quest:6921}: the {item:16762}, from the {object:177964}"] = "{quest:6921}: {object:177964} içinden {item:16762}",

	-- Step 7: Thistlefur Village
	["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold.\nCareful: A Shaman at 15% health or lower runs off to find help, which can pull extra furbolgs."] = "Zoram'gar'ın doğusunda Thistlefur furbolg'ları köyü ve kalelerinin çevresindeki tepeleri doldurur.\nDikkat: canı %15 veya altına düşen bir Shaman yardım bulmak için kaçar, bu da fazladan furbolg çekebilir.",

	-- Step 8: Thistlefur Hold
	["Thistlefur Hold"] = "Thistlefur Hold",
	-- plural, as words: Troll Chests = {object:178144} Troll Chest
	["Inside the hold, Troll Chests lie along the tunnels."] = "Kalenin içinde tüneller boyunca Troll Chest'ler durur.",
	["Below ground"] = "Yer altında",

	-- Step 9: Ruul Snowhoof
	-- {npc:12818} Ruul Snowhoof · {area:428} Night Run · {npc:3987} Dal Bloodclaw
	["{npc:12818} is held deep inside Thistlefur Hold: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "{npc:12818}, Thistlefur Hold'un derinliklerinde tutsak: onu serbest bırak ve dışarı çıkana kadar koru, sonra {area:428} alanındaki evine koşar.\nDikkat: üçer Thistlefur'dan (bir Shaman, bir Pathfinder ve bir Avenger, Ursa ya da Den Watcher) oluşan iki senaryolu pusu olur: ilki mağaranın içinde tünel ayrımına geri döndüğünde, ikincisi {npc:3987} adlı düşmanın dolaştığı kapının hemen ötesinde.",
	-- {npc:12818} Ruul Snowhoof
	["{npc:12818}, below ground"] = "{npc:12818}, yer altında",

	-- Step 10: Zoram'gar Outpost
	["Back west to Zoram'gar from Thistlefur before heading east for good."] = "Doğuya kesin olarak yönelmeden önce Thistlefur'dan batıya, Zoram'gar'a dön.",
	-- {npc:12736} Je'neu Sancrea · {area:2797} Blackfathom Deeps
	["{npc:12736} offers a {area:2797} quest next; leave it unless you have a group."] = "{npc:12736} sırada bir {area:2797} görevi verir; grubun yoksa alma.",
	-- {npc:12757} Karang Amakkar · {area:421} Mystral Lake · {npc:12918} Chief Murgut
	["{npc:12757}: a banner defence in the Foulweald, east of {area:421}: furbolg waves, then {npc:12918}"] = "{npc:12757}: {area:421} gölünün doğusundaki Foulweald'da bir sancak savunması: furbolg dalgaları, sonra {npc:12918}",

	-- Step 13: Je'neu Sancrea
	-- {npc:12736} Je'neu Sancrea · {quest:6564} Allegiance to the Old Gods
	["{npc:12736} then offers the next part, {quest:6564}: it is for a second run, so leave it."] = "{npc:12736} ardından sonraki kısım olan {quest:6564} görevini verir: ikinci bir zindan turu içindir, alma.",

	-- Step 14: Ruins of Stardust fountain
	-- {area:418} Ruins of Stardust
	["{area:418} fountain"] = "{area:418} çeşmesi",
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["{npc:12678} roams the {area:418}."] = "{npc:12678}, {area:418} çevresinde dolaşır.",

	-- Step 15: Ursangous
	-- {area:415} Astranaar · {npc:12678} Ursangous · {area:418} Ruins of Stardust · {area:421} Mystral Lake
	["Follow the main road east past {area:415} (Alliance: keep to the road). {npc:12678}, a big grizzly, roams the {area:418} south of the road, west of {area:421}. His paw starts the next hunt quest."] = "Ana yolu doğuya, {area:415}'ı geçerek takip et (Alliance kasabası: yoldan ayrılma). Büyük bir boz ayı olan {npc:12678}, yolun güneyinde, {area:421} gölünün batısındaki {area:418} harabelerinde dolaşır. Pençesi sonraki av görevini başlatır.",

	-- Step 16: King of the Foulweald
	-- {area:421} Mystral Lake · {item:16972} Karang's Banner · {object:178206} Foulweald Totem Mound · {npc:12918} Chief Murgut
	["The Foulweald furbolgs hold the woods east of {area:421}, south of the road. Place {item:16972} on the {object:178206} and guard it: the furbolgs come to tear it down. {npc:12918} comes last; his totem drops in the basket."] = "Foulweald furbolg'ları, {area:421} gölünün doğusunda, yolun güneyindeki ormanı tutar. {item:16972} eşyasını {object:178206} üzerine yerleştir ve koru: furbolg'lar onu yıkmaya gelir. En son {npc:12918} gelir; totemi ganimetinden çıkar.",

	-- Step 17: Torek's Assault
	-- {npc:12858} Torek · {area:2360} Silverwing Outpost · {npc:12860} Duriel Moonfire
	["Keep east on the road. {npc:12858} waits south-west of the Warsong lumber camp. He and his grunts storm the {area:2360}: let them take aggro and stay with {npc:12858} until {npc:12860} is dead."] = "Yolda doğuya devam et. {npc:12858}, Warsong kereste kampının güneybatısında bekler. O ve grunt'ları {area:2360} karakoluna saldırır: düşmanların dikkatini onlar çeksin, {npc:12860} ölene kadar {npc:12858} ile birlikte kal.",

	-- Step 18: Warsong lumber camp
	["Warsong lumber camp"] = "Warsong kereste kampı",
	-- {area:2360} Silverwing Outpost · {npc:12867} Kuray'bin
	["From the {area:2360} head north-east to the Warsong lumber camp on the road: {npc:12867} stands there."] = "{area:2360} karakolundan kuzeydoğuya, yol üstündeki Warsong kereste kampına git: {npc:12867} orada durur.",

	-- Step 19: Ashenvale Outrunners
	-- {quest:6503} Ashenvale Outrunners · {npc:12676} Sharptalon
	-- plural, as words: Severed Sleepers = {npc:3801} Severed Sleeper
	["The night elf {quest:6503} (23-24) stalk the woods south-west of the lumber camp; stay west of {npc:12676}'s patrol and the Severed Sleepers further south-east, and watch for stealthed scouts."] = "",

	-- Step 20: Warsong lumber camp
	-- {npc:12867} Kuray'bin
	["Back to {npc:12867} at the lumber camp, on the road north to Splintertree."] = "Splintertree'ye giden yolda, kereste kampındaki {npc:12867}'in yanına dön.",

	-- Step 22: Senani Thunderheart
	-- {npc:12696} Senani Thunderheart · {area:428} Night Run · {quest:6383} The Ashenvale Hunt · {npc:12678} Ursangous · {npc:12676} Sharptalon · {npc:12677} Shadumbra
	["{npc:12696} keeps the hunt board at {area:428}, by the flight master: take {quest:6383} and hand it straight back. {npc:12678}, {npc:12676} and {npc:12677} drop their trophies only after it."] = "{npc:12696}, {area:428} alanında uçuş ustasının yanındaki av panosunun başındadır: {quest:6383} görevini al ve hemen geri teslim et. {npc:12678}, {npc:12676} ve {npc:12677} ganimetlerini ancak bundan sonra düşürür.",

	-- Step 24: Splintertree Post
	-- {npc:12837} Yama Snowhoof
	["{npc:12837}, inside the inn"] = "{npc:12837}, hanın içinde",
	-- {npc:12718} Gurda Ragescar
	["{npc:12718}: only if you carry the manual pages"] = "{npc:12718}: yalnızca kılavuz sayfaları sendeyse",

	-- Step 25: Felmusk satyrs
	["Felmusk satyrs"] = "Felmusk satyr'ları",
	-- plural, as words: Felmusk Rogues = {npc:3759} Felmusk Rogue
	-- was: ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "Splintertree'nin kuzeybatısında Felmusk satyr'ları ormanda kamp kurmuş. Her satyr boynuz düşürebilir. Dikkat: Felmusk Rogue ve Shadowstalker'lar gizlilik içinde dolaşır ve savaşa uyarı vermeden katılır."
	["North-west of Splintertree, the Felmusk satyrs (25-27) camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "",

	-- Step 26: Shadumbra
	-- {npc:12677} Shadumbra · {area:426} Raynewood Retreat
	["{npc:12677}, a shadow panther, stalks the woods around {area:426}, west of the Felmusk camp. Her head starts the next hunt quest."] = "Bir gölge panteri olan {npc:12677}, Felmusk kampının batısında {area:426} çevresindeki ormanda sinsice dolaşır. Kafası sonraki av görevini başlatır.",

	-- Step 27: Laughing Sisters
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["Laughing Sisters"] = "Laughing Sisters",
	-- {area:426} Raynewood Retreat · {npc:12677} Shadumbra · {npc:4721} Zangen Stonehoof · {item:5867} Etched Phial
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["The Laughing Sisters, dryads, wander {area:426} around {npc:12677}'s woods; one of them drops {npc:4721}'s {item:5867}, which can take several kills."] = "Dryad'lar olan Laughing Sister'lar, {npc:12677}'nın ormanının çevresinde {area:426} alanında dolaşır; içlerinden biri {npc:4721}'un istediği {item:5867} eşyasını düşürür, bunun için birkaç tanesini öldürmen gerekebilir.",
	-- {item:5867} Etched Phial · {npc:4054} Laughing Sister
	["{item:5867}, from a {npc:4054}"] = "{item:5867}, bir {npc:4054}'dan",

	-- Step 28: Ashenvale Moonwell
	-- {area:421} Mystral Lake · {item:5867} Etched Phial
	["South from Raynewood, the moonwell sits in a hollow west of the river, hard to see from the road; {area:421} is west of it. Use the {item:5867} at the moonwell to fill it."] = "Raynewood'dan güneye: ay kuyusu nehrin batısındaki bir çukurdadır, yoldan zor görülür; {area:421} gölü onun batısındadır. Doldurmak için {item:5867} eşyasını ay kuyusunda kullan.",
	-- {item:5867} Etched Phial · {object:20806} Ashenvale Moonwell
	["{item:5867}, at the {object:20806}"] = "{item:5867}, {object:20806} başında",

	-- Step 29: Tideress
	-- {area:421} Mystral Lake · {npc:12759} Tideress · {item:16408} Befouled Water Globe · {quest:25} Stonetalon Standstill · {npc:12737} Mastok Wrilehiss
	["Back south-west to {area:421}. {npc:12759}, a corrupted water elemental, drifts around the lake's island and under the water. She drops the {item:16408} only once you have {quest:25} from {npc:12737}; it starts a quest for Splintertree."] = "Güneybatıya, {area:421} gölüne dön. Bozulmuş bir su elementali olan {npc:12759}, gölün adasının çevresinde ve su altında süzülür. {item:16408} eşyasını ancak {npc:12737}'ten {quest:25} görevini aldıysan düşürür; bu eşya Splintertree için bir görev başlatır.",

	-- Step 30: Mystral Lake
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["Befouled Water Elementals drift around the lake's shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "Befouled Water Elemental'lar gölün kıyılarında süzülür; çardak, Alliance karakoluna bakan adada durur.",
	["Underwater"] = "Su altında",
	["Gazebo"] = "Çardak",

	-- Step 31: Ursangous
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["West of Mystral Lake, {npc:12678}, a big grizzly, roams the {area:418}: his paw now drops for you."] = "Mystral Lake'in batısında büyük bir boz ayı olan {npc:12678}, {area:418} harabelerinde dolaşır: pençesi artık sana düşer.",

	-- Step 32: Ordanus
	-- {area:426} Raynewood Retreat · {npc:4273} Keeper Ordanus · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["With your group: on the way back north-east to Splintertree, stop at the tower in {area:426} for {npc:4273} (29) and his guards. Braelyn takes his head at {area:460} on the way into {zone:1443}."] = "",
	-- {item:5686} Ordanus' Head · {area:426} Raynewood Retreat
	["{item:5686}, in the tower at {area:426}"] = "",

	-- Step 33: Sharptalon
	-- {npc:12676} Sharptalon
	["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest. Careful: {npc:12676} is a level 31 nightsaber and hits hard: pull her alone, away from the Outrunners."] = "Kuzeydoğuya, Splintertree'ye dönerken: {npc:12676} Warsong kereste kampının güneydoğusundaki ormanda sinsice dolaşır. Pençesi sonraki av görevini başlatır. Dikkat: {npc:12676} 31. seviye bir nightsaber'dır ve sert vurur: onu Outrunner'lardan uzakta, tek başına çek.",

	-- Step 36: Splintertree Post
	-- {npc:12696} Senani Thunderheart · {quest:247} The Hunt Completed · {quest:2} Sharptalon's Claw
	["{npc:12696}: {quest:247}, once {quest:2} is in"] = "{npc:12696}: {quest:2} teslim edilince {quest:247}",

	-- Step 42: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["Fly to {area:1638} from Zoram'gar. If you don't know its flight path, fly to {area:378} and walk north through {zone:1412} instead."] = "Zoram'gar'dan {area:1638}'a uç. Uçuş noktasını bilmiyorsan onun yerine {area:378} kampına uç ve {zone:1412} üzerinden kuzeye yürü.",
	-- {area:2897} Zoram'gar Outpost
	["{area:2897} flight master"] = "{area:2897} uçuş ustası",

	-- Step 43: Skywatcher Plateau
	-- {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["The Earthen Ring camp and its three quests stand up on {area:17045}, north of {zone:1456}. Fly to {zone:1456} if you know its flight path and take a lift down, else fly to {area:378} and walk north through {zone:1412}; the arrow then leads round to the plateau's north end and up onto it."] = "Earthen Ring kampı ve üç görevi, {zone:1456}'ın kuzeyindeki {area:17045} platosunun üstündedir. Uçuş noktasını biliyorsan {zone:1456}'a uç ve bir asansörle aşağı in, bilmiyorsan {area:378} kampına uç ve {zone:1412} üzerinden kuzeye yürü; ok seni platonun kuzey ucuna dolaştırıp yukarı çıkarır.",
	["North of Thunder Bluff"] = "Thunder Bluff'ın kuzeyi",

	-- Step 45: The Earthen Ring
	["The Earthen Ring"] = "The Earthen Ring",
	-- {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem · {npc:259118} Muln Earthfury · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}. From {zone:1456}, take a lift down; coming on foot from {area:378}, keep north past the bluffs."] = "Earthen Ring kampı yamaçların kuzeyindedir: {npc:264074}, {npc:264072} ve {npc:259118}. {zone:1456}'tan bir asansörle aşağı in; {area:378} kampından yürüyerek geliyorsan yamaçları geçip kuzeye devam et.",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96261} comes once this is handed in"] = "{npc:259118}: bu teslim edilince {quest:96261} gelir",

	-- Step 46: Gloomrise: kill these as you meet them
	-- {area:17044} Gloomrise
	["{area:17044}: kill these as you meet them"] = "{area:17044}: karşılaştıkça bunları öldür",
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {quest:96261} The Broodmother · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} (30, elite) at the north end of {area:17044} is for a group doing {quest:96261}, and her {item:273658} starts {quest:96294}."] = "{area:17044} alanının kuzey ucundaki {npc:264082} (30, elit), {quest:96261} görevini yapan bir grup içindir; düşürdüğü {item:273658} {quest:96294} görevini başlatır.",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}, Gloomrise Spinner'lardan",
	-- plural, as words: Gloomrise Toxin Samples = {item:273001} Gloomrise Toxin Sample · Gnawed Corpses = {npc:264096} Gnawed Corpse
	["Gloomrise Toxin Samples, from the Gnawed Corpses"] = "Gloomrise Toxin Samples, Gnawed Corpse'lardan",

	-- Step 47: The Earthen Ring
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118}, {quest:96261} görevini ancak {quest:96259} teslim edildikten sonra verir.",

	-- Step 49: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} sits at the north end of {area:17044}; her {item:273658} starts {quest:96294}. {npc:264082} is elite: grouping up is advised."] = "{npc:264082}, {area:17044} alanının kuzey ucunda durur; düşürdüğü {item:273658} {quest:96294} görevini başlatır. {npc:264082} elittir: grup kurman önerilir.",
	-- {item:273658} Bloody Parchment · {npc:264082} Broodmother Valraxx
	["{item:273658}, from {npc:264082}: it does not drop for everyone"] = "{item:273658}, {npc:264082} düşürür: herkese düşmez",

	-- Step 50: The Earthen Ring
	-- {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["Back south to the camp, then up into {zone:1456} for the flight to {area:378}."] = "Güneye, kampa dön, sonra {area:378} uçuşu için yukarı, {zone:1456}'a çık.",

	-- Step 51: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 52: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:2995} Tal
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419}, {area:1640} altındaki mağaralar olan {area:2197} içinde, {npc:2995}'ın batısında durur.",

	-- Step 53: Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["{zone:1456}'s central rise"] = "{zone:1456}'ın ortadaki yükseltisi",

	-- Step 54: Thunder Bluff
	-- {area:1638} Thunder Bluff · {npc:2995} Tal
	["Into {area:1638} by a lift: {npc:2995}, the wind rider master, stands on the central rise. Take his flight path if you don't know it yet."] = "Asansörle {area:1638}'a çık: wind rider ustası {npc:2995} ortadaki yükseltide durur. Uçuş noktasını henüz bilmiyorsan al.",
	-- {npc:3057} Cairne Bloodhoof · {area:1638} Thunder Bluff · {quest:93739} Exploring the Horde
	["Speak with {npc:3057}, in {area:1638}: {quest:93739}"] = "{area:1638}'taki {npc:3057} ile konuş: {quest:93739}",
	-- {npc:3057} Cairne Bloodhoof
	["Talk to {npc:3057}"] = "{npc:3057} ile konuş",

	-- Step 55: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:4721} stands a short walk east of {npc:2995}."] = "{npc:4721}, {npc:2995}'ın kısa bir yürüyüş doğusunda durur.",
	-- {npc:4721} Zangen Stonehoof · {npc:4722} Rau Cliffrunner · {area:484} Freewind Post
	["{npc:4721}: {npc:4722} at {area:484}, later in this guide"] = "{npc:4721}: bu rehberin ilerisinde {area:484} karakolundaki {npc:4722}",

	-- Step 56: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {quest:1195} The Sacred Flame · {npc:2995} Tal
	["The phial is already with {npc:4721}: take {quest:1195} from him, a short walk east of {npc:2995}."] = "Şişeyi {npc:4721}'a zaten teslim ettin: {npc:2995}'ın kısa bir yürüyüş doğusunda ondan {quest:1195} görevini al.",

	-- Step 57: Tah Winterhoof
	-- {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:3024} stands beside {npc:4721}, east of {npc:2995}."] = "{npc:3024}, {npc:2995}'ın doğusunda, {npc:4721}'un yanında durur.",

	-- Step 58: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Buradayken {spell:199} becerisini {npc:11869} adlı eğitmenden öğren (10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 59: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {zone:1441} Thousand Needles · {area:2237} Whitereach Post
	["{npc:3441} stands on {area:1641}, the southern rise, beside the hunter trainers: {quest:1131} prowls the far north-west of {zone:1441}, beyond {area:2237}, later in this guide."] = "{npc:3441}, güney yükseltisi olan {area:1641} üzerinde, Hunter eğitmenlerinin yanında durur: {quest:1131}, bu rehberin ilerisinde, {zone:1441} bölgesinin uzak kuzeybatısında, {area:2237} karakolunun ötesinde dolaşır.",

	-- Step 60: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "{area:378}'ya uç",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 61: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge · {area:2237} Whitereach Post
	["{npc:3433} works at his forge a few steps from the flight master: his ore sample comes from the Gravelsnout kobolds west of {area:2237}, later in this guide."] = "{npc:3433}, uçuş ustasından birkaç adım ötedeki demirhanesinde çalışır: istediği cevher örneği, bu rehberin ilerisinde {area:2237} karakolunun batısındaki Gravelsnout kobold'larından çıkar.",

	-- Step 62: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo · {area:485} Great Lift
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole south of {area:378}, on the road to the {area:485}."] = "{npc:5899}'ın kulübesi, {area:378} kampının güneyindeki quilboar sulama yerinin üstündeki sırtta, {area:485} asansörüne giden yoldadır.",
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["for {npc:5901}, south of {area:392}: next guide"] = "{area:392}'in güneyindeki {npc:5901} için: sonraki rehberde",

	-- Step 63: Feegly the Exiled
	-- {area:485} Great Lift · {npc:3421} Feegly the Exiled · {area:359} Bael Modan · {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox · {area:2157} Bael'dun Keep
	["Just east of the road to the {area:485}, {npc:3421} camps south of {area:359}: his {item:5038} sits in {object:3646} inside {area:2157}."] = "",

	-- Step 64: The Tear of the Moons
	-- {area:2157} Bael'dun Keep · {npc:3414} General Twinbraid
	["Inside {area:2157}'s central hall, {npc:3414} (30) stands beside his Strongbox. Clear the nearby Officers (26) and Riflemen (24-25) first, then fight Twinbraid alone and loot the Strongbox."] = "",
	-- {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox
	["{item:5038}, from {object:3646}"] = "",

	-- Step 65: Feegly the Exiled
	-- {npc:3421} Feegly the Exiled · {area:485} Great Lift
	["Back south to {npc:3421}, then head west to the {area:485}."] = "",

	-- Step 66: Great Lift
	-- {npc:12576} Grish Longrunner · {npc:10079} Brave Moonhorn · {area:485} Great Lift · {area:484} Freewind Post
	["{npc:12576} and {npc:10079} wait at the top of the {area:485}: Maggran's letter is for {npc:12576}, and Moonhorn's message goes down to {area:484} with you."] = "{npc:12576} ve {npc:10079}, {area:485} asansörünün tepesinde bekler: Maggran'ın mektubu {npc:12576} için, Moonhorn'un mesajını da {area:484} karakoluna sen götürürsün.",
	-- {npc:10079} Brave Moonhorn · {npc:10537} Cliffwatcher Longhorn · {area:484} Freewind Post
	["{npc:10079}, at the top of the lift: {npc:10537} at {area:484}"] = "{npc:10079}, asansörün tepesinde: {area:484} karakolundaki {npc:10537}",

	-- Step 67: Freewind Post's lift
	-- {area:484} Freewind Post
	["{area:484}'s lift"] = "{area:484} asansörü",

	-- Step 68: Freewind Post
	-- {area:484} Freewind Post
	["Ride the lift down, then follow the road east through the canyons to {area:484}, a Tauren village on top of the mesas. Its lift is on the north side."] = "Asansörle aşağı in, sonra kanyonların arasından doğuya giden yolu takip ederek {area:484}'a git; burası mesaların tepesinde bir Tauren köyüdür. Asansörü kuzey taraftadır.",
	-- {npc:10377} Elu
	["{npc:10377}, by the wind rider master"] = "{npc:10377}, wind rider ustasının yanında",
	-- {npc:10537} Cliffwatcher Longhorn
	["The Wanted poster beside {npc:10537}"] = "{npc:10537}'un yanındaki Wanted ilanı",
	-- {npc:4877} Jandia · {area:2237} Whitereach Post
	["{npc:4877}'s two harpy quests come on the next Freewind stop; their den is on the way back from {area:2237}."] = "{npc:4877}'nın iki harpi görevi bir sonraki Freewind durağında gelir; inleri {area:2237} karakolundan dönüş yolundadır.",

	-- Step 69: Rau Cliffrunner
	-- {npc:4722} Rau Cliffrunner · {area:484} Freewind Post · {npc:4721} Zangen Stonehoof
	["{npc:4722} stands in {area:484}: {npc:4721}'s filled phial is for him."] = "{npc:4722}, {area:484} karakolunda durur: {npc:4721}'un dolu şişesi onun için.",
	-- {npc:4722} Rau Cliffrunner · {object:20807} Ancient Brazier · {area:1557} Splithoof Hold
	["{npc:4722}: the {object:20807} in {area:1557}, among the Galak camps"] = "{npc:4722}: Galak kamplarının arasında, {area:1557} içindeki {object:20807}",

	-- Step 70: Alien Egg
	["Take the lift down. The egg lies in a nest on the canyon floor in one of three spots: south-east of the mesas (52.3,55.2), east (56.4,50.4) or south-west (37.6,56.1)."] = "Asansörle aşağı in. Yumurta, kanyon tabanında üç yerden birindeki bir yuvadadır: mesaların güneydoğusu (52.3,55.2), doğusu (56.4,50.4) ya da güneybatısı (37.6,56.1).",

	-- Step 71: Galak centaurs
	["Galak centaurs"] = "Galak centaur'ları",
	-- {npc:10617} Galak Messenger · {area:2237} Whitereach Post · {npc:216463} Ailgrha Splittusk
	-- plural, as words: Ravaging Tempests = {npc:216474} Ravaging Tempest
	["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks a long path between the camps: if you meet him, kill him, his note starts a quest for {area:2237}. Don't wait for him. Careful: storm elementals roam the canyon floor around the camps: Stormheart (30), the Ravaging Tempests (40) and {npc:216463} (38), all elite. Keep clear of them."] = "Galak kampları Freewind'in kuzeyindeki kanyonu doldurur; her kampta Scout, Wrangler ve Windchaser'lar bir arada bulunur. Yalnız bir {npc:10617}, kamplar arasında uzun bir yol yürür: karşılaşırsan öldür, notu {area:2237} karakolu için bir görev başlatır. Onu bekleme. Dikkat: kampların çevresinde kanyon tabanında fırtına elementalleri dolaşır: Stormheart (30), Ravaging Tempest'ler (40) ve {npc:216463} (38), hepsi elit. Onlardan uzak dur.",
	-- {npc:10617} Galak Messenger · {quest:4881} Assassination Plot
	["{npc:10617}'s {quest:4881}, if you meet him"] = "{npc:10617}'ın {quest:4881} görevi, karşılaşırsan",

	-- Step 72: Splithoof Hold
	-- {area:1557} Splithoof Hold · {object:20807} Ancient Brazier · {item:5868} Filled Etched Phial · {item:5869} Cloven Hoof · {npc:2986} Dorn Plainstalker
	-- plural, as words: Galak Flame Guards = {npc:7404} Galak Flame Guard
	["A short walk north of the Galak camps, the cave of {area:1557} leads down to its deepest chamber, where the {object:20807} burns. Use the {item:5868} on it, then loot the {item:5869} at once: the flame only stays out briefly, and if it relights the phial is gone. Then east to {npc:2986}'s mesa.\nCareful: Two Galak Flame Guards (30) stand by the brazier and a centaur guard walks the cave: pull them away one at a time before you douse the flame."] = "Galak kamplarının kısa bir yürüyüş kuzeyinde, {area:1557} mağarası {object:20807} mangalının yandığı en derin odasına iner. {item:5868} eşyasını mangalın üzerinde kullan, sonra {item:5869} eşyasını hemen topla: alev yalnızca kısa bir süre söner, yeniden yanarsa şişe gider. Sonra doğuya, {npc:2986}'ın mesasına git.\nDikkat: mangalın yanında iki Galak Flame Guard (30) durur ve mağarada bir centaur muhafızı dolaşır: alevi söndürmeden önce onları teker teker uzağa çek.",
	-- {item:5868} Filled Etched Phial · {object:20807} Ancient Brazier
	["{item:5868}, at the {object:20807}"] = "{item:5868}, {object:20807} başında",
	-- {item:5869} Cloven Hoof · {object:20807} Ancient Brazier
	["{item:5869}, from the {object:20807}"] = "{item:5869}, {object:20807} içinden",

	-- Step 73: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {quest:1149} Test of Faith
	["{npc:2986} stands on a mesa top east of the Galak camps. Taking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "{npc:2986}, Galak kamplarının doğusundaki bir mesanın tepesinde durur. Onun {quest:1149} görevini aldığında uzak batıda yüksek bir uçurumun üstüne gönderilirsin: taş patikayı tahta kalasların sonuna kadar takip et ve oradan aşağı adım at, güvenle inersin. Başka bir yerden atlarsan düşüp ölürsün.",
	-- {npc:2986} Dorn Plainstalker
	["{npc:2986}, below ground"] = "{npc:2986}, yer altında",
	["the end of the planks"] = "kalasların sonu",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}: {npc:4490}, karakolun batısındaki harpi ininde",
	-- {quest:1150} Test of Endurance · {npc:4490} Grenka Bloodscreech
	["{quest:1150} ({npc:4490}, 31) waits for the next Freewind visit, at about 30: keep it."] = "{quest:1150} ({npc:4490}, 31) yaklaşık 30. seviyedeki bir sonraki Freewind ziyaretini bekler: görevi elinde tut.",

	-- Step 74: Freewind Post
	-- {npc:11116} Innkeeper Abeqwa · {npc:4877} Jandia
	["{npc:11116}, beside {npc:4877}"] = "{npc:11116}, {npc:4877}'nın yanında",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}, inside the inn: {area:487}, south-west of the post, on the way back from Whitereach"] = "{npc:4877}, hanın içinde: {area:487}, karakolun güneybatısında, Whitereach dönüşü yol üstünde",

	-- Step 76: Darkcloud Pinnacle
	-- {area:2097} Darkcloud Pinnacle
	-- plural, as words: Document Chests = {object:176344} Document Chest
	["West of Freewind, the Grimtotem camps below {area:2097}. The Secret Notes are in Document Chests at the south-east, south-west and north-west camps."] = "Freewind'in batısında, {area:2097} zirvesinin altındaki Grimtotem kampları. Secret Notes, güneydoğu, güneybatı ve kuzeybatı kamplarındaki Document Chest'lerdedir.",
	-- {object:176344} Document Chest
	["{object:176344}, south-east camp"] = "{object:176344}, güneydoğu kampı",
	-- {object:176344} Document Chest
	["{object:176344}, south-west camp"] = "{object:176344}, güneybatı kampı",
	-- {object:176344} Document Chest
	["{object:176344}, north-west camp"] = "{object:176344}, kuzeybatı kampı",

	-- Step 77: Level 28
	["Level 28"] = "28. seviye",
	-- {npc:10646} Lakota Windsong · {area:2797} Blackfathom Deeps
	["Short of 28? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "28. seviyeye ulaşmadın mı? Bu kampların çevresindeki Grimtotem'ler (25-28) tam uygun seviyede: {npc:10646} için tırmanmadan önce birkaç tane daha öldür. 28. seviyeye ulaşınca bu adım kendiliğinden atlanır. Ya da bir grupla onun yerine {area:2797} zindanına gir.",
	-- {area:2097} Darkcloud Pinnacle
	["Grimtotem camps below {area:2097}"] = "{area:2097} zirvesinin altındaki Grimtotem kampları",
	-- {npc:10759} Grimtotem Stomper
	["grind on {npc:10759}"] = "{npc:10759} keserek XP topla",

	-- Step 78: Lakota Windsong
	-- {area:485} Great Lift · {area:2097} Darkcloud Pinnacle · {npc:10896} Arnak Grimtotem
	["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10896} (29) stands among his guards there: clear the guards, then {npc:10896}."] = "{area:485} sapma uyarısı: ok {area:2097} zirvesine çıkan patikayı kaçırabilir. Kanyon tabanındaysan patikayı ve ip köprüleri takip ederek {area:2097} zirvesine çık. {npc:10896} (29) orada muhafızlarının arasında durur: önce muhafızları temizle, ardından {npc:10896} ile savaş.",

	-- Step 79: Escort Lakota Windsong
	-- {npc:10646} Lakota Windsong
	["Escort {npc:10646}"] = "{npc:10646} eskortu",
	-- {npc:10646} Lakota Windsong · {npc:10896} Arnak Grimtotem
	["{npc:10646} is held captive beside where {npc:10896} stood: free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "{npc:10646}, {npc:10896} adlı liderin durduğu yerin yanında tutsak tutulur: onu serbest bırak ve aşağı inerken koru; yolda Grimtotem pusucuları sana saldırır.",

	-- Step 80: Highperch
	-- {area:482} Highperch
	-- plural, as words: Highperch Patriarchs = {npc:4110} Highperch Patriarch
	["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "Whitereach'in batısında wyvern'ler {area:482} uçurumlarında yuva yapar; yumurtalar yuvalardadır.\nDikkat: 28-29. seviye wyvern'ler tepede uçar ve uyarı vermeden çekilebilir. Alttaki ilk sütunu geçince üç wyvern'lik bir grup sana pusu kurabilir. Highperch Patriarch'lar (30-31) ve nadir Heartrazor (32) da burada yuva yapar: çevrelerinden dolaş.",

	-- Step 81: Escort Pao'ka Swiftmountain
	-- {npc:10427} Pao'ka Swiftmountain
	["Escort {npc:10427}"] = "{npc:10427} eskortu",
	-- {npc:10427} Pao'ka Swiftmountain · {area:2237} Whitereach Post
	["{npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "{npc:10427}, yuvalama alanının doğu tarafında bekler: onu serbest bırak ve {area:2237} karakoluna dönüş yürüyüşünde hayatta tut.",

	-- Step 82: Whitereach Post
	-- {npc:10428} Motega Firemane · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle
	["{npc:10428}: the {item:12732} grows among the Grimtotem camps below {area:2097}, on the way back east"] = "{npc:10428}: {item:12732}, doğuya dönerken {area:2097} zirvesinin altındaki Grimtotem kamplarının arasında yetişir",

	-- Step 83: Kanati Greycloud
	-- {npc:10617} Galak Messenger · {npc:10638} Kanati Greycloud · {area:2237} Whitereach Post
	["Only if the {npc:10617} dropped his plot for you: {npc:10638} stands at {area:2237}."] = "Yalnızca {npc:10617} sana planı düşürdüyse: {npc:10638}, {area:2237} karakolunda durur.",

	-- Step 85: Hypercapacitor Gizmo
	-- {npc:10992} Enraged Panther
	["The {npc:10992} is a level 30 elite. Most classes can solo it at level 32, but some may need a group."] = "{npc:10992} 30. seviye bir elittir. Çoğu sınıf onu 32. seviyede tek başına kesebilir, ama bazılarının gruba ihtiyacı olabilir.",

	-- Step 86: Whitereach Post
	-- {npc:10720} Galak Assassin · {npc:10638} Kanati Greycloud
	["Kill the {npc:10720} that comes for {npc:10638}"] = "{npc:10638} için gelen {npc:10720} adlı suikastçıyı öldür",

	-- Step 89: Gravelsnout kobolds and Steelsnap
	-- {quest:1131} Steelsnap
	["Gravelsnout kobolds and {quest:1131}"] = "Gravelsnout kobold'ları ve {quest:1131}",
	-- {quest:1131} Steelsnap · {npc:3441} Melor Stonehoof
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger · Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["North-west of Whitereach Post the Gravelsnout Diggers and Surveyors dig in the far western hills; one of them drops the ore sample. {quest:1131}, a lone hyena, prowls the same hills with the Pesterhide Snarlers: his rib is {npc:3441}'s.\nCareful: {quest:1131} is level 30 and the kobolds 28-29: pull them one at a time."] = "Whitereach Post'un kuzeybatısında Gravelsnout Digger ve Surveyor'lar uzak batı tepelerinde kazı yapar; içlerinden biri cevher örneğini düşürür. Yalnız bir sırtlan olan {quest:1131}, aynı tepelerde Pesterhide Snarler'larla birlikte dolaşır: kaburgası {npc:3441} için.\nDikkat: {quest:1131} 30. seviye, kobold'lar 28-29: onları teker teker çek.",
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger
	["Ore Sample, from the Gravelsnout Diggers and Surveyors"] = "Ore Sample, Gravelsnout Digger ve Surveyor'lardan",

	-- Step 90: Incendia Agave
	-- {area:2237} Whitereach Post · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle · {npc:216463} Ailgrha Splittusk
	["Back east past {area:2237}: the {item:12732} grows on the ground along the north-western edge of the Grimtotem camps below {area:2097}. Stay along these four north-western plants and let them respawn rather than pushing east.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "",

	-- Step 91: Roguefeather Den
	-- {area:487} Roguefeather Den · {npc:4877} Jandia · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["South of Darkcloud Pinnacle the Screeching harpies hold {area:487}; {npc:4877}'s stolen supplies lie on the ground around it.\nCareful: the harpies (28-29) stand in packs and the Windcallers cast from range: pull at the edge. {npc:4490} (31) waits deeper in the den: leave her for {npc:2986}'s {quest:1150} at about 30, in the next guide."] = "Darkcloud Pinnacle'ın güneyinde Screeching harpileri {area:487} inini tutar; {npc:4877}'nın çalınan erzakları inin çevresinde yerde durur.\nDikkat: harpiler (28-29) gruplar halinde durur ve Windcaller'lar uzaktan büyü yapar: kenardan çek. {npc:4490} (31) inin daha derininde bekler: onu sonraki rehberde, yaklaşık 30. seviyede {npc:2986}'ın {quest:1150} görevine bırak.",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}, inin çevresinde yerde",

	-- Step 92: Freewind Post
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "Doğuya, {area:484} karakoluna dön.",
	-- {npc:10645} Thalia Amberhide
	["{npc:10645}, inside"] = "{npc:10645}, içeride",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}, hanın içinde",
	-- {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["Keep {npc:2986}'s {quest:1150}: Grenka comes with the next Freewind visit, at about 30."] = "{npc:2986}'ın {quest:1150} görevini elinde tut: Grenka, yaklaşık 30. seviyedeki bir sonraki Freewind ziyaretinde gelir.",

	-- Step 93: Fly to Thunder Bluff
	-- {area:484} Freewind Post
	["{area:484} flight master"] = "{area:484} uçuş ustası",

	-- Step 94: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441} on {area:1641} takes {quest:1131}'s rib and offers {quest:1136} (killed in {zone:1416} on 30-40/05)."] = "",
	-- {npc:3441} Melor Stonehoof · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441}: {quest:1136}, in {zone:1416}"] = "",

	-- Step 95: Magatha Grimtotem
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {area:2097} Darkcloud Pinnacle
	["{npc:4046} stands on the {area:1639}, east across the bridges. Her next quest, Arikara, goes back to {area:2097} and Whitereach: leave it, the route does not go back there."] = "{npc:4046}, köprülerin karşısında doğudaki {area:1639} üzerinde durur. Sonraki görevi Arikara, seni {area:2097} zirvesine ve Whitereach'e geri gönderir: alma, rota oraya geri dönmez.",

	-- Step 96: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "{area:431}'a uç",
	-- {area:431} Splintertree Post · {quest:6383} The Ashenvale Hunt · {quest:2} Sharptalon's Claw · {quest:247} The Hunt Completed · {area:378} Camp Taurajo
	["Now at level 30, fly to {area:431} to finish {quest:6383} ({quest:2} and {quest:247}, 5,500 XP together) before heading to {area:378}."] = "",

	-- Step 97: Sharptalon
	-- {npc:12676} Sharptalon · {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["{npc:12676} (level 31) prowls the woods south-east of the Warsong lumber camp, a short walk south of {area:431}. Pull her alone away from the Outrunners, loot her claw and accept {quest:2}."] = "",

	-- Step 98: Fly to Splintertree Post: Sharptalon's Claw
	-- {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["Fly to {area:431}: {quest:2}"] = "",
	-- {quest:2} Sharptalon's Claw · {area:431} Splintertree Post · {npc:12696} Senani Thunderheart
	["You already carry {quest:2}: fly to {area:431} to turn it in to {npc:12696}."] = "",

	-- Step 99: Splintertree Post
	-- {npc:12696} Senani Thunderheart
	["Back north to {npc:12696} beside the Splintertree flight master for both final hunt hand-ins."] = "",

	-- Step 100: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo · {quest:1153} A New Ore Sample
	["Fly to {area:378} to hand in {quest:1153} beside the flight master."] = "",

	-- Step 101: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433} takes the ore sample beside the flight master. The next guide flies on from here."] = "{npc:3433}, uçuş ustasının yanında cevher örneğini alır. Sonraki rehber buradan uçar.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east past {area:2237}: the {item:12732} grows on the ground among the Grimtotem camps below {area:2097}. Start with the three plants close together at the camps' north-western edge, where the arrow points, and stay on that side; the agave comes back while you work.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "Doğuya dönüp {area:2237} karakolunu geç: {item:12732}, {area:2097} zirvesinin altındaki Grimtotem kamplarının arasında yerde yetişir. Okun gösterdiği yerde, kampların kuzeybatı kenarında birbirine yakın üç bitkiyle başla ve o tarafta kal; sen çalışırken agave yeniden çıkar.\nDikkat: Ravaging elementaller (38-40) ve {npc:216463} (38, elit), yaklaşık 36,35'ten itibaren kampların güneyini ve doğusunu tutar: agave peşinde onları geçme.",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. If your hearthstone is ready, hearth to {area:378} and fly from there instead."] = "Seereth'in kampından yol boyunca doğuya, Crossroads'un wind rider ustasına git ve {area:2897} karakoluna uç. Hearthstone hazırsa onun yerine {area:378} kampına dön ve oradan uç.",
	-- ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "Splintertree'nin kuzeybatısında Felmusk satyr'ları ormanda kamp kurmuş. Her satyr boynuz düşürebilir. Dikkat: Felmusk Rogue ve Shadowstalker'lar gizlilik içinde dolaşır ve savaşa uyarı vermeden katılır.",
	-- ["The night elf {quest:6503} (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them."] = "Gece elfi {quest:6503} (23-24) kereste kampının güneyindeki ve güneydoğusundaki ormanda sinsice dolaşır; gizlilik kullanırlar, gözünü dört aç.",
	-- ["{npc:3441} on {area:1641} takes {quest:1131}'s rib."] = "{area:1641} üzerindeki {npc:3441}, {quest:1131} adlı sırtlanın kaburgasını alır.",
}
