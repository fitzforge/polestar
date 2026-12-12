-- Turkish (trTR): the guide forever/alliance/40-50/04-tanaris (forever/alliance/40-50/04-tanaris.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1446} Tanaris
	["{zone:1446} & South-west Azshara"] = "",

	-- Step 2: Mirage Raceway
	-- {area:2240} Mirage Raceway · {area:439} Shimmering Flats · {zone:1441} Thousand Needles · {npc:4454} Fizzle Brassbolts · {npc:4630} Pozzik · {npc:4709} Zamek · {quest:1137} News for Fizzle
	["The {area:2240} lies on the {area:439} in south-east {zone:1441}: {npc:4454} is in the gnomes' camp beside the track, {npc:4630} and {npc:4709} by the goblins' camp. With {quest:1137} handed in, {npc:4630} has work: {npc:4630} first, then {npc:4709}, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to {npc:4630}."] = "{area:2240}, {zone:1441} bölgesinin güneydoğusundaki {area:439} düzlüğünde yer alıyor: {npc:4454} pistin yanındaki Gnome kampında, {npc:4630} ve {npc:4709} ise Goblin kampının yanında. {quest:1137} görevini teslim ettiğinde {npc:4630}'in sana bir işi var: önce {npc:4630}, sonra Rizzle'ı oyalamak için koşup giden {npc:4709}; ardından Rizzle'ın planlarını Gnome kampından al ve {npc:4630}'e geri getir.",
	-- {npc:4454} Fizzle Brassbolts · {quest:1137} News for Fizzle · {zone:1418} Badlands
	["{npc:4454}: {quest:1137}, from Martek in the {zone:1418}"] = "{npc:4454}: {quest:1137}, {zone:1418} bölgesindeki Martek'ten",
	-- {npc:4630} Pozzik · {quest:1183} Goblin Sponsorship · {npc:2496} Baron Revilgaz · {area:35} Booty Bay
	["{npc:4630}: {quest:1183}, from {npc:2496} in {area:35}"] = "",
	-- {npc:4706} Razzeric · {npc:4630} Pozzik
	["{npc:4706}, beside {npc:4630}"] = "{npc:4630}'in yanında {npc:4706}",
	-- {npc:4706} Razzeric
	["{npc:4706}: the shipping crate sits beside Goodsteel's crate outside Theramore, on the Un'Goro guide"] = "",

	-- Step 4: Gadgetzan
	-- {area:439} Shimmering Flats · {zone:1446} Tanaris · {area:976} Gadgetzan
	["Ride south-east off the {area:439} into {zone:1446}. {area:976} is just inside the border."] = "{area:439} düzlüğünden güneydoğuya, {zone:1446} bölgesine git. {area:976} sınırın hemen içinde.",
	-- {quest:2864} Tran'rek
	["{quest:2864}, north side of town"] = "{quest:2864}, kasabanın kuzey tarafında",
	-- {quest:2864} Tran'rek · {quest:3362} Thistleshrub Valley · {area:976} Gadgetzan
	["{quest:2864}: keep it, the {quest:3362} waits for the Un'Goro guide's {area:976} landing"] = "{quest:2864}: elinde tut; {quest:3362}, Un'Goro rehberinde {area:976}'a indiğin zamana kalıyor",
	-- {npc:7564} Marin Noggenfogger · {quest:3362} Thistleshrub Valley · {npc:5955} Tooga
	["{npc:7564}: Dew Collectors (47-48) on the northern rim of {quest:3362} right beside {npc:5955}"] = "",
	-- {npc:7407} Chief Engineer Bilgewhizzle
	["{npc:7407}, by the water tower"] = "{npc:7407}, su kulesinin yanında",
	-- {npc:7408} Spigot Operator Luglunket
	["{npc:7408}, next to him"] = "{npc:7408}, hemen yanında",
	-- {npc:11758} Andi Lynn · {area:983} Dunemaul Compound
	["{npc:11758}: keep it, the {area:983} waits for the same landing"] = "{npc:11758}: elinde tut; {area:983} da aynı inişe kalıyor",
	-- {npc:14743} Jhordy Lapforge · {quest:97536} Gnomish Garbage
	["{npc:14743}: {quest:97536}, dump the crate five times across the desert"] = "",
	-- {npc:7763} Curgle Cranklehop · {quest:2944} The Super Snapper FX · {zone:1425} Hinterlands
	["{npc:7763}: {quest:2944}, take Gammerita's photo on the {zone:1425} coast"] = "",
	-- {npc:7763} Curgle Cranklehop · {area:702} Rut'theran Village
	["{npc:7763}: his crate goes to {area:702}, later"] = "{npc:7763}: sandığı daha sonra {area:702}'e gidecek",

	-- Step 5: The Super Egg-O-Matic
	-- {item:8564} Hippogryph Egg · {zone:1444} Feralas · {object:142071} Egg-O-Matic · {area:976} Gadgetzan
	["Drop the {item:8564} from {zone:1444} into the {object:142071} in the middle of {area:976}."] = "",
	-- {object:142071} Egg-O-Matic
	["{object:142071}, in the middle of town"] = "",

	-- Step 6: Gadgetzan
	-- {area:978} Zul'Farrak · {quest:2864} Tran'rek · {npc:7407} Chief Engineer Bilgewhizzle · {quest:2768} Divino-matic Rod
	["For your {area:978} run, later in this guide: {quest:2864} wants scarab shells, {npc:7407}, by the water tower, his {quest:2768} back, and Trenton Lighthammer Troll Temper from the Sandfury trolls."] = "Bu rehberde daha sonraki {area:978} zindan turun için: {quest:2864} scarab kabukları istiyor, su kulesinin yanındaki {npc:7407} {quest:2768} adlı çubuğunu geri istiyor, Trenton Lighthammer ise Sandfury troll'lerinden Troll Temper istiyor.",

	-- Step 7: Steamwheedle Port
	["Ride east across the dunes to the goblin harbour on the north-east coast."] = "Kum tepelerini aşarak doğuya, kuzeydoğu kıyısındaki goblin limanına git.",
	-- {npc:260405} Wharfmaster Steamfizzle
	["{npc:260405}, on the pier"] = "",
	-- {npc:260857} Tazzik · {npc:220984} Fizbuz Mithril · {area:976} Gadgetzan
	["{npc:260857}: for {npc:220984} in {area:976}"] = "",
	["The Wanted poster beside him"] = "Yanındaki Wanted ilanı",
	-- {npc:7847} Caliph Scorpidsting · {area:976} Gadgetzan
	["The same poster: {npc:7847} comes much later, after {area:976}"] = "Aynı ilan: {npc:7847} çok daha sonra, {area:976}'dan sonra gelir",
	-- {npc:7882} Security Chief Bilgewhizzle
	["{npc:7882}, inside"] = "{npc:7882}, içeride",
	-- {npc:7882} Security Chief Bilgewhizzle · {quest:97530} Dunemaul Dues
	["{npc:7882}: {quest:97530}, the bangles come from the ogres on your way south"] = "{npc:7882}: {quest:97530}; bilezikler güneye giderken karşılaşacağın ogre'lardan düşer",
	-- {npc:7881} Stoley
	["{npc:7881}, in the port's tavern; inside"] = "{npc:7881}, limanın meyhanesinde; içeride",
	-- {npc:8579} Yeh'kinya · {zone:1444} Feralas · {zone:1448} Felwood
	["{npc:8579}: the screechers live in {zone:1444}, on the {zone:1448} guide's {zone:1444} pass"] = "",

	-- Step 8: Gnomish Garbage
	-- {area:976} Gadgetzan
	["On the ride west back toward {area:976}, stop five times out in the open desert, away from town and away from earlier dump sites."] = "",

	-- Step 9: Noonshade Ruins: kill these as you meet them
	-- {area:1937} Noonshade Ruins
	["{area:1937}: kill these as you meet them"] = "{area:1937}: bunları karşına çıktıkça öldür",
	-- {area:976} Gadgetzan
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride back west toward {area:976}. The Wastewander bandits and thieves hold the dunes on the way; any of them can carry a water pouch.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Batıya, {area:976}'a doğru geri dön. Yol üzerindeki kum tepelerini Wastewander haydutları ve hırsızları tutuyor; herhangi biri su kesesi taşıyor olabilir.\nDikkat: Wastewander Rogue'lar (seviye 43-44) gizlenerek hareket eder, bu yüzden görünmeden yaklaşabilirler.",

	-- Step 10: Gadgetzan
	-- {npc:220984} Fizbuz Mithril · {npc:260857} Tazzik · {area:977} Steamwheedle Port
	["{npc:220984}: confront {npc:260857} back at {area:977}"] = "",

	-- Step 11: Waterspring Field
	-- {area:976} Gadgetzan · {npc:7847} Caliph Scorpidsting
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["The tougher Wastewander rogues, shadow mages and assassins camp south-east of {area:976}, south of the bandits. Leave {npc:7847} in the middle of the southern camp for later.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp."] = "Daha güçlü Wastewander rogue'ları, shadow mage'leri ve assassin'leri {area:976}'ın güneydoğusunda, haydutların güneyinde kamp kurmuş. Güney kampın ortasındaki {npc:7847}'i sonraya bırak.\nDikkat: Wastewander Rogue'lar savaş dışındayken Sneak'i açık tutar, bu yüzden gizlenmiş rogue'lar bir kampta başlattığın savaşa katılabilir.",

	-- Step 12: Lost Rigger Cove: kill these as you meet them
	-- {area:1336} Lost Rigger Cove
	["{area:1336}: kill these as you meet them"] = "{area:1336}: bunları karşına çıktıkça öldür",
	-- {npc:7883} Andre Firebeard · {npc:7881} Stoley
	["Follow the coast south to the pirate cove. Southsea pirates crowd the beach and the boats: work along the edge and pull one at a time. {npc:7883} stands on the far side; {npc:7881}'s stolen cargo lies in the camp.\nCareful: Two or three pirates stand with {npc:7883}, and many more pirates from the town join the fight once it starts."] = "Kıyıyı güneye, korsan koyuna kadar takip et. Southsea korsanları kumsalı ve tekneleri doldurmuş: kenardan ilerle ve tek tek çek. {npc:7883} karşı tarafta duruyor; {npc:7881}'nin çalınan kargosu kampta.\nDikkat: {npc:7883} ile birlikte iki üç korsan duruyor ve savaş başlayınca kasabadan çok daha fazla korsan savaşa katılır.",
	-- {quest:2873} Stoley's Shipment
	["{quest:2873}; upstairs"] = "{quest:2873}; üst katta",

	-- Step 13: Steamwheedle Port
	-- {npc:7881} Stoley
	["{npc:7881}, inside"] = "{npc:7881}, içeride",
	-- {area:35} Booty Bay · {zone:1425} Hinterlands
	["\"Sea Wolf\" MacKinley in {area:35}: the route takes you there at the end of the {zone:1425} guide, keep it"] = "{area:35}'deki \"Sea Wolf\" MacKinley: rota seni oraya {zone:1425} rehberinin sonunda götürür, elinde tut",
	-- {npc:260857} Tazzik · {zone:2548} Riverglades
	["{npc:260857}'s follow-up goes back to the {zone:2548}: skip it."] = "",

	-- Step 14: Ship Schedules
	-- {item:9250} Ship Schedule · {npc:7882} Security Chief Bilgewhizzle
	["Only if a Southsea pirate gave you a {item:9250}: it starts a quest for {npc:7882}, inside, where you stand."] = "Yalnızca bir Southsea korsanından {item:9250} düştüyse: içeride, bulunduğun yerdeki {npc:7882} için bir görev başlatır.",

	-- Step 16: Noonshade Ruins
	["Careful: Thieves cast Disarm. Rogues stay hidden with Sneak. Assassins use Execute when your health is at 20% or lower."] = "Dikkat: Thief'ler Disarm kullanır. Rogue'lar Sneak ile gizli kalır. Assassin'ler canın %20 veya altına düştüğünde Execute kullanır.",

	-- Step 19: The pool by Sandsorrow Watch
	-- {area:979} Sandsorrow Watch
	["The pool by {area:979}"] = "{area:979} yanındaki havuz",
	-- {area:979} Sandsorrow Watch · {area:976} Gadgetzan
	["The pool is in the Sandfury troll camp at {area:979}, north-west of {area:976}; the trolls stand close, so pull the nearest first.\nCareful: tapping the pool brings Scarabs (level 44-47) out of the sand to attack you: tap it, then step away from the trolls and fight the Scarabs one by one."] = "Havuz, {area:976}'ın kuzeybatısında, {area:979}'taki Sandfury troll kampındadır; troll'ler yakın durur, o yüzden önce en yakındakini çek.\nDikkat: havuzdan su almak kumun içinden Scarab'ları (seviye 44-47) çıkarır ve sana saldırırlar: suyu al, sonra troll'lerden uzaklaş ve Scarab'larla tek tek savaş.",
	-- {item:8585} Tapped Dowsing Widget
	["Gives the {item:8585}"] = "{item:8585} verir",
	-- {area:979} Sandsorrow Watch
	["Pool by {area:979}"] = "{area:979} yanındaki havuz",

	-- Step 20: Zul'Farrak
	-- {area:978} Zul'Farrak · {quest:3042} Troll Temper · {npc:7604} Sergeant Bly · {quest:2768} Divino-matic Rod
	["{area:978} is a dungeon for a group of five; its quests here are level 45 to 47. Its gate lies about 400 yards north of the pool.\nInside: the Scarabs drop the shells, every Sandfury troll can drop {quest:3042}, and {npc:7604} carries the {quest:2768}."] = "{area:978}, beş kişilik grup için bir zindan; buradaki görevleri 45 ile 47. seviye arası. Kapısı havuzun yaklaşık 400 yard kuzeyinde.\nİçeride: kabukları Scarab'lar düşürür, her Sandfury troll'ü {quest:3042} düşürebilir, {npc:7604} ise {quest:2768} taşıyor.",
	-- {quest:2865} Scarab Shells
	["{quest:2865}: the Scarabs, inside"] = "{quest:2865}: Scarab'lar, içeride",
	-- {quest:3042} Troll Temper
	["{quest:3042}: the Sandfury trolls, inside"] = "{quest:3042}: Sandfury troll'leri, içeride",
	-- {quest:2768} Divino-matic Rod · {npc:7604} Sergeant Bly
	["{quest:2768}: {npc:7604}, inside"] = "{quest:2768}: {npc:7604}, içeride",

	-- Step 21: Gadgetzan
	-- {area:982} Noxious Lair · {area:976} Gadgetzan
	["keep it: the {area:982}'s Centipaar (48-50) wait for the Un'Goro guide's {area:976} landing at about 49.5"] = "elinde tut: {area:982}'deki Centipaar'lar (48-50), Un'Goro rehberinde yaklaşık 49,5 seviyesinde {area:976}'a indiğin zamana kalıyor",

	-- Step 22: Tran'rek
	-- {area:978} Zul'Farrak · {npc:7876} Tran'rek
	["Your {area:978} scarab shells: {npc:7876}, on the north side of town."] = "{area:978} scarab kabukların: kasabanın kuzey tarafındaki {npc:7876}.",

	-- Step 23: Chief Engineer Bilgewhizzle
	-- {quest:2768} Divino-matic Rod · {npc:7407} Chief Engineer Bilgewhizzle
	["The {quest:2768}: {npc:7407}, by the water tower."] = "{quest:2768}: su kulesinin yanındaki {npc:7407}.",

	-- Step 24: Trenton Lighthammer
	-- {quest:3042} Troll Temper · {npc:7804} Trenton Lighthammer
	["The {quest:3042}: {npc:7804}, in town."] = "{quest:3042}: kasabadaki {npc:7804}.",

	-- Step 25: Challenge of the Desert Wolf
	-- {area:976} Gadgetzan · {npc:222856} Odd Totem
	["Ride south-west out of {area:976} to the {npc:222856} at 43.0,41.3, take its challenge and run north-east to the second totem at 45.7,37.7."] = "",
	["Reach Old Totem"] = "",

	-- Step 26: The Broken Pillar
	-- {area:1938} Broken Pillar
	["The {area:1938}"] = "{area:1938}",
	-- {area:1938} Broken Pillar · {npc:7771} Marvon Rivetseeker · {quest:3161} Gahz'ridian
	["The dig camp is at the {area:1938}, to the south. {npc:7771}'s detector helm shows the {quest:3161} mounds, which lie thick in the sand around the camp and south-west toward the ogres."] = "Kazı kampı güneyde, {area:1938} yanındadır. {npc:7771}'in dedektör miğferi, kampın çevresindeki kumlarda ve güneybatıda ogre'lara doğru yoğun şekilde bulunan {quest:3161} höyüklerini gösterir.",
	-- {npc:7771} Marvon Rivetseeker · {quest:3380} The Sunken Temple
	["{npc:7771}: {quest:3380}, from Angelas in Feathermoon"] = "{npc:7771}: {quest:3380}, Feathermoon'daki Angelas'tan",
	-- {npc:7771} Marvon Rivetseeker · {item:10556} Stone Circle · {area:392} Ratchet · {zone:1452} Winterspring
	["{npc:7771}: the {item:10556} is in {area:392}, on the {zone:1452} guide's pass, which hands it in here: keep it"] = "",

	-- Step 27: Dunemaul Compound
	-- {npc:12046} Gor'marok the Ravager
	-- plural, as words: Dunemaul Ogres = {npc:5471} Dunemaul Ogre
	["Ride south-west to the ogre compound and keep to its south end (Dunemaul Ogres, 45-46); the Brutes, Enforcers and {npc:12046} inside wait for the Un'Goro guide."] = "",
	-- {item:278186} Brilliantly Polished Bangle
	["{item:278186}, from any Dunemaul ogre"] = "{item:278186}, herhangi bir Dunemaul ogre'undan düşer",

	-- Step 28: Thistleshrub Dew Collectors
	-- plural, as words: Thistleshrub Dew Collectors = {npc:5481} Thistleshrub Dew Collector
	["Thistleshrub Dew Collectors"] = "",
	-- {quest:3362} Thistleshrub Valley · {item:8428} Laden Dew Gland
	-- plural, as words: Thistleshrub Dew Collectors = {npc:5481} Thistleshrub Dew Collector
	["Ride west to the northern rim of {quest:3362} around 28.2,62.9 and pull Thistleshrub Dew Collectors (47-48) singly from the outer edge until you get a {item:8428}; leave the Rootshapers (49-50) deeper in the valley for the Un'Goro guide."] = "",

	-- Step 29: Tooga
	-- {npc:5955} Tooga · {quest:3362} Thistleshrub Valley
	["The little turtle {npc:5955} wanders the west edge of the {quest:3362} between several spots: the arrow goes from one to the next until you find him. Take him from the edge and leave the Thistleshrubs (48-50) alone."] = "Küçük kaplumbağa {npc:5955}, {quest:3362}'nin batı kenarında birkaç nokta arasında dolaşıyor: onu bulana kadar ok bir noktadan diğerine geçer. Onu kenardan al ve Thistleshrub'lara (48-50) bulaşma.",

	-- Step 30: Tooga's escort
	-- {npc:5955} Tooga
	["{npc:5955}'s escort"] = "{npc:5955}'nın eskortu",
	-- {npc:5955} Tooga · {npc:6015} Torta · {area:977} Steamwheedle Port
	["Lead {npc:5955} home to his wife {npc:6015}, by the water just east of {area:977}: he walks slowly and the desert's beasts go for him, so keep him alive."] = "{npc:5955}'yı, {area:977}'un hemen doğusunda su kenarındaki eşi {npc:6015}'nın yanına, evine götür: yavaş yürüyor ve çölün hayvanları ona saldırıyor, o yüzden onu hayatta tut.",
	-- {npc:5955} Tooga
	["{npc:5955}, beside her: Oasis"] = "{npc:5955}, onun yanında: Oasis",

	-- Step 31: Steamwheedle Port
	-- {npc:6015} Torta · {area:977} Steamwheedle Port
	["From {npc:6015}, {area:977} is just west along the shore."] = "{npc:6015}'nın yanından {area:977}, kıyı boyunca hemen batıda.",

	-- Step 32: Caliph Scorpidsting
	-- {area:985} Waterspring Field · {npc:7847} Caliph Scorpidsting
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride south-east to {area:985}. {npc:7847} stands in the middle of the southern Wastewander camp: clear around him first.\nCareful: Two stealthed Wastewander Rogues travel with him wherever he goes. At his spawn camp, two shadowmages and their minions are close enough to join a fight with him. Out by the towers you can fight him without them."] = "Güneydoğuya, {area:985}'e git. {npc:7847} güneydeki Wastewander kampının ortasında duruyor: önce çevresini temizle.\nDikkat: Nereye giderse gitsin yanında gizlenmiş iki Wastewander Rogue dolaşır. Doğduğu kampta iki shadowmage ve yardakçıları, onunla savaşına katılacak kadar yakındır. Dışarıda, kulelerin yanında onlar olmadan onunla savaşabilirsin.",

	-- Step 33: Gadgetzan
	-- {quest:2641} Sprinkle's Secret Ingredient · {item:8526} Violet Tragan · {zone:1425} Hinterlands
	["{quest:2641}: {item:8526} in the {zone:1425} lake, next guide"] = "",

	-- Step 34: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}'a uç",
	-- {area:415} Astranaar · {zone:1447} Azshara
	["Fly north to {area:415} to clear south-west {zone:1447}'s level 45-48 quests before crossing to the Eastern Kingdoms."] = "",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} uçuş ustası",

	-- Step 35: Into Azshara
	-- {zone:1447} Azshara
	["Into {zone:1447}"] = "{zone:1447}'ya giriş",
	-- {area:415} Astranaar · {area:2358} Forest Song · {zone:1447} Azshara · {npc:11548} Loh'atu · {area:3137} Talrendis Point · {area:1235} Shadowsong Shrine
	["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {npc:11548} stands at the border, and {area:3137} and {area:1235} lie just inside {zone:1447}'s south-west corner."] = "",
	-- {area:1235} Shadowsong Shrine
	["East along the road to {area:1235}"] = "Yol boyunca doğuya, {area:1235}'a",

	-- Step 36: Shadowsong Shrine
	-- {npc:11548} Loh'atu · {zone:1440} Ashenvale · {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	["{npc:11548} stands on the {zone:1440} border; {area:1235} lies just east, south of {area:3137}."] = "",

	-- Step 38: Highborne ghosts
	["Highborne ghosts"] = "",
	-- {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	-- plural, as words: Highborne Apparitions = {npc:6116} Highborne Apparition
	["The Highborne Apparitions (45-46) and Lichlings (46-47) haunt the ruins of {area:1235} just south-east of {area:3137}."] = "",

	-- Step 39: Mosshoof Runners
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner
	["Mosshoof Runners"] = "Mosshoof Runners",
	-- {area:3137} Talrendis Point
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner · Mosshoof Stags = {npc:8760} Mosshoof Stag
	["The Mosshoof Runners (45-47) graze the hills north-east of {area:3137}, on the way to the satyrs; stay south-west of the Mosshoof Stags (49-51) further north."] = "",

	-- Step 40: Azshara: kill these as you meet them
	-- {zone:1447} Azshara
	["{zone:1447}: kill these as you meet them"] = "{zone:1447}: bunları karşına çıktıkça öldür",
	-- {npc:222478} Sentinel Keldara Sunblade
	["The Haldarr satyrs (45-47) hold the camp north-east of the shrine. {npc:222478} is held inside the satyrs' camp: free her and walk her out."] = "",
	-- {npc:222478} Sentinel Keldara Sunblade
	["{npc:222478}, in the camp"] = "{npc:222478}, kampta",

	-- Step 41: The western shore
	["The western shore"] = "Batı kıyısı",
	-- plural, as words: Spitelash Warriors = {npc:6190} Spitelash Warrior
	["The Spitelash Warriors (46-47) and Screamers (47-48) hold the south-western shore north-east of the satyrs, clear of the northern high-level camps."] = "",

	-- Step 42: Talrendis Point
	-- {area:3137} Talrendis Point
	["Ride back south-west to {area:3137}."] = "",
	-- {npc:239822} Commander Truesong · {quest:88809} Preserving Eldarath · {zone:1447} Azshara
	["{npc:239822}: {quest:88809}, worked on the later {zone:1447} pass"] = "",
	-- {npc:239822} Commander Truesong · {quest:88821} Making Contact · {npc:239831} Saria Fairmoon · {zone:1447} Azshara
	["{npc:239822}: {quest:88821}, for {npc:239831} on the later {zone:1447} pass"] = "",
	-- {npc:239822} Commander Truesong · {quest:92345} Beneath Nordrassil · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus · {zone:1448} Felwood
	["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457} on the {zone:1448} guide: keep it"] = "",
	-- {npc:240482} Berdun Cliffbrew · {quest:89013} Gettin' Buzzed · {zone:1447} Azshara
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["{npc:240482}: {quest:89013}, Honey Wasps on the later {zone:1447} pass"] = "",

	-- Step 44: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "{area:442}'e uç",
	-- {area:3137} Talrendis Point · {area:442} Auberdine · {area:150} Menethil Harbor · {area:271} Southshore · {area:348} Aerie Peak
	["Fly west from {area:3137} to {area:442} for the boat to {area:150}, then on to {area:271} and {area:348}."] = "",
	-- {area:3137} Talrendis Point
	["{area:3137} flight master"] = "",

	-- Step 45: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "{area:150}'a giden gemi",

	-- Step 46: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "{area:271}'a uç",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "{area:150} uçuş ustası",

	-- Step 47: Southshore
	-- {npc:3980} Raleigh the Devout
	["{npc:3980} preaches by the inn."] = "{npc:3980} hanın yanında vaaz veriyor.",
	-- {npc:3980} Raleigh the Devout
	["{npc:3980}, upstairs"] = "{npc:3980}, üst katta",
	-- {area:796} Scarlet Monastery
	["Raleigh's next errand is in the {area:796}: skip it."] = "Raleigh'nin sonraki görevi {area:796}'de: atla.",

	-- Step 48: Loremaster Dibbs
	-- {npc:2277} Loremaster Dibbs · {area:271} Southshore
	["{npc:2277} stands in {area:271}, by the inn."] = "{npc:2277} {area:271}'da, hanın yanında durur.",

	-- Step 49: Orphan Matron Aria
	-- {area:271} Southshore · {npc:34365} Orphan Matron Aria · {area:279} Dalaran · {area:1438} Nethergarde Keep · {zone:1427} Searing Gorge · {quest:96609} A Taste of Home · {npc:29049} Arille Azuregaze · {zone:1447} Azshara
	["Ride north-west from {area:271} past the border to {npc:34365} outside {area:279}: her message goes to {area:1438}, where the {zone:1427} guide lands. Grab {quest:96609} from {npc:29049} right beside the walls for the Blood Elves in {zone:1447}."] = "",
	-- {npc:34365} Orphan Matron Aria · {quest:96797} The Orphan · {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep
	["{npc:34365}: {quest:96797}, for {npc:266524} at {area:1438}"] = "",
	-- {npc:29049} Arille Azuregaze · {quest:96609} A Taste of Home · {item:274966} Silvermoon Shimmerwine · {zone:1447} Azshara
	["{npc:29049}: {quest:96609}, {item:274966} from {zone:1447}'s Blood Elves on 50-60/03-winterspring"] = "",

	-- Step 50: Hinterlands
	-- {area:271} Southshore · {zone:1425} Hinterlands · {area:348} Aerie Peak
	-- was: ["No flight path to {area:348} yet: ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border."] = "Henüz {area:348} uçuş noktan yok: {area:271}'dan kuzeydoğuya çıkan yoldan {zone:1425} bölgesine git; {area:348} sınırın hemen ötesinde."
	["Ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border."] = "",

	-- Step 51: Aerie Peak
	-- {npc:5635} Falstad Wildhammer · {quest:1450} Gryphon Master Talonaxe · {npc:7884} Fraggar Thundermantle · {npc:270054} Tove Redstone · {area:349} Wildhammer Keep
	["{npc:5635} holds court at the top, {quest:1450} tends the aviary, {npc:7884} stands inside, and {npc:270054} waits in {area:349}."] = "",
	-- {quest:1450} Gryphon Master Talonaxe
	["{quest:1450}, inside"] = "{quest:1450}, içeride",
	-- {quest:1450} Gryphon Master Talonaxe · {quest:2988} Witherbark Cages · {area:355} The Altar of Zul
	["{quest:1450}: {quest:2988}, opens {area:355}"] = "",
	-- {npc:7884} Fraggar Thundermantle
	["{npc:7884}, inside"] = "{npc:7884}, içeride",
	-- {quest:1450} Gryphon Master Talonaxe · {quest:86620} Fledgling Rescue · {area:348} Aerie Peak
	-- was: ["{npc:5636}: {quest:86620}, the eggs in the hills just east of {area:348}"] = "{npc:5636}: {quest:86620}; yumurtalar {area:348}'in hemen doğusundaki tepelerde"
	["{quest:1450}: {quest:86620}, the eggs in the hills just east of {area:348}"] = "",
	-- {npc:270263} Farseer Maret Firetend · {quest:86616} Repurposed Totems · {area:355} The Altar of Zul
	["{npc:270263}, just east of the aviary: {quest:86616}, from the {area:355}'s Soothsayers"] = "{npc:270263}, kuşhanenin hemen doğusunda: {quest:86616}, {area:355}'daki Soothsayer'lardan",
	-- {npc:270054} Tove Redstone · {area:349} Wildhammer Keep · {quest:86615} Treaty Obligations
	["{npc:270054}, inside {area:349}: {quest:86615}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Class trainer"] = "Sınıf eğitmeni",
	-- ["Fly to {area:348}"] = "{area:348}'e uç",
	-- ["No flight path to {area:348} yet: ride north-east out of {area:271} on the road into the {zone:1425}; {area:348} sits just past the border."] = "Henüz {area:348} uçuş noktan yok: {area:271}'dan kuzeydoğuya çıkan yoldan {zone:1425} bölgesine git; {area:348} sınırın hemen ötesinde.",
	-- ["Portal to {zone:1438}"] = "{zone:1438}'e portal",
	-- ["Ride south-west to the ogre compound and keep to its south end; the compound's quest waits for the Un'Goro guide.\nWhy the grind to 47: {npc:5955} waits at the edge of the {quest:3362} (mobs of 48-50). Grind it on the Dunemaul Ogres (45-46) at the compound's south end, the safer camp, not on the Brutes and Enforcers (46-48) inside."] = "Güneybatıya, ogre yerleşkesine git ve güney ucunda kal; yerleşkenin görevi Un'Goro rehberine kalıyor.\nNeden 47'ye kadar yaratık kesiyorsun: {npc:5955}, {quest:3362}'nin kenarında bekliyor (yaratıklar 48-50). Bu XP'yi içerideki Brute ve Enforcer'larda (46-48) değil, yerleşkenin güney ucundaki daha güvenli kampta Dunemaul Ogre'ları (45-46) keserek topla.",
	-- ["Step through the portal into {zone:1457}. The Temple of the Moon is in the south of the city."] = "Portaldan geçip {zone:1457}'a gir. Temple of the Moon şehrin güneyinde.",
	-- ["Take the boat from {area:442}'s dock to {area:702}; {npc:3838}, the hippogryph master, stands on the rise just east of the landing: learn the flight path on the way up to the village."] = "{area:442} iskelesinden gemiyle {area:702}'e git; hipogrif ustası {npc:3838} iskelenin hemen doğusundaki yükseltide duruyor: köye çıkarken uçuş noktasını öğren.",
	-- ["Temple of the Moon"] = "Temple of the Moon",
	-- ["grind on {npc:5471}, at the compound's south end"] = "yerleşkenin güney ucunda {npc:5471} keserek XP topla",
	-- ["the book on her table"] = "masasındaki kitap",
	-- ["the soil comes from {zone:1449}, later"] = "toprak daha sonra {zone:1449}'dan gelecek",
	-- ["{area:702} flight master"] = "{area:702} uçuş ustası",
	-- ["{npc:3516}, at the top of the tree"] = "{npc:3516}, ağacın tepesinde",
	-- ["{npc:5636}, beside the flight master"] = "{npc:5636}, uçuş ustasının yanında",
	-- ["{npc:5636}: {quest:86620}, the eggs in the hills just east of {area:348}"] = "{npc:5636}: {quest:86620}; yumurtalar {area:348}'in hemen doğusundaki tepelerde",
	-- ["{npc:7564}: keep it for the same landing"] = "{npc:7564}: aynı iniş için elinde tut",
	-- ["{npc:7771}: the {item:10556} is in {area:392}, on the Un'Goro guide's flight to {area:976}, which hands it in here: keep it"] = "{npc:7771}: {item:10556} {area:392}'ta; Un'Goro rehberi {area:976}'a uçarken oraya uğrar ve onu burada teslim ettirir: elinde tut",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} üst katta, {npc:7916}'ın yukarısında duruyor: içeriden yukarı çık, ok katları ayırt edemez.",
	-- ["{npc:7907}'s next errand goes to {zone:1446}: skip it."] = "{npc:7907}'in sonraki işi {zone:1446}'e gidiyor: atla.",
	-- ["{npc:7916}: the feathers lie in the {zone:1425}, next"] = "{npc:7916}: tüyler bir sonraki durak olan {zone:1425} bölgesinde",
	-- ["{zone:1457} first, while you are on this side of the sea: Troyas' answer, {npc:7763}'s crate, Tyrande and the soil errand, then the boat from {area:442} to {area:150} and the gryphon to {area:348}."] = "Denizin bu tarafındayken önce {zone:1457}: Troyas'ın cevabı, {npc:7763}'un sandığı, Tyrande ve toprak işi; sonra {area:442}'den {area:150}'a gemi ve {area:348}'e grifon.",
}
