-- Turkish (trTR): the guide forever/alliance/40-50/01b-riverglades (forever/alliance/40-50/01b-riverglades.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16724} Farholde Keep
	["About 90 quests in Forever's new zone, from {area:16724}: the level for its port and Western Front."] = "Forever'ın yeni bölgesinde, {area:16724}'ten başlayan yaklaşık 90 görev: limanı ve Western Front için uygun seviye.",

	-- Step 1: Ironforge flight master
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455} uçuş ustası",
	-- {zone:1426} Dun Morogh · {zone:1455} Ironforge · {area:69} Lakeshire
	["The Stranglethorn guide leaves Dwarves and Gnomes at their riding trainer in {zone:1426}: ride back west into {zone:1455}, where the flight to {area:69} leaves from the gryphon master."] = "Stranglethorn rehberi Dwarf ve Gnome'ları {zone:1426}'daki binicilik eğitmenlerinin yanında bırakır: batıya, {zone:1455}'a geri dön; {area:69}'a giden uçuş grifon ustasından kalkar.",

	-- Step 2: Into the Riverglades
	-- {zone:2548} Riverglades
	["Into the {zone:2548}"] = "{zone:2548} bölgesine",
	-- {zone:1455} Ironforge · {area:69} Lakeshire · {area:2417} Blackrock Pass · {zone:2548} Riverglades · {area:16737} Bristle Hills
	["Fly from {zone:1455} to {area:69} in Redridge, then follow the road north out of town and up through {area:2417}: it comes down into the western {zone:2548} by the {area:16737}."] = "{zone:1455}'dan Redridge'deki {area:69}'a uç, sonra yolu izleyerek kasabadan kuzeye çık ve {area:2417} üzerinden yukarı tırman: yol {area:16737} yakınında batı {zone:2548} bölgesine iner.",
	-- {zone:2548} Riverglades
	["The western {zone:2548}"] = "Batı {zone:2548}",

	-- Step 3: Scout Bolain
	-- {npc:260026} Scout Bolain · {zone:1434} Stranglethorn Vale · {npc:256881} Overlord Kilgar
	-- plural, as words: Twilight Enforcers = {npc:256800} Twilight Enforcer
	["{npc:260026} waits beside the road east of the pass.\nThis guide is written for levels 41-45: the route comes here at about 41, after {zone:1434}. The port's second wave and the Western Front's camps in the north are 43-45, with elite Twilight Enforcers (45) on patrol and {npc:256881} (46, elite) for groups only: below 41, do Stranglethorn first."] = "{npc:260026} geçidin doğusunda yol kenarında bekliyor.\nBu rehber 41-45. seviyeler için yazıldı: rota buraya {zone:1434}'den sonra, 41 civarında gelir. Limanın ikinci dalgası ve kuzeydeki Western Front kampları 43-45; devriye gezen elit Twilight Enforcers (45) ve yalnızca gruplar için {npc:256881} (46, elit) var: 41'in altındaysan önce Stranglethorn'u yap.",

	-- Step 4: Southern Watch
	-- {area:16744} Southern Watch
	["Follow the road east to {area:16744}, the Alliance outpost above the river. The gnolls you passed on the way in are Captain Dalton's job: you go back for them after the lumber camp."] = "Yolu izleyerek doğuya, nehrin üstündeki Alliance karakolu {area:16744}'a git. Girerken geçtiğin gnoll'lar Captain Dalton'un işi: kereste kampından sonra onlar için geri dönersin.",
	-- {quest:95148} Southern Watch Gnoll Report · {npc:257558} Demar Brant · {area:16724} Farholde Keep
	["{quest:95148}: for {npc:257558} in {area:16724}, keep it"] = "{quest:95148}: {area:16724}'teki {npc:257558} için, görevi elinde tut",

	-- Step 5: Snargl's Snout
	-- {npc:255906} Snargl · {area:16737} Bristle Hills
	["{npc:255906} is an elite gnoll (level 40) who roams the south-western camps of the {area:16737}: grouping up is advised."] = "{npc:255906}, {area:16737}'in güneybatı kamplarında dolaşan elit bir gnoll (40. seviye): grup kurman önerilir.",

	-- Step 6: Turner's Logging Camp
	-- {npc:256438} Halligan Turner
	["North up the road to the lumber camp. {npc:256438} runs it; his third job, the saplings, comes once his plant food is in."] = "Yolu izleyerek kuzeye, kereste kampına git. Kampı {npc:256438} yönetiyor; üçüncü işi olan fidanlar, bitki besini teslim edilince gelir.",

	-- Step 7: The Bristle Hills
	-- {area:16737} Bristle Hills
	["The {area:16737}"] = "{area:16737}",
	-- {area:16737} Bristle Hills · {npc:255906} Snargl
	["West into the {area:16737}: the Redridge gnolls camp on the slopes all the way from the hills west of the lumber camp to the pass you came in by. The stolen saw blades lie only in the western camps, near the pass.\nCareful: {npc:255906}, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him."] = "Batıya, {area:16737} bölgesine git: Redridge gnoll'ları, kereste kampının batısındaki tepelerden girdiğin geçide kadar yamaçlar boyunca kamp kurmuş. Çalınan testere bıçakları yalnızca geçidin yakınındaki batı kamplarında.\nDikkat: elit bir gnoll (40. seviye) olan {npc:255906} güneybatı kamplarında dolaşır: gnoll'ları ondan uzağa çek.",

	-- Step 9: Southern Watch
	-- {area:16744} Southern Watch
	["Back east along the road to {area:16744}."] = "Yol boyunca doğuya, {area:16744}'a geri dön.",

	-- Step 11: Holmsby farm
	["Holmsby farm"] = "Holmsby çiftliği",
	-- {area:16744} Southern Watch
	["Back past {area:16744} and south to the Holmsbys' farm by the river."] = "{area:16744}'ı geçerek geri dön ve güneye, nehir kenarındaki Holmsby'lerin çiftliğine git.",

	-- Step 12: Benjy Wheeler
	-- {area:16725} Wheeler's Grange · {npc:258317} Benjy Wheeler · {npc:256438} Halligan Turner
	["North-east across the fields to {area:16725}: {npc:258317} wants the Mudfin murlocs on the river thinned out, the same murlocs whose heads {npc:256438} needs, so one pass along the river does both."] = "Tarlaların üzerinden kuzeydoğuya, {area:16725}'e git: {npc:258317} nehirdeki Mudfin murloc'larının azaltılmasını istiyor; {npc:256438}'ın kafalarına ihtiyaç duyduğu murloc'lar da bunlar, yani nehir boyunca tek bir tur ikisini birden halleder.",

	-- Step 13: Meadowsbrook and the river
	-- {area:16735} Meadowsbrook
	["{area:16735} and the river"] = "{area:16735} ve nehir",
	-- {npc:258317} Benjy Wheeler · {npc:256438} Halligan Turner · {npc:258588} Jumbo Crawfish · {npc:258935} Curly · {npc:259049} Robbie Holmsby · {area:16735} Meadowsbrook · {npc:263380} Ghostmaw
	-- plural, as words: Mudfin Warriors = {npc:258574} Mudfin Warrior
	["Back south-west along the river: kill the Mudfin Warriors and Oracles on the banks for {npc:258317} (they drop {npc:256438}'s heads) and the {npc:258588} in the shallows for the shells. {npc:258935}, one of {npc:256438}'s lumberjacks, is stuck on the bank just north-west of the murlocs; {npc:259049}'s hat lies on the riverbank among them; the fresh manure is in the fields of {area:16735}, between the river and the farm. {npc:263380}, an elite (level 42), prowls the river: if he comes your way, back off and let him pass."] = "Nehir boyunca güneybatıya geri dön: {npc:258317} için kıyılardaki Mudfin Warriors ve Oracles'ı öldür ({npc:256438}'ın istediği kafaları düşürürler), kabuklar için de sığ sulardaki {npc:258588} yaratıklarını öldür. {npc:256438}'ın oduncularından {npc:258935}, murloc'ların hemen kuzeybatısında kıyıda mahsur kalmış; {npc:259049}'nin şapkası onların arasında, nehir kıyısında; taze gübre de nehirle çiftlik arasındaki {area:16735} tarlalarında. Elit {npc:263380} (42. seviye) nehirde dolaşır: sana doğru gelirse geri çekil ve geçmesine izin ver.",

	-- Step 14: Meadowsbrook: Jumbo Crawfish Shells
	-- {area:16735} Meadowsbrook
	-- plural, as words: Jumbo Crawfish Shells = {item:266157} Jumbo Crawfish Shell
	["{area:16735}: Jumbo Crawfish Shells"] = "",
	-- {npc:263380} Ghostmaw
	["Work the crawfish along the southern riverbanks along this loop. Careful: {npc:263380} (elite, 42) patrols the river here — watch the water and let him pass before pulling."] = "",

	-- Step 16: Watcher Fredericks
	-- {npc:259051} Watcher Fredericks · {area:16744} Southern Watch
	["{npc:259051} keeps the west end of {area:16744}."] = "{npc:259051}, {area:16744}'ın batı ucunda nöbet tutuyor.",

	-- Step 17: Gelinda Coppergleam
	-- {area:16744} Southern Watch · {npc:262399} Gelinda Coppergleam
	["South-west past {area:16744}: {npc:262399}, a prospector, has camped by the Cinderscale dragonkin's hollow."] = "{area:16744}'ı geçip güneybatıya git: bir maden arayıcısı olan {npc:262399}, Cinderscale dragonkin'lerinin çukurunun yanında kamp kurmuş.",

	-- Step 18: The Cinderscale hollow
	["The Cinderscale hollow"] = "Cinderscale çukuru",
	-- {item:271611} Cubic Draconia
	["The whelps nest all over the hollow; the warriors (level 41-42) guard its back, by the {item:271611}. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group."] = "Yavru ejderhalar çukurun her yerinde yuvalanır; savaşçılar (41-42. seviye) arka tarafı, {item:271611} yanını korur. Nadir bir elit drake olan Scaldaron da burada olabilir: grubun yoksa ona bulaşma.",

	-- Step 20: Turner's Logging Camp
	["North up the road to the lumber camp."] = "Yolu izleyerek kuzeye, kereste kampına git.",

	-- Step 21: Saplings
	["Saplings"] = "Fidanlar",
	-- {npc:256438} Halligan Turner · {item:266161} Tree Sprouting Kit
	["Use {npc:256438}'s {item:266161} on bare ground around the camp: five saplings."] = "{npc:256438}'ın verdiği {item:266161}'i kampın çevresindeki çıplak toprakta kullan: beş fidan.",

	-- Step 22: Hurley
	-- {npc:258963} Hurley · {npc:258935} Curly · {quest:94861} Helping Hands · {npc:263380} Ghostmaw
	["{npc:258963} stands at the camp's south end. He sets off for {npc:258935}, south-east of the camp, as soon as you take {quest:94861}: go with him and keep the attackers off, and wait if {npc:263380} is in sight. If it fails, {npc:258963} offers the quest again."] = "{npc:258963} kampın güney ucunda durur. {quest:94861} görevini alır almaz kampın güneydoğusundaki {npc:258935}'ye doğru yola çıkar: onunla git, saldıranları ondan uzak tut ve {npc:263380} görünürdeyse bekle. Başarısız olursa {npc:258963} görevi yeniden verir.",
	-- {npc:258963} Hurley · {npc:258935} Curly
	["go with {npc:258963} to save {npc:258935}"] = "{npc:258935}'yi kurtarmak için {npc:258963} ile git",

	-- Step 24: Wheeler's Grange
	-- {area:16724} Farholde Keep · {npc:258317} Benjy Wheeler · {area:16725} Wheeler's Grange
	["East along the road towards {area:16724}: hand {npc:258317} his murlocs as you pass {area:16725}."] = "Yol boyunca doğuya, {area:16724}'e doğru git: {area:16725}'den geçerken murloc görevini {npc:258317}'a teslim et.",

	-- Step 25: Farholde Keep
	-- {area:16724} Farholde Keep · {npc:257087} Gretchen Mayberry · {npc:260070} Bertrand Ironbrow · {npc:260080} Ember Bladewhisper · {npc:263613} Brother Lowley · {npc:257558} Demar Brant · {npc:257591} Ashe Amberhall
	["On east along the road to {area:16724}. {npc:257087}, the gryphon master, stands at its western gate; {npc:260070} and {npc:260080} are on the way in, {npc:263613} tends the wounded by the barracks, {npc:257558} and {npc:257591} wait in the keep at the east end, and the inn is in the south of the walls."] = "Yol boyunca doğuya, {area:16724}'e devam et. Grifon ustası {npc:257087} batı kapısında durur; {npc:260070} ve {npc:260080} içeri girerken yolunun üzerinde, {npc:263613} kışlanın yanında yaralılarla ilgilenir, {npc:257558} ve {npc:257591} doğu ucundaki kalede bekler, han da surların içinde, güney tarafta.",
	-- {npc:257087} Gretchen Mayberry
	["{npc:257087}, at the western gate"] = "{npc:257087}, batı kapısında",
	-- {npc:257558} Demar Brant
	["{npc:257558}, in the keep"] = "{npc:257558}, kalede",
	-- {npc:257558} Demar Brant · {quest:95315} The Riverglades Report · {zone:1417} Arathi Highlands
	["{npc:257558}: {quest:95315}, from {zone:1417}"] = "",
	-- {npc:257558} Demar Brant · {quest:94929} Deliver the Second Shipment · {zone:1435} Swamp of Sorrows
	["{npc:257558}: {quest:94929}, from {zone:1435}"] = "",
	-- {quest:94877} Saving Sunnyglade
	["{quest:94877}: for later in this guide"] = "{quest:94877}: bu rehberin ilerisi için",
	-- {npc:257591} Ashe Amberhall · {quest:94881} Curious Trinkets
	["{npc:257591}: {quest:94881}, for later in this guide"] = "{npc:257591}: {quest:94881}, bu rehberin ilerisi için",
	-- {quest:94879} Scraps of Knowledge
	["{quest:94879}, for later in this guide"] = "{quest:94879}, bu rehberin ilerisi için",
	-- {npc:259863} Cassandra Wheeler · {quest:95330} Love Thy Neighbor · {area:16736} Turner's Logging Camp
	["{npc:259863}, by the inn: {quest:95330}, for {area:16736} later in this guide"] = "{npc:259863}, hanın yanında: {quest:95330}, bu rehberin ilerisinde {area:16736} için",
	-- {npc:257595} Barracks Master Harlan
	["{npc:257595}, at the inn"] = "{npc:257595}, handa",

	-- Step 26: The cathedral
	["The cathedral"] = "Katedral",
	-- {npc:262031} Sister Rowland · {area:16724} Farholde Keep · {npc:272437} Marla Bell · {npc:271742} Abbot Schuncke
	["{npc:262031} keeps the old cathedral at the south-west corner of {area:16724}. The bats roost in its upper floor; {npc:272437} sells the holy candles beside it; the graves are in the chapel graveyard.\n{npc:271742}, an elite of level 53, stands in the cathedral: he leaves you be, so never attack him, and pull the bats away from him."] = "{npc:262031}, {area:16724}'in güneybatı köşesindeki eski katedrale bakıyor. Yarasalar üst katında tüner; kutsal mumları yanındaki {npc:272437} satar; mezarlar şapelin mezarlığında.\n53. seviye bir elit olan {npc:271742} katedralde durur: sana dokunmaz, bu yüzden ona asla saldırma ve yarasaları ondan uzağa çek.",
	-- {item:17028} Holy Candle · {npc:272437} Marla Bell
	["{item:17028}, from {npc:272437}"] = "{item:17028}, {npc:272437}'den",
	-- {item:269997} Bundle of Candles
	["{item:269997}, on the graves"] = "{item:269997}, mezarların üzerinde",

	-- Step 27: Wheeler's Grange
	-- {area:16725} Wheeler's Grange · {npc:258317} Benjy Wheeler
	["West to {area:16725}: {npc:258317} stands by the farmhouse."] = "Batıya, {area:16725}'e git: {npc:258317} çiftlik evinin yanında durur.",

	-- Step 28: The stables
	["The stables"] = "Ahırlar",
	["Search around the stables south of the farmhouse for the horses' tracks; the bundles of hay lie around the farm."] = "Atların izleri için çiftlik evinin güneyindeki ahırların çevresini ara; saman balyaları çiftliğin çevresinde.",

	-- Step 30: The coyote den
	["The coyote den"] = "Çakal ini",
	-- {npc:258522} Sootfur
	-- plural, as words: Plains Coyotes = {npc:259267} Plains Coyote
	["The coyotes den in the hills south of the farm: {npc:258522}, the big dark one, sits at the back of it; the Plains Coyotes around it drop the pelts."] = "Çakalların ini çiftliğin güneyindeki tepelerde: büyük, koyu renkli olan {npc:258522} inin dibinde durur; çevresindeki Plains Coyotes postları düşürür.",

	-- Step 31: The lost horse
	["The lost horse"] = "Kayıp at",
	-- {npc:259254} Lost Horse
	["One of Benjy's horses ran north up the river, past the farm. Give it the feed, then lead it home. There is only one {npc:259254}: if it isn't here, another player may be leading it home or it is respawning, so wait a few minutes for it to come back."] = "Benjy'nin atlarından biri nehir boyunca kuzeye, çiftliğin ötesine kaçtı. Ona yemi ver, sonra onu eve götür. Yalnızca bir tane {npc:259254} var: burada değilse başka bir oyuncu onu eve götürüyor olabilir ya da yeniden doğuyordur, geri gelmesi için birkaç dakika bekle.",
	-- {area:16725} Wheeler's Grange
	["walk it back to {area:16725}"] = "onu yürüterek {area:16725}'e geri götür",

	-- Step 33: Foreman's Crate
	-- {area:16729} Terral's Watch
	["North up the track towards {area:16729}: the foreman's crate lies by the road."] = "Patikayı izleyerek kuzeye, {area:16729}'a doğru git: ustabaşının sandığı yol kenarında.",

	-- Step 34: Terral's Watch
	-- {npc:259352} Watcher Cornelius · {area:16729} Terral's Watch
	["{npc:259352} holds {area:16729}, the tower on the plains north-east of the crate."] = "{npc:259352}, sandığın kuzeydoğusunda, ovadaki kule {area:16729}'ı tutuyor.",

	-- Step 35: The plains
	["The plains"] = "Ova",
	-- {quest:95983} A Feast for Buzzards · {npc:263380} Ghostmaw
	-- plural, as words: Rog'mar Poachers = {npc:259052} Rog'mar Poacher
	["The Rog'mar Poachers hunt the plains north of the tower; the Wildplains lions roam among them. A picked carcass lies in the grass east of the tower: its skull starts {quest:95983}.\nCareful: {npc:263380}, an elite (level 42), hunts along the river west of the plains: keep an eye on the riverbank."] = "Rog'mar Poachers kulenin kuzeyindeki ovada avlanır; aralarında Wildplains aslanları dolaşır. Kulenin doğusunda, otların arasında didiklenmiş bir leş yatıyor: kafatası {quest:95983} görevini başlatır.\nDikkat: elit {npc:263380} (42. seviye) ovanın batısındaki nehir boyunca avlanır: nehir kıyısına göz kulak ol.",

	-- Step 36: Terral's Watch
	-- {quest:94928} A Few Furs for Friz · {area:16727} Powderfuse Port
	["{quest:94928}: for {area:16727}, keep it"] = "{quest:94928}: {area:16727} için, görevi elinde tut",
	-- {quest:95984} Song of the Strider · {npc:263367} Sleebo Fizzlespout
	["{quest:95984}: for later, where the tallstriders graze by {npc:263367}'s workshop; keep it"] = "{quest:95984}: sonrası için, tallstrider'ların {npc:263367}'un atölyesinin yanında otladığı yerde; görevi elinde tut",
	-- {quest:95064} Preventative Measures · {area:16743} Rog'mar
	["{quest:95064}: for later, at the Horde's training grounds north of {area:16743}"] = "{quest:95064}: sonrası için, {area:16743}'ın kuzeyindeki Horde eğitim alanında",
	-- {quest:96125} In Need of Relief · {npc:259057} Dunston Willis · {area:16726} Bolder'ok
	["{quest:96125}: for {npc:259057} in {area:16726}, keep it"] = "{quest:96125}: {area:16726}'taki {npc:259057} için, görevi elinde tut",
	-- {quest:95426} Rog'mar Supplies
	["{quest:95426}: for later, the same training grounds"] = "{quest:95426}: sonrası için, aynı eğitim alanında",

	-- Step 37: Farholde Keep
	-- {area:16724} Farholde Keep
	["South back to {area:16724}."] = "Güneye, {area:16724}'e geri dön.",
	-- {quest:96009} High Stakes · {area:16736} Turner's Logging Camp
	["{quest:96009}: for {area:16736} later in this guide"] = "{quest:96009}: bu rehberin ilerisinde {area:16736} için",

	-- Step 38: WANTED: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16725} Wheeler's Grange · {area:16729} Terral's Watch · {npc:259859} Wheatley
	["{npc:263380} is an elite (level 42) who hunts along the river between {area:16725} and {area:16729}, on your way north later in this guide: grouping up is advised. The poster hangs by the keep; {npc:259859}, who takes the fang, stands south of the inn."] = "{npc:263380}, {area:16725} ile {area:16729} arasındaki nehir boyunca avlanan elit bir yaratık (42. seviye); bu rehberin ilerisinde kuzeye giderken yolunun üzerinde: grup kurman önerilir. İlan kalenin yanında asılı; dişi teslim alan {npc:259859} hanın güneyinde durur.",
	-- {object:645166} WANTED!
	["the {object:645166} poster"] = "{object:645166} ilanı",

	-- Step 39: WANTED: Blademaster Kaijo
	-- {npc:263071} Blademaster Kaijo · {area:16743} Rog'mar
	["{npc:263071} is an elite (level 42) at the Horde's training grounds north of {area:16743}, where this guide goes later: grouping up is advised."] = "{npc:263071}, {area:16743}'ın kuzeyindeki Horde eğitim alanında bulunan elit bir yaratık (42. seviye); bu rehber oraya daha sonra gider: grup kurman önerilir.",
	["the Wanted poster"] = "Wanted ilanı",

	-- Step 40: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16725} Wheeler's Grange · {area:16729} Terral's Watch
	["{npc:263380}, the elite, hunts along the river between {area:16725} and {area:16729}, on your way north."] = "Elit {npc:263380}, kuzeye giderken yolunun üzerinde, {area:16725} ile {area:16729} arasındaki nehir boyunca avlanır.",

	-- Step 41: Sunnyglade
	-- {area:16724} Farholde Keep · {area:16729} Terral's Watch · {area:16723} Sunnyglade · {area:16743} Rog'mar · {npc:259158} Fuzzle · {npc:256831} Apprentice Claire · {npc:258697} Farmer Elbrim
	["North from {area:16724}, past {area:16729} and across the river, to {area:16723}, the farm town the Twilight cult holds; keep clear of {area:16743}, the Horde's fort east of the town. {npc:259158} the kobold waits in a cage at the arrow, {npc:256831} below ground in a cave at the town's eastern edge (the entrance is at 50.0,46.0), and {npc:258697} waits at his farm on the north-eastern edge."] = "{area:16724}'ten kuzeye, {area:16729}'ı geçip nehrin karşısına, Twilight tarikatının elinde tuttuğu çiftlik kasabası {area:16723}'e git; kasabanın doğusundaki Horde kalesi {area:16743}'dan uzak dur. Kobold {npc:259158} okun olduğu yerde bir kafeste, {npc:256831} kasabanın doğu ucundaki bir mağarada, yer altında (giriş 50.0,46.0'da), {npc:258697} ise kuzeydoğu ucundaki çiftliğinde bekliyor.",
	-- {npc:259158} Fuzzle · {quest:94961} Biting the Hand
	["{npc:259158}: {quest:94961}, in his cage"] = "{npc:259158}: {quest:94961}, kafesinde",
	["the way in: she is below the town"] = "giriş: Claire kasabanın altında",
	["Claire's cave"] = "Claire'in mağarası",

	-- Step 42: The Twilight cult
	["The Twilight cult"] = "Twilight tarikatı",
	-- {area:16723} Sunnyglade · {npc:263613} Brother Lowley · {area:16724} Farholde Keep · {item:4338} Mageweave Cloth · {npc:256899} Chogg'Zac · {npc:263380} Ghostmaw
	["The cultists fill the streets and fields of {area:16723}, and any of them can drop the charms, pages and finger bones.\n{npc:263613} in {area:16724} asks for twenty {item:4338} later, and the cultists drop it.\nDanger: {npc:256899}, an elite level 41 ogre, walks the western streets of {area:16723} around 44-47,47-52. More players died here than anywhere else in the zone.\n{npc:263380}, a level 42 elite from the river, can wander up from the south-western fields."] = "Tarikatçılar {area:16723}'in sokaklarını ve tarlalarını doldurur; tılsımları, sayfaları ve parmak kemiklerini herhangi biri düşürebilir.\n{area:16724} içindeki {npc:263613} daha sonra yirmi {item:4338} ister; bunu da tarikatçılar düşürür.\nTehlike: 41. seviye elit bir ogre olan {npc:256899}, {area:16723}'in batı sokaklarında, yaklaşık 44-47,47-52 civarında dolaşır. Bu bölgede en çok oyuncu burada öldü.\nNehirden gelen 42. seviye elit {npc:263380}, güneybatıdaki tarlalardan yukarı çıkabilir.",
	-- {item:269990} Crystal Catalyst
	["fill the {item:269990} at the ritual circles"] = "{item:269990} eşyasını ritüel çemberlerinde doldur",
	-- {item:266148} Farmers' Mementos
	-- plural, as words: Twilight Raiders = {npc:256952} Twilight Raider
	["{item:266148}, from the Twilight Raiders: one for each grave"] = "{item:266148}, Twilight Raiders'dan: her mezar için bir tane",
	-- {quest:94885} Field Marshal's Log · {area:16723} Sunnyglade
	["{quest:94885}, from the {area:16723} cultists"] = "",
	-- {quest:94885} Field Marshal's Log · {npc:257558} Demar Brant · {area:16724} Farholde Keep
	["{quest:94885}: for {npc:257558} in {area:16724}"] = "",

	-- Step 43: Loose Soil
	["The loose soil is north-east, west of Elbrim's farm, and each grave takes one memento."] = "Gevşek toprak kuzeydoğuda, Elbrim'in çiftliğinin batısındadır; her mezara bir hatıra konur.",
	-- {object:621813} Loose Soil · {item:266148} Farmers' Mementos
	-- plural, as words: Twilight Raiders = {npc:256952} Twilight Raider
	["{object:621813}, west of Elbrim's farm: each grave takes one of the {item:266148} the Twilight Raiders drop"] = "{object:621813}, Elbrim'in çiftliğinin batısında: her mezara Twilight Raiders'ın düşürdüğü {item:266148} eşyalarından biri gider",

	-- Step 44: Apprentice Claire
	-- {area:16723} Sunnyglade
	["Claire is in the cave under the eastern edge of {area:16723}: its entrance is at 50.0,46.0."] = "Claire, {area:16723}'in doğu ucunun altındaki mağarada: girişi 50.0,46.0'da.",

	-- Step 45: Cut Off the Heads
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade · {npc:257591} Ashe Amberhall · {area:16724} Farholde Keep
	["{npc:256899}, the two-headed ogre, is an elite (level 41) at the western edge of {area:16723}: grouping up is advised. Claire then has the filled catalyst for {npc:257591} in {area:16724}."] = "İki başlı ogre {npc:256899}, {area:16723}'in batı ucunda elit bir yaratık (41. seviye): grup kurman önerilir. Ardından Claire'de {area:16724}'teki {npc:257591} için doldurulmuş katalizör var.",
	-- {quest:94884} An Unsettling Discovery · {npc:257591} Ashe Amberhall · {area:16724} Farholde Keep
	["{quest:94884}: for {npc:257591} in {area:16724}"] = "{quest:94884}: {area:16724}'teki {npc:257591} için",

	-- Step 46: Fuzzle
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["{npc:259158} wants out of {area:16723}: lead him west to his treasure at the edge of town and keep the cultists off him."] = "{npc:259158} {area:16723}'den çıkmak istiyor: onu batıya, kasabanın kenarındaki hazinesine götür ve tarikatçıları ondan uzak tut.",
	-- {npc:259158} Fuzzle
	["{npc:259158} in his cage"] = "{npc:259158}, kafesinde",
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["lead {npc:259158} out of {area:16723} to his treasure, west of the town"] = "{npc:259158}'ı {area:16723}'den çıkarıp kasabanın batısındaki hazinesine götür",

	-- Step 47: Farmer Elbrim
	["Back east through the town to Elbrim's farm: the doll and the locket are in the burnt farmhouse beside it."] = "Kasabanın içinden doğuya, Elbrim'in çiftliğine geri dön: oyuncak bebek ve madalyon yanındaki yanık çiftlik evinde.",

	-- Step 48: The Rog'mar training grounds
	-- {area:16743} Rog'mar
	["The {area:16743} training grounds"] = "{area:16743} eğitim alanı",
	-- {area:16743} Rog'mar · {npc:263071} Blademaster Kaijo · {npc:263615} Krek the Noxious
	-- plural, as words: Rog'mar Grunts = {npc:255996} Rog'mar Grunt
	["North-east of Elbrim's farm, the Horde drills its trainees in the fields north of {area:16743}. Stay north of the fort: its guards are far above your level. The supply crates lie around the drill grounds. Three elites work this ground: {npc:263071} (42) walks among the trainees, {npc:263615} (42) lurks at the north end, and Komuk (45), a Horde elite, patrols the hills to the east; give each of them room.\nCareful: Rog'mar Grunts (55) guard the fort's north wall, around 59,39 to 61,41. Leave the crates and trainees by the wall and take the ones further north, around 57-61,34-37."] = "Elbrim'in çiftliğinin kuzeydoğusunda, Horde {area:16743}'ın kuzeyindeki tarlalarda acemilerini eğitir. Kalenin kuzeyinde kal: muhafızları senin seviyenin çok üstünde. Erzak sandıkları talim alanının çevresinde. Bu alanda üç elit var: {npc:263071} (42) acemilerin arasında dolaşır, {npc:263615} (42) kuzey uçta pusuda bekler, bir Horde eliti olan Komuk (45) da doğudaki tepelerde devriye gezer; hepsinden uzak dur.\nDikkat: Rog'mar Grunts (55) kalenin kuzey duvarını, yaklaşık 59,39 ile 61,41 arasını korur. Duvarın yanındaki sandıkları ve acemileri bırak, daha kuzeydekileri, yaklaşık 57-61,34-37 civarındakileri al.",

	-- Step 49: Blademaster Kaijo
	-- {npc:263071} Blademaster Kaijo
	["{npc:263071}, the elite, walks the training grounds."] = "Elit {npc:263071} eğitim alanında dolaşır.",

	-- Step 50: Sleebo Fizzlespout's workshop
	-- {npc:263367} Sleebo Fizzlespout
	["{npc:263367}'s workshop"] = "{npc:263367}'un atölyesi",
	-- {area:16743} Rog'mar · {npc:263367} Sleebo Fizzlespout · {area:16726} Bolder'ok
	["South-east, round {area:16743}'s east side, to {npc:263367}'s workshop on the hill. Komuk and the {area:16726} ogres walk the road east of the fort: let them pass before you cross it."] = "Güneydoğuya, {area:16743}'ın doğu tarafından dolaşarak tepedeki {npc:263367}'un atölyesine git. Komuk ve {area:16726} ogre'ları kalenin doğusundaki yolda dolaşır: yolu geçmeden önce geçip gitmelerini bekle.",

	-- Step 51: The tallstriders and the marsh
	["The tallstriders and the marsh"] = "Tallstrider'lar ve bataklık",
	-- plural, as words: Roving Tallstriders = {npc:263348} Roving Tallstrider
	["The Roving Tallstriders graze the meadows south-west of the workshop; further south-west the marsh bubbles with gas: fill the vials at the vents."] = "Roving Tallstriders atölyenin güneybatısındaki çayırlarda otlar; daha güneybatıda bataklık gazla fokurdar: şişeleri gaz deliklerinde doldur.",

	-- Step 52: Terral's Watch
	-- {npc:259352} Watcher Cornelius
	["{npc:259352}'s tower stands just south-west of the marsh."] = "{npc:259352}'un kulesi bataklığın hemen güneybatısında.",
	-- {quest:95066} The Rog'mar Situation · {npc:257558} Demar Brant · {area:16724} Farholde Keep
	["{quest:95066}: for {npc:257558} in {area:16724}, keep it"] = "{quest:95066}: {area:16724}'teki {npc:257558} için, görevi elinde tut",

	-- Step 53: Farholde Keep
	-- {area:16724} Farholde Keep · {npc:257591} Ashe Amberhall · {npc:257558} Demar Brant · {area:16723} Sunnyglade · {npc:263089} Tessa Dawnbright · {npc:263613} Brother Lowley
	["South across the plains to {area:16724}: {npc:257591} and {npc:257558} stand together in the keep at the east end, {npc:257591} first, her news is what Brant's next orders wait on. With {area:16723} saved, {npc:263089} by the orchard and {npc:263613} by the barracks have work for you too."] = "Ovayı geçerek güneye, {area:16724}'e git: {npc:257591} ve {npc:257558} doğu ucundaki kalede birlikte durur; önce {npc:257591}, çünkü Brant'in sonraki emirleri onun haberini bekliyor. {area:16723} kurtarıldığına göre meyve bahçesinin yanındaki {npc:263089} ve kışlanın yanındaki {npc:263613} de sana iş verir.",
	-- {quest:94907} A Small Favor
	["{quest:94907}: for later in this guide"] = "{quest:94907}: bu rehberin ilerisi için",
	-- {quest:95329} Out in the Field · {npc:259352} Watcher Cornelius · {area:16729} Terral's Watch
	["{quest:95329}: for {npc:259352} at {area:16729}, keep it"] = "{quest:95329}: {area:16729}'taki {npc:259352} için, görevi elinde tut",
	-- {quest:94887} Saving Marshal Ryan
	["{quest:94887}: for the Western Front later in this guide"] = "",
	-- {quest:94886} The Western Front
	["{quest:94886}: for later in this guide"] = "{quest:94886}: bu rehberin ilerisi için",
	-- {npc:263613} Brother Lowley · {item:4338} Mageweave Cloth · {area:16723} Sunnyglade
	["{npc:263613}: twenty {item:4338}, from {area:16723}'s cultists and the pirates; hand it in when you are back"] = "{npc:263613}: yirmi {item:4338}, {area:16723} tarikatçılarından ve korsanlardan; döndüğünde teslim et",

	-- Step 54: Tessa Dawnbright
	-- {npc:263089} Tessa Dawnbright
	["{npc:263089} stands west of the inn, by the orchard: the apples hang on the trees around it."] = "{npc:263089} hanın batısında, meyve bahçesinin yanında durur: elmalar çevresindeki ağaçlarda asılı.",

	-- Step 55: Coyote pelts
	["Coyote pelts"] = "Çakal postları",
	-- {area:16725} Wheeler's Grange
	-- plural, as words: Plains Coyotes = {npc:259267} Plains Coyote
	["The Plains Coyotes roam west and south-west of the keep, towards {area:16725}."] = "Plains Coyotes kalenin batısında ve güneybatısında, {area:16725}'e doğru dolaşır.",

	-- Step 56: Tessa Dawnbright
	-- {quest:95961} Stepped Out · {npc:263120} Gray Dawnbright · {area:16727} Powderfuse Port
	["{quest:95961}: for {npc:263120} in {area:16727}, keep it"] = "{quest:95961}: {area:16727}'taki {npc:263120} için, görevi elinde tut",

	-- Step 57: King of the Wild Plains
	-- {npc:263315} Ombassa · {area:16729} Terral's Watch
	["{npc:263315}, an elite lion (level 41), prowls the plains north of {area:16729}, on your way back north: grouping up is advised."] = "Elit bir aslan (41. seviye) olan {npc:263315}, {area:16729}'ın kuzeyindeki ovada, kuzeye dönüş yolunda dolaşır: grup kurman önerilir.",

	-- Step 59: Sleebo Fizzlespout
	-- {npc:263367} Sleebo Fizzlespout
	["North-east to {npc:263367}'s workshop. {npc:263367}'s stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten."] = "Kuzeydoğuya, {npc:263367}'un atölyesine git. {npc:263367}'un dayanıklılık testi, atölyenin yanındaki G45-B4G'siyle bir dövüş: onu yenince görevi teslim et.",
	["the stress test: beat G45-B4G beside the workshop"] = "dayanıklılık testi: atölyenin yanındaki G45-B4G'yi yen",

	-- Step 60: Powderfuse Port
	-- {area:16727} Powderfuse Port · {npc:255897} Friz Frazzlespark · {npc:263120} Gray Dawnbright · {npc:255894} Innkeeper Zizplink · {npc:259962} Fimbo Greasemitz · {npc:260487} Gritta Chumwater · {npc:260565} Kor'gar · {npc:260560} Krikshank
	["East down the road to {area:16727}, the goblins' harbour. {npc:255897} keeps a stall at the west end of the docks. {npc:263120}, {npc:255894} and {npc:259962} are at the inn. Zizplink's drink needs three things the port's traders sell: the chum from {npc:260487}, the degreaser and the old poison from {npc:260565} and {npc:260560}, by {npc:255897}'s stall."] = "Yol boyunca doğuya, goblinlerin limanı {area:16727}'a in. {npc:255897} rıhtımın batı ucunda bir tezgâh işletir. {npc:263120}, {npc:255894} ve {npc:259962} handa. Zizplink'in içkisi için limandaki tüccarların sattığı üç şey gerekir: balık yemini {npc:260487} satar, yağ çözücüyü ve eski zehri de {npc:255897}'ın tezgâhının yanındaki {npc:260565} ile {npc:260560} satar.",
	-- {npc:255897} Friz Frazzlespark · {quest:94841} Lost Shipping Crate · {area:608} Nijel's Point
	["{npc:255897}: {quest:94841}, from {area:608}"] = "",
	-- {quest:95059} Frazzlespark's Crate · {npc:257558} Demar Brant · {area:16724} Farholde Keep
	["{quest:95059}: for {npc:257558} in {area:16724}, keep it"] = "{quest:95059}: {area:16724}'teki {npc:257558} için, görevi elinde tut",
	-- {item:271657} Fresh Chum · {npc:260487} Gritta Chumwater
	["{item:271657}, from {npc:260487}"] = "{item:271657}, {npc:260487}'dan",
	-- {item:271653} Goblin Degreaser · {npc:260565} Kor'gar
	["{item:271653}, from {npc:260565}"] = "{item:271653}, {npc:260565}'dan",
	-- {item:271654} Expired Poison · {npc:260560} Krikshank
	["{item:271654}, from {npc:260560}"] = "{item:271654}, {npc:260560}'tan",
	-- {object:628948} WANTED! · {npc:260235} Trapclaw
	["The {object:628948} poster by the inn: {npc:260235}"] = "Hanın yanındaki {object:628948} ilanı: {npc:260235}",

	-- Step 61: WANTED: Old Rot-Chum
	-- {npc:257001} Old Rot-Chum
	["{npc:257001} is an elite (level 42) on the south shore: grouping up is advised."] = "{npc:257001}, güney kıyısında elit bir yaratık (42. seviye): grup kurman önerilir.",
	-- {object:628948} WANTED!
	["The {object:628948} poster by the inn"] = "Hanın yanındaki {object:628948} ilanı",

	-- Step 62: The north pier
	["The north pier"] = "Kuzey iskele",
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Find {npc:259961} on the north pier."] = "Kuzey iskelede {npc:259961}'i bul.",

	-- Step 63: The murlocs, south-west
	["The murlocs, south-west"] = "Murloc'lar, güneybatıda",
	-- {npc:257001} Old Rot-Chum · {quest:95260} Terrors From the Deep · {npc:260231} Argo Brinewhistle
	["South-west along the shore from the port: the saltwater murlocs camp along this northern stretch of the beach — stay along this loop clear of {npc:257001} (42, elite) patrolling south-east around 77,73. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "",

	-- Step 64: The sand crawlers, south-west
	["The sand crawlers, south-west"] = "",
	-- {npc:259962} Fimbo Greasemitz · {npc:257001} Old Rot-Chum · {item:271650} Crawler Spittle
	-- plural, as words: Shore Crawlers = {npc:256807} Shore Crawler
	["Work the sand crawlers along this stretch of the south-west beach for {npc:259962}'s meat before heading back to port — watch for {npc:257001} to the south and save {item:271650} for the Shore Crawlers east of the docks."] = "",

	-- Step 66: Back through the port
	["Back through the port"] = "Limandan geri geç",
	-- {npc:259962} Fimbo Greasemitz · {npc:260235} Trapclaw
	-- plural, as words: Shore Crawlers = {npc:256807} Shore Crawler
	["Back north along the shore: hand in the murlocs, the hide, and {npc:259962}'s Taste of the Sea on the docks on your way east to the Shore Crawlers and {npc:260235}."] = "",
	-- {quest:95261} It Takes Guts
	["{quest:95261}: the beasts' entrails come as you go; the mushrooms are for later"] = "{quest:95261}: hayvan bağırsakları yol boyunca gelir; mantarlar sonrası için",

	-- Step 67: Beast Entrails as you go
	-- {item:268632} Beast Entrails
	["{item:268632} as you go"] = "{item:268632}, yol boyunca",
	-- {zone:2548} Riverglades · {item:268632} Beast Entrails · {npc:260231} Argo Brinewhistle · {npc:257001} Old Rot-Chum · {npc:263380} Ghostmaw
	-- plural, as words: Shore Crawlers = {npc:256807} Shore Crawler · Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the Shore Crawlers east of the docks and the Young Paletusks and Plains Prowlers on the ridge west of the pirates (72.4,39.9 to 73.0,41.0).\nCareful: {npc:257001} (elite, 42), Komuk (a Horde elite, 45) and {npc:263380} (elite, 42) range over the zone's wilds: take your beasts away from them."] = "",

	-- Step 68: Shore Crawlers: Crawler Spittle
	-- {item:271650} Crawler Spittle
	-- plural, as words: Shore Crawlers = {npc:256807} Shore Crawler
	["Shore Crawlers: {item:271650}"] = "",
	-- {item:271650} Crawler Spittle · {npc:255894} Innkeeper Zizplink · {npc:260231} Argo Brinewhistle · {npc:259758} Gul'gash
	-- plural, as words: Shore Crawlers = {npc:256807} Shore Crawler
	["East of the docks along the outer shore rocks: only the Shore Crawlers here drop {item:271650} for {npc:255894} (and their entrails count for {npc:260231}). Careful: {npc:259758} (49, rare elite) roams further north along the coast."] = "",

	-- Step 69: Trapclaw
	-- {npc:260235} Trapclaw · {npc:259758} Gul'gash
	["East of the docks among the outer shore rocks: {npc:260235}, a big crab, scuttles along this stretch away from the town guards. {npc:259758}, a rare elite of level 49, roams the coast north to the pirates' camp: if you see him, keep well away."] = "",

	-- Step 70: The Eastsea pirates
	["The Eastsea pirates"] = "Eastsea korsanları",
	-- {npc:259758} Gul'gash
	["North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. {npc:259758} walks the camp too: keep an eye out for him."] = "Kıyı boyunca kuzeydoğuya, uçurumlardaki korsan kampına git. Buccaneer'lar ve musketeer'lar kaçak malları taşır. {npc:259758} da kampta dolaşır: ona göz kulak ol.",

	-- Step 71: Powderfuse Port
	["Back to the port, from the north pier west through the docks."] = "Kuzey iskeleden rıhtımın içinden batıya, limana geri dön.",
	-- {quest:95122} Unchecked Expansion
	["{quest:95122}: for later in this guide"] = "{quest:95122}: bu rehberin ilerisi için",
	-- {quest:95123} A Blast Ye Scurvy Dogs!
	["{quest:95123}: for later in this guide"] = "{quest:95123}: bu rehberin ilerisi için",
	-- {quest:95975} Her World
	["{quest:95975}: for later, the wildflowers west of the port"] = "{quest:95975}: sonrası için, limanın batısındaki kır çiçekleri",
	-- {quest:95293} Smuggler's Special · {npc:260390} Captain Bentcoin
	["{quest:95293}: for {npc:260390} at the pirates' camp"] = "{quest:95293}: korsan kampındaki {npc:260390} için",

	-- Step 73: Rotflesh Mushrooms
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom
	["Rotflesh Mushrooms"] = "Rotflesh Mushrooms",
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom · Mature Paletusks = {npc:255851} Mature Paletusk
	-- was: ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Kuzeydeki gemiden batıya, sırta tırman: Rotflesh Mushrooms, Twilight ogre'larının kampına yakın, kayaların arasında yetişir. Sırttaki Mature Paletusks da bağırsak verir."
	["North-west up the ridge from the port: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "",

	-- Step 74: Bolder'ok
	-- {area:16726} Bolder'ok · {npc:259057} Dunston Willis
	["North-west to {area:16726}, the ogres' town. Its ogres side with the Horde and attack you on sight, and Clugfist on his hill in the middle is an elite (level 50): keep to the town's north-eastern edge, where {npc:259057} hides."] = "Kuzeybatıya, ogre'ların kasabası {area:16726}'a git. Ogre'ları Horde'un tarafını tutar ve seni görür görmez saldırır; ortadaki tepesinde duran Clugfist de elit (50. seviye): {npc:259057}'in saklandığı kasabanın kuzeydoğu kenarından ayrılma.",

	-- Step 75: Gronok's Key
	-- {npc:263749} Gronok the Butcher · {npc:259057} Dunston Willis · {item:275043} Bloodmaster's Ring
	["{npc:263749} (level 44) carries the key: he paces the lanes south of {npc:259057}'s hut.\nThe {item:275043} lies just west of the lanes: its fighters (elites, 41-45) only fight in a bout, so leave them be."] = "Anahtarı {npc:263749} (44. seviye) taşır: {npc:259057}'in kulübesinin güneyindeki sokaklarda volta atar.\n{item:275043} sokakların hemen batısında: dövüşçüleri (elit, 41-45) yalnızca bir maçta dövüşür, bu yüzden onlara bulaşma.",

	-- Step 76: Dunston Willis
	-- {npc:259057} Dunston Willis · {area:16726} Bolder'ok
	["Free him, then get him out: {npc:259057} fights his way out of {area:16726}, and you keep the ogres off him. If he falls, take the quest from him again."] = "Onu serbest bırak, sonra dışarı çıkar: {npc:259057} {area:16726}'tan dövüşerek çıkar, sen de ogre'ları ondan uzak tutarsın. Ölürse görevi ondan yeniden al.",
	-- {npc:259057} Dunston Willis · {area:16726} Bolder'ok
	["help {npc:259057} break out of {area:16726}"] = "{npc:259057}'in {area:16726}'tan kaçmasına yardım et",

	-- Step 77: Finish the Beast Entrails
	-- {item:268632} Beast Entrails
	["Finish the {item:268632}"] = "{item:268632} toplamayı bitir",
	-- {item:268632} Beast Entrails · {npc:259758} Gul'gash
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["South-east back over the mushroom ridge towards the port: work the Young Paletusks and Plains Prowlers along this loop (72.4,39.9 to 73.0,41.0) to finish {item:268632} away from Komuk, the port bruisers, and {npc:259758}."] = "",

	-- Step 78: Powderfuse Port
	["Down to the port."] = "Limana in.",
	-- {quest:95267} The Monster Surfaces · {npc:257001} Old Rot-Chum
	["{quest:95267}: a level 42 threshadon in the shallows south-west of the port; keep clear of {npc:257001}, the elite"] = "",

	-- Step 79: The Monster Surfaces
	-- {npc:260244} Monstrous Threshadon · {npc:257001} Old Rot-Chum
	["The {npc:260244} only surfaces when called with the bait, in the shallows south-west of the port. {npc:257001}, an elite, walks the shore close by."] = "{npc:260244} yalnızca yemle çağrıldığında, limanın güneybatısındaki sığ sularda yüzeye çıkar. Elit {npc:257001} hemen yakındaki kıyıda dolaşır.",
	-- {item:268633} Sea Monster's Head
	["{item:268633}, where the Threshadon surfaces when you call him"] = "{item:268633}, Threshadon'u çağırdığında yüzeye çıktığı yerde",

	-- Step 81: The meadows
	["The meadows"] = "Çayırlar",
	-- {npc:263367} Sleebo Fizzlespout
	["West of the port, the wildflowers grow in the meadows below {npc:263367}'s workshop."] = "Limanın batısında, kır çiçekleri {npc:263367}'un atölyesinin aşağısındaki çayırlarda yetişir.",

	-- Step 82: Farholde Keep
	-- {area:16724} Farholde Keep · {npc:257558} Demar Brant
	["South-west across the plains to {area:16724}: {npc:257558} in the keep at the east end."] = "Ovayı geçerek güneybatıya, {area:16724}'e git: {npc:257558} doğu ucundaki kalede.",

	-- Step 85: Brother Lowley
	-- {npc:263613} Brother Lowley · {npc:262031} Sister Rowland
	["{npc:263613} tends the wounded beside the barracks: bandage three of his soldiers, then he has a note for {npc:262031} in the cathedral."] = "{npc:263613} kışlanın yanında yaralılarla ilgilenir: askerlerinden üçünü sar, ardından katedraldeki {npc:262031} için bir notu olur.",
	-- {item:272126} Makeshift Bandages
	-- plural, as words: Wounded Soldiers = {npc:263614} Wounded Soldier
	["{item:272126}, on the Wounded Soldiers beside him"] = "{item:272126}, yanındaki Wounded Soldiers üzerinde",

	-- Step 86: Farholde Keep, the west side
	-- {area:16724} Farholde Keep
	["{area:16724}, the west side"] = "{area:16724}, batı tarafı",
	-- {npc:263089} Tessa Dawnbright · {npc:259859} Wheatley
	["West through the keep: {npc:263089} by the orchard, then the cathedral and {npc:259859} south of the inn if you have their errands."] = "Kalenin içinden batıya: meyve bahçesinin yanındaki {npc:263089}, sonra işlerini aldıysan katedral ve hanın güneyindeki {npc:259859}.",

	-- Step 87: Sister Rowland
	-- {quest:96084} Something's in the Water
	["{quest:96084}: for later in this guide"] = "{quest:96084}: bu rehberin ilerisi için",

	-- Step 89: Something's in the Water
	-- {area:16729} Terral's Watch · {npc:262031} Sister Rowland
	["North past {area:16729}: fill {npc:262031}'s phial in the marsh water north-east of the tower."] = "{area:16729}'ı geçerek kuzeye git: {npc:262031}'ın şişesini kulenin kuzeydoğusundaki bataklık suyunda doldur.",

	-- Step 90: Terral's Watch
	-- {npc:259352} Watcher Cornelius
	["{npc:259352}'s tower."] = "{npc:259352}'un kulesi.",

	-- Step 92: Turner's Logging Camp
	-- {area:16736} Turner's Logging Camp · {npc:263380} Ghostmaw
	-- plural, as words: Peasant Woodpiles = {object:645516} Peasant Woodpile
	["West across the river to {area:16736}: the Peasant Woodpiles around the camp give the wood bundles.\nCareful: {npc:263380}, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass."] = "Nehrin karşısına, batıya, {area:16736}'e git: kampın çevresindeki Peasant Woodpiles odun demetlerini verir.\nDikkat: elit {npc:263380} (42. seviye) kampın yanındaki nehirde dolaşır: sana doğru gelirse geri çekil ve geçmesine izin ver.",

	-- Step 93: The Western Front
	-- {npc:256881} Overlord Kilgar
	-- plural, as words: Twilight Champions = {npc:256799} Twilight Champion · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["Careful: the Western Front is written for level 44 and up. Its Twilight Champions are 43-44 and its Thralls 44, Twilight Enforcers (elites, 45) patrol through the camps, and {npc:256881} (46, elite) is for a group only. Below 44, top up on the Eastsea pirates by the port first, or come back with a friend."] = "Dikkat: Western Front 44. seviye ve üstü için yazıldı. Twilight Champions 43-44, Thralls 44; elit Twilight Enforcers (45) kamplarda devriye gezer, {npc:256881} (46, elit) ise yalnızca grup içindir. 44'ün altındaysan önce limanın yanındaki Eastsea korsanlarında XP topla ya da bir arkadaşınla geri gel.",

	-- Step 94: Sergeant Riftan
	-- {area:16685} Twilight's Shroud · {npc:258023} Sergeant Riftan
	["North up the long valley towards {area:16685}: {npc:258023} holds a small camp below the Twilight cult's fortress."] = "Uzun vadiden kuzeye, {area:16685}'a doğru git: {npc:258023}, Twilight tarikatının kalesinin aşağısında küçük bir kampı tutuyor.",

	-- Step 95: The ogre mine
	["The ogre mine"] = "Ogre madeni",
	-- plural, as words: Twilight Subjugators = {npc:260996} Twilight Subjugator · Twilight Enforcers = {npc:256800} Twilight Enforcer
	-- was: ["North of the camps the cult works ogre miners in a mine, driven by the Twilight Subjugators.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in, and pull the miners and Subjugators back out to you."] = "Kampların kuzeyinde tarikat, Twilight Subjugators'ın gözetiminde ogre madencileri bir madende çalıştırır.\nDikkat: Elit Twilight Enforcers (45. seviye) kamplardaki devriyeleri sırasında maden ağzının önünden geçer. İçeri girmeden önce birinin geçmesini bekle ve madencileri ve Subjugators'ı dışarıya, kendine çek."
	["North of the camps the cult works ogre miners (42-43) in a mine, driven by the Twilight Subjugators (41-42). Do the mine first before the tougher Twilight camps.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in, and pull the miners and Subjugators back out to you."] = "",

	-- Step 96: Marshal Ryan
	-- {npc:257250} Marshal Ryan · {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg
	["{npc:257250} lies wounded among the camps at the valley's western edge.\nCareful: {npc:256881} and {npc:256891} (elites, 46) hold the fortress north of him: come at Ryan from the south."] = "{npc:257250} vadinin batı kenarındaki kampların arasında yaralı yatıyor.\nDikkat: {npc:256881} ve {npc:256891} (elit, 46) onun kuzeyindeki kaleyi tutar: Ryan'a güneyden yaklaş.",
	-- {npc:257250} Marshal Ryan
	["find {npc:257250} and talk to him"] = "{npc:257250}'ı bul ve onunla konuş",
	-- {quest:94892} Dying Wish · {npc:257558} Demar Brant · {area:16724} Farholde Keep
	["{quest:94892}: for {npc:257558} in {area:16724}"] = "{quest:94892}: {area:16724}'teki {npc:257558} için",

	-- Step 98: The Twilight camps
	["The Twilight camps"] = "Twilight kampları",
	-- {npc:258652} Twilight Thrall · {npc:257591} Ashe Amberhall · {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg
	-- plural, as words: Farholde Scouts = {npc:256904} Farholde Scout · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["The cult's camps fill the valley north and west of Riftan. Work the eastern and southern camp edges first so you stay clear of the patrolling elites. Free the captive Farholde Scouts in the southern camp, and kill a {npc:258652} for {npc:257591}: her soulstone takes it. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: stay south of them."] = "",
	-- plural, as words: Farholde Scouts = {npc:256904} Farholde Scout
	["free five captive Farholde Scouts in the southern camp"] = "",
	-- {npc:258652} Twilight Thrall
	["kill a {npc:258652}"] = "bir {npc:258652} öldür",

	-- Step 100: Bring Me His Head
	-- {npc:256881} Overlord Kilgar
	["{npc:256881} is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised."] = "{npc:256881}, vadinin başındaki kalede, çevresindeki Enforcers ile birlikte duran elit bir yaratık (46. seviye): grup kurman önerilir.",
	-- {quest:94891} News to Farholde · {npc:257591} Ashe Amberhall
	["{quest:94891}: for {npc:257591}"] = "{quest:94891}: {npc:257591} için",

	-- Step 101: The pirates' second wave
	["The pirates' second wave"] = "Korsanların ikinci dalgası",
	-- {area:16727} Powderfuse Port · {npc:259758} Gul'gash
	["Ride east across the plains to the Eastsea pirates' cliffs north of {area:16727}: the Eastsea raiders (44-45) and bombardiers (43-44) have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Pull them one at a time. {npc:259758}, a rare elite of level 49, roams these cliffs and the beach below: if you see him, keep well away."] = "",

	-- Step 102: Captain Bentcoin
	-- {npc:260390} Captain Bentcoin · {npc:260391} Captain Haynes
	["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Uçurumlar boyunca doğuya, korsan kampının en ucuna git: {npc:260390} suyun kenarında, {npc:260391} de yanında bekliyor.",

	-- Step 103: Powderfuse Port
	-- {npc:259961} Wharfmaster Whizzbuzz · {npc:255897} Friz Frazzlespark · {zone:1446} Tanaris
	["Back to the port. Take {npc:259961}'s ship jobs, and {npc:255897}'s deliveries for Feathermoon and {zone:1446}."] = "",
	-- {quest:95219} From Port to Port · {area:1116} Feathermoon Stronghold
	["{quest:95219}: for {area:1116}, keep it"] = "",
	-- {quest:95295} I Know a Guy · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{quest:95295}: for {npc:3945} in {area:35} on 40-50/05, keep it"] = "",
	-- {quest:95296} Shipping and Handling · {area:977} Steamwheedle Port · {zone:1446} Tanaris
	["{quest:95296}: for {area:977} in {zone:1446}, keep it"] = "",

	-- Step 104: The pirates' ships
	["The pirates' ships"] = "Korsan gemileri",
	-- {quest:95124} Admiral Lamora · {npc:259758} Gul'gash
	["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. {quest:95124} (level 45) walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for {npc:259758} on the way."] = "Bir kez daha korsanların uçurumlarına çık. Whizzbuzz'ın patlayıcılarını kampın aşağısında demirli üç gemiye, güneyden kuzeye doğru yerleştir. {quest:95124} (45. seviye) ortadaki geminin üst güvertesinde dolaşır; ganimet sandığı güverte altında. Yolda {npc:259758}'a göz kulak ol.",
	["on board, at the arrow"] = "gemide, okun olduğu yerde",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the southern ship"] = "Güneydeki gemiye bir {item:268505} yerleştir",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the middle ship"] = "Ortadaki gemiye bir {item:268505} yerleştir",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the northern ship"] = "Kuzeydeki gemiye bir {item:268505} yerleştir",

	-- Step 105: Powderfuse Port
	-- {area:16724} Farholde Keep
	["Down to the port to hand in Whizzbuzz's ship jobs, then head back to {area:16724} (your Hearthstone is set at {area:16724}'s inn)."] = "",

	-- Step 106: Farholde Keep
	-- {area:16724} Farholde Keep · {npc:260070} Bertrand Ironbrow · {npc:257558} Demar Brant · {npc:257591} Ashe Amberhall
	["Your Hearthstone is set at {area:16724}'s inn: hearth back to the inn, then turn in to {npc:260070} on the way in and {npc:257558} and {npc:257591} in the keep."] = "",

	-- Step 108: Demar Brant
	-- {quest:94893} Delivering Closure · {npc:278088} Abigail Lawson · {zone:1453} Stormwind
	["{quest:94893}: for {npc:278088} in {zone:1453}"] = "{quest:94893}: {zone:1453}'deki {npc:278088} için",

	-- Step 109: The Twilight Threat
	-- {npc:257558} Demar Brant · {npc:1748} Highlord Bolvar Fordragon · {object:2117} Stormwind Keep
	["{npc:257558}: Kilgar's head for {npc:1748} in {object:2117}"] = "{npc:257558}: Kilgar'ın kafası, {object:2117} içindeki {npc:1748} için",

	-- Step 110: Sister Rowland
	-- {npc:262031} Sister Rowland
	["{npc:262031}, in the cathedral at the keep's south-west corner."] = "{npc:262031}, kalenin güneybatı köşesindeki katedralde.",

	-- Step 111: Stormwind
	-- {npc:257087} Gretchen Mayberry · {zone:1453} Stormwind · {npc:278088} Abigail Lawson · {object:2098} Cathedral Square
	["{npc:257087} flies to {zone:1453}. {npc:278088} waits in the {object:2098}."] = "{npc:257087} seni {zone:1453}'e uçurur. {npc:278088} {object:2098}'de bekliyor.",

	-- Step 113: Train before the Badlands
	-- {zone:1418} Badlands
	["Train before the {zone:1418}"] = "{zone:1418} öncesi eğitim al",
	-- {zone:2548} Riverglades · {zone:1418} Badlands · {zone:1425} Hinterlands · {npc:257087} Gretchen Mayberry · {zone:1453} Stormwind
	["No class trainer stands in the {zone:2548}, and the {zone:1418} & {zone:1425} guide passes none: {npc:257087} flies to {zone:1453}, where you train before you go on."] = "{zone:2548} bölgesinde sınıf eğitmeni yok, {zone:1418} & {zone:1425} rehberi de hiçbirinin yanından geçmez: {npc:257087} seni {zone:1453}'e uçurur, devam etmeden önce orada eğitim al.",

	-- Step 114: Your class trainer
	["Your class trainer"] = "Sınıf eğitmenin",
	-- {zone:2548} Riverglades · {zone:1453} Stormwind
	["No class trainer stands in the {zone:2548}: train here in {zone:1453} before you fly on."] = "{zone:2548} bölgesinde sınıf eğitmeni yok: uçmadan önce burada, {zone:1453}'de eğitim al.",

	-- Step 115: Stormwind flight master
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 116: Shaman trainer
	["Shaman trainer"] = "Shaman eğitmeni",
	-- {zone:2548} Riverglades · {zone:1453} Stormwind · {zone:1418} Badlands · {zone:1425} Hinterlands · {area:1537} Ironforge · {area:144} Thelsamar
	["No shaman trainer stands in the {zone:2548} or in {zone:1453}, and the {zone:1418} & {zone:1425} guide passes none: fly to {area:1537} and train there; {area:144} is a short flight on."] = "{zone:2548} bölgesinde de {zone:1453}'de de shaman eğitmeni yok, {zone:1418} & {zone:1425} rehberi de hiçbirinin yanından geçmez: {area:1537}'a uç ve orada eğitim al; {area:144} oradan kısa bir uçuş.",

	-- Step 117: Leave Stormwind
	-- {zone:1453} Stormwind
	["Leave {zone:1453}"] = "{zone:1453}'den ayrıl",
	-- {zone:1418} Badlands · {zone:1432} Loch Modan · {area:144} Thelsamar · {zone:1453} Stormwind · {object:2096} Trade District
	["The next guide starts in the {zone:1418}, south of {zone:1432}: fly to {area:144}. {zone:1453}'s gryphon master stands in the {object:2096}."] = "Sonraki rehber {zone:1432}'ın güneyindeki {zone:1418} bölgesinde başlıyor: {area:144}'a uç. {zone:1453}'in grifon ustası {object:2096}'te durur.",

	-- Step 118: Loch Modan
	-- {area:144} Thelsamar · {zone:1455} Ironforge · {area:2257} Deeprun Tram · {zone:1453} Stormwind · {zone:1426} Dun Morogh · {zone:1432} Loch Modan
	["No flight path to {area:144} yet: go to {zone:1455} (by the {area:2257} from {zone:1453}), ride out of its gates east through {zone:1426} and the tunnel into {zone:1432}, and on along the road to {area:144}."] = "Henüz {area:144} uçuş noktan yoksa: {zone:1453}'den {area:2257} ile {zone:1455}'a git, kapılarından çıkıp doğuya, {zone:1426} üzerinden ve tünelden {zone:1432} bölgesine geç, sonra yol boyunca {area:144}'a devam et.",

	-- Step 119: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "{area:144}'a uç",
	-- {zone:1418} Badlands · {zone:1432} Loch Modan · {area:144} Thelsamar
	["The next guide starts in the {zone:1418}, south of {zone:1432}: fly to {area:144}."] = "Sonraki rehber {zone:1432}'ın güneyindeki {zone:1418} bölgesinde başlıyor: {area:144}'a uç.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers."] = "Kıyı boyunca kuzeye geri dön: crawler'lara giderken murloc'ları ve deriyi rıhtımda teslim et.",
	-- ["Back to the port."] = "Limana geri dön.",
	-- ["Back to {area:16724}"] = "{area:16724}'e dönüş",
	-- ["Before the second wave: its raiders (44-45), bombardiers (43-44) and {quest:95124}'s ships after them (45) are more than a level over you below 44. Top up on the first camp's buccaneers and musketeers (41-43) at its south-west end, away from the port. {npc:259758}, a rare elite of level 49, roams these cliffs: if you see him, keep well away. Or, with a group, run the {area:1517} dungeon instead."] = "İkinci dalgadan önce: akıncıları (44-45), bombacıları (43-44) ve onlardan sonra {quest:95124}'nın gemileri (45), 44'ün altındaysan senden bir seviyeden fazla yüksek. İlk kampın limandan uzaktaki güneybatı ucunda buccaneer ve musketeer'larla (41-43) XP topla. 49. seviye nadir bir elit olan {npc:259758} bu uçurumlarda dolaşır: onu görürsen çok uzak dur. Ya da bir grupla bunun yerine {area:1517} zindanını yap.",
	-- ["East down the road to {area:16727}, the goblins' harbour. {npc:255897} keeps a stall at the west end of the docks; {npc:263120}, {npc:255894} and {npc:259962} are at the inn, and {npc:259961} works the north pier. Zizplink's drink needs three things the port's traders sell: the chum from {npc:260487}, the degreaser and the old poison from {npc:260565} and {npc:260560}, by {npc:255897}'s stall."] = "Yol boyunca doğuya, goblinlerin limanı {area:16727}'a in. {npc:255897} rıhtımın batı ucunda bir tezgâh işletir; {npc:263120}, {npc:255894} ve {npc:259962} handa, {npc:259961} ise kuzey iskelede çalışır. Zizplink'in içkisi için limandaki tüccarların sattığı üç şey gerekir: balık yemini {npc:260487} satar, yağ çözücüyü ve eski zehri de {npc:255897}'ın tezgâhının yanındaki {npc:260565} ile {npc:260560} satar.",
	-- ["From the inn: {npc:260070} on the way in, then {npc:257558} and {npc:257591} in the keep."] = "Handan: içeri girerken {npc:260070}, sonra kalede {npc:257558} ve {npc:257591}.",
	-- ["Level 44 on the Eastsea pirates"] = "Eastsea korsanlarında 44. seviyeye",
	-- ["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the shore crawlers on this coast and the boars on the ridge west of the pirates.\nCareful: {npc:257001} (elite, 42), Komuk (a Horde elite, 45) and {npc:263380} (elite, 42) range over the zone's wilds: take your beasts away from them."] = "{zone:2548} bölgesindeki çoğu hayvan {npc:260231} için {item:268632} düşürür: bu kıyıdaki shore crawler'lar ve korsanların batısındaki sırttaki yaban domuzları.\nDikkat: {npc:257001} (elit, 42), Komuk (bir Horde eliti, 45) ve {npc:263380} (elit, 42) bölgenin vahşi alanlarında dolaşır: hayvanlarını onlardan uzakta avla.",
	-- ["North along the beach from the docks: the crawlers drop the meat for {npc:259962} and the spittle for Zizplink, and their entrails count for {npc:260231}. {npc:260235}, a big crab, scuttles along the rocks east of the docks. {npc:259758}, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away."] = "Rıhtımdan kumsal boyunca kuzeye: crawler'lar {npc:259962} için eti ve Zizplink için salyayı düşürür, bağırsakları da {npc:260231} için sayılır. Büyük bir yengeç olan {npc:260235}, rıhtımın doğusundaki kayalarda koşturur. 49. seviye nadir bir elit olan {npc:259758}, rıhtımdan korsanların kampına kadar bu kıyıda dolaşır: onu görürsen çok uzak dur.",
	-- ["North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. They stand close together: pull them one at a time. {npc:259758}, a rare elite of level 49, roams these cliffs and the beach below: if you see him, keep well away."] = "Limandan kıyı boyunca kuzeye: Eastsea akıncıları ve bombacıları buccaneer kampının batısındaki yamaçlarda, barut fıçılarının arasında mevzilenmiş. Birbirlerine yakın dururlar: onları tek tek çek. 49. seviye nadir bir elit olan {npc:259758}, bu uçurumlarda ve aşağıdaki kumsalda dolaşır: onu görürsen çok uzak dur.",
	-- ["North of the camps the cult works ogre miners in a mine, driven by the Twilight Subjugators.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in, and pull the miners and Subjugators back out to you."] = "Kampların kuzeyinde tarikat, Twilight Subjugators'ın gözetiminde ogre madencileri bir madende çalıştırır.\nDikkat: Elit Twilight Enforcers (45. seviye) kamplardaki devriyeleri sırasında maden ağzının önünden geçer. İçeri girmeden önce birinin geçmesini bekle ve madencileri ve Subjugators'ı dışarıya, kendine çek.",
	-- ["One of Benjy's horses ran north up the river, past the farm. Give it the feed, then lead it home."] = "Benjy'nin atlarından biri çiftliği geçip nehir boyunca kuzeye kaçtı. Ona yemi ver, sonra onu eve götür.",
	-- ["South-east out of the hills towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. {npc:259758} wanders down to this beach too."] = "Tepelerden güneydoğuya, limana doğru in: rıhtımın kuzeyindeki kumsalda bulunan shore crawler'lar bağırsak için en hızlısı. {npc:259758} da bu kumsala iner.",
	-- ["South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "Limandan kıyı boyunca güneybatıya: tuzlu su murloc'ları kumsallarda kamp kurmuş. Yolda, patikanın yanında gerili boyalı bir deri var: rıhtımdaki {npc:260231} için {quest:95260} görevini başlatır.",
	-- ["The crawlers and {npc:260235}"] = "Crawler'lar ve {npc:260235}",
	-- ["The cult's camps fill the valley north and west of Riftan. Free the captive Farholde Scouts as you find them, and kill a {npc:258652} for {npc:257591}: her soulstone takes it. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them."] = "Tarikatın kampları Riftan'ın kuzeyindeki ve batısındaki vadiyi doldurur. Esir Farholde Scouts'ı buldukça serbest bırak ve {npc:257591} için bir {npc:258652} öldür: verdiği ruh taşı onun ruhunu alır. Elit Twilight Enforcers (45. seviye) kamplarda devriye gezer: her çekişten önce nereden geçtiklerine bak. {npc:256881} ve {npc:256891} (elit, 46) vadinin başındaki kaleyi tutar: tarikatçıları onlardan uzağa çek.",
	-- ["The hearthstone is bound at {area:16724}'s inn."] = "Hearthstone'un {area:16724}'in hanına bağlı.",
	-- ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Kuzeydeki gemiden batıya, sırta tırman: Rotflesh Mushrooms, Twilight ogre'larının kampına yakın, kayaların arasında yetişir. Sırttaki Mature Paletusks da bağırsak verir.",
	-- ["free five captive Farholde Scouts"] = "beş esir Farholde Scout'u serbest bırak",
	-- ["grind on {npc:257901}"] = "{npc:257901} keserek XP topla",
	-- ["{quest:94885}: only if a cultist dropped the log"] = "{quest:94885}: yalnızca bir tarikatçı defteri düşürdüyse",
	-- ["{quest:94887}: for later in this guide"] = "{quest:94887}: bu rehberin ilerisi için",
	-- ["{quest:95267}: a big beast in the shallows south-west of the port, near {npc:257001}, the elite"] = "{quest:95267}: limanın güneybatısındaki sığ sularda, elit {npc:257001} yakınında büyük bir canavar",
}
