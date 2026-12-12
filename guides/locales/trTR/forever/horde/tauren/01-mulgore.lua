-- Turkish (trTR): the guide forever/horde/tauren/01-mulgore (forever/horde/tauren/01-mulgore.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Camp Narache
	-- {area:221} Camp Narache · {npc:2980} Grull Hawkwind
	["You start on the mesa of {area:221}. {npc:2980} and the chief stand by the big tent in the middle."] = "{area:221} kampının bulunduğu platoda başlarsın. {npc:2980} ve reis, ortadaki büyük çadırın yanında durur.",
	-- {npc:2981} Chief Hawkwind
	["{npc:2981}, inside"] = "{npc:2981}, içeride",

	-- Step 2: Greatmother Hawkwind
	-- {npc:2991} Greatmother Hawkwind · {object:2907} Water Pitcher
	["{npc:2991} sits by the tent on the camp's eastern edge; the {object:2907} stands next to her."] = "{npc:2991} kampın doğu kenarındaki çadırın yanında oturur; {object:2907} onun yanında durur.",

	-- Step 3: Camp Narache: kill these as you meet them
	-- {area:221} Camp Narache
	["{area:221}: kill these as you meet them"] = "{area:221}: bunlarla karşılaştıkça öldür",
	-- {npc:2980} Grull Hawkwind
	["Plainstriders roam the mesa all around the camp: take their meat and feathers on the way back to {npc:2980}."] = "Plainstrider'lar kampın çevresinde tüm platoda dolaşır: {npc:2980}'in yanına dönerken etlerini ve tüylerini topla.",

	-- Step 4: Grull Hawkwind
	-- {npc:3059} Harutt Thunderhorn
	["{npc:3059}, the warrior trainer; inside"] = "Warrior eğitmeni {npc:3059}; içeride",
	-- {npc:3061} Lanka Farshot
	["{npc:3061}, the hunter trainer"] = "Hunter eğitmeni {npc:3061}",
	-- {npc:3062} Meela Dawnstrider
	["{npc:3062}, the shaman trainer in camp"] = "Kamptaki Shaman eğitmeni {npc:3062}",
	-- {npc:3060} Gart Mistrunner
	["{npc:3060}, the druid trainer beside him"] = "Onun yanındaki Druid eğitmeni {npc:3060}",
	["Inside"] = "İçeride",

	-- Step 5: The Hunt Continues
	-- {npc:6775} Antur Fallow
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, then hunt the cougars south through the hills towards the Seer's tent at their foot."] = "{npc:6775}, kampın batı ucunda, Mountain Cougar'ların dolaştığı tepelerin kuzeybatı köşesinde durur: görevini al, sonra cougar'ları avlayarak tepeler boyunca güneye, eteklerindeki Seer'ın çadırına doğru ilerle.",

	-- Step 6: Seer Graytongue
	["The Seer's tent stands at the foot of the cougars' hills."] = "Seer'ın çadırı cougar tepelerinin eteğinde durur.",

	-- Step 7: The shrine of An'she and Mu'sha
	["The shrine of An'she and Mu'sha"] = "An'she ve Mu'sha tapınağı",
	-- {object:660739} Ritual Fire
	["The incense burns out in ten minutes: run straight east along the southern hills to the {object:660739}."] = "Tütsü on dakikada söner: güney tepeleri boyunca doğruca doğuya, {object:660739}'a koş.",

	-- Step 8: Grull Hawkwind
	-- {area:221} Camp Narache
	["Back north-west up to {area:221}."] = "Kuzeybatıya, {area:221} kampına geri çık.",
	-- {npc:3209} Brave Windfeather · {npc:2980} Grull Hawkwind · {area:221} Camp Narache
	["{npc:3209}, next to {npc:2980}; walks around {area:221}: look inside the circle on the map"] = "{npc:3209}, {npc:2980}'in yanında; {area:221} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 9: Red Cloud Mesa: kill these as you meet them
	-- {area:220} Red Cloud Mesa
	["{area:220}: kill these as you meet them"] = "{area:220}: bunlarla karşılaştıkça öldür",
	-- {npc:8554} Chief Sharptusk Thornmantle · {object:3076} Dirt-stained Map
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {object:3076} lies on the ground in the camp."] = "Battleboar'lar tapınağın kuzeyinde otlar; Bristleback quilboar'ları kuzeydoğudaki vadiyi tutar. {npc:8554} vadinin doğu ucunda durur, {object:3076} da kampta yerde durur.",
	["Below ground"] = "Yer altında",

	-- Step 10: Deathskip to Red Cloud Mesa
	-- {area:220} Red Cloud Mesa
	["Deathskip to {area:220}"] = "Ölerek {area:220}'ya git (deathskip)",
	-- {npc:2954} Bristleback Battleboar · {npc:6491} Spirit Healer
	["Die to the mobs at 63.7,78.4 ({npc:2954}): a death there sends you to this graveyard. Release your spirit and take the {npc:6491}'s resurrection."] = "63.7,78.4'teki yaratıklara ({npc:2954}) kendini öldürt: orada ölmek seni bu mezarlığa gönderir. Ruhunu serbest bırak ve {npc:6491}'dan diril.",

	-- Step 11: Camp Narache
	["Back west to the camp."] = "Batıya, kampa geri dön.",
	-- {npc:3209} Brave Windfeather · {area:221} Camp Narache
	["{npc:3209} walks around {area:221}: look inside the circle on the map"] = "{npc:3209}, {area:221} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 12: Seer Ravenfeather
	-- {npc:5888} Seer Ravenfeather · {area:221} Camp Narache · {quest:1519} Call of Earth
	["{npc:5888} stands in {area:221}. {quest:1519} needs level 4, which you reach with the turn-ins here."] = "{npc:5888}, {area:221} kampında durur. {quest:1519} görevi 4. seviye ister; buradaki teslimlerle o seviyeye ulaşırsın.",

	-- Step 13: Ritual Salve
	-- {area:358} Brambleblade Ravine
	-- plural, as words: Bristleback Shamans = {npc:2953} Bristleback Shaman
	["Back east to {area:358}: the Bristleback Shamans stand among the quilboar there."] = "Doğuya, {area:358}'e geri dön: oradaki quilboar'ların arasında Bristleback Shaman'lar durur.",

	-- Step 14: Call of Earth
	-- {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["Only the {item:6635} shows the {npc:5891}, on the mesa east of the camp."] = "{npc:5891}, kampın doğusundaki yaylada, yalnızca {item:6635} ile görünür.",
	-- {npc:5888} Seer Ravenfeather · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5888}: {npc:5873} and your {item:5175}"] = "{npc:5888}: {npc:5873} ve {item:5175} eşyan",

	-- Step 15: Kaga Wildhoof
	-- {npc:265810} Kaga Wildhoof · {area:222} Bloodhoof Village · {area:220} Red Cloud Mesa · {spell:1229451} Boosted Rest · {zone:1456} Thunder Bluff · {zone:1413} Barrens
	["{npc:265810} waits on the road just south of {area:222}, north out of {area:220}, and sitting by her campfire gives {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "{npc:265810}, {area:220}'dan kuzeye çıkan yolda, {area:222}'in hemen güneyinde bekler; kamp ateşinin yanında oturmak {spell:1229451} verir. Bir meslek öğrendiysen Kaga o mesleğin Camping 101 görevini de verir; görevi o mesleğin eğitmeni alır: Bloodhoof'ta, {zone:1456} durağında ya da Engineering için batı {zone:1413} bölgesinde.",
	-- {spell:1229451} Boosted Rest
	["/sit by Kaga's campfire until you get {spell:1229451}"] = "{spell:1229451} alana kadar Kaga'nın kamp ateşinin yanında /sit yap",

	-- Step 16: Camping 101: Skinning
	-- {npc:6290} Yonn Deepcut · {skill:393} Skinning
	["{npc:6290} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} becerin 20 olunca {npc:6290} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:6290} Yonn Deepcut
	["{npc:265810}: for {npc:6290}"] = "{npc:265810}: {npc:6290} için",

	-- Step 17: Camping 101: Leatherworking
	-- {npc:3069} Chaw Stronghide · {skill:165} Leatherworking
	["{npc:3069} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} becerin 20 olunca {npc:3069} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:3069} Chaw Stronghide
	["{npc:265810}: for {npc:3069}"] = "{npc:265810}: {npc:3069} için",

	-- Step 18: Camping 101: First Aid
	-- {npc:5939} Vira Younghoof · {skill:129} First Aid
	["{npc:5939} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} becerin 20 olunca {npc:5939} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:5939} Vira Younghoof
	["{npc:265810}: for {npc:5939}"] = "{npc:265810}: {npc:5939} için",

	-- Step 19: Camping 101: Fishing
	-- {npc:5938} Uthan Stillwater · {skill:356} Fishing
	["{npc:5938} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} becerin 20 olunca {npc:5938} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:5938} Uthan Stillwater
	["{npc:265810}: for {npc:5938}"] = "{npc:265810}: {npc:5938} için",

	-- Step 20: Camping 101: Herbalism
	-- {npc:3013} Komin Winterhoof · {skill:182} Herbalism
	["{npc:3013} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} becerin 20 olunca {npc:3013} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:3013} Komin Winterhoof
	["{npc:265810}: for {npc:3013}"] = "{npc:265810}: {npc:3013} için",

	-- Step 21: Camping 101: Mining
	-- {npc:3001} Brek Stonehoof · {skill:186} Mining
	["{npc:3001} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} becerin 20 olunca {npc:3001} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:3001} Brek Stonehoof
	["{npc:265810}: for {npc:3001}"] = "{npc:265810}: {npc:3001} için",

	-- Step 22: Camping 101: Alchemy
	-- {npc:11047} Kray · {skill:171} Alchemy
	["{npc:11047} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} becerin 20 olunca {npc:11047} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:11047} Kray
	["{npc:265810}: for {npc:11047}"] = "{npc:265810}: {npc:11047} için",

	-- Step 23: Camping 101: Blacksmithing
	-- {npc:10278} Thrag Stonehoof · {skill:164} Blacksmithing
	["{npc:10278} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} becerin 20 olunca {npc:10278} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:10278} Thrag Stonehoof
	["{npc:265810}: for {npc:10278}"] = "{npc:265810}: {npc:10278} için",

	-- Step 24: Camping 101: Enchanting
	-- {npc:11071} Mot Dawnstrider · {skill:333} Enchanting
	["{npc:11071} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} becerin 20 olunca {npc:11071} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:11071} Mot Dawnstrider
	["{npc:265810}: for {npc:11071}"] = "{npc:265810}: {npc:11071} için",

	-- Step 25: Camping 101: Tailoring
	-- {npc:11051} Vhan · {skill:197} Tailoring
	["{npc:11051} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} becerin 20 olunca {npc:11051} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:11051} Vhan
	["{npc:265810}: for {npc:11051}"] = "{npc:265810}: {npc:11051} için",

	-- Step 26: Camping 101: Engineering
	-- {npc:10993} Twizwick Sprocketgrind · {skill:202} Engineering
	["{npc:10993} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} becerin 20 olunca {npc:10993} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265810} Kaga Wildhoof · {npc:10993} Twizwick Sprocketgrind · {zone:1413} Barrens
	["{npc:265810}: for {npc:10993}, in the western {zone:1413}"] = "{npc:265810}: batı {zone:1413} bölgesindeki {npc:10993} için",

	-- Step 27: Bloodhoof Village
	-- {npc:3063} Krang Stonehoof
	-- plural, as words: Novice Warriors = {npc:10721} Novice Warrior
	["{npc:3063}'s quest: beat three Novice Warriors (or players in duels) next to him."] = "{npc:3063}'un görevi: yanındaki üç Novice Warrior'ı (ya da düelloda oyuncuları) yen.",
	-- {npc:3222} Brave Wildrunner · {area:222} Bloodhoof Village
	["{npc:3222} walks around {area:222}: look inside the circle on the map"] = "{npc:3222}, {area:222} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 28: Bloodhoof Village
	-- {npc:3067} Pyall Silentstride
	["{npc:3067}: Camping 101 asks you to learn it"] = "{npc:3067}: Camping 101 bunu öğrenmeni ister",

	-- Step 29: Yonn Deepcut
	-- {npc:6290} Yonn Deepcut · {npc:3067} Pyall Silentstride · {quest:97936} Camping 101: Skinning
	["{npc:6290}, beside {npc:3067}: {quest:97936}"] = "{npc:6290}, {npc:3067}'ın yanında: {quest:97936}",

	-- Step 30: Chaw Stronghide
	-- {npc:3069} Chaw Stronghide · {npc:3067} Pyall Silentstride · {quest:97934} Camping 101: Leatherworking
	["{npc:3069}, beside {npc:3067}: {quest:97934}"] = "{npc:3069}, {npc:3067}'ın yanında: {quest:97934}",

	-- Step 33: Poison Water
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop · Adult Plainstriders = {npc:2956} Adult Plainstrider · Elder Plainstriders = {npc:2957} Elder Plainstrider · Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["Prairie Wolves, Wiry Swoops and Adult Plainstriders roam the plains around the village; the plains just south of it, toward the well, hold them without the Elder Plainstriders (8-9) and Prairie Wolf Alphas (9-10) that roam farther out."] = "Prairie Wolf'lar, Wiry Swoop'lar ve Adult Plainstrider'lar köyün çevresindeki ovalarda dolaşır; köyün hemen güneyinde, kuyuya doğru uzanan ovalarda bunları, daha uzakta dolaşan Elder Plainstrider'lar (8-9) ve Prairie Wolf Alpha'lar (9-10) olmadan bulursun.",
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop
	["Wiry Swoops south-east of the village"] = "",
	-- {object:2910} Well Stone
	["{object:2910}, 170 yd east"] = "{object:2910}, 170 yd doğuda",

	-- Step 35: Winterhoof Water Well
	-- {npc:2988} Morin Cloudstalker · {quest:99079} Longwalker Malah · {area:821} Rolling Plains
	["The well lies south-east of the village. {npc:2988} camps beside it, and {quest:99079} stands on the {area:821} a little east."] = "Kuyu köyün güneydoğusundadır. {npc:2988} onun yanında kamp kurmuş, {quest:99079} de biraz doğuda, {area:821}'de durur.",
	-- {npc:2988} Morin Cloudstalker
	["{npc:2988} walks around here: look inside the circle on the map"] = "{npc:2988} burada dolaşır: haritadaki çemberin içine bak",

	-- Step 37: Mulgore: kill these as you meet them
	-- {zone:1412} Mulgore
	["{zone:1412}: kill these as you meet them"] = "{zone:1412}: bunlarla karşılaştıkça öldür",
	-- {quest:96130} Chakuyak · {npc:3056} Ghost Howl
	-- plural, as words: Prairie Stalkers = {npc:2959} Prairie Stalker · Flatland Cougars = {npc:3035} Flatland Cougar
	["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it.\nCareful: {npc:3056} (12, a rare white wolf) roams the plains too: leave it be."] = "Yalnız bir kurt olan {quest:96130}, köyün batısındaki ovalarda dolaşır. Prairie Stalker'lar ve Flatland Cougar'lar köyün kuzeyindeki ve batısındaki ovalarda dolaşır.\nDikkat: {npc:3056} (12, nadir bir beyaz kurt) da ovalarda dolaşır: ona dokunma.",

	-- Step 38: Bloodhoof Village
	-- {npc:277182} Ahab Wheathoof · {item:287505} Tender Strider Meat
	["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182} köyün kuzey kenarında durur. Kyle, plainstrider'lardan {item:287505} istiyor.",

	-- Step 39: Thunderhorn Water Well
	-- {item:287505} Tender Strider Meat
	-- plural, as words: Adult Plainstriders = {npc:2956} Adult Plainstrider
	["The well lies north of the village. Adult Plainstriders graze around it: they drop the {item:287505} for Kyle."] = "Kuyu köyün kuzeyindedir. Adult Plainstrider'lar çevresinde otlar: Kyle için {item:287505} düşürürler.",

	-- Step 40: Bloodhoof Village
	-- {npc:277154} Kyle the Frenzied · {item:287505} Tender Strider Meat
	["{npc:277154} runs around the village: give him the {item:287505}"] = "{npc:277154} köyün çevresinde koşturur: ona {item:287505} ver",
	-- {npc:277182} Ahab Wheathoof
	["{npc:277182}, at the north end of the village"] = "{npc:277182}, köyün kuzey ucunda",

	-- Step 41: Dwarven Digging
	-- {area:222} Bloodhoof Village · {area:404} Bael'dun Digsite
	-- plural, as words: Prospector's Picks = {item:4702} Prospector's Pick
	["Head west from {area:222} to the {area:404}: the dwarves (level 7-9) carry the Prospector's Picks."] = "",
	-- {item:4703} Broken Tools
	["{item:4703}, at the digsite forge"] = "{item:4703}, kazı alanındaki demirhanede",

	-- Step 42: Sharing the Land
	-- {area:818} Palemane Rock · {npc:272203} Perith Stormhoof
	["South of the digsite, the Palemane gnolls (level 5-8) hold {area:818}. {npc:272203} is held in their camp: lead him out."] = "",
	-- {npc:2950} Palemane Skinner · {area:16677} Bristleback Retreat
	["{npc:2950} walks around {area:16677}: look inside the circle on the map"] = "{npc:2950}, {area:16677} çevresinde dolaşır: haritadaki çemberin içine bak",
	-- {npc:2951} Palemane Poacher
	["{npc:2951}, below ground"] = "{npc:2951}, yerin altında",

	-- Step 44: The Ravaged Caravan
	-- {zone:1456} Thunder Bluff
	["The wrecked caravan lies north-east of the village, east of the road to {zone:1456}."] = "Parçalanmış kervan köyün kuzeydoğusunda, {zone:1456}'a giden yolun doğusundadır.",

	-- Step 45: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["South to the {area:396}, south-east of the village."] = "Güneye, köyün güneydoğusundaki {area:396}'e git.",

	-- Step 46: Venture Co. Workers
	-- plural, as words: Venture Co. Workers = {npc:2978} Venture Co. Worker
	["Venture Co. Workers"] = "Venture Co. Worker'lar",
	-- {quest:764} The Venture Co. · {npc:3051} Supervisor Fizsprocket
	-- plural, as words: Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["The goblins work the hills north-east of the well, around the mine's mouth: the Workers and Supervisors outside are all {quest:764} needs. Prairie Wolf Alphas roam among the wolves on the plains on the way.\nCareful: stay out of the mine itself, where the goblins stand close together and {npc:3051} is level 12."] = "Goblinler kuyunun kuzeydoğusundaki tepelerde, maden ağzının çevresinde çalışır: {quest:764} için dışarıdaki Worker'lar ve Supervisor'lar yeterli. Yolda ovalardaki kurtların arasında Prairie Wolf Alpha'lar da dolaşır.\nDikkat: madenin içine girme; orada goblinler birbirine yakın durur ve {npc:3051} 12. seviyedir.",

	-- Step 47: Galak centaurs
	["Galak centaurs"] = "Galak centaur'ları",
	-- {npc:275767} Herak the Pillager
	["South-east to the Galak camp on the plains east of the well; Herak leads them.\nCareful: {npc:275767} is level 11: clear the centaurs around him first and fight him alone."] = "Güneydoğuya, kuyunun doğusundaki ovada bulunan Galak kampına git; onları Herak yönetir.\nDikkat: {npc:275767} 11. seviye: önce çevresindeki centaur'ları temizle ve onunla yalnız savaş.",

	-- Step 48: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["Back west to the {area:396}."] = "Batıya, {area:396}'e geri dön.",

	-- Step 49: Bloodhoof Village
	-- {npc:2993} Baine Bloodhoof · {npc:3057} Cairne Bloodhoof · {zone:1456} Thunder Bluff
	["{npc:2993}, for {npc:3057} in {zone:1456}"] = "{npc:2993}, {zone:1456}'taki {npc:3057} için",

	-- Step 50: Wildmane Water Well
	-- {zone:1456} Thunder Bluff · {area:398} Wildmane Water Well · {zone:1412} Mulgore
	["Cross north-west past {zone:1456} to the {area:398} in the far north of {zone:1412}."] = "Kuzeybatıya, {zone:1456}'u geçerek {zone:1412} bölgesinin en kuzeyindeki {area:398}'e git.",

	-- Step 51: Seer Wiserunner
	-- {npc:2984} Seer Wiserunner · {area:404} Bael'dun Digsite
	["{npc:2984} stands at the edge of the {area:404}, south of the well."] = "{npc:2984}, kuyunun güneyinde, {area:404}'ın kenarında durur.",

	-- Step 52: Dangers of the Windfury
	-- {area:819} Windfury Ridge
	["The Windfury harpies hold {area:819}, north and west of the well."] = "Windfury harpy'leri kuyunun kuzeyindeki ve batısındaki {area:819}'i tutar.",

	-- Step 53: Bloodhoof Village
	-- {npc:2948} Mull Thunderhorn · {zone:1456} Thunder Bluff
	["{npc:2948}, for Hamuul in {zone:1456}"] = "{npc:2948}, {zone:1456}'taki Hamuul için",

	-- Step 54: Yaw Sharpmane
	-- {npc:3065} Yaw Sharpmane · {area:222} Bloodhoof Village · {item:15908} Taming Rod · {npc:2956} Adult Plainstrider · {npc:2959} Prairie Stalker · {npc:2970} Swoop
	["{npc:3065} stands at the north end of {area:222}. Tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a {npc:2970} to the north-west."] = "{npc:3065}, {area:222}'in kuzey ucunda durur. {item:15908} ile evcilleştir: ovalarda bir {npc:2956}, köyün kuzeyinde bir {npc:2959}, kuzeybatıda bir {npc:2970}.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "{item:15908} ile evcilleştir",

	-- Step 55: Red Rocks
	-- {area:225} Red Rocks · {zone:1456} Thunder Bluff · {npc:3233} Lorekeeper Raintotem · {npc:2994} Ancestral Spirit
	-- plural, as words: Bristleback Interlopers = {npc:3232} Bristleback Interloper
	["Head north to {area:225}, east of {zone:1456}. {npc:3233} stands at the foot of the rocks; the Bristleback Interlopers dig at the burial ground and the {npc:2994} waits on top."] = "Kuzeye, {zone:1456}'un doğusundaki {area:225}'a git. {npc:3233} kayaların eteğinde durur; Bristleback Interloper'lar mezarlık alanını kazar, {npc:2994} de tepede bekler.",
	-- {item:5203} Flatland Prowler Claw · {area:225} Red Rocks
	-- plural, as words: Flatland Prowlers = {npc:3566} Flatland Prowler
	["{item:5203}: Flatland Prowlers roam the plains around {area:225}"] = "{item:5203}: Flatland Prowler'lar {area:225} çevresindeki ovalarda dolaşır",

	-- Step 56: Thunder Bluff
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}'s tent"] = "{npc:3057}'un çadırı",

	-- Step 57: Thunder Bluff
	-- {npc:2995} Tal · {npc:3057} Cairne Bloodhoof
	["Ride a lift up to the mesas. {npc:2995} keeps the wind riders on the central rise; {npc:3057} stands in the great tent there."] = "Bir asansörle platolara çık. {npc:2995} orta tepede rüzgâr binicilerine bakar; {npc:3057} oradaki büyük çadırda durur.",
	-- {npc:3057} Cairne Bloodhoof · {npc:3058} Arra'chea · {zone:1456} Thunder Bluff
	["{npc:3057}: {npc:3058} roams the plains east of {zone:1456}"] = "",

	-- Step 58: Traditions of the Bluff
	-- {npc:269068} Eylah Sunhorn · {npc:3014} Nida Winterhoof · {npc:3012} Nata Dawnstrider · {npc:3005} Mahu · {npc:3027} Naal Mistrunner
	["{npc:269068} wants tauren incense, made from four parts that {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier sell."] = "{npc:269068} tauren tütsüsü istiyor; tütsü, şifalı ot satıcısı {npc:3014}, Enchanting malzemecisi {npc:3012}, Leatherworking malzemecisi {npc:3005} ve Cooking malzemecisi {npc:3027}'ın sattığı dört parçadan yapılır.",
	-- {npc:2987} Eyahn Eagletalon · {npc:269068} Eylah Sunhorn
	["{npc:2987}, beside {npc:269068}"] = "{npc:2987}, {npc:269068}'ın yanında",
	-- {item:278079} Bundle of Herbs · {npc:3014} Nida Winterhoof
	["{item:278079}, from {npc:3014}"] = "{item:278079}, {npc:3014}'tan",
	-- {item:278080} Bundle of Dried Cedar Twigs · {npc:3012} Nata Dawnstrider
	["{item:278080}, from {npc:3012}"] = "{item:278080}, {npc:3012}'dan",
	-- {item:278081} Sinew Thread · {npc:3005} Mahu
	["{item:278081}, from {npc:3005}"] = "{item:278081}, {npc:3005}'dan",
	-- {item:278083} Ceremonial Flint and Tinder · {npc:3027} Naal Mistrunner
	["{item:278083}, from {npc:3027}"] = "{item:278083}, {npc:3027}'dan",
	-- {npc:6746} Innkeeper Pala · {quest:5922} Moonglade
	["{npc:6746}, at the south end of the central rise: the hearth from {quest:5922} brings you back here"] = "{npc:6746}, orta tepenin güney ucunda: {quest:5922} görevindeki Hearthstone seni buraya geri getirir",
	-- {npc:6746} Innkeeper Pala · {quest:5926} Heeding the Call · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:6746}: {quest:5926}, for {npc:3033} on {area:1639}"] = "{npc:6746}: {quest:5926}, {area:1639}'daki {npc:3033} için",

	-- Step 65: Hunter Rise
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Use the {item:278078} at the ceremonial mat and burner on the south-facing cliff of {area:1641}."] = "{area:1641}'ın güneye bakan yamacındaki tören hasırı ve buhurdanın yanında {item:278078}'i kullan.",
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Spread the {item:278078} off {area:1641}"] = "{item:278078}'i {area:1641}'ın kenarından yay",
	-- {npc:3441} Melor Stonehoof · {quest:860} Sergra Darkthorn
	["{npc:3441}: for {quest:860} at the Crossroads"] = "{npc:3441}: Crossroads'taki {quest:860} için",
	-- {npc:3039} Holt Thunderhorn · {npc:3041} Torm Ragetotem
	["{npc:3039}, beside {npc:3041}"] = "{npc:3039}, {npc:3041}'ın yanında",

	-- Step 67: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Buradayken {spell:199} becerisini {npc:11869} adlı eğitmenden öğren (10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 68: Ansekhwa
	-- {npc:11869} Ansekhwa
	["While you're here: learn Staves from {npc:11869} (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Hazır buradayken: {npc:11869}'dan Staves öğren (10 gümüş); bir Hunter'ın yakın dövüş silahında asıl önemli olan statlarıdır ve en çok stat iki elli silahlardadır.",

	-- Step 69: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 70: Rogue trainer
	["Rogue trainer"] = "Rogue eğitmeni",
	-- {npc:3155} Rwag · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3155} in {zone:1411}; {zone:1412} has no rogue trainer"] = "{zone:1411}'daki {npc:3155}; {zone:1412}'da Rogue eğitmeni yok",

	-- Step 71: Warlock trainer
	["Warlock trainer"] = "Warlock eğitmeni",
	-- {npc:3156} Nartok · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3156} in {zone:1411}; {zone:1412} has no warlock trainer"] = "{zone:1411}'daki {npc:3156}; {zone:1412}'da Warlock eğitmeni yok",

	-- Step 73: Arra'chea
	-- {npc:3058} Arra'chea · {zone:1456} Thunder Bluff · {area:225} Red Rocks
	["{npc:3058} (level 11), a black kodo, roams the plains east of {zone:1456} between {area:225} and the cliffs: kill him for his horn before heading back up the lift."] = "",

	-- Step 74: Clarice Foster
	-- {npc:5543} Clarice Foster · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:5543} stands in the {area:2197}, the cave under {area:1640}: go down inside, the arrow cannot tell the floors apart."] = "{npc:5543}, {area:1640}'ın altındaki mağara olan {area:2197}'da durur: içeriden aşağı in, ok katları ayırt edemez.",
	-- {npc:5906} Xanis Flameweaver · {npc:5543} Clarice Foster · {area:1640} Spirit Rise
	["{npc:5906}, a few steps from {npc:5543} on {area:1640}"] = "{npc:5906}, {area:1640}'da {npc:5543}'dan birkaç adım ötede",

	-- Step 75: Eyahn Eagletalon
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}, in the great tent nearby"] = "",

	-- Step 76: Elder Rise
	-- {npc:5769} Arch Druid Hamuul Runetotem · {npc:3448} Tonga Runetotem
	["{npc:5769}: for {npc:3448} at the Crossroads"] = "{npc:5769}: Crossroads'taki {npc:3448} için",

	-- Step 77: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:3033} trains druids in the Cenarion Circle's tent on {area:1639}."] = "{npc:3033}, {area:1639}'daki Cenarion Circle çadırında Druid'lere eğitim verir.",

	-- Step 78: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {quest:5930} Great Bear Spirit
	["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the north-western woods. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960} kullan. {npc:11802}, {area:2361}'de; {quest:5930} kuzeybatıdaki ormanda. {npc:11802} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 79: Back to Thunder Bluff
	-- {area:1639} Elder Rise
	["Cross to {area:1639}."] = "{area:1639}'a geç.",

	-- Step 80: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "{object:177525}",
	-- {zone:1412} Mulgore · {item:15710} Cenarion Lunardust
	["The stone stands in the pass out of {zone:1412}, on your way east. Use the {item:15710} there and defeat Lunaclaw."] = "Taş, doğuya giderken {zone:1412}'dan çıkan geçitte durur. Orada {item:15710}'u kullan ve Lunaclaw'ı yen.",

	-- Step 81: Into Mulgore
	-- {zone:1412} Mulgore
	["Into {zone:1412}"] = "{zone:1412} bölgesine",
	-- {area:1639} Elder Rise · {zone:1456} Thunder Bluff · {zone:1412} Mulgore · {zone:1413} Barrens
	["From {area:1639}, take {zone:1456}'s north lift down: at its foot the way runs east along the ledge, then south-east across {zone:1412} to the {zone:1413}."] = "{area:1639}'dan {zone:1456}'un kuzey asansörüyle aşağı in: dibinde yol çıkıntı boyunca doğuya, ardından {zone:1412} boyunca güneydoğuya, {zone:1413} bölgesine uzanır.",

	-- Step 83: Into Barrens
	-- {zone:1413} Barrens
	["Into {zone:1413}"] = "{zone:1413}'a gir",

	-- Step 84: Kirge Sternhorn
	-- {npc:3418} Kirge Sternhorn · {area:378} Camp Taurajo · {zone:1412} Mulgore · {area:458} Gold Road
	["{npc:3418} stands at {area:378}, where the road from {zone:1412} meets the {area:458} north to the Crossroads."] = "{npc:3418}, {zone:1412}'dan gelen yolun kuzeyde Crossroads'a giden {area:458}'a kavuştuğu {area:378}'da durur.",
	-- {npc:3418} Kirge Sternhorn · {npc:3429} Thork
	["{npc:3418}: for {npc:3429} at the Crossroads"] = "{npc:3418}: Crossroads'taki {npc:3429} için",
	-- {npc:10378} Omusa Thunderhorn · {npc:3418} Kirge Sternhorn
	["{npc:10378}, beside {npc:3418}"] = "{npc:10378}, {npc:3418}'un yanında",

	-- Step 86: The Crossroads
	-- {zone:1412} Mulgore · {npc:3448} Tonga Runetotem · {quest:860} Sergra Darkthorn · {npc:3615} Devrak · {area:380} The Crossroads · {zone:1421} Silverpine Forest · {zone:1413} Barrens
	["Leave {zone:1412} by the south-eastern pass and follow the road to the Crossroads. {npc:3448} stands at the south gate, {quest:860} by the inn, {npc:3615} on the tower platform. {area:380}' own quests come after {zone:1421}, in the {zone:1413} guide."] = "{zone:1412}'dan güneydoğu geçidinden çık ve yolu Crossroads'a kadar izle. {npc:3448} güney kapıda, {quest:860} hanın yanında, {npc:3615} kule platformunda durur. {area:380}'ın kendi görevleri {zone:1421} bölgesinden sonra, {zone:1413} rehberinde gelir.",
	-- {npc:3429} Thork
	["{npc:3429}, by the wind rider tower"] = "{npc:3429}, rüzgâr binicisi kulesinin yanında",
	-- {npc:3615} Devrak
	["{npc:3615}, the wind rider master"] = "Rüzgâr binicisi ustası {npc:3615}",

	-- Step 87: Jahan Hawkwing
	-- {npc:3483} Jahan Hawkwing · {npc:3615} Devrak · {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem
	["{npc:3483} sells armor on the north side of the Crossroads. His bundle goes to {npc:3615}, who sends it with you on the flight to {zone:1456} you take for {npc:3033} anyway."] = "{npc:3483}, Crossroads'ın kuzey yakasında zırh satar. Onun paketi {npc:3615}'a gider; o da paketi, zaten {npc:3033} için yapacağın {zone:1456} uçuşunda seninle gönderir.",

	-- Step 88: Class turn-in in Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Class turn-in in {area:1638}"] = "{area:1638}'ta sınıf görevi teslimi",
	-- {npc:8359} Ahanu
	["{npc:8359}, by the wind riders on the central rise"] = "{npc:8359}, orta tepede rüzgâr binicilerinin yanında",

	-- Step 93: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {area:379} Far Watch Post
	["{npc:5907} stands alone on the ridge above the Razormane camp, north-east of the Crossroads on the road to {area:379}."] = "{npc:5907}, Crossroads'ın kuzeydoğusunda, {area:379}'a giden yol üzerinde, Razormane kampının yukarısındaki sırtta tek başına durur.",

	-- Step 94: Uzzek
	-- {area:379} Far Watch Post · {area:814} Southfury River · {zone:1454} Orgrimmar · {npc:5810} Uzzek · {npc:3337} Kargal Battlescar
	["{area:379} sits above the {area:814} bridge on the road to {zone:1454}: {npc:5810} stands beside {npc:3337}."] = "{area:379}, {zone:1454}'a giden yolda {area:814} köprüsünün yukarısındadır: {npc:5810}, {npc:3337}'ın yanında durur.",

	-- Step 95: Telf Joolam
	-- {area:379} Far Watch Post · {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Over the bridge below {area:379} and south along the {zone:1411} bank of the river to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "{area:379}'un aşağısındaki köprüden geç ve nehrin {zone:1411} kıyısı boyunca güneye, dar bir patikanın dağa tırmandığı yere git: tepedeki tapınağı {npc:5900} bekler. Yukarı çıkarken kenarlara dikkat et ve aynı patikadan geri in.",

	-- Step 96: Thunder lizards on the way north
	["Thunder lizards on the way north"] = "Kuzeye giderken thunder lizard'lar",
	-- {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {item:6486} Singed Scale · {npc:5810} Uzzek · {area:379} Far Watch Post
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["Thunder Lizards and Lightning Hides graze on {area:369}, beside the road north to {zone:1454}; any of them can drop a {item:6486}. {npc:5810} takes them when the next guide passes {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Thunder Lizard'lar ve Lightning Hide'lar, {zone:1454}'a giden kuzey yolunun kenarında, {area:369}'de otlar; herhangi biri {item:6486} düşürebilir. Onları, bir sonraki rehber {area:379}'tan geçerken {npc:5810} alır.\nDikkat: 12. seviye elit Halikor, {area:369}'de kertenkelelerin arasında dolaşır: çekmeden önce nerede olduğuna bak.",

	-- Step 97: Rezlak
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {area:370} Drygulch Ravine
	["{npc:3293} camps beside the road north to {zone:1454}, below {area:370}. The stolen sacks lie along the road just east of him."] = "{npc:3293}, {area:370}'in altında, {zone:1454}'a giden kuzey yolunun kenarında kamp kurmuş. Çalınan çuvallar onun hemen doğusunda, yol boyunca durur.",

	-- Step 98: Drygulch Ravine
	-- {area:370} Drygulch Ravine · {npc:3293} Rezlak · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {area:371} Dustwind Cave · {item:6652} Reagent Pouch · {item:5026} Fire Tar
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["Savages and Storm Witches nest in {area:370}, east of {npc:3293}. A Storm Witch drops the {item:277661}, which starts {quest:97281}.\nShamans: the Burning Blade Cultists by {area:371}, at the ravine's south end, drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "Savage'lar ve Storm Witch'ler {npc:3293}'ın doğusundaki {area:370}'de yuvalanır. Bir Storm Witch {item:277661} düşürür; bu eşya {quest:97281} görevini başlatır.\nShaman'lar: vadinin güney ucunda, {area:371} yakınındaki Burning Blade Cultist'ler {item:6652} düşürür. {item:5026}, bir sonraki rehberin Razormane kampına ilk uğrayışında Razormane'lerden çıkar.",

	-- Step 99: Rezlak
	-- {npc:3293} Rezlak
	["Back to {npc:3293} by the road."] = "Yol kenarındaki {npc:3293}'ın yanına geri dön.",

	-- Step 100: To Orgrimmar
	-- {zone:1454} Orgrimmar
	["To {zone:1454}"] = "{zone:1454}'a",
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest
	["From {npc:3293}'s camp, go on to {zone:1454}'s main gate, a few hundred yards away. The next guide starts in {zone:1454} and takes the zeppelin to {zone:1420} and {zone:1421}."] = "{npc:3293}'ın kampından birkaç yüz yard ötedeki {zone:1454} ana kapısına devam et. Bir sonraki rehber {zone:1454}'da başlar ve zeplinle {zone:1420} ve {zone:1421} bölgelerine gider.",
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{zone:1454}, {object:172982}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Palemane gnolls hold {area:818}, south of the digsite and west of Bloodhoof. {npc:272203} is held in their camp: lead him out."] = "Palemane gnoll'ları, kazı alanının güneyinde ve Bloodhoof'un batısında, {area:818}'u tutar. {npc:272203} onların kampında tutsak: onu dışarı çıkar.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks."] = "{area:404}'taki cüceler Prospector's Pick taşır.",
}
