-- Chinese (simplified) (zhCN): the guide forever/alliance/30-40/06b-desolace (forever/alliance/30-40/06b-desolace.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1443} Desolace
	["Kodo bones, demons and lost treasure in south {zone:1443}."] = "{zone:1443}南部的科多骨头、恶魔和失落的宝藏。",
	["Short: about one level of quests"] = "较短：约一级的任务量",
	-- {zone:1434} Stranglethorn Vale
	["Then on to {zone:1434}"] = "然后前往{zone:1434}",
	["Stays on the main route"] = "位于主线路线上",
	["A long trip out to Kalimdor"] = "远赴卡利姆多的长途旅程",

	-- Step 1: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "飞往{area:150}",

	-- Step 3: Theramore flight master
	["Theramore flight master"] = "塞拉摩飞行管理员",
	-- {area:514} Foothold Citadel
	["Off the boat, walk up the pier to Baldruc, the flight master by the gate of {area:514}."] = "下船后沿码头走到{area:514}大门旁的飞行管理员巴德拉克处。",

	-- Step 4: Nijel's Point
	-- {npc:5638} Kreldig Ungor · {zone:1443} Desolace · {npc:11863} Azore Aldamort
	["{npc:5638}, if the first {zone:1443} visit didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}，如果第一次来{zone:1443}时没有接：沉船就在{npc:11863}的塔下方",
	-- {npc:5396} Captain Pentigast · {zone:1443} Desolace
	["{npc:5396}, if the first {zone:1443} visit didn't give it"] = "{npc:5396}，如果第一次来{zone:1443}时没有给",

	-- Step 5: Azore Aldamort
	-- {npc:11863} Azore Aldamort · {area:2405} Ethel Rethor · {zone:1443} Desolace
	["{npc:11863}'s tower stands on the hill at the ruins of {area:2405}, west across the north of {zone:1443}."] = "{npc:11863}的塔楼位于{area:2405}废墟的山上，横穿{zone:1443}北部向西。",
	-- {npc:11863} Azore Aldamort · {zone:1443} Desolace
	["{npc:11863}, if the first {zone:1443} visit didn't take the sceptre back to him"] = "{npc:11863}，如果第一次来{zone:1443}时没有把权杖交还给他",

	-- Step 6: Azore Aldamort
	-- {zone:1443} Desolace · {area:2405} Ethel Rethor · {npc:11863} Azore Aldamort
	-- was: ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "沿道路向西穿过{zone:1443}北部，前往{area:2405}的废墟。{npc:11863}的塔就在那里的山丘上，在前往沉船的路上。"
	["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the coast."] = "",
	-- {npc:11863} Azore Aldamort · {quest:93464} The Visiting Mage · {zone:1435} Swamp of Sorrows
	["{npc:11863}: {quest:93464}, from Magtoor in the {zone:1435}"] = "{npc:11863}：{quest:93464}，来自{zone:1435}的玛格图尔",
	-- {npc:11863} Azore Aldamort · {zone:1443} Desolace
	["{npc:11863}, if the first {zone:1443} visit didn't give it"] = "{npc:11863}，如果第一次来{zone:1443}时没有给",

	-- Step 7: Karnitol's Chest
	-- {npc:11863} Azore Aldamort
	["The wrecked ship's chest lies just south-west of {npc:11863}'s tower."] = "沉船的箱子就在{npc:11863}的塔西南方不远处。",

	-- Step 8: Claim Rackmore's Treasure!
	-- {object:177787} Rackmore's Log · {object:35251} Karnitol's Chest · {zone:1443} Desolace
	["{object:177787} lies beside {object:35251}, if you didn't take it on your first {zone:1443} visit. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "如果第一次来{zone:1443}时没有拿，{object:177787}在{object:35251}旁边。他的银钥匙由沉船周围的干钳蟹掉落；金钥匙则来自西北海岸的滑刃纳迦，下一步就去。",
	-- {object:177787} Rackmore's Log · {zone:1443} Desolace
	["{object:177787}, if the first {zone:1443} visit didn't take it"] = "{object:177787}，如果第一次来{zone:1443}时没有接",
	["Underwater"] = "在水下",

	-- Step 9: Sar'theris Strand: kill these as you meet them
	-- {area:598} Sar'theris Strand
	["{area:598}: kill these as you meet them"] = "{area:598}：遇到就杀",
	-- {npc:11863} Azore Aldamort · {area:2406} Ranazjar Isle · {item:15766} Gem of the Serpent · {object:177673} Serpent Statue · {npc:12369} Lord Kragaru · {quest:6027} Book of the Ancients
	-- was: ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches, most of them underwater ({spell:131} helps): take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "滑刃纳迦控制着{npc:11863}塔北面的西北海岸，在岸上和水里都有。卡尼托的背包会不时被他们的滑刃潮行者和滑刃海巫掉落，大多在水下（{spell:131}有帮助）：出了就拿，可选的。任何纳迦都可能掉落拉克摩尔的金钥匙。游到远处北端的{area:2406}，对{object:177673}使用{item:15766}：{npc:12369}（38级）现身；杀掉他以完成{quest:6027}。"
	["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches: take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "",
	-- {item:6245} Karnitol's Satchel
	["{item:6245}, from Slitherblade Sea Witches and Tidehunters"] = "",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the Slitherblade naga"] = "{item:15881}，击杀滑刃纳迦获取",
	-- {item:15766} Gem of the Serpent · {object:177673} Serpent Statue
	["{item:15766}, on the {object:177673}"] = "{item:15766}，对{object:177673}使用",

	-- Step 10: Rackmore's Chest
	-- {object:177673} Serpent Statue
	["Rackmore's chest lies just south-east of the {object:177673}."] = "拉克摩尔的箱子就在{object:177673}东南方不远处。",

	-- Step 12: Bibbly F'utzbuckle
	-- {area:2407} Kormek's Hut
	["Follow the road south to {area:2407}."] = "沿道路向南前往{area:2407}。",
	-- {npc:11438} Bibbly F'utzbuckle · {zone:1443} Desolace
	["{npc:11438}, if the first {zone:1443} visit didn't give it"] = "{npc:11438}，如果第一次来{zone:1443}时没有给",

	-- Step 13: Maraudine centaurs
	["Maraudine centaurs"] = "玛洛迪半人马",
	-- {area:607} Valley of Spears · {npc:11863} Azore Aldamort
	["The Maraudine centaurs hold the {area:607} south-west of {npc:11863}'s tower; every kind drops the totems."] = "",

	-- Step 14: Melizza Brimbuzzle
	-- {npc:11863} Azore Aldamort · {area:607} Valley of Spears · {npc:12277} Melizza Brimbuzzle · {area:596} Kodo Graveyard
	-- was: ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277}被关在墓地以西的半人马营地里。救出她，在走出去的路上保护她；她会停在墓地旁。\n小心：护送途中会有六个半人马来袭，而且无法提前清理：它们只在护送时出现，并且会一起上。玩家记录中，接过此任务的30人里有14人至少失败过一次。带个朋友，如果你是单人就跳过。开始前清掉路上的普通半人马会有帮助。"
	["Head south from {npc:11863}'s tower into the {area:607}: {npc:12277} is held in the centaur camp west of the {area:596}. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "",
	-- {npc:12277} Melizza Brimbuzzle
	["escort {npc:12277} back toward the graveyard"] = "护送{npc:12277}返回墓地方向",

	-- Step 15: Kodo Graveyard
	-- {npc:6019} Hornizz Brimbuzzle · {area:596} Kodo Graveyard · {npc:12277} Melizza Brimbuzzle · {object:176751} Kodo Bones
	-- was: ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons.\nCareful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass."] = "{npc:6019}站在{area:596}的边缘、{area:2407}西南方；{object:176751}散落在骸骨堆里。\n注意：部落的勇士雷克萨（62，精英）带着他的熊米沙，沿着墓地旁的路巡逻，见到联盟玩家就会攻击：他经过时离路远一点，让他过去。"
	["{npc:6019} stands at the edge of the {area:596}, east of where {npc:12277} stops; {object:176751} lie among the skeletons.\nCareful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass."] = "",

	-- Step 16: Flesh Picker
	-- {npc:217590} Flesh Picker · {area:596} Kodo Graveyard · {npc:217412} Amaryllis Webb · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	["A {npc:217590} crawls about the {area:596}: open {npc:217412}'s {item:213565} and use its {item:213562} on one. Don't kill it."] = "{npc:217590}在{area:596}爬行：打开{npc:217412}的{item:213565}，对其中一只使用里面的{item:213562}。不要杀死它。",
	-- {item:213562} Bug Catching Net · {npc:217590} Flesh Picker · {item:213567} Flesh Picker Specimen
	["{item:213562}, on a {npc:217590}: the {item:213567}"] = "{item:213562}，用在{npc:217590}上：{item:213567}",

	-- Step 18: Hornizz Brimbuzzle
	-- {quest:6134} Ghost-o-plasm Round Up · {area:2657} Valley of Bones
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre · Magram Necrokhans = {npc:253274} Magram Necrokhan
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:6134}'s magnets draw the Magrami Spectres a few yards from the Magram Necrokhans and Corpsefeeders (45, elite) in the {area:2657}. Skip it if you are alone."] = "这些是精英怪：建议组队，找人一起做。{quest:6134}的磁铁能把{area:2657}里的玛格拉姆幽灵从玛格拉姆亡灵可汗和食尸者（45级，精英）身边吸引几码出来。如果你是单人，就跳过它。",

	-- Step 19: Gelkis Village
	-- {area:606} Gelkis Village · {area:602} Mannoroc Coven · {npc:5397} Uthek the Wise · {zone:1443} Desolace
	-- plural, as words: Crude Charms = {item:6079} Crude Charm
	["South-west to {area:606} on the way to {area:602}: {npc:5397} takes the Crude Charms from the first {zone:1443} visit."] = "",

	-- Step 20: Mannoroc Coven
	-- {area:602} Mannoroc Coven · {item:6252} Doomwarder Blood · {npc:5760} Lord Azrethoc
	-- plural, as words: Mana Eaters = {npc:4678} Mana Eater · Mage Hunters = {npc:4681} Mage Hunter · Felhound Brains = {item:6250} Felhound Brain · Nether Maidens = {npc:4679} Nether Maiden · Nether Wings = {item:6251} Nether Wing · Doomwarder Captains = {npc:4680} Doomwarder Captain
	["Head south-east into the {area:602}: Mana Eaters (37-38) and Mage Hunters (38-39) on its north edge drop Felhound Brains, Nether Maidens (37-38) on its north-west side drop Nether Wings, and Doomwarder Captains (38) at its south end drop {item:6252}.\nCareful: Nether Sorceresses (39-40) stand beside the Doomwarder Captains, and {npc:5760}, a level 40 elite, walks the coven's middle among the Mage Hunters: pull mobs out to you. Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "",
	-- {item:6250} Felhound Brain
	-- plural, as words: Mana Eaters = {npc:4678} Mana Eater · Mage Hunters = {npc:4681} Mage Hunter
	["{item:6250}, from the Mana Eaters and Mage Hunters"] = "",
	-- {item:6251} Nether Wing
	-- plural, as words: Nether Maidens = {npc:4679} Nether Maiden
	["{item:6251}, from the Nether Maidens"] = "{item:6251}，击杀地狱魔女获取",
	-- {item:6252} Doomwarder Blood
	-- plural, as words: Doomwarder Captains = {npc:4680} Doomwarder Captain
	["{item:6252}, from the Doomwarder Captains"] = "{item:6252}，击杀末日看守队长获取",

	-- Step 21: Level 38.60
	["Level 38.60"] = "",
	-- {area:2657} Valley of Bones · {area:1316} Razorfen Downs
	-- plural, as words: Mana Eaters = {npc:4678} Mana Eater
	["Short of 38.60 before the {area:2657}? Top up on the Mana Eaters (37-38) along the Coven's north edge until level 38.60. Or, with a group, run the {area:1316} dungeon instead."] = "",
	-- {npc:4678} Mana Eater
	["grind on {npc:4678}"] = "",

	-- Step 22: The Valley of Bones
	-- {area:2657} Valley of Bones
	["The {area:2657}"] = "{area:2657}",
	-- {area:2657} Valley of Bones
	-- plural, as words: Undead Ravagers = {npc:11561} Undead Ravager · Magram Necrokhans = {npc:253274} Magram Necrokhan · Magram Necromancers = {npc:253272} Magram Necromancer
	-- was: ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven: the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them."] = "亡灵劫掠者在玛格拉姆村庄南边、集会所东边的白骨荒地游荡：箭头会指向它们的西缘。小心：玛格拉姆死灵可汗和玛格拉姆食尸者（45级，精英）在更东边的白骨荒地上走动，还有玛格拉姆死灵法师（42级）：把劫掠者引到你身边，远离它们。"
	["East from the south end of the Coven into the {area:2657}: Undead Ravagers roam the bone fields south of the Magram village, and the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them."] = "",

	-- Step 23: The ghost magnets
	["The ghost magnets"] = "幽灵磁铁",
	-- {item:15848} Crate of Ghost Magnets
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre
	["Use the {item:15848} at its arrow, on the fields' eastern side, to draw the Magrami Spectres; the Necrokhans and Corpsefeeders (45, elite) walk close by: keep the group together."] = "在荒地东侧的箭头处使用{item:15848}，引来玛格拉姆鬼魂；死灵可汗和食尸者（45级，精英）就在附近走动：保持小队在一起。",

	-- Step 26: Nijel's Point
	-- {area:608} Nijel's Point · {npc:5396} Captain Pentigast · {npc:5638} Kreldig Ungor · {npc:1182} Brother Anton
	["Return to {area:608} (your Hearthstone is bound here): {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "",
	-- {npc:5637} Roetten Stonehammer · {zone:1455} Ironforge
	["for {npc:5637} in {zone:1455}: keep it"] = "交给{zone:1455}的{npc:5637}：先留着",
	-- {npc:3980} Raleigh the Devout · {area:271} Southshore
	["for {npc:3980} in {area:271}: keep it"] = "交给{area:271}的{npc:3980}：先留着",

	-- Step 27: Fly to Theramore
	["Fly to Theramore"] = "飞往塞拉摩岛",
	["The next guide starts in Theramore."] = "下一份指南从塞拉摩岛开始。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {npc:217590} crawls about the {area:596}: catch one with the tool from {npc:217412}'s {item:213565}."] = "{area:596}一带有{npc:217590}爬行：用{npc:217412}的{item:213565}中的工具捕捉一只。",
	-- ["Back at the coven on the way west: the Mana Eaters (37-38) on its north edge and the Mage Hunters (38-39) further in drop the brains. {npc:5760} (40, elite) walks among the Mage Hunters: pull them out to you."] = "向西返回途中再到集会所：北缘的噬法魔犬（37-38级）和更深处的法师猎手（38-39级）掉落脑子。{npc:5760}（40级，精英）在法师猎手之间走动：把它们引出来打。",
	-- ["Follow the road north to {area:608}: {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "沿道路向北前往{area:608}：{npc:5396}站在南端，{npc:5638}在中间，{npc:1182}在北边。",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "沿道路向西穿过{zone:1443}北部，前往{area:2405}的废墟。{npc:11863}的塔就在那里的山丘上，在前往沉船的路上。",
	-- ["The Maraudine centaurs hold the {area:607} west of the graveyard; every kind drops the totems."] = "玛洛迪半人马占据着墓地西边的{area:607}；每种半人马都会掉落图腾。",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches, most of them underwater ({spell:131} helps): take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "滑刃纳迦控制着{npc:11863}塔北面的西北海岸，在岸上和水里都有。卡尼托的背包会不时被他们的滑刃潮行者和滑刃海巫掉落，大多在水下（{spell:131}有帮助）：出了就拿，可选的。任何纳迦都可能掉落拉克摩尔的金钥匙。游到远处北端的{area:2406}，对{object:177673}使用{item:15766}：{npc:12369}（38级）现身；杀掉他以完成{quest:6027}。",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it, and any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "滑刃纳迦占据着{npc:11863}的塔北边的西北海岸；卡尼托的挎包就在近海的海底，任何纳迦都可能掉落拉克摩尔的金钥匙。游到最北端外的{area:2406}，对{object:177673}使用{item:15766}：{npc:12369}（38级）会出现；杀死他获得{quest:6027}。",
	-- ["The demons gather at the {area:602} in southern {zone:1443}. Nether Maidens (37-38) hold its north-west side and drop the wings; Doomwarder Captains (38) stand at the south end and drop the blood.\nCareful: Nether Sorceresses (39-40) stand beside the Doomwarder Captains, and {npc:5760}, a level 40 elite, walks the coven's middle: pull the captains away from them. Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "恶魔聚集在{zone:1443}南部的{area:602}。地狱魔女（37-38级）占据其西北侧，掉落翅膀；末日看守队长（38级）站在南端，掉落血液。\n小心：地狱女巫（39-40级）站在末日看守队长旁边，40级精英{npc:5760}在集会所中部走动：把队长引离它们。这里大多数怪物会沿路线巡逻，很容易多引到怪。",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit.\nCareful: Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "恶魔聚集在{zone:1443}南部的{area:602}：坑边有地狱犬（噬法魔犬、法师猎手和灵能猎犬）、虚空少女和虚空姐妹，以及末日守卫队长。\n小心：这里的大多数怪物都会沿路线巡逻，很容易引来额外的怪。",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven: the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them."] = "亡灵劫掠者在玛格拉姆村庄南边、集会所东边的白骨荒地游荡：箭头会指向它们的西缘。小心：玛格拉姆死灵可汗和玛格拉姆食尸者（45级，精英）在更东边的白骨荒地上走动，还有玛格拉姆死灵法师（42级）：把劫掠者引到你身边，远离它们。",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven: the arrow leads to their western edge. Then use the {item:15848} at its arrow, on the fields' eastern side, to draw the Magrami Spectres. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields between the two arrows, with Magram Necromancers (42): pull the Ravagers and the spectres to you, away from them."] = "亡灵劫掠者在玛格拉姆村庄南边、集会所东边的白骨荒地游荡：箭头会指向它们的西缘。然后在荒地东侧的另一个箭头处使用{item:15848}，引来玛格拉姆鬼魂。小心：玛格拉姆死灵可汗和玛格拉姆食尸者（45级，精英）在两个箭头之间的白骨荒地上走动，还有玛格拉姆死灵法师（42级）：把劫掠者和鬼魂引到你身边，远离它们。",
	-- ["{area:144} flight master"] = "{area:144}的飞行管理员",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: The scripted groups are linked and only appear during the escort, so you cannot clear them in advance or pull them one at a time. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277}被关在墓地西边的半人马营地；救出她，在离开途中保护她的安全；她会在墓地旁停下。\n小心：脚本刷出的敌群会一起行动，而且仅在护送期间出现，因此无法提前清理，也无法逐个引出。开始前先清理路上的普通半人马仍有帮助。",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277}被关在墓地以西的半人马营地里。救出她，在走出去的路上保护她；她会停在墓地旁。\n小心：护送途中会有六个半人马来袭，而且无法提前清理：它们只在护送时出现，并且会一起上。玩家记录中，接过此任务的30人里有14人至少失败过一次。带个朋友，如果你是单人就跳过。开始前清掉路上的普通半人马会有帮助。",
	-- ["{npc:5396}, if 30-40/02 didn't give it"] = "{npc:5396}，如果30-40/02没有接到",
	-- ["{npc:5638}, if 30-40/02 didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}，如果30-40/02没有交还：沉船就在{npc:11863}的塔下方",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons."] = "{npc:6019}站在{area:596}边缘，{area:2407}西南方；{object:176751}散落在骨架之间。",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons.\nCareful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass."] = "{npc:6019}站在{area:596}的边缘、{area:2407}西南方；{object:176751}散落在骸骨堆里。\n注意：部落的勇士雷克萨（62，精英）带着他的熊米沙，沿着墓地旁的路巡逻，见到联盟玩家就会攻击：他经过时离路远一点，让他过去。",
	-- ["{object:177787} lies beside {object:35251}. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "{object:177787}在{object:35251}旁边。他的银钥匙由沉船周围的干钳蟹掉落；金钥匙则来自西北海岸的滑刃纳迦，下一步就去。",
	-- ["{object:177787}, if 30-40/02 didn't take it"] = "{object:177787}，如果30-40/02没有拿",
}
