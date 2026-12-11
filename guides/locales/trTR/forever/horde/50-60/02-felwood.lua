-- Turkish (trTR): the guide forever/horde/50-60/02-felwood (forever/horde/50-60/02-felwood.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1422} Western Plaguelands · {area:152} Bulwark · {zone:1447} Azshara · {zone:1448} Felwood
	["{zone:1422} and the {area:152} first, then {zone:1447} and {zone:1448}."] = "Önce {zone:1422} ve {area:152}, sonra {zone:1447} ve {zone:1448}.",

	-- Step 1: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["Ride east past {area:200} to the {area:202}: {npc:10739} camps inside the farmhouse."] = "",
	["Inside"] = "İçeride",

	-- Step 2: Diseased Wolves
	["Diseased Wolves"] = "Diseased Wolves",
	-- {area:200} Dalson's Tears · {area:202} Writhing Haunt
	["The wolves roam the fields between Andorhal, {area:200} and the {area:202}. Finish them on the ride back east. Careful: the biggest are 54: pull them one at a time."] = "Kurtlar Andorhal, {area:200} ve {area:202} arasındaki tarlalarda dolaşır. Doğuya dönerken bitir. Dikkat: en büyükleri 54: onları birer birer çek.",

	-- Step 3: Mulgris Deepriver
	["His next hunt, the Diseased Grizzlies (55-56), waits for the Plaguelands guide's sweep at about 55."] = "Sonraki avı olan Diseased Grizzly'ler (55-56), Plaguelands rehberinde yaklaşık 55. seviyede yapılacak tura kalıyor.",

	-- Step 5: High Executor Derrington
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Rotanın buraya önceki ziyaretinde bunu kaçırdın: şimdi ilk sırada. Kısa sürer ve sonraki görevleri açar.",
	-- {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries
	["{item:12814}, from the {object:176092} next to Derrington"] = "{item:12814}, Derrington'ın yanındaki {object:176092}'den",

	-- Step 6: Box of Incendiaries
	-- {quest:5096} Scarlet Diversions · {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries · {npc:10837} High Executor Derrington
	["{quest:5096} needs a {item:12814} to torch the command tent: take one from the {object:176092} next to {npc:10837}."] = "{quest:5096} komuta çadırını ateşe vermek için bir {item:12814} ister: {npc:10837}'ın yanındaki {object:176092}'den bir tane al.",
	-- {item:12814} Flame in a Bottle · {object:176092} Box of Incendiaries
	["{item:12814}, from the {object:176092}"] = "{item:12814}, {object:176092}'den",

	-- Step 7: Scarlet forward camp
	["Scarlet forward camp"] = "Scarlet ileri kampı",
	["The Scarlets around the tents reach level 54, and the Invokers are casters."] = "Çadırların çevresindeki Scarlet'ler 54. seviyeye kadar çıkar; Invoker'lar büyü yapan yaratıklardır (caster).",

	-- Step 8: Bulwark
	-- {area:152} Bulwark
	["Ride south-west past Felstone Farm and follow the road west back to the {area:152}."] = "Güneybatıya, Felstone Farm'ı geçerek git ve yolu batıya, {area:152}'a kadar takip et.",
	["Derrington's watchtowers and Vandis' cauldron are done on a later visit: keep them."] = "Derrington'ın gözcü kuleleri ve Vandis'in kazanı daha sonraki bir ziyarette yapılır: elinde tut.",

	-- Step 10: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:246152} Shari Stilwell · {zone:1420} Tirisfal Glades · {zone:1454} Orgrimmar
	["{npc:246152} in {zone:1420}; {zone:1454} has no paladin trainer"] = "{zone:1420} bölgesinde {npc:246152}; {zone:1454}'da Paladin eğitmeni yok",

	-- Step 11: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "{zone:1454} zeplini",

	-- Step 12: Orgrimmar
	-- {zone:1454} Orgrimmar
	["The middle of {zone:1454}"] = "{zone:1454}'ın ortası",

	-- Step 13: Jes'rimon
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659} takes the ravasaur claws from Un'Goro; he is in {object:172959}, upstairs in one of its tallest buildings."] = "Un'Goro'dan getirdiğin ravasaur pençelerini {npc:8659} teslim alır; {object:172959} içinde, en yüksek binalarından birinin üst katında duruyor.",
	-- {npc:8659} Jes'rimon · {object:172959} The Drag
	["{npc:8659}, upstairs in {object:172959}"] = "{npc:8659}, {object:172959} içinde, üst katta",

	-- Step 14: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "{area:431}'a uç",
	-- {area:431} Splintertree Post · {zone:1447} Azshara · {npc:11548} Loh'atu · {area:1237} Valormok
	["Fly to {area:431} and ride east into {zone:1447} for {npc:11548}'s shrine, then north to {area:1237} for the full {zone:1447} sweep in one visit."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 15: Ride into Azshara
	-- {zone:1447} Azshara
	["Ride into {zone:1447}"] = "{zone:1447} bölgesine git",
	-- {npc:11548} Loh'atu · {area:1235} Shadowsong Shrine · {area:3137} Talrendis Point
	-- plural, as words: Azshara Sentinels = {npc:11276} Azshara Sentinel
	["Ride east along the road out of Splintertree. {npc:11548} waits at the {area:1235} just off the road, a few steps west of the Alliance's {area:3137}: come in from the west and keep clear of the Azshara Sentinels and Jarrodenus (elite)."] = "Splintertree'den çıkıp yol boyunca doğuya git. {npc:11548}, yolun hemen kenarındaki {area:1235}'da, Alliance'ın {area:3137}'inin birkaç adım batısında bekliyor: batıdan yaklaş ve Azshara Sentinel'lerinden ve Jarrodenus'tan (elit) uzak dur.",

	-- Step 16: Haldarr Encampment: kill these as you meet them
	-- {area:1236} Haldarr Encampment
	["{area:1236}: kill these as you meet them"] = "{area:1236}: karşına çıktıkça bunları öldür",
	["The Highborne ghosts haunt the ruins just north of the shrine; the Haldarr satyrs camp a little further north."] = "Highborne hayaletleri tapınağın hemen kuzeyindeki harabelerde dolaşır; Haldarr satyr'ları biraz daha kuzeyde kamp kurmuş.",
	-- {npc:6117} Highborne Lichling · {area:1235} Shadowsong Shrine
	["{npc:6117} walks around {area:1235}: look inside the circle on the map"] = "{npc:6117} {area:1235} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 17: Loh'atu
	-- {npc:11548} Loh'atu · {area:3137} Talrendis Point
	["Back to {npc:11548} at the shrine; stay west of the {area:3137} guards."] = "Tapınaktaki {npc:11548}'ya dön; {area:3137} muhafızlarının batısında kal.",

	-- Step 18: Valormok
	-- {area:1237} Valormok
	["Follow the road north to {area:1237}, the Horde camp."] = "Yolu kuzeye, Horde kampı {area:1237}'a kadar takip et.",
	-- {npc:3621} Kurll · {quest:91488} Home on the Range · {area:1237} Valormok
	["{npc:3621}: {quest:91488}, Mosshoof hides on the flats outside {area:1237}"] = "",
	-- {npc:247473} Izvi Gildfizz · {quest:91569} Blue Gold
	["{npc:247473}: {quest:91569}, a wand from the blood elves' arcanists"] = "{npc:247473}: {quest:91569}, Blood Elf Arcanist'lerden bir değnek",

	-- Step 19: Mosshoof hides
	["Mosshoof hides"] = "",
	-- {area:1237} Valormok · {area:1221} Ruins of Eldarath
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner
	["Mosshoof Runners, Stags and Coursers roam the plains south and east of {area:1237} on the way to the {area:1221}."] = "",

	-- Step 20: Ruins of Eldarath: kill these as you meet them
	-- {area:1221} Ruins of Eldarath
	["{area:1221}: kill these as you meet them"] = "{area:1221}: karşına çıktıkça bunları öldür",
	["Ride east to the ruins on the coast. The four tablets lie among the ruins, guarded by Spitelash naga (52-55): pull them one at a time."] = "Doğuya, kıyıdaki harabelere git. Dört tablet harabelerin arasında, Spitelash naga'larının (52-55) koruması altında duruyor: onları birer birer çek.",

	-- Step 21: Ruins of Eldarath
	-- {item:10695} Box of Empty Vials · {area:1231} Southridge Beach · {npc:8390} Chemist Cuely · {zone:1458} Undercity
	["Open Cuely's {item:10695} in your bags for the four labelled vials. The tide pools cannot be clicked: stand in each pool and use its own vial from your bags, from {area:1231} north up the coast; Spitelash naga patrol between them. No vials? Abandon the quest and take it again from {npc:8390} in the {zone:1458}."] = "Dört etiketli şişe için Cuely'nin verdiği {item:10695} eşyasını çantanda aç. Gelgit havuzlarına tıklanamaz: {area:1231}'ten kıyı boyunca kuzeye doğru her havuzun içinde dur ve çantandan o havuza ait şişeyi kullan; aralarında Spitelash naga'ları devriye gezer. Şişen yok mu? Görevi iptal et ve {zone:1458}'deki {npc:8390}'den yeniden al.",
	-- {item:10691} Filled Vial Labeled #1 · {area:1231} Southridge Beach
	["{item:10691}: the tide pool on {area:1231}"] = "{item:10691}: {area:1231}'teki gelgit havuzu",
	["#2, north along the shore"] = "#2, kıyı boyunca kuzeyde",

	-- Step 22: Makrinni Burrowers
	-- plural, as words: Makrinni Burrowers = {npc:247470} Makrinni Burrower
	["Makrinni Burrowers"] = "Makrinni Burrowers",
	-- plural, as words: Makrinni Burrowers = {npc:247470} Makrinni Burrower
	["The Makrinni Burrowers (50-51) and the buried caches on these sands also give fragments."] = "Bu kumlardaki Makrinni Burrower'lar (50-51) ve gömülü zulalar da parça verir.",

	-- Step 23: Ekkal
	-- {zone:1447} Azshara · {npc:235903} Ekkal
	["On north-east across the middle of {zone:1447}: {npc:235903} camps by the road."] = "{zone:1447} bölgesinin ortasından kuzeydoğuya devam et: {npc:235903} yolun kenarında kamp kurmuş.",
	-- {npc:235903} Ekkal · {quest:86746} The Legashi Threat
	["{npc:235903}: {quest:86746}, the satyrs north of the blood elves' camp"] = "{npc:235903}: {quest:86746}, Blood Elf kampının kuzeyindeki satyr'lar",

	-- Step 24: Kim'jael
	-- {area:1227} Bay of Storms
	["Ride north-east to the goblin's camp on the cliffs above the {area:1227}, just north of the blood elves."] = "Kuzeydoğuya, Blood Elf'lerin hemen kuzeyinde, {area:1227}'un üstündeki uçurumlarda bulunan goblin kampına git.",

	-- Step 25: Thalassian Base Camp
	-- {area:1227} Bay of Storms · {npc:8420} Kim'jael · {npc:247473} Izvi Gildfizz · {npc:250023} Blackmaw Thrall
	-- plural, as words: Blood Elf Arcanists = {npc:246920} Blood Elf Arcanist
	["The blood elves camp on the cliffs in the north-east, by the {area:1227}. {npc:8420}'s four pieces of equipment lie in the crates around the camp; the Blood Elf Arcanists carry {npc:247473}'s wand.\nCareful: a {npc:250023}, a level 55-57 elite, stands at the west edge of the camp: work the blood elves from its east side."] = "Blood Elf'ler kuzeydoğudaki uçurumlarda, {area:1227} yanında kamp kurmuş. {npc:8420}'in dört ekipman parçası kampın çevresindeki sandıklarda duruyor; {npc:247473}'in değneğini Blood Elf Arcanist'ler taşır.\nDikkat: kampın batı kenarında 55-57. seviye bir elit olan {npc:250023} duruyor: Blood Elf'leri kampın doğu tarafından kes.",
	-- {item:246680} Mana-Siphoning Wand
	-- plural, as words: Blood Elf Arcanists = {npc:246920} Blood Elf Arcanist
	["{item:246680}, from the Blood Elf Arcanists"] = "{item:246680}, Blood Elf Arcanist'lerden",

	-- Step 26: Magus Rimtori's camp
	-- {npc:8578} Magus Rimtori
	["{npc:8578}'s camp"] = "{npc:8578}'nin kampı",
	-- {object:151286} Kaldorei Tome of Summoning
	["Rimtori's camp is at the east end of the base camp. On Forever the Sin'dorei Tome beside the {object:151286} then asks for the seals of the camp's three officers."] = "Rimtori'nin kampı ana kampın doğu ucunda. Forever'da {object:151286}'in yanındaki Sin'dorei Tome bunun ardından kampın üç subayının mühürlerini ister.",

	-- Step 27: Seals of the Sin'dorei
	-- {npc:247006} Lieutenant Suncrest · {npc:247013} Ranger Lydrea · {npc:246991} Magister Hawkhelm · {npc:250023} Blackmaw Thrall
	["Each of the camp's three officers (53) carries a seal: {npc:247006} in the middle of the camp, {npc:247013} at its eastern end, and {npc:246991}, who walks its western half: take him on the east side of his walk, where the arrow points.\nCareful: the {npc:250023}, a level 55-57 elite, stands at the camp's western edge, close to the far end of Hawkhelm's walk: wait for Hawkhelm to come back east."] = "Kampın üç subayının (53) her biri bir mühür taşır: kampın ortasında {npc:247006}, doğu ucunda {npc:247013} ve batı yarısında dolaşan {npc:246991}: onu, okun gösterdiği yerde, yürüyüş yolunun doğu tarafında kes.\nDikkat: 55-57. seviye bir elit olan {npc:250023}, kampın batı kenarında, Hawkhelm'in yürüyüş yolunun uzak ucuna yakın duruyor: Hawkhelm'in doğuya dönmesini bekle.",
	-- {item:246725} Seal of the Warden · {npc:247006} Lieutenant Suncrest
	["{item:246725}, from {npc:247006}"] = "{item:246725}, {npc:247006}'ten",
	-- {item:246721} Seal of the Warrior · {npc:246991} Magister Hawkhelm
	["{item:246721}, from {npc:246991}"] = "{item:246721}, {npc:246991}'den",
	-- {item:246722} Seal of the Ranger · {npc:247013} Ranger Lydrea
	["{item:246722}, from {npc:247013}"] = "{item:246722}, {npc:247013}'dan",

	-- Step 28: Magus Rimtori
	-- {quest:91500} An Explosive Gambit · {quest:91497} Seals of the Sin'dorei
	["{quest:91500} gives the {quest:91497}. Rimtori does not come from the Tome: the {quest:91497}, used beside one of the camp's tall crystals, blow it up and draw her. Which crystal is linked to her is random: each of the other two summons a hostile infernal instead. She is level 55."] = "{quest:91500} görevi sana {quest:91497} verir. Rimtori Tome'dan gelmez: kampın uzun kristallerinden birinin yanında kullanılan {quest:91497} kristali patlatır ve onu oraya çeker. Hangi kristalin ona bağlı olduğu rastgeledir: diğer ikisi onun yerine düşman bir infernal çağırır. Rimtori 55. seviyedir.",
	-- {quest:91497} Seals of the Sin'dorei · {npc:8578} Magus Rimtori
	["Use the {quest:91497} from your bags beside a crystal: {npc:8578} (55) comes to the explosion and drops her head"] = "{quest:91497} eşyasını çantandan bir kristalin yanında kullan: patlamaya {npc:8578} (55) gelir ve kafasını düşürür",
	-- {quest:91538} Sin'dorei Tome of Summoning · {npc:8587} Jediga · {area:1237} Valormok
	["{quest:91538}: for {npc:8587} in {area:1237}"] = "{quest:91538}: {area:1237}'taki {npc:8587} için",

	-- Step 29: The Legashi satyrs
	["The Legashi satyrs"] = "Legashi satyr'ları",
	-- {npc:235903} Ekkal · {npc:235892} Prince Halanox
	["The Legashi satyrs (51-52) hold the hills north of the blood elves' camp: {npc:235903} wants five of each kind.\nCareful: {npc:235892} (55, elite) stands among the satyrs at the north-east end of their hills, around 67,19: take the satyrs nearer the camp and leave him be."] = "Legashi satyr'ları (51-52) Blood Elf kampının kuzeyindeki tepeleri tutuyor: {npc:235903} her türden beş tane istiyor.\nDikkat: {npc:235892} (55, elit) tepelerin kuzeydoğu ucunda, 67,19 civarında satyr'ların arasında duruyor: kampa daha yakın olan satyr'ları kes ve ona dokunma.",

	-- Step 30: Kim'jael
	-- {npc:8420} Kim'jael
	["Back north-west to {npc:8420}."] = "Kuzeybatıya, {npc:8420}'e dön.",

	-- Step 31: Ruins of Eldarath: Some Rune
	-- {area:1221} Ruins of Eldarath · {npc:8420} Kim'jael
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren
	["Ride south to the northern edge of the {area:1221}. The Spitelash Sirens and Myrmidons (50-52) there carry {npc:8420}'s rune; it doesn't drop often, so work your way along the edge until it does."] = "Güneye, {area:1221} harabelerinin kuzey kenarına git. Oradaki Spitelash Siren'ler ve Myrmidon'lar (50-52) {npc:8420}'in rününü taşır; sık düşmez, bu yüzden düşene kadar kenar boyunca ilerleyerek kes.",

	-- Step 32: Kim'jael
	-- {npc:8420} Kim'jael
	["Back north to {npc:8420} with the rune, then south-west along the road."] = "Rünle birlikte kuzeye, {npc:8420}'e dön, sonra yol boyunca güneybatıya git.",

	-- Step 33: Ekkal
	-- {npc:235903} Ekkal
	["South-west along the road: {npc:235903} takes the satyrs."] = "Yol boyunca güneybatıya: satyr görevini {npc:235903} teslim alır.",

	-- Step 34: Ag'tor Bloodfist
	-- {area:1237} Valormok
	["Ride back west to {area:1237}."] = "Batıya, {area:1237}'a geri dön.",
	-- {npc:3621} Kurll · {quest:91608} Gettin' Buzzed · {area:1237} Valormok
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["{npc:3621}: {quest:91608}, Honey Wasps just west of {area:1237}"] = "",
	-- {npc:8576} Ag'tor Bloodfist · {quest:91531} Revenge Exacted · {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:8576}: {quest:91531}, for {npc:4485} in {zone:1454}"] = "{npc:8576}: {quest:91531}, {zone:1454}'daki {npc:4485} için",
	-- {npc:8587} Jediga · {npc:3326} Zevrost · {zone:1454} Orgrimmar
	["{npc:8587}: the tome goes to {npc:3326} in {zone:1454}"] = "{npc:8587}: kitap {zone:1454}'daki {npc:3326}'a gider",
	-- {npc:8659} Jes'rimon · {npc:4485} Belgrom Rockmaul · {npc:3326} Zevrost · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {npc:6522} Andron Gant · {zone:1458} Undercity
	["Keep the deliveries: {npc:8659}, {npc:4485} and {npc:3326} are in {zone:1454} next, Magatha in {zone:1456} and {npc:6522} in the {zone:1458} on the next guides."] = "Teslimatları elinde tut: sıradaki {zone:1454} durağında {npc:8659}, {npc:4485} ve {npc:3326}; sonraki rehberlerde de {zone:1456}'ta Magatha ve {zone:1458}'de {npc:6522} var.",

	-- Step 35: Gettin' Buzzed
	-- {area:1237} Valormok
	["Ride just west of {area:1237} for the Azshara Honey Wasps and their nests in the trees."] = "",

	-- Step 36: Kurll
	-- {npc:3621} Kurll · {area:1237} Valormok
	["{npc:3621}, back in {area:1237}"] = "",

	-- Step 37: Sanath Lim-yo
	-- {area:1237} Valormok · {npc:8379} Archmage Xylem
	["Ride east from {area:1237} to Sanath's camp at the foot of the cliff and get off your mount: he teleports you up to {npc:8379}'s tower."] = "{area:1237}'tan doğuya, uçurumun eteğindeki Sanath'ın kampına git ve bineğinden in: seni {npc:8379}'ın kulesine ışınlar.",

	-- Step 38: Archmage Xylem
	["The apprentice at the top of the tower sends you back down."] = "Kulenin tepesindeki çırak seni tekrar aşağı gönderir.",
	["Upstairs"] = "Üst kat",

	-- Step 40: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",
	-- {area:1237} Valormok
	["{area:1237} flight master"] = "{area:1237} uçuş ustası",

	-- Step 41: Belgrom Rockmaul
	-- {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor · {npc:3326} Zevrost · {object:172960} Cleft of Shadow · {npc:8659} Jes'rimon · {object:172959} The Drag · {npc:6929} Innkeeper Gryshka · {object:172982} Valley of Strength · {zone:1456} Thunder Bluff
	["{npc:4485} is in the {object:172958}, {npc:3326} in the {object:172960}, and {npc:8659} in {object:172959}, upstairs in one of its tallest buildings. Bind your hearthstone at {npc:6929} in the {object:172982} so 50-60/04 can hearth straight back here from {zone:1456}."] = "",
	-- {npc:3326} Zevrost · {object:172960} Cleft of Shadow
	["{npc:3326}, the {object:172960}"] = "{npc:3326}, {object:172960}",
	-- {npc:8659} Jes'rimon · {npc:8587} Jediga · {area:1237} Valormok · {area:431} Splintertree Post
	["{npc:8659}'s payment goes back to {npc:8587} in {area:1237}: leave it to fly straight to {area:431}."] = "",

	-- Step 42: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 43: Druid trainer
	["Druid trainer"] = "Druid eğitmeni",
	-- {npc:3034} Sheal Runetotem · {zone:1412} Mulgore · {zone:1454} Orgrimmar
	["{npc:3034} in {zone:1412}; {zone:1454} has no druid trainer"] = "{npc:3034}, {zone:1412} bölgesinde; {zone:1454}'da Druid eğitmeni yok",

	-- Step 46: Emerald Sanctuary
	["The druids' camp is just past the border."] = "Druid'lerin kampı sınırın hemen ötesinde.",
	-- {npc:10920} Kelek Skykeeper · {npc:10921} Taronn Redfeather · {quest:86577} A Sampling of Putrescence · {zone:1448} Felwood
	["{npc:10920}, beside {npc:10921}: {quest:86577}, the organs of {zone:1448}'s bears and wolves"] = "{npc:10921}'ın yanında {npc:10920}: {quest:86577}, {zone:1448} bölgesindeki ayıların ve kurtların organları",
	-- {npc:11554} Grazle
	["{npc:11554}, at the south edge of the camp"] = "Kampın güney kenarında {npc:11554}",
	-- {npc:9529} Maybess Riverbreeze
	["{npc:9529}, on the west side of the camp"] = "Kampın batı tarafında {npc:9529}",

	-- Step 47: Deadwood Village
	-- {area:1769} Timbermaw Hold
	["The Deadwood furbolg village lies just south of the Sanctuary. Every Deadwood kill also raises your {area:1769} reputation; keep the headdress feathers."] = "Deadwood furbolg köyü Sanctuary'nin hemen güneyinde. Öldürdüğün her Deadwood {area:1769} itibarını da artırır; başlık tüylerini sakla.",

	-- Step 48: Southern Jaedenar
	-- {area:1763} Jaedenar
	["Southern {area:1763}"] = "Güney {area:1763}",
	-- {area:1763} Jaedenar · {npc:11141} Spirit of Trey Lightforge
	["Follow the road north-west. The south of {area:1763}, around its corrupted moonwell, is held by Shadow Council cultists, adepts, guardsmen and their hounds.\nCareful: the {npc:11141} (53, elite) haunts the west end of {area:1763}, around 35,60: pull the cultists and hounds away from him."] = "Yolu kuzeybatıya doğru takip et. {area:1763}'ın güneyini, bozulmuş ay kuyusunun çevresinde Shadow Council tarikatçıları, adept'leri, muhafızları ve tazıları tutuyor.\nDikkat: {npc:11141} (53, elit) {area:1763}'ın batı ucunda, 35,60 civarında dolaşır: tarikatçıları ve tazıları ondan uzağa çek.",

	-- Step 50: The Jaedenar moonwell
	-- {area:1763} Jaedenar
	["The {area:1763} moonwell"] = "{area:1763} ay kuyusu",
	-- {area:1763} Jaedenar
	["Back north to {area:1763}. Fill Greta's canteen at the corrupted moonwell in the middle of the southern camp."] = "Kuzeye, {area:1763}'a dön. Greta'nın matarasını güney kampın ortasındaki bozulmuş ay kuyusunda doldur.",

	-- Step 51: Bloodvenom Post
	-- {area:1763} Jaedenar
	["The Horde camp just north of {area:1763}."] = "{area:1763}'ın hemen kuzeyindeki Horde kampı.",
	-- {npc:10306} Trull Failbane · {zone:1452} Winterspring
	["{npc:10306}: the owlbeasts are in {zone:1452}"] = "{npc:10306}: owlbeast'ler {zone:1452} bölgesinde",

	-- Step 52: Shatter Scar Vale
	-- plural, as words: Entropic Beasts = {npc:9878} Entropic Beast
	["East of Bloodvenom Post, the cratered vale where the Entropic Beasts and Horrors roam. Kill two of each, then walk to each of the three fel-water craters."] = "Bloodvenom Post'un doğusunda, Entropic Beast'lerin ve Horror'ların dolaştığı kraterli vadi. Her birinden ikişer tane öldür, sonra üç fel suyu kraterinin her birine yürü.",
	["Southern crater"] = "Güney krateri",
	["Western crater"] = "Batı krateri",
	["Northern crater"] = "Kuzey krateri",

	-- Step 53: Statue of Malorne
	-- {object:661778} Statue of Malorne · {npc:9996} Winna Hazzard · {area:1997} Bloodvenom Post
	["The {object:661778} stands just south of the vale, by the road north: its bauble starts a quest for {npc:9996} at {area:1997}."] = "{object:661778} vadinin hemen güneyinde, kuzeye giden yolun kenarında duruyor: süs eşyası {area:1997}'taki {npc:9996} için bir görev başlatır.",

	-- Step 54: Irontree Woods
	-- {area:1767} Irontree Woods · {npc:10920} Kelek Skykeeper · {npc:9529} Maybess Riverbreeze · {item:11503} Blood Amber · {area:1768} Irontree Cavern
	-- plural, as words: Felpaw Ravagers = {npc:8961} Felpaw Ravager
	["Follow the road north-east to {area:1767}: Angerclaw Grizzlies and Felpaw Ravagers roam the woods for Talo, and their organs are {npc:10920}'s. {npc:9529}'s {item:11503} comes from the Warpwood elementals inside {area:1768}, next."] = "Yoldan kuzeydoğuya, {area:1767} ormanına git: Talo için Angerclaw Grizzly'ler ve Felpaw Ravager'lar ormanda dolaşır, organları da {npc:10920} için. Sırada {npc:9529} için {item:11503} var: {area:1768} içindeki Warpwood elementallerinden çıkar.",
	-- {item:277958} Putrescent Bear Organs
	["{item:277958}, from the Angerclaw bears"] = "{item:277958}, Angerclaw ayılarından",
	-- {item:277959} Putrescent Wolf Organs · {area:1767} Irontree Woods
	-- plural, as words: Felpaw Ravagers = {npc:8961} Felpaw Ravager
	["{item:277959}, from the Felpaw Ravagers in {area:1767}"] = "",

	-- Step 55: Irontree Woods
	-- {area:1768} Irontree Cavern
	["Below ground: from the Warpwood elementals inside {area:1768}"] = "Yer altında: {area:1768} içindeki Warpwood elementallerinden",

	-- Step 56: Meilosh
	-- {npc:11557} Meilosh · {zone:1448} Felwood · {quest:6031} Runecloth
	["Only from Friendly with the Timbermaw: {npc:11557}, in the tunnel near its {zone:1448} mouth, gives {quest:6031} then; otherwise skip it."] = "Sadece Timbermaw ile Friendly isen: tünelin {zone:1448} tarafındaki ağzına yakın duran {npc:11557} o zaman {quest:6031} görevini verir; değilse atla.",
	-- {npc:11557} Meilosh · {quest:6031} Runecloth
	["{npc:11557}: keep 30 {quest:6031} for him; below ground"] = "{npc:11557}: onun için 30 {quest:6031} sakla; yeraltında",

	-- Step 57: Nafien
	-- {npc:15395} Nafien · {area:1769} Timbermaw Hold
	["The road ends at {npc:15395}, outside the {area:1769} tunnel in the far north-east."] = "Yol en kuzeydoğuda, {area:1769} tünelinin dışında, {npc:15395}'in yanında biter.",

	-- Step 58: Felpaw Village
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	-- plural, as words: Deadwood Avengers = {npc:7157} Deadwood Avenger
	["Careful: Den Watchers are level 53-54 and the Deadwood Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%.\nIf one drops a {quest:8470} (about one kill in thirty), right-click it; don't stay to farm one. {npc:11558} in {area:1769} takes it only from Neutral with the Timbermaw: now if they already are, or on the last guide's pass of the cave."] = "Dikkat: Den Watcher'lar 53-54. seviye, Deadwood Avenger'lar 54-55; canları %50'nin altına düşünce 25 yard içindeki müttefiklerini çağırırlar, %15'in altında yardım için kaçarlar.\nBiri {quest:8470} düşürürse (yaklaşık otuz öldürmede bir) ona sağ tıkla; sırf bunun için kesmeye kalma. {area:1769} içindeki {npc:11558} onu sadece Timbermaw ile Neutral'dan itibaren alır: zaten öyleyse şimdi, değilse son rehberin mağaradan geçişinde.",
	-- {quest:8470} Deadwood Ritual Totem
	["{quest:8470}, a rare drop from the Deadwood furbolgs"] = "{quest:8470}, Deadwood furbolg'larından nadiren düşer",

	-- Step 59: Nafien
	-- {quest:8465} Speak to Salfa · {zone:1452} Winterspring
	["Keep {quest:8465} for {zone:1452}."] = "{quest:8465} görevini {zone:1452} için elinde tut.",

	-- Step 60: Timbermaw Hold
	-- {npc:11558} Kernda
	["Step into the cave: {npc:11558} stands just inside. She speaks to you only from Neutral with the Timbermaw."] = "Mağaraya gir: {npc:11558} hemen içeride duruyor. Seninle sadece Timbermaw ile Neutral'dan itibaren konuşur.",
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} burada dolaşır: haritadaki çemberin içine bak",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Careful: Den Watchers are level 53-54 and the Deadwood Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%.\nIf one drops a {quest:8470} (about one kill in thirty), right-click it; don't stay to farm one. {npc:11558} in {area:1769} takes it only from Neutral with the Timbermaw (the {area:1769} reputation guide gets you there): now if they already are, or on the last guide's pass of the cave."] = "Dikkat: Den Watcher'lar 53-54. seviye, Deadwood Avenger'lar 54-55; canları %50'nin altına düşünce 25 yard içindeki müttefiklerini çağırırlar, %15'in altında yardım için kaçarlar.\nBiri {quest:8470} düşürürse (yaklaşık otuz öldürmede bir) ona sağ tıkla; sırf bunun için kesmeye kalma. {area:1769} içindeki {npc:11558} onu sadece Timbermaw ile Neutral'dan itibaren alır (oraya {area:1769} itibar rehberi ulaştırır): zaten öyleyse şimdi, değilse son rehberin mağaradan geçişinde.",
	-- ["Fly to {area:1237}"] = "{area:1237}'a uç",
	-- ["He camps by the {area:202}, south-east of {area:200}."] = "{area:200}'ın güneydoğusunda, {area:202} yanında kamp kurmuş.",
	-- ["Only from Friendly with the Timbermaw: {npc:11557}, in the tunnel near its {zone:1448} mouth, gives {quest:6031} then (the {area:1769} reputation guide gets you there)."] = "Yalnızca Timbermaw ile Friendly olduğunda: tünelin {zone:1448} tarafındaki ağzına yakın duran {npc:11557} o zaman {quest:6031} görevini verir (oraya {area:1769} itibar rehberi ulaştırır).",
	-- ["The diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} carries the outhouse key; {npc:10836} comes out when you open the outhouse and carries the cabinet key."] = "Günlük çiftlik evinde duruyor, dolap içeride, tuvalet de evin arkasında. Tuvalet anahtarını bir {npc:10816} taşır; tuvaleti açınca {npc:10836} dışarı çıkar ve dolap anahtarını o taşır.",
	-- ["{area:200} farmhouse"] = "{area:200} çiftlik evi",
	-- ["{item:277959}, from the Felpaw wolves"] = "{item:277959}, Felpaw kurtlarından",
	-- ["{npc:4485} is in the {object:172958}, {npc:3326} in the {object:172960}, and {npc:8659} in {object:172959}, upstairs in one of its tallest buildings."] = "{npc:4485} {object:172958}'da, {npc:3326} {object:172960}'da, {npc:8659} da {object:172959} içinde, en yüksek binalarından birinin üst katında.",
	-- ["{npc:8659}: his payment goes back to {npc:8587}, on the flight out"] = "{npc:8659}: ödemesini buradan uçarken {npc:8587}'ya geri götürürsün",
	-- ["{zone:1447} is a short flight from {zone:1454}: its quests are 51-55, at your level now."] = "{zone:1447}, {zone:1454}'dan kısa bir uçuş mesafesinde: görevleri 51-55, şu an senin seviyende.",
	-- ["{zone:1448} is next: fly by way of {area:1237}, where {npc:8587} takes {npc:8659}'s payment, then on to {area:431}."] = "Sırada {zone:1448} var: {area:1237} üzerinden uç (orada {npc:8587}, {npc:8659}'un ödemesini teslim alır), sonra {area:431}'a devam et.",
}
