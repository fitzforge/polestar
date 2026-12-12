-- Turkish (trTR): the guide forever/alliance/02-westfall (forever/alliance/02-westfall.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Goldshire
	-- {zone:1453} Stormwind · {zone:1436} Westfall · {area:87} Goldshire · {npc:241} Remy "Two Times" · {npc:240} Marshal Dughan · {quest:40} A Fishy Peril · {quest:35} Further Concerns · {quest:109} Report to Gryan Stoutmantle
	["On the road from {zone:1453} to {zone:1436}, {area:87} is the first stop: {npc:241} stands outside the inn, {npc:240} beside him. {npc:241}'s {quest:40} goes straight to Dughan, who then gives {quest:35}; his {quest:109} goes with you to {zone:1436}."] = "{zone:1453}'den {zone:1436}'a giden yolda ilk durak {area:87}: {npc:241} hanın önünde, {npc:240} da yanında durur. {npc:241}'ın {quest:40} görevi doğrudan Dughan'a gider; o da sonra {quest:35} görevini verir. Dughan'ın {quest:109} görevi seninle {zone:1436}'a gelir.",
	-- {npc:240} Marshal Dughan · {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["{npc:240}: for {npc:234} at {area:108}"] = "{npc:240}: {area:108}'deki {npc:234} için",

	-- Step 2: The Tower of Azora
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",
	-- {area:18} Crystal Lake · {npc:248242} Hamish Bergwort · {npc:248248} Blixie Fitzwink
	["East along the road past {area:18}: {npc:248242} and {npc:248248} stand at the foot of the tower."] = "Yol boyunca doğuya, {area:18} gölünü geçerek git: {npc:248242} ve {npc:248248} kulenin dibinde durur.",

	-- Step 3: The bridge
	["The bridge"] = "Köprü",
	-- {npc:261} Guard Thomas · {npc:248265} Ormin Pelford
	-- plural, as words: Prowlers = {npc:118} Prowler
	["{npc:261} guards the bridge on the road east; {npc:248265} stands just across it. His tools and Thomas's Prowlers and bears are south of the bridge, on the way back."] = "{npc:261} doğu yolundaki köprüyü korur; {npc:248265} hemen karşısında durur. Onun aletleri ile Thomas'ın Prowler'ları ve ayıları köprünün güneyinde, dönüş yolunda.",

	-- Step 4: The Eastvale Logging Camp
	-- {area:88} Eastvale Logging Camp
	["The {area:88}"] = "{area:88}",
	["The camp is north-east of the bridge. Bundles of Wood lie around the camp and in the woods north of it."] = "Kamp köprünün kuzeydoğusunda. Kampın çevresinde ve kuzeyindeki ormanda Bundle of Wood'lar var.",
	-- {npc:278} Sara Timberlain
	["{npc:278}, inside"] = "{npc:278}, içeride",

	-- Step 5: A half-eaten body
	["It lies by the river north-west of the logging camp."] = "Kereste kampının kuzeybatısında, nehrin kenarında.",

	-- Step 6: Stone Cairn Lake
	-- {area:86} Stone Cairn Lake · {object:56} Rolf's corpse
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard · Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Defias Rogue Wizards camp on the shores of {area:86}; they drop the Red Linen Bandanas too. {object:56} lies in the murloc village on the north-east shore."] = "Defias Rogue Wizard'lar {area:86} kıyılarında kamp kurar; Red Linen Bandana da düşürürler. {object:56} kuzeydoğu kıyısındaki murloc köyünde yatar.",
	-- plural, as words: Red Linen Bandanas = {item:1019} Red Linen Bandana
	["Red Linen Bandanas"] = "Red Linen Bandanas",

	-- Step 7: The gnoll camps
	["The gnoll camps"] = "Gnoll kampları",
	-- {area:86} Stone Cairn Lake · {quest:91725} Stolen Enchanting Supplies
	["Riverpaw gnolls camp in the hills west of {area:86}; the {quest:91725} lie in their camps."] = "Riverpaw gnoll'ları {area:86} gölünün batısındaki tepelerde kamp kurar; {quest:91725} onların kamplarında durur.",

	-- Step 8: The Tower of Azora
	["Follow the hills south to the tower."] = "Tepeleri izleyerek güneye, kuleye git.",

	-- Step 9: Downstream
	-- {item:247813} Waterlogged Saw
	-- plural, as words: Prowlers = {npc:118} Prowler · Young Forest Bears = {npc:822} Young Forest Bear
	["East along the road, then into the river south of the bridge: the {item:247813}, Axe and Toolbox lie in it. Prowlers and Young Forest Bears roam its banks."] = "Yol boyunca doğuya, sonra köprünün güneyindeki nehre gir: {item:247813}, Axe ve Toolbox nehrin içinde. Kıyılarında Prowler ve Young Forest Bear'lar dolaşır.",

	-- Step 10: Surena Caledon
	-- {npc:6122} Gakin the Darkbinder · {quest:1689} The Binding · {item:6810} Surena's Choker · {npc:881} Surena Caledon · {area:62} Brackwell Pumpkin Patch
	["{npc:6122}'s {quest:1689} needs {item:6810}: {npc:881} (level 9) stands by the farmhouse of the {area:62}, just south of the river."] = "{npc:6122}'ın {quest:1689} görevi {item:6810} ister: {npc:881} (9. seviye), nehrin hemen güneyindeki {area:62} bostanındaki çiftlik evinin yanında durur.",

	-- Step 13: Goldshire
	-- {area:87} Goldshire · {zone:1436} Westfall · {npc:240} Marshal Dughan
	["Follow the road west to {area:87}, on the way to {zone:1436}: {npc:240} stands outside the inn."] = "Yolu batıya, {zone:1436} yolu üzerindeki {area:87} kasabasına kadar izle: {npc:240} hanın önünde durur.",

	-- Step 14: The Binding
	-- {npc:6122} Gakin the Darkbinder · {object:2164} Slaughtered Lamb · {zone:1453} Stormwind · {object:2101} Mage Quarter
	["{npc:6122} is in the cellar of the {object:2164}, in {zone:1453}'s {object:2101}."] = "{npc:6122}, {zone:1453}'deki {object:2101} içinde, {object:2164}'in mahzenindedir.",
	-- {npc:5676} Summoned Voidwalker · {item:6928} Bloodstone Choker
	["{npc:5676}: use the {item:6928} at the circle"] = "{npc:5676}: çemberde {item:6928} eşyasını kullan",

	-- Step 16: The Jansen Stead
	-- {zone:1436} Westfall · {object:2724} Sack of Oats
	["Follow the road from Elwynn into {zone:1436}: the Furlbrows sit by their burned farm, the first one on the road. Pick up oats from any {object:2724} you pass on the loop: the rest are gathered in the fields here on the way back."] = "Elwynn'den gelen yolu izleyerek {zone:1436}'a gir: Furlbrow'lar yanmış çiftliklerinin yanında oturur; yoldaki ilk çiftlik bu. Tur boyunca geçtiğin her {object:2724}'tan yulaf al: kalanını dönüşte buradaki tarlalarda toplarsın.",
	-- {npc:237} Farmer Furlbrow · {npc:963} Deputy Rainer
	["{npc:237}: Humans may have it already from {npc:963} in Elwynn"] = "{npc:237}: Human'lar bunu Elwynn'deki {npc:963}'dan zaten almış olabilir",

	-- Step 18: The Jansen Stead
	-- {item:1972} Westfall Deed
	["Only if you looted a {item:1972} in Elwynn: right-click it"] = "Yalnızca Elwynn'de bir {item:1972} topladıysan: ona sağ tıkla",

	-- Step 19: Saldean's Farm
	-- {npc:233} Farmer Saldean · {npc:235} Salma Saldean · {npc:253395} Ozwin Ironsprocket
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["South along the road, past the fork. {npc:233} stands outside, {npc:235} in the house, {npc:253395} in the barn to the west. Young Goretusks and Fleshrippers roam the fields around the farm: start on livers and the stew's meat on the way."] = "Yol boyunca güneye, yol ayrımını geç. {npc:233} dışarıda, {npc:235} evde, {npc:253395} batıdaki ahırda durur. Çiftliğin çevresindeki tarlalarda Young Goretusk ve Fleshripper'lar dolaşır: yolda ciğerlere ve yahninin etine başla.",
	-- {npc:235} Salma Saldean
	["{npc:235}, inside"] = "{npc:235}, içeride",

	-- Step 20: Goretusk Snouts
	-- plural, as words: Goretusk Snouts = {item:731} Goretusk Snout
	["Goretusk Snouts"] = "Goretusk Snouts",
	-- {area:108} Sentinel Hill
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["Young Goretusks root in the fields along the road south from Saldean's to {area:108}: take their snouts on the way."] = "Young Goretusk'lar Saldean'ların çiftliğinden {area:108}'e giden yol boyunca tarlalarda eşelenir: yolda burunlarını topla.",
	-- {item:731} Goretusk Snout · {area:107} Saldean's Farm
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["{item:731}: Young Goretusks east of {area:107}"] = "",

	-- Step 21: Sentinel Hill's tower and Thor
	-- {area:108} Sentinel Hill · {npc:523} Thor
	["{area:108}'s tower and {npc:523}"] = "{area:108} kulesi ve {npc:523}",
	-- {npc:234} Gryan Stoutmantle · {npc:821} Captain Danuvin · {npc:491} Quartermaster Lewis · {npc:523} Thor · {npc:878} Scout Galiaan · {npc:1323} Osric Strang · {zone:1453} Stormwind · {npc:279} Morgan Pestle · {object:2096} Trade District · {object:2156} Limited Immunity · {object:2100} Old Town · {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {npc:352} Dungar Longdrink
	["{npc:234} and {npc:821} stand at the top of the stone tower, {npc:491} inside it, {npc:523} the gryphon master on the south side of the hill with {npc:878} beside him. {npc:523} gives you Lewis' note for {npc:1323} with a free flight to {zone:1453}: take it now. In {zone:1453}, {npc:279}'s shop is in the {object:2096} by the gryphons, {npc:1323}'s shop, {object:2156}, in {object:2100}; {npc:1646} stands in {object:2098} on the way back to {npc:352}, the gryphon master."] = "{npc:234} ve {npc:821} taş kulenin tepesinde, {npc:491} kulenin içinde, grifon ustası {npc:523} ise tepenin güney tarafında, yanında {npc:878} ile durur. {npc:523} sana {npc:1323} için Lewis'in notunu ve {zone:1453}'e ücretsiz bir uçuş verir: şimdi al. {zone:1453}'de {npc:279}'ın dükkânı grifonların yanında, {object:2096} içinde; {npc:1323}'in dükkânı {object:2156} ise {object:2100} içinde; {npc:1646}, grifon ustası {npc:352}'e dönüş yolunda {object:2098} içinde durur.",
	-- {npc:491} Quartermaster Lewis
	["{npc:491}, inside"] = "{npc:491}, içeride",
	-- {npc:878} Scout Galiaan · {npc:523} Thor
	["{npc:878}, beside {npc:523}"] = "{npc:878}, {npc:523}'un yanında",
	-- {npc:523} Thor · {zone:1453} Stormwind
	["{npc:523}: the free flight he offers goes to {zone:1453}"] = "{npc:523}: teklif ettiği ücretsiz uçuş {zone:1453}'e gider",

	-- Step 22: Osric Strang
	-- {npc:279} Morgan Pestle · {object:2096} Trade District
	["{npc:279}, {object:2096}, by the gryphons"] = "{npc:279}, {object:2096}, grifonların yanında",
	-- {npc:1323} Osric Strang · {object:2156} Limited Immunity · {object:2100} Old Town
	["{npc:1323}, {object:2156} in {object:2100}"] = "{npc:1323}, {object:2100} içindeki {object:2156}",

	-- Step 23: Defensive Stance
	-- {npc:5480} Ilsa Corbin · {object:2100} Old Town · {npc:1323} Osric Strang · {zone:1455} Ironforge · {object:28027} Dwarven District · {npc:6089} Harry Burlguard · {npc:6090} Bartleby · {object:2152} Pig and Whistle Tavern · {quest:1638} A Warrior's Training · {quest:1639} Bartleby the Drunk
	["{npc:5480} trains warriors in {object:2100}, near {npc:1323}'s shop; the tram from {zone:1455} arrives in the {object:28027}, north of it. {npc:6089} and {npc:6090} stand together by the {object:2152} there. {npc:6090} fights you for his mug. If {npc:5480} doesn't offer {quest:1638}, go straight to {npc:6089}: he gives {quest:1639} without it."] = "{npc:5480}, {object:2100} içinde, {npc:1323}'in dükkânının yakınında Warrior'ları eğitir; {zone:1455}'dan gelen tram, onun kuzeyindeki {object:28027}'e varır. {npc:6089} ve {npc:6090} oradaki {object:2152}'ın yanında birlikte durur. {npc:6090} kupası için seninle dövüşür. {npc:5480} sana {quest:1638} görevini teklif etmezse doğrudan {npc:6089}'a git: o, bu görev olmadan da {quest:1639} görevini verir.",

	-- Step 24: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {zone:1436} Westfall
	["{npc:1646}, {object:2098}: his compass is in his old house in {zone:1436}"] = "{npc:1646}, {object:2098}: pusulası {zone:1436}'daki eski evinde",

	-- Step 25: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",
	-- {object:2100} Old Town · {object:2098} Cathedral Square · {object:2101} Mage Quarter · {object:28027} Dwarven District
	["While you're in the city: Warriors and Rogues train in {object:2100}, Paladins and Priests in the Cathedral of Light across {object:2098}, Mages and Warlocks in the {object:2101}, Hunters in the {object:28027}."] = "Şehirdeyken: Warrior ve Rogue'lar {object:2100} içinde, Paladin ve Priest'ler {object:2098} meydanının öbür ucundaki Cathedral of Light'ta, Mage ve Warlock'lar {object:2101} içinde, Hunter'lar {object:28027} içinde eğitim alır.",

	-- Step 27: High Priestess Laurena
	-- {npc:376} High Priestess Laurena · {object:2098} Cathedral Square · {npc:1646} Baros Alexston
	["{npc:376} is in the Cathedral of Light, across {object:2098} from {npc:1646}."] = "{npc:376}, Cathedral of Light'ta, {object:2098} meydanının öbür tarafında, {npc:1646}'un karşısında.",

	-- Step 28: Dungar Longdrink
	-- {npc:352} Dungar Longdrink
	["{npc:352}, the gryphon master"] = "{npc:352}, grifon ustası",

	-- Step 29: Sentinel Hill
	-- {npc:234} Gryan Stoutmantle · {npc:821} Captain Danuvin · {npc:491} Quartermaster Lewis · {npc:878} Scout Galiaan · {npc:523} Thor
	["{npc:234} and {npc:821} stand at the top of the stone tower. {npc:491} is in the tower, {npc:878} on the south side of the hill, next to the inn and {npc:523} the gryphon master."] = "{npc:234} ve {npc:821} taş kulenin tepesinde durur. {npc:491} kulede, {npc:878} ise tepenin güney tarafında, hanın ve grifon ustası {npc:523}'un yanında.",
	-- {npc:491} Quartermaster Lewis · {zone:1453} Stormwind
	["{npc:491}, inside: back from {zone:1453}"] = "{npc:491}, içeride: {zone:1453}'den dönüşte",
	-- {npc:8931} Innkeeper Heather · {npc:878} Scout Galiaan
	["{npc:8931}, beside {npc:878}: the walks back from the farms"] = "",
	-- {npc:253092} Alba Fairmoon · {npc:878} Scout Galiaan
	["{npc:253092}, beside {npc:878}"] = "{npc:253092}, {npc:878}'ın yanında",

	-- Step 31: Goretusk Livers as you go
	-- plural, as words: Goretusk Livers = {item:723} Goretusk Liver
	["Goretusk Livers as you go"] = "Yol üstünde Goretusk Liver'lar",
	-- plural, as words: Goretusks = {npc:157} Goretusk · Young Goretusks = {npc:454} Young Goretusk
	["Goretusks and Young Goretusks root along every leg of this loop: kill the ones you pass for the pie's livers."] = "Goretusk ve Young Goretusk'lar bu turun her ayağında eşelenir: turtanın ciğerleri için yanından geçtiklerini öldür.",

	-- Step 32: Stringy Vulture Meat as you go
	-- {item:729} Stringy Vulture Meat
	["{item:729} as you go"] = "Yol üstünde {item:729}",
	["Fleshrippers circle the fields along this loop: kill the ones you pass for the stew's meat."] = "Fleshripper'lar bu tur boyunca tarlaların üstünde döner: yahninin eti için yanından geçtiklerini öldür.",
	-- {item:729} Stringy Vulture Meat
	["{item:729}: Fleshrippers"] = "{item:729}: Fleshripper'lar",

	-- Step 33: Red Leather Bandanas as you go
	-- {quest:153} Red Leather Bandanas
	["{quest:153} as you go"] = "{quest:153} görevini yol üstünde yap",
	-- {item:829} Red Leather Bandana · {object:290} Furlbrow's Wardrobe
	["Every Defias on this loop can drop a {item:829}: the Trappers and Smugglers, and the guards at {object:290}."] = "Bu turdaki her Defias bir {item:829} düşürebilir: Trapper ve Smuggler'lar ile {object:290} başındaki muhafızlar.",

	-- Step 34: Defias Trappers and Smugglers
	-- plural, as words: Defias Trappers = {npc:504} Defias Trapper
	["Defias Trappers and Smugglers"] = "Defias Trapper ve Smuggler'lar",
	-- {area:108} Sentinel Hill · {area:918} Molsen Farm
	-- plural, as words: Defias Trappers = {npc:504} Defias Trapper
	["North-west from {area:108} toward {area:918}: Defias Trappers and Smugglers camp in the fields between them."] = "{area:108}'den kuzeybatıya, {area:918} çiftliğine doğru: Defias Trapper ve Smuggler'lar ikisinin arasındaki tarlalarda kamp kurar.",

	-- Step 35: Molsen Farm's well
	-- {area:918} Molsen Farm
	["{area:918}'s well"] = "{area:918} kuyusu",
	["Fill the vial at the farm's well"] = "Şişeyi çiftliğin kuyusunda doldur",

	-- Step 36: The gnoll hills
	["The gnoll hills"] = "Gnoll tepeleri",
	-- {area:111} Jangolode Mine · {area:916} The Jansen Stead
	-- plural, as words: Riverpaw Gnolls = {npc:117} Riverpaw Gnoll
	["North to the hills above {area:111}: Riverpaw Gnolls and Scouts (level 11-13) roam there, east toward the {area:916}. The gnolls further south and west are 13-19: stay in the north hills.\nCareful: Gnolls that stand close together tend to join a fight as a group. Pulling one at a time is safer."] = "Kuzeye, {area:111} madeninin üstündeki tepelere git: Riverpaw Gnoll ve Scout'lar (11-13. seviye) orada, doğuda {area:916} çiftliğine doğru dolaşır. Daha güneydeki ve batıdaki gnoll'lar 13-19. seviye: kuzey tepelerinde kal.\nDikkat: Birbirine yakın duran gnoll'lar dövüşe grup hâlinde katılma eğilimindedir. Tek tek çekmek daha güvenli.",
	-- plural, as words: Gnoll Paws = {item:725} Gnoll Paw
	["Gnoll Paws"] = "Gnoll Paws",

	-- Step 37: The Longshore murlocs
	-- {area:2} Longshore
	["The {area:2} murlocs"] = "{area:2} murloc'ları",
	-- {area:916} The Jansen Stead
	-- plural, as words: Murloc Coastrunners = {npc:126} Murloc Coastrunner
	["Murloc Coastrunners and Raiders line the north coast from above the mine east toward the {area:916}: work along the beach eastward. They flee at low health: pull one at a time."] = "Murloc Coastrunner ve Raider'lar madenin üstünden doğuya, {area:916} çiftliğine doğru kuzey kıyısını doldurur: sahil boyunca doğuya ilerle. Canları azalınca kaçarlar: tek tek çek.",
	-- plural, as words: Longshore Murloc Gills = {item:254548} Longshore Murloc Gill
	["Longshore Murloc Gills"] = "Longshore Murloc Gills",

	-- Step 38: Furlbrow's Wardrobe
	-- {object:290} Furlbrow's Wardrobe · {area:916} The Jansen Stead · {npc:502} Benny Blaanco
	["{object:290} stands in the ruined house east of the mine, on the way to the {area:916}.\nCareful: Two Defias stand guard inside, one of them the level 15 named {npc:502}. They are linked, so attacking either one brings both."] = "{object:290}, madenin doğusundaki yıkık evde, {area:916} çiftliğine giden yolda durur.\nDikkat: İçeride iki Defias nöbet tutar, biri 15. seviye isimli {npc:502}. Birbirlerine bağlılar, hangisine saldırırsan ikisi birden gelir.",
	-- {object:290} Furlbrow's Wardrobe
	["{object:290}; inside"] = "{object:290}; içeride",

	-- Step 39: The Jansen Stead
	["Sacks of Oats in the fields around the farm"] = "Çiftliğin çevresindeki tarlalarda Sack of Oats",
	["Fill the vial at the well"] = "Şişeyi kuyuda doldur",

	-- Step 40: Harvest Watchers north of Saldean's Farm
	-- {area:107} Saldean's Farm
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher
	["Harvest Watchers north of {area:107}"] = "{area:107} çiftliğinin kuzeyinde Harvest Watcher'lar",
	-- {area:916} The Jansen Stead · {area:107} Saldean's Farm · {quest:9} The Killing Fields · {item:732} Okra · {item:255155} Precessive Autocognition Assembly · {npc:573} Foe Reaper 4000
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher · Harvest Golems = {npc:36} Harvest Golem · Harvest Reapers = {npc:115} Harvest Reaper
	["On the way south from the {area:916} to {area:107}: Harvest Watchers (level 14-15) work the fields west of the road. Stick to them: they are the only mechanicals that count for {quest:9}, and they drop everything else here too: the isosprings, gyrostabilizers, {item:732} and sometimes a {item:255155}. Harvest Golems drop some of the parts but don't count, and the Harvest Reapers (17) are too high. {npc:573}, a level 20 rare, walks these fields: leave it alone."] = "{area:916} çiftliğinden güneye, {area:107} çiftliğine giderken: Harvest Watcher'lar (14-15. seviye) yolun batısındaki tarlalarda çalışır. Onlara odaklan: {quest:9} görevi için sayılan tek mekanik yaratıklar onlar ve buradaki diğer her şeyi de düşürürler: isospring'ler, gyrostabilizer'lar, {item:732} ve bazen bir {item:255155}. Harvest Golem'ler parçaların bazılarını düşürür ama sayılmaz; Harvest Reaper'lar (17) ise çok yüksek seviye. 20. seviye nadir yaratık {npc:573} bu tarlalarda dolaşır: ona bulaşma.",
	-- {area:107} Saldean's Farm · {npc:573} Foe Reaper 4000
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher
	["Harvest Watchers, by {area:107} away from {npc:573}"] = "",
	-- {item:814} Flask of Oil · {npc:392} Captain Grayson · {area:115} Westfall Lighthouse
	["{item:814}: keep five for {npc:392} at the {area:115}, later on the route"] = "{item:814}: rotanın ilerisinde {area:115}'taki {npc:392} için beş tane sakla",

	-- Step 41: Finish the Goretusk Livers
	-- plural, as words: Goretusk Livers = {item:723} Goretusk Liver
	["Finish the Goretusk Livers"] = "Goretusk Liver'ları tamamla",
	-- {area:107} Saldean's Farm
	-- plural, as words: Young Goretusks = {npc:454} Young Goretusk
	["Still short of eight? Young Goretusks root in the fields just west of {area:107}."] = "Hâlâ sekize ulaşmadın mı? {area:107} çiftliğinin hemen batısındaki tarlalarda Young Goretusk'lar eşelenir.",

	-- Step 42: Finish the Stringy Vulture Meat
	-- {item:729} Stringy Vulture Meat
	["Finish the {item:729}"] = "{item:729} toplamayı tamamla",
	-- {area:107} Saldean's Farm
	-- plural, as words: Young Fleshrippers = {npc:199} Young Fleshripper
	["Still short of three? Young Fleshrippers circle the fields north-west of {area:107}."] = "Hâlâ üçe ulaşmadın mı? {area:107} çiftliğinin kuzeybatısındaki tarlaların üstünde Young Fleshripper'lar döner.",

	-- Step 44: Finish the Red Leather Bandanas
	-- {quest:153} Red Leather Bandanas
	["Finish the {quest:153}"] = "{quest:153} görevini tamamla",
	-- {area:108} Sentinel Hill
	-- plural, as words: Defias Smugglers = {npc:95} Defias Smuggler
	["Still short of fifteen? Defias Smugglers and Trappers camp in the fields west of {area:108}, away from Vultros."] = "",

	-- Step 45: Sentinel Hill
	-- {npc:266} Wiley the Black · {area:69} Lakeshire
	["For {npc:266} in {area:69}, Redridge"] = "Redridge'de, {area:69} kasabasındaki {npc:266} için",

	-- Step 46: Jangolode Mine
	-- {area:918} Molsen Farm · {area:111} Jangolode Mine
	-- plural, as words: Kobold Diggers = {npc:1236} Kobold Digger
	["Back north past {area:918} to the mine.\nCareful: pull the four Kobold Diggers from the mouth of {area:111}, one at a time. There is no need to go deeper."] = "{area:918} çiftliğini geçerek kuzeye, madene dön.\nDikkat: dört Kobold Digger'ı {area:111} madeninin ağzından tek tek çek. Daha derine inmene gerek yok.",
	-- plural, as words: Kobold Diggers = {npc:1236} Kobold Digger
	["Kobold Diggers"] = "Kobold Diggers",

	-- Step 47: The Gold Coast Quarry
	-- {area:113} Gold Coast Quarry
	["The {area:113}"] = "{area:113}",
	-- {area:918} Molsen Farm
	-- plural, as words: Riverpaw Miners = {npc:1426} Riverpaw Miner
	["South-west to the coast, west of {area:918}. Riverpaw Miners work the quarry.\nCareful: pull the Riverpaw Miners away from the quarry mouth. The Defias stand close together inside the cave."] = "Güneybatıya, {area:918} çiftliğinin batısındaki kıyıya git. Taş ocağında Riverpaw Miner'lar çalışır.\nDikkat: Riverpaw Miner'ları taş ocağının ağzından uzağa çek. Mağaranın içinde Defias'lar birbirine yakın durur.",
	-- plural, as words: Riverpaw Miners = {npc:1426} Riverpaw Miner
	["Riverpaw Miners"] = "Riverpaw Miners",

	-- Step 48: Moonbrook: kill these as you meet them
	-- {area:20} Moonbrook
	["{area:20}: kill these as you meet them"] = "{area:20}: bunları karşılaştıkça öldür",
	-- {area:108} Sentinel Hill · {area:20} Moonbrook · {object:1166} Alexston's Chest · {area:219} Alexston Farmstead · {npc:1646} Baros Alexston
	-- plural, as words: Defias Pillagers = {npc:589} Defias Pillager
	["Defias Pillagers and Looters hold the farms west of {area:108}, between the coast road and {area:20}. {object:1166} stands in the farmhouse at the {area:219}, among them: {npc:1646}' compass is inside.\nCareful: the Pillagers and Looters crowd the Alexston farm and the quarry entrance. Pull one out into the open before fighting it."] = "Defias Pillager ve Looter'lar {area:108}'in batısında, kıyı yolu ile {area:20} arasındaki çiftlikleri tutar. {object:1166}, onların arasında, {area:219} çiftlik evinde durur: {npc:1646}'un pusulası içinde.\nDikkat: Pillager ve Looter'lar Alexston çiftliğine ve taş ocağı girişine yığılır. Dövüşmeden önce birini açığa çek.",
	-- {item:2998} A Simple Compass · {object:1166} Alexston's Chest
	["{item:2998}, from {object:1166}"] = "{item:2998}, {object:1166}'ten",

	-- Step 49: Sentinel Hill
	-- {npc:523} Thor
	["{npc:523}, on the south side of the hill"] = "{npc:523}, tepenin güney tarafında",

	-- Step 51: High Priestess Laurena
	-- {npc:376} High Priestess Laurena
	["{npc:376} is in the Cathedral of Light."] = "{npc:376}, Cathedral of Light'ta.",

	-- Step 53: The Tome of Divinity
	-- {npc:6171} Duthorian Rall · {npc:6173} Gazin Tenorm · {npc:6174} Stephanie Turner · {object:2096} Trade District · {item:2589} Linen Cloth
	["{npc:6171} and {npc:6173} are in the Cathedral of Light; {npc:6174} stands in the {object:2096} and asks for ten {item:2589} (humanoids drop it; the Auction House sells it)."] = "{npc:6171} ve {npc:6173}, Cathedral of Light'ta; {npc:6174} {object:2096} içinde durur ve on {item:2589} ister (insansılar düşürür; Auction House'ta da satılır).",
	-- {quest:2998} Tome of Divinity
	["Right-click the {quest:2998} he gives you"] = "Sana verdiği {quest:2998} eşyasına sağ tıkla",
	-- {item:2589} Linen Cloth · {zone:1436} Westfall · {object:2096} Trade District
	["{item:2589}: you have it from {zone:1436}'s Defias; if not, buy it at the Auction House in the {object:2096}"] = "",
	-- {npc:6172} Henze Faulk · {area:86} Stone Cairn Lake
	["{npc:6172}, by {area:86} in Elwynn, on the road to Redridge"] = "{npc:6172}, Elwynn'de {area:86} gölünün yanında, Redridge yolunda",

	-- Step 54: Stormwind
	-- {zone:1453} Stormwind · {object:28027} Dwarven District
	["{zone:1453}'s {object:28027}"] = "{zone:1453}'deki {object:28027}",

	-- Step 55: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "{zone:1455}'a giden tram",

	-- Step 56: Shaman training
	["Shaman training"] = "Shaman eğitimi",
	-- {zone:1453} Stormwind · {area:2257} Deeprun Tram · {object:28027} Dwarven District · {zone:1455} Ironforge · {npc:258098} Eldrun Stormbreaker
	["Head to {zone:1453}. It has no shaman trainer: take the {area:2257} from the {object:28027} to {zone:1455}, train with {npc:258098}, then ride the tram back for the boat."] = "{zone:1453}'e git. Orada Shaman eğitmeni yok: {object:28027}'ten {area:2257} ile {zone:1455}'a geç, {npc:258098} ile eğitim al, sonra gemi için tramla geri dön.",

	-- Step 57: Tram to Ironforge
	-- {area:16919} Hall of Thanes · {area:2257} Deeprun Tram · {object:28027} Dwarven District · {zone:1455} Ironforge
	["For your {area:16919} run: the {area:2257} from the {object:28027} to {zone:1455}."] = "{area:16919} zindanı için: {object:28027}'ten {area:2257} ile {zone:1455}'a git.",

	-- Step 58: Thom Filch and Afadra Dunwall
	-- {npc:265003} Thom Filch · {npc:264943} Afadra Dunwall
	["{npc:265003} and {npc:264943}"] = "{npc:265003} ve {npc:264943}",
	-- {area:16919} Hall of Thanes · {npc:265003} Thom Filch · {npc:264943} Afadra Dunwall · {object:171709} High Seat
	["For your {area:16919} run: {npc:265003} and {npc:264943} stand a few steps apart on the city's west side, west of the {object:171709}. The hall's door is a short walk further west."] = "{area:16919} zindanı için: {npc:265003} ve {npc:264943}, şehrin batı tarafında, {object:171709}'in batısında birkaç adım arayla durur. Salonun kapısı biraz daha batıda, kısa bir yürüme mesafesinde.",

	-- Step 59: Hall of Thanes
	-- {area:16919} Hall of Thanes · {zone:1455} Ironforge · {npc:264943} Afadra Dunwall · {npc:261319} Durgen Dirgehammer · {object:147516} Dark Iron · {npc:265002} Ghostly Attendant · {npc:261306} Faldrim Anvilmar · {item:281030} Treaty of Understanding
	-- plural, as words: Enraged Apparitions = {npc:263389} Enraged Apparition · Tormented Souls = {npc:263390} Tormented Soul · Dwarven Heirlooms = {item:274289} Dwarven Heirloom
	["{area:16919} is a dungeon for a group of five at about level 15 to 16, under {zone:1455}. Its door is on the west side of the city, a short walk west of {npc:264943}.\nInside: the Enraged Apparitions and Tormented Souls are {npc:264943}'s, the Dwarven Heirlooms Thom's, and {npc:261319}, the {object:147516} commander deep in the vaults, carries the head King Magni wants. A {npc:265002} inside gives An Ancient Grudge, for {npc:261306}, and takes it back there; a {item:281030} found inside starts a quest for King Magni."] = "{area:16919}, {zone:1455} altında, yaklaşık 15-16. seviyede beş kişilik bir grup için bir zindandır. Kapısı şehrin batı tarafında, {npc:264943}'un biraz batısında.\nİçeride: Enraged Apparition ve Tormented Soul'lar {npc:264943}'un görevi için, Dwarven Heirloom'lar Thom'un görevi için; mahzenlerin derinlerindeki {object:147516} komutanı {npc:261319} ise King Magni'nin istediği kafayı taşır. İçerideki bir {npc:265002}, {npc:261306} için An Ancient Grudge görevini verir ve teslimini de orada alır; içeride bulunan bir {item:281030} King Magni için bir görev başlatır.",
	-- {quest:96403} Important Heirlooms
	["{quest:96403}: the heirlooms, inside"] = "{quest:96403}: yadigârlar, içeride",
	-- {quest:96394} The Restless Dead
	["{quest:96394}, inside"] = "{quest:96394}, içeride",
	-- {quest:96393} Old Ironforge Incursion · {npc:261319} Durgen Dirgehammer
	["{quest:96393}: {npc:261319}, inside"] = "{quest:96393}: {npc:261319}, içeride",

	-- Step 62: King Magni Bronzebeard
	-- {quest:96393} Old Ironforge Incursion · {object:171709} High Seat
	["{quest:96393}: King Magni sits on the {object:171709}, east of the hall's door."] = "{quest:96393}: King Magni, salonun kapısının doğusundaki {object:171709} üzerinde oturur.",

	-- Step 64: Back to Stormwind
	-- {zone:1453} Stormwind
	["Back to {zone:1453}"] = "{zone:1453}'e dön",
	-- {object:171524} Tinker Town · {zone:1453} Stormwind · {object:28027} Dwarven District
	["Ride the tram back from {object:171524} to {zone:1453}'s {object:28027}."] = "{object:171524}'dan tramla {zone:1453}'deki {object:28027}'e dön.",
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "{zone:1453}'e giden tram",

	-- Step 65: Stormwind
	-- {object:2100} Old Town · {object:2101} Mage Quarter · {object:28027} Dwarven District
	["Trainers: {object:2100} (Warriors, Rogues), the Cathedral (Paladins, Priests), the {object:2101} (Mages, Warlocks), the {object:28027} (Hunters), the Park (Druids)."] = "Eğitmenler: {object:2100} (Warrior, Rogue), Cathedral (Paladin, Priest), {object:2101} (Mage, Warlock), {object:28027} (Hunter), Park (Druid).",
	["In through the main gate (already done if you are in the city)"] = "Ana kapıdan içeri gir (şehirdeysen zaten yaptın)",
	["Level 12, 14 and 16 spells"] = "12, 14 ve 16. seviye büyüleri",

	-- Step 66: Back to Stormwind
	-- {zone:1453} Stormwind · {object:28027} Dwarven District
	["Ride the tram back: it comes out in {zone:1453}'s {object:28027}, where the errands below start."] = "Tramla geri dön: {zone:1453}'deki {object:28027}'e çıkar; aşağıdaki işler orada başlar.",

	-- Step 67: Stormwind
	-- {item:2449} Earthroot · {zone:1439} Darkshore · {npc:1313} Maria Lumere
	["{item:2449} for Gathering the Cure (6123) in {zone:1439}: {npc:1313}, Alchemy Supplies; herbalists pick it there instead"] = "{zone:1439}'daki Gathering the Cure (6123) görevi için {item:2449}: {npc:1313}, Alchemy Supplies; Herbalism yapanlar ise onu orada toplar",
	-- {npc:1416} Grimand Elmore · {npc:1343} Mountaineer Stormpike · {zone:1432} Loch Modan
	["{npc:1416}: his package for {npc:1343} in {zone:1432}, later on the route"] = "{npc:1416}: rotanın ilerisinde {zone:1432}'daki {npc:1343} için paketi",
	-- {npc:7232} Borgus Steelhand · {object:28027} Dwarven District · {area:442} Auberdine
	["{npc:7232}, {object:28027}: for his brother in {area:442}"] = "{npc:7232}, {object:28027}: {area:442}'deki kardeşi için",
	-- {npc:268568} Roy Lewells
	["{npc:268568}, in the Park: wrapped reading material for the Royal Library"] = "",
	-- {npc:2504} Donyal Tovald · {object:2117} Stormwind Keep
	["{npc:2504}, in {object:2117}'s Royal Library"] = "",

	-- Step 68: Gelman Stonehand
	["talk to the trainer"] = "eğitmenle konuş",

	-- Step 71: Jennea Cannon
	-- {npc:5497} Jennea Cannon · {quest:1861} Mirror Lake
	["{npc:5497}, Wizard's Sanctum: {quest:1861}"] = "{npc:5497}, Wizard's Sanctum: {quest:1861}",

	-- Step 73: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "Buradayken: {npc:11867}'den {spell:202} öğren ({object:2096}, 10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 74: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Paladin fastest."] = "Buradayken: {npc:11867}'den {spell:202} öğren ({object:2096}, 10 gümüş); Paladin en hızlı iki elli silahla seviye atlar.",

	-- Step 75: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken: {npc:11867}'den Staves öğren ({object:2096}, 10 gümüş); Hunter'ın yakın dövüş silahı çoğunlukla statları için taşınır ve en çok statı iki elli silahlar verir.",

	-- Step 76: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Buradayken: {npc:11867}'den Swords öğren ({object:2096}, 10 gümüş); ana elde bir kılıçla Rogue istikrarlı biçimde seviye atlar.",

	-- Step 77: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Buradayken: {npc:11867}'den Staves öğren ({object:2096}, 10 gümüş); seviye atlarken bir asa, tek elli bir silahtan daha çok büyü statı taşır.",

	-- Step 79: Fishin' Time
	-- {npc:5494} Catherine Leland · {object:2096} Trade District · {npc:267118} Gilbert Gray
	["{npc:5494} sells fishing supplies along the canal just west of the {object:2096}; {npc:267118} fishes at the harbor, on the way to the boat."] = "{npc:5494}, {object:2096}'in hemen batısındaki kanal boyunca balıkçılık malzemeleri satar; {npc:267118} gemiye giden yolda, limanda balık tutar.",
	-- {item:6529} Shiny Bauble · {npc:5494} Catherine Leland
	["{item:6529}, from {npc:5494}"] = "{item:6529}, {npc:5494}'dan",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Harvest Watchers"] = "Harvest Watchers",
	-- ["Still short of fifteen? Defias Trappers camp in the fields just west of {area:108}."] = "Hâlâ on beşe ulaşmadın mı? Defias Trapper'lar {area:108}'in hemen batısındaki tarlalarda kamp kurar.",
	-- ["{item:2589}: you have it from {zone:1436}'s Defias; if not, the Auction House here in the {object:2096} (not the level 25 thugs in {object:2100})"] = "{item:2589}: {zone:1436}'daki Defias'lardan elinde olmalı; yoksa burada, {object:2096} içindeki Auction House'tan al ({object:2100} içindeki 25. seviye haydutlardan değil)",
}
