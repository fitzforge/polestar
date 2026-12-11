-- Turkish (trTR): the guide forever/horde/50-60/01-un-goro-crater (forever/horde/50-60/01-un-goro-crater.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:340} Kargath · {zone:1427} Searing Gorge · {zone:1428} Burning Steppes
	["Un'Goro first, then {area:340}, the {zone:1427} and the {zone:1428}."] = "Önce Un'Goro, sonra {area:340}, {zone:1427} ve {zone:1428}.",

	-- Step 2: Into Un'Goro Crater
	-- {zone:1449} Un'Goro Crater
	["Into {zone:1449}"] = "{zone:1449} bölgesine",
	-- {area:1938} Broken Pillar · {zone:1449} Un'Goro Crater · {area:541} Marshal's Refuge
	["From the {area:1938} ride west to the long ramp that winds down into {zone:1449}, then follow the crater's north wall to {area:541}, a camp in the cliff caves. Everyone here is neutral."] = "{area:1938}'dan batıya, {zone:1449} bölgesine kıvrılarak inen uzun rampaya git, sonra kraterin kuzey duvarını takip ederek uçurum mağaralarındaki {area:541} kampına ulaş. Buradaki herkes tarafsızdır.",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, at the back of the cave; below ground"] = "{npc:9117}, mağaranın arka tarafında; yerin altında",
	-- {npc:9997} Spraggle Frock · {npc:9167} Frenzied Pterrordax
	["the wooden sign beside {npc:9997}, by the flight master: the {npc:9167} (51-54) come on the pylon loop"] = "uçuş ustasının yakınında, {npc:9997}'un yanındaki tahta tabela: {npc:9167} (51-54) pylon turunda karşına çıkar",

	-- Step 3: Out of the refuge
	["Out of the refuge"] = "Sığınaktan dışarı",
	-- {npc:9998} Shizzle
	["{npc:9998}, at the refuge entrance"] = "Sığınağın girişinde {npc:9998}",
	-- {npc:9618} Karna Remtravel
	["{npc:9618}, just outside"] = "Hemen dışarıda {npc:9618}",
	-- {npc:271301} Power Crystal · {quest:3761} Un'Goro Soil · {quest:4496} Bungle in the Jungle
	["From here on pick up every {npc:271301} (blue, green, red, yellow) and every {quest:3761} pile you pass: 20 for Hamuul, and 5 more for Pestlezugg if you carry {quest:4496}."] = "Bundan sonra yolda geçtiğin her {npc:271301} (mavi, yeşil, kırmızı, sarı) ve her {quest:3761} yığınını topla: Hamuul için 20, {quest:4496} görevin varsa Pestlezugg için 5 tane daha.",

	-- Step 4: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9998} Shizzle · {npc:9997} Spraggle Frock · {npc:9167} Frenzied Pterrordax
	["{npc:9166} (50-52) fly over the east of the crater, from the slopes below the refuge southward; their webbed scales are for {npc:9998}, and {npc:9997}'s sign wants ten of them. Leave the {npc:9167} over the west for the pylon loop."] = "{npc:9166} (50-52) kraterin doğusunda, sığınağın aşağısındaki yamaçlardan güneye doğru uçar; perdeli pulları {npc:9998} için, {npc:9997}'un tabelası da onlardan on tane istiyor. Batıdaki {npc:9167} yaratıklarını pylon turuna bırak.",

	-- Step 5: Power Crystals and soil
	-- plural, as words: Power Crystals = {npc:271301} Power Crystal
	["Power Crystals and soil"] = "Power Crystal'lar ve toprak",
	-- {area:537} Fire Plume Ridge
	["The crystal clusters stand all over the crater, many around {area:537}. Take a few extra of each colour for the pylons."] = "Kristal kümeleri kraterin her yerinde, çoğu {area:537} çevresinde. Pylon'lar için her renkten birkaç fazla al.",

	-- Step 6: Lakkari Tar Pits: kill these as you meet them
	-- {area:538} Lakkari Tar Pits
	["{area:538}: kill these as you meet them"] = "{area:538}: bunları karşına çıktıkça öldür",
	-- {area:537} Fire Plume Ridge · {npc:9998} Shizzle · {npc:8659} Jes'rimon
	-- plural, as words: Bloodpetal Flayers = {npc:6510} Bloodpetal Flayer · Dinosaur Bones = {item:11114} Dinosaur Bone · Elder Diemetradons = {npc:9164} Elder Diemetradon · Bloodpetal Trappers = {npc:6512} Bloodpetal Trapper
	["Ride south-west to {area:537}, the volcano in the middle of the crater. Bloodpetal Flayers grow around its foot.\nSouth of the hot springs, Dinosaur Bones lie on the ground among the Stegodons and drop from the Diemetradons nearby, which also carry the scales {npc:9998} wants. Careful: the Stegodons are elites (52-53): pick the bones up around them, don't pull them; the Elder Diemetradons are 53-55, take the smaller ones. Ravasaurs hunt in packs in the south-west: their claws are for {npc:8659}, and now and then one carries a Mangled Journal (a rare drop: take its quest only if you get one). Avoid Gruff, a level 57 Stegodon.\nRide south-west along the western cliffs. Bloodpetal Trappers grow in the jungle there. Careful: the biggest Trappers are 53: pull them one at a time."] = "Güneybatıya, kraterin ortasındaki yanardağ {area:537}'e git. Eteğinde Bloodpetal Flayer'lar yetişir.\nSıcak su kaynaklarının güneyinde Dinosaur Bones, Stegodon'ların arasında yerde duruyor ve yakındaki Diemetradon'lardan da düşer; onlar ayrıca {npc:9998}'ın istediği pulları taşır. Dikkat: Stegodon'lar elit (52-53): kemikleri onların çevresinden topla, onları çekme; Elder Diemetradon'lar 53-55, küçükleri kes. Ravasaur'lar güneybatıda sürü halinde avlanır: pençeleri {npc:8659} için, arada bir de biri Mangled Journal taşır (nadiren düşer: görevini sadece eline geçerse al). 57. seviye bir Stegodon olan Gruff'tan uzak dur.\nBatı uçurumları boyunca güneybatıya git. Oradaki ormanda Bloodpetal Trapper'lar yetişir. Dikkat: en büyük Trapper'lar 53: onları birer birer çek.",

	-- Step 7: Research Equipment
	["The expedition's lost equipment lies in the south-west jungle."] = "Keşif heyetinin kayıp ekipmanı güneybatıdaki ormanda duruyor.",

	-- Step 8: The Slithering Scar
	-- plural, as words: Gorishi Workers = {npc:6552} Gorishi Worker
	["Careful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd. The Hive Guards (54) and the Queen stand inside the hive: work the Workers and Wasps outside it."] = "Dikkat: canı %45'in altına düşen Gorishi Worker'ların 25 yard içindeki müttefiklerinden yardım çağırma ihtimali %50. Hive Guard'lar (54) ve Queen kovanın içinde duruyor: dışarıdaki Worker'ları ve Wasp'ları kes.",

	-- Step 10: Stegodons and ravasaurs
	["Stegodons and ravasaurs"] = "Stegodon'lar ve ravasaur'lar",
	-- {item:11116} A Mangled Journal
	["{item:11116}, a rare drop"] = "{item:11116}, nadiren düşer",
	["Use the Mangled Journal to start it"] = "Başlatmak için Mangled Journal'ı kullan",
	-- {item:280459} Crystal Infused Scale
	["{item:280459}, a rare drop from the ravasaurs and Diemetradons"] = "{item:280459}, ravasaur'lardan ve Diemetradon'lardan nadiren düşer",
	-- {quest:87494} Microcrystal Contamination · {npc:9619} Torwa Pathfinder
	["Use the scale to start {quest:87494}, for {npc:9619}"] = "Pulu kullanarak {npc:9619} için {quest:87494} görevini başlat",

	-- Step 11: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder
	["{npc:9619} camps in the south-east corner of the crater."] = "{npc:9619} kraterin güneydoğu köşesinde kamp kurmuş.",
	-- {npc:9619} Torwa Pathfinder · {quest:87492} Uncanny Crystal
	["{npc:9619}: {quest:87492}, a short ride west of his camp"] = "{npc:9619}: {quest:87492}, kampının biraz batısında",
	-- {npc:9619} Torwa Pathfinder · {quest:4289} The Apes of Un'Goro
	["{npc:9619}: {quest:4289}, the gorillas of the north-east plateau on the pylon loop"] = "{npc:9619}: {quest:4289}, pylon turunda kuzeydoğu platosundaki goriller",

	-- Step 12: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:87494} Microcrystal Contamination
	["{npc:9619}: {quest:87494}, if the scale dropped"] = "{npc:9619}: pul düştüyse {quest:87494}",

	-- Step 13: Fresh Threshadon Carcass
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["North of Torwa, a dead Threshadon lies by the water. The {item:280417} lies on the ground a short ride west of {npc:9619}'s camp."] = "Torwa'nın kuzeyinde suyun kenarında ölü bir Threshadon yatıyor. {item:280417}, {npc:9619}'ın kampının biraz batısında, yerde duruyor.",

	-- Step 15: Lar'korwi Mates
	-- plural, as words: Lar'korwi Mates = {npc:9683} Lar'korwi Mate
	["Lar'korwi Mates"] = "Lar'korwi Mates",
	-- {npc:9619} Torwa Pathfinder
	-- plural, as words: Lar'korwi Mates = {npc:9683} Lar'korwi Mate
	["The Lar'korwi Mates don't roam: clear the ravasaurs around a ravasaur egg nest west of {npc:9619}, then walk onto the eggs, and a mate comes out and attacks. Two mates, two glands."] = "Lar'korwi Mate'ler dolaşmaz: {npc:9619}'nın batısındaki bir ravasaur yumurta yuvasının çevresindeki ravasaur'ları temizle, sonra yumurtaların üstüne yürü; bir Lar'korwi Mate çıkıp saldırır. İki Mate, iki bez.",

	-- Step 16: A Wrecked Raft
	["The raft lies on the shore of the south-eastern lake; the small pack sits in the water beside it."] = "Sal güneydoğudaki gölün kıyısında duruyor; küçük çanta da yanındaki suyun içinde.",
	["Underwater"] = "Su altında",

	-- Step 18: Lashers and Threshers
	["Lashers and Threshers"] = "Lasher'lar ve Thresher'lar",
	-- plural, as words: Bloodpetal Lashers = {npc:6509} Bloodpetal Lasher
	["Ride north along the east side. Bloodpetal Lashers and Threshers fill the jungle."] = "Doğu tarafı boyunca kuzeye git. Orman Bloodpetal Lasher ve Thresher'larla dolu.",

	-- Step 19: Un'Goro Crater: kill these as you meet them
	-- {zone:1449} Un'Goro Crater
	["{zone:1449}: kill these as you meet them"] = "{zone:1449}: karşına çıktıkça bunları öldür",
	["The expedition's crate sits at an abandoned camp in the eastern jungle."] = "Keşif heyetinin sandığı doğudaki ormanda, terk edilmiş bir kampta duruyor.",

	-- Step 20: Marshal's Refuge
	-- {npc:9998} Shizzle
	["{npc:9998}, at the entrance"] = "Girişte {npc:9998}",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, yerin altında",
	-- {npc:9997} Spraggle Frock · {npc:9999} Ringo
	["{npc:9997}, beside the flight master: {npc:9999} is found at the end of this loop"] = "Uçuş ustasının yanında {npc:9997}: {npc:9999}'yu bu turun sonunda bulacaksın",
	-- {npc:9118} Larion · {quest:4147} Marvon's Workshop · {npc:8737} Linken
	["Keep {npc:9118}'s {quest:4147} and {npc:8737}'s letter for later guides."] = "{npc:9118}'un {quest:4147} görevini ve {npc:8737}'in mektubunu sonraki rehberler için elinde tut.",

	-- Step 21: Lakkari Tar Pits
	-- {item:11834} Super Sticky Tar
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lurkers = {npc:6518} Tar Lurker · Tar Lords = {npc:6519} Tar Lord
	["South-east of the refuge, work the Tar Beasts (50-51) on the southern edge of the tar pits for {item:11834}, keeping clear of the higher-level Tar Lurkers and Tar Lords further north."] = "",

	-- Step 22: Northern Pylon
	["Northern Pylon"] = "Northern Pylon",
	["The pylon stands on the slope east of the refuge."] = "Pylon sığınağın doğusundaki yamaçta duruyor.",

	-- Step 23: Gorillas
	["Gorillas"] = "Goriller",
	-- {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	["The gorillas live on the north-east plateau: {npc:9619} wants two pelts of each kind, and the Thunderers (52-53) are the biggest. Stay out of the deepest cave: {npc:9622} lives there."] = "Goriller kuzeydoğu platosunda yaşar: {npc:9619} her türden iki post istiyor, en büyükleri Thunderer'lar (52-53). En derindeki mağaraya girme: orada {npc:9622} yaşıyor.",
	-- {npc:9623} A-Me 01
	["{npc:9623}, the robot on the plateau; below ground"] = "Platodaki robot {npc:9623}; yeraltında",
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{npc:9623} then wants a {item:10561}, an {skill:202} item: with one in your bags, the next step takes it."] = "",

	-- Step 24: A-Me 01
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {npc:9618} Karna Remtravel · {area:541} Marshal's Refuge
	["{npc:9623} takes your {item:10561}, then asks you to see her back to {npc:9618} at {area:541}."] = "",

	-- Step 25: Escort A-Me 01
	-- {npc:9623} A-Me 01
	["Escort {npc:9623}"] = "",
	-- {npc:9623} A-Me 01 · {area:541} Marshal's Refuge
	["Stay with {npc:9623} on the walk down to {area:541}: the plateau's gorillas and the crater's beasts go for her on the way."] = "",

	-- Step 26: Un'Goro Crater: kill these as you meet them
	-- {spell:8137} Silithid Pox · {spell:14120} Tunneler Acid
	-- plural, as words: Gorishi Workers = {npc:6552} Gorishi Worker
	["Careful: Gorishi Workers may call for help within 25 yd when below 45% health; silithids cast {spell:8137} and Tunnelers and the Hive Guard use {spell:14120}."] = "Dikkat: Gorishi Worker'lar canları %45'in altındayken 25 yard içinden yardım çağırabilir; silithid'ler {spell:8137} atar, Tunneler'lar ve Hive Guard ise {spell:14120} kullanır.",

	-- Step 27: Eastern Pylon
	["Eastern Pylon"] = "Doğu pylon'u",
	["Ride down the east side of the crater to the pylon on the eastern cliffs."] = "Kraterin doğu tarafından aşağı, doğu uçurumlarındaki pylon'a git.",

	-- Step 28: The Marshlands
	["Careful: There are many ravasaurs roaming the area, so you can easily pull several at the same time."] = "Dikkat: Bölgede çok sayıda ravasaur dolaşıyor, kolayca birkaçını birden çekebilirsin.",

	-- Step 29: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {area:1942} The Marshlands
	["{npc:9619}'s camp is in the south-east corner, a short ride from the {area:1942}."] = "{npc:9619}'ın kampı güneydoğu köşesinde, {area:1942}'ın hemen yakınında.",

	-- Step 31: Western Pylon
	["Western Pylon"] = "Western Pylon",
	["Cross the south of the crater to the pylon on the western cliffs."] = "Kraterin güneyinden geçerek batı uçurumlarındaki pylon'a git.",

	-- Step 32: Frenzied Pterrordax: kill these as you meet them
	-- {npc:9167} Frenzied Pterrordax
	["{npc:9167}: kill these as you meet them"] = "{npc:9167}: karşına çıktıkça bunları öldür",
	-- {npc:9167} Frenzied Pterrordax
	["The {npc:9167} fly over the western cliffs around the pylon. Careful: the biggest are 54: pull them one at a time."] = "{npc:9167} yaratıkları pylon'un çevresinde, batı uçurumlarının üzerinde uçar. Dikkat: en büyükleri 54: onları birer birer çek.",

	-- Step 33: Krakle
	-- {npc:10302} Krakle · {area:543} Golakka Hot Springs
	["{npc:10302} the goblin sits at {area:543}, just east of the pylon."] = "Goblin {npc:10302}, pylon'un hemen doğusundaki {area:543}'de oturuyor.",

	-- Step 34: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	-- plural, as words: Living Blazes = {npc:6521} Living Blaze · Scorching Elementals = {npc:6520} Scorching Elemental
	["Living Blazes (54-55) and Scorching Elementals (53-54) roam the slopes of {area:537}, and the path up has the fewest."] = "{area:537} yamaçlarında Living Blaze'ler (54-55) ve Scorching Elemental'ler (53-54) dolaşır; en azı yukarı çıkan patikadadır.",

	-- Step 35: Krakle
	-- {npc:10302} Krakle · {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["{npc:10302} sends you to {npc:9298} in {zone:1452}: keep it."] = "{npc:10302} seni {zone:1452} bölgesindeki {npc:9298}'a gönderir: elinde tut.",

	-- Step 36: Ringo
	-- {area:537} Fire Plume Ridge · {npc:9999} Ringo
	["Ride east again to the foot of {area:537}: {npc:9999} sits on its eastern slope, lost and exhausted."] = "Yine doğuya, {area:537}'in eteğine git: {npc:9999} doğu yamacında kaybolmuş ve bitkin halde oturuyor.",

	-- Step 37: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "{npc:9999}'ya eskortluk et",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "{npc:9999}, {area:541}'e giderken yolda bayılır; {item:11804} onu uyandırır.",

	-- Step 38: J.D. Collie
	-- {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9117} J.D. Collie
	["{area:541}: {npc:9997} beside the flight master, {npc:9117} below ground."] = "{area:541}: uçuş ustasının yanında {npc:9997}, yeraltında {npc:9117}.",
	-- {npc:9997} Spraggle Frock
	["{npc:9997}, beside the flight master"] = "Uçuş ustasının yanında {npc:9997}",
	["Below ground"] = "Yer altında",

	-- Step 39: To Gadgetzan
	-- {area:976} Gadgetzan
	["To {area:976}"] = "{area:976} kasabasına",

	-- Step 40: Andi Lynn
	-- {area:976} Gadgetzan · {npc:11758} Andi Lynn · {area:983} Dunemaul Compound
	["The hearth lands in {area:976}: {npc:11758} takes the {area:983}."] = "Hearthstone seni {area:976} kasabasına getirir: {npc:11758} {area:983} görevini teslim alır.",

	-- Step 41: Tran'rek
	-- {npc:7876} Tran'rek
	["{npc:7876} stands beside the wind rider master."] = "{npc:7876} wind rider ustasının yanında duruyor.",

	-- Step 43: Gadgetzan
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, içeride",

	-- Step 44: Orgrimmar
	-- {area:1637} Orgrimmar · {area:16727} Powderfuse Port · {zone:1458} Undercity
	["Fly to {area:1637} and train before the boat to {area:16727}: the {zone:1458} stop later in this guide has no Hunter or Shaman trainer."] = "{area:1637}'a uç ve {area:16727}'a giden gemiden önce eğitim al: bu rehberin ilerisindeki {zone:1458} durağında Hunter ya da Shaman eğitmeni yok.",

	-- Step 45: Back to Gadgetzan
	-- {area:976} Gadgetzan
	["Back to {area:976}"] = "{area:976} kasabasına dön",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 46: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "{area:16727}'a gemi",
	-- {npc:9706} Yorba Screwspigot · {quest:4324} Yuka Screwspigot · {area:251} Flame Crest
	["{npc:9706}, by the dock: for {quest:4324} at {area:251}, later in this guide"] = "İskelenin yanında {npc:9706}: bu rehberin ilerisinde, {area:251}'teki {quest:4324} görevi için",

	-- Step 47: Badlands
	-- {zone:2548} Riverglades · {area:16685} Twilight's Shroud · {zone:1418} Badlands
	["Leave {zone:2548} on foot to the north-west, north of {area:16685}, into the {zone:1418}."] = "{zone:2548} bölgesinden yürüyerek kuzeybatıya, {area:16685}'un kuzeyinden {zone:1418} bölgesine çık.",

	-- Step 48: Kargath
	-- {area:340} Kargath · {zone:1418} Badlands
	["{area:340} is built into the cliffs on the {zone:1418}' west edge."] = "{area:340}, {zone:1418} bölgesinin batı kenarındaki uçurumlara oyulmuş.",

	-- Step 49: Kargath's poster
	-- {area:340} Kargath
	["{area:340}'s poster"] = "{area:340} afişi",
	-- {area:1584} Blackrock Depths · {area:254} Blackrock Mountain · {area:340} Kargath
	["For your {area:1584} run, next, on the way through {area:254}: the WANTED poster in {area:340} wants the Anvilrage dwarves inside thinned out."] = "Sıradaki {area:1584} turun için, {area:254} içinden geçerken: {area:340}'taki WANTED afişi, içerideki Anvilrage Dwarf'larının sayısını azaltmanı istiyor.",

	-- Step 50: Thunderheart
	-- {npc:9084} Thunderheart · {area:340} Kargath · {quest:3906} Disharmony of Flame · {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths · {area:254} Blackrock Mountain
	["{npc:9084} stands in {area:340} beside the Hierophant. His {quest:3906} is {npc:9026} (52, elite), at the {area:1584} portal inside {area:254}, on the way through the mountain: a fight for a group."] = "{npc:9084}, {area:340}'ta Hierophant'ın yanında duruyor. {quest:3906} görevinin hedefi, dağın içinden geçerken {area:254} içindeki {area:1584} portalının yanındaki {npc:9026} (52, elit): grupla yapılacak bir dövüş.",

	-- Step 51: Into the Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into the {zone:1427}"] = "{zone:1427} bölgesine",
	-- {area:340} Kargath · {zone:1427} Searing Gorge · {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["Take the pass out of {area:340}'s west side into the {zone:1427} and ride west to {npc:8479}, on the rim of the Cauldron south of {area:1446}."] = "{area:340}'ın batı tarafındaki geçitten {zone:1427} bölgesine geç ve batıya, {area:1446}'in güneyinde, Cauldron'un kenarındaki {npc:8479}'e git.",

	-- Step 53: The Flame's Casing
	-- {npc:8479} Velarok Windblade · {item:10552} Symbol of Ragnaros
	["The Twilight's Hammer cultists camp in the hills west of {npc:8479}. The {item:10552} drops from their Dark Shamans (47-48), Fire Guards (48-49) and Geomancers (49-50): elites, but two to five levels under you now, so one at a time is fine. The Idolaters (49-51) at the altar further north drop it too, more rarely: leave them alone."] = "Twilight's Hammer tarikatçıları {npc:8479}'in batısındaki tepelerde kamp kurmuş. {item:10552} onların Dark Shaman'larından (47-48), Fire Guard'larından (48-49) ve Geomancer'larından (49-50) düşer: elitler ama artık senden iki ila beş seviye düşük, bu yüzden birer birer çekmek sorun değil. Daha kuzeydeki sunağın yanındaki Idolater'lar (49-51) da daha nadir düşürür: onlara dokunma.",

	-- Step 55: The Torch of Retribution
	-- {npc:8479} Velarok Windblade
	["Listen to {npc:8479}'s story once more."] = "{npc:8479}'in hikâyesini bir kez daha dinle.",

	-- Step 56: Velarok Windblade
	-- {quest:3453} The Torch of Retribution · {npc:8479} Velarok Windblade · {quest:3462} Squire Maltrake
	["{quest:3453} lies on the ground at {npc:8479}'s feet; {quest:3462} stands beside him."] = "{quest:3453}, {npc:8479}'in ayaklarının dibinde, yerde duruyor; {quest:3462} ise hemen yanında.",

	-- Step 57: Sentry Braziers
	-- plural, as words: Sentry Braziers = {object:149025} Sentry Brazier
	["Sentry Braziers"] = "Sentry Braziers",

	-- Step 58: Squire Maltrake
	-- {npc:8509} Squire Maltrake · {npc:8479} Velarok Windblade
	["Back north to {npc:8509} beside {npc:8479}."] = "Kuzeye, {npc:8479}'in yanındaki {npc:8509}'e dön.",
	-- {object:149502} Hoard of the Black Dragonflight · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous · {zone:1428} Burning Steppes
	["The {object:149502} holds a {item:10575}: keep it for {npc:9459} in the {zone:1428}"] = "{object:149502} içinde bir {item:10575} var: {zone:1428} bölgesindeki {npc:9459} için sakla",

	-- Step 59: Into Blackrock Mountain
	-- {area:254} Blackrock Mountain
	["Into {area:254}"] = "{area:254} içine",
	-- {area:254} Blackrock Mountain
	["Ride south across the gorge to the long bridge into {area:254}. Inside, follow the chain walkways down and leave through the southern exit; stay off the paths to the dungeon portals."] = "Kanyonu güneye geçerek {area:254}'a açılan uzun köprüye git. İçeride zincirli geçitleri takip ederek aşağı in ve güney çıkışından çık; zindan portallarına giden yollardan uzak dur.",
	-- {area:254} Blackrock Mountain
	["Bridge into {area:254}"] = "{area:254}'a açılan köprü",

	-- Step 60: Overmaster Pyron
	-- {npc:9026} Overmaster Pyron · {area:1584} Blackrock Depths
	["With your group: {npc:9026} (52, elite) guards the way to the {area:1584} portal, down the walkways inside the mountain."] = "Grubunla: {npc:9026} (52, elit), dağın içinde geçitlerden aşağıda, {area:1584} portalına giden yolu koruyor.",

	-- Step 61: Blackrock Depths
	-- {area:1584} Blackrock Depths · {zone:1428} Burning Steppes
	["{area:1584} is a dungeon for a group of five from about level 48, the biggest in the mountain: its Anvilrage dwarves are this quest's, and you need not go further in than they are. Its portal is deep inside the mountain, down the chain walkways from the bridge.\nInside: the Anvilrage Guardsmen, Wardens and Footmen. Then back out of the portal and on through the mountain's southern exit to the {zone:1428}."] = "{area:1584}, yaklaşık 48. seviyeden itibaren beş kişilik grup için bir zindan, dağdaki en büyüğü: bu görev oradaki Anvilrage Dwarf'larını istiyor ve onların bulunduğu yerden daha içeri girmen gerekmiyor. Portalı dağın derinliklerinde, köprüden zincirli geçitlerle aşağıda.\nİçeride: Anvilrage Guardsman, Warden ve Footman'lar. Sonra portaldan geri çık ve dağın güney çıkışından {zone:1428} bölgesine devam et.",
	-- {quest:4081} KILL ON SIGHT: Dark Iron Dwarves
	["{quest:4081}: the Anvilrage dwarves, inside"] = "{quest:4081}: içerideki Anvilrage Dwarf'ları",

	-- Step 62: Flame Crest
	-- {area:252} Blackrock Stronghold · {area:251} Flame Crest
	["The mountain lets you out beside {area:252}, full of 55-57 orcs. Follow the road east along the northern cliffs to the Horde camp at {area:251}."] = "Dağdan, 55-57 seviye Orc'larla dolu {area:252}'un yanında çıkarsın. Kuzey uçurumları boyunca yolu doğuya, {area:251}'teki Horde kampına kadar takip et.",

	-- Step 63: Sha'ni Proudtusk
	-- {quest:3821} Dreadmaul Rock · {npc:9136} Sha'ni Proudtusk
	["Follow the cliffs south to {quest:3821}, the Firegut ogres' hill. {npc:9136}'s remains lie at its foot."] = "Uçurumları güneye doğru takip ederek Firegut ogre'larının tepesi {quest:3821}'a git. {npc:9136}'ın kalıntıları eteğinde yatıyor.",

	-- Step 64: Sha'ni Proudtusk
	-- {quest:3822} Krom'Grul · {quest:3821} Dreadmaul Rock
	["Only from level 53: her next errand is {quest:3822} (54), who walks the caves of {quest:3821} among ogres of 50-53."] = "Sadece 53. seviyeden itibaren: sonraki işi, {quest:3821} mağaralarında 50-53 seviye ogre'ların arasında dolaşan {quest:3822} (54).",

	-- Step 65: Krom'Grul
	-- {quest:3822} Krom'Grul · {quest:3821} Dreadmaul Rock
	["{quest:3822} walks the caves and mine tunnels of {quest:3821}, not the hill above them: go in at the cave mouth on its north side. If he isn't home, clear the ogres around the entrances until he comes back."] = "{quest:3822}, {quest:3821} üzerindeki tepede değil, altındaki mağaralarda ve maden tünellerinde dolaşır: kuzey tarafındaki mağara ağzından içeri gir. Evde değilse, o geri gelene kadar girişlerin çevresindeki ogre'ları temizle.",
	-- {quest:3821} Dreadmaul Rock
	["{quest:3821} cave"] = "{quest:3821} mağarası",

	-- Step 66: Cyrus Therepentous
	-- {quest:3821} Dreadmaul Rock · {zone:1428} Burning Steppes · {object:149502} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt · {npc:9459} Cyrus Therepentous
	["Ride north-east from {quest:3821} to the small cave in the far east of the {zone:1428}. Open the {object:149502} from the {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "{quest:3821}'tan kuzeydoğuya, {zone:1428} bölgesinin en doğusundaki küçük mağaraya git. {item:10575} için {zone:1427} bölgesinden gelen {object:149502}'ı aç, sonra {npc:9459}'a yaptıklarının kanıtını getirdiğini söyle: dövüşmen gereken bir drake yok.\nDikkat: Volchan (60, nadir bir ateş elementali) {npc:9459}'ın mağarasının çevresindeki tepelerde dolaşır: ortalardaysa geçmesini bekle.",
	-- {item:10575} Black Dragonflight Molt
	["{item:10575}, from the hoard"] = "{item:10575}, hazineden",
	-- {npc:9459} Cyrus Therepentous · {area:1584} Blackrock Depths
	["{npc:9459}' next errand is in {area:1584}: leave it."] = "{npc:9459}'ın sonraki işi {area:1584} içinde: bırak.",

	-- Step 67: Ruins of Thaurissan: kill these as you meet them
	-- {area:250} Ruins of Thaurissan
	["{area:250}: kill these as you meet them"] = "{area:250}: bunları karşına çıktıkça öldür",
	-- {quest:4296} Tablet of the Seven · {area:251} Flame Crest · {npc:10267} Tinkee Steamboil · {item:12284} Draco-Incarcinatrix 900 · {npc:7040} Black Dragonspawn · {npc:7044} Black Drake
	-- plural, as words: Black Broodlings = {npc:7047} Black Broodling
	["Ride west to the dig site. The {quest:4296} stands in its middle among the Thaurissan dwarves. Copy it.\nBlack Broodlings nest in the hills just east of {area:251}. Use {npc:10267}'s {item:12284} on a broodling when it is almost dead to capture its essence.\nCareful: a {npc:7040} and a {npc:7044}, elites of 50-53, wander the same hills, and Volchan (60, a rare fire elemental) roams them too: pull the broodlings away from them, or bring a group."] = "Batıya, kazı alanına git. {quest:4296}, ortada Thaurissan Dwarf'larının arasında duruyor. Kopyasını çıkar.\nBlack Broodling'ler {area:251}'in hemen doğusundaki tepelerde yuvalanır. Özünü yakalamak için bir broodling neredeyse ölmüşken üzerinde {npc:10267}'in verdiği {item:12284} eşyasını kullan.\nDikkat: 50-53 seviye elitler olan bir {npc:7040} ve bir {npc:7044} aynı tepelerde dolaşır, Volchan (60, nadir bir ateş elementali) da oralarda gezer: broodling'leri onlardan uzağa çek ya da bir grup getir.",

	-- Step 68: Flame Crest
	-- {area:251} Flame Crest
	["Back north-east to {area:251}."] = "Kuzeydoğuya, {area:251}'e geri dön.",
	-- {npc:10267} Tinkee Steamboil · {quest:4808} Felnok Steelspring · {area:2255} Everlook · {zone:1452} Winterspring
	["Keep {npc:10267}'s letter: {quest:4808} is in {area:2255}, {zone:1452}."] = "{npc:10267}'in mektubunu elinde tut: {quest:4808}, {zone:1452} bölgesinde, {area:2255}'ta.",

	-- Step 72: Warlord Goretooth
	-- {area:1584} Blackrock Depths · {npc:9077} Warlord Goretooth · {area:340} Kargath
	["The Anvilrage dwarves of your {area:1584} run: {npc:9077}, in {area:340}."] = "{area:1584} turundaki Anvilrage Dwarf'ları: {area:340}'ta {npc:9077}.",

	-- Step 73: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "{area:1497}'ye uç",
	-- {area:340} Kargath
	["{area:340} flight master"] = "{area:340} uçuş ustası",

	-- Step 74: Harbinger Balthazad
	-- {npc:10879} Harbinger Balthazad · {object:36078} Trade Quarter
	["{npc:10879}, the {object:36078}, beside the bat master"] = "{npc:10879}, {object:36078}, yarasa ustasının yanında",

	-- Step 75: Genavie Callow
	-- {quest:1164} To Steal From Thieves · {npc:4486} Genavie Callow
	["Only if you still carry {quest:1164} from Arathi: {npc:4486} stands beside the flight master."] = "",

	-- Step 76: Oran Snakewrithe
	-- {npc:7825} Oran Snakewrithe · {object:36082} Magic Quarter
	["{npc:7825} stands in the {object:36082}."] = "{npc:7825} {object:36082}'da duruyor.",

	-- Step 77: Oran Snakewrithe
	-- {quest:2995} Lines of Communication · {object:144073} Highvale Report · {area:350} Quel'Danil Lodge · {zone:1425} The Hinterlands · {zone:1419} Blasted Lands
	["{quest:2995}'s work is not in this guide: burn the {object:144073}, Notes and Records in the elves' camps around {area:350}, in {zone:1425} & {zone:1419} (its Highvale step). Load that guide for the arrows."] = "{quest:2995} görevinin işi bu rehberde yok: {zone:1425} & {zone:1419} rehberinde (Highvale adımı), {area:350} çevresindeki elf kamplarında {object:144073}, Notes ve Records nesnelerini yak. Oklar için o rehberi yükle.",

	-- Step 78: Apothecary Zinge
	-- {quest:864} Return to Apothecary Zinge
	["Only if you carry {quest:864} from Tanaris Field Sampling."] = "",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}, near Cuely in the Apothecarium"] = "Apothecarium'da Cuely'nin yakınında {npc:5204}",

	-- Step 79: Undercity
	-- {npc:8390} Chemist Cuely · {item:10695} Box of Empty Vials · {zone:1447} Azshara
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["{npc:8390}, the Apothecarium: a {item:10695} comes with the quest. Keep four bag slots free and open it for Empty Vials Labeled #1 to #4, filled in {zone:1447} later"] = "{npc:8390}, Apothecarium: görevle birlikte bir {item:10695} verilir. Çantanda dört boş yuva bırak ve Empty Vial Labeled #1 - #4 şişeleri için onu aç; bunlar daha sonra {zone:1447} bölgesinde doldurulur",

	-- Step 81: The Bulwark
	-- {zone:1458} Undercity · {zone:1420} Tirisfal Glades · {area:152} The Bulwark
	["Leave the {zone:1458} and ride east along the road through {zone:1420} to the {area:152}, the Forsaken fort on the border."] = "{zone:1458}'den çık ve yol boyunca doğuya, {zone:1420} üzerinden sınırdaki Forsaken kalesi {area:152}'a git.",
	-- {quest:5405} Argent Dawn Commission
	["Equip the {quest:5405}: Scourgestones only drop while you wear it."] = "{quest:5405}'ı kuşan: Scourgestone'lar sadece onu takarken düşer.",
	-- {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries · {quest:5096} Scarlet Diversions
	["{item:12814}, from the {object:176092} next to Derrington: {quest:5096}, done on the way back"] = "{item:12814}, Derrington'ın yanındaki {object:176092}'den: {quest:5096}, dönüş yolunda yapılır",

	-- Step 82: Scarlet forward camp
	["Scarlet forward camp"] = "Scarlet ileri kampı",
	["The Scarlets around the tents reach level 54, and the Invokers are casters."] = "Çadırların çevresindeki Scarlet'ler 54. seviyeye kadar çıkar; Invoker'lar büyü yapan yaratıklardır (caster).",

	-- Step 83: Janice Felstone
	-- {npc:10778} Janice Felstone
	["Back a few steps west to Felstone Farm, the first farm along the road; {npc:10778} waits in the house."] = "Birkaç adım batıya, yol boyunca ilk çiftlik olan Felstone Farm'a dön; {npc:10778} evde bekliyor.",
	["Upstairs"] = "Üst kat",
	-- {object:175894} Janice's Parcel
	["{object:175894}, beside the house; inside"] = "{object:175894}, evin yanında; içeride",
	-- {npc:10781} Royal Overseer Bauhaus · {zone:1458} Undercity · {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt
	["Keep the parcel: {npc:10781} is in the {zone:1458}. The next guide starts with {npc:10739} by the {area:202}, south-east of here."] = "Paketi sakla: {npc:10781} {zone:1458}'de. Bir sonraki rehber buranın güneydoğusunda, {area:202} yanındaki {npc:10739} ile başlar.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Lar'korwi Mates prowl the jungle north-west of {npc:9619}."] = "Lar'korwi Mate'ler {npc:9619}'ın kuzeybatısındaki ormanda sinsice dolaşır.",
	-- ["The tar pits lie just south of the refuge. Tar Beasts, Lurkers and Creepers drop the {item:11834}. Careful: the Lurkers reach 54 and the Tar Lords stand among them: take the Tar Beasts (50-51) and Creepers (51-52)."] = "Katran çukurları sığınağın hemen güneyinde. Tar Beast'ler, Lurker'lar ve Creeper'lar {item:11834} düşürür. Dikkat: Lurker'lar 54'e kadar çıkar ve aralarında Tar Lord'lar durur: Tar Beast'leri (50-51) ve Creeper'ları (51-52) kes.",
	-- ["{npc:9623} then wants a {item:10561}, an {skill:202} item. Skip it unless you have one."] = "{npc:9623} sonra bir {skill:202} eşyası olan {item:10561} ister. Sende yoksa atla.",
	-- ["{quest:3822} walks the caves and mine tunnels of {quest:3821}; if he isn't home, clear the ogres around the entrances until he comes back."] = "{quest:3822}, {quest:3821} mağaralarında ve maden tünellerinde dolaşır; evde değilse dönene kadar girişlerin çevresindeki ogre'ları temizle.",
}
