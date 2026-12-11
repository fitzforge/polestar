-- Turkish (trTR): the guide forever/horde/30-40/05-arathi-highlands (forever/horde/30-40/05-arathi-highlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",

	-- Step 2: Undercity trainers
	-- {zone:1458} Undercity
	["{zone:1458} trainers"] = "{zone:1458} eğitmenleri",
	-- {zone:1458} Undercity · {object:36070} War Quarter · {object:36073} Rogues' Quarter · {object:36082} Magic Quarter · {npc:260093} Garen Largo
	["Train while you are in the {zone:1458}: the trainers stand in the {object:36070}, the {object:36073} and the {object:36082} (Paladins: {npc:260093})."] = "{zone:1458}'deyken eğitim al: eğitmenler {object:36070}, {object:36073} ve {object:36082} içinde durur (Paladin'ler: {npc:260093}).",

	-- Step 3: Calder Gray
	-- {npc:270038} Calder Gray
	["{npc:270038} stands in the Apothecarium."] = "{npc:270038}, Apothecarium'da duruyor.",
	-- {npc:270038} Calder Gray · {zone:1441} Thousand Needles
	["{npc:270038}: Stormheart's heart from {zone:1441}"] = "{npc:270038}: {zone:1441} bölgesinden Stormheart'ın kalbi",

	-- Step 4: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "{area:272} kasabasına uç",
	-- {zone:1458} Undercity
	["{zone:1458} flight master"] = "{zone:1458} uçuş ustası",

	-- Step 5: Tarren Mill
	-- {npc:2229} Krusk · {npc:2410} Magus Wordeen Voidglare · {npc:2437} Keeper Bel'varil · {npc:2770} Tallow
	["{npc:2229}, {npc:2410} and {npc:2437} are inside the inn; {npc:2770} stands outside it."] = "{npc:2229}, {npc:2410} ve {npc:2437} hanın içinde; {npc:2770} hanın dışında duruyor.",
	-- {npc:2229} Krusk · {area:287} Hillsbrad
	["{npc:2229}, inside (if not already done in {area:287} 29-31)"] = "",
	-- {npc:2410} Magus Wordeen Voidglare
	["{npc:2410}, inside"] = "{npc:2410}, içeride",
	-- {npc:2410} Magus Wordeen Voidglare · {quest:93680} Key to the City · {item:279469} Grimy Key
	["{npc:2410}: {quest:93680}, the {item:279469} is by the traitors"] = "{npc:2410}: {quest:93680} görevi, {item:279469} hainlerin yanında",
	-- {npc:2437} Keeper Bel'varil
	["{npc:2437}, inside"] = "{npc:2437}, içeride",
	-- {npc:2770} Tallow · {npc:2771} Drum Fel · {area:321} Hammerfall
	["{npc:2770}: for {npc:2771} in {area:321}, later in this guide"] = "{npc:2770}: bu rehberin ilerisinde {area:321}'daki {npc:2771} için",

	-- Step 6: Southshore Stout
	-- {item:3703} Southshore Stout · {npc:2333} Henchman Valik
	["{item:3703}, for {npc:2333}"] = "{item:3703}, {npc:2333} için",

	-- Step 7: Henchman Valik
	-- {area:272} Tarren Mill · {quest:535} Valik · {npc:2229} Krusk
	["Follow the road north out of {area:272} into the Alterac foothills: {quest:535} waits by the Syndicate camp. He offers his errand only while you carry {npc:2229}'s Infiltration: hand him the stout at once, and his reward is the Syndicate Missive Krusk wants. A missive from the Syndicate here does the same: with one in your bags the guide passes {quest:535}."] = "{area:272}'den çıkan yolu kuzeye, Alterac eteklerine kadar takip et: {quest:535} görevinin vericisi Syndicate kampının yanında bekliyor. İşini yalnızca üzerinde {npc:2229}'un Infiltration görevi varken veriyor: stout'u hemen ona ver; ödülü Krusk'un istediği Syndicate Missive. Buradaki Syndicate'ten düşen bir missive de aynı işi görür: çantanda bir tane varsa rehber {quest:535} görevini atlar.",

	-- Step 8: Syndicate missives
	["Syndicate missives"] = "Syndicate missive'leri",
	-- {quest:535} Valik
	-- plural, as words: Syndicate Footpads = {npc:2240} Syndicate Footpad
	["Only if {quest:535}'s missive didn't come your way: the Syndicate Footpads and Thieves (32-34) around the camps west of the road carry missives too; about one in three drops one."] = "Yalnızca {quest:535} görevinin missive'i eline geçmediyse: yolun batısındaki kampların çevresindeki Syndicate Footpad ve Thief'ler (32-34) de missive taşıyor; yaklaşık üçte biri bir tane düşürüyor.",

	-- Step 9: Alterac Mountains
	-- {npc:246848} Kirin Tor Guard
	["West along the foot of the hills, south of the road: a {npc:246848} (55) walks that road from the north-east down into the traitors' camp."] = "Tepelerin eteği boyunca, yolun güneyinden batıya git: bir {npc:246848} (55) o yolda kuzeydoğudan aşağıya, hainlerin kampına kadar yürüyor.",
	-- {area:279} Dalaran
	["South of the {area:279} crater's camp"] = "{area:279} kraterindeki kampın güneyi",

	-- Step 10: The Dalaran crater
	-- {area:279} Dalaran
	["The {area:279} crater"] = "{area:279} krateri",
	-- {area:279} Dalaran · {npc:2411} Ricter · {npc:2412} Alina · {npc:2413} Dermot · {npc:2414} Kegan Darkmar
	-- plural, as words: Worn Stone Tokens = {item:3714} Worn Stone Token · Kirin Tor Guards = {npc:246848} Kirin Tor Guard · Kirin Tor Enforcers = {npc:276215} Kirin Tor Enforcer
	["From the south, walk up into the camp below the violet dome of {area:279}. {npc:2411}, {npc:2412} and {npc:2413} (33-34) stand together in the camp, {npc:2414} (35) a little west of them; each carries one Bloodstone piece. The Shield Guards and Theurgists (31-33) around them drop the Worn Stone Tokens: the ones on the camp's west side are furthest from the Guard's road.\nCareful: Kirin Tor Guards (55) attack the Horde on sight, and one of them patrols the road that comes down into the camp from the north-east and walks right up to the traitors: he has killed many players here. Watch for him, let him walk back up the road, then pull the traitors. Many of the camp's guards stand in linked pairs and others patrol alone. Arcane Sentries (55, elite) and Kirin Tor Enforcers (55) stand around the violet dome itself: keep to the camp below the rim."] = "Güneyden, {area:279}'ın mor kubbesinin aşağısındaki kampa çık. {npc:2411}, {npc:2412} ve {npc:2413} (33-34) kampta birlikte duruyor, {npc:2414} (35) biraz batılarında; her biri bir Bloodstone parçası taşıyor. Çevrelerindeki Shield Guard ve Theurgist'ler (31-33) Worn Stone Token'ları düşürüyor: kampın batı tarafındakiler muhafızın yolundan en uzakta olanlar.\nDikkat: Kirin Tor Guard'lar (55) Horde'u görür görmez saldırıyor; biri kuzeydoğudan kampa inen yolda devriye geziyor ve hainlerin dibine kadar yürüyor: burada birçok oyuncuyu öldürdü. Onu gözle, yoldan yukarı geri yürümesini bekle, sonra hainleri çek. Kampın muhafızlarının çoğu bağlantılı çiftler hâlinde duruyor, diğerleri tek başına devriye geziyor. Mor kubbenin çevresinde Arcane Sentry'ler (55, elit) ve Kirin Tor Enforcer'lar (55) duruyor: kenarın aşağısındaki kampta kal.",
	-- {item:279469} Grimy Key
	["{item:279469}: an object to loot, by the traitors"] = "{item:279469}: hainlerin yanında toplanacak bir nesne",
	-- plural, as words: Worn Stone Tokens = {item:3714} Worn Stone Token
	["Worn Stone Tokens, from the Shield Guards on the camp's southern edge, away from the violet dome"] = "",

	-- Step 12: Tarren Mill
	-- {area:272} Tarren Mill
	["Back east along the foothills to {area:272}: everything from the first loop is handed in inside the inn."] = "Tepelerin eteği boyunca doğuya, {area:272}'e dön: ilk turdaki her şey hanın içinde teslim ediliyor.",
	-- {npc:2229} Krusk
	["{npc:2229}, inside (if still in log)"] = "",
	-- {npc:2229} Krusk
	["{npc:2229}, inside"] = "{npc:2229}, içeride",

	-- Step 14: Gol'dir
	-- {quest:535} Valik · {area:280} Strahnbrad · {npc:2431} Jailor Borhuin · {item:3704} Rusted Iron Key · {quest:503} Gol'dir
	["Head north up the road past {quest:535}'s camp to {area:280}, the Syndicate-held village (35-37). {npc:2431} carries the {item:3704}; {quest:503} sits in a cage in the house on the north side.\nCareful: Stealthed Syndicate spies roam {area:280}, and the buildings hold many Syndicate mobs, mages among them."] = "Yoldan kuzeye, {quest:535} görevinin kampını geçerek Syndicate'in elindeki {area:280} köyüne (35-37) git. {npc:2431}, {item:3704} eşyasını taşıyor; {quest:503} görevinde aradığın kişi kuzey taraftaki evde, bir kafeste.\nDikkat: {area:280} köyünde gizlenmiş Syndicate casusları dolaşıyor ve binalarda aralarında büyücülerin de olduğu çok sayıda Syndicate yaratığı var.",
	["Inside"] = "İçeride",
	-- {quest:503} Gol'dir
	["Find where {quest:503} is held, on the top floor"] = "{quest:503} görevinde aradığın kişinin tutulduğu yeri bul, en üst katta",
	-- {quest:503} Gol'dir
	["{quest:503}, on the top floor"] = "{quest:503} görevi, en üst katta",
	-- {npc:2229} Krusk · {npc:2423} Lord Aliden Perenolde · {area:1339} Lordamere Lake
	["{npc:2229} will offer {npc:2423} (41, in his manor far up {area:1339}) for this: leave it, he is over your level."] = "{npc:2229} bunun ardından sana {npc:2423}'u (41, {area:1339} gölünün ta yukarısındaki malikânesinde) öldürme görevini verecek: alma, senin seviyenin üstünde.",

	-- Step 15: Old Dalaran Ruins: kill these as you meet them
	-- {area:17707} Old Dalaran Ruins
	["{area:17707}: kill these as you meet them"] = "{area:17707}: bunları karşına çıktıkça öldür",
	-- {area:280} Strahnbrad · {area:1357} Gallows' Corner · {area:279} Dalaran
	-- plural, as words: Dalaran Summoners = {npc:2358} Dalaran Summoner · Elemental Slaves = {npc:2359} Elemental Slave · Kirin Tor Guards = {npc:246848} Kirin Tor Guard
	["From {area:280} follow the road south-west to {area:1357} and on west to the ruins north of the {area:279} crater, along the lake shore. The Dalaran Summoners lead Elemental Slaves; the bracers drop from the slaves. Careful: Arcane Sentries (55, elite) and Kirin Tor Guards (55) guard the dome itself and attack the Horde: work the ruins' outer edge and don't go up to the dome."] = "{area:280} köyünden yolu güneybatıya, {area:1357}'a kadar takip et, oradan batıya, göl kıyısı boyunca {area:279} kraterinin kuzeyindeki harabelere devam et. Dalaran Summoner'lar Elemental Slave'lere liderlik ediyor; bilezikler kölelerden düşüyor. Dikkat: Arcane Sentry'ler (55, elit) ve Kirin Tor Guard'lar (55) kubbenin kendisini koruyor ve Horde'a saldırıyor: harabelerin dış kenarında çalış, kubbeye çıkma.",

	-- Step 16: Back to Tarren Mill
	-- {area:272} Tarren Mill
	["Back to {area:272}"] = "{area:272}'e geri dön",
	-- {area:272} Tarren Mill
	["Hearth back to {area:272} (your hearthstone is bound there), or walk back south-east along the road out of Alterac."] = "Hearthstone ile {area:272}'e dön (Hearthstone'un oraya bağlı) ya da Alterac'tan çıkan yol boyunca güneydoğuya yürüyerek dön.",

	-- Step 17: Tarren Mill
	-- {area:272} Tarren Mill
	["Hearth back to {area:272}: your hearthstone is bound there."] = "Hearthstone ile {area:272}'e dön: Hearthstone'un oraya bağlı.",
	["The magus offers a dungeon errand next: leave it."] = "Magus sıradaki iş olarak bir zindan görevi veriyor: alma.",

	-- Step 18: Thoradin's Wall
	-- {area:1057} Thoradin's Wall
	["The road east through {area:1057}"] = "{area:1057} içinden doğuya giden yol",

	-- Step 19: Boulderfist camp
	["Boulderfist camp"] = "Boulderfist kampı",
	-- {area:272} Tarren Mill · {area:1057} Thoradin's Wall · {area:313} Northfold Manor · {item:213422} Illegible Recipe · {npc:217300} Skonk
	-- plural, as words: Boulderfist Ogres = {npc:2562} Boulderfist Ogre
	-- was: ["Head east out of {area:272} through {area:1057} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp north of the road, south of {area:313}; the Enforcers stay in the cave there."] = "{area:272}'den doğuya çıkıp {area:1057}'dan geç ve yolu doğuya doğru takip et. Boulderfist Ogre ve Enforcer'lar (32-34) yolun kuzeyinde, {area:313} malikânesinin güneyinde kamp kurmuş; Enforcer'lar oradaki mağarada kalıyor."
	["Head east out of {area:272} through {area:1057} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp north of the road, south of {area:313}; the Enforcers stay in the cave there. Any Boulderfist ogre can drop an {item:213422} for {npc:217300} later in this guide."] = "",
	["Below ground"] = "Yer altında",

	-- Step 20: The Shards of Myzrael
	-- {object:138492} Shards of Myzrael
	["The {object:138492}"] = "{object:138492}",
	-- {area:321} Hammerfall
	["Follow the road east. The violet shards glow just off the road a short way west of {area:321}."] = "Yolu doğuya takip et. Mor kristaller {area:321}'un biraz batısında, yolun hemen kenarında parlıyor.",

	-- Step 21: Hammerfall
	-- {npc:2851} Urda · {npc:15126} Rutherford Twing · {quest:8263} Defiler's Basic Care Package · {zone:1461} Arathi Basin
	["The orc stronghold at the eastern end of the road. {npc:2851}, the wind rider master, stands by the gate.\n{npc:15126} offers the {quest:8263} only once you are Friendly with the Defilers ({zone:1461}): skip it if he doesn't offer it."] = "Yolun doğu ucundaki ork kalesi. Wind rider ustası {npc:2851} kapının yanında duruyor.\n{npc:15126}, {quest:8263} görevini yalnızca Defilers ({zone:1461}) ile Friendly olduğunda veriyor: vermezse atla.",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate (if not already done)"] = "",
	-- {npc:2706} Tor'gan · {area:287} Hillsbrad
	["{npc:2706} (if not already done in {area:287} 29-31)"] = "",
	-- {npc:2706} Tor'gan · {quest:672} Raising Spirits
	["{npc:2706} (if {quest:672} is already handed in)"] = "",
	-- {npc:12920} Doctor Gregory Victor · {skill:129} First Aid
	["{npc:12920}, at the south gate. If {npc:12920} offers nothing, another player may be running his {skill:129} quest Triage: he can be busy for a few minutes. Wait, then talk to him again."] = "{npc:12920}, güney kapısında. {npc:12920} hiçbir şey vermiyorsa başka bir oyuncu onun {skill:129} görevi Triage'ı yapıyor olabilir: birkaç dakika meşgul kalabilir. Bekle, sonra onunla tekrar konuş.",

	-- Step 22: Stromgarde quests for a group
	["Stromgarde quests for a group"] = "Grup için Stromgarde görevleri",
	-- {npc:2703} Zengu · {quest:639} Sigil of Strom
	["{npc:2703}'s {quest:639} drops from the elite Syndicate (35-38) in Stromgarde's ruins, the west of the highlands. Great XP if you have a group for it: the route passes Stromgarde on its way to the inner circle."] = "{npc:2703}'nun {quest:639} görevi, dağlık bölgenin batısındaki Stromgarde harabelerinde elit Syndicate'lerden (35-38) düşüyor. Bunun için grubun varsa XP'si çok iyi: rota iç çembere giderken Stromgarde'ın yanından geçiyor.",

	-- Step 23: Drywhisker Gorge
	["North-east of Hammerfall the Drywhisker kobolds mine the gorge; the Kobolds at the mouth and the Diggers and Surveyors deeper in all drop the Motes of Myzrael.\nCareful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them."] = "Hammerfall'un kuzeydoğusunda Drywhisker koboldları geçitte maden kazıyor; geçidin ağzındaki Kobold'lar ile daha içerideki Digger ve Surveyor'ların hepsi Motes of Myzrael düşürüyor.\nDikkat: Her kobold türü canı azalınca yardım çağırmaya kaçar (Kobold'lar %30'da, Surveyor ve Digger'lar %15'te), bu da daha fazlasını çekebilir.",

	-- Step 24: Iridescent Shards
	-- {object:2701} Iridescent Shards
	["The {object:2701} lie at the far end of the gorge."] = "{object:2701}, geçidin en uç tarafında.",

	-- Step 25: The Stone of East Binding
	-- {object:2691} Stone of East Binding
	["The {object:2691}"] = "{object:2691}",
	-- {object:180105} Circle of Binding · {area:321} Hammerfall
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile · Thundering Exiles = {npc:2762} Thundering Exile · Cresting Exiles = {npc:2761} Cresting Exile
	["Each {object:180105} is a ring of standing stones; the key sits on the stone at its heart. The eastern circle is on the hills north-west of {area:321}.\nCareful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East."] = "Her {object:180105} dikili taşlardan oluşan bir halka; anahtar ortasındaki taşın üstünde. Doğu çemberi {area:321}'un kuzeybatısındaki tepelerde.\nDikkat: Her merkez taşı, 39. seviye civarında yaklaşık üç elemental tarafından korunuyor; onları temizlemeden taşa tıklarsan birlikte saldırırlar: West'te Burning Exile'lar, Outer'da Thundering Exile'lar, East'te Cresting Exile'lar.",

	-- Step 26: Witherbark Village
	["South of Hammerfall, the Witherbark trolls hold the village in the hills. Axe Throwers guard the outer huts; the Witch Doctors and Headhunters hold the heart of the village. Careful: All three troll types flee for help at 15% health, which can pull more trolls from the nearby camps."] = "Hammerfall'un güneyinde Witherbark trolleri tepelerdeki köyü tutuyor. Axe Thrower'lar dıştaki kulübeleri koruyor; Witch Doctor ve Headhunter'lar köyün ortasını tutuyor. Dikkat: Üç trol türü de %15 canda yardım çağırmaya kaçar, bu da yakındaki kamplardan daha fazla trol çekebilir.",

	-- Step 27: Skonk
	-- {area:317} Witherbark Village · {npc:217300} Skonk · {item:213422} Illegible Recipe
	["Just south-west of {area:317}, {npc:217300} stands on the hill overlooking the southern highlands: hand him the {item:213422} and take his shopping list for the loop ahead."] = "",
	-- {npc:217300} Skonk · {item:213526} Hybrid Haunch · {item:213527} Smuggler's Spice Blend · {area:327} Faldir's Cove
	["{npc:217300}: {item:213526} north of West Binding and {item:213527} at {area:327}"] = "",

	-- Step 28: Highland raptors and Plains Creepers
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["Highland raptors and Plains Creepers"] = "Highland raptorları ve Plains Creeper'lar",
	-- {area:321} Hammerfall
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider · Plains Creepers = {npc:2563} Plains Creeper
	["On the way back north, Highland Striders roam the hills all around {area:321} and drop the eyes, and south of it the Plains Creepers (32-33) spin their webs in the grass; they carry the spidersilk."] = "Kuzeye dönerken Highland Strider'lar {area:321}'un dört bir yanındaki tepelerde dolaşıyor ve gözleri düşürüyor; güneyinde ise Plains Creeper'lar (32-33) çimenlerin arasında ağ örüyor; örümcek ipeğini onlar taşıyor.",
	-- {item:278225} Surgical Spidersilk
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["{item:278225}, from Plains Creepers"] = "{item:278225}, Plains Creeper'lardan",

	-- Step 29: Hammerfall
	-- {area:321} Hammerfall
	["Back north to {area:321}: the doctor stands at the south gate."] = "Kuzeye, {area:321}'a dön: doktor güney kapısında duruyor.",
	-- {npc:12920} Doctor Gregory Victor
	["{npc:12920}, at the south gate"] = "{npc:12920}, güney kapısında",
	-- {npc:2706} Tor'gan · {area:313} Northfold Manor
	["{npc:2706}: {area:313} sits right beside the western circle on the loop ahead"] = "",

	-- Step 30: The Stone of Outer Binding
	-- {object:2690} Stone of Outer Binding
	["The {object:2690}"] = "{object:2690}",
	["Head west; the outer circle stands in the middle of the highlands."] = "Batıya git; dış çember dağlık bölgenin ortasında duruyor.",

	-- Step 31: Circle of West Binding
	-- {area:1057} Thoradin's Wall
	["The western circle is near {area:1057}, north-west of the outer one."] = "Batı çemberi, dış çemberin kuzeybatısında, {area:1057} yakınında.",

	-- Step 32: Wild Gryphon
	-- {area:1057} Thoradin's Wall · {npc:2347} Wild Gryphon · {npc:217300} Skonk · {item:213526} Hybrid Haunch
	["Just north of the western circle on the ridge above {area:1057}, kill a {npc:2347} (40) for {npc:217300}'s {item:213526}."] = "",
	-- {item:213526} Hybrid Haunch · {npc:2347} Wild Gryphon
	["{item:213526}, from {npc:2347}"] = "",

	-- Step 33: Northfold Manor
	-- {area:313} Northfold Manor · {npc:2706} Tor'gan
	-- plural, as words: Bloodstone Amulets = {item:4495} Bloodstone Amulet
	["Just east of the western circle, Syndicate Highwaymen and Mercenaries (30-33) hold {area:313}: loot ten Bloodstone Amulets for {npc:2706} before heading south to the inner circle."] = "",
	-- {item:4495} Bloodstone Amulet
	["{item:4495}, from Northfold Manor Syndicate"] = "",

	-- Step 34: The Stone of Inner Binding
	-- {object:2702} Stone of Inner Binding
	["The {object:2702}"] = "{object:2702}",
	-- {area:313} Northfold Manor
	["The inner circle lies south of {area:313}, east of Stromgarde."] = "",
	-- {area:321} Hammerfall
	["The stone's next task needs Fozruk, a level 42 elite who roams west of {area:321}: leave it."] = "Taşın sıradaki görevi, {area:321}'un batısında dolaşan 42. seviye elit Fozruk'u gerektiriyor: alma.",

	-- Step 35: Boulderfist Hall
	-- {area:316} Boulderfist Hall
	["South-east to {area:316}: the Brutes camp outside and the Magus stand among them. Pull them one at a time."] = "",

	-- Step 36: Fleshstalker raptors
	["Fleshstalker raptors"] = "Fleshstalker raptorları",
	-- {area:316} Boulderfist Hall
	-- plural, as words: Highland Fleshstalkers = {npc:2561} Highland Fleshstalker
	["Highland Fleshstalkers (36-37) hunt the southern highlands, a pack north of {area:316} and another on the plain to its west. Pull them one at a time."] = "Highland Fleshstalker'lar (36-37) dağlık bölgenin güneyinde avlanıyor: bir sürü {area:316}'un kuzeyinde, bir diğeri onun batısındaki ovada. Onları tek tek çek.",

	-- Step 37: Go'shek Farm
	["Go'shek Farm"] = "Go'shek Farm",
	-- {npc:2733} Apothecary Jorell · {npc:217300} Skonk · {area:321} Hammerfall · {item:278462} Packaged Tonics
	-- was: ["{npc:2733}'s lab shack stands at Go'shek Farm, north-east of the raptors' plain on the way back to {area:321}; the case of {item:278462} is inside."] = "{npc:2733}'in laboratuvar kulübesi, {area:321}'a dönüş yolunda raptor ovasının kuzeydoğusundaki Go'shek Farm'da; {item:278462} kutusu içeride."
	["{npc:2733}'s lab shack stands at Go'shek Farm, north-east of {npc:217300} on the way back to {area:321}; the case of {item:278462} is inside."] = "",

	-- Step 38: Back to Hammerfall
	-- {area:321} Hammerfall
	["Back to {area:321}"] = "{area:321} kasabasına geri dön",
	-- {area:321} Hammerfall
	["Back north-east to {area:321}."] = "Kuzeydoğuya, {area:321}'a dön.",
	-- {npc:2706} Tor'gan · {quest:671} Foul Magics · {area:313} Northfold Manor
	["{npc:2706}: {quest:671} from {area:313}"] = "",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate"] = "{npc:2792}, kapının yanında",

	-- Step 39: Boulderfist quests for a group
	["Boulderfist quests for a group"] = "Grup için Boulderfist görevleri",
	-- {npc:2771} Drum Fel · {quest:678} Call to Arms · {npc:2772} Korin Fel · {quest:680} The Real Threat
	["{npc:2771}'s next {quest:678} and {npc:2772}'s {quest:680} are the elite ogres (38-40) in Stromgarde's ogre quarter, on the same group trip as the Sigil."] = "{npc:2771}'in sıradaki {quest:678} görevi ve {npc:2772}'in {quest:680} görevi, Stromgarde'ın ogre mahallesindeki elit ogreler (38-40) için; Sigil ile aynı grup gezisinde yapılıyor.",
	-- {npc:2772} Korin Fel
	["{npc:2772}, beside him"] = "{npc:2772}, onun yanında",

	-- Step 40: Stromgarde: Sigil of Strom
	-- {quest:639} Sigil of Strom
	["Stromgarde: {quest:639}"] = "",
	["West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi)."] = "",

	-- Step 41: Stromgarde: Boulderfist
	["Stromgarde: Boulderfist"] = "",
	-- {area:325} Tower of Arathor · {npc:2773} Or'Kalar
	-- plural, as words: Boulderfist Lords = {npc:2571} Boulderfist Lord
	["In Stromgarde's western ogre quarter by the {area:325}: kill Boulderfist Lords and Magi (38-40, elite) and {npc:2773} in one of the roofless houses beside the tower. Skip solo."] = "",

	-- Step 42: Faldir's Cove
	-- {npc:2766} Lolo the Lookout
	["Head south to the goblins' cove on the southern coast. {npc:2766} keeps watch on the cliff above it."] = "Güneye, güney kıyısındaki goblin koyuna git. {npc:2766} koyun üstündeki uçurumda nöbet tutuyor.",

	-- Step 43: Professor Phizzlethorpe
	["Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming."] = "Profesöre tepeden yukarı, koyun üstündeki mağaraya kadar eşlik et ve o çalışırken onu koru. Orada iki 40. seviye su elementali ona pusu kurar ve Frost hasarına bağışıklar. Onları ondan uzakta, mağara ağzında tut: dövüş mağaranın içinde olursa çalışmak yerine savaşa katılır ve daha fazla elemental gelmeye devam eder.",

	-- Step 45: The Drowned Reef: kill these as you meet them
	-- {area:328} The Drowned Reef
	["{area:328}: kill these as you meet them"] = "{area:328}: karşına çıktıkça bunları öldür",
	-- {npc:217300} Skonk · {item:213527} Smuggler's Spice Blend
	-- plural, as words: Daggerspine Raiders = {npc:2595} Daggerspine Raider
	-- was: ["Careful: west of the cove the Daggerspine Raiders and Sorceresses (38-40) stand close together on the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "Dikkat: Koyun batısında Daggerspine Raider ve Sorceress'ler (38-40) sahilde birbirine yakın duruyor: onları tek tek çek. İki batık gemi kıyının açığındaki sığ suda; haritalar ve seyir defterleri içlerinde, mücevherler ise batıkların çevresinde deniz tabanında.\nDikkat: Haritalar ve seyir defterleri batıkların derinlerinde: nefes çubuğunu izle ve aralarda yüzeye çık; bir su altında nefes iksiri işi kolaylaştırır."
	["Careful: west of the cove the Daggerspine Raiders and Sorceresses (38-40) stand close together on the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks, and {npc:217300}'s {item:213527} sits on the reef edge at 21.3,84.0.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "",
	-- {npc:2779} Prince Nazjak
	["Underwater, clear of {npc:2779}"] = "",
	["Underwater"] = "Su altında",

	-- Step 46: Faldir's Cove
	-- {npc:2487} Fleet Master Seahorn · {area:35} Booty Bay
	["for {npc:2487} in {area:35}, around level 41"] = "{area:35}'deki {npc:2487} için, 41. seviye civarında",

	-- Step 47: Skonk: Taste Testing
	-- {area:327} Faldir's Cove · {npc:217300} Skonk · {area:880} Thandol Span
	["Head north-east out of {area:327} to {npc:217300}'s hill to hand in his ingredients and taste his stew before heading south-west to the {area:880}."] = "",
	-- {area:880} Thandol Span · {zone:1437} Wetlands · {zone:1418} Badlands
	["The next guide crosses the {area:880} into the {zone:1437} and heads for the {zone:1418}."] = "Sonraki rehber {area:880} köprüsünden {zone:1437} bölgesine geçiyor ve {zone:1418} bölgesine yöneliyor.",

	-- Step 48: Back to Hammerfall: Sigil of Strom
	-- {area:321} Hammerfall · {quest:639} Sigil of Strom
	["Back to {area:321}: {quest:639}"] = "",
	-- {area:321} Hammerfall · {area:880} Thandol Span
	["Only if you ran Stromgarde with a group: back to {area:321} for its hand-ins, then on to the {area:880}."] = "Yalnızca Stromgarde'ı bir grupla yaptıysan: teslimler için {area:321}'a dön, sonra {area:880} köprüsüne devam et.",

	-- Step 49: Back to Hammerfall: Call to Arms
	-- {area:321} Hammerfall · {quest:679} Call to Arms
	["Back to {area:321}: {quest:679}"] = "",

	-- Step 50: Back to Hammerfall: The Real Threat
	-- {area:321} Hammerfall · {quest:680} The Real Threat
	["Back to {area:321}: {quest:680}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Careful: west of the cove the Daggerspine Raiders and Sorceresses (38-40) stand close together on the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks.\nCareful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy."] = "Dikkat: Koyun batısında Daggerspine Raider ve Sorceress'ler (38-40) sahilde birbirine yakın duruyor: onları tek tek çek. İki batık gemi kıyının açığındaki sığ suda; haritalar ve seyir defterleri içlerinde, mücevherler ise batıkların çevresinde deniz tabanında.\nDikkat: Haritalar ve seyir defterleri batıkların derinlerinde: nefes çubuğunu izle ve aralarda yüzeye çık; bir su altında nefes iksiri işi kolaylaştırır.",
	-- ["Head east out of {area:272} through {area:1057} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp north of the road, south of {area:313}; the Enforcers stay in the cave there."] = "{area:272}'den doğuya çıkıp {area:1057}'dan geç ve yolu doğuya doğru takip et. Boulderfist Ogre ve Enforcer'lar (32-34) yolun kuzeyinde, {area:313} malikânesinin güneyinde kamp kurmuş; Enforcer'lar oradaki mağarada kalıyor.",
	-- ["Head east out of {area:272} through {area:1057} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp south of the road, south of {area:313}; the Enforcers stay in the cave there."] = "{area:272}'den doğuya çıkıp {area:1057}'dan geç ve yolu doğuya doğru takip et. Boulderfist Ogre ve Enforcer'lar (32-34) yolun güneyinde, {area:313} malikânesinin güneyinde kamp kurmuş; Enforcer'lar oradaki mağarada kalıyor.",
	-- ["On along the road east: the Dabyrie farm lies just north of it. {npc:4481} (34) and {npc:4479} (33) Dabyrie walk the farm's western yard among their Laborers and Militia (30-32); {npc:4480} (35) stands at the farm's north-eastern edge."] = "Yol boyunca doğuya devam et: Dabyrie çiftliği yolun hemen kuzeyinde. {npc:4481} (34) ve {npc:4479} (33), çiftliğin batı avlusunda Laborer ve Militia'larının (30-32) arasında dolaşıyor; {npc:4480} (35) çiftliğin kuzeydoğu kenarında duruyor.",
	-- ["Stromgarde"] = "Stromgarde",
	-- ["The Boulderfist Brutes camp outside the ogres' hall, far south-west of {area:321}; the Magus stand among them. Pull them one at a time."] = "Boulderfist Brute'lar, {area:321}'un çok güneybatısında, ogrelerin salonunun dışında kamp kurmuş; Magus'lar da aralarında duruyor. Onları tek tek çek.",
	-- ["The inner circle lies south of the western circle, east of Stromgarde."] = "İç çember, batı çemberinin güneyinde, Stromgarde'ın doğusunda.",
	-- ["Warriors, Paladins, Rogues, Priests, Mages and Warlocks (not Hunters, Shamans or Druids): {npc:4486} stands beside the flight master. The Dabyrie family's farm lies on the road east through Arathi later in this guide, and your level 40 training brings you back to this flight master from {area:340}: she takes the heads then."] = "Warrior, Paladin, Rogue, Priest, Mage ve Warlock'lar (Hunter, Shaman ya da Druid değil): {npc:4486} uçuş ustasının yanında duruyor. Dabyrie ailesinin çiftliği, bu rehberin ilerisinde Arathi'den doğuya giden yolun üzerinde; 40. seviye eğitimin seni {area:340}'tan bu uçuş ustasına geri getiriyor: kafaları o zaman alıyor.",
	-- ["West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi), the Boulderfist the west half by the {area:325} ({npc:2773} waits in one of the roofless houses beside it)."] = "İç çemberin batısında Stromgarde harabeleri var: doğu yarısını Syndicate tutuyor (Sigil onların Conjuror, Prowler ve Magi'lerinden düşüyor), batı yarısını ise {area:325} kulesinin yanında Boulderfist ({npc:2773} kulenin yanındaki çatısız evlerden birinde bekliyor).",
	-- ["Worn Stone Tokens, from the Shield Guards and Theurgists on the camp's west side"] = "Worn Stone Token'lar, kampın batı tarafındaki Shield Guard ve Theurgist'lerden",
	-- ["{item:5830}, from {npc:4480}"] = "{item:5830}, {npc:4480}'den",
	-- ["{item:5831}, from {npc:4479}"] = "{item:5831}, {npc:4479}'den",
	-- ["{item:5832}, from {npc:4481}"] = "{item:5832}, {npc:4481}'den",
	-- ["{npc:12920}, at the south gate. If he won't take the silk, another player may be running Triage: wait a few minutes and talk to him again."] = "{npc:12920}, güney kapısında. İpeği almıyorsa başka bir oyuncu Triage'ı yapıyor olabilir: birkaç dakika bekle ve onunla tekrar konuş.",
	-- ["{npc:2733}'s lab shack stands at Go'shek Farm, north-east of the raptors' plain on the way back to {area:321}; the case of {item:278462} is inside."] = "{npc:2733}'in laboratuvar kulübesi, {area:321}'a dönüş yolunda raptor ovasının kuzeydoğusundaki Go'shek Farm'da; {item:278462} kutusu içeride.",
	-- ["{npc:4486}, beside the flight master"] = "{npc:4486}, uçuş ustasının yanında",
}
