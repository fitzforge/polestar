-- Turkish (trTR): the guide forever/alliance/06-ashenvale (forever/alliance/06-ashenvale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kerlonian Evershade
	-- {npc:11218} Kerlonian Evershade · {area:448} Grove of the Ancients · {area:442} Auberdine · {item:13536} Horn of Awakening · {zone:1439} Darkshore
	["{npc:11218} sleeps beside Arbal at the {area:448}, back north from the glaive (Druids: south along the road from {area:442}). His quest gives the {item:13536}, which wakes him, and he falls asleep again on the way south to his bag at the southern edge of {zone:1439}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "{npc:11218}, Glaive'den kuzeye geri dönünce {area:448}'ta Arbal'ın yanında uyur (Druid'ler: {area:442}'den yol boyunca güneye). Görevi sana onu uyandıran {item:13536} eşyasını verir; o da güneye, {zone:1439}'un güney ucundaki çantasına giderken yolda yine uyuyakalır.\nDikkat: Yol boyunca üçer yaratıktan oluşan senaryolu pusular saldırır.",
	-- {npc:11218} Kerlonian Evershade · {zone:1439} Darkshore · {npc:11219} Liladris Moonriver · {area:413} Maestra's Post
	["Escort {npc:11218} south along the road to his bag at the southern edge of {zone:1439}, then go on to {npc:11219} at {area:413}."] = "{npc:11218}'i yol boyunca güneye, {zone:1439}'un güney ucundaki çantasına kadar eskort et, sonra {area:413}'taki {npc:11219}'a git.",

	-- Step 4: Bathran's Haunt: kill these as you meet them
	-- {area:411} Bathran's Haunt
	["{area:411}: kill these as you meet them"] = "{area:411}: karşına çıktıkça bunları öldür",
	-- {area:411} Bathran's Haunt · {item:5366} Glowing Soul Gem
	["North of Maestra's Post, plant bundles lie around the ruins of {area:411}. Dark Strand cultists hold the ruins just south of them: any of them can drop the {item:5366}."] = "Maestra's Post'un kuzeyinde, {area:411} harabelerinin çevresinde bitki demetleri duruyor. Hemen güneylerindeki harabeleri Dark Strand tarikatçıları tutuyor: herhangi biri {item:5366} düşürebilir.",
	-- {quest:1010} Bathran's Hair
	["{quest:1010}, from the plant bundles"] = "{quest:1010}, bitki demetlerinden",

	-- Step 6: Astranaar
	-- {area:413} Maestra's Post · {npc:3845} Shindrell Swiftfire · {npc:4079} Sentinel Thenysil · {npc:3996} Faldreas Goeth'Shael · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3996} just east of them, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "{area:413}'tan gelen yol uçuş ustasının yanından girer: {npc:3845} ve {npc:4079} orada, {npc:3996} hemen doğularında, {npc:3691} handa, {npc:3894} de hanın ötesindeki binanın içinde.",
	-- {npc:3996} Faldreas Goeth'Shael · {npc:3994} Keeper Albagorm · {area:467} Stonetalon Peak
	["{npc:3996}: for {npc:3994} at {area:467}, at the end of the Stonetalon trip"] = "{npc:3996}: Stonetalon turunun sonunda, {area:467}'teki {npc:3994} için",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}, in the inn"] = "{npc:3691}, handa",
	-- {npc:3691} Raene Wolfrunner · {quest:990} Trek to Ashenvale · {area:442} Auberdine
	["{npc:3691}: {quest:990}, from {area:442}"] = "{npc:3691}: {area:442}'de alınan {quest:990} görevi",
	-- {npc:3691} Raene Wolfrunner · {npc:3987} Dal Bloodclaw
	["{npc:3691}: {npc:3987}, north of town, at the end of this visit"] = "{npc:3691}: kasabanın kuzeyindeki {npc:3987}, bu ziyaretin sonunda",
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside"] = "{npc:3894}, içeride",

	-- Step 7: Elune's Tear
	-- {area:415} Astranaar
	["The tears glow on the small isle east of {area:415}."] = "Gözyaşları {area:415}'ın doğusundaki küçük adacıkta parlıyor.",

	-- Step 8: Astranaar
	-- {area:415} Astranaar · {npc:3894} Pelturas Whitemoon
	["Back to {area:415} on the way to the west: {npc:3894} is inside the building beyond the inn."] = "Batıya giderken {area:415}'a geri dön: {npc:3894}, hanın ötesindeki binanın içinde.",

	-- Step 9: The Ruins of Stardust
	-- {area:415} Astranaar · {area:421} Mystral Lake
	-- plural, as words: Shadethicket Raincallers = {npc:3783} Shadethicket Raincaller
	["South-west from {area:415}: west of {area:421}, the stardust bushes grow among the ruins.\nCareful: Shadethicket Raincallers and Wood Shapers (22–24) stand among the bushes. Clear one bush at a time; don’t run through the camp."] = "{area:415}'dan güneybatıya: {area:421}'in batısında, harabelerin arasında yıldız tozuyla kaplı çalılar yetişiyor.\nDikkat: Çalıların arasında Shadethicket Raincallers ve Wood Shapers (22–24) duruyor. Çalıları tek tek temizle; kampın içinden koşarak geçme.",

	-- Step 10: Ilkrud Magthrull
	-- {area:418} The Ruins of Stardust · {area:417} Fire Scar Shrine · {npc:3664} Ilkrud Magthrull
	["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Careful: two Felslayers (22-23) stand right beside {npc:3664} (24), a caster who summons voidwalkers once he is below half health. Pull the Felslayers away one at a time first, then interrupt {npc:3664} or kill him fast. If your class struggles at this level, bring a friend."] = "",

	-- Step 11: Shrine of Aessina
	-- {area:417} Fire Scar Shrine · {npc:3585} Therysil · {area:416} Shrine of Aessina
	["North of the {area:417}, {npc:3585} waits at the {area:416}."] = "{area:417}'ın kuzeyinde, {npc:3585} {area:416}'da bekliyor.",

	-- Step 12: Teronis' Corpse
	-- {area:441} Lake Falathim · {item:5463} Glowing Gem
	["North again to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "Yine kuzeye, {area:441} kıyısına git. Teronis, Saltspittle murloc'larının arasında yatıyor; herhangi bir murloc {item:5463} düşürebilir.",

	-- Step 13: Maestra's Post
	-- {area:413} Maestra's Post
	["North-east from the lake to {area:413}."] = "Gölden kuzeydoğuya, {area:413}'a git.",
	-- {npc:3663} Delgren the Purifier · {zone:1440} Ashenvale
	["{npc:3663}: its circles are for your next {zone:1440} visit, at about 30"] = "{npc:3663}: görevindeki çemberler, yaklaşık 30. seviyedeki bir sonraki {zone:1440} ziyaretin için",

	-- Step 14: The Zoram Strand
	-- {area:413} Maestra's Post · {area:414} Zoram Strand · {npc:3846} Talen
	["West from {area:413} to the coast, then north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "{area:413}'tan batıya, kıyıya, sonra kuzeye, {area:414}'e git. {npc:3846} sahilde kamp kurmuş; kıyı Wrathtail naga'larıyla dolu.",
	-- {item:5424} Ancient Statuette
	["{item:5424}, in the ruins on the shore"] = "{item:5424}, kıyıdaki harabelerde",
	-- {item:5490} Wrathtail Head
	["{item:5490}: any Wrathtail naga on the strand"] = "{item:5490}: sahildeki herhangi bir Wrathtail naga",

	-- Step 16: Ruuzel
	-- {quest:1009} Ruuzel · {area:414} Zoram Strand
	["{quest:1009} and his Wrathtail guards stand on the small islet just off the northern tip of the {area:414}: swim across to it."] = "{quest:1009} ve Wrathtail muhafızları, {area:414}'in kuzey ucunun hemen açığındaki küçük adacıkta duruyor: yüzerek karşıya geç.",

	-- Step 17: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {npc:4787} Argent Guard Thaelrid · {zone:1457} Darnassus
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. The way in is the sunken ruins at the north end of the strand: go down the stairs into the pit, swim through the tunnels under the wall, past the blue crystals, to the portal.\nInside: the naga and the satyrs drop the Corrupted Brain Stems for Gershala. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, has a quest for {zone:1457}, which this route leaves to the Dungeons page."] = "{area:2797}, yaklaşık 22-30. seviyeler için beş kişilik bir grup zindanıdır; zindanın tamamı yaklaşık bir saat sürer. Giriş, sahilin kuzey ucundaki batık harabelerde: merdivenlerden çukura in, duvarın altındaki tünellerden, mavi kristallerin yanından geçerek portala kadar yüz.\nİçeride: naga'lar ve satyr'lar Gershala için Corrupted Brain Stems düşürür. Ghamoo-ra'nın odasından açılan su altındaki bir yan odada, kamp ateşinin yanındaki {npc:4787}'in {zone:1457} için bir görevi var; bu rota onu Zindanlar sayfasına bırakıyor.",
	-- {quest:1275} Researching the Corruption
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{quest:1275}: Corrupted Brain Stems"] = "{quest:1275}: Corrupted Brain Stems",

	-- Step 19: Astranaar
	-- {area:415} Astranaar · {area:414} Zoram Strand · {npc:3845} Shindrell Swiftfire · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["Hearth to {area:415}, where your hearthstone is bound, or follow the road east from the {area:414}: {npc:3845} stands by the flight master, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "Hearthstone'unun bağlı olduğu {area:415}'a Hearthstone ile dön ya da {area:414}'den doğuya giden yolu izle: {npc:3845} uçuş ustasının yanında, {npc:3691} handa, {npc:3894} de hanın ötesindeki binanın içinde.",
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845}: the Pridewings, on the way north through Stonetalon"] = "{npc:3845}: Pridewing'ler, Stonetalon'dan kuzeye giderken",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}: the Foulweald, after Stonetalon"] = "{npc:3691}: Foulweald, Stonetalon'dan sonra",

	-- Step 20: Stonetalon Mountains
	-- {area:421} Mystral Lake · {area:1276} Talondeep Path · {area:461} Windshear Crag · {area:2160} Windshear Mine
	["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}, north of the {area:2160}."] = "{area:421}'i geçip güneye, {area:1276} tüneline gir; tünel Stonetalon'daki {area:461}'e, {area:2160}'ın kuzeyine çıkar.",

	-- Step 21: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} at the east end of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "{npc:4276}'i savunmak bu seviyede tek başına zor: grup kurman önerilir, birlikte yapacak oyuncular ara. Yalnızsan atla.\n{npc:4276}, kayalığın doğu ucundaki {area:2160}'ın dibinde, madenin kobold'larının (19-23. seviye) ötesinde kazı yapıyor. Onunla konuş, sonra kazarken onu beş dakika hayatta tut: dalgalar halinde bir düzine ya da daha fazla kobold ona saldırır, önce yakın dövüşçüler, sonra büyücüler; madenin kendi kobold'ları da yeniden doğup savaşa katılır. Ölürse görev başarısız olur.",
	["Below ground"] = "Yer altında",
	-- {npc:4276} Piznik
	["Keep {npc:4276} alive while he mines, below ground"] = "Yer altında kazı yaparken {npc:4276}'i hayatta tut",

	-- Step 22: Windshear Crag
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle · {area:1076} Webwinder Path
	["{npc:4080} and {npc:4077} camp on the {area:1076}, south-west of the mine."] = "{npc:4080} ve {npc:4077}, madenin güneybatısında, {area:1076} üzerinde kamp kurmuş.",

	-- Step 23: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle
	["His hut stands just north of {npc:4080} and {npc:4077}."] = "Kulübesi {npc:4080} ve {npc:4077}'ın hemen kuzeyinde.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, içeride",

	-- Step 24: Ziz Fizziks
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}, içeride",

	-- Step 25: Windshear Crag: kill these as you meet them
	-- {area:461} Windshear Crag
	["{area:461}: kill these as you meet them"] = "{area:461}: karşına çıktıkça bunları öldür",
	-- {area:461} Windshear Crag
	["The Venture Co. clear the forest of {area:461}. Loggers and Deforesters work all over it; the Operators run the shredders and one carries the blueprints."] = "Venture Co., {area:461}'in ormanını temizliyor. Loggers ve Deforesters her yerde çalışıyor; Operators shredder'ları kullanıyor ve içlerinden biri planları taşıyor.",

	-- Step 26: Webwinder Path
	["Inside"] = "İçeride",

	-- Step 27: Night Elf Courier
	-- {area:1076} Webwinder Path · {npc:16458} Innkeeper Faralia · {area:467} Stonetalon Peak
	["West from the {area:1076} along the road, past the Pridewing slopes: the courier waits by the road on their west side. His supplies drop from the Pridewings, and {npc:16458} at {area:467}, at the end of the road north, takes them."] = "{area:1076}'tan yol boyunca batıya, Pridewing yamaçlarını geç: kurye yamaçların batı tarafında, yolun kenarında bekliyor. Malzemeleri Pridewing'lerden düşer; bunları kuzeye giden yolun sonunda, {area:467}'teki {npc:16458} teslim alır.",

	-- Step 28: The Pridewings
	["The Pridewings"] = "Pridewing'ler",
	-- {npc:5928} Sorrow Wing
	-- plural, as words: Pridewing Wyverns = {npc:4012} Pridewing Wyvern
	["Pridewing Wyverns (21-22) and Consorts (22-23) nest on the slopes either side of the road, Skyhunters (23-24) a little further north-east. Any of them drops the venom sacs and the courier's supplies: start with the Consorts right beside the courier and work back along the road.\nCareful: {npc:5928}, a rare elite wyvern (27), flies over the Pridewing slopes and the road north: leave it alone."] = "Pridewing Wyverns (21-22) ve Consorts (22-23) yolun iki yanındaki yamaçlarda yuvalanır, Skyhunters (23-24) biraz daha kuzeydoğuda. Hepsi zehir keselerini ve kuryenin malzemelerini düşürür: kuryenin hemen yanındaki Consorts ile başla ve yol boyunca geriye doğru ilerle.\nDikkat: Nadir elit bir wyvern olan {npc:5928} (27), Pridewing yamaçlarının ve kuzeye giden yolun üzerinde uçar: ona bulaşma.",

	-- Step 29: Stonetalon Peak
	-- {area:467} Stonetalon Peak · {npc:3994} Keeper Albagorm · {npc:16458} Innkeeper Faralia
	["North along the road to {area:467}: {npc:3994} stands by the flight master, {npc:16458} in the inn just west of them."] = "Yol boyunca kuzeye, {area:467}'e: {npc:3994} uçuş ustasının yanında, {npc:16458} de onların hemen batısındaki handa.",
	-- {quest:1057} Reclaiming the Charred Vale · {zone:1443} Desolace
	["{quest:1057}: cleared on the {zone:1443} guide's pass through the vale"] = "",
	-- {npc:16458} Innkeeper Faralia
	["{npc:16458}, in the inn"] = "{npc:16458}, handa",

	-- Step 30: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}'a uç",
	-- {area:467} Stonetalon Peak
	["{area:467} flight master"] = "{area:467} uçuş ustası",

	-- Step 31: Shindrell Swiftfire
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845} stands by the flight master where you land."] = "{npc:3845}, indiğin yerde, uçuş ustasının yanında duruyor.",

	-- Step 32: The Foulweald
	["The Foulweald"] = "Foulweald",
	-- {area:415} Astranaar
	["South-east from {area:415}, south of the road: the Foulweald furbolgs live in the woods. The Den Watcher and the Ursas guard the den at its north-west corner.\nCareful: The Den Watcher and the Ursas (24-25) stand together at the den: pull them one at a time."] = "{area:415}'dan güneydoğuya, yolun güneyine: Foulweald furbolg'ları ormanda yaşar. Ormanın kuzeybatı köşesindeki ini Den Watcher ve Ursas korur.\nDikkat: Den Watcher ve Ursas (24-25) inde birlikte duruyor: onları tek tek çek.",

	-- Step 33: Gleaming Crescent Pendant
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	-- plural, as words: Shadethicket Bark Rippers = {npc:3784} Shadethicket Bark Ripper
	["South-east of the Foulweald, the {object:669176} lies in the grass: {npc:3961}, in {area:415}'s inn, takes it.\nCareful: two Shadethicket Bark Rippers (26-27) stand within a few steps of it: pull them one at a time before you pick it up."] = "Foulweald'in güneydoğusunda {object:669176} çimenlerin arasında duruyor: onu {area:415}'daki handa bulunan {npc:3961} alır.\nDikkat: Birkaç adım ötesinde iki Shadethicket Bark Ripper (26-27) duruyor: almadan önce onları tek tek çek.",
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}: {area:415}'daki {npc:3961} için",

	-- Step 34: Mystral Lake
	-- {npc:3885} Sentinel Velene Starstrike · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:12759} Tideress
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["{npc:3885} is at the {area:420} on the east shore of {area:421}, where Befouled Water Elementals (23-25) wade. {npc:12759}, a level 27 water elemental, walks the west shore among them."] = "{npc:3885}, {area:421}'in doğu kıyısındaki {area:420}'da durur; gölde Befouled Water Elemental'lar (23-25) dolaşır. 27. seviye bir su elementali olan {npc:12759}, onların arasında batı kıyısında dolaşır.",
	["Underwater"] = "Su altında",
	-- {item:5456} Divining Scroll
	-- plural, as words: Intact Elemental Bracers = {item:12220} Intact Elemental Bracer
	["Kill the elementals for 5 Intact Elemental Bracers, then use the {item:5456}"] = "5 Intact Elemental Bracer için elementalleri öldür, sonra {item:5456} kullan",

	-- Step 35: Dal Bloodclaw
	-- {area:421} Mystral Lake · {area:415} Astranaar · {npc:3987} Dal Bloodclaw
	["North from {area:421}, past {area:415}'s east side, to the Thistlefur camp: {npc:3987} leads the furbolgs there. Then south to {area:415}.\nCareful: Dal is level 25, and the furbolgs near him usually join in when he is pulled. Kill the ones along his path first so you fight him alone."] = "{area:421}'ten kuzeye, {area:415}'ın doğu tarafından geçerek Thistlefur kampına git: oradaki furbolg'ların lideri {npc:3987}. Sonra güneye, {area:415}'a dön.\nDikkat: Dal 25. seviyede ve onu çektiğinde yakınındaki furbolg'lar genelde savaşa katılır. Onunla tek başına dövüşmek için önce yolunun üzerindekileri öldür.",

	-- Step 36: Astranaar
	-- {npc:3987} Dal Bloodclaw · {area:415} Astranaar · {npc:3691} Raene Wolfrunner · {npc:3961} Maliynn
	["South from {npc:3987}'s camp to {area:415}: {npc:3691} and {npc:3961} are in the inn, the flight master at the west end."] = "{npc:3987}'nun kampından güneye, {area:415}'a: {npc:3691} ve {npc:3961} handa, uçuş ustası batı ucunda.",
	-- {npc:3961} Maliynn
	["{npc:3961}, in the inn"] = "{npc:3961}, handa",

	-- Step 37: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "{area:442}'e uç",
	-- {area:415} Astranaar
	["{area:415} flight master"] = "{area:415} uçuş ustası",

	-- Step 38: Terenthis
	-- {npc:3693} Terenthis · {quest:990} Trek to Ashenvale · {npc:3694} Sentinel Selarin
	["{npc:3693} stands by the flight master, at the east end of the main street. No {quest:990} yet? Give it a minute after the hand-in: {npc:3694} comes to {npc:3693}'s side shortly after Volcor's escort is handed in. Changing layer can also find her. Then back west to the dock."] = "{npc:3693}, ana caddenin doğu ucunda, uçuş ustasının yanında duruyor. Hâlâ {quest:990} görevi yok mu? Teslimden sonra bir dakika bekle: Volcor'un eskortu teslim edildikten kısa süre sonra {npc:3694}, {npc:3693}'in yanına gelir. Katman (layer) değiştirmek de onu bulmanı sağlayabilir. Sonra batıya, iskeleye geri dön.",
	-- {npc:3693} Terenthis · {zone:1439} Darkshore
	["{npc:3693}: Volcor's escort from the end of {zone:1439}"] = "{npc:3693}: {zone:1439}'un sonundaki Volcor eskortu",
	-- {npc:3694} Sentinel Selarin · {quest:990} Trek to Ashenvale · {npc:3691} Raene Wolfrunner · {area:415} Astranaar · {zone:1440} Ashenvale
	["{npc:3694}, once she comes: {quest:990}, for {npc:3691} in {area:415} on your next {zone:1440} visit"] = "{npc:3694}, geldiğinde: {quest:990}, bir sonraki {zone:1440} ziyaretinde {area:415}'daki {npc:3691} için",

	-- Step 39: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "{area:150}'a giden gemi",

	-- Step 40: To Menethil Harbor
	-- {area:150} Menethil Harbor
	["To {area:150}"] = "{area:150}'a",

	-- Step 41: Menethil Harbor
	-- {npc:1242} Karl Boran · {npc:2094} James Halloran · {npc:2086} Valstag Ironjaw · {npc:1239} First Mate Fitzsimmons · {npc:1480} Caitlin Grassman · {npc:2111} Sida · {npc:2096} Tarrel Rockweaver
	["Off the boat, walk up the pier: {npc:1242} on the pier, {npc:2094} by the docks to the north, {npc:2086} in the keep, the inn ({npc:1239}) east of it with {npc:1480} and {npc:2111} beside it, {npc:2096} by the north gate on the way out east."] = "Gemiden in, iskele boyunca yürü: {npc:1242} iskelede, {npc:2094} kuzeydeki rıhtımların yanında, {npc:2086} kalede, han ({npc:1239}) kalenin doğusunda ve yanında {npc:1480} ile {npc:2111}, {npc:2096} de doğuya çıkış yolunda, kuzey kapısının yanında.",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier north of the inn"] = "{npc:1242}, hanın kuzeyindeki iskelede",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, by the keep; inside"] = "{npc:2086}, kalenin yanında; içeride",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}, in the inn"] = "{npc:1239}, handa",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}: a flagon of the inn's mead"] = "{npc:1239}: handan bir kupa bal şarabı",
	-- {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{item:2594}, from {npc:1464}"] = "{item:2594}, {npc:1464}'ten",
	-- {npc:1239} First Mate Fitzsimmons · {zone:1437} Wetlands
	["{npc:1239}: the Cursed Crew is for your next {zone:1437} visit, at about 29"] = "{npc:1239}: Cursed Crew, yaklaşık 29. seviyedeki bir sonraki {zone:1437} ziyaretin için",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}: he won't offer 305 while you carry it"] = "{npc:2096}: o eşya sendeyken 305'i vermez",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}, by the north gate"] = "{npc:2096}, kuzey kapısının yanında",

	-- Step 42: Spoils of War
	-- {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	["Timber and iron piles lie around the keep and along the harbor's walls. Careful: {npc:270589}, a level 31 elite, roams the {zone:1437}' shores and roads: if it comes by, give it room."] = "Kalenin çevresinde ve limanın duvarları boyunca kereste ve demir yığınları var. Dikkat: 31. seviye elit {npc:270589}, {zone:1437} kıyılarında ve yollarında dolaşıyor: yanına gelirse ondan uzaklaş.",

	-- Step 43: Bluegill Marsh
	-- {npc:1259} Gobbler
	-- plural, as words: Bluegill Murlocs = {npc:1024} Bluegill Murloc
	["Follow the coast north out of Menethil. Bluegill Murlocs fill the marsh; {npc:1259} walks with a pack in the middle of it."] = "Menethil'den çıkıp kıyı boyunca kuzeye git. Bataklık Bluegill Murlocs ile dolu; {npc:1259} bataklığın ortasında bir sürüyle dolaşıyor.",

	-- Step 44: Young crocolisks
	["Young crocolisks"] = "Genç crocolisk'ler",
	-- {zone:1437} Wetlands
	-- plural, as words: Young Wetlands Crocolisks = {npc:1417} Young Wetlands Crocolisk
	["From the marsh head east across the {zone:1437}. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "Bataklıktan {zone:1437} boyunca doğuya git. Kazı alanının kuzeyindeki gölcüklerde Young Wetlands Crocolisks pusuda bekliyor.",

	-- Step 45: Whelgar's Excavation Site
	["The excavation site sits on the hill south of the road."] = "Kazı alanı yolun güneyindeki tepede.",
	-- {npc:1076} Merrin Rockweaver
	["{npc:1076}, below ground"] = "{npc:1076}, yer altında",

	-- Step 46: The raptor hills
	["The raptor hills"] = "Raptor tepeleri",
	-- {npc:1021} Mottled Screecher
	-- plural, as words: Mottled Raptors = {npc:1020} Mottled Raptor · Mottled Screechers = {npc:1021} Mottled Screecher
	["Mottled Raptors and Screechers roam the hills west of the excavation site.\nCareful: Once a {npc:1021} drops to 30% health, it calls for help from creatures within 20 yd. Mottled Screechers frequently come in packs of three, and raptors summoned by their calls for help may also join the fight."] = "Mottled Raptors ve Screechers kazı alanının batısındaki tepelerde dolaşır.\nDikkat: Bir {npc:1021} canı %30'a düşünce 20 yd içindeki yaratıkları yardıma çağırır. Mottled Screechers sık sık üçlü gruplar halinde gelir; yardım çağrılarıyla gelen raptor'lar da savaşa katılabilir.",
	-- {npc:1021} Mottled Screecher · {npc:270589} Nightveiled Rotheap
	["{npc:1021}; careful: {npc:270589}, a level 31 elite, roams these hills"] = "{npc:1021}; dikkat: 31. seviye elit {npc:270589} bu tepelerde dolaşıyor",

	-- Step 47: Ormer Ironbraid
	-- {npc:1078} Ormer Ironbraid · {zone:1437} Wetlands
	["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 29"] = "{npc:1078}: kazının batısındaki vadide bulunan daha büyük raptor'lar, yaklaşık 29. seviyedeki bir sonraki {zone:1437} ziyaretin için",

	-- Step 48: The Green Belt
	-- {npc:2093} Einar Stonegrip · {npc:1244} Rethiel the Greenwarden
	["{npc:2093} camps by the road; {npc:1244} stands farther east, by the river."] = "{npc:2093} yolun kenarında kamp kurmuş; {npc:1244} daha doğuda, nehrin yanında duruyor.",

	-- Step 49: Thelgen Rock
	-- {area:1021} Thelgen Rock
	-- plural, as words: Cave Stalkers = {npc:4040} Cave Stalker · Leech Stalkers = {npc:1111} Leech Stalker · Highland Lurkers = {npc:260804} Highland Lurker
	["Cave Stalkers and Leech Stalkers fill {area:1021}, the cave south-east of the excavation site. Careful: Highland Lurkers and Horrors, level 28 elites, walk the same cave among them: pull the stalkers one at a time and keep clear of the elites."] = "Kazı alanının güneydoğusundaki mağara olan {area:1021}, Cave Stalkers ve Leech Stalkers ile dolu. Dikkat: 28. seviye elitler olan Highland Lurkers ve Horrors da aynı mağarada aralarında dolaşıyor: stalker'ları tek tek çek ve elitlerden uzak dur.",

	-- Step 50: The Mosshide gnolls
	["The Mosshide gnolls"] = "Mosshide gnoll'ları",
	-- {area:1025} The Green Belt
	-- plural, as words: Mosshide Gnolls = {npc:1007} Mosshide Gnoll
	["Mosshide Gnolls and Mongrels hold the hills south-east of the {area:1025}."] = "Mosshide Gnolls ve Mongrels, {area:1025}'in güneydoğusundaki tepeleri tutuyor.",

	-- Step 51: Rethiel the Greenwarden
	-- {area:309} Ironbeard's Tomb · {npc:1244} Rethiel the Greenwarden · {zone:1437} Wetlands
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["Its flint comes from the Mosshide Fenrunners on the way to {area:309}; {npc:1244} takes it on your next {zone:1437} visit"] = "Çakmaktaşını {area:309}'a giderken Mosshide Fenrunners düşürür; {npc:1244} bir sonraki {zone:1437} ziyaretinde teslim alır",

	-- Step 52: Ironbeard's Tomb
	-- {npc:1244} Rethiel the Greenwarden · {area:309} Ironbeard's Tomb · {area:205} Dun Modr · {item:3349} Sida's Bag · {area:1025} The Green Belt
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner · Monstrous Oozes = {npc:1033} Monstrous Ooze · Crimson Oozes = {npc:1031} Crimson Ooze · Maddened Rotclaws = {npc:271334} Maddened Rotclaw · Mosshide Brutes = {npc:1012} Mosshide Brute
	["North-west from {npc:1244}: the Mosshide Fenrunners and Trappers (22-24) along the river south-west of {area:309} drop flint, almost every one. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Careful: Black and Crimson Oozes also drop {item:3349}. Pull those instead of fighting the larger Monstrous Oozes (25–26).\nCareful: Maddened Rotclaws (25-26) roam the {area:1025} around {npc:1244} and north of him: cross it to the river and don't hunt the flint there. Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp."] = "{npc:1244}'dan kuzeybatıya: {area:309}'un güneybatısında, nehir boyunca duran Mosshide Fenrunners ve Trappers'ın (22-24) neredeyse hepsi çakmaktaşı düşürür. {area:309}, {area:205} yolunun hemen batısında ve Einar'ın kampının kuzeyinde; içi Black, Crimson ve Monstrous Oozes ile dolu. Dikkat: Black ve Crimson Oozes {item:3349} de düşürür. Daha büyük Monstrous Oozes (25–26) ile dövüşmek yerine onları çek.\nDikkat: Maddened Rotclaws (25-26), {npc:1244}'ın çevresinde ve kuzeyinde, {area:1025} boyunca dolaşıyor: oradan nehre doğru geç ve çakmaktaşını orada avlama. Mosshide Brutes, Mystics ve Alphas (24-27) Fenrunner kampının kuzeybatısındaki tepeleri tutuyor.",
	-- {item:2611} Crude Flint
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["{item:2611}: the Mosshide Fenrunners and Trappers by the river"] = "{item:2611}: nehir kenarındaki Mosshide Fenrunners ve Trappers",

	-- Step 53: Menethil
	["Menethil"] = "Menethil",
	-- {area:150} Menethil Harbor · {area:2104} Deepwater Tavern · {npc:2096} Tarrel Rockweaver · {npc:2111} Sida · {npc:1480} Caitlin Grassman · {npc:2086} Valstag Ironjaw · {npc:2094} James Halloran · {npc:1242} Karl Boran
	["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road into Menethil: {npc:2096} by the road in at the north gate, {npc:2111} and {npc:1480} at the inn, {npc:2086} in the keep, {npc:2094} on the west side by the docks, {npc:1242} on the pier north of the inn."] = "Hearthstone'unu {area:2104}'a bağladıysan Hearthstone ile {area:150}'a dön ya da yol boyunca batıya yürüyerek Menethil'e gir: {npc:2096} kuzey kapısından giren yolun yanında, {npc:2111} ve {npc:1480} handa, {npc:2086} kalede, {npc:2094} batı tarafında rıhtımların yanında, {npc:1242} de hanın kuzeyindeki iskelede.",
	-- {npc:1480} Caitlin Grassman
	["{npc:1480}, inside"] = "{npc:1480}, içeride",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, in the keep"] = "{npc:2086}, kalede",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier"] = "{npc:1242}, iskelede",

	-- Step 54: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "{area:1537}'a uç",
	-- {npc:1571} Shellei Brondir
	["{npc:1571} is the flight master by Menethil's inn: you have both flight paths since your first trip east."] = "{npc:1571}, Menethil'in hanının yanındaki uçuş ustası: ilk doğu yolculuğundan beri iki uçuş noktasına da sahipsin.",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "{area:150} uçuş ustası",

	-- Step 55: Ironforge
	-- {object:32372} Great Forge · {npc:4081} Lomac Gearstrip · {object:171524} Tinker Town · {area:2257} Deeprun Tram
	["The gryphons land in the {object:32372}. {npc:4081} stands in {object:171524}, east of it, by the {area:2257}."] = "Grifonlar {object:32372}'a iner. {npc:4081}, onun doğusundaki {object:171524}'da, {area:2257}'in yanında duruyor.",
	-- {item:4371} Bronze Tube · {area:42} Darkshire · {npc:5175} Gearcutter Cogspinner · {npc:4081} Lomac Gearstrip
	["{item:4371}, for Look to the Stars in {area:42}: {npc:5175}, beside {npc:4081}, sometimes has one"] = "{item:4371}, {area:42}'daki Look to the Stars görevi için: {npc:4081}'in yanındaki {npc:5175}'da bazen bir tane bulunur",
	-- {item:5352} Book: The Powers Below · {zone:1439} Darkshore · {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["Only with {item:5352} from {zone:1439}: {npc:2786}, the {object:32383}"] = "Yalnızca {zone:1439}'dan gelen {item:5352} sendeyse: {npc:2786}, {object:32383}",

	-- Step 56: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Hazır buradayken: {npc:11865}'den {spell:197} öğren ({object:32359}, 10 gümüş); iki elli silahlar Warrior'ı en hızlı seviye atlatır.",

	-- Step 57: Buliwyf Stonehand
	-- {spell:199} Two-Handed Maces · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:199} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "Hazır buradayken: {npc:11865}'den {spell:199} öğren ({object:32359}, 10 gümüş); iki elli silahlar Warrior'ı en hızlı seviye atlatır.",

	-- Step 58: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Paladin fastest."] = "Hazır buradayken: {npc:11865}'den {spell:197} öğren ({object:32359}, 10 gümüş); iki elli silahlar Paladin'i en hızlı seviye atlatır.",

	-- Step 59: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "{zone:1453}'e giden tram",

	-- Step 60: Sprite Jumpsprocket
	-- {quest:92748} Explosive Consultation · {zone:1432} Loch Modan · {object:28027} Dwarven District · {npc:11026} Sprite Jumpsprocket
	["Still carrying {quest:92748} (you used your Hearthstone at the end of {zone:1432})? The tram comes in at the {object:28027}, where {npc:11026} stands."] = "{quest:92748} görevi hâlâ sende mi ({zone:1432}'ın sonunda Hearthstone'unu kullandığın için)? Tram, {object:28027}'e gelir; {npc:11026} orada durur.",

	-- Step 61: Baros Alexston
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {zone:1432} Loch Modan
	["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of the {zone:1432} guide; this is for a character still carrying it.)"] = "Tram {object:28027}'e gelir; batıya, {object:2098}'e yürü: {npc:1646} meydanın doğu tarafında duruyor. (Rota onun mektubunu {zone:1432} rehberinin sonunda teslim ediyor; bu adım mektup hâlâ üzerinde olan karakterler için.)",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}: {area:442}'den Thundris'in mektubu",
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine · {zone:1437} Wetlands
	["For {npc:3649}, back in {area:442} (the {zone:1437} guide)"] = "{area:442}'e döndüğünde oradaki {npc:3649} için ({zone:1437} rehberi)",

	-- Step 62: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "Thundris'in mektubu zaten {npc:1646}'da: cevabı {object:2098} meydanının doğu tarafında bekliyor.",

	-- Step 63: Cathedral Square
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:376} High Priestess Laurena
	["The tram comes in at the {object:28027}; walk west to the {object:2098}. {npc:376} is in the Cathedral of Light."] = "Tram {object:28027}'e gelir; batıya, {object:2098}'e yürü. {npc:376}, Cathedral of Light'ta.",
	-- {npc:376} High Priestess Laurena · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["{npc:376}: {npc:11406} in {zone:1455} takes it, later"] = "{npc:376}: bunu daha sonra {zone:1455}'daki {npc:11406} teslim alır",
	-- {npc:376} High Priestess Laurena · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["{npc:376}: {npc:258785} in {zone:1455} takes it, later"] = "{npc:376}: bunu daha sonra {zone:1455}'daki {npc:258785} teslim alır",
	-- {npc:376} High Priestess Laurena · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:376}: {npc:11401} in {zone:1457} takes it, later"] = "{npc:376}: bunu daha sonra {zone:1457}'taki {npc:11401} teslim alır",

	-- Step 64: Master Mathias Shaw
	-- {object:2100} Old Town
	["Mathias Shaw is at SI:7 in {object:2100}, south of the Keep."] = "Mathias Shaw, Keep'in güneyindeki {object:2100}'da, SI:7'de.",
	-- {npc:332} Master Mathias Shaw · {npc:7024} Agent Kearnen · {zone:1436} Westfall · {zone:1431} Duskwood
	["{npc:332}: {npc:7024} in {zone:1436} takes it, at the end of {zone:1431}'s second loop"] = "{npc:332}: bunu {zone:1431}'un ikinci turunun sonunda {zone:1436}'daki {npc:7024} teslim alır",

	-- Step 65: Collin Mauren
	-- {object:2164} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{object:2164} is in the {object:2101}. Warlocks: {npc:6122} is in its cellar."] = "{object:2164}, {object:2101}'da. Warlock'lar: {npc:6122} onun mahzeninde.",
	-- {npc:6122} Gakin the Darkbinder · {npc:6244} Takar the Seer · {zone:1413} Barrens
	["{npc:6122}: {npc:6244} in the {zone:1413} takes it, later"] = "{npc:6122}: bunu daha sonra {zone:1413}'deki {npc:6244} teslim alır",

	-- Step 66: Trade District
	-- {zone:1453} Stormwind · {zone:1431} Duskwood
	["Next: training in {zone:1453}, then the road east through Elwynn and south to {zone:1431}."] = "Sırada: {zone:1453}'de eğitim, sonra Elwynn'den doğuya ve güneye, {zone:1431}'a giden yol.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Pull his guards first."] = "{area:418}'tan kuzeybatıya, {area:417}'a git ve doğu tarafından gir: {npc:3664} ve muhafızları içerideki bir tepeyi tutuyor. Önce muhafızlarını çek.",
}
