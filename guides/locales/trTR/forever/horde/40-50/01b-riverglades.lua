-- Turkish (trTR): the guide forever/horde/40-50/01b-riverglades (forever/horde/40-50/01b-riverglades.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16743} Rog'mar
	["About 70 quests in Forever's new zone, from the fort of {area:16743}."] = "Forever'ın yeni bölgesinde, {area:16743} kalesinden yaklaşık 70 görev.",

	-- Step 1: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "{area:340}'a uç",
	-- {zone:2548} Riverglades · {area:3} Badlands · {area:75} Stonard · {area:340} Kargath
	["The {zone:2548} lie south of the {area:3}. Fly from {area:75} to {area:340}: the way down into the zone starts there."] = "{zone:2548}, {area:3} bölgesinin güneyinde. {area:75}'dan {area:340}'a uç: bölgeye iniş yolu oradan başlıyor.",
	-- {area:75} Stonard
	["{area:75} flight master"] = "{area:75} uçuş ustası",

	-- Step 2: Into the Riverglades
	-- {area:16591} Riverglades
	["Into the {area:16591}"] = "{area:16591} bölgesine",
	-- {area:16591} Riverglades · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {area:16743} Rog'mar
	["New in Forever: this guide follows what players did in the {area:16591}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nFrom {area:340}, ride south-east across the {area:3} to the zone's southern edge: the pass of {area:16685} leads down into the {area:16591}. {area:16743}, the Horde's fort, stands in the middle of the zone, east along the valley."] = "Forever'da yeni: bu rehber, oyuncuların {area:16591} bölgesinde yaptıklarını izliyor. Bir adım yanlışsa Polestar'ın Discord ya da GitHub sayfasında bize bildir ve adımın adını yaz.\n{area:340}'tan {area:3} bölgesini güneydoğuya, bölgenin güney kenarına kadar geç: {area:16685} geçidi aşağıya, {area:16591} bölgesine iniyor. Horde'un kalesi {area:16743}, bölgenin ortasında, vadi boyunca doğuda duruyor.",

	-- Step 3: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "{area:484} karakoluna uç",
	-- {zone:2548} Riverglades · {zone:1446} Tanaris · {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port · {area:484} Freewind Post · {zone:1441} Thousand Needles · {area:439} Shimmering Flats · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud
	["New in Forever: this guide follows what players did in the {zone:2548}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nThe {zone:2548} lie across the sea from {zone:1446}: a goblin boat sails from {area:977}, north-east of {area:976}, to {area:16727}. Fly to {area:484} in {zone:1441} and head south-east through the {area:439} to {area:976}. (If you already know {area:340} in the {area:3}, the way in through {area:16685} works too.)"] = "Forever'da yeni: bu rehber, oyuncuların {zone:2548} bölgesinde yaptıklarını izliyor. Bir adım yanlışsa Polestar'ın Discord ya da GitHub sayfasında bize bildir ve adımın adını yaz.\n{zone:2548}, {zone:1446} bölgesinden denizin karşı yakasında: {area:976}'ın kuzeydoğusundaki {area:977}'tan {area:16727}'a bir goblin gemisi gidiyor. {zone:1441} bölgesindeki {area:484}'a uç ve {area:439} üzerinden güneydoğuya, {area:976}'a git. ({area:3} bölgesindeki {area:340} uçuş noktasını zaten biliyorsan {area:16685} üzerinden giriş de olur.)",

	-- Step 4: Gadgetzan
	-- {area:976} Gadgetzan
	["Learn {area:976}'s flight path: it saves the ride next time."] = "{area:976}'ın uçuş noktasını öğren: bir dahaki sefere yolculuktan kurtarır.",

	-- Step 5: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "{area:16727}'a gemi",
	-- {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port
	["{area:977} is on the coast north-east of {area:976}: wait on the pier for the goblin boat to {area:16727}."] = "{area:977}, {area:976}'ın kuzeydoğusunda kıyıda: iskelede {area:16727}'a giden goblin gemisini bekle.",

	-- Step 6: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark
	["New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{npc:255897} keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort."] = "Forever'da yeni: bir adım yanlışsa Polestar'ın Discord ya da GitHub sayfasında bize bildir ve adımın adını yaz.\n{npc:255897}, rıhtımların batı ucunda bir tezgâh işletiyor. Limanın diğer işleri bu rehberin ilerisi için: bu sandık Horde'un kalesine gidiyor.",
	-- {quest:95062} Frazzlespark's Crate · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95062}: for {npc:256418} in {area:16743}"] = "{quest:95062} görevi: {area:16743}'daki {npc:256418} için",

	-- Step 7: Sleebo Fizzlespout's workshop
	-- {npc:263367} Sleebo Fizzlespout
	["{npc:263367}'s workshop"] = "{npc:263367}'un atölyesi",
	-- {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["West up the road from the port: {npc:263367} has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Limandan yol boyunca batıya çık: {npc:263367}'un atölyesi tepede. Gaz delikleri atölyenin güneybatısındaki bataklıkta; {npc:258031} için ilk avında oraya gidiyorsun.",

	-- Step 8: Rog'mar
	-- {area:16743} Rog'mar · {npc:258031} Neza Bloodsnout · {npc:256657} Kreza Darkthorn · {npc:256418} Krom'rosh · {npc:255993} Grakna · {npc:256675} Innkeeper Toka · {npc:263190} Tan'jani
	["West to {area:16743}, the Horde's fort in the middle of the zone. {npc:258031} stands on its east side, {npc:256657} and {npc:256418} in the middle with {npc:255993}, the wind rider master; {npc:256675} and {npc:263190} on the west side."] = "Batıya, bölgenin ortasındaki Horde kalesi {area:16743}'a git. {npc:258031} kalenin doğu tarafında, {npc:256657} ve {npc:256418} ortada wind rider ustası {npc:255993} ile birlikte; {npc:256675} ve {npc:263190} batı tarafında duruyor.",
	-- {npc:256418} Krom'rosh · {object:3202} Grom'gol
	["{npc:256418}: Aggro'gosh's report from {object:3202}, if you carry it"] = "{npc:256418}: üzerindeyse {object:3202}'dan Aggro'gosh'un raporu",
	-- {npc:255993} Grakna
	["{npc:255993}, in the middle of the fort"] = "{npc:255993}, kalenin ortasında",

	-- Step 9: Krom'rosh
	-- {npc:256418} Krom'rosh
	["Frazzlespark's crate from the port goes to {npc:256418}, in the middle of the fort."] = "Limandan gelen Frazzlespark sandığı, kalenin ortasındaki {npc:256418}'a gidiyor.",

	-- Step 10: Sleebo Fizzlespout's workshop
	-- {area:16727} Powderfuse Port · {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["East of Rog'mar, on the hill above the road to {area:16727}: {npc:263367} has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "Rog'mar'ın doğusunda, {area:16727}'a giden yolun üstündeki tepede: {npc:263367}'un atölyesi orada. Gaz delikleri atölyenin güneybatısındaki bataklıkta; {npc:258031} için ilk avında oraya gidiyorsun.",

	-- Step 11: The plains and the marsh
	["The plains and the marsh"] = "Ovalar ve bataklık",
	-- {area:16729} Terral's Watch · {quest:96103} A Feast for Buzzards
	-- plural, as words: Low Plains Buzzards = {npc:263343} Low Plains Buzzard
	["South-east of Rog'mar the plains run down to {area:16729}. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts {quest:96103}), and the marsh vents are just past it."] = "Rog'mar'ın güneydoğusunda ovalar {area:16729}'a kadar iniyor. Low Plains Buzzard'lar her yerde daireler çiziyor; çimenlerin arasında didiklenmiş bir leş yatıyor (kafatası {quest:96103} görevini başlatıyor), bataklık delikleri de hemen ilerisinde.",

	-- Step 12: Sleebo Fizzlespout
	-- {npc:263367} Sleebo Fizzlespout
	["North-east to the workshop. {npc:263367}'s stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten."] = "Kuzeydoğuya, atölyeye git. {npc:263367}'un dayanıklılık testi, atölyenin yanında G45-B4G'siyle bir dövüş: yendikten sonra görevi teslim et.",
	["the stress test: beat G45-B4G beside the workshop"] = "dayanıklılık testi: atölyenin yanındaki G45-B4G'yi yen",

	-- Step 13: Neza Bloodsnout
	-- {area:16743} Rog'mar
	["West back to {area:16743}'s east side."] = "Batıya, {area:16743}'ın doğu tarafına dön.",

	-- Step 14: The vipers and the tallstriders
	["The vipers and the tallstriders"] = "Engerekler ve tallstrider'lar",
	-- {npc:257079} Cavalry Scout Alturin · {area:16729} Terral's Watch · {area:16725} Wheeler's Grange
	-- plural, as words: Glade Vipers = {npc:263307} Glade Viper · Roving Tallstriders = {npc:263348} Roving Tallstrider
	["The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. {npc:257079}, an Alliance elite (level 45), rides the road from {area:16729} to {area:16725} along the grass's south-west edge: keep clear of him."] = "Glade Viper'lar kasabanın güneydoğusundaki uzun çimenlerde saklanıyor; Roving Tallstrider'lar yanlarında otluyor. Bir Alliance eliti (45. seviye) olan {npc:257079}, çimenliğin güneybatı kenarı boyunca {area:16729}'tan {area:16725}'e giden yolda at sürüyor: ondan uzak dur.",

	-- Step 16: King of the Wild Plains
	-- {npc:263315} Ombassa · {area:16743} Rog'mar
	["{npc:263315}, an elite lion (level 41), prowls the plains south of {area:16743}, where the lions are: grouping up is advised."] = "Elit bir aslan (41. seviye) olan {npc:263315}, {area:16743}'ın güneyindeki, aslanların bulunduğu ovalarda dolaşıyor: grup kurman tavsiye edilir.",

	-- Step 17: The lions
	["The lions"] = "Aslanlar",
	-- {area:16743} Rog'mar · {npc:263315} Ombassa · {npc:263380} Ghostmaw · {npc:257079} Cavalry Scout Alturin
	["The Wildplains lions roam the plains south-east of {area:16743}. Stay along this eastern loop away from {npc:263315} (41, elite) around 59.6,53.2, {npc:263380} along the river, and {npc:257079} to the north-west."] = "",

	-- Step 20: Neza Bloodsnout's elites
	-- {npc:258031} Neza Bloodsnout
	["{npc:258031}'s elites"] = "{npc:258031}'un elitleri",

	-- Step 21: Snargl's Snout
	-- {npc:255906} Snargl · {area:16737} Bristle Hills
	["{npc:255906} is an elite gnoll (level 40) who roams the south-western camps of the {area:16737}: grouping up is advised."] = "{npc:255906}, {area:16737}'in güneybatı kamplarında dolaşan elit bir gnoll (40. seviye): grup kurman önerilir.",

	-- Step 23: Turner's Logging Camp
	-- {npc:263380} Ghostmaw
	-- plural, as words: Wood Bundles = {item:271629} Wood Bundle · Peasant Woodpiles = {object:645516} Peasant Woodpile · Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. {npc:263380}, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass."] = "Nehri güneybatıya geçip Alliance kereste kampına git. Baltaları oduncular taşıyor. Kampın çevresindeki Peasant Woodpile'lardan Wood Bundle topla ve onlarla Makeshift Stickin' Spear yap. Elit (42. seviye) {npc:263380} kampın yanındaki nehirde dolaşıyor: sana doğru gelirse geri çekil ve geçmesine izin ver.",
	-- {item:271629} Wood Bundle
	-- plural, as words: Peasant Woodpiles = {object:645516} Peasant Woodpile
	["{item:271629}, from the Peasant Woodpiles"] = "{item:271629}, Peasant Woodpile'lardan",
	-- {item:271629} Wood Bundle
	-- plural, as words: Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["{item:271629}: fletch it into Makeshift Stickin' Spears"] = "{item:271629}: bunlardan Makeshift Stickin' Spear yap",

	-- Step 24: The Bristle Hills
	-- {area:16737} Bristle Hills
	["The {area:16737}"] = "{area:16737}",
	-- {area:16737} Bristle Hills · {npc:255906} Snargl
	["West into the {area:16737}: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps.\nCareful: {npc:255906}, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him."] = "Batıya, {area:16737} tepelerine git: Redridge gnolları yamaçlar boyunca kamp kurmuş ve çalıntı cevheri taşıyor. Kamplarının içinden güneybatıya doğru ilerle.\nDikkat: Elit bir gnoll (40. seviye) olan {npc:255906} güneybatı kamplarında dolaşıyor: gnolları ondan uzağa çek.",

	-- Step 26: Meadowsbrook
	-- {area:16735} Meadowsbrook · {area:16744} Southern Watch · {npc:263380} Ghostmaw
	["East to {area:16735}, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. {area:16744}, the Alliance outpost on the road, has guards: pass south of it.\nCareful: {npc:263380}, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank."] = "Doğuya, nehir kenarındaki Alliance çiftliği {area:16735}'a git: tarım işçileri tarlalarda çalışıyor, yem çantaları ambarların yanında. Yoldaki Alliance karakolu {area:16744}'ın muhafızları var: onun güneyinden geç.\nDikkat: Elit (42. seviye) {npc:263380}, çiftliğin yanında nehir boyunca avlanıyor: nehir kıyısına göz kulak ol.",

	-- Step 27: Rog'mar
	-- {area:16743} Rog'mar · {npc:263190} Tan'jani · {npc:256418} Krom'rosh · {npc:256655} Gorg · {npc:256657} Kreza Darkthorn · {npc:258031} Neza Bloodsnout
	["Back to {area:16743}, where your Hearthstone is set: {npc:263190} on the fort's west side first, then {npc:256418}, {npc:256655} by the cook fire, {npc:256657} and {npc:258031} on your way east through the fort."] = "Hearthstone'unun bağlı olduğu {area:16743}'a dön: önce kalenin batı tarafındaki {npc:263190}, sonra kaleden doğuya geçerken {npc:256418}, ocak ateşinin yanındaki {npc:256655}, {npc:256657} ve {npc:258031}.",
	-- {npc:263190} Tan'jani · {quest:95033} On the Other Side · {npc:8115} Witch Doctor Uzer'i · {area:1099} Camp Mojache · {zone:1444} Feralas
	-- was: ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033} görevi, {zone:1444} rehberinde {area:1099} kampındaki {npc:8115} için"
	["{npc:263190}: {quest:95033} (min level 40), for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "",
	-- {npc:256655} Gorg
	["{npc:256655}, by the cook fire"] = "{npc:256655}, ocak ateşinin yanında",
	-- {quest:93976} The Goblin Trader · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:93976}: for {npc:255897} in {area:16727}, keep it"] = "{quest:93976} görevi: {area:16727}'taki {npc:255897} için, elinde tut",

	-- Step 29: WANTED: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16743} Rog'mar
	["{npc:263380} is an elite (level 42) who hunts along the river south-west of {area:16743}, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort."] = "{npc:263380}, {area:16743}'ın güneybatısında, sıradaki gideceğin Farholde kampının yanında nehir boyunca avlanan bir elit (42. seviye): grup kurman tavsiye edilir. İlan kalenin ortasında asılı.",
	-- {object:645164} WANTED!
	["the {object:645164} poster"] = "{object:645164} ilanı",

	-- Step 30: The training grounds
	["The training grounds"] = "Eğitim alanı",
	-- {npc:256655} Gorg · {item:265066} Hearty Stew · {npc:263380} Ghostmaw
	-- plural, as words: Rog'mar Trainees = {npc:256749} Rog'mar Trainee
	["North of the fort the Rog'mar Trainees drill: use {npc:256655}'s {item:265066} on them.\nCareful: {npc:263380}, an elite (level 42), can come up from the river south of the fort: let him pass."] = "Kalenin kuzeyinde Rog'mar Trainee'ler talim yapıyor: {npc:256655}'un {item:265066} eşyasını onlar üzerinde kullan.\nDikkat: Elit (42. seviye) {npc:263380}, kalenin güneyindeki nehirden yukarı gelebilir: geçmesine izin ver.",

	-- Step 32: The river and the Farholde camp
	["The river and the Farholde camp"] = "Nehir ve Farholde kampı",
	-- {npc:263190} Tan'jani · {npc:257079} Cavalry Scout Alturin · {npc:263380} Ghostmaw
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with {npc:263190}'s spears. The Alliance trains its scouts and priests at a camp on the far bank. {npc:257079}, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it.\nCareful: {npc:263380}, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass."] = "Rog'mar'ın güneybatısında nehir çiftliklerin arasından akıyor: Freshwater Crocolisk'leri {npc:263190}'nin mızraklarıyla şişle. Alliance, karşı kıyıdaki bir kampta keşif erlerini ve rahiplerini eğitiyor. Alliance eliti {npc:257079}, kampın hemen doğusundaki yolda at sürüyor: keşif erlerini ve rahipleri yoldan uzağa çek.\nDikkat: Elit (42. seviye) {npc:263380} bu nehir boyunca avlanıyor: sana doğru gelirse geri çekil ve geçmesine izin ver.",
	-- {npc:263190} Tan'jani
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["{npc:263190}'s spears, on the Freshwater Crocolisks in the river"] = "{npc:263190}'nin mızrakları, nehirdeki Freshwater Crocolisk'ler üzerinde",

	-- Step 36: Tran'gul
	-- {npc:256710} Tran'gul · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["{npc:256710} stands beside {npc:256418} in the middle of {area:16743}: now that the Farholde camp has had its lesson, he has work in {area:16723}."] = "{npc:256710}, {area:16743}'ın ortasında {npc:256418}'un yanında duruyor: Farholde kampı dersini aldığına göre {area:16723}'de bir işi var.",

	-- Step 37: Fuzzle
	-- {area:16723} Sunnyglade · {npc:259158} Fuzzle
	["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, waits in a cage at the arrow."] = "Rog'mar'ın batısında Twilight tarikatı çiftlik kasabası {area:16723}'i tutuyor. Kaçmak isteyen bir kobold olan {npc:259158}, okun gösterdiği yerde bir kafeste bekliyor.",
	-- {quest:94961} Biting the Hand · {npc:259158} Fuzzle
	["{quest:94961}, {npc:259158} in his cage"] = "{quest:94961} görevi, kafesindeki {npc:259158}",

	-- Step 38: Sunnyglade
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade
	["The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them.\nCareful: {npc:256899}, an elite ogre (level 41), walks the western streets of {area:16723}, around 44-47,47-52. Pull the cultists out towards you and let him pass."] = "Tarikatçılar sokakları ve tarlaları doldurmuş; mektupları kasabanın kuzey tarafındaki Shadowmancer'lar taşıyor. Parmak kemikleri hepsinden düşüyor.\nDikkat: Elit bir ogre (41. seviye) olan {npc:256899}, {area:16723} kasabasının batı sokaklarında, yaklaşık 44-47,47-52 civarında yürüyor. Tarikatçıları kendine doğru çek ve onun geçmesine izin ver.",

	-- Step 39: Fuzzle
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["{npc:259158} wants out of {area:16723}: lead him west to his treasure at the edge of town and keep the cultists off him."] = "{npc:259158} {area:16723}'den çıkmak istiyor: onu batıya, kasabanın kenarındaki hazinesine götür ve tarikatçıları ondan uzak tut.",
	-- {npc:259158} Fuzzle
	["{npc:259158} in his cage"] = "{npc:259158}, kafesinde",
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["lead {npc:259158} out of {area:16723} to his treasure, west of the town"] = "{npc:259158}'ı {area:16723}'den çıkarıp kasabanın batısındaki hazinesine götür",

	-- Step 40: Tran'gul
	-- {area:16743} Rog'mar
	["East back to {area:16743}."] = "Doğuya, {area:16743}'a dön.",
	-- {quest:94727} Digging for Answers · {npc:260931} Clubtoe · {area:16723} Sunnyglade
	["{quest:94727}: for {npc:260931} in {area:16723}"] = "{quest:94727} görevi: {area:16723}'deki {npc:260931} için",

	-- Step 41: Clubtoe
	-- {area:16723} Sunnyglade · {npc:260931} Clubtoe · {npc:256710} Tran'gul
	["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Yine batıya, {area:16723}'e git: kaçmak isteyen bir Twilight madencisi olan {npc:260931}, kasabanın doğu kenarının altındaki mağarada, sokağın bir kat aşağısında bekliyor. Onu ikna et, sonra {npc:256710}'un görevini teslim et; kayıp ogrelerden biri birkaç adım batıda duruyor.",
	-- {npc:260931} Clubtoe
	["talk {npc:260931} round"] = "{npc:260931} ile konuşup onu ikna et",
	-- {npc:261208} Twilight Brute
	["{npc:261208}, a few steps west"] = "{npc:261208}, birkaç adım batıda",

	-- Step 42: The ritual grounds
	["The ritual grounds"] = "Ayin alanı",
	-- {area:16723} Sunnyglade · {npc:256899} Chogg'Zac
	["The ritualists and their empowered brutes gather at the ritual circles in the middle of {area:16723}: wreck five of the circles.\nCareful: {npc:256899}, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull."] = "Ayinciler ve güçlendirilmiş brute'ları {area:16723} kasabasının ortasındaki ayin çemberlerinde toplanıyor: çemberlerden beşini yok et.\nDikkat: Elit ogre {npc:256899} (41. seviye) batı sokaklarından buraya doğru yürüyor: her çekişten önce onu gözle.",
	-- plural, as words: Twilight Ritual Circles = {npc:262006} Twilight Ritual Circle
	["destroy 5 Twilight Ritual Circles"] = "5 Twilight Ritual Circle yok et",

	-- Step 43: Armory of Sunnyglade
	-- {area:16723} Sunnyglade · {item:278868} Tremayne Family Blacksmithing Techniques · {npc:5819} Mirelle Tremayne · {zone:1458} Undercity
	["Just west of the ritual circles in {area:16723}'s forge: recover the {item:278868} for {npc:5819} in {zone:1458}."] = "",

	-- Step 45: Twilight No More!
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade · {npc:260931} Clubtoe · {quest:95420} Land of Giants · {npc:255829} Clugfist · {quest:94668} Bloodmaster's Ring · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised. {npc:260931} wants both his heads, and the rest of the zone's ogre story waits on them: {quest:95420}, {npc:255829}'s quests and the {quest:94668} in {area:16726}, then {npc:258570}'s camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out."] = "{area:16723} kasabasının batı kenarındaki iki başlı ogre {npc:256899} bir elit (41. seviye): grup kurman tavsiye edilir. {npc:260931} onun iki kafasını da istiyor ve bölgenin ogre hikâyesinin geri kalanı buna bağlı: {quest:95420} görevi, {npc:255829}'in görevleri ve {area:16726}'taki {quest:94668} görevi, ardından batıdaki {npc:258570} kampı (toplam yaklaşık 21.000 XP). Onu atlarsan rehber bunları dışarıda bırakır.",

	-- Step 46: Chogg'Zac
	["Clear the cultists around him first and come in with full health and mana."] = "Önce çevresindeki tarikatçıları temizle ve canın ile manan tamken gir.",

	-- Step 47: Clubtoe
	-- {quest:95418} Spread the Word · {npc:256710} Tran'gul · {area:16743} Rog'mar
	["{quest:95418}: for {npc:256710} in {area:16743}"] = "{quest:95418} görevi: {area:16743}'daki {npc:256710} için",

	-- Step 48: Gelinda Coppergleam
	-- {area:16723} Sunnyglade · {npc:262399} Gelinda Coppergleam
	["South-west from {area:16723} into the Cinderscale dragonkin's hollow: {npc:262399}, a prospector who deals with both sides, camps by its mouth."] = "",

	-- Step 49: The Cinderscale hollow
	["The Cinderscale hollow"] = "Cinderscale çukuru",
	-- {item:271611} Cubic Draconia
	["The whelps nest all over the hollow; the warriors guard its back, by the {item:271611}. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group."] = "Yavru ejderhalar çukurun her yerinde yuva yapmış; savaşçılar çukurun arka tarafını, {item:271611} yanında koruyor. Savaşçılar 41-42. seviye: onları tek tek çek. Nadir elit bir drake olan Scaldaron da burada olabilir: grubun yoksa ona dokunma.",

	-- Step 51: Tran'gul
	-- {area:16743} Rog'mar · {npc:260931} Clubtoe · {npc:256710} Tran'gul · {npc:255829} Clugfist
	["East back to {area:16743}: {npc:260931}'s word goes to {npc:256710}, and {npc:256710}'s to {npc:255829}, the ogres' chieftain."] = "Doğuya, {area:16743}'a dön: {npc:260931}'nun haberi {npc:256710}'a, {npc:256710}'un haberi de ogrelerin reisi {npc:255829}'e gidiyor.",
	-- {quest:95420} Land of Giants · {npc:255829} Clugfist · {area:16726} Bolder'ok
	["{quest:95420}: for {npc:255829} in {area:16726}"] = "{quest:95420} görevi: {area:16726}'taki {npc:255829} için",

	-- Step 52: WANTED: Scoutmaster Vargas
	-- {npc:260211} Scoutmaster Vargas · {npc:256728} Na'zok · {npc:258031} Neza Bloodsnout
	["{npc:260211} is an elite (level 42) at the Alliance scouts' camp in the hills south-east of {npc:256728}, where you go next: grouping up is advised. The poster hangs in the middle of the fort; {npc:258031} takes the eye, later in this guide."] = "{npc:260211}, sıradaki gideceğin {npc:256728} kampının güneydoğusundaki tepelerde, Alliance keşif erlerinin kampında bulunan bir elit (42. seviye): grup kurman tavsiye edilir. İlan kalenin ortasında asılı; gözü bu rehberin ilerisinde {npc:258031} alıyor.",
	["the Wanted poster"] = "Wanted ilanı",

	-- Step 53: Na'zok's camp
	-- {npc:256728} Na'zok
	["{npc:256728}'s camp"] = "{npc:256728} kampı",
	-- {area:16743} Rog'mar · {npc:256728} Na'zok
	["North-east from {area:16743} up into the hills: {npc:256728} watches the Paletusk boars from his camp."] = "{area:16743}'dan kuzeydoğuya, tepelere çık: {npc:256728}, kampından Paletusk yaban domuzlarını gözlüyor.",

	-- Step 54: Bolder'ok
	-- {area:16726} Bolder'ok · {npc:255829} Clugfist
	["North-west to {area:16726}, the ogres' town. {npc:255829}, its chieftain, sits on the hill. The ogres are friendly while you leave them alone."] = "Kuzeybatıya, ogrelerin kasabası {area:16726}'a git. Kasabanın reisi {npc:255829} tepede oturuyor. Sen onlara dokunmadıkça ogreler dost.",

	-- Step 55: The Twilight ogres' camp
	["The Twilight ogres' camp"] = "Twilight ogrelerinin kampı",
	-- {npc:256728} Na'zok · {npc:260973} Klunk · {item:269257} Skullbasher · {npc:260211} Scoutmaster Vargas
	-- plural, as words: Twilight Maulers = {npc:260968} Twilight Mauler · Farholde Ambushers = {npc:260023} Farholde Ambusher
	["The Twilight Maulers and Firecallers camp on the ridge east of {npc:256728}. {npc:260973}, who carries the {item:269257}, stands among them. Just south of the ogres, {npc:260211} (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him."] = "Twilight Mauler ve Firecaller'lar {npc:256728} kampının doğusundaki sırtta kamp kurmuş. {item:269257} eşyasını taşıyan {npc:260973} aralarında duruyor. Ogrelerin hemen güneyinde {npc:260211} (Alliance eliti, 42. seviye) ve Farholde Ambusher'ları keşif erlerinin kampını tutuyor: onun için bir grupla gelmediysen kampın kuzeyinde kal.",
	-- {item:269257} Skullbasher · {npc:260973} Klunk
	["{item:269257}, from {npc:260973}"] = "{item:269257}, {npc:260973} adlı ogreden",

	-- Step 57: The paletusks
	["The paletusks"] = "Paletusk'lar",
	-- {npc:256728} Na'zok
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Mature Paletusks = {npc:255851} Mature Paletusk
	["South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with {npc:256728}'s staff to send them home; the Mature Paletusks around the hills drop the boar meat."] = "Tepelerden güneye in, Alliance keşif kampının batı tarafından dolaş: Young Paletusk'lara {npc:256728}'un asasıyla dokunup onları eve gönder; tepelerin çevresindeki Mature Paletusk'lar domuz etini düşürüyor.",
	-- {item:268521} Swineherd's Staff
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk
	["{item:268521}, on the Young Paletusks"] = "{item:268521}, Young Paletusk'lar üzerinde",
	-- {item:769} Chunk of Boar Meat
	-- plural, as words: Mature Paletusks = {npc:255851} Mature Paletusk
	["{item:769}, from the Mature Paletusks"] = "{item:769}, Mature Paletusk'lardan",

	-- Step 59: Jom-jom's Escape
	-- {npc:258048} Jom-jom · {npc:256728} Na'zok · {area:16726} Bolder'ok
	["{npc:258048} waits at the back of the cave by the Twilight ogres' camp north-east of {npc:256728}: go all the way in to find him, then take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048}, {npc:256728} kampının kuzeydoğusundaki Twilight ogre kampının yanında bulunan mağaranın en dibinde bekliyor: onu bulmak için sonuna kadar içeri gir, sonra onu evine, {area:16726}'a götür ve tarikatçıları ondan uzak tut. Ölürse görevi ondan yeniden al.",
	-- {npc:258048} Jom-jom
	["{npc:258048}, in the cave"] = "{npc:258048}, mağarada",
	-- {npc:258048} Jom-jom · {area:16726} Bolder'ok
	["help {npc:258048} reach {area:16726}"] = "{npc:258048} adlı ogrenin {area:16726}'a ulaşmasına yardım et",

	-- Step 60: Bolder'ok
	-- {npc:255829} Clugfist · {npc:257062} Jezap Jinglesprocket · {quest:94668} Bloodmaster's Ring
	["Back to {npc:255829} on his hill. {npc:257062} runs the {quest:94668} just below it."] = "Tepesindeki {npc:255829}'e dön. {npc:257062}, tepenin hemen aşağısında {quest:94668} görevini yönetiyor.",

	-- Step 61: Clugfist
	-- {quest:95428} Clugfist's Decree · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95428}: for {npc:256418} in {area:16743}, later in this guide"] = "{quest:95428} görevi: bu rehberin ilerisinde {area:16743}'daki {npc:256418} için",
	-- {quest:94669} Pay to Play
	["{quest:94669}: the Ring's bouts, one-on-one fights with elites (41-45); a deposit first"] = "{quest:94669} görevi: Ring'in dövüşleri, elitlerle (41-45) bire bir savaşlar; önce bir depozito",

	-- Step 62: The Bloodmaster's Ring: Buzzbeak
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Buzzbeak"] = "{quest:94670} görevi: Buzzbeak",
	-- {npc:255829} Clugfist · {npc:258626} Mog'thar · {npc:257059} Chub'chob · {npc:257062} Jezap Jinglesprocket
	["Each bout is a fight in the ring below {npc:255829}'s hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) and {npc:257059} (45). Come in rested, with full health and mana; if a bout goes wrong, {npc:257062} offers it again."] = "Her dövüş, {npc:255829}'in tepesinin aşağısındaki arenada bir elite karşı yapılıyor: Buzzbeak (41), Kronk ve Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) ve {npc:257059} (45). Dinlenmiş olarak, canın ve manan tamken gir; bir dövüş kötü giderse {npc:257062} onu yeniden sunuyor.",
	-- {quest:94670} Bloodmaster's Ring
	["{quest:94670}: Buzzbeak"] = "{quest:94670} görevi: Buzzbeak",
	["beat Buzzbeak"] = "Buzzbeak'i yen",

	-- Step 63: The Bloodmaster's Ring: Kronk and Bonegnaw
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Kronk and Bonegnaw"] = "{quest:94670} görevi: Kronk ve Bonegnaw",
	["Kronk"] = "Kronk",
	["Bonegnaw"] = "Bonegnaw",

	-- Step 64: The Bloodmaster's Ring: Mog'thar
	-- {quest:94962} Bloodmaster's Ring · {npc:258626} Mog'thar
	["The {quest:94962}: {npc:258626}"] = "{quest:94962} görevi: {npc:258626}",
	-- {npc:258626} Mog'thar · {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:258626} is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; {npc:257058}'s and {npc:263440}'s errands and the last two bouts come after him."] = "{npc:258626} 43. seviye bir elit, burada senin seviyende ya da üstünde: kimsenin sana yardım edemeyeceği arenada zor bir bire bir dövüş. Yalnızca dinlenmiş olarak, canın ve manan tamken gir; {npc:257058}'ın ve {npc:263440}'un işleri ile son iki dövüş ondan sonra geliyor.",

	-- Step 65: Gobam and Hamur
	-- {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:257058} and {npc:263440}"] = "{npc:257058} ve {npc:263440}",
	-- {npc:258626} Mog'thar · {npc:257062} Jezap Jinglesprocket · {npc:257058} Gobam · {npc:263440} Hamur · {area:16727} Powderfuse Port · {item:265806} Riverweed · {area:16743} Rog'mar · {area:16726} Bolder'ok
	["With {npc:258626} beaten, {npc:257062} sends you to {npc:257058}, who keeps the Ring's beasts a few steps north-east of the ring; {npc:263440}, just south of the ring, wants good rock. {npc:257058}'s boar treat needs Sweetberries from the pirates' slopes north of {area:16727} and {item:265806} from the river between {area:16743} and {area:16726}: this guide gathers both and brings you back here after the port, for the Ring's last two bouts."] = "{npc:258626} yenilince {npc:257062} seni, Ring'in hayvanlarına arenanın birkaç adım kuzeydoğusunda bakan {npc:257058}'a gönderiyor; arenanın hemen güneyindeki {npc:263440} ise iyi kaya istiyor. {npc:257058}'ın domuz ikramı için {area:16727}'un kuzeyindeki korsan yamaçlarından Sweetberry ve {area:16743} ile {area:16726} arasındaki nehirden {item:265806} gerekiyor: bu rehber ikisini de toplatıyor ve Ring'in son iki dövüşü için limandan sonra seni buraya geri getiriyor.",

	-- Step 66: The rock piles
	["The rock piles"] = "Kaya yığınları",
	-- {area:16726} Bolder'ok · {npc:263440} Hamur
	["South-east from {area:16726} on the way down to the port: {npc:263440}'s rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp."] = "Limana inerken {area:16726}'tan güneydoğuya: {npc:263440}'un kaya yığınları kasabanın hemen güneyindeki tepelerde ve Twilight ogre kampının batısındaki yamaçlarda.",

	-- Step 67: Powderfuse Port
	-- {area:16727} Powderfuse Port · {npc:255897} Friz Frazzlespark · {npc:259962} Fimbo Greasemitz
	["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks. {npc:259962} cooks by the inn."] = "Tepelerden güneydoğuya, kıyıdaki goblin limanı {area:16727}'a in. {npc:255897} rıhtımların batı ucunda bir tezgâh işletiyor. {npc:259962} hanın yanında yemek pişiriyor.",
	-- {object:628948} WANTED! · {npc:260235} Trapclaw
	["The {object:628948} poster by the inn: {npc:260235}"] = "Hanın yanındaki {object:628948} ilanı: {npc:260235}",

	-- Step 68: WANTED: Old Rot-Chum
	-- {npc:257001} Old Rot-Chum
	["{npc:257001} is an elite (level 42) on the south shore: grouping up is advised."] = "{npc:257001}, güney kıyısında elit bir yaratık (42. seviye): grup kurman önerilir.",
	-- {object:628948} WANTED!
	["The {object:628948} poster by the inn"] = "Hanın yanındaki {object:628948} ilanı",

	-- Step 69: The north pier
	["The north pier"] = "Kuzey iskelesi",
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Find {npc:259961} on the north pier."] = "Kuzey iskelesinde {npc:259961}'i bul.",

	-- Step 70: Wharfmaster Whizzbuzz
	-- {npc:259961} Wharfmaster Whizzbuzz · {item:277974} Twice Reordered Package
	["{npc:259961} on the north pier takes Lozgil's {item:277974}."] = "Kuzey iskelesindeki {npc:259961}, Lozgil'in {item:277974} paketini alıyor.",

	-- Step 71: The murlocs, south-west
	["The murlocs, south-west"] = "Murloc'lar, güneybatıda",
	-- {npc:257001} Old Rot-Chum · {quest:95260} Terrors From the Deep · {npc:260231} Argo Brinewhistle
	["South-west along the shore from the port: the saltwater murlocs camp along this northern stretch of the beach — stay along this loop clear of {npc:257001} (42, elite) patrolling south-east around 77,73. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "",

	-- Step 72: The sand crawlers, south-west
	["The sand crawlers, south-west"] = "",
	-- {npc:257001} Old Rot-Chum · {npc:257861} Admiral Lamora
	["Work the sand crawlers along this stretch of the south-west beach before heading back to port — clear of {npc:257001} to the south and {npc:257861} north of the docks."] = "",

	-- Step 74: Back through the port
	["Back through the port"] = "Limandan geri geç",
	-- {npc:259962} Fimbo Greasemitz
	["Back north along the shore: hand in the murlocs, the hide, and {npc:259962}'s Taste of the Sea on the docks on your way north."] = "",
	-- {quest:95261} It Takes Guts
	["{quest:95261}: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates"] = "{quest:95261} görevi: hayvan bağırsakları yol boyunca toplanıyor; mantarlar korsanların batısındaki sırtta yetişiyor",

	-- Step 75: Beast Entrails as you go
	-- {item:268632} Beast Entrails
	["{item:268632} as you go"] = "{item:268632}, yol boyunca",
	-- {zone:2548} Riverglades · {item:268632} Beast Entrails · {npc:260231} Argo Brinewhistle · {npc:257001} Old Rot-Chum · {npc:263380} Ghostmaw
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: work the Young Paletusks and Plains Prowlers along the ridge west of the pirates (72.4,39.9 to 73.0,41.0).\nCareful: {npc:257001} (elite, 42) wanders the south shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "",

	-- Step 76: Trapclaw
	-- {npc:260235} Trapclaw · {npc:259758} Gul'gash
	["East of the docks among the shore rocks: {npc:260235}, a big crab, scuttles along the outer rocks away from the town guards. {npc:259758}, a rare elite of level 49, roams the coast from the docks north to the pirates' camp: if you see him, keep well away."] = "",

	-- Step 77: The Eastsea pirates
	["The Eastsea pirates"] = "Eastsea korsanları",
	-- {npc:259758} Gul'gash
	["North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. {npc:259758} walks the camp too: keep an eye out for him."] = "Kıyı boyunca kuzeydoğuya, uçurumlardaki korsan kampına git. Buccaneer'lar ve musketeer'lar kaçak malları taşır. {npc:259758} da kampta dolaşır: ona göz kulak ol.",

	-- Step 78: Powderfuse Port
	-- {npc:259961} Wharfmaster Whizzbuzz · {zone:1446} Tanaris · {area:16727} Powderfuse Port
	["Back to the port, from the north pier west through the docks. Leave {npc:259961}'s level 44-45 pirate follow-ups for when the {zone:1446} boat brings you back to {area:16727} later."] = "",
	-- {quest:95293} Smuggler's Special · {npc:260390} Captain Bentcoin
	["{quest:95293}: for {npc:260390} at the pirates' camp"] = "{quest:95293}: korsan kampındaki {npc:260390} için",

	-- Step 80: Sweetberries
	["Sweetberries"] = "Sweetberry'ler",
	-- {npc:257058} Gobam · {item:265808} Sweetberry
	["North along the coast toward the pirates' camp: {npc:257058}'s {item:265808} bushes grow on the slopes west of the camp."] = "",

	-- Step 81: Captain Bentcoin
	-- {npc:260390} Captain Bentcoin · {npc:260391} Captain Haynes · {npc:259758} Gul'gash
	-- was: ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Uçurumlar boyunca doğuya, korsan kampının en ucuna git: {npc:260390} suyun kenarında, {npc:260391} de yanında bekliyor."
	["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 82: Rotflesh Mushrooms
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom
	["Rotflesh Mushrooms"] = "Rotflesh Mushrooms",
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom · Mature Paletusks = {npc:255851} Mature Paletusk
	-- was: ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Kuzeydeki gemiden batıya, sırta tırman: Rotflesh Mushrooms, Twilight ogre'larının kampına yakın, kayaların arasında yetişir. Sırttaki Mature Paletusks da bağırsak verir."
	["West from the pirates' camp, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "",

	-- Step 83: Finish the Beast Entrails
	-- {item:268632} Beast Entrails
	["Finish the {item:268632}"] = "{item:268632} toplamayı bitir",
	-- {item:268632} Beast Entrails · {npc:259758} Gul'gash
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Work the Young Paletusks and Plains Prowlers on this ridge south-east of the mushroom camp to finish {item:268632} safely away from the port bruisers and {npc:259758}."] = "",

	-- Step 84: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark · {area:35} Booty Bay · {area:977} Steamwheedle Port · {npc:260231} Argo Brinewhistle
	["Down to the port: {npc:255897} has two errands for {area:35} and {area:977}, and {npc:260231} wants the sea monster off the southern shallows."] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95295} I Know a Guy · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95295}, for {npc:3945} in {area:35} in the next guide"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95296} Shipping and Handling · {npc:260405} Wharfmaster Steamfizzle · {area:977} Steamwheedle Port
	-- was: ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296} görevi, {zone:1444} ve {zone:1446} rehberinde {area:977}'taki {npc:260405} için"
	["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the next guide"] = "",
	-- {quest:95267} The Monster Surfaces · {npc:260244} Monstrous Threshadon
	["{quest:95267}: summon the {npc:260244} (level 42) in the western shallows south-west of the port"] = "",

	-- Step 85: The Monster Surfaces
	-- {npc:260244} Monstrous Threshadon · {npc:257001} Old Rot-Chum
	["The {npc:260244} (level 42) surfaces in the western shallows south-west of the port, well clear of {npc:257001} along the eastern shore."] = "",
	-- {item:268633} Sea Monster's Head
	["{item:268633}, where the Threshadon surfaces when you call him"] = "{item:268633}, Threshadon'u çağırdığında yüzeye çıktığı yerde",

	-- Step 87: The river: Riverweed
	-- {item:265806} Riverweed
	["The river: {item:265806}"] = "Nehir: {item:265806}",
	-- {area:16726} Bolder'ok · {npc:257058} Gobam · {item:265806} Riverweed · {area:16743} Rog'mar
	["From the port, ride north-west to the river and follow it upstream towards {area:16726}: {npc:257058}'s {item:265806} grows along its banks between {area:16743} and {area:16726}."] = "Limandan kuzeybatıya, nehre git ve onu akıntıya karşı {area:16726}'a doğru takip et: {npc:257058}'ın istediği {item:265806}, {area:16743} ile {area:16726} arasında nehir kıyısı boyunca yetişiyor.",

	-- Step 89: Gobam
	-- {area:16726} Bolder'ok · {npc:263440} Hamur · {npc:257058} Gobam · {npc:257062} Jezap Jinglesprocket
	["North up the river to {area:16726}: {npc:263440} just south of the ring, {npc:257058} north-east of it, then {npc:257062}."] = "Nehir boyunca kuzeye, {area:16726}'a git: arenanın hemen güneyinde {npc:263440}, kuzeydoğusunda {npc:257058}, sonra {npc:257062}.",

	-- Step 90: The Bloodmaster's Ring: Snufflesnout
	-- {quest:94965} Bloodmaster's Ring
	["The {quest:94965}: Snufflesnout"] = "{quest:94965} görevi: Snufflesnout",
	["Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "Snufflesnout (44) elit: kimsenin sana yardım edemeyeceği arenada zor bir bire bir dövüş. Dinlenmiş olarak, canın ve manan tamken gir.",
	["Snufflesnout (44)"] = "Snufflesnout (44)",

	-- Step 91: The Bloodmaster's Ring: Chub'chob
	-- {quest:94965} Bloodmaster's Ring · {npc:257059} Chub'chob
	["The {quest:94965}: {npc:257059}"] = "{quest:94965} görevi: {npc:257059}",
	-- {npc:257059} Chub'chob
	["{npc:257059} (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "{npc:257059} (45) elit: kimsenin sana yardım edemeyeceği arenada zor bir bire bir dövüş. Dinlenmiş olarak, canın ve manan tamken gir.",
	-- {npc:255829} Clugfist
	["{npc:255829}, on the hill"] = "{npc:255829}, tepede",

	-- Step 92: Rog'mar
	-- {area:16743} Rog'mar · {area:16726} Bolder'ok · {npc:256418} Krom'rosh · {npc:255829} Clugfist · {npc:258570} Da'grosh
	["Back to {area:16743}: from {area:16726} south-west down the river, or from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "{area:16743}'a dön: {area:16726}'tan nehir boyunca güneybatıya ya da Hearthstone'unun bağlı olduğu limandan. Kalenin ortasındaki {npc:256418}: {npc:255829}'in haberi onu batıdaki savaşçısı {npc:258570}'u aramaya yöneltiyor.",
	-- {quest:94744} The Wayward Warrior · {npc:258570} Da'grosh · {area:16723} Sunnyglade
	["{quest:94744}: for {npc:258570}, west of {area:16723}"] = "{quest:94744} görevi: {area:16723}'in batısındaki {npc:258570} için",

	-- Step 94: Fly to Kargath
	-- {npc:258570} Da'grosh · {npc:256899} Chogg'Zac · {zone:2548} Riverglades · {area:16743} Rog'mar · {npc:255993} Grakna · {area:340} Kargath · {area:3} Badlands
	["The rest of this guide is {npc:258570}'s camp in the west, which waits on {npc:256899}: without him the {zone:2548} end here. Back to {area:16743} from the port, where your Hearthstone is set: {npc:255993}, the wind rider master in the middle of the fort, flies to {area:340} in the {area:3}, where the next guide starts."] = "Bu rehberin geri kalanı batıdaki {npc:258570} kampı ve o da {npc:256899}'a bağlı: onsuz {zone:2548} burada bitiyor. Hearthstone'unun bağlı olduğu limandan {area:16743}'a dön: kalenin ortasındaki wind rider ustası {npc:255993}, sonraki rehberin başladığı {area:3} bölgesindeki {area:340}'a uçuyor.",

	-- Step 95: Da'grosh
	-- {area:16743} Rog'mar · {area:16723} Sunnyglade · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {npc:256418} Krom'rosh
	["West from {area:16743} through {area:16723} and on up the valley towards {area:16685}: {npc:258570}, {npc:256418}'s wayward warrior, keeps a camp in the hills below the Twilight cult's fortress."] = "{area:16743}'dan batıya, {area:16723} içinden geç ve vadiden yukarı {area:16685}'a doğru devam et: {npc:256418}'un yolunu kaybetmiş savaşçısı {npc:258570}, Twilight tarikatının kalesinin aşağısındaki tepelerde kamp kurmuş.",

	-- Step 96: Crag'rog
	-- {npc:260993} Crag'rog · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:260993}, a {area:16726} ogre, hides in the cave west of {npc:258570}'s camp."] = "{area:16726} ogrelerinden {npc:260993}, {npc:258570} kampının batısındaki mağarada saklanıyor.",

	-- Step 97: The Twilight camps
	["The Twilight camps"] = "Twilight kampları",
	-- {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg · {npc:258032} Twilight Forgemaster · {item:265821} Twilight Key · {npc:257450} Rog'mar Scout
	-- plural, as words: Twilight Champions = {npc:256799} Twilight Champion · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["Work the northern Twilight camp below the mine, well north of {npc:256881} and {npc:256891} (elites, 46) in the fortress and the {npc:258032} (46, rare) to the south. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}. Watch for patrolling Twilight Enforcers (elites, 45)."] = "",
	-- plural, as words: Rog'mar Scouts = {npc:257450} Rog'mar Scout
	["free five captive Rog'mar Scouts"] = "beş tutsak Rog'mar Scout'u serbest bırak",

	-- Step 98: The ogre mine
	["The ogre mine"] = "Ogre madeni",
	-- plural, as words: Twilight Enforcers = {npc:256800} Twilight Enforcer
	["North of the camps the cult works ogre miners in a mine, and five of them can be talked into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "Kampların kuzeyinde tarikat, ogre madencileri bir madende çalıştırıyor; bunlardan beşi efendilerine karşı ayaklanmaya ikna edilebilir.\nDikkat: Twilight Enforcer'lar (elit, 45. seviye) kamplar arasında giderken maden ağzının önünden geçiyor. İçeri girmeden önce birinin geçmesini bekle.",
	-- plural, as words: Ogre Miners = {npc:260995} Ogre Miner
	["recruit five Ogre Miners"] = "beş Ogre Miner'ı kendi tarafına kazan",

	-- Step 101: Bring Me His Head
	-- {npc:256881} Overlord Kilgar
	["{npc:256881} is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised."] = "{npc:256881}, vadinin başındaki kalede, çevresindeki Enforcers ile birlikte duran elit bir yaratık (46. seviye): grup kurman önerilir.",

	-- Step 102: Twilight's Shroud
	-- {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["The next guide flies from {area:340} in the {area:3}: up through {area:16685}, the pass at the valley's north-west end, just north of {npc:258570}'s camp. Coming from {area:16743}, ride west through {area:16723} and keep north of the Twilight camps below the pass."] = "Sonraki rehber {area:3} bölgesindeki {area:340}'tan uçuyor: {npc:258570} kampının hemen kuzeyinde, vadinin kuzeybatı ucundaki geçit {area:16685} üzerinden yukarı çık. {area:16743}'dan geliyorsan {area:16723} içinden batıya git ve geçidin aşağısındaki Twilight kamplarının kuzeyinde kal.",

	-- Step 103: Kargath
	-- {area:3} Badlands · {area:340} Kargath · {npc:1068} Gorn · {npc:2944} Boss Tho'grun
	-- was: ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "{area:3} bölgesini geçip bölgenin batı ucunda uçurumlara oyulmuş Horde kalesi {area:340}'a git: uçuş ustası kalenin eteğinde duruyor."
	["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress, and {npc:1068} inside wants {npc:2944} in the south-western {area:3}."] = "",

	-- Step 104: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["East along the road to {npc:2921}: his Greater Rock Elementals (42-44) wait in the same south-western hills as {npc:2944}."] = "",

	-- Step 105: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:3} Badlands · {area:342} Camp Boff · {npc:269756} Malevolent Mirage
	["{npc:2944} (41-42) does not stay in one spot: he walks a long loop across the southern {area:3} with his guards, from {area:342} in the west along the south to about 61,69, north to about 49,49 and back west. Follow his loop until you meet him; watch for {npc:269756} (level 42 elite), Anathemus (45, rare) and Zaricotl (55-56, rare) roaming the southern {area:3}."] = "",
	-- {item:4640} Sign of the Earth · {npc:2944} Boss Tho'grun
	["{item:4640}, from {npc:2944}"] = "",

	-- Step 106: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "",
	-- {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Just west of {npc:2944}, Greater Rock Elementals (42-44) roam the western slopes."] = "",
	-- {item:4628} Bracers of Rock Binding
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["{item:4628}, from Greater Rock Elementals"] = "",

	-- Step 108: Kargath: Broken Alliances
	-- {area:340} Kargath · {npc:1068} Gorn · {item:4640} Sign of the Earth · {object:3202} Grom'gol
	["Back to {area:340}: {npc:1068} takes the {item:4640}, then the next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "{area:3} bölgesini geçip bölgenin batı ucunda uçurumlara oyulmuş Horde kalesi {area:340}'a git: uçuş ustası kalenin eteğinde duruyor.",
	-- ["Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers."] = "Kıyı boyunca kuzeye geri dön: crawler'lara giderken murloc'ları ve deriyi rıhtımda teslim et.",
	-- ["Back to the port, from the north pier west through the docks."] = "Kuzey iskeleden rıhtımın içinden batıya, limana geri dön.",
	-- ["Back to the port."] = "Limana geri dön.",
	-- ["Down to the port."] = "Limana in.",
	-- ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "Uçurumlar boyunca doğuya, korsan kampının en ucuna git: {npc:260390} suyun kenarında, {npc:260391} de yanında bekliyor.",
	-- ["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the shore crawlers on this coast and the boars on the ridge west of the pirates.\nCareful: {npc:257001} (elite, 42) wanders the shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "{zone:2548} bölgesindeki çoğu hayvan {npc:260231} için {item:268632} düşürüyor: bu kıyıdaki shore crawler'lar ve korsanların batısındaki sırttaki domuzlar.\nDikkat: {npc:257001} (elit, 42) sahilde, {npc:263380} (elit, 42) nehirde dolaşıyor: hayvanlarını onlardan uzakta avla.",
	-- ["North along the beach from the docks: the crawlers drop the meat for {npc:259962}, and their entrails count for {npc:260231}. {npc:260235}, a big crab, scuttles along the rocks east of the docks. {npc:259758}, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away."] = "Rıhtımlardan sahil boyunca kuzeye: crawler'lar {npc:259962} için et düşürüyor, bağırsakları da {npc:260231} için sayılıyor. Büyük bir yengeç olan {npc:260235}, rıhtımların doğusundaki kayalarda koşturuyor. 49. seviye nadir elit {npc:259758}, rıhtımlardan korsan kampına kadar bu kıyıda dolaşıyor: görürsen uzak dur.",
	-- ["North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs.\nCareful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them."] = "Limandan kıyı boyunca kuzeye: Eastsea raider ve bombardier'ları, korsan kampının batısındaki yamaçlarda barut fıçılarının arasına mevzilenmiş. Bu uçurumlarda {npc:259758}'a dikkat et.\nDikkat: Eastsea Raider'lar 44-45. seviye, burada senden bir iki seviye yukarıda: onları yamaçların kenarından tek tek çek ve arkalarındaki kamptan uzak dur.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. {quest:95124} walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Bir kez daha korsan uçurumlarına çık. Whizzbuzz'ın patlayıcılarını kampın aşağısında demirli üç gemiye, güneyden kuzeye doğru yerleştir. {quest:95124} görevinin hedefi ortadaki geminin üst güvertesinde dolaşıyor; ganimet sandığı güvertenin altında. Yolda {npc:259758}'a göz kulak ol.\nDikkat: {quest:95124} görevinin hedefi 45. seviye, burada senden bir iki seviye yukarıda: önce çevresindeki güverteyi temizle ve canın tamken gir.",
	-- ["Plant a {item:268505} on the middle ship"] = "Ortadaki gemiye bir {item:268505} yerleştir",
	-- ["Plant a {item:268505} on the northern ship"] = "Kuzeydeki gemiye bir {item:268505} yerleştir",
	-- ["Plant a {item:268505} on the southern ship"] = "Güneydeki gemiye bir {item:268505} yerleştir",
	-- ["South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. {npc:259758} wanders down to this beach too."] = "Güneydoğuya, limana doğru dön: rıhtımların kuzeyindeki sahildeki shore crawler'lar en hızlı bağırsak kaynağı. {npc:259758} da bu sahile kadar iniyor.",
	-- ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "Tepelerden güneydoğuya, kıyıdaki goblin limanı {area:16727}'a in. {npc:255897} rıhtımların batı ucunda bir tezgâh işletiyor, {npc:259962} hanın yanında yemek pişiriyor, {npc:259961} de kuzey iskelesinde çalışıyor.",
	-- ["South-east out of the hills: {npc:262399}, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow."] = "Tepelerden güneydoğuya çık: iki tarafla da iş yapan bir maden arayıcısı olan {npc:262399}, Cinderscale ejderhalarının çukurunun yanında kamp kurmuş.",
	-- ["South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "Limandan kıyı boyunca güneybatıya: tuzlu su murloc'ları kumsallarda kamp kurmuş. Yolda, patikanın yanında gerili boyalı bir deri var: rıhtımdaki {npc:260231} için {quest:95260} görevini başlatır.",
	-- ["The Wildplains lions roam the plains just south of {area:16743}.\nCareful: {npc:263315}, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks."] = "Wildplains aslanları {area:16743}'ın hemen güneyindeki ovalarda dolaşıyor.\nDikkat: Elit bir aslan (41. seviye) olan {npc:263315} aynı ovalarda yaklaşık 59.6,53.2 civarında dolaşıyor: gözünü dört aç ve aslanları onun yürüdüğü yerden uzağa çek.",
	-- ["The crawlers and {npc:260235}"] = "Crawler'lar ve {npc:260235}",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}: free them as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Tarikatın kampları {npc:258570} kampının güneyindeki ve batısındaki vadiyi dolduruyor. Twilight Champion'lar, tutsak bir {npc:257450}'u serbest bırakan {item:265821} düşürüyor: buldukça serbest bırak. Twilight Enforcer'lar (elit, 45. seviye) kamplarda devriye geziyor: her çekişten önce nereden yürüdüklerine bak. {npc:256881} ve {npc:256891} (elit, 46) vadinin başındaki kaleyi tutuyor: tarikatçıları onlardan uzağa çek. {npc:258023}'ın Alliance kampı vadinin güney ucunda ve Farholde Lookout'ları (46. seviye) Horde'a saldırıyor: kampın kuzeyinde kal.",
	-- ["The pirates' second wave"] = "Korsanların ikinci dalgası",
	-- ["The pirates' ships"] = "Korsan gemileri",
	-- ["The {npc:260244} only surfaces when called with the bait, in the shallows south-west of the port. {npc:257001}, an elite, walks the shore close by."] = "{npc:260244} yalnızca yemle çağrıldığında, limanın güneybatısındaki sığ sularda yüzeye çıkar. Elit {npc:257001} hemen yakındaki kıyıda dolaşır.",
	-- ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "Kuzeydeki gemiden batıya, sırta tırman: Rotflesh Mushrooms, Twilight ogre'larının kampına yakın, kayaların arasında yetişir. Sırttaki Mature Paletusks da bağırsak verir.",
	-- ["on board, at the arrow"] = "gemide, okun olduğu yerde",
	-- ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296} görevi, {zone:1444} ve {zone:1446} rehberinde {area:977}'taki {npc:260405} için",
	-- ["{npc:257058}'s {item:265808} bushes grow on these slopes among the raiders' powder kegs, the last one a little to the north."] = "{npc:257058}'ın {item:265808} çalıları bu yamaçlarda, akıncıların barut fıçılarının arasında yetişiyor; sonuncusu biraz kuzeyde.",
	-- ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033} görevi, {zone:1444} rehberinde {area:1099} kampındaki {npc:8115} için",
	-- ["{quest:95267}: a big beast in the shallows south-west of the port, near {npc:257001}, the elite"] = "{quest:95267}: limanın güneybatısındaki sığ sularda, elit {npc:257001} yakınında büyük bir canavar",
}
