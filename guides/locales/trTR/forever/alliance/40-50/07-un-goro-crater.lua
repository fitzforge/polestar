-- Turkish (trTR): the guide forever/alliance/40-50/07-un-goro-crater (forever/alliance/40-50/07-un-goro-crater.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1446} Tanaris · {area:976} Gadgetzan
	-- was: ["{zone:1446} first ({area:976} hand-ins), then into Un'Goro. For characters of 49 to 50, but most quests here are level 51-53: on purpose, for their experience. This first visit keeps to the crater's eastern half, where the beasts are 48-52, so pull them one at a time; the pylons, the bones and the hive wait for the later Un'Goro visit at about 54."] = "Önce {zone:1446} ({area:976} teslimleri), sonra Un'Goro. 49-50. seviye karakterler için, ama buradaki görevlerin çoğu 51-53. seviye: bu kasıtlı, verdikleri XP için. Bu ilk ziyaret kraterin doğu yarısında kalır; oradaki hayvanlar 48-52 seviyesinde, o yüzden onları tek tek çek; pylon'lar, kemikler ve kovan yaklaşık 54. seviyedeki sonraki Un'Goro ziyaretine kalıyor."
	["{zone:1446} first ({area:976} hand-ins), then into Un'Goro. For characters of 49 to 50, but most quests here are level 51-53: on purpose, for their experience. This first visit keeps to the crater's eastern half, where the beasts are 48-52, so pull them one at a time; the western pylon, the bones and the hive wait for the later Un'Goro visit at about 54."] = "",

	-- Step 1: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",

	-- Step 3: Theramore
	["Theramore"] = "Theramore",
	-- {npc:2616} Privateer Groy
	["{npc:2616} stands on the docks where the boat lands."] = "{npc:2616}, geminin yanaştığı iskelede duruyor.",

	-- Step 4: Sully McCleary
	-- {npc:260146} Sully McCleary
	["{npc:260146} stands inside Theramore: talk to him at the docks, follow him west to the tower road, and eavesdrop at the Mage Tower (skip his elite follow-up The Secret Prison)."] = "",

	-- Step 5: Sully McCleary: Follow-up
	-- {npc:260146} Sully McCleary
	["{npc:260146}: Follow-up"] = "",
	-- {npc:260146} Sully McCleary
	["{npc:260146}: catch-up if 95194 was handed in before this guide"] = "",

	-- Step 6: Overdue Package
	-- {object:174728} Damaged Crate · {item:11724} Overdue Package · {npc:4706} Razzeric · {item:5862} Seaforium Booster · {object:20727} Gizmorium Shipping Crate
	["Ride just west out of Theramore along the road to the {object:174728} at 54.0,55.8 for Goodsteel's {item:11724}, and grab {npc:4706}'s {item:5862} from the {object:20727} right beside it at 54.1,56.5."] = "",

	-- Step 7: Bloodfen Burrow
	-- {area:498} Bloodfen Burrow · {object:2555} Musty Scroll · {zone:1425} Hinterlands
	["Continue south-west into {area:498} (31.1,66.0) for the {object:2555} (leave part three, which goes back to the {zone:1425})."] = "",

	-- Step 8: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "{area:976}'a uç",
	["Theramore flight master"] = "Theramore uçuş ustası",

	-- Step 9: Mirage Raceway
	-- {area:976} Gadgetzan · {area:439} Shimmering Flats · {npc:4452} Kravel Koalbeard · {npc:4706} Razzeric · {item:5862} Seaforium Booster
	["Ride a minute north out of {area:976} onto the {area:439} to hand in {npc:4452}'s rumors and {npc:4706}'s {item:5862}, then ride straight back to {area:976}."] = "",
	-- {npc:4706} Razzeric · {quest:1188} Safety First · {npc:4708} Shreev · {area:976} Gadgetzan
	["{npc:4706}: {quest:1188}, for {npc:4708} back in {area:976}"] = "",

	-- Step 10: Mirage Raceway: Safety First
	-- {npc:4706} Razzeric
	["{npc:4706}: catch-up if 1187 was handed in before this guide"] = "",

	-- Step 12: Gadgetzan
	-- {area:976} Gadgetzan
	["The flight lands in {area:976}."] = "Uçuş {area:976}'da iner.",

	-- Step 13: Sprinkle
	-- {npc:7583} Sprinkle · {item:8526} Violet Tragan · {zone:1425} Hinterlands
	["Hand {npc:7583} the {item:8526} from the {zone:1425} lake."] = "",

	-- Step 14: Delivery for Marin
	-- {npc:7583} Sprinkle · {npc:7564} Marin Noggenfogger
	["Take {npc:7583}'s delivery right beside her to {npc:7564}."] = "",

	-- Step 16: The Noxious Lair
	-- {npc:4196} Silithid Swarm
	-- plural, as words: Centipaar Swarmers = {npc:5457} Centipaar Swarmer
	["Ride west to the Centipaar hive in the dunes. Any Centipaar can drop insect parts.\nCareful: Centipaar Swarmers cast {npc:4196} both in and out of combat, which brings small adds that interrupt you."] = "Batıya, kum tepelerindeki Centipaar kovanına git. Her Centipaar böcek parçası düşürebilir.\nDikkat: Centipaar Swarmer'lar hem savaşta hem savaş dışında {npc:4196} çağırır; bu da seni bölen küçük ek yaratıklar getirir.",

	-- Step 17: Dunemaul Compound
	-- {npc:12046} Gor'marok the Ravager
	["Ride south to the ogre compound. Brutes and Enforcers (46-48) fill it; {npc:12046} (49) stands in the middle with guards around him: clear them first."] = "Güneye, ogre yerleşkesine git. İçi Brute ve Enforcer'larla (46-48) dolu; {npc:12046} (49) ortada, çevresindeki korumalarla duruyor: önce onları temizle.",
	-- {npc:12046} Gor'marok the Ravager
	["{npc:12046}, below ground"] = "{npc:12046}, yerin altında",

	-- Step 18: Thistleshrub Valley: kill these as you meet them
	-- {quest:3362} Thistleshrub Valley
	["{quest:3362}: kill these as you meet them"] = "{quest:3362}: bunları karşına çıktıkça öldür",
	-- {quest:3362} Thistleshrub Valley
	-- plural, as words: Gnarled Thistleshrubs = {npc:5490} Gnarled Thistleshrub
	["Ride west into {quest:3362} for the Gnarled Thistleshrubs and Rootshapers.\nCareful: the thistleshrubs wander a lot, so you can easily pull extra mobs."] = "",

	-- Step 19: Gadgetzan
	-- {area:976} Gadgetzan · {npc:11758} Andi Lynn
	["Ride back north-east to {area:976}: {npc:11758} stands on the east side of town."] = "Kuzeydoğuya, {area:976}'a geri dön: {npc:11758} kasabanın doğu tarafında duruyor.",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, içeride",

	-- Step 20: The Gaping Chasm
	-- {area:1938} Broken Pillar · {area:981} The Gaping Chasm
	["Ride south past the {area:1938} to the {area:981}, the Hazzali tunnels; Scrimshank's gear lies deep inside.\nCareful: One bug guards the gear. Many bugs patrol the tunnels, some of them level 50, so fights often pull extra adds."] = "{area:1938}'ı geçerek güneye, Hazzali tünelleri olan {area:981}'a git; Scrimshank'ın ekipmanı en derinde.\nDikkat: Ekipmanı bir böcek koruyor. Tünellerde birçok böcek devriye geziyor, bazıları 50. seviye; bu yüzden savaşlar sık sık fazladan yaratık çeker.",
	-- {item:8593} Scrimshank's Surveying Gear
	["{item:8593}; below ground"] = "{item:8593}; yerin altında",

	-- Step 21: Gadgetzan
	-- {npc:7740} Gracina Spiritmight · {zone:1457} Darnassus · {zone:1448} Felwood
	["For {npc:7740} in {zone:1457}, on the {zone:1448} guide's {zone:1457} stop: keep it"] = "{zone:1457}'taki {npc:7740} için, {zone:1448} rehberinin {zone:1457} durağında: elinde tut",

	-- Step 23: Torwa Pathfinder
	-- {area:976} Gadgetzan · {zone:1449} Un'Goro Crater · {npc:9619} Torwa Pathfinder
	["Ride west out of {area:976} to the long ramp down into {zone:1449}. {npc:9619} camps at the foot of the ramp, in the south-east corner of the crater."] = "{area:976}'dan batıya, {zone:1449}'a inen uzun rampaya git. {npc:9619}, rampanın dibinde, kraterin güneydoğu köşesinde kamp kurmuş.",

	-- Step 24: Fresh Threshadon Carcass
	-- {npc:9619} Torwa Pathfinder · {item:280459} Crystal Infused Scale
	-- plural, as words: Venomhide Ravasaurs = {npc:6508} Venomhide Ravasaur
	["The dead Threshadon lies by the water north of {npc:9619}.\nCareful: Venomhide Ravasaurs (50-51) hunt along the water there: pull them one at a time before you loot the carcass.\nAny ravasaur may drop a {item:280459}: right-click it, {npc:9619} takes it."] = "Ölü Threshadon, {npc:9619}'ın kuzeyinde, su kenarında yatıyor.\nDikkat: Orada su boyunca Venomhide Ravasaur'lar (50-51) avlanıyor: leşten ganimeti almadan önce onları tek tek çek.\nHerhangi bir ravasaur {item:280459} düşürebilir: ona sağ tıkla, {npc:9619} alır.",

	-- Step 25: Torwa Pathfinder
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale"] = "{quest:87494}, bir ravasaur pulu düşürdüyse",
	-- {area:1943} Ironstone Plateau
	["The gorillas on {area:1943} carry the pelts: keep it for the second Un'Goro visit, around 54"] = "Postlar {area:1943}'daki gorillerde: görevi yaklaşık 54. seviyedeki ikinci Un'Goro ziyareti için elinde tut",

	-- Step 26: Lar'korwi Mates and the raft
	-- plural, as words: Lar'korwi Mates = {npc:9683} Lar'korwi Mate
	["Lar'korwi Mates and the raft"] = "Lar'korwi Mate'ler ve sal",
	-- {npc:9619} Torwa Pathfinder · {npc:8737} Linken · {item:11116} A Mangled Journal
	-- plural, as words: Lar'korwi Mates = {npc:9683} Lar'korwi Mate
	["The Lar'korwi Mates don't roam: clear the ravasaurs around a ravasaur egg nest west of {npc:9619}, then walk onto the eggs, and a mate comes out and attacks. Two mates, two glands. The wrecked raft lies on the shore of the lake there; the small pack sits in the water beside it. Keep the compass, map and key for {npc:8737}. Any beast in the crater may drop {item:11116}: right-click it."] = "Lar'korwi Mate'ler dolaşmaz: {npc:9619}'nın batısındaki bir ravasaur yumurta yuvasının çevresindeki ravasaur'ları temizle, sonra yumurtaların üstüne yürü; bir mate çıkıp saldırır. İki mate, iki bez. Parçalanmış sal oradaki gölün kıyısında yatıyor; küçük çanta hemen yanında, suyun içinde. Pusulayı, haritayı ve anahtarı {npc:8737} için sakla. Kraterdeki herhangi bir hayvan {item:11116} düşürebilir: sağ tıkla.",
	-- {item:11107} A Small Pack
	["{item:11107}, underwater"] = "{item:11107}, su altında",

	-- Step 27: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder
	["Back east to {npc:9619} with the glands."] = "Bezlerle doğuya, {npc:9619}'a dön.",

	-- Step 28: Marshal's Refuge
	-- {npc:271301} Power Crystal · {object:157936} Un'Goro Dirt Pile
	["Ride north-west to the refuge.\nGive the elite devilsaurs and stegodons a wide berth. Pick up every {npc:271301} and {object:157936} you pass from here on."] = "Kuzeybatıya, sığınağa git.\nElit devilsaur ve stegodon'lardan uzak dur. Bundan sonra yanından geçtiğin her {npc:271301} ve {object:157936} topla.",
	-- {npc:9998} Shizzle
	["{npc:9998}: his scales come from the young beasts of the eastern jungle"] = "{npc:9998}: istediği pullar doğu ormanındaki genç hayvanlardan düşer",
	-- {npc:8737} Linken
	["{npc:8737}, at the back of the refuge"] = "{npc:8737}, sığınağın arka tarafında",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}: keep it"] = "{zone:1452}'deki {npc:9298} ile biter: elinde tut",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, at the back of the cave; below ground"] = "{npc:9117}, mağaranın arka tarafında; yerin altında",
	-- {npc:9272} Spark Nilminer · {npc:9271} Hol'anyee Marshal · {npc:9270} Williden Marshal · {npc:9618} Karna Remtravel
	["{npc:9272}, {npc:9271}, {npc:9270} and {npc:9618} have quests among mobs of 51-55: leave them for the later Un'Goro visit, at about 54."] = "{npc:9272}, {npc:9271}, {npc:9270} ve {npc:9618}, 51-55 seviyesindeki yaratıkların arasında geçen görevler veriyor: onları yaklaşık 54. seviyedeki sonraki Un'Goro ziyaretine bırak.",

	-- Step 29: Fire Plume Ridge and the eastern jungle
	-- {area:537} Fire Plume Ridge
	["{area:537} and the eastern jungle"] = "{area:537} ve doğu ormanı",
	-- {quest:3764} Un'Goro Soil · {area:537} Fire Plume Ridge · {npc:9998} Shizzle · {npc:9165} Fledgling Pterrordax
	-- plural, as words: Bloodpetal Lashers = {npc:6509} Bloodpetal Lasher · Living Blazes = {npc:6521} Living Blaze · Bloodpetal Flayers = {npc:6510} Bloodpetal Flayer · Young Diemetradons = {npc:9162} Young Diemetradon
	["Ride east into the eastern jungle: Bloodpetal Lashers and Threshers (48-50) drop the petals and {quest:3764}. Crystal clusters stand all over the crater, many around the foot of {area:537}: take a few extra of each colour.\nCareful: the Living Blazes (54-55) walk the top of {area:537}, and the Bloodpetal Flayers and Trappers (51-53) hold the jungle's south: take your crystals from the ridge's foot and your petals in the north.\n{npc:9998}'s scales: the {npc:9165} (48-50) glide over the north-east of the jungle and the Young Diemetradons (49-50) graze beside them. There are only ten of those: the Diemetradons (51) on the jungle's western edge, a short way west of the Threshers, drop the scales too. They are a level over you: take them one at a time."] = "Doğuya, doğu ormanına git: Bloodpetal Lasher ve Thresher'lar (48-50) taç yapraklarını ve {quest:3764} düşürür. Kristal kümeleri kraterin her yerinde, çoğu {area:537}'in eteklerinde: her renkten birkaç fazla al.\nDikkat: {area:537}'in tepesinde Living Blaze'ler (54-55) dolaşıyor, ormanın güneyini de Bloodpetal Flayer ve Trapper'lar (51-53) tutuyor: kristallerini sırtın eteklerinden, taç yapraklarını kuzeyden topla.\n{npc:9998}'ın pulları: {npc:9165}'ler (48-50) ormanın kuzeydoğusunda süzülüyor, Young Diemetradon'lar (49-50) da yanlarında otluyor. Onlardan yalnızca on tane var: ormanın batı kenarında, Thresher'ların biraz batısındaki Diemetradon'lar (51) da pul düşürür. Senden bir seviye yüksekler: tek tek çek.",
	-- {item:11316} Bloodpetal
	["{item:11316}, from the Lashers and Threshers"] = "{item:11316}, Lasher ve Thresher'lardan",

	-- Step 30: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil
	-- plural, as words: Bloodpetal Threshers = {npc:6511} Bloodpetal Thresher
	["Pick up {quest:3764} from the Bloodpetal Threshers and the dirt piles around the eastern jungle if you took Fandral's quest at 47."] = "",
	-- {quest:3764} Un'Goro Soil
	["{quest:3764}, from the Threshers and the dirt piles"] = "{quest:3764}, Thresher'lardan ve toprak yığınlarından",

	-- Step 31: Lakkari Tar Pits
	-- plural, as words: Tar Lords = {npc:6519} Tar Lord
	["Crystal clusters stand all over the crater. The pits' Tar Lords (53-54) and the oozes around them (50-54) are over you: take the clusters on the jungle's north-eastern edge, among the Lashers and young beasts (48-50)."] = "Kristal kümeleri kraterin her yerinde. Çukurlardaki Tar Lord'lar (53-54) ve çevrelerindeki ooze'lar (50-54) senden yüksek seviyede: kümeleri ormanın kuzeydoğu kenarında, Lasher'ların ve genç hayvanların (48-50) arasından al.",

	-- Step 32: Marshal's Refuge
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, yerin altında",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: Eastern Pylon"] = "",
	["Leave The Western Pylon (4288) for the second Un'Goro visit around 54: the elder beasts around it are 53-55."] = "",
	-- {npc:7775} Gregan Brewspewer · {zone:1444} Feralas
	["For {npc:7775} in {zone:1444}: keep it"] = "{zone:1444}'taki {npc:7775} için: elinde tut",

	-- Step 33: Northern Pylon
	["Northern Pylon"] = "Northern Pylon",
	-- {area:541} Marshal's Refuge · {object:164955} Northern Crystal Pylon
	["Ride east from {area:541} along the northern ridge to the {object:164955}. Give the Pterrordax (50-52) space as you click it."] = "",

	-- Step 34: Eastern Pylon
	["Eastern Pylon"] = "Doğu pylon'u",
	-- {object:164957} Eastern Crystal Pylon
	["Follow the eastern rim south-east above the jungle to the {object:164957}."] = "",

	-- Step 35: Marshal's Refuge
	-- {npc:9117} J.D. Collie · {area:541} Marshal's Refuge
	["Ride back to {npc:9117} in the cave at {area:541}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fly to {area:392}"] = "{area:392}'e uç",
	-- ["Level 50"] = "Seviye 50",
	-- ["On the ride south, {npc:7771}'s dig camp stands at the {area:1938}: hand him the {item:10556}."] = "Güneye giderken {npc:7771}'ın kazı kampı {area:1938} yanında: {item:10556}'ı ona teslim et.",
	-- ["Ride west into {quest:3362}. The Dew Collectors drop the glands; only some are full, so keep the Laden one. Gnarled Thistleshrubs and Rootshapers share the valley.\nCareful: the thistleshrubs wander a lot, so you can easily pull extra mobs."] = "Batıya, {quest:3362}'ye git. Bezleri Dew Collector'lar düşürür; yalnızca bazıları dolu, o yüzden Laden olanı sakla. Vadiyi Gnarled Thistleshrub ve Rootshaper'lar da paylaşıyor.\nDikkat: thistleshrub'lar çok dolaşır, bu yüzden kolayca fazladan yaratık çekebilirsin.",
	-- ["Still short of level 50 after the refuge's hand-ins? The next guide opens in {zone:1455} with quests that need level 50: top up on the Bloodpetal Lashers and Threshers (48-50) of the eastern jungle, where you took the petals, before you leave the crater."] = "Sığınaktaki görev teslimlerinden sonra hâlâ 50. seviyeye ulaşmadın mı? Sonraki rehber {zone:1455}'da 50. seviye gerektiren görevlerle başlıyor: kraterden ayrılmadan önce, taç yapraklarını topladığın doğu ormanındaki Bloodpetal Lasher ve Thresher'ları (48-50) keserek eksiğini tamamla.",
	-- ["The Lar'korwi Mates prowl the jungle west of {npc:9619}. The wrecked raft lies on the shore of the lake there; the small pack sits in the water beside it. Keep the compass, map and key for {npc:8737}. Any beast in the crater may drop {item:11116}: right-click it."] = "Lar'korwi Mate'ler {npc:9619}'ın batısındaki ormanda dolaşıyor. Parçalanmış sal oradaki gölün kıyısında; küçük çanta hemen yanında, suyun içinde. Pusulayı, haritayı ve anahtarı {npc:8737} için sakla. Kraterdeki herhangi bir hayvan {item:11116} düşürebilir: ona sağ tıkla.",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Rotanın buraya önceki ziyaretinde bunu kaçırdın: şimdi ilk sırada. Kısa sürer ve sonraki görevleri açar.",
	-- ["grind on {npc:6511}"] = "{npc:6511} keserek XP topla",
	-- ["{area:392} flight master"] = "{area:392} uçuş ustası",
	-- ["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "{npc:7771}'ın sonraki görevi Into the Depths, {area:1417} içinde: atla.",
	-- ["{npc:7771}'s {item:10556} stands in {area:392}: fly there first, then on to {area:976}."] = "{npc:7771}'ın istediği {item:10556} {area:392}'ta duruyor: önce oraya uç, sonra {area:976}'a devam et.",
	-- ["{quest:3444} stands on the hill just south-west of the flight master."] = "{quest:3444}, uçuş ustasının hemen güneybatısındaki tepede duruyor.",
	-- ["{zone:1446} first ({area:976} hand-ins), then into Un'Goro. For characters of 49 to 50, but most quests here are level 51-53: on purpose, for their experience. This first visit keeps to the crater's eastern half, where the beasts are 48-52, so pull them one at a time; the pylons, the bones and the hive wait for the later Un'Goro visit at about 54."] = "Önce {zone:1446} ({area:976} teslimleri), sonra Un'Goro. 49-50. seviye karakterler için, ama buradaki görevlerin çoğu 51-53. seviye: bu kasıtlı, verdikleri XP için. Bu ilk ziyaret kraterin doğu yarısında kalır; oradaki hayvanlar 48-52 seviyesinde, o yüzden onları tek tek çek; pylon'lar, kemikler ve kovan yaklaşık 54. seviyedeki sonraki Un'Goro ziyaretine kalıyor.",
}
