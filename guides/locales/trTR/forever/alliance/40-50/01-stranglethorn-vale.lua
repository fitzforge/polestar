-- Turkish (trTR): the guide forever/alliance/40-50/01-stranglethorn-vale (forever/alliance/40-50/01-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1445} Dustwallow Marsh · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["{zone:1445} first, then {zone:1434} and the {zone:1435}."] = "Önce {zone:1445}, sonra {zone:1434} ve {zone:1435}.",

	-- Step 1: Theramore
	["Theramore"] = "Theramore",
	-- {quest:1260} Morgan Stern · {npc:4897} Helenia Olden
	["{quest:1260} stands near the inn; {npc:4897}, a trade supplier a few steps south, sells the spices Jarl wants."] = "{quest:1260} hanın yakınında durur; birkaç adım güneydeki ticaret malzemecisi {npc:4897}, Jarl'ın istediği baharatları satar.",
	-- {quest:1260} Morgan Stern
	["{quest:1260}, inside"] = "{quest:1260}, içeride",
	-- {npc:4964} Commander Samaul · {area:514} Foothold Citadel
	["{npc:4964}, on the top floor of {area:514}"] = "{npc:4964}, {area:514}'in en üst katında",
	-- {npc:271167} Guard Jameson · {quest:98233} Sword in the Slime
	["{npc:271167}: {quest:98233}, from the oozes on the way back east"] = "{npc:271167}: {quest:98233}, doğuya dönüş yolundaki ooze'lardan",
	-- {item:3713} Soothing Spices
	["{item:3713}, for \"Swamp Eye\" Jarl"] = "{item:3713}, \"Swamp Eye\" Jarl için",

	-- Step 2: Mirage Raceway: Parts for Kravel
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:4452} Kravel Koalbeard · {area:513} Theramore Isle
	["Fly south to {area:976} and head just north into the {area:439} to deliver Dizzywig's parts to {npc:4452}, then hearth back to {area:513}."] = "",
	-- {npc:4454} Fizzle Brassbolts
	["{npc:4454}, beside him"] = "",
	-- {npc:4452} Kravel Koalbeard · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:4452}: for {npc:773} in {area:35}, later in this guide"] = "",

	-- Step 3: Mirage Raceway: Delivery to the Gnomes
	-- {npc:4452} Kravel Koalbeard
	["{npc:4452}: catch-up if 1112 was handed in before this guide"] = "",

	-- Step 4: Sentry Point
	-- {area:513} Theramore Isle · {area:976} Gadgetzan · {area:503} Sentry Point · {quest:1265} The Missing Diplomat · {npc:4967} Archmage Tervosh
	-- plural, as words: Mudrock Burrowers = {npc:4398} Mudrock Burrower
	-- was: ["Follow the road north-west out of Theramore to the watchtower at {area:503}. Mudrock Burrowers roam the marsh around it.\nIf {quest:1265} isn't done yet: {npc:4967} waits at the foot of the tower once you have looked around. Hand the quest in to him there, not in Theramore, and take his next errand on the spot."] = "Yolu izleyerek Theramore'dan kuzeybatıya, {area:503}'teki gözetleme kulesine git. Çevresindeki bataklıkta Mudrock Burrowers dolaşır.\n{quest:1265} henüz bitmediyse: etrafa baktıktan sonra {npc:4967} kulenin dibinde bekler. Görevi Theramore'da değil, orada ona teslim et ve sonraki işini hemen orada al."
	["Hearth back to {area:513} if you flew to {area:976}, then follow the road north-west out of Theramore to the watchtower at {area:503}. Mudrock Burrowers roam the marsh around it.\nIf {quest:1265} isn't done yet: {npc:4967} waits at the foot of the tower once you have looked around. Hand the quest in to him there, not in Theramore, and take his next errand on the spot."] = "",
	-- {npc:4967} Archmage Tervosh
	["{npc:4967}, at the tower"] = "{npc:4967}, kulede",

	-- Step 5: Swamplight Manor
	-- {quest:1218} Soothing Spices · {npc:4897} Helenia Olden
	["Take the road north to the ruined manor; Jarl lives in the shack beside it and the loose dirt is at the corner of the house. Jarl wants three {quest:1218}: if you passed {npc:4897}, buy them from her in Theramore first."] = "Yolu izleyerek kuzeye, yıkık malikaneye git; Jarl yanındaki kulübede yaşar, gevşek toprak da evin köşesinde. Jarl üç {quest:1218} istiyor: {npc:4897}'den almadan geçtiysen önce Theramore'da ondan satın al.",
	-- {quest:1218} Soothing Spices · {npc:4897} Helenia Olden
	["{quest:1218}: {npc:4897} in Theramore, if you left without them"] = "{quest:1218}: onlarsız ayrıldıysan Theramore'daki {npc:4897}",
	["with the spices from Theramore"] = "Theramore'dan aldığın baharatlarla",

	-- Step 6: "Stinky" Ignatz
	["\"Stinky\" Ignatz"] = "\"Stinky\" Ignatz",
	-- {area:504} North Point Tower
	["Stinky waits west of the manor, in the marsh below {area:504}. Lead him to his Bogbean leaves and keep the swamp creatures off him."] = "Stinky malikanenin batısında, {area:504}'ın aşağısındaki bataklıkta bekliyor. Onu Bogbean yapraklarına götür ve bataklık yaratıklarını ondan uzak tut.",

	-- Step 7: North Point Tower
	-- {npc:4966} Private Hendel · {npc:4967} Archmage Tervosh · {npc:4968} Lady Jaina Proudmoore
	["{npc:4966} holds the tower with a few deserters. He turns on you: beat him until he yields.\nCareful: Hendel has two guards who join the fight when he turns hostile. The guards flee once he surrenders.\n{npc:4967} and {npc:4968} wait beside the tower: once he yields, hand in to both on the spot."] = "{npc:4966} birkaç kaçak askerle kuleyi tutuyor. Sana saldırır: teslim olana kadar onu döv.\nDikkat: Hendel'in, düşmanca davrandığında savaşa katılan iki muhafızı var. Muhafızlar o teslim olunca kaçar.\n{npc:4967} ve {npc:4968} kulenin yanında bekliyor: Hendel teslim olunca görevleri hemen orada ikisine de ver.",

	-- Step 8: Darkmist Cavern
	-- plural, as words: Darkmist Lurkers = {npc:4377} Darkmist Lurker
	["The Darkmist spiders nest around the cavern in the north-west of the marsh; every spider drops eyes.\nCareful: Darkmist Lurkers move about stealthed and use poison once in combat. The spiders stand close together, so adds are common; pulling single targets from the outer edge cuts down on them."] = "Darkmist örümcekleri bataklığın kuzeybatısındaki mağaranın çevresinde yuvalanır; her örümcek göz düşürür.\nDikkat: Darkmist Lurkers gizlenmiş halde dolaşır ve savaşa girince zehir kullanır. Örümcekler birbirine yakın durur, bu yüzden sık sık fazladan yaratık çekersin; dış kenardan tek tek çekmek bunu azaltır.",

	-- Step 9: Mudcrush Durtfeet
	["Head south to the giant's hut in the middle of the marsh."] = "Güneye, bataklığın ortasındaki devin kulübesine git.",

	-- Step 10: The Shady Rest Inn
	-- {zone:1413} Barrens
	["The burned inn stands on the road west, toward the {zone:1413}; the guard's badge lies in the ashes."] = "Yanmış han batıya, {zone:1413} bölgesine doğru giden yolun üzerinde; muhafızın rozeti küllerin arasında.",

	-- Step 11: Corrosive Swamp Oozes
	-- plural, as words: Corrosive Swamp Oozes = {npc:4392} Corrosive Swamp Ooze
	["Corrosive Swamp Oozes"] = "Corrosive Swamp Oozes",
	-- plural, as words: Corrosive Swamp Oozes = {npc:4392} Corrosive Swamp Ooze · Elder Daggermaws = {npc:272384} Elder Daggermaw · Bubbling Swamp Oozes = {npc:4394} Bubbling Swamp Ooze
	["On the way back east, the Corrosive Swamp Oozes (38-40) creep through the marsh south of the road, between the middle of the marsh and Theramore: one of them carries Jameson's training sword. Careful: Elder Daggermaws (48-49) lurk in the water among them, and the larger Bubbling Swamp Oozes (39-40) are elite: leave both alone."] = "Doğuya dönerken Corrosive Swamp Oozes (38-40), bataklığın ortasıyla Theramore arasında, yolun güneyindeki bataklıkta sürünür: biri Jameson'ın eğitim kılıcını taşır. Dikkat: aralarındaki suda Elder Daggermaws (48-49) pusuda bekler, daha büyük Bubbling Swamp Oozes (39-40) da elit: ikisine de bulaşma.",

	-- Step 12: Theramore
	-- {area:514} Foothold Citadel
	["Follow the road east back to Theramore. The officers are in {area:514}."] = "Yolu izleyerek doğuya, Theramore'a dön. Subaylar {area:514}'de.",
	["On the top floor"] = "En üst katta",
	-- {npc:4948} Adjutant Tesoran
	["{npc:4948}, on the top floor"] = "{npc:4948}, en üst katta",
	-- {npc:4794} Morgan Stern
	["{npc:4794}, inside"] = "{npc:4794}, içeride",
	-- {npc:4794} Morgan Stern · {zone:1435} Swamp of Sorrows
	["{npc:4794}: the crawlers are on the {zone:1435} shore, keep it"] = "{npc:4794}: crawler'lar {zone:1435} kıyısında, görevi elinde tut",

	-- Step 13: Mirefin murlocs
	["Mirefin murlocs"] = "Mirefin murloc'ları",
	-- {area:497} Swamplight Manor
	["The Mirefin murlocs crowd the north coast past {area:497}."] = "Mirefin murloc'ları {area:497}'ı geçince kuzey kıyısını doldurur.",

	-- Step 14: Swamplight Manor
	-- {item:3853} Moonsteel Broadsword
	["only if you carry a {item:3853} (a blacksmith's craft)"] = "yalnızca bir {item:3853} taşıyorsan (demircilerin ürettiği bir eşya)",

	-- Step 16: Balos Jacken
	-- {npc:4503} Mudcrush Durtfeet
	["The deserters camp south of the road, west of {npc:4503}'s hut."] = "Kaçak askerler yolun güneyinde, {npc:4503}'in kulübesinin batısında kamp kurmuş.",

	-- Step 17: Foothold Citadel
	-- {npc:4944} Captain Garran Vimes · {area:514} Foothold Citadel
	["Back east along the road to Theramore: {npc:4944} takes the deserters' news on the top floor of {area:514}, and the flight master stands by its gate."] = "Yol boyunca doğuya, Theramore'a geri dön: kaçaklarla ilgili haberi {area:514}'in en üst katında {npc:4944} alır, uçuş ustası da kapısının yanında durur.",
	-- {npc:4944} Captain Garran Vimes
	["{npc:4944}, on the top floor"] = "{npc:4944}, en üst katta",

	-- Step 18: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",
	["Theramore flight master"] = "Theramore uçuş ustası",

	-- Step 20: Fly to Ratchet
	-- {npc:6236} Klannoc Macleod · {area:720} Fray Island · {area:392} Ratchet · {area:150} Menethil Harbor
	["{npc:6236}'s Affray first: {area:720} lies just south of {area:392}. The boat to {area:150} leaves from Theramore afterwards."] = "Önce {npc:6236}'un Affray görevi: {area:720}, {area:392}'in hemen güneyinde. {area:150}'a giden gemi ardından Theramore'dan kalkar.",

	-- Step 22: The Affray
	-- {area:720} Fray Island · {area:391} Merchant Coast · {area:392} Ratchet · {npc:6236} Klannoc Macleod · {npc:6238} Big Will
	["{area:720} lies off the {area:391} just south of {area:392}: wade over the sand bar shallows. {npc:6236} sends four challengers and then {npc:6238} (level 33) at you, one at a time."] = "{area:720}, {area:392}'in hemen güneyinde, {area:391} açığında: kum setinin sığ sularından yürüyerek geç. {npc:6236} sana tek tek dört rakip, ardından {npc:6238}'i (33. seviye) gönderir.",
	-- {npc:6238} Big Will
	["Defeat the challengers and {npc:6238}"] = "Rakipleri ve {npc:6238}'i yen",
	-- {npc:6236} Klannoc Macleod
	["{npc:6236} offers The Windwatcher next (1791): the Whirlwind weapon chain, with an elite at the end, is in the Warrior class guide Whirlwind Weapon."] = "{npc:6236} sonra The Windwatcher (1791) görevini sunar: sonunda bir elit olan Whirlwind silah zinciri, Warrior sınıf rehberi Whirlwind Weapon'da.",

	-- Step 23: Fly to Theramore
	["Fly to Theramore"] = "Theramore'a uç",
	-- {area:150} Menethil Harbor
	["Back to Theramore for the boat to {area:150}."] = "{area:150}'a giden gemi için Theramore'a dön.",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

	-- Step 24: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "{area:150}'a giden gemi",

	-- Step 25: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "{zone:1453}'e uç",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "{area:150} uçuş ustası",

	-- Step 27: Riding at 40
	["Riding at 40"] = "40. seviyede binicilik",
	-- {quest:97170} Learning to Ride · {npc:4732} Randal Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {npc:384} Katie Hunter
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97170}, as you train, then the mount quest at the stables beside the trainer. {npc:4732} teaches Humans at {area:88} in eastern {zone:1429}, beside {npc:384}'s horses. Forever may let any race learn from any riding trainer (unconfirmed), but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin ve ilk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97170} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {npc:4732}, {zone:1429}'ın doğusundaki {area:88}'te, {npc:384}'ın atlarının yanında Human'lara eğitim verir. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı), ama ücretsiz ilk bineği yalnızca kendi ırkının eğitmeni ve ahırı verir. Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- {quest:97170} Learning to Ride
	["{quest:97170}: take it as you train"] = "{quest:97170}: eğitim alırken bu görevi al",
	-- {npc:384} Katie Hunter
	["{npc:384}: other colours, 20g"] = "{npc:384}: diğer renkler, 20 altın",

	-- Step 28: Learning to Ride to Katie Hunter
	-- {quest:97170} Learning to Ride · {npc:384} Katie Hunter
	["{quest:97170} to {npc:384}"] = "{quest:97170} görevini {npc:384}'a götür",
	-- {npc:384} Katie Hunter · {quest:97170} Learning to Ride
	["{npc:384} takes {quest:97170} once you have trained, then gives you your first horse for free through the next quest."] = "{npc:384}, eğitimi aldıktan sonra {quest:97170} görevini teslim alır, sonra sıradaki görevle ilk atını sana ücretsiz verir.",

	-- Step 29: Your free horse
	["Your free horse"] = "Ücretsiz atın",
	-- {npc:384} Katie Hunter · {quest:97045} Your First Horse · {npc:5404} Black Stallion · {npc:1460} Unger Statforth · {area:150} Menethil Harbor
	["{npc:384}'s {quest:97045}: talk to each horse on show, then go back to {npc:384} and pick the one you like as your reward. It's free, one first mount per character. For the {npc:5404}, skip it and take {npc:1460}'s {quest:97045} in {area:150} instead (Collectibles, Mounts · Level 40, Horse)."] = "{npc:384}'ın {quest:97045} görevi: sergilenen her at ile konuş, sonra {npc:384}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz. {npc:5404} için bu görevi atla, onun yerine {area:150}'da {npc:1460}'un {quest:97045} görevini al (Koleksiyon, Binekler · Seviye 40, Horse).",
	["pick your horse"] = "atını seç",

	-- Step 30: Riding at 40
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {quest:97018} Learning to Ride · {area:279} Dalaran
	["At 40 with 100 gold you can learn to ride, and your first Galestrider is free. Skyborne learn it from {npc:265756}, the stablemaster and riding trainer at the {area:17684} in {area:16638} on Zephras Isle, who gives your first Galestrider through his quests, {quest:97018} and then the mount quest, and sells the other colours: the skyboat to the isle leaves the north side of {area:279} about every five minutes. Collectibles, Mounts · Level 40 lists the Galestriders."] = "40. seviyede 100 altınla binicilik öğrenebilirsin ve ilk Galestrider'ın ücretsiz. Skyborne bunu Zephras Isle'daki {area:16638}'da, {area:17684}'da ahır ustası ve binicilik eğitmeni olan {npc:265756}'dan öğrenir; ilk Galestrider'ını görevleriyle ({quest:97018}, ardından binek görevi) o verir, diğer renkleri de o satar: adaya giden gökgemisi yaklaşık beş dakikada bir {area:279}'ın kuzey tarafından kalkar. Koleksiyon, Binekler · Seviye 40 Galestrider'ları listeler.",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Riding and Galestriders: {npc:265756}, at the {area:17684} in {area:16638} on Zephras Isle."] = "Binicilik ve Galestriders: {npc:265756}, Zephras Isle'daki {area:16638}'da, {area:17684}'da.",
	-- {area:279} Dalaran
	["Skyboat to Zephras Isle: the north side of {area:279}, about every five minutes."] = "Zephras Isle'a gökgemisi: {area:279}'ın kuzey tarafı, yaklaşık beş dakikada bir.",

	-- Step 31: Boat to Booty Bay
	-- {area:35} Booty Bay
	["Boat to {area:35}"] = "{area:35}'e giden gemi",
	-- {area:35} Booty Bay · {area:392} Ratchet · {zone:1413} Barrens
	["The boat to {area:35} leaves from {area:392}'s dock, below the flight master. Without the {area:392} flight path: follow the road west out of the marsh into the {zone:1413} and north up the coast to {area:392}, and learn it there."] = "{area:35}'e giden gemi {area:392}'in iskelesinden, uçuş ustasının aşağısından kalkar. {area:392} uçuş noktası yoksa: yolu izleyerek bataklıktan batıya, {zone:1413} bölgesine çık, kıyı boyunca kuzeye {area:392}'e git ve uçuş noktasını orada öğren.",

	-- Step 32: Boat to Booty Bay
	-- {npc:4732} Randal Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest
	["Level 40 with 100 gold later on? {npc:4732} teaches riding at {area:88} in {zone:1429}: Collectibles, Mounts · Level 40 has the trip."] = "40. seviyeye 100 altınla daha sonra mı ulaştın? {npc:4732}, {zone:1429}'daki {area:88}'te binicilik öğretir: yolculuk Koleksiyon, Binekler · Seviye 40'ta.",

	-- Step 34: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "{area:35}'e uç",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "{area:42} uçuş ustası",

	-- Step 35: Krazek: The Rumormonger
	-- {npc:773} Krazek · {quest:1115} The Rumormonger · {area:2240} Mirage Raceway
	["{npc:773}, upstairs: {quest:1115}, from {area:2240}"] = "",
	-- {npc:773} Krazek · {quest:1116} Dream Dust in the Swamp · {zone:1435} Swamp of Sorrows
	["{npc:773}: {quest:1116}, from the whelps in {zone:1435} later in this guide"] = "",

	-- Step 36: Booty Bay
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, üst katta",
	-- {npc:770} Corporal Kaleb · {area:99} Rebel Camp
	["for {npc:770} at the {area:99}, on the northern loop"] = "kuzey turunda, {area:99}'deki {npc:770} için",
	-- {npc:2494} Privateer Bloads · {area:35} Booty Bay
	["{npc:2494}' Akiris by the Bundle waits for the level-48 {area:35} stop (its naga are 43-44): leave it for now."] = "{npc:2494}'un Akiris by the Bundle görevi 48. seviyedeki {area:35} durağını bekliyor (naga'ları 43-44): şimdilik alma.",
	-- {npc:737} Kebok
	["{npc:737}, upstairs: the Skullsplitter trolls, on the northern loop"] = "{npc:737}, üst katta: kuzey turundaki Skullsplitter trolleri",
	-- {npc:737} Kebok · {area:37} Lake Nazferiti
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["{npc:737}: the Tumbled Crystals, at {area:37} on the northern loop"] = "{npc:737}: Tumbled Crystals, kuzey turunda {area:37}'de",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}'s Zanzil's Secret waits for the same stop (Zanzil's village is 43-44): leave it for now."] = "{npc:2498}'un Zanzil's Secret görevi aynı durağı bekliyor (Zanzil'in köyü 43-44): şimdilik alma.",

	-- Step 37: Kebok
	-- {npc:737} Kebok
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["Already have all eight Tumbled Crystals? Hand them to {npc:737} now."] = "Sekiz Tumbled Crystals'ın hepsi sende mi? Onları şimdi {npc:737}'a ver.",

	-- Step 38: Booty Bay
	-- {npc:2542} Catelyn the Blade
	["{npc:2542}, upstairs"] = "{npc:2542}, üst katta",
	-- {npc:2496} Baron Revilgaz · {quest:1181} Goblin Sponsorship · {area:37} Lake Nazferiti
	["{npc:2496}: {quest:1181}, at {area:37} on the northern loop"] = "",
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491}, in the inn: his bottles wash up on the {zone:1425} coast on 40-50/05"] = "",
	["Upstairs"] = "Üst kat",

	-- Step 39: Bloodsail camp
	["Bloodsail camp"] = "Bloodsail kampı",
	-- plural, as words: Bloodsail Mages = {npc:1562} Bloodsail Mage
	["Leave town by the tunnel and follow the coast north; the letter lies in the Bloodsail camp on the beach, where \"Pretty Boy\" Duncan walks.\nCareful: the Bloodsail Mages and Warlocks here are level 40-43 and cast from range: pull one at a time and fight with your back to the open beach."] = "Kasabadan tünelle çık ve kıyı boyunca kuzeye git; mektup, \"Pretty Boy\" Duncan'ın dolaştığı kumsaldaki Bloodsail kampında.\nDikkat: buradaki Bloodsail Mages ve Warlocks 40-43. seviye ve uzaktan büyü yapar: tek tek çek ve sırtını açık kumsala vererek dövüş.",

	-- Step 40: Booty Bay
	-- {quest:597} The Bloodsail Buccaneers · {area:35} Booty Bay · {area:43} Wild Shore
	["Seahorn's next task, {quest:597}, waits for the level-48 {area:35} stop with the {area:43} camp (41-43): leave it for now."] = "Seahorn'un sonraki görevi {quest:597}, {area:43} kampıyla (41-43) birlikte 48. seviyedeki {area:35} durağını bekliyor: şimdilik alma.",
	-- {npc:2488} Deeg
	["{npc:2488}, on the top floor"] = "{npc:2488}, en üst katta",
	-- {npc:2624} Gazban
	["{npc:2624} swims off the north-west coast, on the northern loop"] = "{npc:2624} kuzey turunda, kuzeybatı kıyısının açığında yüzer",

	-- Step 41: Booty Bay
	-- {area:35} Booty Bay
	["You missed this on the route's earlier visit here: take it now. Its gorillas live in the hills above {area:35}, on the way back from the northern loop."] = "",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "\"Sea Wolf\" MacKinley, en üst katta",

	-- Step 42: Zul'Mamwe's Mystics and the Shadowmaw Panthers
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Zul'Mamwe's Mystics and the Shadowmaw Panthers"] = "Zul'Mamwe Mystics ve Shadowmaw Panthers",
	-- {npc:739} Brother Nimetz · {quest:95384} Partial Mystical Notes · {npc:260873} Dudd Fizzlescroll · {area:35} Booty Bay
	-- plural, as words: Skullsplitter Mystics = {npc:780} Skullsplitter Mystic · Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Head north up the road to the ruins of Zul'Mamwe: the Skullsplitter Mystics (39-40) in its northern half carry {npc:739}'s fetishes and can drop {quest:95384} for {npc:260873} in {area:35} (optional: move on once your fetishes are done). Careful: the Witch Doctors, Berserkers and Headhunters (41-44) hold the ruins' southern half: stay north. Then north-west toward the coast: the Shadowmaw Panthers (37-38) prowl the jungle west of the ruins, often stealthed."] = "",
	-- {item:2466} Skullsplitter Fetish
	-- plural, as words: Skullsplitter Mystics = {npc:780} Skullsplitter Mystic
	["{item:2466}, from the Skullsplitter Mystics"] = "{item:2466}, Skullsplitter Mystics'ten",
	-- {quest:95384} Partial Mystical Notes
	-- plural, as words: Skullsplitter Mystics = {npc:780} Skullsplitter Mystic
	["{quest:95384}, optional drop from the Skullsplitter Mystics"] = "",

	-- Step 43: Gnaz Blunderflame
	-- {npc:2687} Gnaz Blunderflame · {area:37} Lake Nazferiti · {npc:737} Kebok · {npc:2496} Baron Revilgaz
	["East of the ruins beside the road, {npc:2687} wants crude oil drums from the Venture Co. camp at {area:37}, where you go for {npc:737}'s crystals and {npc:2496}'s blueprints."] = "",

	-- Step 44: The north-west coast
	["The north-west coast"] = "Kuzeybatı kıyısı",
	-- {npc:2624} Gazban · {item:4034} Stone of the Tides
	["Go on north-west to the bay on the north-west coast. {npc:2624} swims among the murlocs and drops the {item:4034}."] = "",

	-- Step 45: Sin'Dall
	-- {npc:729} Sin'Dall
	["North-east from the bay toward Nesingwary's camp: {npc:729}, the great tiger (37), lairs on the hilltop just south-west of the camp."] = "Koydan kuzeydoğuya, Nesingwary'nin kampına doğru git: büyük kaplan {npc:729} (37), kampın hemen güneybatısındaki tepede, ininde.",

	-- Step 46: Jungle Stalkers
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["Jungle Stalkers"] = "Jungle Stalkers",
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	-- was: ["The Jungle Stalkers roam the slopes west of the mine."] = "Jungle Stalkers madenin batısındaki yamaçlarda dolaşır."
	["South of Nesingwary's camp, the Jungle Stalkers roam the slopes west of the mine."] = "",

	-- Step 47: Hemet Nesingwary
	-- {npc:718} Sir S. J. Erlgadin
	["{npc:718}, beside him"] = "{npc:718}, onun yanında",

	-- Step 48: Ajeck Rouack
	-- {npc:717} Ajeck Rouack
	["{npc:717}, beside the other hunters"] = "{npc:717}, diğer avcıların yanında",

	-- Step 51: Arbor Tarantula
	-- {npc:217588} Arbor Tarantula · {area:99} Rebel Camp · {npc:217412} Amaryllis Webb · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	["An {npc:217588} crawls in the jungle south-east of Nesingwary's camp, on the way to the {area:99}: open {npc:217412}'s {item:213565} and use its {item:213562} on one. Don't kill it."] = "Nesingwary'nin kampının güneydoğusundaki ormanda, {area:99}'e giden yolda bir {npc:217588} dolaşır: {npc:217412}'in verdiği {item:213565}'i aç ve içindeki {item:213562}'i birinin üzerinde kullan. Onu öldürme.",
	-- {item:213562} Bug Catching Net · {npc:217588} Arbor Tarantula · {item:213566} Arbor Tarantula Specimen
	["{item:213562}, on an {npc:217588}: the {item:213566}"] = "{item:213562}, bir {npc:217588} üzerinde: {item:213566}",

	-- Step 52: Rebel Camp
	["Head north-east past Nesingwary's camp and follow the road north to the camp at the top of the vale."] = "Nesingwary'nin kampını geçerek kuzeydoğuya git ve yolu izleyerek kuzeye, vadinin tepesindeki kampa çık.",

	-- Step 53: Brother Nimetz
	-- {npc:739} Brother Nimetz · {area:301} Savage Coast · {npc:2277} Loremaster Dibbs · {area:271} Southshore · {zone:1418} Badlands · {zone:1425} Hinterlands
	["{npc:739}: the {area:301} report bundle for {npc:2277} in {area:271}, on the {zone:1418} & {zone:1425} guide: keep it"] = "{npc:739}: {area:301} rapor destesi, {zone:1418} & {zone:1425} rehberinde {area:271}'daki {npc:2277} için: görevi elinde tut",

	-- Step 54: Kurzen's Compound
	-- {area:99} Rebel Camp · {area:101} Kurzen's Compound · {npc:218230} Wendel Mathers · {npc:813} Colonel Kurzen
	-- plural, as words: Kurzen Subchiefs = {npc:978} Kurzen Subchief
	["East from the {area:99} to {area:101}: {npc:218230} is caged at its western edge. The Kurzen Subchiefs (35-36) and Elites (36-37) carry his cage key; the fighter's uniform lies in a supply crate in the compound's eastern part.\nCareful: {npc:813}, an elite of 39-40, stands at the compound's north end beside three of the Subchiefs: take the key from the Subchiefs and Elites further south and leave him be."] = "{area:99}'den doğuya, {area:101}'a git: {npc:218230} batı ucunda kafeste. Kafes anahtarını Kurzen Subchiefs (35-36) ve Elites (36-37) taşır; savaşçı üniforması yerleşkenin doğu kısmındaki bir erzak sandığında.\nDikkat: 39-40. seviye bir elit olan {npc:813}, yerleşkenin kuzey ucunda üç Subchief'in yanında durur: anahtarı daha güneydeki Subchiefs ve Elites'ten al ve ona bulaşma.",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, in his cage, if you didn't take it on the 30-40 loop"] = "{npc:218230}, kafesinde, 30-40 turunda almadıysan",
	-- {item:216616} Compound Cage Key
	["{item:216616}, from the Subchiefs (or the Elites)"] = "{item:216616}, Subchiefs'ten (ya da Elites'ten)",
	-- {item:216617} Kurzen Fighter's Uniform
	["{item:216617}, in the supply crate deep in the cave"] = "{item:216617}, mağaranın derinliklerindeki erzak sandığında",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, back at his cage on the way out"] = "{npc:218230}, çıkarken kafesinin başında",
	-- {npc:218229} Captain Aransas · {area:35} Booty Bay
	["For {npc:218229} in {area:35}, at the end of the jungle loop"] = "Orman turunun sonunda, {area:35}'deki {npc:218229} için",

	-- Step 55: Lake Nazferiti
	-- {area:37} Lake Nazferiti · {npc:4723} Foreman Cozzle · {item:5851} Cozzle's Key · {object:20691} Cozzle's Footlocker · {npc:2687} Gnaz Blunderflame
	-- plural, as words: Venture Co. Geologists = {npc:1096} Venture Co. Geologist · Tumbled Crystals = {item:4106} Tumbled Crystal · Venture Co. Agents = {npc:260429} Venture Co. Agent · Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Head south from the compound to {area:37}. The Venture Co. Geologists in the shore camps carry the Tumbled Crystals; Venture Co. Agents (39) walk among them. Kill {npc:4723} (38) at the base camp on the east side for {item:5851}, loot {object:20691} nearby for the blueprints, and collect four Drums of Crude Oil around the camp for {npc:2687}. Stay on the shore: stealthed Shadowmaw Panthers prowl the jungle south and east of the lake."] = "",
	-- {item:5851} Cozzle's Key · {npc:4723} Foreman Cozzle
	["{item:5851}, from {npc:4723}"] = "",
	-- {item:5852} Fuel Regulator Blueprints · {object:20691} Cozzle's Footlocker
	["{item:5852}, in {object:20691}"] = "",

	-- Step 56: Panther Mastery
	-- {npc:728} Bhag'thera
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:728} is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:728} 40. seviye bir elit: çoğu sınıf onu 42. seviyede tek başına keser, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.",

	-- Step 57: Ruins of Zul'Mamwe: kill these as you meet them
	-- {area:103} Ruins of Zul'Mamwe
	["{area:103}: kill these as you meet them"] = "{area:103}: karşına çıktıkça bunları öldür",
	-- {area:310} Crystalvein Mine
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["The Skullsplitter trolls hold the ruins just east of the mine; any of them can drop tusks, their panthers always do.\nFollow the road north-east to the Venture Co. camp at the {area:310}; the miners, surveyors and foremen drop the crystals.\nCareful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp."] = "Skullsplitter trolleri madenin hemen doğusundaki harabeleri tutar; herhangi biri diş düşürebilir, panterleri ise her zaman düşürür.\nYolu izleyerek kuzeydoğuya, {area:310}'daki Venture Co. kampına git; madenciler, araştırmacılar ve ustabaşılar kristalleri düşürür.\nDikkat: Kampın çevresinde gizlenmiş Shadowmaw Panthers ve Stranglethorn Tigresses dolaşır.",
	-- {item:1524} Skullsplitter Tusk
	["{item:1524}, from the trolls of the ruins"] = "{item:1524}, harabelerdeki trollerden",

	-- Step 58: Raptor Mastery
	-- {npc:730} Tethis
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:730} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:730} 43. seviye bir elit: çoğu sınıf onu 45. seviyede tek başına keser, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.",

	-- Step 62: Big Game Hunter
	-- {npc:731} King Bangalash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:731} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone: the route has you grind the XP back.\nCareful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, {npc:731} calls for help from creatures within 20 yd."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:731} 43. seviye bir elit: çoğu sınıf onu 45. seviyede tek başına keser, ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.\nDikkat: Yakınında kaplanlar ve gizlenmiş shadowmaw panterleri dolaşır. Onu çekmeden önce bunları temizle. Çekildiğinde {npc:731}, 20 yarda içindeki yaratıklardan yardım ister.",

	-- Step 64: Gnaz Blunderflame
	-- {npc:2687} Gnaz Blunderflame
	["Stop at {npc:2687} east of Zul'Mamwe on your way south."] = "",

	-- Step 65: Gorilla hills
	["Gorilla hills"] = "Goril tepeleri",
	-- {area:35} Booty Bay
	-- plural, as words: Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["On the way back south toward {area:35}, climb into the Mistvale hills east of the Bloodsail camp: the Elder Mistvale Gorillas (40-41) drop the giblets."] = "",

	-- Step 66: Bloodsail pirates: kill these as you meet them
	["Bloodsail pirates: kill these as you meet them"] = "Bloodsail korsanları: karşına çıktıkça bunları öldür",
	-- {npc:2493} Dizzy One-Eye · {area:43} Wild Shore
	["Every Bloodsail drops Snuff and one of them carries {npc:2493}'s eye: take them from the Raiders and Mages (39-41) at the Bloodsail camp on the beach just north of town, where you found the letter. Leave the {area:43} camp south of town (Warlocks and Swashbucklers 41-43) for the level-48 visit.\nCareful: Rippa (44, a rare crocolisk) swims the shore beside the camp: stay out of the water."] = "Her Bloodsail Snuff düşürür ve içlerinden biri {npc:2493} için gözü taşır: bunları kasabanın hemen kuzeyindeki kumsalda, mektubu bulduğun Bloodsail kampındaki Raiders ve Mages'den (39-41) topla. Kasabanın güneyindeki {area:43} kampını (Warlocks ve Swashbucklers 41-43) 48. seviyedeki ziyarete bırak.\nDikkat: Rippa (44, nadir bir crocolisk) kampın yanındaki kıyıda yüzer: sudan uzak dur.",

	-- Step 67: Booty Bay
	-- {area:35} Booty Bay · {npc:2496} Baron Revilgaz · {npc:2488} Deeg · {npc:2493} Dizzy One-Eye
	["Follow the road south to {area:35}: Shaky stands at the tunnel mouth; {npc:2496}, {npc:2488}, {npc:2493} and MacKinley are upstairs."] = "",
	-- {quest:1182} Goblin Sponsorship · {area:439} Shimmering Flats
	["{quest:1182}: for Pozzik on the {area:439} in 40-50/04, keep it"] = "",
	-- {npc:2486} Fin Fizracket · {npc:1514} Mokk the Savage · {area:35} Booty Bay
	["{npc:2486}'s Stranglethorn Fever ({npc:1514}) waits for the level-48 {area:35} stop: leave it for now."] = "{npc:2486}'in Stranglethorn Fever görevi ({npc:1514}) 48. seviyedeki {area:35} durağını bekliyor: şimdilik alma.",
	-- {area:35} Booty Bay
	["MacKinley's Voodoo Dues waits for the level-48 {area:35} stop, with Zanzil's village: leave it for now."] = "MacKinley'in Voodoo Dues görevi, Zanzil'in köyüyle birlikte 48. seviyedeki {area:35} durağını bekliyor: şimdilik alma.",

	-- Step 68: Stoley's Debt
	["\"Sea Wolf\" MacKinley stands right here on the top floor."] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley: for Stoley in {zone:1446}, keep it"] = "\"Sea Wolf\" MacKinley: {zone:1446}'teki Stoley için, görevi elinde tut",

	-- Step 69: Booty Bay
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, üst katta",
	-- {npc:773} Krazek · {quest:2864} Tran'rek · {zone:1446} Tanaris
	["{npc:773}: for {quest:2864} in {zone:1446}, keep it"] = "{npc:773}: {zone:1446}'teki {quest:2864} için, görevi elinde tut",

	-- Step 70: Kebok
	-- {area:37} Lake Nazferiti
	["The crystals gathered at {area:37}"] = "{area:37}'de toplanan kristaller",

	-- Step 72: Fly to Stormwind
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- Step 73: Stormwind
	-- {npc:1141} Angus Stern · {object:2169} Blue Recluse · {npc:5384} Brohann Caskbelly · {object:28027} Dwarven District
	["{npc:1141} cooks in the {object:2169}; {npc:5384} is in the {object:28027}."] = "{npc:1141} {object:2169} içinde yemek pişirir; {npc:5384} {object:28027}'te.",
	-- {npc:5694} High Sorcerer Andromath · {npc:5464} Watchmaster Sorigal · {area:42} Darkshire
	["{npc:5694}: for {npc:5464} in {area:42}, on the way to the swamp"] = "{npc:5694}: bataklığa giderken {area:42}'daki {npc:5464} için",

	-- Step 74: Stormwind
	-- {npc:1440} Milton Sheaf · {object:2117} Stormwind Keep
	["{npc:1440}, the Royal Library in {object:2117}"] = "{npc:1440}, {object:2117} içindeki Royal Library",

	-- Step 76: Paladin: The Tome of Nobility
	-- {quest:1661} The Tome of Nobility
	["Paladin: {quest:1661}"] = "Paladin: {quest:1661}",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}, in the Cathedral of Light"] = "{npc:6171}, Cathedral of Light'ta",

	-- Step 77: Stormwind City
	["Stormwind City"] = "Stormwind City",

	-- Step 78: Warlock: Summon Felsteed
	-- {quest:4488} Summon Felsteed
	["Warlock: {quest:4488}"] = "Warlock: {quest:4488}",
	-- {npc:461} Demisette Cloyce · {object:2164} Slaughtered Lamb · {npc:6251} Strahad Farsan · {area:392} Ratchet
	["{npc:461}, in the {object:2164}: {npc:6251} in {area:392} takes it at the end of the next guide"] = "{npc:461}, {object:2164}'de: sonraki rehberin sonunda {area:392}'teki {npc:6251} teslim alır",

	-- Step 80: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "{area:702}'e uç",
	-- {area:442} Auberdine
	["{area:442} flight master"] = "{area:442} uçuş ustası",

	-- Step 83: Riding at 40
	-- {quest:97074} Learning to Ride · {npc:4753} Jartsam · {zone:1457} Darnassus · {npc:4730} Lelanai · {area:17203} Stormwind Harbor · {area:442} Auberdine · {area:702} Rut'theran Village · {npc:4732} Randal Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97074}, as you train, then the mount quest at the stables beside the trainer. {npc:4753} teaches Night Elves in {zone:1457}, beside {npc:4730}'s sabers: the boat from {area:17203} to {area:442}, then the flight to {area:702}. Forever may let any race learn from any riding trainer (unconfirmed), such as {npc:4732} at {area:88} in {zone:1429}, but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin ve ilk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97074} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {npc:4753}, {zone:1457}'ta, {npc:4730}'nin saber'larının yanında Night Elf'lere eğitim verir: {area:17203}'dan {area:442}'e gemi, sonra {area:702}'e uçuş. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı), örneğin {zone:1429}'daki {area:88}'te {npc:4732}'dan, ama ücretsiz ilk bineği yalnızca kendi ırkının eğitmeni ve ahırı verir. Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- {quest:97074} Learning to Ride
	["{quest:97074}: take it as you train"] = "{quest:97074}: eğitim alırken bu görevi al",
	-- {npc:4730} Lelanai
	["{npc:4730}: other colours, 20g"] = "{npc:4730}: diğer renkler, 20 altın",

	-- Step 84: Learning to Ride to Lelanai
	-- {quest:97074} Learning to Ride · {npc:4730} Lelanai
	["{quest:97074} to {npc:4730}"] = "{quest:97074} görevini {npc:4730}'ye götür",
	-- {npc:4730} Lelanai · {quest:97074} Learning to Ride
	["{npc:4730} takes {quest:97074} once you have trained, then gives you your first saber for free through the next quest."] = "{npc:4730}, eğitimi aldıktan sonra {quest:97074} görevini teslim alır, sonra sıradaki görevle ilk saber'ını sana ücretsiz verir.",

	-- Step 85: Your free saber
	["Your free saber"] = "Ücretsiz saber'ın",
	-- {npc:4730} Lelanai · {quest:95511} Your First Feline Friend
	["{npc:4730}'s {quest:95511}: talk to each saber on show, then go back to {npc:4730} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:4730}'nin {quest:95511} görevi: sergilenen her saber ile konuş, sonra {npc:4730}'ye dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your saber"] = "saber'ını seç",

	-- Step 87: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "{area:442}'e uç",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "{area:702} uçuş ustası",

	-- Step 88: Boat to Stormwind Harbor
	-- {area:17203} Stormwind Harbor
	["Boat to {area:17203}"] = "{area:17203}'a giden gemi",

	-- Step 89: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "{area:42}'a uç",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 90: Darkshire
	-- {quest:1395} Supplies for Nethergarde · {zone:1435} Swamp of Sorrows · {area:1438} Nethergarde Keep
	["{quest:1395} is a 1-hour real-time crate timer: the {zone:1435} loop to {area:1438} takes under 30 minutes, so take it when heading straight through now (leave it if you plan to log off or detour)."] = "",
	-- {npc:5464} Watchmaster Sorigal
	["{npc:5464}, by the flight master"] = "{npc:5464}, uçuş ustasının yanında",
	-- {npc:5464} Watchmaster Sorigal · {quest:1395} Supplies for Nethergarde · {npc:5393} Quartermaster Lungertz
	["{npc:5464}: {quest:1395}, handed in at {npc:5393} after the swamp (1-hour crate)"] = "",

	-- Step 91: Dreaming Whelps
	-- plural, as words: Dreaming Whelps = {npc:741} Dreaming Whelp
	["Dreaming Whelps"] = "Dreaming Whelps",
	-- {npc:5476} Watcher Biggs · {npc:773} Krazek
	-- plural, as words: Adolescent Whelps = {npc:740} Adolescent Whelp · Dreaming Whelps = {npc:741} Dreaming Whelp
	["Adolescent Whelps (34-35) and Dreaming Whelps (35-36) flutter in the western swamp just south-west of {npc:5476}: gather ten Specks of Dream Dust for {npc:773}."] = "",

	-- Step 93: Misty Valley
	["The scroll lies in the marsh north of Biggs. The Swampwalkers north of it can drop Khadgar's essays."] = "Parşömen, Biggs'in kuzeyindeki bataklıkta. Onun kuzeyindeki Swampwalkers, Khadgar'ın denemelerini düşürebilir.",

	-- Step 94: Amaryllis Webb
	-- {npc:217412} Amaryllis Webb · {quest:93176} My Little Friends · {zone:1417} Arathi Highlands
	["{npc:217412}: {quest:93176}, from the {zone:1417} guide"] = "{npc:217412}: {zone:1417} rehberinde aldığın {quest:93176} görevi",

	-- Step 95: Watcher Biggs
	-- {npc:5476} Watcher Biggs
	["{npc:5476} stands by the road junction in the west of the swamp."] = "{npc:5476} bataklığın batısındaki yol kavşağının yanında durur.",

	-- Step 96: The sunken temple
	["The sunken temple"] = "Batık tapınak",
	-- {area:74} Pool of Tears
	-- plural, as words: Tangled Horrors = {npc:766} Tangled Horror
	["Head east; the Tangled Horrors along the way also drop the essays. Search the edge of the {area:74}, where the temple's ruins break the water."] = "Doğuya git; yoldaki Tangled Horrors da denemeleri düşürür. Tapınağın harabelerinin sudan yükseldiği {area:74}'in kenarını ara.",

	-- Step 97: Misty Reed Strand
	-- {item:6146} Sundried Driftwood
	-- plural, as words: Silt Crawlers = {npc:922} Silt Crawler · Monstrous Crawlers = {npc:1088} Monstrous Crawler
	["The Silt Crawlers (40-41) crowd the north end of the eastern shore, and {item:6146} washes up along the northern beach from 83.5,13.8 south to 90.9,27.4.\nCareful: the big Monstrous Crawlers (43-44) further south on the shore are over you: take the legs at the north end and pick up the driftwood along the northern beach loop."] = "",
	-- {item:5938} Pristine Crawler Leg
	-- plural, as words: Silt Crawlers = {npc:922} Silt Crawler
	["{item:5938}, from the Silt Crawlers"] = "{item:5938}, Silt Crawlers'dan",

	-- Step 98: Watcher Biggs
	-- {area:1438} Nethergarde Keep
	["for {area:1438}, just south of the swamp"] = "bataklığın hemen güneyindeki {area:1438} için",
	-- {quest:94929} Deliver the Second Shipment · {npc:257558} Demar Brant · {zone:2548} Riverglades
	["{quest:94929}: for {npc:257558} in {zone:2548} (keep it)"] = "",

	-- Step 99: Into the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Into the {zone:1419}"] = "{zone:1419} bölgesine gir",
	-- {zone:1419} Blasted Lands · {area:75} Stonard · {area:1438} Nethergarde Keep · {npc:5982} Black Slayer
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang
	["Follow the road south-east from Biggs to the pass into the {zone:1419}, keeping clear of {area:75}, the Horde town to the north-east.\nDown the pass, the road bends east to {area:1438}. Careful: {npc:5982} vultures (46) and Starving Snickerfangs (45) hunt in the dry hills south of the road: stay on it and keep moving."] = "Yolu izleyerek Biggs'ten güneydoğuya, {zone:1419} bölgesine açılan geçide git; kuzeydoğudaki Horde kasabası {area:75}'dan uzak dur.\nGeçitten inince yol doğuya, {area:1438}'e kıvrılır. Dikkat: yolun güneyindeki kurak tepelerde {npc:5982} akbabaları (46) ve Starving Snickerfangs (45) avlanır: yolda kal ve durmadan ilerle.",
	-- {zone:1419} Blasted Lands
	["The pass to the {zone:1419}"] = "{zone:1419} geçidi",
	-- {area:1438} Nethergarde Keep
	["The road to {area:1438}"] = "{area:1438} yolu",

	-- Step 100: Nethergarde Keep
	-- {npc:5385} Watcher Mahar Ba · {npc:5393} Quartermaster Lungertz
	["{npc:5385} is upstairs in the keep and {npc:5393} inside it; the gryphon master stands south of the keep."] = "{npc:5385} kalenin üst katında, {npc:5393} ise içinde; grifon ustası kalenin güneyinde durur.",
	-- {npc:5385} Watcher Mahar Ba
	["{npc:5385}, upstairs"] = "{npc:5385}, üst katta",

	-- Step 101: Fly to Refuge Pointe
	-- {area:320} Refuge Pointe
	["Fly to {area:320}"] = "",
	-- {area:320} Refuge Pointe · {zone:1417} Arathi Highlands · {area:327} Faldir's Cove · {area:35} Booty Bay
	["Fly north to {area:320} in {zone:1417} to sweep {area:327} mounted at level 41, then hearth back to {area:35}."] = "",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "{area:1438} uçuş ustası",

	-- Step 102: Faldir's Cove
	-- {area:320} Refuge Pointe
	["Head south-west from {area:320} along the coast to the goblins' cove; Lolo keeps watch on the rocks above it."] = "",

	-- Step 103: Phizzlethorpe
	["Phizzlethorpe"] = "Phizzlethorpe",
	["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "Profesöre tepeden yukarı, koyun üstündeki mağaraya kadar eşlik et ve o çalışırken onu koru. Orada iki 40. seviye su elementali ona pusu kurar ve Frost hasarına bağışıklar. Onları ondan uzakta, mağara ağzında tut: dövüş mağaranın içinde olursa çalışmak yerine savaşa katılır ve daha fazla elemental gelmeye devam eder.",

	-- Step 105: The Drowned Reef: kill these as you meet them
	-- {area:328} The Drowned Reef
	["{area:328}: kill these as you meet them"] = "{area:328}: karşına çıktıkça bunları öldür",
	["The two wrecks lie in the bay west of the cove. The charts and logs are inside them; the gems lie on the sea floor around them. Daggerspine naga (38-40) swim the whole bay.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "",
	-- {npc:2595} Daggerspine Raider
	["{npc:2595}, underwater"] = "{npc:2595}, su altında",
	-- {item:4492} Elven Gem
	["{item:4492}; underwater"] = "{item:4492}; su altında",
	-- {npc:2596} Daggerspine Sorceress
	["{npc:2596}, underwater"] = "{npc:2596}, su altında",
	-- {object:2709} Maiden's Folly Log
	["{object:2709}; underwater"] = "{object:2709}; su altında",
	-- {object:2707} Maiden's Folly Charts
	["{object:2707}; underwater"] = "{object:2707}; su altında",
	-- {object:2710} Spirit of Silverpine Log
	["{object:2710}; underwater"] = "{object:2710}; su altında",
	-- {object:2708} Spirit of Silverpine Charts
	["{object:2708}; underwater"] = "{object:2708}; su altında",

	-- Step 106: Faldir's Cove
	-- {npc:2487} Fleet Master Seahorn · {area:35} Booty Bay
	["For {npc:2487} in {area:35}, next via Hearthstone"] = "",

	-- Step 107: Booty Bay: Dream Dust in the Swamp
	-- {area:35} Booty Bay · {npc:773} Krazek · {item:11176} Dream Dust
	["Hearth back to {area:35} (your Hearthstone is still bound here) to hand in {npc:773}'s {item:11176}."] = "",
	-- {npc:773} Krazek · {area:2240} Mirage Raceway
	["{npc:773}'s next errand returns to {area:2240}: leave it."] = "",

	-- Step 108: Booty Bay: Sunken Treasure
	-- {area:35} Booty Bay · {quest:669} Sunken Treasure · {zone:1453} Stormwind
	["Hearth back to {area:35} (your Hearthstone is still bound here) if you have not already, hand in Seahorn's {quest:669} upstairs, then fly to {zone:1453}."] = "",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, top floor"] = "{npc:2487}, en üst katta",
	-- {npc:2487} Fleet Master Seahorn · {npc:2610} Shakes O'Breen · {area:327} Faldir's Cove
	["{npc:2487}: back to {npc:2610} in {area:327} (40-50/02-badlands, keep it)"] = "",

	-- Step 109: Stormwind
	-- {npc:5635} Falstad Wildhammer · {area:348} Aerie Peak
	["for {npc:5635} at {area:348}: keep it"] = "{area:348}'teki {npc:5635} için: görevi elinde tut",

	-- Step 110: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "{zone:1455}'a giden tram",

	-- Step 112: Roetten Stonehammer
	-- {npc:5637} Roetten Stonehammer · {object:32356} Hall of Explorers
	["{npc:5637} stands in the Reclaimers' hall by the {object:32356}."] = "",

	-- Step 114: Ironforge
	-- {zone:1453} Stormwind
	["{zone:1453} has no shaman trainer"] = "{zone:1453}'de Shaman eğitmeni yok",

	-- Step 116: Riding at 40
	-- {quest:97018} Learning to Ride · {npc:4772} Ultham Ironhorn · {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:1261} Veron Amberstill
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97018}, as you train, then the mount quest at the stables beside the trainer. {npc:4772} teaches Dwarves at {area:803}, east of {area:131} on the road to {zone:1432}, beside {npc:1261}'s rams. Forever may let any race learn from any riding trainer (unconfirmed), but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin ve ilk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97018} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {npc:4772}, {area:131}'un doğusunda, {zone:1432} yolunun üzerindeki {area:803} çiftliğinde, {npc:1261}'in koçlarının yanında Dwarf'lara eğitim verir. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı), ama ücretsiz ilk bineği yalnızca kendi ırkının eğitmeni ve ahırı verir. Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- {quest:97018} Learning to Ride
	["{quest:97018}: take it as you train"] = "{quest:97018}: eğitim alırken bu görevi al",
	-- {npc:1261} Veron Amberstill
	["{npc:1261}: other colours, 20g"] = "{npc:1261}: diğer renkler, 20 altın",

	-- Step 117: Learning to Ride to Veron Amberstill
	-- {quest:97018} Learning to Ride · {npc:1261} Veron Amberstill
	["{quest:97018} to {npc:1261}"] = "{quest:97018} görevini {npc:1261}'e götür",
	-- {npc:1261} Veron Amberstill · {quest:97018} Learning to Ride
	["{npc:1261} takes {quest:97018} once you have trained, then gives you your first ram for free through the next quest."] = "{npc:1261}, eğitimi aldıktan sonra {quest:97018} görevini teslim alır, sonra sıradaki görevle ilk koçunu sana ücretsiz verir.",

	-- Step 118: Your free ram
	["Your free ram"] = "Ücretsiz koçun",
	-- {npc:1261} Veron Amberstill · {quest:97017} Your First Riding Ram
	["{npc:1261}'s {quest:97017}: talk to each ram on show, then go back to {npc:1261} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:1261}'in {quest:97017} görevi: sergilenen her koç ile konuş, sonra {npc:1261}'e dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your ram"] = "koçunu seç",

	-- Step 120: Riding at 40
	-- {quest:97188} Learning to Ride · {npc:7954} Binjy Featherwhistle · {area:189} Steelgrill's Depot · {area:131} Kharanos · {npc:7955} Milli Featherwhistle
	["At 40 with 100 gold you can learn to ride, and your first mount is free: take the trainer's quest, {quest:97188}, as you train, then the mount quest at the stables beside the trainer. {npc:7954} teaches Gnomes at {area:189}, just east of {area:131}, beside {npc:7955}'s mechanostriders. Forever may let any race learn from any riding trainer (unconfirmed), but only your own race's trainer and stables give the free first mount. Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin ve ilk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97188} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {npc:7954}, {area:131}'un hemen doğusundaki {area:189}'da, {npc:7955}'ın mechanostrider'larının yanında Gnome'lara eğitim verir. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı), ama ücretsiz ilk bineği yalnızca kendi ırkının eğitmeni ve ahırı verir. Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- {quest:97188} Learning to Ride
	["{quest:97188}: take it as you train"] = "{quest:97188}: eğitim alırken bu görevi al",
	-- {npc:7955} Milli Featherwhistle
	["{npc:7955}: other colours, 20g"] = "{npc:7955}: diğer renkler, 20 altın",

	-- Step 121: Learning to Ride to Milli Featherwhistle
	-- {quest:97188} Learning to Ride · {npc:7955} Milli Featherwhistle
	["{quest:97188} to {npc:7955}"] = "{quest:97188} görevini {npc:7955}'a götür",
	-- {npc:7955} Milli Featherwhistle · {quest:97188} Learning to Ride
	["{npc:7955} takes {quest:97188} once you have trained, then gives you your first mechanostrider for free through the next quest."] = "{npc:7955}, eğitimi aldıktan sonra {quest:97188} görevini teslim alır, sonra sıradaki görevle ilk mechanostrider'ını sana ücretsiz verir.",

	-- Step 122: Your free mechanostrider
	["Your free mechanostrider"] = "Ücretsiz mechanostrider'ın",
	-- {npc:7955} Milli Featherwhistle · {quest:97046} Your First Mechanostrider
	["{npc:7955}'s {quest:97046}: talk to each mechanostrider on show, then go back to {npc:7955} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:7955}'ın {quest:97046} görevi: sergilenen her mechanostrider ile konuş, sonra {npc:7955}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your mechanostrider"] = "mechanostrider'ını seç",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["\"Sea Wolf\" MacKinley, on the top floor, offers {quest:2872} from level 40 (under 40, this guide's last {area:35} stop offers it again)."] = "En üst kattaki \"Sea Wolf\" MacKinley, 40. seviyeden itibaren {quest:2872} görevini verir (40'ın altındaysan bu rehberin son {area:35} durağında yeniden verir).",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. Skyborne learn it from {npc:265756}, the stablemaster and riding trainer at the {area:17684} in {area:16638} on Zephras Isle, who also sells the Galestriders: the skyboat to the isle leaves the north side of {area:279} about every five minutes. Collectibles, Mounts · Level 40 lists the Galestriders."] = "40. seviyede 100 altınla binicilik öğrenebilirsin; öğrenince bir binek de verilir. Skyborne bunu Zephras Isle'daki {area:16638}'da, {area:17684}'da ahır ustası ve binicilik eğitmeni olan {npc:265756}'dan öğrenir; Galestriders'ı da o satar: adaya giden gökgemisi yaklaşık beş dakikada bir {area:279}'ın kuzey tarafından kalkar. Koleksiyon, Binekler · Seviye 40 Galestriders'ı listeler.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4732} teaches Humans at {area:88} in eastern {zone:1429}, beside {npc:384}'s horses. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin; öğrenince bir binek de verilir. {npc:4732}, {zone:1429}'ın doğusundaki {area:88}'te, {npc:384}'ın atlarının yanında Human'lara eğitim verir. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı). Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4753} teaches Night Elves in {zone:1457}, beside {npc:4730}'s sabers: the boat from {area:17203} to {area:442}, then the flight to {area:702}. Forever may let any race learn from any riding trainer (unconfirmed), such as {npc:4732} at {area:88} in {zone:1429}. Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin; öğrenince bir binek de verilir. {npc:4753}, {zone:1457}'ta, {npc:4730}'nin saber'larının yanında Night Elf'lere eğitim verir: {area:17203}'dan {area:442}'e gemi, sonra {area:702}'e uçuş. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı), örneğin {zone:1429}'daki {area:88}'te {npc:4732}'dan. Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:4772} teaches Dwarves at {area:803}, east of {area:131} on the road to {zone:1432}, beside {npc:1261}'s rams. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin; öğrenince bir binek de verilir. {npc:4772}, {area:131}'un doğusunda, {zone:1432} yolunun üzerindeki {area:803} çiftliğinde, {npc:1261}'in koçlarının yanında Dwarf'lara eğitim verir. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı). Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- ["At 40 with 100 gold you can learn to ride, and learning it gives you a mount. {npc:7954} teaches Gnomes at {area:189}, just east of {area:131}, beside {npc:7955}'s mechanostriders. Forever may let any race learn from any riding trainer (unconfirmed). Collectibles, Mounts · Level 40 lists every colour."] = "40. seviyede 100 altınla binicilik öğrenebilirsin; öğrenince bir binek de verilir. {npc:7954}, {area:131}'un hemen doğusundaki {area:189}'da, {npc:7955}'ın mechanostrider'larının yanında Gnome'lara eğitim verir. Forever'da her ırk herhangi bir binicilik eğitmeninden öğrenebilir olabilir (doğrulanmadı). Koleksiyon, Binekler · Seviye 40 her rengi listeler.",
	-- ["Back down to town: Shaky stands at the tunnel mouth; {npc:2488} and MacKinley are on the top floor."] = "Kasabaya geri in: Shaky tünel ağzında durur; {npc:2488} ve MacKinley en üst katta.",
	-- ["East from the stalkers' slopes to the ruins of Zul'Mamwe: the Skullsplitter Mystics (39-40) in its northern half carry {npc:739}'s fetishes. Careful: the Witch Doctors, Berserkers and Headhunters (41-44) hold the ruins' southern half: stay north. Then north-west toward the coast: the Shadowmaw Panthers (37-38) prowl the jungle west of the ruins, often stealthed."] = "Stalker'ların yamaçlarından doğuya, Zul'Mamwe harabelerine git: kuzey yarısındaki Skullsplitter Mystics (39-40) {npc:739} için fetişleri taşır. Dikkat: Witch Doctors, Berserkers ve Headhunters (41-44) harabelerin güney yarısını tutar: kuzeyde kal. Sonra kuzeybatıya, kıyıya doğru git: Shadowmaw Panthers (37-38) harabelerin batısındaki ormanda, çoğu zaman gizlenmiş halde dolaşır.",
	-- ["Follow the road north-west out of Theramore to the watchtower at {area:503}. Mudrock Burrowers roam the marsh around it.\nIf {quest:1265} isn't done yet: {npc:4967} waits at the foot of the tower once you have looked around. Hand the quest in to him there, not in Theramore, and take his next errand on the spot."] = "Yolu izleyerek Theramore'dan kuzeybatıya, {area:503}'teki gözetleme kulesine git. Çevresindeki bataklıkta Mudrock Burrowers dolaşır.\n{quest:1265} henüz bitmediyse: etrafa baktıktan sonra {npc:4967} kulenin dibinde bekler. Görevi Theramore'da değil, orada ona teslim et ve sonraki işini hemen orada al.",
	-- ["Follow the road south to {area:35}."] = "Yolu izleyerek güneye, {area:35}'e git.",
	-- ["From the Bloodsail camp, climb into the Mistvale hills just east of it: the Elder Mistvale Gorillas (40) there drop the giblets."] = "Bloodsail kampından, hemen doğusundaki Mistvale tepelerine tırman: oradaki Elder Mistvale Gorillas (40) sakatatları düşürür.",
	-- ["Go on north-west to the bay on the north-west coast. The Giant Clams lie on its floor and hold the pearls; {npc:2624} swims among them and drops the {item:4034}."] = "Kuzeybatıya, kuzeybatı kıyısındaki koya devam et. Giant Clams koyun dibinde durur ve incileri taşır; {npc:2624} aralarında yüzer ve {item:4034} düşürür.",
	-- ["Head south from the compound to {area:37}. The Venture Co. Geologists in the shore camps carry the Tumbled Crystals; Venture Co. Agents (39) walk among them. Stay on the shore: stealthed Shadowmaw Panthers prowl the jungle south and east of the lake."] = "Yerleşkeden güneye, {area:37}'ye git. Kıyı kamplarındaki Venture Co. Geologists, Tumbled Crystals'ı taşır; aralarında Venture Co. Agents (39) dolaşır. Kıyıda kal: gölün güneyindeki ve doğusundaki ormanda gizlenmiş Shadowmaw Panthers dolaşır.",
	-- ["If you didn't take {quest:2872} on the earlier stop: \"Sea Wolf\" MacKinley, on the top floor."] = "Önceki durakta {quest:2872} görevini almadıysan: \"Sea Wolf\" MacKinley, en üst katta.",
	-- ["Seahorn's next errand goes back to Arathi: skip it."] = "Seahorn'un sonraki görevi Arathi'ye geri gidiyor: atla.",
	-- ["The Jungle Stalkers roam the slopes west of the mine."] = "Jungle Stalkers madenin batısındaki yamaçlarda dolaşır.",
	-- ["The Silt Crawlers (40-41) crowd the north end of the eastern shore, and the driftwood washes up along it from there.\nCareful: the big Monstrous Crawlers (43-44) further south on the shore are over you: take the legs at the north end and pick up the driftwood without pulling them."] = "Silt Crawlers (40-41) doğu kıyısının kuzey ucunda toplanır, sürüklenmiş odunlar da oradan itibaren kıyı boyunca karaya vurur.\nDikkat: kıyının daha güneyindeki büyük Monstrous Crawlers (43-44) senden yüksek: bacakları kuzey uçta topla ve odunları onları çekmeden al.",
	-- ["You missed this on the route's earlier visit here: take it now, before the Bloodsail camp. Its gorillas live on the hills just above the camp."] = "Rotanın buraya daha önceki uğrayışında bunu kaçırdın: şimdi, Bloodsail kampından önce al. Gorilleri kampın hemen üstündeki tepelerde yaşar.",
	-- ["{item:4611}; underwater"] = "{item:4611}; su altında",
	-- ["{npc:2487}, top floor: {quest:669}, if you did {area:327} with a group"] = "{npc:2487}, en üst kat: {area:327}'u grupla yaptıysan {quest:669}",
	-- ["{npc:5637} is in the Reclaimers' hall by the {object:32356}, {npc:2786} in the {object:32383}."] = "{npc:5637}, {object:32356} yanındaki Reclaimers salonunda, {npc:2786} ise {object:32383}'da.",
}
