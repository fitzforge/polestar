-- Turkish (trTR): the guide forever/alliance/07-thousand-needles (forever/alliance/07-thousand-needles.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 2: Darkshire
	-- {npc:6790} Innkeeper Trelayne
	["{npc:6790}, Scarlet Raven Tavern"] = "{npc:6790}, Scarlet Raven Tavern",
	-- {npc:840} Watcher Backus · {area:42} Darkshire
	["{npc:840}, at the north entrance of town; walks around {area:42}: look inside the circle on the map"] = "{npc:840}, kasabanın kuzey girişinde; {area:42}'ın içinde dolaşır: haritadaki çemberin içine bak",

	-- Step 3: Commander Althea Ebonlocke
	-- {quest:57} The Night Watch · {zone:1431} Duskwood
	["{quest:57}'s skeletons, from your last {zone:1431} visit: Commander Althea is in the town hall."] = "Son {zone:1431} ziyaretinden kalan {quest:57} görevinin iskeletleri: Commander Althea belediye binasında.",

	-- Step 4: Commander Althea Ebonlocke
	-- {quest:57} The Night Watch
	["once {quest:57}'s skeletons are handed in"] = "{quest:57} görevinin iskeletlerini teslim ettikten sonra",

	-- Step 5: Commander Althea Ebonlocke
	-- {quest:58} The Night Watch · {zone:1431} Duskwood
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader
	["{quest:58}'s Plague Spreaders, from your last {zone:1431} visit: Commander Althea is in the town hall."] = "Son {zone:1431} ziyaretinden kalan {quest:58} görevinin Plague Spreader'ları: Commander Althea belediye binasında.",

	-- Step 6: Councilman Millstipe
	-- {quest:377} Crime and Punishment · {area:717} Stockade · {npc:270} Councilman Millstipe
	["{quest:377}, from your {area:717} run: {npc:270} is in the town hall, beside Commander Althea."] = "{area:717} turundan kalan {quest:377} görevi: {npc:270} belediye binasında, Commander Althea'nın yanında.",

	-- Step 7: Calor
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Rotanın buraya önceki ziyaretinde bunu kaçırdın: şimdi ilk sırada. Kısa sürer ve sonraki görevleri açar.",
	-- {npc:663} Calor
	["{npc:663}, by the town hall"] = "{npc:663}, belediye binasının yanında",

	-- Step 8: Nightbane Shadow Weavers
	-- plural, as words: Nightbane Shadow Weavers = {npc:533} Nightbane Shadow Weaver
	["Nightbane Shadow Weavers"] = "Nightbane Shadow Weavers",
	-- {area:42} Darkshire
	["The worgen hold the woods of Brightwood, west of {area:42} and north of the road. Pull them one at a time."] = "Worgen'ler {area:42}'ın batısında, yolun kuzeyindeki Brightwood ormanını tutuyor. Onları tek tek çek.",

	-- Step 10: Nightbane Dark Runners
	-- plural, as words: Nightbane Dark Runners = {npc:205} Nightbane Dark Runner
	["Nightbane Dark Runners"] = "Nightbane Dark Runners",
	-- {area:42} Darkshire
	["The Dark Runners prowl the woods south of the road, west of {area:42}."] = "Dark Runners, {area:42}'ın batısında, yolun güneyindeki ormanda dolaşır.",

	-- Step 12: The Insane Ghoul
	-- {npc:511} Insane Ghoul
	["The {npc:511}"] = "{npc:511}",
	-- {npc:511} Insane Ghoul · {area:121} Tranquil Gardens Cemetery · {area:42} Darkshire · {npc:663} Calor
	-- plural, as words: Nightbane Vile Fangs = {npc:206} Nightbane Vile Fang
	["The {npc:511} hides in the small crypt by the {area:121}, south of {area:42}. {npc:663}'s Nightbane Vile Fangs and Tainted Ones (level 29-31) roam the woods around it: they come at the end of this guide, a level later."] = "{npc:511}, {area:42}'ın güneyinde, {area:121} yanındaki küçük mahzende saklanıyor. {npc:663}'un istediği Nightbane Vile Fangs ve Tainted Ones (29-31. seviye) çevredeki ormanda dolaşır: onlar bu rehberin sonunda, bir seviye sonra geliyor.",
	-- {item:1946} Mary's Looking Glass
	["{item:1946}; inside"] = "{item:1946}; içeride",

	-- Step 13: Darkshire
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}, inside"] = "{npc:276}, içeride",

	-- Step 14: Vul'Gol Ogre Mound: kill these as you meet them
	-- {area:93} Vul'Gol Ogre Mound
	["{area:93}: kill these as you meet them"] = "{area:93}: karşına çıktıkça bunları öldür",
	-- {area:42} Darkshire · {object:119} Abercrombie's Crate · {npc:300} Zzarc' Vul
	["Head south-west from {area:42} to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it. {npc:300} is inside the ogre mound's cave: go in by the cave mouth on the mound's west side."] = "{area:42}'dan güneybatıya, ogre tepesine git. {object:119} girişteki kampta duruyor; Splinter Fist ogre'ları onu koruyor. {npc:300} ogre tepesinin mağarasının içinde: tepenin batı tarafındaki mağara ağzından gir.",
	-- {npc:272273} Lost Watcher · {quest:96138} Merrick's Bow
	["Only if a {npc:272273} dropped {quest:96138}: right-click it"] = "Yalnızca bir {npc:272273} {quest:96138} düşürdüyse: ona sağ tıkla",
	["Below ground"] = "Yer altında",

	-- Step 15: Defias Strongbox
	-- {zone:1431} Duskwood · {area:94} Raven Hill · {zone:1436} Westfall
	["The Defias camp lies in the south-west of {zone:1431}, south of {area:94} near the {zone:1436} border. The strongbox stands among the tents."] = "Defias kampı {zone:1431}'un güneybatısında, {area:94}'in güneyinde, {zone:1436} sınırının yakınında. Kasa çadırların arasında duruyor.",
	-- {item:5947} Defias Docket
	["{item:5947}; inside"] = "{item:5947}; içeride",
	-- {npc:272284} Lost Defender · {quest:79363} Silvia's Sword
	["Only if a {npc:272284} dropped {quest:79363}: right-click it"] = "Yalnızca bir {npc:272284} {quest:79363} düşürdüyse: ona sağ tıkla",

	-- Step 17: Raven Hill Cemetery: kill these as you meet them
	-- {area:492} Raven Hill Cemetery
	["{area:492}: kill these as you meet them"] = "{area:492}: bunları karşılaştıkça öldür",
	-- {area:492} Raven Hill Cemetery · {npc:522} Mor'Ladim · {npc:771} Commander Felstrom
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader · Skeletal Warders = {npc:785} Skeletal Warder
	["The Plague Spreaders walk the northern half of the {area:492}. Work the Skeletal Warders, Raiders and Healers on the northern graves and crypt edge, well north of {npc:522}'s (35, elite) southern patrol loop and away from {npc:771} (32, rare).\nCareful: The skeletons in the catacombs are packed close together, so pull them one at a time on the northern edge."] = "",
	-- {npc:785} Skeletal Warder · {npc:522} Mor'Ladim
	["{npc:785} (northern graves, away from {npc:522})"] = "",
	-- {npc:1110} Skeletal Raider
	["{npc:1110} (northern graves)"] = "",
	-- {npc:787} Skeletal Healer
	["{npc:787} (northern graves)"] = "",
	-- {npc:272291} Lost Knight · {quest:79362} Grant's Shield
	["Only if a {npc:272291} dropped {quest:79362}: right-click it"] = "Yalnızca bir {npc:272291} {quest:79362} düşürdüyse: ona sağ tıkla",
	-- {item:281146} Grant's Mace
	["{item:281146}, from the skeletons"] = "{item:281146}, iskeletlerden",

	-- Step 18: The Weathered Grave
	-- {npc:311} Sven Yorgen · {npc:268} Sirra Von'Indi · {area:42} Darkshire
	["The grave stands among the skeletons at the cemetery's north-west corner, on the way to {npc:311}. Its quest and the next are talk-only, to {npc:268} and Commander Althea in {area:42}: level 35 quests, but no fight."] = "Mezar, {npc:311}'e giden yolda, mezarlığın kuzeybatı köşesindeki iskeletlerin arasında. Mezarın görevi ve sonraki görev yalnızca konuşma görevleri ({area:42}'daki {npc:268} ve Commander Althea): 35. seviye görevler ama dövüş yok.",

	-- Step 19: Sven Yorgen's Camp
	-- {npc:311} Sven Yorgen
	["{npc:311}'s Camp"] = "{npc:311}'in kampı",
	-- {npc:1212} Bishop Farthing · {zone:1453} Stormwind
	["For {npc:1212} in {zone:1453}, in the next guide"] = "Bir sonraki rehberde, {zone:1453}'deki {npc:1212} için",

	-- Step 20: Back to Darkshire
	-- {area:42} Darkshire
	["Back to {area:42}"] = "{area:42}'a dönüş",
	-- {area:42} Darkshire · {npc:311} Sven Yorgen · {zone:1431} Duskwood
	["Hearth back to {area:42} (bound at the start of this guide): {npc:311}'s camp is at the far west of {zone:1431}."] = "Hearthstone ile {area:42}'a dön (bu rehberin başında oraya bağlamıştın): {npc:311}'in kampı {zone:1431}'un en batısında.",
	-- {npc:263} Lord Ello Ebonlocke
	["{npc:263}, in the town hall"] = "{npc:263}, belediye binasında",
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, in the house behind the town hall"] = "{npc:268}, belediye binasının arkasındaki evde",
	["Wait a moment, then speak with her again"] = "Biraz bekle, sonra onunla yeniden konuş",
	-- {npc:840} Watcher Backus · {area:42} Darkshire
	["{npc:840} walks around {area:42}: look inside the circle on the map"] = "{npc:840} {area:42}'ın içinde dolaşır: haritadaki çemberin içine bak",
	-- {npc:482} Elling Trias · {zone:1453} Stormwind
	["For {npc:482} in {zone:1453}, in the next guide"] = "Bir sonraki rehberde, {zone:1453}'deki {npc:482} için",

	-- Step 21: Nightbane Vile Fangs and Tainted Ones
	-- plural, as words: Nightbane Vile Fangs = {npc:206} Nightbane Vile Fang
	["Nightbane Vile Fangs and Tainted Ones"] = "Nightbane Vile Fangs ve Tainted Ones",
	-- {area:42} Darkshire · {area:121} Tranquil Gardens Cemetery · {spell:8282} Curse of Blood
	["The strongest worgen roam the woods south of {area:42}, west and south of the {area:121}.\nCareful: {spell:8282} lasts 10 minutes and adds 13 to each hit of physical damage you take.\nCareful: Some worgen outside the cave stand in groups, including one camp of four. To avoid adds, pull them one at a time from the raised ground next to the cave entrance.\nCareful: Gutspill, a level 32 abomination, walks these woods: let it pass."] = "En güçlü worgen'ler {area:42}'ın güneyindeki ormanda, {area:121}'nin batısında ve güneyinde dolaşır.\nDikkat: {spell:8282} 10 dakika sürer ve aldığın her fiziksel hasar vuruşuna 13 ekler.\nDikkat: Mağaranın dışındaki bazı worgen'ler gruplar halinde duruyor, aralarında dörtlü bir kamp da var. Ek yaratık çekmemek için onları mağara girişinin yanındaki yüksek zeminden tek tek çek.\nDikkat: 32. seviye bir abomination olan Gutspill bu ormanda dolaşıyor: geçmesini bekle.",

	-- Step 22: Calor and Jonathan Carevin
	-- {npc:663} Calor · {npc:661} Jonathan Carevin
	["{npc:663} and {npc:661}"] = "{npc:663} ve {npc:661}",
	-- {npc:661} Jonathan Carevin · {npc:633} Elaine Carevin
	["{npc:661}, by {npc:633}'s house; inside"] = "{npc:661}, {npc:633}'in evinin yanında; içeride",

	-- Step 23: Viktori Prism'Antras
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}'s house stands at the east end of town, on the way to the flight master."] = "{npc:276}'ın evi kasabanın doğu ucunda, uçuş ustasına giden yolda.",
	["Inside"] = "İçeride",

	-- Step 24: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "{area:42} uçuş ustası",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The Plague Spreaders walk the northern half of the {area:492}. {npc:522}, an elite, wanders the graves: keep away from him.\nSkeletal Raiders, Healers and Warders hold the west part of the cemetery, just east of {npc:311}'s camp.\nCareful: The skeletons in the catacombs are packed close together, so you can easily pull extra mobs."] = "Plague Spreaders, {area:492}'nin kuzey yarısında dolaşır. Elit {npc:522} mezarların arasında geziniyor: ondan uzak dur.\nSkeletal Raiders, Healers ve Warders mezarlığın batı kısmını, {npc:311}'in kampının hemen doğusunu tutuyor.\nDikkat: Katakomblardaki iskeletler birbirine çok yakın duruyor, bu yüzden kolayca fazladan yaratık çekebilirsin.",
}
