-- Turkish (trTR): the guide forever/alliance/50-60/06-silithus (forever/alliance/50-60/06-silithus.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2255} Everlook · {zone:1451} Silithus · {area:493} Moonglade · {zone:1457} Darnassus
	["{area:2255} follow-ups and {zone:1451} to 60, finishing in {area:493} and {zone:1457}."] = "",

	-- Step 1: Innkeeper Vizzie
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {npc:11118} Innkeeper Vizzie
	["Back from {zone:2482} in {area:2255}: {npc:11118}'s mail went astray in the hills east of town, where the Ice Thistle yetis carry it off."] = "{zone:2482} dönüşü, {area:2255}'ta: {npc:11118}'nin postası kasabanın doğusundaki tepelerde kayboldu; Ice Thistle yetileri onu alıp götürür.",

	-- Step 2: Everlook
	-- {quest:969} Luck Be With You · {npc:10307} Witch Doctor Mau'ari
	["Take {quest:969} from {npc:10307} before heading east and south."] = "",

	-- Step 3: Missing Mail
	-- {item:258323} Missing Mail
	["East of Everlook: loot {item:258323} from the Ice Thistle yetis along the hills."] = "",

	-- Step 4: Frostwhisper Gorge: Frostmaul Shards
	-- {area:2255} Everlook · {area:2249} Frostwhisper Gorge · {item:12334} Frostmaul Shards
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["Ride south from {area:2255} along the northern lip of {area:2249} for four {item:12334}, keeping clear of the Frostmaul Giants and Preservers (59-60, elite) deeper in the gorge."] = "",
	-- {item:12334} Frostmaul Shards
	["{item:12334}, northern lip of the gorge"] = "",

	-- Step 5: Everlook hand-ins
	-- {area:2255} Everlook
	["{area:2255} hand-ins"] = "",

	-- Step 6: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "{area:976}'a uç",
	-- {area:2255} Everlook · {area:976} Gadgetzan · {zone:1446} Tanaris
	["Fly south from {area:2255} to {area:976} in {zone:1446}."] = "",
	["Maethrya, the Alliance flight master"] = "Maethrya, Alliance uçuş ustası",

	-- Step 7: Gadgetzan: Sprinkle
	-- {npc:7583} Sprinkle · {area:976} Gadgetzan
	["{npc:7583} stands in the northern half of {area:976}."] = "",
	-- {npc:7583} Sprinkle · {area:976} Gadgetzan
	["{npc:7583}, in {area:976}"] = "",

	-- Step 8: Fly to Marshal's Refuge from Tanaris
	-- {area:541} Marshal's Refuge · {zone:1446} Tanaris
	["Fly to {area:541} from {zone:1446}"] = "",
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {zone:1449} Un'Goro Crater · {zone:1451} Silithus
	["Fly west from {area:976} to {area:541} in {zone:1449}, the way into {zone:1451}."] = "",

	-- Step 9: Marshal's Refuge: Quixxil
	-- {npc:10977} Quixxil · {area:541} Marshal's Refuge · {zone:1451} Silithus
	["{npc:10977} stands near the tents of {area:541} on your way west to {zone:1451}."] = "",
	-- {npc:10977} Quixxil · {area:541} Marshal's Refuge
	["{npc:10977}, in {area:541}"] = "",

	-- Step 10: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "{area:541}'e uç",
	-- {area:541} Marshal's Refuge · {zone:1449} Un'Goro Crater · {zone:1451} Silithus
	["Fly to {area:541} in {zone:1449}, the way into {zone:1451}."] = "{zone:1451}'a giriş yolu olan {zone:1449} bölgesindeki {area:541}'e uç.",

	-- Step 12: Into Silithus
	-- {zone:1451} Silithus
	["Into {zone:1451}"] = "{zone:1451} bölgesine",
	-- {area:541} Marshal's Refuge · {zone:1451} Silithus
	["Ride west from {area:541} to the crater's north-western pass into {zone:1451}."] = "Binekle {area:541}'den batıya, kraterin {zone:1451}'a açılan kuzeybatı geçidine git.",

	-- Step 13: Layo Starstrike
	-- {npc:13220} Layo Starstrike · {area:3077} Valor's Rest
	["{npc:13220} stands at {area:3077}, where the pass comes out."] = "{npc:13220}, geçidin çıktığı yerde, {area:3077}'te durur.",

	-- Step 16: Cenarion Hold
	-- {area:3425} Cenarion Hold · {npc:15189} Beetix Ficklespragg
	["Ride on west to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Binekle batıya, {area:3425}'a devam et. {npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {npc:15183} Geologist Larksbane
	["{npc:15183}: the tablet fragments come from the Twilight dig"] = "{npc:15183}: tablet parçaları Twilight kazı alanından gelir",
	-- {npc:15306} Bor Wildmane
	["{npc:15306}: his Twilight texts come from the dig"] = "{npc:15306}: Twilight metinleri kazı alanından gelir",

	-- Step 17: Silithus: kill these as you meet them
	-- {zone:1451} Silithus
	["{zone:1451}: kill these as you meet them"] = "{zone:1451}: karşına çıktıkça bunları öldür",
	-- {npc:15185} Brood of Nozdormu · {area:2300} Caverns of Time
	-- plural, as words: Dredge Strikers = {npc:11740} Dredge Striker · Stonelash Scorpids = {npc:11735} Stonelash Scorpid · Sand Skitterers = {npc:11738} Sand Skitterer
	-- was: ["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around.\nCareful: {npc:15185} (62, elite) guard the Caverns of Time's mouth in the south-west, around 21,82: stay out of there."] = "Dredge Strikers kalenin kuzeybatısındaki kumullarda kazı yapar; Stonelash Scorpids ve Sand Skitterers her yerde dolaşır.\nDikkat: {npc:15185} (62, elit), güneybatıda, 21,82 civarında Caverns of Time'ın girişini korur: oraya yaklaşma."
	["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around.\nCareful: {npc:15185} (62, elite) guard the {area:2300}'s mouth in the south-west, around 21,82: stay out of there."] = "",

	-- Step 18: Cenarion Hold
	-- {area:3425} Cenarion Hold · {npc:15189} Beetix Ficklespragg
	["Back to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{area:3425}'a dön. {npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {npc:15189} Beetix Ficklespragg
	["{npc:15189}, upstairs"] = "{npc:15189}, üst katta",

	-- Step 19: Silithus: kill these as you meet them
	-- plural, as words: Dredge Crushers = {npc:11741} Dredge Crusher · Stonelash Pincers = {npc:11736} Stonelash Pincer · Rock Stalkers = {npc:11739} Rock Stalker
	["From the hold, west into the sands: Dredge Crushers dig there; Stonelash Pincers, Flayers and Rock Stalkers hunt the same sands."] = "Kaleden batıya, kumlara git: Dredge Crushers orada kazı yapar; Stonelash Pincers, Flayers ve Rock Stalkers da aynı kumlarda avlanır.",
	-- {npc:11741} Dredge Crusher
	["{npc:11741} walks around here: look inside the circle on the map"] = "{npc:11741} burada dolaşır: haritadaki dairenin içine bak",

	-- Step 20: Cenarion Hold
	-- {npc:15189} Beetix Ficklespragg
	["{npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {npc:15190} Noggle Ficklespragg · {npc:15189} Beetix Ficklespragg
	["{npc:15190}, upstairs beside {npc:15189}"] = "{npc:15190}, üst katta, {npc:15189}'in yanında",
	-- {npc:15181} Commander Mar'alith
	["{npc:15181} (from level 58): Bronzebeard's Encampment comes later, on the way south"] = "{npc:15181} (58. seviyeden itibaren): Bronzebeard's Encampment daha sonra, güneye giderken gelir",

	-- Step 21: Hive'Ashi: kill these as you meet them
	-- {area:2742} Hive'Ashi
	["{area:2742}: kill these as you meet them"] = "{area:2742}: karşına çıktıkça bunları öldür",
	-- {item:20404} Encrypted Twilight Text · {npc:15306} Bor Wildmane · {npc:15194} Hermit Ortell · {area:2742} Hive'Ashi · {quest:8308} Brann Bronzebeard's Lost Letter
	-- plural, as words: Dust Stormers = {npc:11744} Dust Stormer · Desert Rumblers = {npc:11746} Desert Rumbler · Twilight Avengers = {npc:11880} Twilight Avenger · Twilight Flamereavers = {npc:15201} Twilight Flamereaver
	["The Twilight's Hammer dig fills the north-west corner: tablet fragments lie on the ground and the Dust Stormers and Desert Rumblers carry them too. Every cultist can drop an {item:20404}: keep twenty, ten for {npc:15306} and ten for {npc:15194} later.\nCareful: take the texts from the Twilight Avengers and Geolords; leave the Twilight Flamereavers (60) and stay out of the hive's mouth, where the {area:2742} elites (59-60) wait.\nThe {area:2742} silithids sometimes drop {quest:8308}: keep it for Bronzebeard's Encampment in the south."] = "Twilight's Hammer kazı alanı kuzeybatı köşeyi kaplar: tablet parçaları yerde durur, Dust Stormers ve Desert Rumblers da onları taşır. Her tarikatçı {item:20404} düşürebilir: 20 tane sakla; 10'u {npc:15306} için, 10'u da daha sonra {npc:15194} için.\nDikkat: metinleri Twilight Avengers ve Geolords yaratıklarından topla; Twilight Flamereavers (60) yaratıklarını rahat bırak ve {area:2742} elitlerinin (59-60) beklediği kovan ağzından uzak dur.\n{area:2742} silithidleri bazen {quest:8308} düşürür: güneydeki Bronzebeard's Encampment için elinde tut.",
	["Twilight's Hammer cultists"] = "Twilight's Hammer tarikatçıları",
	-- plural, as words: Twilight Tablet Fragments = {item:20378} Twilight Tablet Fragment
	["Twilight Tablet Fragments"] = "Twilight Tablet Fragments",
	-- {quest:8323} True Believers
	["Ten more for {quest:8323}"] = "{quest:8323} için 10 tane daha",

	-- Step 23: Southwind Village
	["The tortured druids and sentinels haunt the ruined village east of the hold."] = "İşkence görmüş druidler ve nöbetçiler kalenin doğusundaki yıkık köyde dolaşır.",

	-- Step 24: Layo Starstrike
	-- {npc:13220} Layo Starstrike · {area:3077} Valor's Rest
	["Ride north-east to {npc:13220} at {area:3077}."] = "Binekle kuzeydoğuya, {area:3077}'teki {npc:13220} yanına git.",

	-- Step 25: The Hive'Ashi tower
	-- {area:2742} Hive'Ashi
	["The {area:2742} tower"] = "{area:2742} kulesi",
	-- {area:2742} Hive'Ashi · {area:2738} Southwind Village
	["Ride back south-west to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "Binekle güneybatıya, {area:2738} köyündeki {area:2742} kulesine dön; kuleye tırman ve kabuklu nesne için ortaya çıkan pusucuları öldür.",

	-- Step 26: Layo Starstrike
	-- {quest:6844} Umber, Archivist · {area:2361} Nighthaven · {area:493} Moonglade
	["{quest:6844}: for {area:2361}, {area:493} at the end of this guide"] = "",

	-- Step 27: Hermit Ortell
	-- {area:2738} Southwind Village
	["The hermit hides among the rocks south-east of {area:2738}."] = "Münzevi, {area:2738} köyünün güneydoğusundaki kayaların arasında saklanır.",
	["Below ground"] = "Yer altında",

	-- Step 28: Bronzebeard's Encampment
	["Bronzebeard's Encampment"] = "Bronzebeard's Encampment",
	-- {npc:15171} Frankal Stonebridge · {npc:15170} Rutgar Glyphshaper · {npc:15190} Noggle Ficklespragg
	["Ride south-west to the dwarves' camp near the southern mountains and question {npc:15171} and {npc:15170}. {npc:15190}'s satchel lies in the sand south-east of the camp, where Deathclasp, an elite scorpid, patrols: grab it while he is away."] = "Binekle güneybatıya, güney dağlarının yakınındaki cüce kampına git ve {npc:15171} ve {npc:15170} ile konuş. {npc:15190}'in çantası kampın güneydoğusundaki kumlarda durur; orada elit bir akrep olan Deathclasp devriye gezer: o uzaktayken çantayı kap.",

	-- Step 29: Brann Bronzebeard's Lost Letter
	-- {area:2742} Hive'Ashi · {npc:15170} Rutgar Glyphshaper
	["From a {area:2742} silithid: for {npc:15170} at Bronzebeard's Encampment"] = "Bir {area:2742} silithidinden: Bronzebeard's Encampment'teki {npc:15170} için",

	-- Step 31: The Twilight Post
	-- {area:3098} Twilight Post
	["The {area:3098}"] = "{area:3098}",
	-- {npc:11803} Twilight Keeper Exeter
	["Careful: the Twilight Keepers are level 60: clear the cultists around each one first and fight the keeper at full health.\n{npc:11803} holds the cultists' camp in the far south-west."] = "Dikkat: Twilight Keepers 60. seviyededir: önce her birinin etrafındaki tarikatçıları temizle, sonra Keeper'la canın tam doluyken dövüş.\n{npc:11803}, en güneybatıdaki tarikatçı kampını tutar.",

	-- Step 32: Twilight Keeper Mayna
	["Ride north along the west side to Mayna's small camp.\nCareful: Mayna is level 60: clear her camp first and fight her at full health."] = "Batı kenarı boyunca kuzeye, Mayna'nın küçük kampına git.\nDikkat: Mayna 60. seviyededir: önce kampını temizle ve onunla canın tam doluyken dövüş.",

	-- Step 33: Twilight Keeper Havunth
	-- {area:3425} Cenarion Hold
	["Havunth's camp sits just west of {area:3425}.\nCareful: Havunth is level 60: clear his camp first and fight him at full health."] = "Havunth'un kampı {area:3425}'un hemen batısındadır.\nDikkat: Havunth 60. seviyededir: önce kampını temizle ve onunla canın tam doluyken dövüş.",

	-- Step 34: Hermit Ortell
	["Ride back south-east to the hermit."] = "Binekle güneydoğuya, münzeviye dön.",
	["Hand him the ten texts you kept"] = "Sakladığın 10 metni ona ver",

	-- Step 35: Cenarion Hold
	-- {npc:15190} Noggle Ficklespragg
	["{npc:15190} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15190} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 36: Fly to Everlook: Umi Rumplesnicker
	-- {area:2255} Everlook · {npc:10305} Umi Rumplesnicker
	["Fly to {area:2255}: {npc:10305}"] = "",
	-- {area:2255} Everlook · {area:493} Moonglade · {item:12928} Umi's Mechanical Yeti
	["Hop north to {area:2255} on your way to {area:493} to return {item:12928}."] = "",

	-- Step 38: Fly to Moonglade
	-- {area:493} Moonglade
	["Fly to {area:493}"] = "{area:493}'e uç",
	-- {area:493} Moonglade · {zone:1457} Darnassus
	["Fly north to {area:493}, then hop to {zone:1457} for your final deliveries past 60."] = "",

	-- Step 39: Nighthaven
	-- {npc:11939} Umber · {area:2361} Nighthaven · {npc:11801} Rabine Saturna
	["{npc:11939} stands near the south side of {area:2361} and {npc:11801} stands in the village to the east."] = "",

	-- Step 40: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "{area:702}'e uç",

	-- Step 42: Erelas Ambersky
	-- {quest:4902} Wildkin of Elune · {npc:3516} Arch Druid Fandral Staghelm · {zone:1457} Darnassus
	["{quest:4902}: for {npc:3516} in {zone:1457}"] = "",

	-- Step 46: Arch Druid Fandral Staghelm
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "{npc:3516}, üst katta",

	-- Step 47: Level 60
	["Level 60"] = "60. seviye",
	-- {area:3425} Cenarion Hold · {area:2057} Scholomance · {area:2279} Stratholme · {area:3197} Chillwind Camp · {area:2268} Light's Hope Chapel · {zone:1451} Silithus
	-- plural, as words: Twilight Avengers = {npc:11880} Twilight Avenger · Stonelash Flayers = {npc:11737} Stonelash Flayer · Rock Stalkers = {npc:11739} Rock Stalker
	["{area:3425}'s last hand-ins can leave a player who followed only this route short of 60 (up to about a level for the slowest; most players less).\nWith a group: run the {area:2057} dungeon or the {area:2279} dungeon, in the Plaguelands by {area:3197} and {area:2268}.\nAlone: the Twilight's Hammer camps of {zone:1451}'s north-west (Twilight Avengers 57-59 and Geolords 58-60; leave the Flamereavers, 60) and the Stonelash Flayers and Rock Stalkers (57-59) around {area:3425} are at your level. {area:3425}'s repeatable quests open only at 60."] = "Yalnızca bu rotayı izlediysen {area:3425}'daki son teslimlerden sonra 60'a biraz eksik kalabilirsin (en yavaş oyuncularda yaklaşık bir seviye, çoğunda daha az).\nGrupla: Plaguelands'de, {area:3197} ve {area:2268} yakınındaki {area:2057} ya da {area:2279} zindanına gir.\nTek başına: {zone:1451} bölgesinin kuzeybatısındaki Twilight's Hammer kampları (Twilight Avengers 57-59 ve Geolords 58-60; Flamereavers (60) yaratıklarını rahat bırak) ve {area:3425} çevresindeki Stonelash Flayers ile Rock Stalkers (57-59) senin seviyendedir. {area:3425}'un tekrarlanabilir görevleri ancak 60. seviyede açılır.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around.\nCareful: {npc:15185} (62, elite) guard the Caverns of Time's mouth in the south-west, around 21,82: stay out of there."] = "Dredge Strikers kalenin kuzeybatısındaki kumullarda kazı yapar; Stonelash Scorpids ve Sand Skitterers her yerde dolaşır.\nDikkat: {npc:15185} (62, elit), güneybatıda, 21,82 civarında Caverns of Time'ın girişini korur: oraya yaklaşma.",
	-- ["The Ice Thistle yetis (53-57) in the hills east of {area:2255} carry the {item:258323}: take it from the ones at the edge of the hills."] = "{area:2255}'un doğusundaki tepelerde dolaşan Ice Thistle yetileri (53-57) {item:258323} taşır: tepelerin kenarındakilerden al.",
	-- ["{npc:13220}'s next task goes to {zone:1450}: skip it."] = "{npc:13220} sıradaki görevinde seni {zone:1450} bölgesine gönderir: atla.",
	-- ["{zone:1451}: {area:3425}'s quests, to 60."] = "{zone:1451}: {area:3425} görevleri, 60. seviyeye kadar.",
}
