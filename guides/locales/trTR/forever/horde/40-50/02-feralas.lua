-- Turkish (trTR): the guide forever/horde/40-50/02-feralas (forever/horde/40-50/02-feralas.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1434} Stranglethorn Vale · {area:75} Stonard · {zone:1446} Tanaris · {zone:1444} Feralas
	["{zone:1434} and {area:75} first, then {zone:1446} and {zone:1444}."] = "Önce {zone:1434} ve {area:75}, ardından {zone:1446} ve {zone:1444}.",

	-- Step 1: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}'a uç",
	-- {zone:2548} Riverglades · {area:340} Kargath
	["Coming from the {zone:2548}: {area:340}'s flight master stands at the foot of the fortress."] = "{zone:2548} bölgesinden geliyorsan: {area:340}'ın uçuş ustası kalenin eteğinde duruyor.",
	-- {area:340} Kargath
	["{area:340} flight master"] = "{area:340} uçuş ustası",

	-- Step 2: Fly to Grom'gol
	-- {area:75} Stonard
	["{area:75} flight master"] = "{area:75} uçuş ustası",

	-- Step 3: Zul'Kunda
	["Zul'Kunda"] = "Zul'Kunda",
	-- {object:3202} Grom'gol · {npc:1061} Gan'zulah · {npc:1062} Nezzliok the Dire · {npc:2635} Elder Saltwater Crocolisk · {npc:2495} Drizzlik
	["Ride north from {object:3202} to Zul'Kunda: the Bloodscalp chiefs {npc:1061} and {npc:1062} (41) stand together in the ruins. Clear their guards first, then pull them.\nOn the coast between Zul'Kunda and {object:3202} an {npc:2635} (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for {npc:2495}."] = "",

	-- Step 4: Grom'gol Base Camp: Bloodscalp Clan Heads
	-- {object:3202} Grom'gol · {npc:1061} Gan'zulah · {npc:1062} Nezzliok the Dire · {object:2076} Bubbling Cauldron
	["Back to {object:3202}: hand {npc:1061} and {npc:1062}'s heads to the {object:2076} beside Nimboya. Leave Speaking with {npc:1061} (Ana'thek, 45) for your later Stranglethorn return."] = "",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}, beside Nimboya"] = "",

	-- Step 5: Grom'gol Base Camp: Speaking with Nezzliok
	-- {object:2076} Bubbling Cauldron · {quest:585} Speaking with Nezzliok
	["the {object:2076}: {quest:585}"] = "",

	-- Step 6: Zul'Mamwe and Balia'mah trophy skulls
	["Zul'Mamwe and Balia'mah trophy skulls"] = "Zul'Mamwe ve Balia'mah ganimet kafatasları",
	-- {object:3202} Grom'gol
	["Ride east to the Skullsplitter ruins for the trophy skulls in the small ruins north of Zul'Mamwe, then west through Balia'mah on the way back to {object:3202}."] = "",

	-- Step 7: Grom'gol Base Camp
	-- {object:3202} Grom'gol
	["Back west to {object:3202}."] = "Batıya, {object:3202}'a geri dön.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "{object:2076}",

	-- Step 9: Pirate ghosts and Zanzil's camps
	["Pirate ghosts and Zanzil's camps"] = "Korsan hayaletleri ve Zanzil'in kampları",
	-- {npc:2535} Maury "Club Foot" Wilkins · {npc:2537} Chucky "Ten Thumbs" · {npc:2534} Zanzil the Outcast
	-- plural, as words: Zanzil Witch Doctors = {npc:1490} Zanzil Witch Doctor
	["On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. {npc:2535} and Jon-Jon stand together, {npc:2537} further east. Every one of Zanzil's followers can carry the mixture.\nCareful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time. {npc:2534} (46) himself stands in the southern camp around 39.6,58.6, a few steps from {npc:2537}'s ghost: pull {npc:2537} out to the north or east before you fight him."] = "Güneybatıya devam et, Mistvale'in kuzeydoğusundaki ormana: üç hayalet korsan Zanzil'in kamplarının yanında dolaşır. {npc:2535} ve Jon-Jon birlikte duruyor, {npc:2537} daha doğuda. Zanzil'in takipçilerinin her biri karışımı taşıyabilir.\nDikkat: Zanzil Witch Doctor'lar (44) büyü yapar ve kamplar kalabalıktır: kenardan, birer birer çek. {npc:2534} (46) ise güneydeki kampta, 39.6,58.6 civarında, {npc:2537} hayaletinden birkaç adım ötede duruyor: onunla savaşmadan önce {npc:2537} adlı hayaleti kuzeye ya da doğuya çek.",

	-- Step 10: Witch Doctor Unbagwa
	-- {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["West into Mistvale: {npc:1449} sits among the gorillas. Any gorilla can drop a fang: hand him ten and stay by him, he calls three waves of gorillas, then {npc:1514}.\nCareful: three waves of gorillas come one after another with little rest between, then {npc:1514}. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy."] = "Batıya, Mistvale'e git: {npc:1449} gorillerin arasında oturuyor. Her goril diş düşürebilir: ona on tane ver ve yanında kal; üç dalga goril, ardından da {npc:1514} çağırır.\nDikkat: üç goril dalgası arada pek mola vermeden art arda gelir, ardından {npc:1514}. Tam can ve manayla başla, Unbagwa'nın yakınında kal. Bazı sınıflar tek başına zorlanır: bir arkadaşla kolaylaşır.",

	-- Step 11: The Cape of Stranglethorn: kill these as you meet them
	-- {area:1577} The Cape of Stranglethorn
	["{area:1577}: kill these as you meet them"] = "{area:1577}: karşına çıktıkça bunları öldür",
	-- {object:759} Holy Spring · {area:43} Wild Shore · {area:35} Booty Bay
	["West to the coast: the naga explorers wade along the shore and carry the reed bundles; the {object:759} bubbles in the hills just east of them.\nFollow the coast south. If you still need the {area:43} pirates, take the road past the {area:35} tunnel to the beach before going into town."] = "Batıya, kıyıya git: naga kâşifleri sahil boyunca suyun içinde yürür ve kamış demetlerini taşır; {object:759} hemen doğularındaki tepelerde fokurdar.\nKıyıyı güneye doğru takip et. {area:43} korsanlarına hâlâ ihtiyacın varsa kasabaya girmeden önce {area:35} tünelinin önünden geçen yoldan sahile in.",

	-- Step 12: The Wild Shore
	-- {area:43} Wild Shore
	["The {area:43}"] = "{area:43}",
	-- {area:35} Booty Bay
	["From the north, take the outer shore east of the {area:35} tunnel. Work south-west through the swashbucklers (41-43) into the camp; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Stay ashore."] = "Kuzeyden gelirken {area:35} tünelinin doğusundaki dış sahili kullan. Swashbuckler'ların (41-43) arasından güneybatıya ilerleyerek kampa gir; haritalar ve emirler onların çadırlarında ve büyük kampın yanındaki sandalda. Karada kal.",

	-- Step 13: Bloodsail tents and rowboat
	["Bloodsail tents and rowboat"] = "Bloodsail çadırları ve sandal",
	["Search the tents and the rowboat for both papers; if one place is empty, try the next. Neither paper is on a ship."] = "İki kâğıt için de çadırları ve sandalı ara; bir yer boşsa sıradakine bak. Kâğıtların hiçbiri gemide değil.",

	-- Step 16: Booty Bay
	-- {area:35} Booty Bay · {npc:2494} Privateer Bloads · {npc:2498} Crank Fizzlebub · {npc:737} Kebok · {npc:773} Krazek
	["In {area:35}: {npc:2494} on the docks, {npc:2498} inside the inn, MacKinley, {npc:737} and {npc:773} upstairs."] = "{area:35}'de: rıhtımda {npc:2494}, hanın içinde {npc:2498}, üst katta MacKinley, {npc:737} ve {npc:773}.",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, içeride",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "\"Sea Wolf\" MacKinley, en üst katta",

	-- Step 17: Fin Fizracket
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, by the inn"] = "{npc:2486}, hanın yanında",

	-- Step 18: Whiskey Slim and Fin Fizracket
	-- {npc:2491} Whiskey Slim · {npc:2486} Fin Fizracket
	["{npc:2491} and {npc:2486}"] = "{npc:2491} ve {npc:2486}",
	-- {area:35} Booty Bay · {npc:2491} Whiskey Slim
	["Under 40 on your first {area:35} visit? {npc:2491}, in the inn, and \"Sea Wolf\" MacKinley, on the top floor, have their quests for you now."] = "İlk {area:35} ziyaretinde 40. seviyenin altında mıydın? Handaki {npc:2491} ve en üst kattaki \"Sea Wolf\" MacKinley artık sana görevlerini verir.",
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491}, in the inn: his bottles wash up on the {zone:1425} coast, around level 48"] = "{npc:2491}, handa: şişeleri 48. seviye civarında {zone:1425} kıyısına vuruyor",
	-- {quest:2872} Stoley's Debt · {npc:7881} Stoley · {zone:1446} Tanaris
	["MacKinley, on the top floor: {quest:2872}, for {npc:7881} in {zone:1446} on this guide"] = "En üst katta MacKinley: {quest:2872}, bu rehberde {zone:1446} bölgesindeki {npc:7881} için",

	-- Step 19: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "Grup görevi: {quest:348} görevi Mistvale'deki {npc:1449}'ya teslim edilir. Ona on goril dişi ver; arka arkaya üç dalga goril (41-42), ardından {npc:1514} (44) çağırır. Oyuncuların kayıtlarında görevi başlatan 27 kişiden 12'si orada öldü. Yanında bir iki arkadaşın varsa al.",
	-- {npc:2486} Fin Fizracket · {quest:348} Stranglethorn Fever
	["{npc:2486}, beside the inn: {quest:348}"] = "Hanın yanında {npc:2486}: {quest:348}",

	-- Step 20: Witch Doctor Unbagwa
	-- {area:35} Booty Bay · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["North into Mistvale, a short ride from {area:35}: {npc:1449} sits among the gorillas. Hand him ten gorilla fangs and stay by him: three waves of gorillas, then {npc:1514}. Start at full health and mana."] = "{area:35}'den kısa bir yolculukla kuzeye, Mistvale'e: {npc:1449} gorillerin arasında oturuyor. Ona on goril dişi ver ve yanında kal: üç dalga goril, ardından {npc:1514} gelir. Tam can ve manayla başla.",

	-- Step 22: Kebok
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, üst katta",

	-- Step 23: Krazek
	-- {npc:773} Krazek · {quest:2864} Tran'rek · {area:976} Gadgetzan
	["{npc:773}, upstairs: for {quest:2864} in {area:976}, later in this guide"] = "Üst katta {npc:773}: bu rehberin ilerisinde {area:976} kasabasındaki {quest:2864} görevi için",

	-- Step 24: Krazek: Rumors for Kravel
	-- {npc:773} Krazek · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway
	["{npc:773}, upstairs: catch-up for {npc:4452} at the {area:2240}"] = "",

	-- Step 25: Caravaneer Ruzzgot
	-- {npc:3945} Caravaneer Ruzzgot · {quest:95295} I Know a Guy · {zone:2548} Riverglades
	["{npc:3945}: {quest:95295}, from Friz in {zone:2548}"] = "",

	-- Step 26: Caravaneer Ruzzgot: Get the Goods
	-- {quest:95322} Get the Goods · {area:35} Booty Bay
	["{quest:95322}: Bloodsail Trunk just outside {area:35}"] = "",

	-- Step 27: Drizzlik
	-- {npc:2495} Drizzlik · {item:4105} Elder Crocolisk Skin
	["{npc:2495}, inside: {item:4105}"] = "",

	-- Step 30: Bloodsail Trunk
	["Bloodsail Trunk"] = "",
	-- {area:35} Booty Bay · {npc:3945} Caravaneer Ruzzgot
	["Just outside {area:35}'s tunnel along the cliff path, check the Bloodsail Trunk and return to {npc:3945}."] = "",

	-- Step 31: Caravaneer Ruzzgot: We've Been Robbed!
	-- {quest:95325} We've Been Robbed! · {object:630887} Venture Co. Ledger · {area:37} Lake Nazferiti · {object:3202} Grom'gol
	["{quest:95325}: {object:630887} near {area:37}, north-east of {object:3202}"] = "",

	-- Step 32: Unfinished Wild Shore errands
	-- {area:43} Wild Shore
	["Unfinished {area:43} errands"] = "Yarım kalan {area:43} işleri",
	["At 42 with pirate work still owed, the shore tents are the place, not the ships."] = "42. seviyede hâlâ bitmemiş korsan işlerin varsa, gidilecek yer gemiler değil, kıyıdaki çadırlar.",

	-- Step 36: Fly to Grom'gol
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- Step 38: Lake Nazferiti: The Big Payback
	-- {object:3202} Grom'gol · {area:37} Lake Nazferiti · {object:630887} Venture Co. Ledger · {item:268810} Ruzzgot's Shipment
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["Ride north-east from {object:3202} to the Venture Co. camp by {area:37}: check the {object:630887} and kill Venture Co. Agents (39) until {item:268810} drops."] = "",
	-- {item:268810} Ruzzgot's Shipment
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["{item:268810}, from Venture Co. Agents"] = "",

	-- Step 39: Booty Bay: The Big Payback
	-- {area:35} Booty Bay · {item:268810} Ruzzgot's Shipment · {area:16727} Powderfuse Port · {area:75} Stonard
	["Quick flight down to {area:35} to hand in {item:268810} and take his return errand for Friz in {area:16727} (40-50/05), then fly straight on to {area:75}."] = "",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202} uçuş ustası",
	-- {quest:95327} All's Well That Ends Well · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:95327}, for {npc:255897} in {area:16727}"] = "",

	-- Step 40: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "{area:75}'a uç",
	-- {area:75} Stonard · {area:1978} Misty Reed Post
	-- was: ["Stranglethorn's errands are done: from {object:3202}'s flight master, fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "Stranglethorn'daki işler bitti: artık sana uygun olan bataklık kıyısı ve {area:1978} için {object:3202}'un uçuş ustasından {area:75}'a uç."
	["Stranglethorn's errands are done: fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "",

	-- Step 41: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "{area:75}'a",
	-- {area:75} Stonard · {object:3202} Grom'gol · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: ride north-east from {object:3202} through {zone:1431} and {zone:1430} into the swamp, then east along the road to {area:75}, and learn its flight path."] = "{area:75}'a henüz uçuş noktan yok: {object:3202}'dan kuzeydoğuya, {zone:1431} ve {zone:1430} üzerinden bataklığa git, sonra yol boyunca doğuya, {area:75}'a ilerle ve uçuş noktasını öğren.",

	-- Step 42: Stonard
	-- {quest:698} Lack of Surplus · {quest:1424} Pool of Tears · {quest:1430} Fresh Meat · {npc:5593} Katar · {npc:5591} Dar · {area:75} Stonard · {npc:1443} Fel'zerul
	["The Stranglethorn & Swamp guide already finished {quest:698}' first part and the {quest:1424} with you; its {quest:1430} and {npc:5593}'s murlocs are in your log. Starting here: {npc:5591} stands inside {area:75}'s great hall and {npc:1443} on its top floor."] = "Stranglethorn & Swamp rehberi {quest:698} görevinin ilk kısmını ve {quest:1424} görevini seninle zaten bitirdi; o rehberin {quest:1430} görevi ve {npc:5593}'ın murlok görevi günlüğünde. Buradan başlıyorsan: {npc:5591} {area:75}'ın büyük salonunun içinde, {npc:1443} de en üst katında duruyor.",
	-- {npc:5591} Dar
	["{npc:5591}, inside"] = "{npc:5591}, içeride",
	-- {npc:1443} Fel'zerul
	["{npc:1443}, on the top floor"] = "{npc:1443}, en üst katta",

	-- Step 43: A Soggy Scroll
	["Ride west along the road; the scroll lies at the water's edge in the swamp's far west."] = "Yol boyunca batıya git; parşömen bataklığın en batısında, suyun kenarında duruyor.",
	-- {object:2555} Musty Scroll · {zone:1445} Dustwallow Marsh
	["for the {object:2555} in {zone:1445}, on the Dustwallow guide"] = "{zone:1445} bölgesindeki {object:2555} için (Dustwallow rehberinde)",

	-- Step 44: A Soggy Scroll
	["The scroll lies at the water's edge in the swamp's far west."] = "Parşömen bataklığın en batısında, suyun kenarında duruyor.",

	-- Step 45: Sawtooth crocolisks
	["Sawtooth crocolisks"] = "Sawtooth timsahları",
	-- {area:75} Stonard
	["The crocolisks wallow in the pools around Galen's old camp, just north of {area:75}, on the way back east; about one in four drops a flank."] = "Doğuya dönerken, {area:75}'ın hemen kuzeyinde, Galen'in eski kampının çevresindeki gölcüklerde krokoliskler yuvarlanıyor; yaklaşık dörtte biri but düşürür.",

	-- Step 46: Pool of Tears
	-- {area:75} Stonard · {quest:1424} Pool of Tears
	["Back east past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}."] = "{area:75}'ı geçip doğuya dön: Atal'ai eserleri {quest:1424} gölünün suyunda ve kıyılarında duruyor.",

	-- Step 47: Misty Reed Post
	-- {npc:5592} Tok'Kar · {npc:5593} Katar
	["Follow the road south-east to the small Horde post on the shore: {npc:5592} and {npc:5593}."] = "Yolu güneydoğuya, kıyıdaki küçük Horde karakoluna kadar takip et: {npc:5592} ve {npc:5593}.",

	-- Step 48: The Forbidding Sea: kill these as you meet them
	-- {area:2403} The Forbidding Sea
	["{area:2403}: kill these as you meet them"] = "{area:2403}: karşına çıktıkça bunları öldür",
	-- {npc:272377} Methuselah Crab
	-- plural, as words: Monstrous Crawlers = {npc:1088} Monstrous Crawler
	["The snappers line the strand south of the post.\nThe Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see, the ones on the ride down from the pool too.\nCareful: a {npc:272377} (level 60) walks the south-east strand: give it a wide berth."] = "Snapper'lar karakolun güneyindeki sahil şeridinde dizilir.\nMonstrous Crawler'lar doğu kıyısının plajlarında seyrek dolaşır: gördüğün her birini öldür, gölden aşağı inerken karşılaştıklarını da.\nDikkat: güneydoğu sahilinde bir {npc:272377} (60. seviye) dolaşıyor: ondan uzak dur.",
	["Underwater"] = "Su altında",

	-- Step 50: Murlocs of the Misty Reed
	["Murlocs of the Misty Reed"] = "Misty Reed murlokları",
	-- {area:300} Misty Reed Strand · {npc:950} Swamp Talker
	-- plural, as words: Marsh Murlocs = {npc:747} Marsh Murloc · Marsh Flesheaters = {npc:751} Marsh Flesheater
	["The Marsh Murlocs and Inkspewers camp along the eastern {area:300} south-east of the post; the Marsh Flesheaters gather around the huts on the western shore (work the eastern edge of the huts to stay clear of {npc:950}, level 50, further west)."] = "",

	-- Step 52: Continued Threat
	-- {area:300} Misty Reed Strand · {npc:950} Swamp Talker
	-- plural, as words: Marsh Inkspewers = {npc:750} Marsh Inkspewer · Marsh Flesheaters = {npc:751} Marsh Flesheater
	["Take the Marsh Inkspewers and Oracles on the eastern {area:300} and the Marsh Flesheaters on the eastern edge of the western huts (stay clear of patrolling {npc:950}, level 50, further west)."] = "",

	-- Step 54: Stonard
	-- {npc:5598} Atal'ai Exile · {zone:1425} Hinterlands
	["for the {npc:5598} in the {zone:1425}, around level 49"] = "{zone:1425} bölgesindeki {npc:5598} için, 49. seviye civarında",

	-- Step 55: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "{area:1497}'ye uç",
	-- {object:3202} Grom'gol · {area:75} Stonard · {area:1497} Undercity
	["Without {object:3202}'s flight path, fly north from {area:75} to the {area:1497}."] = "",

	-- Step 56: Fly to Grom'gol
	-- {area:75} Stonard · {area:117} Grom'gol Base Camp · {zone:1458} Undercity
	["From {area:75}'s flight master, fly west to {area:117} and take the {zone:1458} zeppelin (about six minutes faster than the four-hop flight north)."] = "",

	-- Step 57: Zeppelin to the Undercity
	-- {zone:1458} Undercity
	["Zeppelin to the {zone:1458}"] = "",
	-- {object:3202} Grom'gol · {npc:12137} Squibby Overspeck · {zone:1458} Undercity
	["Take the zeppelin from {object:3202}'s tower ({npc:12137}'s side) north to the {zone:1458}."] = "",

	-- Step 58: Apothecary Zinge
	-- {npc:2934} Keeper Bel'dugur
	["{npc:2934}, on the way back to Zinge"] = "{npc:2934}, Zinge'ye dönerken",
	-- {item:8523} Field Testing Kit · {area:976} Gadgetzan
	["the {item:8523} from these errands: keep it, Tanaris Field Sampling hands it back in {area:976}"] = "bu işlerden gelen {item:8523}: sakla, {area:976} kasabasında Tanaris Field Sampling görevi onu geri alır",

	-- Step 59: Undercity
	-- {npc:7825} Oran Snakewrithe · {object:36126} Royal Quarter
	["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",

	-- Step 60: Riding at 40
	["Riding at 40"] = "40. seviyede binicilik",
	-- {quest:97203} Learning to Ride · {npc:4773} Velma Warnam · {area:159} Brill · {npc:4731} Zachariah Post · {zone:1454} Orgrimmar
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97203}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (more colours 20 gold each) beside her. Ride back to the towers for the {zone:1454} zeppelin."] = "Binicilik 40. seviye ister ve 100 altına mal olur; ilk binek ise ücretsiz: eğitim alırken eğitmenin görevini, {quest:97203}, al, ardından eğitmenin yanındaki ahırdan binek görevini al. Her ırk biniciliği kendi ırkının eğitmeninden öğrenir: seninki {area:159} köyündeki {npc:4773}, zeplin kulelerinin biraz kuzeyinde; yanında {npc:4731}'un iskelet atları var (diğer renkler tanesi 20 altın). {zone:1454} zeplini için kulelere geri dön.",
	-- {quest:97203} Learning to Ride
	["{quest:97203}: take it as you train"] = "{quest:97203}: eğitim alırken bu görevi al",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, binicilik eğitmeni",
	-- {npc:4731} Zachariah Post · {npc:4773} Velma Warnam · {area:159} Brill
	["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "İskelet atları: {npc:4731}, {area:159}'de {npc:4773}'ın yanında.",

	-- Step 61: Learning to Ride to Zachariah Post
	-- {quest:97203} Learning to Ride · {npc:4731} Zachariah Post
	["{quest:97203} to {npc:4731}"] = "{quest:97203} görevini {npc:4731}'a götür",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride
	["{npc:4731} takes {quest:97203} once you have trained, then gives you your first skeletal horse for free through the next quest."] = "{npc:4731}, eğitimi aldıktan sonra {quest:97203} görevini teslim alır, sonra sıradaki görevle ilk iskelet atını sana ücretsiz verir.",

	-- Step 62: Your free skeletal horse
	["Your free skeletal horse"] = "Ücretsiz iskelet atın",
	-- {npc:4731} Zachariah Post · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731}'s {quest:96997}: talk to each skeletal horse on show, then go back to {npc:4731} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:4731}'un {quest:96997} görevi: sergilenen her iskelet at ile konuş, sonra {npc:4731}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your skeletal horse"] = "iskelet atını seç",

	-- Step 63: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "{zone:1454} zeplini",

	-- Step 64: Orgrimmar
	-- {zone:1454} Orgrimmar
	["The middle of {zone:1454}"] = "{zone:1454}'ın ortası",

	-- Step 66: Riding at 40
	-- {quest:97194} Learning to Ride · {npc:4752} Kildar · {object:172958} Valley of Honor · {npc:3362} Ogunaro Wolfrunner · {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97194}, as you train, then the mount quest at the stables beside the trainer. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel. Skyborne learn it from {npc:265756} at the {area:17684} in {area:16638} on Zephras Isle, with a free Galestrider through his quests: the skyboat to the isle leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Binicilik 40. seviye ister ve 100 altına mal olur; ilk binek ise ücretsiz: eğitim alırken eğitmenin görevini, {quest:97194}, al, ardından eğitmenin yanındaki ahırdan binek görevini al. {npc:4752}, Orc'lara {object:172958}'da, {npc:3362}'ın barınağının yanında öğretir. Skyborne'lar bunu Zephras Isle'daki {area:16638}'da, {area:17684}'da {npc:265756}'dan öğrenir ve onun görevleriyle ücretsiz bir Galestrider alır: adaya giden gök gemisi, {zone:1456}'un kuzeyindeki {area:17045}'nun güneyindeki uçurumlardan yaklaşık beş dakikada bir kalkar. Irkının diğer binekleri tanesi 20 altın: Koleksiyon, Binekler · 40. seviye altında her biri için bir rehber var.",
	-- {quest:97194} Learning to Ride
	["{quest:97194}: take it as you train"] = "{quest:97194}: eğitim alırken bu görevi al",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, binicilik eğitmeni",
	-- {npc:3362} Ogunaro Wolfrunner · {npc:4752} Kildar
	["Wolves: {npc:3362}, beside {npc:4752}."] = "Kurtlar: {npc:4752}'ın yanında {npc:3362}.",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Riding and Galestriders: {npc:265756}, at the {area:17684} in {area:16638} on Zephras Isle."] = "Binicilik ve Galestriders: {npc:265756}, Zephras Isle'daki {area:16638}'da, {area:17684}'da.",

	-- Step 67: Learning to Ride to Ogunaro Wolfrunner
	-- {quest:97194} Learning to Ride · {npc:3362} Ogunaro Wolfrunner
	["{quest:97194} to {npc:3362}"] = "{quest:97194} görevini {npc:3362}'a götür",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride
	["{npc:3362} takes {quest:97194} once you have trained, then gives you your first wolf for free through the next quest."] = "{npc:3362}, eğitimi aldıktan sonra {quest:97194} görevini teslim alır, sonra sıradaki görevle ilk kurdunu sana ücretsiz verir.",

	-- Step 68: Your free wolf
	["Your free wolf"] = "Ücretsiz kurdun",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:96994} Your First Riding Wolf
	["{npc:3362}'s {quest:96994}: talk to each wolf on show, then go back to {npc:3362} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:3362}'ın {quest:96994} görevi: sergilenen her kurt ile konuş, sonra {npc:3362}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your wolf"] = "kurdunu seç",

	-- Step 70: Riding at 40
	-- {quest:97200} Learning to Ride · {npc:7953} Xar'Ti · {area:367} Sen'jin Village · {zone:1454} Orgrimmar · {zone:1411} Durotar · {npc:7952} Zjolnir
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97200}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:7953} in {area:367}, a short ride south of {zone:1454} down the {zone:1411} road, with {npc:7952}'s raptors (more colours 20 gold each) beside him. Ride back to {zone:1454}'s flight master afterwards."] = "Binicilik 40. seviye ister ve 100 altına mal olur; ilk binek ise ücretsiz: eğitim alırken eğitmenin görevini, {quest:97200}, al, ardından eğitmenin yanındaki ahırdan binek görevini al. Her ırk biniciliği kendi ırkının eğitmeninden öğrenir: seninki {area:367} köyündeki {npc:7953}, {zone:1454}'ın biraz güneyinde, {zone:1411} yolunun aşağısında; yanında {npc:7952}'in raptorları var (diğer renkler tanesi 20 altın). Sonra {zone:1454}'ın uçuş ustasına geri dön.",
	-- {quest:97200} Learning to Ride
	["{quest:97200}: take it as you train"] = "{quest:97200}: eğitim alırken bu görevi al",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, binicilik eğitmeni",
	-- {npc:7952} Zjolnir · {npc:7953} Xar'Ti · {area:367} Sen'jin Village
	["Raptors: {npc:7952}, beside {npc:7953} in {area:367}."] = "Raptor'lar: {area:367} köyünde, {npc:7953}'nin yanında {npc:7952}.",

	-- Step 71: Learning to Ride to Zjolnir
	-- {quest:97200} Learning to Ride · {npc:7952} Zjolnir
	["{quest:97200} to {npc:7952}"] = "{quest:97200} görevini {npc:7952}'e götür",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride
	["{npc:7952} takes {quest:97200} once you have trained, then gives you your first raptor for free through the next quest."] = "{npc:7952}, eğitimi aldıktan sonra {quest:97200} görevini teslim alır, sonra sıradaki görevle ilk raptor'ını sana ücretsiz verir.",

	-- Step 72: Your free raptor
	["Your free raptor"] = "Ücretsiz raptor'un",
	-- {npc:7952} Zjolnir · {quest:96989} Your First Riding Raptor
	["{npc:7952}'s {quest:96989}: talk to each raptor on show, then go back to {npc:7952} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:7952}'in {quest:96989} görevi: sergilenen her raptor ile konuş, sonra {npc:7952}'e dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your raptor"] = "raptor'unu seç",

	-- Step 73: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 75: Thunder Bluff
	-- {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["Your trainer is in {zone:1456}: {npc:3033} (Druids) on {area:1639}, {npc:246344} (Paladins)."] = "Eğitmenin {zone:1456}'ta: {area:1639}'da {npc:3033} (Druid'ler), {npc:246344} (Paladin'ler).",

	-- Step 77: Riding at 40
	-- {quest:97204} Learning to Ride · {npc:3690} Kar Stormsinger · {area:222} Bloodhoof Village · {npc:3685} Harb Clawhoof · {zone:1456} Thunder Bluff
	["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97204}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (more colours 20 gold each) beside him. Ride back up to {zone:1456}'s flight master afterwards."] = "Binicilik 40. seviye ister ve 100 altına mal olur; ilk binek ise ücretsiz: eğitim alırken eğitmenin görevini, {quest:97204}, al, ardından eğitmenin yanındaki ahırdan binek görevini al. Her ırk biniciliği kendi ırkının eğitmeninden öğrenir: seninki {area:222} köyündeki {npc:3690}; yanında {npc:3685}'un kodoları var (diğer renkler tanesi 20 altın). Sonra yukarı, {zone:1456}'un uçuş ustasına geri çık.",
	-- {quest:97204} Learning to Ride
	["{quest:97204}: take it as you train"] = "{quest:97204}: eğitim alırken bu görevi al",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, binicilik eğitmeni",
	-- {npc:3685} Harb Clawhoof · {npc:3690} Kar Stormsinger · {area:222} Bloodhoof Village
	["Kodos: {npc:3685}, beside {npc:3690} in {area:222}."] = "Kodolar: {area:222} köyünde, {npc:3690}'ın yanında {npc:3685}.",

	-- Step 78: Learning to Ride to Harb Clawhoof
	-- {quest:97204} Learning to Ride · {npc:3685} Harb Clawhoof
	["{quest:97204} to {npc:3685}"] = "{quest:97204} görevini {npc:3685}'a götür",
	-- {npc:3685} Harb Clawhoof · {quest:97204} Learning to Ride
	["{npc:3685} takes {quest:97204} once you have trained, then gives you your first kodo for free through the next quest."] = "{npc:3685}, eğitimi aldıktan sonra {quest:97204} görevini teslim alır, sonra sıradaki görevle ilk kodonu sana ücretsiz verir.",

	-- Step 79: Your free kodo
	["Your free kodo"] = "Ücretsiz kodon",
	-- {npc:3685} Harb Clawhoof · {quest:96982} Your First Riding Kodo
	["{npc:3685}'s {quest:96982}: talk to each kodo on show, then go back to {npc:3685} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:3685}'un {quest:96982} görevi: sergilenen her kodo ile konuş, sonra {npc:3685}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your kodo"] = "kodonu seç",

	-- Step 80: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "{area:484} karakoluna uç",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 81: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "{area:976}'a uç",

	-- Step 84: Ratchet for the Felsteed
	-- {area:392} Ratchet
	["{area:392} for the Felsteed"] = "Felsteed için {area:392}",
	-- {zone:1454} Orgrimmar · {area:392} Ratchet · {npc:6251} Strahad Farsan
	["Fly from {zone:1454} to {area:392}; {npc:6251} stands on the hill above the docks."] = "{zone:1454}'dan {area:392}'e uç; {npc:6251} rıhtımın yukarısındaki tepede duruyor.",

	-- Step 85: Fly to Freewind Post
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

	-- Step 91: Gadgetzan
	-- {area:976} Gadgetzan · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["Flown in: {area:976}'s quests first, by the flight master, then the {area:2240} is a short ride north over the {zone:1446} border."] = "Uçarak geldiysen: önce uçuş ustasının yanındaki {area:976} görevleri, ardından {area:2240} kuzeyde, {zone:1446} sınırının ötesinde kısa bir yolculuk mesafesinde.",

	-- Step 92: Chief Engineer Bilgewhizzle
	-- {npc:7407} Chief Engineer Bilgewhizzle · {npc:5204} Apothecary Zinge · {item:8523} Field Testing Kit
	["{npc:7407}: {npc:5204}'s {item:8523}, if you carry it"] = "",
	-- {npc:7407} Chief Engineer Bilgewhizzle
	["{npc:7407}: the water pouches come from the same Wastewander camps"] = "{npc:7407}: su keseleri aynı Wastewander kamplarından çıkar",

	-- Step 93: Gadgetzan
	-- {area:978} Zul'Farrak · {quest:2864} Tran'rek · {npc:7804} Trenton Lighthammer · {quest:3042} Troll Temper
	["For your {area:978} run, in the next guide: {quest:2864} wants scarab shells, and {npc:7804}, a short walk from the flight master, {quest:3042} from the Sandfury trolls."] = "Bir sonraki rehberdeki {area:978} turun için: {quest:2864} skarabe kabukları istiyor; uçuş ustasından kısa bir yürüyüş uzaklıktaki {npc:7804} de Sandfury trollerinden {quest:3042} istiyor.",

	-- Step 94: Mirage Raceway
	-- {area:976} Gadgetzan · {zone:1446} Tanaris · {area:484} Freewind Post · {area:2240} Mirage Raceway · {area:439} Shimmering Flats · {npc:4454} Fizzle Brassbolts · {npc:4630} Pozzik · {npc:4709} Zamek
	["Flown in to {area:976}: the raceway is a short ride north over the {zone:1446} border.\nThe road from {area:484} to {zone:1446} runs past the {area:2240} on the {area:439}: {npc:4454} is in the gnomes' camp beside the track, {npc:4630} and {npc:4709} by the goblins' camp. {npc:4630} first, then {npc:4709}, who runs off to keep Rizzle busy; then take Rizzle's plans from the gnomes' camp and bring them back to {npc:4630}."] = "{area:976} kasabasına uçarak geldiysen: yarış pisti kuzeyde, {zone:1446} sınırının ötesinde kısa bir yolculuk mesafesinde.\n{area:484}'tan {zone:1446}'e giden yol, {area:439} üzerindeki {area:2240}'in yanından geçer: {npc:4454} pistin yanındaki gnome kampında, {npc:4630} ve {npc:4709} ise goblin kampının yanında. Önce {npc:4630}, sonra Rizzle'ı oyalamak için koşarak uzaklaşan {npc:4709}; ardından Rizzle'ın planlarını gnome kampından al ve {npc:4630}'e geri getir.",
	-- {npc:4454} Fizzle Brassbolts · {quest:1137} News for Fizzle · {zone:1418} Badlands
	["{npc:4454}: {quest:1137}, from Martek in the {zone:1418}"] = "{npc:4454}: {quest:1137}, {zone:1418} bölgesindeki Martek'ten",
	-- {npc:4630} Pozzik · {npc:2496} Baron Revilgaz · {area:35} Booty Bay
	["{npc:4630}: {npc:2496}'s word, from {area:35}"] = "{npc:4630}: {area:35}'den {npc:2496}'ın haberi",
	-- {npc:4706} Razzeric · {npc:4630} Pozzik
	["{npc:4706}, beside {npc:4630}"] = "{npc:4630}'in yanında {npc:4706}",
	-- {quest:1187} Razzeric's Tweaking · {item:5862} Seaforium Booster · {zone:1445} Dustwallow Marsh
	["{quest:1187}: {item:5862} in {zone:1445} (40-50/03), handed in on 40-50/04"] = "",

	-- Step 95: Kravel Koalbeard
	-- {npc:4452} Kravel Koalbeard · {npc:4630} Pozzik · {area:2240} Mirage Raceway
	["{npc:4452} stands beside {npc:4630} at the {area:2240}."] = "",
	-- {npc:4452} Kravel Koalbeard · {quest:1117} Rumors for Kravel · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:4452}: {quest:1117}, from {npc:773} in {area:35}"] = "",
	-- {npc:4452} Kravel Koalbeard · {quest:1118} Back to Booty Bay · {npc:2498} Crank Fizzlebub · {zone:1425} Hinterlands · {area:35} Booty Bay
	["{npc:4452}: {quest:1118}, for {npc:2498} on the {zone:1425} guide's {area:35} stop"] = "",

	-- Step 96: To Gadgetzan
	-- {area:976} Gadgetzan
	["To {area:976}"] = "{area:976} kasabasına",

	-- Step 97: Gadgetzan
	-- {area:976} Gadgetzan · {zone:1446} Tanaris
	["{area:976} is the walled goblin town just past the {zone:1446} border."] = "{area:976}, {zone:1446} sınırının hemen ötesindeki surlarla çevrili goblin kasabası.",
	-- {npc:7407} Chief Engineer Bilgewhizzle · {npc:5204} Apothecary Zinge · {item:8523} Field Testing Kit
	-- was: ["{npc:7407}: {npc:5204}'s {item:8523}, from the {zone:1458}"] = "{npc:7407}: {zone:1458}'den getirdiğin, {npc:5204}'nin {item:8523}'i"
	["{npc:7407}: {npc:5204}'s {item:8523}"] = "",

	-- Step 99: Noonshade Ruins: kill these as you meet them
	-- {area:1937} Noonshade Ruins
	["{area:1937}: kill these as you meet them"] = "{area:1937}: bunları karşına çıktıkça öldür",
	-- {area:976} Gadgetzan
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["The bandits and thieves camp in the dunes east of {area:976}. Every Wastewander can carry a water pouch: Luglunket wants five, and Bilgewhizzle five more.\nCareful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen."] = "Haydutlar ve hırsızlar {area:976} kasabasının doğusundaki kumullarda kamp kurmuş. Her Wastewander su kesesi taşıyabilir: Luglunket beş tane istiyor, Bilgewhizzle de beş tane daha.\nDikkat: Wastewander Rogue'lar (43-44. seviye) gizlenerek ilerler, bu yüzden görünmeden yaklaşabilirler.",

	-- Step 100: Gadgetzan
	-- {zone:1446} Tanaris
	["Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, for the {zone:1446} guide at about 48, on the way back north from Scrimshank's hive."] = "Bilgewhizzle'ın verdiği Model 4711-FTZ Power Source'u sakla: {zone:1446} rehberinde, yaklaşık 48. seviyede, Scrimshank'in kovanından kuzeye dönerken iki saatlik süresi olan Tanaris Field Sampling görevini başlatır.",

	-- Step 101: Steamwheedle Port
	["Ride north-east to the goblin harbour on the coast."] = "Kuzeydoğuya, kıyıdaki goblin limanına git.",
	-- {quest:2781} WANTED: Caliph Scorpidsting · {zone:1446} Tanaris
	["{quest:2781} (46): saved for the next {zone:1446} guide at 46.5+"] = "",
	-- {quest:2875} WANTED: Andre Firebeard · {zone:1446} Tanaris
	["{quest:2875} (45): saved for the next {zone:1446} guide at 46.5+"] = "",
	-- {npc:7882} Security Chief Bilgewhizzle
	["{npc:7882}, inside"] = "{npc:7882}, içeride",
	-- {npc:7882} Security Chief Bilgewhizzle · {quest:97530} Dunemaul Dues · {zone:1446} Tanaris
	["{npc:7882}: {quest:97530}, worked on the {zone:1446} guide's Dunemaul stop"] = "",
	-- {npc:7881} Stoley
	["{npc:7881}, inside"] = "{npc:7881}, içeride",
	-- {npc:8579} Yeh'kinya · {zone:1444} Feralas
	["{npc:8579}: the screechers live in {zone:1444}, on this guide's west sweep"] = "{npc:8579}: screecher'lar {zone:1444} bölgesinde yaşar, bu rehberin batı turunda",
	-- {npc:260405} Wharfmaster Steamfizzle · {zone:2548} Riverglades
	["{npc:260405}, on the pier: Friz's errand from the {zone:2548}, if you carry it"] = "İskelede {npc:260405}: üzerindeyse {zone:2548} bölgesinden Friz'in işi",

	-- Step 102: Steamwheedle Port: Tazzik
	-- {npc:260857} Tazzik · {quest:95312} Coming to Collect · {npc:220984} Fizbuz Mithril · {area:976} Gadgetzan
	["{npc:260857}: {quest:95312}, for {npc:220984} in {area:976}"] = "",

	-- Step 103: Waterspring Field: kill these as you meet them
	-- {area:985} Waterspring Field
	["{area:985}: kill these as you meet them"] = "{area:985}: karşına çıktıkça bunları öldür",
	-- {area:976} Gadgetzan · {npc:7847} Caliph Scorpidsting · {zone:1446} Tanaris
	-- plural, as words: Wastewander Rogues = {npc:5615} Wastewander Rogue
	["Ride south-west to the Wastewander camps south-east of {area:976}: shadow mages, rogues and assassins (43-45). Leave {npc:7847} (46) in the eastern camp for your next {zone:1446} visit at 47+.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp."] = "",

	-- Step 105: Fizbuz Mithril
	-- {npc:220984} Fizbuz Mithril · {quest:95321} Tazzik's Dues · {area:977} Steamwheedle Port
	["{npc:220984}: {quest:95321}, back at {area:977}"] = "",

	-- Step 106: Lost Rigger Cove: kill these as you meet them
	-- {area:1336} Lost Rigger Cove
	["{area:1336}: kill these as you meet them"] = "{area:1336}: bunları karşına çıktıkça öldür",
	-- {npc:7883} Andre Firebeard · {zone:1446} Tanaris · {item:9276} Pirate's Footlocker · {item:9250} Ship Schedule · {area:977} Steamwheedle Port
	["Ride south-east to the coast, where the Southsea pirates hold the cove. The stolen cargo lies upstairs on the docks at its far end; leave {npc:7883} (45) for your next {zone:1446} visit at 46.5+. Any pirate can drop a hat, the kidnappers most often.\nThe cove's pirates sometimes drop a {item:9276}: open it, and if it holds a {item:9250}, read it to start a quest for the Security Chief in {area:977}."] = "",
	["Upstairs"] = "Üst kat",
	-- {item:9250} Ship Schedule · {item:9276} Pirate's Footlocker
	["{item:9250}, from a {item:9276}"] = "{item:9250}, bir {item:9276} içinden",

	-- Step 107: Steamwheedle Port
	-- {npc:7881} Stoley · {npc:15165} Haughty Modiste · {area:1336} Lost Rigger Cove · {area:976} Gadgetzan
	["Ride north back to the port: {npc:7881}, the {npc:15165} and the Security Chief take what {area:1336} gave you. Then ride west to {area:976}'s flight master."] = "",
	-- {area:35} Booty Bay · {zone:1425} Hinterlands
	["for {area:35}, on the {zone:1425} guide's {area:35} stop"] = "",
	-- {npc:7882} Security Chief Bilgewhizzle · {item:9250} Ship Schedule
	["{npc:7882}: the {item:9250}, if the cove gave you one"] = "{npc:7882}: koydan çıktıysa {item:9250}",

	-- Step 108: Steamwheedle Port: Tazzik's Dues
	-- {npc:260857} Tazzik · {zone:2548} Riverglades
	["{npc:260857}'s follow-up goes back to the {zone:2548}: skip it."] = "",

	-- Step 109: Fly to Freewind Post
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} uçuş ustası",

	-- Step 111: Camp Mojache
	-- {npc:7777} Rok Orhan · {area:1099} Camp Mojache
	["{npc:7777} walks around {area:1099}: look inside the circle on the map"] = "{npc:7777} {area:1099} kampının çevresinde dolaşır: haritadaki çemberin içine bak",
	-- {npc:8115} Witch Doctor Uzer'i · {npc:263190} Tan'jani · {zone:2548} Riverglades
	["{npc:8115}: {npc:263190}'s errand from the {zone:2548}, if you carry it"] = "{npc:8115}: üzerindeyse {zone:2548} bölgesinden {npc:263190}'nin işi",
	-- {npc:8115} Witch Doctor Uzer'i · {zone:1454} Orgrimmar
	["{npc:8115}: for {zone:1454}, around level 47"] = "{npc:8115}: {zone:1454} için, 47. seviye civarında",
	-- {npc:7854} Jangdor Swiftstrider
	["{npc:7854}, inside"] = "İçeride {npc:7854}",

	-- Step 112: Gordunni Outpost
	-- {npc:222233} Ohk'zi · {item:9466} Orwin's Shovel · {object:144064} Gordunni Dirt Mound
	["North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it.\nCareful: {npc:222233} (level 43, elite) stands in the outpost: pull the ogres out to you, away from him.\nUse {item:9466} on each {object:144064} around the outpost: the arrow goes from mound to mound."] = "Gnoll'ların kuzeyinde ogre'lar bir tepedeki karakolu tutuyor; ogre-magi'leri kendine çek. Kobalt karakolun çevresindeki toprak yığınlarında, parşömen ise içeride, yerde duruyor.\nDikkat: karakolda {npc:222233} (43. seviye, elit) duruyor: ogre'ları ondan uzağa, kendine çek.\nKarakolun çevresindeki her {object:144064} üzerinde {item:9466} kullan: ok seni yığından yığına götürür.",

	-- Step 113: Woodpaw north camp
	["Woodpaw north camp"] = "Woodpaw kuzey kampı",
	["The Woodpaw gnolls camp in the hills just north-west of Mojache; any of them can drop a mane.\nCareful: Every Woodpaw gnoll except the Alpha runs off for help at 15% health, which can pull more gnolls into the fight."] = "Woodpaw gnoll'ları Mojache'nin hemen kuzeybatısındaki tepelerde kamp kurmuş; hepsi yele düşürebilir.\nDikkat: Alpha dışındaki her Woodpaw gnoll'u %15 canda yardım çağırmak için kaçar; bu da savaşa daha fazla gnoll çekebilir.",

	-- Step 114: Camp Mojache
	-- {quest:2863} Alpha Strike
	["{quest:2863}: one hour from now"] = "{quest:2863} görevi: şu andan itibaren bir saatin var",

	-- Step 115: Feralas: kill these as you meet them
	-- {zone:1444} Feralas
	["{zone:1444}: kill these as you meet them"] = "{zone:1444}: karşına çıktıkça bunları öldür",
	["The sprite darters flit over the grove just west of Mojache; nearly every one drops a wing. The Woodpaw alphas lead the camps south-west of it: kill them within the hour.\nCareful: Most Alphas sit in small tent camps with 2-4 other gnolls that join the fight, and other gnolls patrol between the camps."] = "Sprite darter'lar Mojache'nin hemen batısındaki korunun üzerinde uçuşur; neredeyse her biri kanat düşürür. Korunun güneybatısındaki kamplara Woodpaw alpha'ları önderlik eder: bir saat içinde onları öldür.\nDikkat: Alpha'ların çoğu, savaşa katılan 2-4 başka gnoll'la birlikte küçük çadır kamplarında oturur; kampların arasında başka gnoll'lar da devriye gezer.",

	-- Step 117: Grimtotem camp
	["Grimtotem camp"] = "Grimtotem kampı",
	-- {npc:222286} Namida Grimtotem
	["The Grimtotem tauren camp beside the sprite darters' grove; raiders, naturalists and shamans all carry horns.\nCareful: {npc:222286} (level 43, elite) stands in the camp: pull the raiders and shamans away from her."] = "Grimtotem Tauren'leri sprite darter'ların korusunun yanında kamp kurmuş; raider'ların, naturalist'lerin ve shaman'ların hepsi boynuz taşır.\nDikkat: kampta {npc:222286} (43. seviye, elit) duruyor: raider'ları ve shaman'ları ondan uzağa çek.",

	-- Step 118: Woodpaw battle map
	["Woodpaw battle map"] = "Woodpaw savaş haritası",
	["The battle map lies in the Woodpaw camp south of Mojache."] = "Savaş haritası Mojache'nin güneyindeki Woodpaw kampında duruyor.",

	-- Step 119: Camp Mojache
	-- {npc:7875} Hadoken Swiftstrider · {quest:7731} Stinglasher · {zone:1445} Dustwallow Marsh · {quest:7730} Zukk'ash Infestation · {area:1101} The Writhing Deep · {area:1099} Camp Mojache
	["Carrying Tabetha's Task? {npc:7875} doesn't offer {quest:7731} while it is in your quest log: hand it in to Tabetha in {zone:1445} or abandon it first. Keep {quest:7730} and {quest:7731} (47): you clear {area:1101} on your {area:1099} hearth at the end of the Dustwallow guide (at 46.5+)."] = "",
	-- {zone:1454} Orgrimmar
	["for {zone:1454}, around level 47"] = "{zone:1454} için, 47. seviye civarında",

	-- Step 120: Ruins of Isildien: kill these as you meet them
	-- {area:2522} Ruins of Isildien
	["{area:2522}: kill these as you meet them"] = "{area:2522}: karşına çıktıkça bunları öldür",
	-- {area:1105} Feral Scar Vale
	["Ride west from the hive to the ogre ruins below {area:1105}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb.\nCareful: the Mage-Lords (45-46) and the Shamans cast from range and the ruins are packed: pull one at a time from the edge."] = "Kovandan batıya, {area:1105} vadisinin aşağısındaki ogre harabelerine git. Harabeler shaman, warlock ve mauler'larla dolu; güney uçtaki Mage-Lord'lar küreyi taşır.\nDikkat: Mage-Lord'lar (45-46) ve Shaman'lar uzaktan büyü yapar, harabeler de kalabalık: kenardan birer birer çek.",
	-- {npc:5234} Gordunni Mauler · {area:2522} Ruins of Isildien
	["{npc:5234} walks around {area:2522}: look inside the circle on the map"] = "{npc:5234} {area:2522} harabelerinin çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 121: Feral Scar Vale yetis
	-- {area:1105} Feral Scar Vale
	["{area:1105} yetis"] = "{area:1105} yetileri",
	-- {area:1105} Feral Scar Vale
	["North-west of the ruins, the yetis den in {area:1105}; every yeti there can drop a thick hide."] = "Harabelerin kuzeybatısında yetiler {area:1105} vadisindeki inlerde yaşar; oradaki her yeti kalın deri düşürebilir.",

	-- Step 122: Rogue Vale screechers
	["Rogue Vale screechers"] = "Rogue Vale screecher'ları",
	-- {area:1099} Camp Mojache · {area:1105} Feral Scar Vale · {item:10699} Yeh'kinya's Bramble · {npc:8579} Yeh'kinya · {area:977} Steamwheedle Port · {zone:1446} Tanaris
	-- plural, as words: Rogue Vale Screechers = {npc:5308} Rogue Vale Screecher
	["On the way back north-east towards {area:1099}, the Rogue Vale Screechers (44-46) hunt the open ground north of {area:1105}. Kill one, use {item:10699} on its body before you loot it, then talk to the spirit that rises: it is friendly. Three spirits in all; {npc:8579} takes them in {area:977} on your next {zone:1446} visit."] = "Kuzeydoğuya, {area:1099} kampına dönerken Rogue Vale Screecher'lar (44-46) {area:1105} vadisinin kuzeyindeki açık arazide avlanır. Birini öldür, ganimetini toplamadan önce cesedinin üzerinde {item:10699} kullan, sonra yükselen ruhla konuş: dosttur. Toplam üç ruh; bir sonraki {zone:1446} ziyaretinde {area:977}'ta {npc:8579} bunları teslim alır.",

	-- Step 123: OOX-22/FE Distress Beacon
	-- {zone:1444} Feralas
	["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest."] = "Sadece imdat işaretin varsa: {zone:1444} bölgesindeki her hayvan, gnoll ya da ogre onu düşürebilir, yaklaşık yüz öldürmede bir; görevi başlatmak için kullan.",

	-- Step 124: Homing Robot OOX-22/FE
	-- {area:1105} Feral Scar Vale · {area:1108} Forgotten Coast · {area:35} Booty Bay
	["The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Robot, {area:1105} vadisinin kuzey tarafında, harabelerin hemen kuzeybatısındaki küçük bir mağarada oturuyor. Onu {area:1108} kıyısındaki iskeleye kadar eskort et; yolda yetiler ve goriller pusu kurar. Ödülü, daha sonraki bir ziyaret için {area:35}'de seni bekliyor.\nDikkat: Eskort sırasında üç pusu çıkar ve robot her birinden önce seni uyarır. İlki 3 yeti; robot mağaradan çıkıp yola doğru tırmanmaya başladığı anda. İkincisi 3 goril; uçurum boyunca uzanan patikada. Üçüncüsü yaklaşık 4 gnoll, biri büyücü; rotanın iskeleye doğru saptığı yerde.",

	-- Step 125: Camp Mojache
	-- {zone:1444} Feralas
	["the Rage Scar yetis, on the next visit to {zone:1444}"] = "Rage Scar yetileri, bir sonraki {zone:1444} ziyaretinde",
	-- {zone:1454} Orgrimmar · {zone:2652} Shen'dralas
	["for {zone:1454}, after {zone:2652}"] = "{zone:1454} için, {zone:2652}'tan sonra",
	-- {zone:2652} Shen'dralas · {area:1099} Camp Mojache · {zone:1443} Desolace · {zone:1454} Orgrimmar · {npc:4485} Belgrom Rockmaul · {npc:7311} Uthel'nay · {quest:7730} Zukk'ash Infestation · {quest:7731} Stinglasher
	["{zone:2652} is next, a ride north from {area:1099} into {zone:1443}: keep your {zone:1454} hand-ins (Neeru, {npc:4485}, {npc:7311}) for the flight there after it, and keep {quest:7730} and {quest:7731} for your {area:1099} hearth at the end of the Dustwallow guide."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Below ground"] = "Yer altında",
	-- ["Carrying Tabetha's Task? {npc:7875} doesn't offer {quest:7731} while it is in your quest log: hand it in to Tabetha in {zone:1445} or abandon it first."] = "Tabetha's Task sende mi? Görev günlüğündeyken {npc:7875} {quest:7731} görevini vermez: önce onu {zone:1445} bölgesindeki Tabetha'ya teslim et ya da iptal et.",
	-- ["Fly to the {area:1497}"] = "{area:1497}'ye uç",
	-- ["From {area:75}'s flight master, fly to the {area:1497} (by way of {area:340}): {npc:5204}'s errands and your {area:1497} training, then the zeppelin from the towers outside the city to {zone:1454}."] = "{area:75}'ın uçuş ustasından {area:1497}'ye uç ({area:340} üzerinden): {npc:5204}'nin işleri ve {area:1497}'deki eğitimin, sonra şehrin dışındaki kulelerden {zone:1454}'a giden zeplin.",
	-- ["Ironjaw Basilisks"] = "Ironjaw Basilisk'ler",
	-- ["Only with the distress beacon: any beast, gnoll or ogre in {zone:1444} can drop it, about one kill in a hundred; use it to start the quest. The robot sits in a small cave on the north side of {area:1105}, just north-west of the ruins. Escort it to the dock on the {area:1108}; yetis and gorillas ambush you on the way. Its reward waits in {area:35} for a later visit.\nCareful: Three ambushes spawn during the escort, and the robot warns you before each one. The first is 3 yetis, just after the robot leaves the cave and climbs toward the road. The second is 3 gorillas, on the path that runs along the cliff. The third is about 4 gnolls, one of them a caster, where the route turns off toward the dock."] = "Sadece imdat işaretin varsa: {zone:1444} bölgesindeki her hayvan, gnoll ya da ogre onu düşürebilir, yaklaşık yüz öldürmede bir; görevi başlatmak için kullan. Robot, {area:1105} vadisinin kuzey tarafında, harabelerin hemen kuzeybatısındaki küçük bir mağarada oturuyor. Onu {area:1108} kıyısındaki iskeleye kadar eskort et; yolda yetiler ve goriller pusu kurar. Ödülü, daha sonraki bir ziyaret için {area:35}'de seni bekliyor.\nDikkat: Eskort sırasında üç pusu çıkar ve robot her birinden önce seni uyarır. İlki 3 yeti; robot mağaradan çıkıp yola doğru tırmanmaya başladığı anda. İkincisi 3 goril; uçurum boyunca uzanan patikada. Üçüncüsü yaklaşık 4 gnoll, biri büyücü; rotanın iskeleye doğru saptığı yerde.",
	-- ["Raptors: Zjolnir, beside {npc:7953} in {area:367}."] = "Raptor'lar: {area:367} köyünde, {npc:7953}'nin yanında Zjolnir.",
	-- ["Ride east to the Skullsplitter ruins east of the Venture Co. mine. The headhunters, berserkers and hunters roam the ruins.\n{npc:1059} (45) carries the Broken Armor for {quest:586}: he walks the south-western ruins with two guards and sometimes stands in a small cave there. Pull the guards first.\nCareful: {npc:1060}, an elite troll (level 44), stands in the southern ruins around 47.7,44.3: pull the headhunters and berserkers away from him."] = "Doğuya, Venture Co. madeninin doğusundaki Skullsplitter harabelerine git. Harabelerde kelle avcıları, berserker'lar ve avcılar dolaşır.\n{npc:1059} (45), {quest:586} görevi için gereken Broken Armor'ı taşıyor: iki muhafızla güneybatı harabelerinde dolaşır, bazen de oradaki küçük bir mağarada durur. Önce muhafızları çek.\nDikkat: elit bir trol olan {npc:1060} (44. seviye) güney harabelerinde, 47.7,44.3 civarında duruyor: kelle avcılarını ve berserker'ları ondan uzağa çek.",
	-- ["Ride north-east back to the port: {npc:7881}, the {npc:15165} and the Security Chief take what {area:1336} gave you. {area:976} is west of it."] = "Kuzeydoğuya, limana geri dön: {area:1336} koyundan aldıklarını {npc:7881}, {npc:15165} ve Security Chief teslim alır. {area:976} limanın batısında.",
	-- ["Ride south along the road towards {area:35}; the basilisks bask on the rocks east of it in the middle of the jungle. Their shards drop often."] = "Yol boyunca güneye, {area:35}'e doğru git; baziliskler ormanın ortasında, yolun doğusundaki kayalarda güneşleniyor. Parçaları sık düşer.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:3690} in {area:222}, with {npc:3685}'s kodos (20 gold each) beside him. Ride back up to {zone:1456}'s flight master afterwards."] = "Binicilik 40. seviye ister ve 100 altına mal olur; öğrendiğinde bir binek de alırsın. Her ırk biniciliği kendi ırkının eğitmeninden öğrenir: seninki {area:222} köyündeki {npc:3690}, yanında da {npc:3685}'un kodoları (tanesi 20 altın). Ardından {zone:1456}'ın uçuş ustasına geri çık.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (20 gold each) beside her. Ride back to the towers for the {zone:1454} zeppelin."] = "Binicilik 40. seviye ister ve 100 altına mal olur; öğrendiğinde bir binek de alırsın. Her ırk biniciliği kendi ırkının eğitmeninden öğrenir: seninki zeplin kulelerinin biraz kuzeyindeki {area:159}'de {npc:4773}; yanında da {npc:4731}'un iskelet atları (tanesi 20 altın). {zone:1454} zeplini için kulelere geri dön.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:7953} in {area:367}, a short ride south of {zone:1454} down the {zone:1411} road, with Zjolnir's raptors (20 gold each) beside him. Ride back to {zone:1454}'s flight master afterwards."] = "Binicilik 40. seviye ister ve 100 altına mal olur; öğrendiğinde bir binek de alırsın. Her ırk biniciliği kendi ırkının eğitmeninden öğrenir: seninki {area:367} köyündeki {npc:7953}; {zone:1454}'ın güneyinde, {zone:1411} yolundan kısa bir yolculuk mesafesinde, yanında da Zjolnir'in raptor'ları (tanesi 20 altın). Ardından {zone:1454}'ın uçuş ustasına geri dön.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel. Skyborne learn it from {npc:265756} at the {area:17684} in {area:16638} on Zephras Isle, with a Galestrider: the skyboat to the isle leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes. Your race's other mounts are 20 gold each: Collectibles, Mounts · Level 40 has a guide for each."] = "Binicilik 40. seviye ister ve 100 altına mal olur; öğrendiğinde bir binek de alırsın. Orc'lara {object:172958}'da, {npc:3362}'ın kulübesinin yanında {npc:4752} öğretir. Skyborne'lara ise Zephras Isle'daki {area:16638} içinde, {area:17684}'da {npc:265756} öğretir ve bir Galestrider verir: adaya giden gökgemisi {zone:1456}'ın kuzeyinde, {area:17045}'nun güneyindeki uçurumlardan yaklaşık beş dakikada bir kalkar. Irkının diğer binekleri tanesi 20 altın: her biri için Koleksiyon, Binekler · Seviye 40 altında bir rehber var.",
	-- ["South along the coast, the Southsea pirates hold the cove. {npc:7883} and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often.\nCareful: Two or three pirates stand with {npc:7883} (45), and many more pirates from the town join the fight once it starts: pull his guards away from him first.\nThe cove's pirates sometimes drop a {item:9276}: open it, and if it holds a {item:9250}, read it to start a quest for the Security Chief in {area:977}."] = "Kıyı boyunca güneyde Southsea korsanları koyu tutuyor. {npc:7883} ve çalınan kargo koyun en ucundaki rıhtımda. Her korsan şapka düşürebilir, en sık da adam kaçıranlar.\nDikkat: {npc:7883} (45) ile birlikte iki üç korsan duruyor ve savaş başlayınca kasabadan çok daha fazla korsan katılır: önce muhafızlarını ondan uzağa çek.\nKoyun korsanları bazen {item:9276} düşürür: aç, içinden {item:9250} çıkarsa oku; {area:977}'taki Security Chief için bir görev başlatır.",
	-- ["Stranglethorn's errands are done: from {object:3202}'s flight master, fly on to {area:75} for the swamp's coast and {area:1978}, which fit you now."] = "Stranglethorn'daki işler bitti: artık sana uygun olan bataklık kıyısı ve {area:1978} için {object:3202}'un uçuş ustasından {area:75}'a uç.",
	-- ["The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore."] = "Marsh Murloc'lar karakolun güneyindeki sahilde yaşar; Inkspewer'lar karakolun doğusundaki kıyı boyunca, Flesheater'lar ise daha batıda, batı kıyısındaki kulübelerin çevresinde.",
	-- ["The Zukk'ash hive burrows into the hills south-east of the camp; {quest:7731} waits in its deepest chamber.\nCareful: {quest:7731} is level 47: clear the hive around him and pull him alone at full health."] = "Zukk'ash kovanı kampın güneydoğusundaki tepelerin içine uzanır; {quest:7731} en derin odasında bekliyor.\nDikkat: {quest:7731} 47. seviye: çevresindeki kovanı temizle ve onu tam canla, tek başına çek.",
	-- ["The flight lands at {object:3202}. Stranglethorn's harder errands, carried from your first visit, fit you now: the Skullsplitter chief, Zanzil's camps, {area:35}'s pirates, the naga coast and {npc:1514}, before the {zone:1435} and the {zone:1458}. The {object:2076} beside Nimboya has the Skullsplitter chief's quest."] = "Uçuş {object:3202}'da iner. İlk ziyaretinden kalan, Stranglethorn'un daha zor işleri artık sana uygun: Skullsplitter şefi, Zanzil'in kampları, {area:35}'in korsanları, naga kıyısı ve {npc:1514}; hepsi {zone:1435} ve {zone:1458}'den önce. Nimboya'nın yanındaki {object:2076}, Skullsplitter şefinin görevini veriyor.",
	-- ["The flight lands at {object:3202}: {npc:2519} and {npc:2465}, then back to the flight master."] = "Uçuş {object:3202}'da iner: {npc:2519} ve {npc:2465}, sonra uçuş ustasına geri dön.",
	-- ["The hunters also drop {npc:737}'s tusks and {npc:2519}'s necklaces. Collect any you still need during the cauldron hunt."] = "Avcılar ayrıca {npc:737} için dişler ve {npc:2519} için kolyeler düşürür. Kazan avı sırasında hâlâ eksik olanları topla.",
	-- ["The same murloc shore again: Inkspewers east of the post, Flesheaters around the western huts, and the Oracles among both."] = "Yine aynı murlok kıyısı: karakolun doğusunda Inkspewer'lar, batıdaki kulübelerin çevresinde Flesheater'lar, her ikisinin arasında da Oracle'lar.",
	-- ["The shadow mages, rogues and assassins camp south-east of {area:976}.\nSouth-east of Gadgetzan the Wastewander bandits camp in the dunes; {npc:7847} stands in the eastern camp.\nCareful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp.\nCareful: Two stealthed Wastewander Rogues travel with him wherever he goes. At his spawn camp, two shadowmages and their minions are close enough to join a fight with him. Out by the towers you can fight him without them."] = "Gölge büyücüleri, rogue'lar ve suikastçılar {area:976} kasabasının güneydoğusunda kamp kurmuş.\nGadgetzan kasabasının güneydoğusundaki kumullarda Wastewander haydutları kamp kurmuş; {npc:7847} doğudaki kampta duruyor.\nDikkat: Wastewander Rogue'lar savaş dışındayken Sneak'i açık tutar, bu yüzden bir kampta başlattığın savaşa gizlenmiş rogue'lar katılabilir.\nDikkat: Gittiği her yere iki gizlenmiş Wastewander Rogue onunla birlikte gelir. Doğduğu kampta iki gölge büyücüsü ve hizmetkârları onunla olan savaşa katılacak kadar yakındır. Dışarıda, kulelerin yanında onlarsız savaşabilirsin.",
	-- ["Tusks and necklaces on the Skullsplitter hunt"] = "Skullsplitter avında dişler ve kolyeler",
	-- ["Zul'Mamwe"] = "Zul'Mamwe",
	-- ["for {area:35}, around level 51 (40-50/06)"] = "{area:35} için, 51. seviye civarında (40-50/06)",
	-- ["the {object:2076} again: Yenniku's fate"] = "Yine {object:2076}: Yenniku'nun akıbeti",
	-- ["the {object:2076}: {quest:586}"] = "{object:2076}: {quest:586}",
	-- ["the {zone:1458}'s classes trained there on the way"] = "{zone:1458}'de eğitmeni olan sınıflar yol üstünde orada eğitim aldı",
	-- ["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: baziliskler güneydeki yolun kenarında güneşleniyor, {area:35}'e giderken",
	-- ["{npc:669} walks around here: look inside the circle on the map"] = "{npc:669} burada dolaşır: haritadaki çemberin içine bak",
	-- ["{npc:7407}: {npc:5204}'s {item:8523}, from the {zone:1458}"] = "{npc:7407}: {zone:1458}'den getirdiğin, {npc:5204}'nin {item:8523}'i",
	-- ["{npc:7875}: for {npc:7010} in {zone:1454}"] = "{npc:7875}: {zone:1454}'daki {npc:7010} için",
	-- ["{zone:2652} is next, a ride north from {area:1099} into {zone:1443}: keep your {zone:1454} hand-ins (Neeru, Zilzibin, {npc:4485}, {npc:7311}) for the flight there after it."] = "Sırada {zone:2652} var; {area:1099} kampından kuzeye, {zone:1443} bölgesine bir yolculuk: {zone:1454} teslimlerini (Neeru, Zilzibin, {npc:4485}, {npc:7311}) ondan sonra oraya uçtuğunda yapmak üzere sakla.",
}
