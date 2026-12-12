-- Chinese (simplified) (zhCN): the guide forever/alliance/30-40/03-ashenvale (forever/alliance/30-40/03-ashenvale.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Tram to Ironforge
	-- {zone:1455} Ironforge
	["Tram to {zone:1455}"] = "",

	-- Step 2: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "飞往{area:150}",

	-- Step 3: Red Jack Flint
	-- {npc:4455} Red Jack Flint · {area:2103} Menethil Keep
	["{npc:4455} stands by {area:2103}'s door, just north of the flight master."] = "{npc:4455}站在{area:2103}门口，就在飞行管理员北边。",
	-- {quest:1132} Fiora Longears
	["For {quest:1132} in Theramore's inn, where this guide's boat goes"] = "用于塞拉摩旅店的{quest:1132}，本指南的船会开往那里",

	-- Step 4: Glorin Steelbrow
	-- {npc:1217} Glorin Steelbrow · {area:2104} Deepwater Tavern · {npc:4963} Mikhail · {npc:5082} Vincent Hyal
	["{npc:1217} stands in the {area:2104}, south of the keep, where {npc:4963} and {npc:5082} wait too."] = "{npc:1217}站在城堡南边的{area:2104}里，{npc:4963}和{npc:5082}也在那里等候。",
	["Inside"] = "在里面",

	-- Step 5: Waterlogged Chest
	["The wreck of the Flying Osprey lies in the shallows south of the keep."] = "飞翔鱼鹰号的残骸在城堡南侧浅水区。",

	-- Step 6: Lightforge Ingots
	-- plural, as words: Lightforge Ingots = {item:2702} Lightforge Ingot
	["Lightforge Ingots"] = "{item:2702}",
	["The Bluegill murlocs on the beach south-west of Menethil carry the ingots."] = "米奈希尔港西南方海滩上的蓝腮鱼人带着锭。",
	-- {item:2702} Lightforge Ingot
	["{item:2702}; underwater"] = "{item:2702}：在水下",

	-- Step 7: Glorin Steelbrow
	-- {npc:1416} Grimand Elmore · {zone:1453} Stormwind · {zone:1417} Arathi Highlands
	["For {npc:1416} in {zone:1453}, on the {zone:1417} guide's {zone:1453} stop"] = "",

	-- Step 8: Deepwater Tavern
	-- {quest:1248} The Missing Diplomat · {npc:4963} Mikhail
	["Tapoke Jahn (34) slips out of the tavern once you take {quest:1248}: stay close behind him. He turns on you outside, a friend joins him, and he gives up once badly hurt. If you lose him the quest fails: abandon it and take it again from {npc:4963}."] = "接取{quest:1248}后，“干柴”塔伯克·贾恩（34级）会溜出酒馆：紧跟着他。他会在屋外攻击你，并有一名同伙加入；重伤后他会投降。跟丢就会导致任务失败：放弃任务，再向{npc:4963}重新接取。",

	-- Step 10: Theramore
	["Theramore"] = "塞拉摩",
	-- {area:514} Foothold Citadel · {npc:5083} Clerk Lendry · {npc:4964} Commander Samaul
	["The flight master stands by the gate of {area:514}; {npc:5083} and {npc:4964} are inside the citadel."] = "飞行管理员站在{area:514}大门旁；{npc:5083}和{npc:4964}在城堡里。",
	-- {npc:5083} Clerk Lendry
	["{npc:5083}, on the top floor"] = "{npc:5083}，位于最顶层",
	-- {npc:4964} Commander Samaul
	["{npc:4964}, on the top floor"] = "{npc:4964}，位于最顶层",
	-- {npc:4964} Commander Samaul · {area:503} Sentry Point
	["{npc:4964}: {area:503} is the watchtower on the road west, next"] = "{npc:4964}：{area:503}是西边路上的瞭望塔，下一个目标",
	-- {quest:1132} Fiora Longears
	["{quest:1132}, inside the inn in the north of town"] = "{quest:1132}，在镇子北部的旅店里",
	-- {npc:4456} Fiora Longears · {area:415} Astranaar
	["{npc:4456}'s next errand goes to {area:415}, off this route: leave it."] = "{npc:4456}的后续差事要去{area:415}，不在本路线内：跳过。",
	-- {quest:1132} Fiora Longears · {zone:1441} Thousand Needles
	["{quest:1132}: the wyverns are in {zone:1441}, later in this guide"] = "{quest:1132}：双足飞龙在{zone:1441}，本指南稍后会去",

	-- Step 11: Sentry Point
	-- {area:503} Sentry Point · {area:403} Shady Rest Inn · {npc:4967} Archmage Tervosh
	["Follow the road north-west out of Theramore to the watchtower at {area:503}, where the road to the {area:403} turns west. Look around the tower: {npc:4967} appears at its foot, and you hand the quest in to him there."] = "从塞拉摩沿路向西北出城，到{area:503}的瞭望塔，那里有向西去{area:403}的岔路。环顾塔周：{npc:4967}会出现在塔脚下，就在那里把任务交给他。",
	-- {npc:4967} Archmage Tervosh
	["{npc:4967}, at the foot of the tower"] = "{npc:4967}，在塔脚下",
	-- {npc:4967} Archmage Tervosh · {npc:4966} Private Hendel · {area:504} North Point Tower · {zone:1445} Dustwallow Marsh
	["{npc:4967}: {npc:4966} holds {area:504}, for the {zone:1445} visit at 39"] = "{npc:4967}：{npc:4966}守着{area:504}，留给 39 级那次{zone:1445}之行",
	-- {npc:4966} Private Hendel · {zone:1445} Dustwallow Marsh
	["Take Tervosh's next errand now: he stands here only right after the hand-in. {npc:4966} waits for the next {zone:1445} visit, at about 39."] = "现在就接特沃什的下一件差事：他只在交完任务后短暂站在这里。{npc:4966}要等下一次{zone:1445}之行，大约 39 级。",

	-- Step 12: The Shady Rest Inn
	-- {zone:1413} Barrens
	["Follow the road west to the burned inn on the road toward the {zone:1413}: the black shield and Reethe's guard badge lie in the ashes and the hoofprints are in the mud beside the inn."] = "沿路向西，前往通往{zone:1413}的路上那家被烧毁的旅店：黑色盾牌和雷瑟的卫兵徽章在灰烬里，马蹄印在旅店旁的泥地上。",
	-- {object:21042} Theramore Guard Badge
	["{object:21042}: for Captain Vimes, on the way back through Theramore"] = "{object:21042}：回去路过塞拉摩时交给盖兰·维米斯队长",

	-- Step 13: Into Barrens
	-- {zone:1413} Barrens
	["Into {zone:1413}"] = "进入{zone:1413}",

	-- Step 14: Takar the Seer
	-- {zone:1413} Barrens · {npc:6244} Takar the Seer · {area:378} Camp Taurajo
	["On the road south through the {zone:1413}, {npc:6244} camps east of the road, north-east of {area:378}; come in from the east and keep clear of the Horde guards."] = "沿着穿过{zone:1413}向南的道路，{npc:6244}在道路东边、{area:378}东北方扎营；从东边接近，避开部落守卫。",
	-- {quest:1738} Heartswood · {zone:1440} Ashenvale · {zone:1443} Desolace
	["{quest:1738}: in {zone:1440}, on the way to {zone:1443}"] = "{quest:1738}：在{zone:1440}，前往{zone:1443}的路上",
	-- {quest:65602} What Is Love? · {item:190309} Wooden Figurine · {quest:1738} Heartswood
	["{quest:65602}: the incubus, beside the succubus; the {item:190309} is near the {quest:1738}"] = "{quest:65602}：夜魔，在魅魔旁边；{item:190309}在{quest:1738}附近",

	-- Step 15: Myriam Moonsinger
	-- {npc:12866} Myriam Moonsinger · {area:1316} Razorfen Downs · {area:485} Great Lift
	-- plural, as words: Razorfen Battleguards = {npc:7873} Razorfen Battleguard · Death's Head Cultists = {npc:7872} Death's Head Cultist
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:12866} stands by the entrance of {area:1316}, a few hundred yards north-east of the top of the {area:485}; the Razorfen Battleguards, Thornweavers and Death's Head Cultists (33-34, elite) hold the thorny slopes around her. Skip it if you are alone."] = "这些都是精英怪：建议组队，找人一起做。{npc:12866}站在{area:1316}入口旁，在{area:485}顶端东北几百码处；剃刀沼泽护卫者、剃刀沼泽织棘者和亡首教徒（33–34，精英）盘踞她周围的荆棘坡地。独自一人就跳过。",

	-- Step 16: Henrig Lonebrow's Journal
	-- {area:485} Great Lift · {zone:1441} Thousand Needles · {item:5791} Henrig Lonebrow's Journal · {area:2097} Darkcloud Pinnacle
	["Down the {area:485} into {zone:1441}. Careful: wait on the platform until the lift is level with it before you step on, and stay on it until it stops; the drop beside it kills. {item:5791} lies a couple of hundred yards north-east of the lift's foot, in {area:2097}, where the Grimtotems (25-27) camp."] = "乘{area:485}下去进入{zone:1441}。注意：站在平台上等升降梯与平台齐平了再迈上去，上去后待着别动，直到它停稳；旁边的落差会摔死人。{item:5791}在升降梯脚下东北几百码的{area:2097}，恐怖图腾（25–27）在那里扎营。",
	-- {item:5791} Henrig Lonebrow's Journal · {npc:4048} Falfindel Waywarder · {area:482} Highperch
	["{item:5791}: for {npc:4048}, just past {area:482}"] = "{item:5791}：交给{npc:4048}，就在{area:482}过去一点",

	-- Step 17: Highperch
	-- {area:482} Highperch
	["West to the wyverns' cliffs at {area:482}. Every wyvern there can drop a venom sac."] = "向西前往{area:482}的双足飞龙峭壁。那里的每只双足飞龙都可能掉落毒囊。",

	-- Step 18: Falfindel Waywarder
	-- {npc:4048} Falfindel Waywarder · {npc:11826} Kristy Grant · {area:482} Highperch · {zone:1444} Feralas · {area:489} Thalanaar · {area:1717} Razorfen Kraul
	["{npc:4048} and {npc:11826} camp together north of {area:482}, just over the border into {zone:1444} at {area:489}: hand {npc:4048} the journal (leave his {area:1717} follow-up) and take {npc:11826}'s Pesterhide pelt hunt."] = "",

	-- Step 19: Pesterhide Snarlers
	-- plural, as words: Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["Pesterhide Snarlers"] = "杂毛嚎叫者",
	-- {area:489} Thalanaar · {zone:1441} Thousand Needles
	-- plural, as words: Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["Pesterhide Snarlers (28-29) prowl the hills just north-east of {area:489} and down the border into {zone:1441}."] = "",

	-- Step 20: Kristy Grant
	-- {quest:98156} Packaged Pristine Pelts · {npc:11827} Kimberly Grant · {zone:1453} Stormwind
	["{quest:98156}: for {npc:11827} in {zone:1453}, at the start of 30-40/04b"] = "",

	-- Step 21: Thousand Needles
	-- {area:484} Freewind Post
	["East through the canyons. {area:484}, a Horde camp with guards, sits on the mesa here: keep to the canyon floor and give the foot of its lifts a wide berth."] = "向东穿过峡谷。{area:484}是一座有卫兵的部落营地，位于这里的台地上：沿着峡谷底部走，远离它升降梯的底部。",
	-- {area:482} Highperch
	["The canyons east of {area:482}"] = "{area:482}东边的峡谷",

	-- Step 23: Mirage Raceway
	-- {area:2240} Mirage Raceway
	["Follow the canyons east to the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "沿峡谷向东前往盐滩。{area:2240}的地精和侏儒是中立的，向两个阵营提供任务。",
	-- {quest:5762} Hemet Nesingwary
	["For {quest:5762} in Stranglethorn, later"] = "交给荆棘谷的{quest:5762}，以后",

	-- Step 24: Mirage Raceway: kill these as you meet them
	-- {area:2240} Mirage Raceway
	["{area:2240}: kill these as you meet them"] = "{area:2240}：沿途击杀以下目标",
	-- {object:19868} Rocket Car Rubble · {npc:5935} Ironeye the Invincible
	-- plural, as words: Scorpid Reavers = {npc:4140} Scorpid Reaver · Salt Flats Scavengers = {npc:4154} Salt Flats Scavenger · Saltstone Basilisks = {npc:4147} Saltstone Basilisk · Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise · Saltstone Crystalhides = {npc:4151} Saltstone Crystalhide · Saltstone Gazers = {npc:4150} Saltstone Gazer
	["{object:19868} lies all over the flats. Scorpid Reavers, Salt Flats Scavengers and Saltstone Basilisks (30-31) roam the north half, Sparkleshell Tortoises (30-31) and Saltstone Crystalhides (32-33) the middle, and Saltstone Gazers (34-35) the southern flats.\nCareful: {npc:5935} (37, rare) roams the south-east of the flats, around 83-88,71-84: leave it be."] = "",
	-- {item:5795} Hardened Tortoise Shell
	-- plural, as words: Sparkleshell Tortoises = {npc:4142} Sparkleshell Tortoise
	["{item:5795}, from the Sparkleshell Tortoises"] = "{item:5795}，盐壳龟掉落",
	-- {npc:4078} Collin Mauren · {zone:1453} Stormwind
	-- plural, as words: Saltstone Basilisks = {npc:4147} Saltstone Basilisk
	["Crystalized Scale, from the Saltstone Basilisks: eight for {npc:4078} in {zone:1453}"] = "水晶鳞片，盐石蜥蜴掉落：为{zone:1453}的{npc:4078}收集八片",

	-- Step 25: Mirage Raceway
	-- {npc:4452} Kravel Koalbeard · {quest:1111} Wharfmaster Dizzywig · {area:392} Ratchet
	["{npc:4452}: for {quest:1111} on {area:392}'s dock, where this guide ends"] = "{npc:4452}：交给{area:392}码头上的{quest:1111}，本指南在那里结束",
	-- {npc:4454} Fizzle Brassbolts · {zone:1418} Badlands
	["{npc:4454}: for Martek in the {zone:1418}, at the end of 30-40"] = "{npc:4454}：交给{zone:1418}的马特克，在30-40路线末尾完成",
	-- {npc:4630} Pozzik · {npc:3391} Gazlowe · {area:392} Ratchet
	["{npc:4630}: for {npc:3391} in {area:392}, on the way to the boat"] = "{npc:4630}：交给{area:392}的{npc:3391}，在去乘船的路上",

	-- Step 26: Into Tanaris
	-- {zone:1446} Tanaris
	["Into {zone:1446}"] = "进入{zone:1446}",
	-- {area:439} Shimmering Flats · {zone:1446} Tanaris
	["From the raceway follow the road south out of the {area:439} into {zone:1446}."] = "从赛道沿道路向南，离开{area:439}，进入{zone:1446}。",

	-- Step 27: Gadgetzan
	-- {area:976} Gadgetzan · {npc:7823} Bera Stonehammer
	["{area:976} is a short walk down the road; keep to it. {npc:7823}, the Alliance flight master, stands inside the walls."] = "沿道路走一小段就到{area:976}，不要离开道路。联盟飞行管理员{npc:7823}在城墙内。",

	-- Step 28: Fly to Theramore
	["Fly to Theramore"] = "飞往塞拉摩岛",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976}的飞行管理员",

	-- Step 29: Theramore
	-- {npc:4456} Fiora Longears · {npc:4948} Adjutant Tesoran · {area:514} Foothold Citadel · {npc:4941} Caz Twosprocket
	["{npc:4456} is in the north of town, Captain Vimes and {npc:4948} on the top floor of {area:514}; {npc:4941} stands in the town."] = "{npc:4456}在镇子北边，盖兰·维米斯队长和{npc:4948}在{area:514}的顶层；{npc:4941}站在镇子里。",
	-- {zone:1445} Dustwallow Marsh
	["Vimes's next errand, The Deserters, is for the {zone:1445} visit at 39: leave it."] = "维米斯队长的后续任务《背叛者》留到39级去{zone:1445}时再做，现在先别接。",

	-- Step 30: Ratchet
	-- {zone:1413} Barrens · {area:392} Ratchet · {area:35} Booty Bay · {npc:3391} Gazlowe · {quest:1111} Wharfmaster Dizzywig
	["From Theramore follow the road north-west through the marsh into the {zone:1413} and up the coast to {area:392}: Stranglethorn starts at {area:35}, across the sea. {area:392}'s gryphon master stands above the dock; {npc:3391} is upstairs in the house above it; {quest:1111} waits on the dock by the boat."] = "从塞拉摩沿路向西北穿过沼泽进入{zone:1413}，再沿海岸北上到{area:392}：荆棘谷从海对面的{area:35}开始。{area:392}的狮鹫管理员站在码头上方；{npc:3391}在码头上方那栋房子的楼上；{quest:1111}在码头边船旁等着。",
	-- {npc:3391} Gazlowe · {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["{npc:3391}: for {npc:4631}, on {area:35}'s dock where the boat lands"] = "{npc:3391}：交给{npc:4631}，在{area:35}船靠岸的码头上",
	-- {quest:1111} Wharfmaster Dizzywig · {quest:1112} Parts for Kravel · {area:2240} Mirage Raceway
	["{quest:1111}: {quest:1112}, for {area:2240} at the start of 40-50/01 (keep it)"] = "",

	-- Step 31: To Ashenvale
	-- {zone:1440} Ashenvale
	["To {zone:1440}"] = "",
	-- {area:392} Ratchet · {zone:1413} Barrens · {zone:1440} Ashenvale · {area:2358} Forest Song · {zone:1443} Desolace
	["From {area:392}, head north-west through the northern {zone:1413} into eastern {zone:1440} ({area:2358}) on the way to {zone:1443}."] = "",
	-- {zone:1440} Ashenvale
	["Into {zone:1440}"] = "进入{zone:1440}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back west along the road to the satyr camps of {area:429}."] = "沿道路向西返回{area:429}的萨特营地。",
	-- ["Boat to {area:150}"] = "乘船前往{area:150}",
	-- ["Boat to {area:35}"] = "乘船前往{area:35}",
	-- ["Dartol's Rod"] = "达图尔的变形魔棒",
	-- ["Dizzywig's next errand goes back to the {area:2240}, which the route next visits at 45: leave it."] = "迪兹维格的下一件差事要回{area:2240}，路线在 45 级时还会再去：别接。",
	-- ["Down the {area:485} into {zone:1441}, then west to the wyverns' cliffs at {area:482}. Every wyvern there can drop a venom sac. Careful: wait on the platform until the lift is level with it before you step on, and stay on it until it stops; the drop beside it kills."] = "乘{area:485}下到{zone:1441}，再向西前往{area:482}的双足飞龙悬崖。那里所有双足飞龙都可能掉落毒囊。小心：在平台上等升降梯与平台齐平后再踏上去，并一直站到它停下；旁边的落差会摔死人。",
	-- ["Follow the road east to the satyr camps of {area:429}; {npc:3920} hides at their edge."] = "沿道路向东到{area:429}的萨特营地；{npc:3920}躲在营地边缘。",
	-- ["Follow the road west out of Theramore to the burned inn on the road toward the {zone:1413}: the black shield lies in the ashes and the hoofprints are in the mud beside the inn."] = "沿路向西离开塞拉摩，前往通往{zone:1413}道路上被烧毁的旅店：黑色盾牌在灰烬中，蹄印在旅店旁的泥地里。",
	-- ["Follow the road west out of {area:415}; {area:413} lies north of it."] = "沿道路向西离开{area:415}；{area:413}在道路北边。",
	-- ["For {npc:1416} in {zone:1453}, after Stranglethorn"] = "交给{zone:1453}的{npc:1416}，完成荆棘谷后再交",
	-- ["From Theramore follow the road north-west through the marsh into the {zone:1413} and up the coast to {area:392}: Stranglethorn starts at {area:35}, across the sea. {area:392}'s gryphon master stands above the dock."] = "从塞拉摩沿路向西北穿过沼泽进入{zone:1413}，再沿海岸北上到{area:392}：荆棘谷从海对面的{area:35}开始。{area:392}的狮鹫管理员站在码头上方。",
	-- ["From the raceway follow the road south out of the {area:439} into {zone:1446}; {area:976} is a short walk down it. Keep to the road. {npc:7823}, the Alliance flight master, stands inside the walls."] = "从赛道沿路向南离开{area:439}，进入{zone:1446}；再走一小段就到{area:976}。沿大路走。联盟飞行管理员{npc:7823}站在围墙内。",
	-- ["From {area:608}"] = "从{area:608}出发",
	-- ["Geltharis"] = "加萨里斯",
	-- ["Insane druids"] = "发狂的德鲁伊",
	-- ["Melyria and {npc:3901}"] = "哨兵梅丽瑞亚·霜影和{npc:3901}",
	-- ["Rusty chests lie around the Shadethicket furbolg camps west of the Forsaken; open them until one holds the pommel."] = "生锈的箱子散落在被遗忘者营地西边的沼泽兽营地周围；逐个打开，直到找到剑柄。",
	-- ["Take the boat to {area:150} from {area:442}'s docks."] = "从{area:442}的码头乘船前往{area:150}。",
	-- ["Take the tunnel into the {area:419}; the tome lies in the ruins at its west end."] = "穿过隧道进入{area:419}；书在西端的废墟里。",
	-- ["The Crazed and Withered Ancients north of the moonwell carry the {item:5475}; the worn chest it opens stands among them."] = "月亮井北边的疯狂的古树和{npc:3919}带着{item:5475}；它能打开的旧箱子就在它们中间。",
	-- ["The Forsaken's camp lies in the woods south of {area:2358}."] = "被遗忘者的营地在{area:2358}南边的树林里。",
	-- ["The moonwell lies in the hills north-east of {area:415}."] = "月亮井在{area:415}东北方的山丘上。",
	-- ["The second {object:19901} lies in the valley of {area:428}, on the way west."] = "第二个{object:19901}在{area:428}的山谷里，就在向西的路上。",
	-- ["The shrine sits on the hill just south-east of the moonwell; follow the winding path up."] = "隐蔽的神龛在月亮井东南方不远处的山丘上；沿蜿蜒的小路上去。",
	-- ["The three druids stand together at the Forsaken camp south of {area:2358}."] = "三名德鲁伊一起站在{area:2358}南边的被遗忘者营地里。",
	-- ["The two stand together at the western end of the road."] = "两人一起站在道路西端。",
	-- ["The wreck of the Flying Osprey lies in the shallows south of the keep."] = "Flying Osprey号的残骸在城堡南边的浅水中。",
	-- ["The {npc:3931} walks the shore of {quest:1035}, south-west of the chests; the {object:669176} lies north of the lake, on the way."] = "{npc:3931}在箱子西南方的{quest:1035}岸边巡逻；{object:669176}在湖的北边，就在路上。",
	-- ["The {object:19901} stands in the satyr camp of {area:430}, further east along the road."] = "{object:19901}在沿道路更东边的{area:430}萨特营地里。",
	-- ["{area:2358}, the Night Elf outpost at the eastern end of the road: {npc:3848} and {npc:221269} stand there."] = "{area:2358}是道路东端的暗夜精灵前哨：{npc:3848}和{npc:221269}站在那里。",
	-- ["{area:2358}, the Night Elf outpost at the eastern end of the road: {npc:3848} stands there."] = "{area:2358}是道路东端的暗夜精灵前哨：{npc:3848}站在那里。",
	-- ["{area:429} satyrs"] = "{area:429}的萨特",
	-- ["{npc:1217} stands on the upper floor of Menethil's keep."] = "{npc:1217}站在米奈希尔城堡的上层。",
	-- ["{npc:3696} and his guards camp just east of {npc:3897}."] = "{npc:3696}和他的卫兵在{npc:3897}东边不远处扎营。",
	-- ["{npc:3897}, a furbolg untouched by the corruption, sits south of the road below {area:421}."] = "{npc:3897}是一个未受腐蚀的熊怪，坐在{area:421}下方道路的南边。",
	-- ["{npc:3970}: for {npc:1480} in Menethil, at the end of this guide"] = "{npc:3970}：交给米奈希尔港的{npc:1480}，在本指南结尾",
	-- ["{npc:4048} camps north of {area:482}, just over the border into {zone:1444} on the path up to {area:489}: hand him the journal. His next quest is inside {area:1717}: leave it."] = "{npc:4048}在{area:482}以北扎营，刚过边界进入{zone:1444}、在上{area:489}的小路上：把日记交给他。他的下一个任务在{area:1717}里面：别接。",
	-- ["{npc:4456} is in the north of town, Captain Vimes in {area:514}; {npc:4941} stands in the town."] = "{npc:4456}在镇子北部，盖兰·维米斯队长在{area:514}；{npc:4941}也站在镇内。",
	-- ["{npc:4619} leads the {area:429} satyrs; he carries the branch."] = "{npc:4619}率领{area:429}的萨特；树枝在他身上。",
	-- ["{npc:5082}, {npc:4963} and Tapoke Jahn are all at Menethil's inn; {npc:4962} fights you when you talk to {npc:4963}, but gives up once beaten. {npc:1480} stands a short walk north-east of the inn."] = "{npc:5082}、{npc:4963}和{npc:4962} Jahn都在米奈希尔港的旅店里；你和{npc:4963}交谈时Tapoke会和你打，但被打败后就会放弃。{npc:1480}在旅店东北方不远处。",
	-- ["{object:19868} lies all over the flats. Scorpid Reavers and Salt Flats Scavengers roam the north half, Sparkleshell Snappers (tortoises) the whole flats. Saltstone Basilisks and Crystalhides hold the middle; the Gazers (34-35) only the far south."] = "{object:19868}遍布整片平原。恐蝎劫掠者和盐湖食腐鹫出没于北半部，盐壳钳嘴龟（乌龟）则遍布平原。盐石蜥蜴和盐石水晶蜥蜴在中部；盐石凝视者（34-35级）只在最南端。",
	-- ["{object:19868} lies all over the flats. Scorpid Reavers and Salt Flats Scavengers roam the north half, Sparkleshell Tortoises (30-31) the middle of the flats: hunt them for the shells. Careful: Sparkleshell Snappers (34-35) wander the whole flats, and the Saltstone Gazers (34-35) and Scorpid Terrors (33-34) hold the far south: leave them and keep to the north half."] = "{object:19868}散落在整片盐滩上。恐蝎劫掠者和盐湖食腐鹫在北半部游荡，盐壳龟（30-31级）在盐滩中部：猎杀它们获取龟壳。注意：盐壳钳嘴龟（34-35级）在整片盐滩游荡，盐石凝视者（34-35级）和恐蝎（33-34级）占据最南端：别惹它们，待在北半部。",
	-- ["{object:19868} lies all over the flats. Scorpid Reavers and Salt Flats Scavengers roam the north half, Sparkleshell Tortoises (30-31) the middle of the flats: hunt them for the shells. Careful: Sparkleshell Snappers (34-35) wander the whole flats, and the Saltstone Gazers (34-35) and Scorpid Terrors (33-34) hold the far south: leave them and keep to the north half.\nCareful: {npc:5935} (37, rare) roams the south-east of the flats, around 83-88,71-84: leave it be."] = "{object:19868}散落在整片盐滩上。恐蝎劫掠者和盐湖食腐鹫在北半部游荡，盐壳龟（30–31）在盐滩中部：猎杀它们获取龟壳。注意：盐壳钳嘴龟（34–35）在整片盐滩游荡，盐石凝视者（34–35）和恐蝎（33–34）占据最南端：别惹它们，待在北半部。\n注意：{npc:5935}（37，稀有）在盐滩东南部约 83–88，71–84 一带游荡：别招惹它。",
	-- ["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}：交给{area:415}的{npc:3961}",
	-- ["{quest:1111}: for {npc:3945} in {area:35}, where the boat lands"] = "{quest:1111}：交给{area:35}的{npc:3945}，在船靠岸处",
	-- ["{quest:1111}: {quest:1039}, from {npc:8026} in {zone:1457}"] = "{quest:1111}：{quest:1039}，由{zone:1457}的{npc:8026}给予",
	-- ["{zone:1453} flight master"] = "{zone:1453}飞行管理员",
}
