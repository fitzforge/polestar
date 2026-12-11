-- Turkish (trTR): the guide forever/horde/40-50/06-azshara (forever/horde/40-50/06-azshara.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:35} Booty Bay · {zone:1447} Azshara · {zone:1444} Feralas · {zone:1446} Tanaris
	["{area:35} first, then {zone:1447}, {zone:1444} and {zone:1446}."] = "Önce {area:35}, sonra {zone:1447}, {zone:1444} ve {zone:1446}.",

	-- Step 2: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "{area:35}'e uç",

	-- Step 3: Booty Bay
	-- {area:75} Stonard · {area:35} Booty Bay · {npc:7406} Oglethorpe Obnoticus
	["The flight from {area:75} lands on {area:35}'s upper deck. {npc:7406} has his workshop on the upper ring of the bay."] = "{area:75}'dan kalkan uçuş {area:35}'in üst platformuna iner. {npc:7406}'un atölyesi koyun üst halkasında.",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}, inside"] = "İçeride {npc:7406}",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley, on the top floor: Stoley's shipment from {zone:1446}"] = "En üst katta \"Sea Wolf\" MacKinley: {zone:1446} bölgesinden Stoley'nin sevkiyatı",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, on the balcony of the same building"] = "Aynı binanın balkonunda {npc:2487}",

	-- Step 4: Whiskey Slim
	-- {npc:2491} Whiskey Slim · {area:35} Booty Bay
	["{npc:2491} sits in the {area:35} inn."] = "{npc:2491} {area:35} hanında oturuyor.",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "Handa {npc:2491}",

	-- Step 5: The Bloodsail ships
	["The Bloodsail ships"] = "Bloodsail gemileri",
	-- {area:43} Wild Shore · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon
	["South of Booty Bay, three Bloodsail ships lie off the {area:43}: {npc:2550}, {npc:2548} and {npc:2546} each stand on a deck with their crews. Swim out and work from ship to ship."] = "Booty Bay'in güneyinde, {area:43} açıklarında üç Bloodsail gemisi duruyor: {npc:2550}, {npc:2548} ve {npc:2546} her biri tayfalarıyla birlikte bir güvertede. Yüzerek açıl ve gemiden gemiye ilerle.",

	-- Step 7: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {quest:8552} görevi için 2 kişilik grup gerekir. Yalnızsan atla: rota bu XP'yi sana yaratık keserek geri kazandırır.",

	-- Step 12: King Mukla
	-- {npc:1559} King Mukla · {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {item:4103} Shackle Key
	["{npc:1559} (level 51, elite) sits on {area:297} a short walk south-east of {npc:2634}, with his gorillas around him: grouping up is advised. Clear the gorillas first, then pull him: he carries the {item:4103}."] = "",

	-- Step 13: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}'a uç",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- Step 14: Grom'gol Base Camp
	-- {area:117} Grom'gol Base Camp · {npc:2497} Nimboya · {object:2076} Bubbling Cauldron
	["The flight lands at {area:117}; {npc:2497} stands by the {object:2076}."] = "Uçuş {area:117}'e iner; {npc:2497} {object:2076}'ın yanında duruyor.",

	-- Step 15: Back to Grom'gol
	-- {object:3202} Grom'gol
	["Back to {object:3202}"] = "{object:3202}'a dön",

	-- Step 16: The Mind's Eye
	-- {npc:818} Mai'Zoth
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:818} (level 47 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back.\nCareful: Two elite caster guards, around level 45, stand with {npc:818} and join the fight together with him."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:818} (47. seviye elit) iki kişilik bir grup ister. Yalnızsan atla: rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\nDikkat: 45. seviye civarında iki elit büyücü muhafız {npc:818} ile birlikte duruyor ve savaşa onunla birlikte katılır.",
	["Below ground"] = "Yer altında",

	-- Step 18: Saving Yenniku
	["while he is alive: the gem fills; don't kill him"] = "o hayattayken: taş dolar; onu öldürme",
	-- {item:3912} Soul Gem
	["Use the {item:3912} on Yenniku"] = "Yenniku üzerinde {item:3912} kullan",

	-- Step 20: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "{zone:1454} zeplini",

	-- Step 21: Zilzibin Drumlore
	-- {zone:1454} Orgrimmar · {npc:7010} Zilzibin Drumlore · {zone:1446} Tanaris
	["On the way through {zone:1454} to the flight master, step into the Drag: {npc:7010} takes the insect report from {zone:1446}."] = "{zone:1454} içinden uçuş ustasına giderken Drag'e uğra: {npc:7010} {zone:1446} bölgesinden gelen böcek raporunu teslim alır.",
	-- {npc:7010} Zilzibin Drumlore
	["{npc:7010}, the Drag"] = "{npc:7010}, Drag",

	-- Step 22: Zilzibin Drumlore
	-- {quest:4494} March of the Silithid · {npc:7010} Zilzibin Drumlore · {zone:1447} Azshara · {area:1237} Valormok
	["{quest:4494} needs level 50: {npc:7010}, in the Drag, gives it from then on. Under 50, it waits: if you reach 50 in {zone:1447}, this guide brings you back for it from {area:1237}; else the {zone:1447} guide at 55 offers it again."] = "{quest:4494} görevi 50. seviye ister: o seviyeden itibaren Drag'deki {npc:7010} verir. 50'nin altındaysan bekler: {zone:1447} bölgesinde 50 olursan bu rehber seni bunun için {area:1237}'tan geri getirir; olmazsan 55. seviyedeki {zone:1447} rehberi onu yeniden sunar.",

	-- Step 23: Dran Droffers
	["The Droffers' shop is a few steps further into the Drag."] = "Droffers dükkânı Drag'in birkaç adım daha içinde.",
	-- {npc:6986} Dran Droffers
	["{npc:6986}, the Drag"] = "{npc:6986}, Drag",

	-- Step 24: Orgrimmar
	-- {npc:8659} Jes'rimon · {object:172959} The Drag · {quest:4300} Bone-Bladed Weapons · {zone:1447} Azshara
	["{npc:8659}, in {object:172959}, upstairs in one of its tallest buildings, has {quest:4300} for later; then your class trainer before you leave for {zone:1447}."] = "{object:172959} içinde, en yüksek binalarından birinin üst katındaki {npc:8659} sonrası için {quest:4300} görevini veriyor; ardından {zone:1447} bölgesine gitmeden önce sınıf eğitmenine uğra.",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "{npc:8659}, {object:172959} içinde, üst katta",

	-- Step 25: Zor Lonetree
	-- {npc:4047} Zor Lonetree · {object:172957} Valley of Wisdom · {npc:4791} Nazeer Bloodpike · {zone:1445} Dustwallow Marsh
	["{npc:4047} stands in the {object:172957}: {npc:4791}'s report from {zone:1445}."] = "{npc:4047} {object:172957}'da duruyor: {zone:1445} bölgesinden {npc:4791}'ın raporu.",

	-- Step 27: Ride into Azshara
	-- {zone:1447} Azshara
	["Ride into {zone:1447}"] = "{zone:1447} bölgesine git",
	-- {npc:11548} Loh'atu · {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	-- plural, as words: Azshara Sentinels = {npc:11276} Azshara Sentinel
	["Ride east along the road out of Splintertree. {npc:11548} waits at the {area:1235} just off the road, a few steps west of the Alliance's {area:3137}: come in from the west and keep clear of the Azshara Sentinels and Jarrodenus (elite)."] = "Splintertree'den çıkıp yol boyunca doğuya git. {npc:11548}, yolun hemen kenarındaki {area:1235}'da, Alliance'ın {area:3137}'inin birkaç adım batısında bekliyor: batıdan yaklaş ve Azshara Sentinel'lerinden ve Jarrodenus'tan (elit) uzak dur.",

	-- Step 28: Haldarr Encampment: kill these as you meet them
	-- {area:1236} Haldarr Encampment
	["{area:1236}: kill these as you meet them"] = "{area:1236}: karşına çıktıkça bunları öldür",
	["The Highborne ghosts haunt the ruins just north of the shrine; the Haldarr satyrs camp a little further north."] = "Highborne hayaletleri tapınağın hemen kuzeyindeki harabelerde dolaşır; Haldarr satyr'ları biraz daha kuzeyde kamp kurmuş.",
	-- {npc:6117} Highborne Lichling · {area:1235} Shadowsong Shrine
	["{npc:6117} walks around {area:1235}: look inside the circle on the map"] = "{npc:6117} {area:1235} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 29: Loh'atu
	-- {npc:11548} Loh'atu · {area:3137} Talrendis Point
	["Back to {npc:11548} at the shrine; stay west of the {area:3137} guards."] = "Tapınaktaki {npc:11548}'ya dön; {area:3137} muhafızlarının batısında kal.",

	-- Step 30: Valormok
	-- {area:1237} Valormok
	["Follow the road north to {area:1237}, the Horde camp."] = "Yolu kuzeye, Horde kampı {area:1237}'a kadar takip et.",

	-- Step 31: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",
	-- {zone:1447} Azshara · {area:1637} Orgrimmar · {quest:4493} March of the Silithid · {zone:1456} Thunder Bluff
	["You reached 50 in {zone:1447}: fly back to {area:1637} for {quest:4493} and your level 50 training, then on to {zone:1456}."] = "{zone:1447} bölgesinde 50. seviyeye ulaştın: {quest:4493} görevi ve 50. seviye eğitimin için {area:1637}'a geri uç, sonra {zone:1456}'a devam et.",
	-- {area:1237} Valormok
	["{area:1237} flight master"] = "{area:1237} uçuş ustası",

	-- Step 32: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore
	["{npc:7010} is in the Drag; your class trainer next."] = "{npc:7010} Drag'de; sırada sınıf eğitmenin var.",

	-- Step 33: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 35: Thunder Bluff
	-- {zone:1456} Thunder Bluff · {area:1099} Camp Mojache · {area:378} Camp Taurajo · {zone:1412} Mulgore · {area:1639} Elder Rise · {npc:3033} Turak Runetotem · {npc:246344} Alodan the Hopeful
	["Fly to {zone:1456}; it is on the way to {area:1099}. No flight path there yet? Fly to {area:378} and ride west through {zone:1412}. Hamuul and Magatha are on the {area:1639}; Druids and Paladins train here ({npc:3033}, {npc:246344})."] = "{zone:1456}'a uç; {area:1099} yolunun üzerinde. Orada henüz uçuş noktan yok mu? {area:378} kampına uç ve {zone:1412} üzerinden batıya git. Hamuul ve Magatha {area:1639}'da; Druid'ler ve Paladin'ler burada eğitim alır ({npc:3033}, {npc:246344}).",
	-- {npc:6746} Innkeeper Pala
	["{npc:6746}, at the inn: for Hamuul"] = "Handa {npc:6746}: Hamuul için",
	-- {npc:5769} Arch Druid Hamuul Runetotem · {area:1639} Elder Rise
	["{npc:5769}, on the {area:1639}"] = "{area:1639}'da {npc:5769}",

	-- Step 36: Thunder Bluff
	-- {quest:3761} Un'Goro Soil
	["{quest:3761} is gathered in the next guide."] = "{quest:3761} bir sonraki rehberde toplanır.",

	-- Step 37: Fly to Camp Mojache
	-- {area:1099} Camp Mojache
	["Fly to {area:1099}"] = "{area:1099} kampına uç",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 39: Camp Mojache
	-- {npc:8115} Witch Doctor Uzer'i
	["{npc:8115}, if you don't carry it yet: the materials come on this loop"] = "{npc:8115}, henüz üzerinde yoksa: malzemeler bu turda gelir",
	-- {npc:7776} Talo Thornhoof · {zone:1448} Felwood
	["{npc:7776}: the bears are in {zone:1448}"] = "{npc:7776}: ayılar {zone:1448} bölgesinde",
	-- {npc:7776} Talo Thornhoof
	["{npc:7776}: the Northspring harpies, at the far end of this loop"] = "{npc:7776}: Northspring harpy'leri, bu turun en ucunda",

	-- Step 40: Talo Thornhoof
	-- {quest:3062} Dark Heart · {npc:8075} Edana Hatetalon
	["{quest:3062}: {npc:8075} (level 50, elite) roosts above the Northspring harpies this loop ends at. Grouping up is advised: skip it if you are alone."] = "{quest:3062}: {npc:8075} (50. seviye, elit), bu turun sona erdiği Northspring harpy'lerinin yukarısında tüneklemiş. Grup kurman önerilir: yalnızsan atla.",

	-- Step 41: Frayfeather Hippogryphs
	-- plural, as words: Frayfeather Hippogryphs = {npc:5300} Frayfeather Hippogryph
	["Frayfeather Hippogryphs"] = "Frayfeather Hippogryph'ler",
	-- {quest:3128} Natural Materials
	["The hippogryphs nest on the hills south-west of the camp. Kill one, then use the Muisek Vessel on its body. Nearly every one also drops the sinew and metallic fragments for {quest:3128}."] = "Hipogrifler kampın güneybatısındaki tepelerde yuvalanır. Birini öldür, sonra cesedinin üzerinde Muisek Vessel'ı kullan. Neredeyse her biri {quest:3128} için gereken kiriş ve metalik parçaları da düşürür.",

	-- Step 42: Hippogryph nests
	["Hippogryph nests"] = "Hipogrif yuvaları",
	-- {area:2522} Ruins of Isildien · {object:142071} Egg-O-Matic
	["The hippogryph nests are on the hills to the south, around the {area:2522}; each holds an egg for the {object:142071}."] = "Hipogrif yuvaları güneydeki tepelerde, {area:2522} çevresinde; her birinde {object:142071} için bir yumurta var.",

	-- Step 44: Sprite Darters
	-- plural, as words: Sprite Darters = {npc:5278} Sprite Darter
	["Sprite Darters"] = "Sprite Darter'lar",
	-- {item:9589} Encrusted Minerals
	["The faerie dragons flit around the woods just west of the camp. Use the vessel on each one you kill; they carry the {item:9589} too."] = "Peri ejderhaları kampın hemen batısındaki ormanda uçuşur. Öldürdüğün her birinin üzerinde kabı kullan; {item:9589} de taşırlar.",

	-- Step 46: Wandering Forest Walkers
	-- plural, as words: Wandering Forest Walkers = {npc:7584} Wandering Forest Walker
	["Wandering Forest Walkers"] = "Wandering Forest Walker'lar",
	-- {zone:1444} Feralas · {npc:272401} Vale Screamer
	-- plural, as words: Splintered Logs = {item:9590} Splintered Log
	["The treants wander the forest roads between the camp and the middle of {zone:1444}; there are only a few, so look along the paths. They carry the Splintered Logs too.\nCareful: a {npc:272401} (level 60) flies over the forest west of the camp: keep clear of it."] = "Treant'lar kampla {zone:1444} bölgesinin ortası arasındaki orman yollarında dolaşır; sadece birkaç tane var, bu yüzden patikalar boyunca bak. Splintered Log'ları da onlar taşır.\nDikkat: kampın batısındaki ormanın üzerinde bir {npc:272401} (60. seviye) uçar: ondan uzak dur.",

	-- Step 48: Zorbin Fandazzle
	-- {area:1108} Forgotten Coast · {npc:14637} Zorbin Fandazzle
	["Ride north-west to the {area:1108}; {npc:14637} waits on the dock."] = "Kuzeybatıya, {area:1108} kıyısına git; {npc:14637} iskelede bekliyor.",

	-- Step 49: Forgotten Coast: the water and the shore
	-- {area:1108} Forgotten Coast
	["{area:1108}: the water and the shore"] = "{area:1108}: su ve kıyı",
	-- {item:18904} Zorbin's Ultra-Shrinker · {npc:14637} Zorbin Fandazzle
	-- plural, as words: Sea Sprays = {npc:5462} Sea Spray · Water Elemental Cores = {item:18958} Water Elemental Core · Sea Elementals = {npc:5461} Sea Elemental · Deep Striders = {npc:5360} Deep Strider
	["The Sea Sprays (46-48) wash along the shore just south of the dock and drop the Water Elemental Cores, as the Sea Elementals (47-49) do. The Wave and Deep Striders (47-49) wade in the water off the same beach: zap them with {item:18904} first, and shrunken they lose their elite strength.\nThe Ultra-Shrinker lasts two hours: {npc:14637} has a second round once these are done."] = "Sea Spray'ler (46-48) iskelenin hemen güneyindeki kıyı boyunca dolaşır ve Sea Elemental'ler (47-49) gibi Water Elemental Core düşürür. Wave ve Deep Strider'lar (47-49) aynı sahilin açığında suyun içinde yürür: önce onları {item:18904} ile vur; küçülünce elit güçlerini kaybederler.\nUltra-Shrinker iki saat sürer: bunlar bitince {npc:14637} ikinci bir görev veriyor.",
	-- {item:18958} Water Elemental Core
	-- plural, as words: Sea Sprays = {npc:5462} Sea Spray
	["{item:18958}, from the Sea Sprays"] = "{item:18958}, Sea Spray'lerden",
	-- {item:18904} Zorbin's Ultra-Shrinker
	-- plural, as words: Deep Striders = {npc:5360} Deep Strider
	["{item:18904}, on the Wave and Deep Striders in the water"] = "{item:18904}, sudaki Wave ve Deep Strider'lara",

	-- Step 51: Forgotten Coast: the giants' hills
	-- {area:1108} Forgotten Coast
	["{area:1108}: the giants' hills"] = "{area:1108}: devlerin tepeleri",
	-- {item:18904} Zorbin's Ultra-Shrinker
	-- plural, as words: Land Walkers = {npc:5357} Land Walker · Cliff Giants = {npc:5358} Cliff Giant · Sea Elementals = {npc:5461} Sea Elemental · Sea Sprays = {npc:5462} Sea Spray
	["The Land Walkers and Cliff Giants roam the hills north of the dock. Zap each one with {item:18904} first: shrunken, they are no longer elite. Every zapped giant drops residue; use the Muisek Vessel on its body too.\nThe Sea Elementals and Sea Sprays along the shore have the last cores."] = "Land Walker'lar ve Cliff Giant'lar iskelenin kuzeyindeki tepelerde dolaşır. Her birini önce {item:18904} ile vur: küçülünce artık elit değiller. Vurulan her dev kalıntı düşürür; cesedinin üzerinde Muisek Vessel'ı da kullan.\nSon çekirdekler kıyı boyunca dolaşan Sea Elemental'lerde ve Sea Spray'lerde.",

	-- Step 53: Northspring harpies
	["Northspring harpies"] = "Northspring harpy'leri",
	["The Northspring harpies nest on the ridges in the far north-west, past the giants' hills. The Windcallers heal, so kill them first and pull one at a time."] = "Northspring harpy'leri, devlerin tepelerinin ötesinde, en kuzeybatıdaki sırtlarda yuvalanır. Windcaller'lar iyileştirir, bu yüzden önce onları öldür ve birer birer çek.",

	-- Step 54: Edana Hatetalon
	-- {npc:8075} Edana Hatetalon
	["{npc:8075} (level 50, elite) roosts on the cliff just north of the harpies' nests, with harpies around her."] = "{npc:8075} (50. seviye, elit), harpy yuvalarının hemen kuzeyindeki uçurumda, çevresindeki harpy'lerle birlikte tüneklemiş.",

	-- Step 55: Rage Scar yetis
	["Rage Scar yetis"] = "Rage Scar yetileri",
	-- {quest:7738} Perfect Yeti Hide
	["On the way back south-east towards the camp, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a {quest:7738}, which starts a quest of its own."] = "Güneydoğuya, kampa dönerken Rage Scar yetileri yolun kenarındaki tepelerde, mağaraların çevresinde yaşar. Herhangi biri ayrıca kendi görevini başlatan bir {quest:7738} düşürebilir.",
	-- {quest:7738} Perfect Yeti Hide
	["{quest:7738}, a rare drop"] = "{quest:7738}, nadiren düşer",

	-- Step 56: Back to Camp Mojache
	-- {area:1099} Camp Mojache
	["Back to {area:1099}"] = "{area:1099} kampına dön",
	-- {npc:7854} Jangdor Swiftstrider
	["{npc:7854}, inside"] = "İçeride {npc:7854}",

	-- Step 58: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "{area:976}'a uç",
	-- {area:1099} Camp Mojache
	["{area:1099} flight master"] = "{area:1099} uçuş ustası",

	-- Step 59: Gadgetzan
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, içeride",

	-- Step 62: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} (Chasing {npc:9623}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "{area:976}'daki Auction House, Un'Goro'dan önceki son Auction House. Orada {npc:9623} (Chasing {npc:9623}), eskortundan önce bir {skill:202} eşyası olan {item:10561} ister: bu zinciri istiyorsan buradan bir tane satın al.",
	-- {npc:7876} Tran'rek
	["{npc:7876}, beside the wind rider master"] = "Wind rider ustasının yanında {npc:7876}",

	-- Step 63: The Egg-O-Matic
	-- {object:142071} Egg-O-Matic
	["The {object:142071}"] = "{object:142071}",
	-- {object:142071} Egg-O-Matic
	["The {object:142071}, in the middle of town"] = "Kasabanın ortasında {object:142071}",

	-- Step 64: Marin Noggenfogger
	-- {zone:1449} Un'Goro Crater
	["Pestlezugg's samples come from {zone:1449}."] = "Pestlezugg'ın örnekleri {zone:1449} bölgesinden gelir.",

	-- Step 65: Marvon Rivetseeker
	-- {area:1938} Broken Pillar · {npc:7771} Marvon Rivetseeker · {zone:1449} Un'Goro Crater
	["Ride south along the road to the {area:1938}; {npc:7771} camps beside it. From here the road west leads down into {zone:1449}, where the next guide starts."] = "Yol boyunca güneye, {area:1938}'a git; {npc:7771} yanında kamp kurmuş. Buradan batıya giden yol, bir sonraki rehberin başladığı {zone:1449} bölgesine iner.",
	-- {quest:3444} The Stone Circle · {npc:7771} Marvon Rivetseeker
	["Keep {quest:3444}: {npc:7771}'s chest is opened on a later visit."] = "{quest:3444} görevini elinde tut: {npc:7771}'ın sandığı daha sonraki bir ziyarette açılır.",

	-- Step 66: The Dunemaul Compound
	-- {area:1938} Broken Pillar · {npc:12046} Gor'marok the Ravager · {npc:11758} Andi Lynn · {zone:1446} Tanaris
	["South of the {area:1938} the Dunemaul ogres hold their compound, with {npc:12046} at its eastern end: {npc:11758}'s quest, if you still carry it from {zone:1446}."] = "{area:1938}'ın güneyinde Dunemaul ogre'ları yerleşkelerini tutuyor, {npc:12046} doğu ucunda: {zone:1446} bölgesinden hâlâ üzerindeyse {npc:11758}'in görevi.",

	-- Step 67: Thistleshrub Valley
	-- {quest:3362} Thistleshrub Valley · {npc:7876} Tran'rek · {zone:1446} Tanaris · {area:976} Gadgetzan
	-- plural, as words: Gnarled Thistleshrubs = {npc:5490} Gnarled Thistleshrub
	["West from the compound, on the way to Un'Goro's ramp: {quest:3362}'s Gnarled Thistleshrubs and Rootshapers (49-50) are {npc:7876}'s, carried from your second {zone:1446} visit. They wander a lot: pull them one at a time. {npc:7876} takes them on the next guide's {area:976} stop."] = "Yerleşkeden batıya, Un'Goro rampasına giderken: {quest:3362} görevinin Gnarled Thistleshrub ve Rootshaper'ları (49-50), ikinci {zone:1446} ziyaretinden getirdiğin {npc:7876}'in işi. Çok dolaşırlar: birer birer çek. {npc:7876} bunları bir sonraki rehberin {area:976} durağında teslim alır.",
}
