-- Turkish (trTR): the guide forever/alliance/30-40/03-ashenvale (forever/alliance/30-40/03-ashenvale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "{zone:1455}'a giden tram",

	-- Step 2: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",

	-- Step 3: Red Jack Flint
	-- {npc:4455} Red Jack Flint · {area:2103} Menethil Keep
	["{npc:4455} stands by {area:2103}'s door, just north of the flight master."] = "{npc:4455}, uçuş ustasının hemen kuzeyinde, {area:2103}'in kapısının yanında duruyor.",
	-- {quest:1132} Fiora Longears
	["For {quest:1132} in Theramore's inn, where this guide's boat goes"] = "Theramore'daki handa bulunan {quest:1132} için (bu rehberdeki gemi oraya gidiyor)",

	-- Step 4: Glorin Steelbrow
	-- {npc:1217} Glorin Steelbrow · {area:2104} Deepwater Tavern · {npc:4963} Mikhail · {npc:5082} Vincent Hyal
	["{npc:1217} stands in the {area:2104}, south of the keep, where {npc:4963} and {npc:5082} wait too."] = "{npc:1217}, kalenin güneyindeki {area:2104}'da duruyor; {npc:4963} ve {npc:5082} de orada bekliyor.",
	["Inside"] = "İçeride",

	-- Step 5: Waterlogged Chest
	["The wreck of the Flying Osprey lies in the shallows south of the keep."] = "Flying Osprey'in enkazı kalenin güneyindeki sığlıkta yatıyor.",

	-- Step 6: Lightforge Ingots
	-- plural, as words: Lightforge Ingots = {item:2702} Lightforge Ingot
	["Lightforge Ingots"] = "Lightforge Ingots",
	["The Bluegill murlocs on the beach south-west of Menethil carry the ingots."] = "Külçeleri Menethil'in güneybatısındaki sahilde bulunan Bluegill murloc'ları taşıyor.",
	-- {item:2702} Lightforge Ingot
	["{item:2702}; underwater"] = "{item:2702}; su altında",

	-- Step 7: Glorin Steelbrow
	-- {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {zone:1417} Arathi Highlands
	["For {npc:1416} in {zone:1453}, on the {zone:1417} guide's {zone:1453} stop"] = "",

	-- Step 8: Deepwater Tavern
	-- {quest:1248} The Missing Diplomat · {npc:4963} Mikhail
	["Tapoke Jahn (34) slips out of the tavern once you take {quest:1248}: stay close behind him. He turns on you outside, a friend joins him, and he gives up once badly hurt. If you lose him the quest fails: abandon it and take it again from {npc:4963}."] = "{quest:1248} görevini aldığında Tapoke Jahn (34) handan sıvışır: hemen arkasında kal. Dışarıda sana saldırır, bir arkadaşı da ona katılır; ağır yaralanınca pes eder. Onu kaybedersen görev başarısız olur: görevi iptal et ve {npc:4963}'den yeniden al.",

	-- Step 10: Theramore
	["Theramore"] = "Theramore",
	-- {area:514} Foothold Citadel · {npc:5083} Clerk Lendry · {npc:4964} Commander Samaul
	["The flight master stands by the gate of {area:514}; {npc:5083} and {npc:4964} are inside the citadel."] = "Uçuş ustası {area:514}'in kapısının yanında duruyor; {npc:5083} ve {npc:4964} kalenin içinde.",
	-- {npc:5083} Clerk Lendry
	["{npc:5083}, on the top floor"] = "{npc:5083}, en üst katta",
	-- {npc:4964} Commander Samaul
	["{npc:4964}, on the top floor"] = "{npc:4964}, en üst katta",
	-- {npc:4964} Commander Samaul · {area:503} Sentry Point
	["{npc:4964}: {area:503} is the watchtower on the road west, next"] = "{npc:4964}: sırada batı yolundaki gözetleme kulesi {area:503} var",
	-- {quest:1132} Fiora Longears
	["{quest:1132}, inside the inn in the north of town"] = "{quest:1132}, kasabanın kuzeyindeki hanın içinde",
	-- {npc:4456} Fiora Longears · {area:415} Astranaar
	["{npc:4456}'s next errand goes to {area:415}, off this route: leave it."] = "{npc:4456}'ın bir sonraki işi bu rotanın dışındaki {area:415}'a gidiyor: bu görevi alma.",
	-- {quest:1132} Fiora Longears · {zone:1441} Thousand Needles
	["{quest:1132}: the wyverns are in {zone:1441}, later in this guide"] = "{quest:1132}: wyvern'ler bu rehberde daha sonra, {zone:1441}'da",

	-- Step 11: Sentry Point
	-- {area:503} Sentry Point · {area:403} Shady Rest Inn · {npc:4967} Archmage Tervosh
	["Follow the road north-west out of Theramore to the watchtower at {area:503}, where the road to the {area:403} turns west. Look around the tower: {npc:4967} appears at its foot, and you hand the quest in to him there."] = "Theramore'dan çıkan yol boyunca kuzeybatıya, {area:403}'e giden yolun batıya döndüğü yerdeki {area:503} gözetleme kulesine git. Kulenin çevresine bak: {npc:4967} kulenin dibinde belirir ve görevi orada ona teslim edersin.",
	-- {npc:4967} Archmage Tervosh
	["{npc:4967}, at the foot of the tower"] = "{npc:4967}, kulenin dibinde",
	-- {npc:4967} Archmage Tervosh · {npc:4966} Private Hendel · {area:504} North Point Tower · {zone:1445} Dustwallow Marsh
	["{npc:4967}: {npc:4966} holds {area:504}, for the {zone:1445} visit at 39"] = "{npc:4967}: {npc:4966} {area:504}'ı tutuyor; 39. seviyedeki {zone:1445} ziyareti için",
	-- {npc:4966} Private Hendel · {zone:1445} Dustwallow Marsh
	["Take Tervosh's next errand now: he stands here only right after the hand-in. {npc:4966} waits for the next {zone:1445} visit, at about 39."] = "Tervosh'un bir sonraki işini şimdi al: yalnızca teslimden hemen sonra burada duruyor. {npc:4966} yaklaşık 39. seviyedeki bir sonraki {zone:1445} ziyaretini bekliyor.",

	-- Step 12: The Shady Rest Inn
	-- {zone:1413} Barrens
	["Follow the road west to the burned inn on the road toward the {zone:1413}: the black shield and Reethe's guard badge lie in the ashes and the hoofprints are in the mud beside the inn."] = "{zone:1413}'a giden yol üzerindeki yanmış hana kadar yol boyunca batıya git: siyah kalkan ve Reethe'in muhafız rozeti küllerin arasında, toynak izleri de hanın yanındaki çamurda.",
	-- {object:21042} Theramore Guard Badge
	["{object:21042}: for Captain Vimes, on the way back through Theramore"] = "{object:21042}: Theramore'dan geri geçerken Captain Vimes için",

	-- Step 13: Into Barrens
	-- {zone:1413} Barrens
	["Into {zone:1413}"] = "{zone:1413}'a gir",

	-- Step 14: Takar the Seer
	-- {zone:1413} Barrens · {npc:6244} Takar the Seer · {area:378} Camp Taurajo
	["On the road south through the {zone:1413}, {npc:6244} camps east of the road, north-east of {area:378}; come in from the east and keep clear of the Horde guards."] = "{zone:1413}'dan güneye giden yolda {npc:6244}, {area:378}'nun kuzeydoğusunda, yolun doğusunda kamp kurmuş; doğudan yaklaş ve Horde muhafızlarından uzak dur.",
	-- {quest:1738} Heartswood · {zone:1440} Ashenvale · {zone:1443} Desolace
	["{quest:1738}: in {zone:1440}, on the way to {zone:1443}"] = "{quest:1738}: {zone:1443}'e giderken {zone:1440}'de",
	-- {quest:65602} What Is Love? · {item:190309} Wooden Figurine · {quest:1738} Heartswood
	["{quest:65602}: the incubus, beside the succubus; the {item:190309} is near the {quest:1738}"] = "{quest:65602}: succubus'un yanındaki incubus; {item:190309} {quest:1738}'un yakınında",

	-- Step 15: Myriam Moonsinger
	-- {npc:12866} Myriam Moonsinger · {area:1316} Razorfen Downs · {area:485} Great Lift
	-- plural, as words: Razorfen Battleguards = {npc:7873} Razorfen Battleguard · Death's Head Cultists = {npc:7872} Death's Head Cultist
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:12866} stands by the entrance of {area:1316}, a few hundred yards north-east of the top of the {area:485}; the Razorfen Battleguards, Thornweavers and Death's Head Cultists (33-34, elite) hold the thorny slopes around her. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:12866}, {area:485}'in tepesinin birkaç yüz yard kuzeydoğusunda, {area:1316} girişinin yanında duruyor; çevresindeki dikenli yamaçları Razorfen Battleguards, Thornweavers ve Death's Head Cultists (33-34, elit) tutuyor. Yalnızsan atla.",

	-- Step 16: Henrig Lonebrow's Journal
	-- {area:485} Great Lift · {zone:1441} Thousand Needles · {item:5791} Henrig Lonebrow's Journal · {area:2097} Darkcloud Pinnacle
	["Down the {area:485} into {zone:1441}. Careful: wait on the platform until the lift is level with it before you step on, and stay on it until it stops; the drop beside it kills. {item:5791} lies a couple of hundred yards north-east of the lift's foot, in {area:2097}, where the Grimtotems (25-27) camp."] = "{area:485} ile aşağı, {zone:1441}'a in. Dikkat: binmeden önce asansör platformla aynı hizaya gelene kadar platformda bekle ve durana kadar üzerinde kal; yanındaki boşluğa düşmek öldürür. {item:5791}, asansörün dibinin birkaç yüz yard kuzeydoğusunda, Grimtotem'lerin (25-27) kamp kurduğu {area:2097}'da yatıyor.",
	-- {item:5791} Henrig Lonebrow's Journal · {npc:4048} Falfindel Waywarder · {area:482} Highperch
	["{item:5791}: for {npc:4048}, just past {area:482}"] = "{item:5791}: {area:482}'ü hemen geçince {npc:4048} için",

	-- Step 17: Highperch
	-- {area:482} Highperch
	["West to the wyverns' cliffs at {area:482}. Every wyvern there can drop a venom sac."] = "Batıya, {area:482}'teki wyvern uçurumlarına git. Oradaki her wyvern zehir kesesi düşürebilir.",

	-- Step 18: Falfindel Waywarder
	-- {npc:4048} Falfindel Waywarder · {npc:11826} Kristy Grant · {area:482} Highperch · {zone:1444} Feralas · {area:489} Thalanaar · {area:1717} Razorfen Kraul
	["{npc:4048} and {npc:11826} camp together north of {area:482}, just over the border into {zone:1444} at {area:489}: hand {npc:4048} the journal (leave his {area:1717} follow-up) and take {npc:11826}'s Pesterhide pelt hunt."] = "",

	-- Step 19: Pesterhide Snarlers
	-- plural, as words: Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["Pesterhide Snarlers"] = "",
	-- {area:489} Thalanaar · {zone:1441} Thousand Needles
	-- plural, as words: Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["Pesterhide Snarlers (28-29) prowl the hills just north-east of {area:489} and down the border into {zone:1441}."] = "",

	-- Step 20: Kristy Grant
	-- {quest:98156} Packaged Pristine Pelts · {npc:11827} Kimberly Grant · {zone:1453} Stormwind
	["{quest:98156}: for {npc:11827} in {zone:1453}, at the start of 30-40/04b"] = "",

	-- Step 21: Thousand Needles
	-- {area:484} Freewind Post
	["East through the canyons. {area:484}, a Horde camp with guards, sits on the mesa here: keep to the canyon floor and give the foot of its lifts a wide berth."] = "Kanyonlardan doğuya git. Muhafızlı bir Horde kampı olan {area:484} buradaki düz tepenin üzerinde: kanyonun tabanında kal ve asansörlerinin dibinden uzak dur.",
	-- {area:482} Highperch
	["The canyons east of {area:482}"] = "{area:482}'ün doğusundaki kanyonlar",

	-- Step 23: Mirage Raceway
	-- {area:2240} Mirage Raceway
	["Follow the canyons east to the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "Kanyonları izleyerek doğuya, tuz düzlüklerine git. {area:2240}'deki goblin'ler ve gnome'lar tarafsızdır ve iki tarafa da görev verir.",
	-- {quest:5762} Hemet Nesingwary
	["For {quest:5762} in Stranglethorn, later"] = "Daha sonra Stranglethorn'daki {quest:5762} için",

	-- Step 24: Mirage Raceway: kill these as you meet them
	-- {area:2240} Mirage Raceway
	["{area:2240}: kill these as you meet them"] = "{area:2240}: karşına çıktıkça bunları öldür",
	-- {object:19868} Rocket Car Rubble · {npc:5935} Ironeye the Invincible
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver · Salt Flats Scavengers = {npc:4154} Salt Flats Scavenger · Saltstone Basilisks = {npc:4147} Saltstone Basilisk · Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise · Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide · Saltstone Gazers = {npc:4150} Saltstone Gazer
	["{object:19868} lies all over the flats. Scorpid Reavers, Salt Flats Scavengers and Saltstone Basilisks (30-31) roam the north half, Sparkleshell Tortoises (30-31) and Saltstone Crystalhides (32-33) the middle, and Saltstone Gazers (34-35) the southern flats.\nCareful: {npc:5935} (37, rare) roams the south-east of the flats, around 83-88,71-84: leave it be."] = "",
	-- {item:5795} Hardened Tortoise Shell
	-- plural, as words: Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise
	["{item:5795}, from the Sparkleshell Tortoises"] = "{item:5795}, Sparkleshell Tortoise'lardan",
	-- {npc:4078} Collin Mauren · {zone:1453} Stormwind
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk
	["Crystalized Scale, from the Saltstone Basilisks: eight for {npc:4078} in {zone:1453}"] = "Crystalized Scale, Saltstone Basilisk'lerden: {zone:1453}'deki {npc:4078} için sekiz tane",

	-- Step 25: Mirage Raceway
	-- {npc:4452} Kravel Koalbeard · {quest:1111} Wharfmaster Dizzywig · {area:392} Ratchet
	["{npc:4452}: for {quest:1111} on {area:392}'s dock, where this guide ends"] = "{npc:4452}: bu rehberin bittiği {area:392} iskelesindeki {quest:1111} için",
	-- {npc:4454} Fizzle Brassbolts · {zone:1418} Badlands
	["{npc:4454}: for Martek in the {zone:1418}, at the end of 30-40"] = "{npc:4454}: 30-40'ın sonunda {zone:1418}'deki Martek için",
	-- {npc:4630} Pozzik · {npc:3391} Gazlowe · {area:392} Ratchet
	["{npc:4630}: for {npc:3391} in {area:392}, on the way to the boat"] = "{npc:4630}: gemiye giderken {area:392}'teki {npc:3391} için",

	-- Step 26: Into Tanaris
	-- {zone:1446} Tanaris
	["Into {zone:1446}"] = "{zone:1446}'e gir",
	-- {area:439} Shimmering Flats · {zone:1446} Tanaris
	["From the raceway follow the road south out of the {area:439} into {zone:1446}."] = "Yarış pistinden, {area:439}'ten çıkan yolu izleyerek güneye, {zone:1446}'e git.",

	-- Step 27: Gadgetzan
	-- {area:976} Gadgetzan · {npc:7823} Bera Stonehammer
	["{area:976} is a short walk down the road; keep to it. {npc:7823}, the Alliance flight master, stands inside the walls."] = "{area:976} yolun biraz aşağısında; yoldan ayrılma. Alliance uçuş ustası {npc:7823}, surların içinde duruyor.",

	-- Step 28: Fly to Theramore
	["Fly to Theramore"] = "Theramore'a uç",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} uçuş ustası",

	-- Step 29: Theramore
	-- {npc:4456} Fiora Longears · {npc:4948} Adjutant Tesoran · {area:514} Foothold Citadel · {npc:4941} Caz Twosprocket
	["{npc:4456} is in the north of town, Captain Vimes and {npc:4948} on the top floor of {area:514}; {npc:4941} stands in the town."] = "{npc:4456} kasabanın kuzeyinde, Captain Vimes ve {npc:4948} {area:514}'in en üst katında; {npc:4941} de kasabada duruyor.",
	-- {zone:1445} Dustwallow Marsh
	["Vimes's next errand, The Deserters, is for the {zone:1445} visit at 39: leave it."] = "Vimes'ın bir sonraki işi The Deserters, 39. seviyedeki {zone:1445} ziyareti için: bu görevi alma.",

	-- Step 30: Ratchet
	-- {zone:1413} Barrens · {area:392} Ratchet · {area:35} Booty Bay · {npc:3391} Gazlowe · {quest:1111} Wharfmaster Dizzywig
	["From Theramore follow the road north-west through the marsh into the {zone:1413} and up the coast to {area:392}: Stranglethorn starts at {area:35}, across the sea. {area:392}'s gryphon master stands above the dock; {npc:3391} is upstairs in the house above it; {quest:1111} waits on the dock by the boat."] = "Theramore'dan bataklığın içinden geçen yolu izleyerek kuzeybatıya, {zone:1413}'a git ve kıyı boyunca yukarı, {area:392}'e çık: Stranglethorn denizin karşı yakasındaki {area:35}'de başlıyor. {area:392}'in grifon ustası iskelenin yukarısında duruyor; {npc:3391} onun üstündeki evin üst katında; {quest:1111} iskelede, geminin yanında bekliyor.",
	-- {npc:3391} Gazlowe · {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["{npc:3391}: for {npc:4631}, on {area:35}'s dock where the boat lands"] = "{npc:3391}: geminin yanaştığı {area:35} iskelesindeki {npc:4631} için",
	-- {quest:1111} Wharfmaster Dizzywig · {quest:1112} Parts for Kravel · {area:2240} Mirage Raceway
	["{quest:1111}: {quest:1112}, for {area:2240} at the start of 40-50/01 (keep it)"] = "",

	-- Step 31: To Ashenvale
	-- {zone:1440} Ashenvale
	["To {zone:1440}"] = "",
	-- {area:392} Ratchet · {zone:1413} Barrens · {zone:1440} Ashenvale · {area:2358} Forest Song · {zone:1443} Desolace
	["From {area:392}, head north-west through the northern {zone:1413} into eastern {zone:1440} ({area:2358}) on the way to {zone:1443}."] = "",
	-- {zone:1440} Ashenvale
	["Into {zone:1440}"] = "{zone:1440} bölgesine",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Boat to {area:35}"] = "{area:35}'e giden gemi",
	-- ["Dizzywig's next errand goes back to the {area:2240}, which the route next visits at 45: leave it."] = "Dizzywig'in bir sonraki işi seni {area:2240}'e geri gönderiyor; rota oraya bir dahaki sefere 45. seviyede uğruyor: bu görevi alma.",
	-- ["For {npc:1416} in {zone:1453}, after Stranglethorn"] = "Stranglethorn'dan sonra {zone:1453}'deki {npc:1416} için",
	-- ["{npc:4048} camps north of {area:482}, just over the border into {zone:1444} on the path up to {area:489}: hand him the journal. His next quest is inside {area:1717}: leave it."] = "{npc:4048}, {area:482}'ün kuzeyinde, sınırı geçip {zone:1444}'a girer girmez, {area:489}'a çıkan patikada kamp kurmuş: günlüğü ona teslim et. Bir sonraki görevi {area:1717}'un içinde: o görevi alma.",
	-- ["{object:19868} lies all over the flats. Scorpid Reavers and Salt Flats Scavengers roam the north half, Sparkleshell Tortoises (30-31) the middle of the flats: hunt them for the shells. Careful: Sparkleshell Snappers (34-35) wander the whole flats, and the Saltstone Gazers (34-35) and Scorpid Terrors (33-34) hold the far south: leave them and keep to the north half.\nCareful: {npc:5935} (37, rare) roams the south-east of the flats, around 83-88,71-84: leave it be."] = "{object:19868} düzlüğün her yerine dağılmış. Kuzey yarıda Scorpid Reavers ve Salt Flats Scavengers, düzlüğün ortasında Sparkleshell Tortoises (30-31) dolaşır: kabuklar için onları avla. Dikkat: Sparkleshell Snappers (34-35) bütün düzlükte dolaşır, en güneyi de Saltstone Gazers (34-35) ve Scorpid Terrors (33-34) tutuyor: onlara bulaşma ve kuzey yarıda kal.\nDikkat: {npc:5935} (37, nadir) düzlüğün güneydoğusunda, 83-88,71-84 civarında dolaşıyor: ona bulaşma.",
	-- ["{quest:1111}: for {npc:3945} in {area:35}, where the boat lands"] = "{quest:1111}: geminin yanaştığı {area:35}'deki {npc:3945} için",
	-- ["{quest:1111}: {quest:1039}, from {npc:8026} in {zone:1457}"] = "{quest:1111}: {zone:1457}'taki {npc:8026}'dan aldığın {quest:1039} görevi",
}
