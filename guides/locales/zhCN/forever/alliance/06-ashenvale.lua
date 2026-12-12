-- Chinese (simplified) (zhCN): the guide forever/alliance/06-ashenvale (forever/alliance/06-ashenvale.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kerlonian Evershade
	-- {npc:11218} Kerlonian Evershade · {area:448} Grove of the Ancients · {area:442} Auberdine · {item:13536} Horn of Awakening · {zone:1439} Darkshore
	["{npc:11218} sleeps beside Arbal at the {area:448}, back north from the glaive (Druids: south along the road from {area:442}). His quest gives the {item:13536}, which wakes him, and he falls asleep again on the way south to his bag at the southern edge of {zone:1439}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "从主宰之剑向北折返到{area:448}，{npc:11218}就在阿尔巴尔身旁睡觉（德鲁伊从{area:442}沿路向南）。接他的任务会拿到{item:13536}，用它唤醒他。往南去{zone:1439}南端找他的背包时，他还会再睡着。\n小心，沿途会触发伏击，每波三只怪。",
	-- {npc:11218} Kerlonian Evershade · {zone:1439} Darkshore · {npc:11219} Liladris Moonriver · {area:413} Maestra's Post
	["Escort {npc:11218} south along the road to his bag at the southern edge of {zone:1439}, then go on to {npc:11219} at {area:413}."] = "沿路向南护送{npc:11218}到{zone:1439}南缘他的包裹处，然后继续前往{area:413}的{npc:11219}处。",

	-- Step 4: Bathran's Haunt: kill these as you meet them
	-- {area:411} Bathran's Haunt
	["{area:411}: kill these as you meet them"] = "{area:411}：沿途击杀以下目标",
	-- {area:411} Bathran's Haunt · {item:5366} Glowing Soul Gem
	["North of Maestra's Post, plant bundles lie around the ruins of {area:411}. Dark Strand cultists hold the ruins just south of them: any of them can drop the {item:5366}."] = "在迈斯特拉岗哨以北，{area:411}的废墟周围散落着植物束。暗滩教徒占据着其南边的废墟：任何一个都可能掉落{item:5366}。",
	-- {quest:1010} Bathran's Hair
	["{quest:1010}, from the plant bundles"] = "{quest:1010}，来自植物束",

	-- Step 6: Astranaar
	-- {area:413} Maestra's Post · {npc:3845} Shindrell Swiftfire · {npc:4079} Sentinel Thenysil · {npc:3996} Faldreas Goeth'Shael · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3996} just east of them, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "从{area:413}沿路进镇，就到飞行管理员旁。{npc:3845}和{npc:4079}就在那里，{npc:3996}在他们东边不远，{npc:3691}在旅店里，{npc:3894}在旅店后方的建筑内。",
	-- {npc:3996} Faldreas Goeth'Shael · {npc:3994} Keeper Albagorm · {area:467} Stonetalon Peak
	["{npc:3996}: for {npc:3994} at {area:467}, at the end of the Stonetalon trip"] = "{npc:3996}：石爪山脉这趟行程的最后一站，在{area:467}交给{npc:3994}。",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}, in the inn"] = "{npc:3691}，在旅店里",
	-- {npc:3691} Raene Wolfrunner · {quest:990} Trek to Ashenvale · {area:442} Auberdine
	["{npc:3691}: {quest:990}, from {area:442}"] = "{npc:3691}：从{area:442}接取的{quest:990}",
	-- {npc:3691} Raene Wolfrunner · {npc:3987} Dal Bloodclaw
	["{npc:3691}: {npc:3987}, north of town, at the end of this visit"] = "{npc:3691}：这趟最后再去镇北打{npc:3987}。",
	-- {npc:3894} Pelturas Whitemoon
	["{npc:3894}, inside"] = "{npc:3894}：在屋内",

	-- Step 7: Elune's Tear
	-- {area:415} Astranaar
	["The tears glow on the small isle east of {area:415}."] = "泪滴在{area:415}东边的小岛上发光。",

	-- Step 8: Astranaar
	-- {area:415} Astranaar · {npc:3894} Pelturas Whitemoon
	["Back to {area:415} on the way to the west: {npc:3894} is inside the building beyond the inn."] = "往西走时顺路回{area:415}，{npc:3894}在旅店后方的建筑内。",

	-- Step 9: The Ruins of Stardust
	-- {area:415} Astranaar · {area:421} Mystral Lake
	-- plural, as words: Shadethicket Raincallers = {npc:3783} Shadethicket Raincaller
	["South-west from {area:415}: west of {area:421}, the stardust bushes grow among the ruins.\nCareful: Shadethicket Raincallers and Wood Shapers (22–24) stand among the bushes. Clear one bush at a time; don’t run through the camp."] = "从{area:415}向西南走。星尘灌木长在{area:421}西边的废墟里。\n小心，招雨沼泽兽和噬木沼泽兽（22至24级）就站在灌木丛间。每次只清一处灌木旁的怪，别直接从营地里冲过去。",

	-- Step 10: Ilkrud Magthrull
	-- {area:418} The Ruins of Stardust · {area:417} Fire Scar Shrine · {npc:3664} Ilkrud Magthrull
	["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Careful: two Felslayers (22-23) stand right beside {npc:3664} (24), a caster who summons voidwalkers once he is below half health. Pull the Felslayers away one at a time first, then interrupt {npc:3664} or kill him fast. If your class struggles at this level, bring a friend."] = "从{area:418}向西北前往{area:417}，从东侧进入：{npc:3664}和他的卫兵占据着里面的一座小山。小心，{npc:3664}（24级）身旁就站着两只魔能猎手（22至23级）。他是施法者，血量低于一半时会召唤虚空行者。先把魔能猎手一只一只引开，再打断{npc:3664}的施法或者速战速决。如果你的职业在这个等级打起来吃力，就找个朋友帮忙。",

	-- Step 11: Shrine of Aessina
	-- {area:417} Fire Scar Shrine · {npc:3585} Therysil · {area:416} Shrine of Aessina
	["North of the {area:417}, {npc:3585} waits at the {area:416}."] = "{npc:3585}在{area:417}北面的{area:416}等候。",

	-- Step 12: Teronis' Corpse
	-- {area:441} Lake Falathim · {item:5463} Glowing Gem
	["North again to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "继续向北到{area:441}岸边。泰洛尼斯躺在盐沫鱼人中间，这里的鱼人都有可能掉落{item:5463}。",

	-- Step 13: Maestra's Post
	-- {area:413} Maestra's Post
	["North-east from the lake to {area:413}."] = "从湖边向东北走到{area:413}。",
	-- {npc:3663} Delgren the Purifier · {zone:1440} Ashenvale
	["{npc:3663}: its circles are for your next {zone:1440} visit, at about 30"] = "{npc:3663}：法阵留到下次来{zone:1440}时处理，约30级。",

	-- Step 14: The Zoram Strand
	-- {area:413} Maestra's Post · {area:414} Zoram Strand · {npc:3846} Talen
	["West from {area:413} to the coast, then north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "从{area:413}往西走到海岸，再沿岸向北到{area:414}。{npc:3846}在沙滩上扎营，岸边到处都是怒尾纳迦。",
	-- {item:5424} Ancient Statuette
	["{item:5424}, in the ruins on the shore"] = "{item:5424}，在岸边的废墟里",
	-- {item:5490} Wrathtail Head
	["{item:5490}: any Wrathtail naga on the strand"] = "{item:5490}：海滩上的任意怒尾纳迦",

	-- Step 16: Ruuzel
	-- {quest:1009} Ruuzel · {area:414} Zoram Strand
	["{quest:1009} and his Wrathtail guards stand on the small islet just off the northern tip of the {area:414}: swim across to it."] = "{quest:1009}和他的怒尾卫兵站在{area:414}北端外的小岛上：游过去。",

	-- Step 17: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {npc:4787} Argent Guard Thaelrid · {zone:1457} Darnassus
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. The way in is the sunken ruins at the north end of the strand: go down the stairs into the pit, swim through the tunnels under the wall, past the blue crystals, to the portal.\nInside: the naga and the satyrs drop the Corrupted Brain Stems for Gershala. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, has a quest for {zone:1457}, which this route leaves to the Dungeons page."] = "{area:2797}是适合22-30级左右五人小队的地下城，完整打一次约需一小时。入口在海滩北端的沉没废墟：沿台阶下到坑里，游过城墙下的隧道，经过蓝色水晶，到达传送门。\n副本内：纳迦和萨特掉落葛沙拉要的腐化的脑干。{npc:4787}在加摩拉房间旁一个水下侧室的营火边，有一个交往{zone:1457}的任务，本路线将其留给地下城页面。",
	-- {quest:1275} Researching the Corruption
	-- plural, as words: Corrupted Brain Stems = {item:5952} Corrupted Brain Stem
	["{quest:1275}: Corrupted Brain Stems"] = "{quest:1275}：腐化的脑干",

	-- Step 19: Astranaar
	-- {area:415} Astranaar · {area:414} Zoram Strand · {npc:3845} Shindrell Swiftfire · {npc:3691} Raene Wolfrunner · {npc:3894} Pelturas Whitemoon
	["Hearth to {area:415}, where your hearthstone is bound, or follow the road east from the {area:414}: {npc:3845} stands by the flight master, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "用炉石回绑定的{area:415}，或从{area:414}沿路向东走。{npc:3845}在飞行管理员旁，{npc:3691}在旅店里，{npc:3894}在旅店后方的建筑内。",
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845}: the Pridewings, on the way north through Stonetalon"] = "{npc:3845}：向北穿过石爪山脉时，顺路打巨翼双足飞龙。",
	-- {npc:3691} Raene Wolfrunner
	["{npc:3691}: the Foulweald, after Stonetalon"] = "{npc:3691}：去过石爪山脉后，再去污林打熊怪。",

	-- Step 20: Stonetalon Mountains
	-- {area:421} Mystral Lake · {area:1276} Talondeep Path · {area:461} Windshear Crag · {area:2160} Windshear Mine
	["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}, north of the {area:2160}."] = "向南经过{area:421}，进入{area:1276}隧道；出口在石爪山的{area:461}，位于{area:2160}北面。",

	-- Step 21: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} at the east end of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "在当前等级，独自完成{npc:4276}的防守任务很困难：建议寻找其他玩家组队。如果只有自己，就跳过。\n{npc:4276}在峭壁东端的{area:2160}最深处采矿，需先穿过里面的狗头人（19-23级）。与他交谈后，在他采矿的五分钟内保护他存活：十二只或更多狗头人会分波次袭来，先是近战敌人，再是施法者，矿洞原有的狗头人也会刷新并加入战斗。如果他死亡，任务就会失败。",
	["Below ground"] = "在地下",
	-- {npc:4276} Piznik
	["Keep {npc:4276} alive while he mines, below ground"] = "在地下保护{npc:4276}采矿，确保他存活",

	-- Step 22: Windshear Crag
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle · {area:1076} Webwinder Path
	["{npc:4080} and {npc:4077} camp on the {area:1076}, south-west of the mine."] = "{npc:4080}和{npc:4077}的营地位于矿洞西南方的{area:1076}。",

	-- Step 23: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4080} Kaela Shadowspear · {npc:4077} Gaxim Rustfizzle
	["His hut stands just north of {npc:4080} and {npc:4077}."] = "他的小屋就在{npc:4080}和{npc:4077}北边不远处。",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}：在屋内",

	-- Step 24: Ziz Fizziks
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}：在屋内",

	-- Step 25: Windshear Crag: kill these as you meet them
	-- {area:461} Windshear Crag
	["{area:461}: kill these as you meet them"] = "{area:461}：沿途击杀以下目标",
	-- {area:461} Windshear Crag
	["The Venture Co. clear the forest of {area:461}. Loggers and Deforesters work all over it; the Operators run the shredders and one carries the blueprints."] = "风险投资公司正在砍伐{area:461}的森林。风险投资公司樵夫和风险投资公司砍树工遍布各处；风险投资公司操作员驾驶伐木机，其中一个带着蓝图。",

	-- Step 26: Webwinder Path
	["Inside"] = "在里面",

	-- Step 27: Night Elf Courier
	-- {area:1076} Webwinder Path · {npc:16458} Innkeeper Faralia · {area:467} Stonetalon Peak
	["West from the {area:1076} along the road, past the Pridewing slopes: the courier waits by the road on their west side. His supplies drop from the Pridewings, and {npc:16458} at {area:467}, at the end of the road north, takes them."] = "从{area:1076}沿路向西，经过巨翼双足飞龙栖息的山坡。信使在山坡西侧的路边等候。巨翼双足飞龙会掉落他的补给，沿路向北走到尽头，在{area:467}交给{npc:16458}。",

	-- Step 28: The Pridewings
	["The Pridewings"] = "巨翼双足飞龙",
	-- {npc:5928} Sorrow Wing
	-- plural, as words: Pridewing Wyverns = {npc:4012} Pridewing Wyvern
	["Pridewing Wyverns (21-22) and Consorts (22-23) nest on the slopes either side of the road, Skyhunters (23-24) a little further north-east. Any of them drops the venom sacs and the courier's supplies: start with the Consorts right beside the courier and work back along the road.\nCareful: {npc:5928}, a rare elite wyvern (27), flies over the Pridewing slopes and the road north: leave it alone."] = "巨翼双足飞龙（21-22级）和雄性巨翼双足飞龙（22-23级）在道路两侧的山坡上筑巢，巨翼捕猎者（23-24级）在更往东北一点的地方。三种都掉落毒囊和信使的补给。先打信使身边的雄性巨翼双足飞龙，再沿路往回打。\n注意：{npc:5928}是27级稀有精英双足飞龙，会飞过巨翼双足飞龙栖息的山坡和北面的道路。避开它。",

	-- Step 29: Stonetalon Peak
	-- {area:467} Stonetalon Peak · {npc:3994} Keeper Albagorm · {npc:16458} Innkeeper Faralia
	["North along the road to {area:467}: {npc:3994} stands by the flight master, {npc:16458} in the inn just west of them."] = "沿路向北前往{area:467}。{npc:3994}在飞行管理员身边，{npc:16458}在西边不远的旅店里。",
	-- {quest:1057} Reclaiming the Charred Vale · {zone:1443} Desolace
	["{quest:1057}: cleared on the {zone:1443} guide's pass through the vale"] = "",
	-- {npc:16458} Innkeeper Faralia
	["{npc:16458}, in the inn"] = "{npc:16458}在旅店里",

	-- Step 30: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "飞往{area:415}",
	-- {area:467} Stonetalon Peak
	["{area:467} flight master"] = "{area:467}的飞行管理员",

	-- Step 31: Shindrell Swiftfire
	-- {npc:3845} Shindrell Swiftfire
	["{npc:3845} stands by the flight master where you land."] = "{npc:3845}就在落地处的飞行管理员身边。",

	-- Step 32: The Foulweald
	["The Foulweald"] = "污林",
	-- {area:415} Astranaar
	["South-east from {area:415}, south of the road: the Foulweald furbolgs live in the woods. The Den Watcher and the Ursas guard the den at its north-west corner.\nCareful: The Den Watcher and the Ursas (24-25) stand together at the den: pull them one at a time."] = "从{area:415}向东南走，污林熊怪住在道路南侧的树林里。污林卫兵和污林巨熊怪守在树林西北角的洞穴旁。\n注意：污林卫兵和污林巨熊怪（24-25级）聚在洞穴旁，一次只引一个。",

	-- Step 33: Gleaming Crescent Pendant
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	-- plural, as words: Shadethicket Bark Rippers = {npc:3784} Shadethicket Bark Ripper
	["South-east of the Foulweald, the {object:669176} lies in the grass: {npc:3961}, in {area:415}'s inn, takes it.\nCareful: two Shadethicket Bark Rippers (26-27) stand within a few steps of it: pull them one at a time before you pick it up."] = "{object:669176}在污林东南方的草地上，拿到后交给{area:415}旅店里的{npc:3961}。\n注意：两只裂木沼泽兽（26-27级）就在几步之外，先逐只引开，再拾取坠饰。",
	-- {object:669176} Gleaming Crescent Pendant · {npc:3961} Maliynn · {area:415} Astranaar
	["{object:669176}: for {npc:3961} in {area:415}"] = "{object:669176}：交给{area:415}的{npc:3961}",

	-- Step 34: Mystral Lake
	-- {npc:3885} Sentinel Velene Starstrike · {area:420} Silverwind Refuge · {area:421} Mystral Lake · {npc:12759} Tideress
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["{npc:3885} is at the {area:420} on the east shore of {area:421}, where Befouled Water Elementals (23-25) wade. {npc:12759}, a level 27 water elemental, walks the west shore among them."] = "{npc:3885}在{area:421}东岸的{area:420}，那里有污浊的水元素（23-25级）在水中活动。27级的水元素{npc:12759}在西岸的水元素群中走动。",
	["Underwater"] = "在水下",
	-- {item:5456} Divining Scroll
	-- plural, as words: Intact Elemental Bracers = {item:12220} Intact Elemental Bracer
	["Kill the elementals for 5 Intact Elemental Bracers, then use the {item:5456}"] = "击杀元素获得5个{item:12220}，然后使用{item:5456}",

	-- Step 35: Dal Bloodclaw
	-- {area:421} Mystral Lake · {area:415} Astranaar · {npc:3987} Dal Bloodclaw
	["North from {area:421}, past {area:415}'s east side, to the Thistlefur camp: {npc:3987} leads the furbolgs there. Then south to {area:415}.\nCareful: Dal is level 25, and the furbolgs near him usually join in when he is pulled. Kill the ones along his path first so you fight him alone."] = "从{area:421}向北，经过{area:415}东侧，前往蓟皮熊怪营地。{npc:3987}是那里的熊怪首领。之后向南前往{area:415}。\n注意：达尔是25级，引他时附近的熊怪通常也会参战。先清掉他巡逻路上的熊怪，再单独对付他。",

	-- Step 36: Astranaar
	-- {npc:3987} Dal Bloodclaw · {area:415} Astranaar · {npc:3691} Raene Wolfrunner · {npc:3961} Maliynn
	["South from {npc:3987}'s camp to {area:415}: {npc:3691} and {npc:3961} are in the inn, the flight master at the west end."] = "从{npc:3987}的营地向南前往{area:415}。{npc:3691}和{npc:3961}在旅店里，飞行管理员在镇子西端。",
	-- {npc:3961} Maliynn
	["{npc:3961}, in the inn"] = "{npc:3961}，在旅店里",

	-- Step 37: Fly to Auberdine
	-- {area:442} Auberdine
	["Fly to {area:442}"] = "飞往{area:442}",
	-- {area:415} Astranaar
	["{area:415} flight master"] = "{area:415}的飞行管理员",

	-- Step 38: Terenthis
	-- {npc:3693} Terenthis · {quest:990} Trek to Ashenvale · {npc:3694} Sentinel Selarin
	["{npc:3693} stands by the flight master, at the east end of the main street. No {quest:990} yet? Give it a minute after the hand-in: {npc:3694} comes to {npc:3693}'s side shortly after Volcor's escort is handed in. Changing layer can also find her. Then back west to the dock."] = "{npc:3693}站在飞行管理员旁，位于主街东端。还没有{quest:990}？交还任务后稍等片刻：交还沃科尔的护送任务后不久，{npc:3694}会来到{npc:3693}身边。切换位面也可能找到她。然后向西返回码头。",
	-- {npc:3693} Terenthis · {zone:1439} Darkshore
	["{npc:3693}: Volcor's escort from the end of {zone:1439}"] = "{npc:3693}：{zone:1439}末尾的沃科尔护送任务",
	-- {npc:3694} Sentinel Selarin · {quest:990} Trek to Ashenvale · {npc:3691} Raene Wolfrunner · {area:415} Astranaar · {zone:1440} Ashenvale
	["{npc:3694}, once she comes: {quest:990}, for {npc:3691} in {area:415} on your next {zone:1440} visit"] = "{npc:3694}出现后：{quest:990}，下次去{zone:1440}时交给{area:415}的{npc:3691}",

	-- Step 39: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "乘船前往{area:150}",

	-- Step 40: To Menethil Harbor
	-- {area:150} Menethil Harbor
	["To {area:150}"] = "前往{area:150}",

	-- Step 41: Menethil Harbor
	-- {npc:1242} Karl Boran · {npc:2094} James Halloran · {npc:2086} Valstag Ironjaw · {npc:1239} First Mate Fitzsimmons · {npc:1480} Caitlin Grassman · {npc:2111} Sida · {npc:2096} Tarrel Rockweaver
	["Off the boat, walk up the pier: {npc:1242} on the pier, {npc:2094} by the docks to the north, {npc:2086} in the keep, the inn ({npc:1239}) east of it with {npc:1480} and {npc:2111} beside it, {npc:2096} by the north gate on the way out east."] = "下船后沿栈桥往里走：{npc:1242}在栈桥上，{npc:2094}在北边码头旁，{npc:2086}在城堡里；旅店（{npc:1239}）位于城堡东边，{npc:1480}和{npc:2111}在旅店旁。向东出城时会经过北门旁的{npc:2096}。",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier north of the inn"] = "{npc:1242}，在旅店北边的码头上",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, by the keep; inside"] = "{npc:2086}，位于城堡内",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}, in the inn"] = "{npc:1239}，在旅店里",
	-- {npc:1239} First Mate Fitzsimmons
	["{npc:1239}: a flagon of the inn's mead"] = "{npc:1239}要一壶旅店的蜜酒",
	-- {item:2594} Flagon of Dwarven Honeymead · {npc:1464} Innkeeper Helbrek
	["{item:2594}, from {npc:1464}"] = "{item:2594}，向{npc:1464}购买",
	-- {npc:1239} First Mate Fitzsimmons · {zone:1437} Wetlands
	["{npc:1239}: the Cursed Crew is for your next {zone:1437} visit, at about 29"] = "{npc:1239}的「被诅咒的船员」留到约29级、下次来{zone:1437}时再做",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}: he won't offer 305 while you carry it"] = "{npc:2096}：任务 305 已在日志中时，他不会再次提供",
	-- {npc:2096} Tarrel Rockweaver
	["{npc:2096}, by the north gate"] = "{npc:2096}，在北门旁",

	-- Step 42: Spoils of War
	-- {npc:270589} Nightveiled Rotheap · {zone:1437} Wetlands
	["Timber and iron piles lie around the keep and along the harbor's walls. Careful: {npc:270589}, a level 31 elite, roams the {zone:1437}' shores and roads: if it comes by, give it room."] = "木材堆和铁堆散落在城堡周围和港口城墙沿线。小心：31级精英{npc:270589}在{zone:1437}的海岸和道路上游荡：如果它经过，给它让路。",

	-- Step 43: Bluegill Marsh
	-- {npc:1259} Gobbler
	-- plural, as words: Bluegill Murlocs = {npc:1024} Bluegill Murloc
	["Follow the coast north out of Menethil. Bluegill Murlocs fill the marsh; {npc:1259} walks with a pack in the middle of it."] = "沿海岸向北离开米奈希尔港。沼泽里满是{npc:1024}；{npc:1259}带着一群鱼人在沼泽中间游荡。",

	-- Step 44: Young crocolisks
	["Young crocolisks"] = "幼年鳄鱼",
	-- {zone:1437} Wetlands
	-- plural, as words: Young Wetlands Crocolisks = {npc:1417} Young Wetlands Crocolisk
	["From the marsh head east across the {zone:1437}. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "从沼泽向东穿过{zone:1437}。湿地鳄鱼幼崽潜伏在挖掘场北边的水潭里。",

	-- Step 45: Whelgar's Excavation Site
	["The excavation site sits on the hill south of the road."] = "挖掘场位于道路南边的山丘上。",
	-- {npc:1076} Merrin Rockweaver
	["{npc:1076}, below ground"] = "{npc:1076}：在地下",

	-- Step 46: The raptor hills
	["The raptor hills"] = "迅猛龙山丘",
	-- {npc:1021} Mottled Screecher
	-- plural, as words: Mottled Raptors = {npc:1020} Mottled Raptor · Mottled Screechers = {npc:1021} Mottled Screecher
	["Mottled Raptors and Screechers roam the hills west of the excavation site.\nCareful: Once a {npc:1021} drops to 30% health, it calls for help from creatures within 20 yd. Mottled Screechers frequently come in packs of three, and raptors summoned by their calls for help may also join the fight."] = "杂斑迅猛龙和杂斑尖啸龙在挖掘场西侧的山丘活动。\n注意：{npc:1021}生命值降到 30% 时，会召唤 20 码内的生物协助。杂斑尖啸龙经常三只一组，其他迅猛龙也可能响应呼救加入战斗。",
	-- {npc:1021} Mottled Screecher · {npc:270589} Nightveiled Rotheap
	["{npc:1021}; careful: {npc:270589}, a level 31 elite, roams these hills"] = "{npc:1021}；小心：31级精英{npc:270589}在这片山丘游荡",

	-- Step 47: Ormer Ironbraid
	-- {npc:1078} Ormer Ironbraid · {zone:1437} Wetlands
	["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 29"] = "{npc:1078}：挖掘场西边山谷里的大迅猛龙，留到约29级、下次来{zone:1437}时再打",

	-- Step 48: The Green Belt
	-- {npc:2093} Einar Stonegrip · {npc:1244} Rethiel the Greenwarden
	["{npc:2093} camps by the road; {npc:1244} stands farther east, by the river."] = "{npc:2093}在路边扎营；{npc:1244}站在更东边的河旁。",

	-- Step 49: Thelgen Rock
	-- {area:1021} Thelgen Rock
	-- plural, as words: Cave Stalkers = {npc:4040} Cave Stalker · Leech Stalkers = {npc:1111} Leech Stalker · Highland Lurkers = {npc:260804} Highland Lurker
	["Cave Stalkers and Leech Stalkers fill {area:1021}, the cave south-east of the excavation site. Careful: Highland Lurkers and Horrors, level 28 elites, walk the same cave among them: pull the stalkers one at a time and keep clear of the elites."] = "{area:1021}是挖掘场东南方的洞穴，里面满是洞穴捕猎者和吸血捕猎者。小心：28级精英高地潜伏者和高地恐魔也在同一个洞穴里走动：一次引一只捕猎者，远离精英。",

	-- Step 50: The Mosshide gnolls
	["The Mosshide gnolls"] = "藓皮豺狼人",
	-- {area:1025} The Green Belt
	-- plural, as words: Mosshide Gnolls = {npc:1007} Mosshide Gnoll
	["Mosshide Gnolls and Mongrels hold the hills south-east of the {area:1025}."] = "{npc:1007}和混血藓皮豺狼人占据着{area:1025}东南方的山丘。",

	-- Step 51: Rethiel the Greenwarden
	-- {area:309} Ironbeard's Tomb · {npc:1244} Rethiel the Greenwarden · {zone:1437} Wetlands
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["Its flint comes from the Mosshide Fenrunners on the way to {area:309}; {npc:1244} takes it on your next {zone:1437} visit"] = "所需打火石由去{area:309}途中的藓皮沼泽行者掉落，下次来{zone:1437}时交给{npc:1244}",

	-- Step 52: Ironbeard's Tomb
	-- {npc:1244} Rethiel the Greenwarden · {area:309} Ironbeard's Tomb · {area:205} Dun Modr · {item:3349} Sida's Bag · {area:1025} The Green Belt
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner · Monstrous Oozes = {npc:1033} Monstrous Ooze · Crimson Oozes = {npc:1031} Crimson Ooze · Maddened Rotclaws = {npc:271334} Maddened Rotclaw · Mosshide Brutes = {npc:1012} Mosshide Brute
	["North-west from {npc:1244}: the Mosshide Fenrunners and Trappers (22-24) along the river south-west of {area:309} drop flint, almost every one. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Careful: Black and Crimson Oozes also drop {item:3349}. Pull those instead of fighting the larger Monstrous Oozes (25–26).\nCareful: Maddened Rotclaws (25-26) roam the {area:1025} around {npc:1244} and north of him: cross it to the river and don't hunt the flint there. Mosshide Brutes, Mystics and Alphas (24-27) hold the hills north-west of the Fenrunners' camp."] = "从{npc:1244}往西北走。{area:309}西南方的河边有藓皮沼泽行者和藓皮捕兽者（22–24级），几乎每只都掉打火石。{area:309}遍布黑色软泥怪、红色软泥怪和残忍的软泥怪，就在通往{area:205}的路西侧、埃纳尔·石钳营地北面。小心，黑色软泥怪和红色软泥怪也会掉落{item:3349}，引这两种来打，避开体型更大的残忍的软泥怪（25–26级）。\n小心，疯狂的腐爪（25–26级）在{npc:1244}附近及其北面的{area:1025}游荡。穿过这片区域到河边，别在这里刷打火石。藓皮蛮兵、藓皮秘法师和藓皮突击队员（24–27级）占据了藓皮沼泽行者营地西北方的山丘。",
	-- {item:2611} Crude Flint
	-- plural, as words: Mosshide Fenrunners = {npc:1010} Mosshide Fenrunner
	["{item:2611}: the Mosshide Fenrunners and Trappers by the river"] = "击杀河边的藓皮沼泽行者和藓皮捕兽者，获取{item:2611}",

	-- Step 53: Menethil
	["Menethil"] = "米奈希尔港",
	-- {area:150} Menethil Harbor · {area:2104} Deepwater Tavern · {npc:2096} Tarrel Rockweaver · {npc:2111} Sida · {npc:1480} Caitlin Grassman · {npc:2086} Valstag Ironjaw · {npc:2094} James Halloran · {npc:1242} Karl Boran
	["Hearth back to {area:150} if you bound at the {area:2104}, or walk west along the road into Menethil: {npc:2096} by the road in at the north gate, {npc:2111} and {npc:1480} at the inn, {npc:2086} in the keep, {npc:2094} on the west side by the docks, {npc:1242} on the pier north of the inn."] = "若已在{area:2104}绑定炉石，就用炉石返回{area:150}；否则沿路向西走进米奈希尔港：{npc:2096}在北门进城的路旁，{npc:2111}和{npc:1480}在旅店，{npc:2086}在城堡里，{npc:2094}在西侧码头旁，{npc:1242}在旅店北边的栈桥上。",
	-- {npc:1480} Caitlin Grassman
	["{npc:1480}, inside"] = "{npc:1480}：在屋内",
	-- {npc:2086} Valstag Ironjaw
	["{npc:2086}, in the keep"] = "{npc:2086}，在城堡里",
	-- {npc:1242} Karl Boran
	["{npc:1242}, on the pier"] = "{npc:1242}，在栈桥上",

	-- Step 54: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "飞往{area:1537}",
	-- {npc:1571} Shellei Brondir
	["{npc:1571} is the flight master by Menethil's inn: you have both flight paths since your first trip east."] = "{npc:1571}是米奈希尔港旅店旁的飞行管理员；第一次东行时，你就已经开通了这两处飞行点。",
	-- {area:150} Menethil Harbor
	["{area:150} flight master"] = "{area:150}的飞行管理员",

	-- Step 55: Ironforge
	-- {object:32372} Great Forge · {npc:4081} Lomac Gearstrip · {object:171524} Tinker Town · {area:2257} Deeprun Tram
	["The gryphons land in the {object:32372}. {npc:4081} stands in {object:171524}, east of it, by the {area:2257}."] = "狮鹫降落在{object:32372}。{npc:4081}站在其东边的{object:171524}，就在{area:2257}旁。",
	-- {item:4371} Bronze Tube · {area:42} Darkshire · {npc:5175} Gearcutter Cogspinner · {npc:4081} Lomac Gearstrip
	["{item:4371}, for Look to the Stars in {area:42}: {npc:5175}, beside {npc:4081}, sometimes has one"] = "{item:4371}，用于{area:42}的“仰望星空”：{npc:4081}旁的{npc:5175}有时会出售",
	-- {item:5352} Book: The Powers Below · {zone:1439} Darkshore · {npc:2786} Gerrig Bonegrip · {object:32383} Forlorn Cavern
	["Only with {item:5352} from {zone:1439}: {npc:2786}, the {object:32383}"] = "仅当有来自{zone:1439}的{item:5352}：{npc:2786}，{object:32383}",

	-- Step 56: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "顺路提示：向{npc:11865}学习{spell:197}（{object:32359}，10 银）；战士使用双手武器升级最快。",

	-- Step 57: Buliwyf Stonehand
	-- {spell:199} Two-Handed Maces · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:199} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Warrior fastest."] = "顺路提示：向{npc:11865}学习{spell:199}（{object:32359}，10 银）；战士使用双手武器升级最快。",

	-- Step 58: Buliwyf Stonehand
	-- {spell:197} Two-Handed Axes · {npc:11865} Buliwyf Stonehand · {object:32359} Military Ward
	["While you're here: learn {spell:197} from {npc:11865} ({object:32359}, 10 silver); two-handers level a Paladin fastest."] = "顺路提示：向{npc:11865}学习{spell:197}（{object:32359}，10 银）；圣骑士使用双手武器升级最快。",

	-- Step 59: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "乘地铁前往{zone:1453}",

	-- Step 60: Sprite Jumpsprocket
	-- {quest:92748} Explosive Consultation · {zone:1432} Loch Modan · {object:28027} Dwarven District · {npc:11026} Sprite Jumpsprocket
	["Still carrying {quest:92748} (you used your Hearthstone at the end of {zone:1432})? The tram comes in at the {object:28027}, where {npc:11026} stands."] = "还带着{quest:92748}（你在{zone:1432}末尾用了炉石）？地铁停在{object:28027}，{npc:11026}就站在那里。",

	-- Step 61: Baros Alexston
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:1646} Baros Alexston · {zone:1432} Loch Modan
	["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of the {zone:1432} guide; this is for a character still carrying it.)"] = "地铁在{object:28027}停靠。向西走到{object:2098}，{npc:1646}就在广场东侧。这封信原定在{zone:1432}路线末尾交还。如果还带着，可以在这里交给他。",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}：来自{area:442}的桑迪斯的信",
	-- {npc:3649} Thundris Windweaver · {area:442} Auberdine · {zone:1437} Wetlands
	["For {npc:3649}, back in {area:442} (the {zone:1437} guide)"] = "走{zone:1437}路线回到{area:442}时，交给{npc:3649}。",

	-- Step 62: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "桑德里斯的信已经交给{npc:1646}：他的回信在{object:2098}东侧等你。",

	-- Step 63: Cathedral Square
	-- {object:28027} Dwarven District · {object:2098} Cathedral Square · {npc:376} High Priestess Laurena
	["The tram comes in at the {object:28027}; walk west to the {object:2098}. {npc:376} is in the Cathedral of Light."] = "地铁在{object:28027}停靠，向西走到{object:2098}。{npc:376}在光明大教堂里。",
	-- {npc:376} High Priestess Laurena · {npc:11406} High Priest Rohan · {zone:1455} Ironforge
	["{npc:376}: {npc:11406} in {zone:1455} takes it, later"] = "{npc:376}：之后交给{zone:1455}的{npc:11406}",
	-- {npc:376} High Priestess Laurena · {npc:258785} High Priestess Mims · {zone:1455} Ironforge
	["{npc:376}: {npc:258785} in {zone:1455} takes it, later"] = "{npc:376}：之后交给{zone:1455}的{npc:258785}",
	-- {npc:376} High Priestess Laurena · {npc:11401} Priestess Alathea · {zone:1457} Darnassus
	["{npc:376}: {npc:11401} in {zone:1457} takes it, later"] = "{npc:376}：之后交给{zone:1457}的{npc:11401}",

	-- Step 64: Master Mathias Shaw
	-- {object:2100} Old Town
	["Mathias Shaw is at SI:7 in {object:2100}, south of the Keep."] = "马迪亚斯·肖尔在要塞南边{object:2100}的军情7处。",
	-- {npc:332} Master Mathias Shaw · {npc:7024} Agent Kearnen · {zone:1436} Westfall · {zone:1431} Duskwood
	["{npc:332}: {npc:7024} in {zone:1436} takes it, at the end of {zone:1431}'s second loop"] = "{npc:332}：交给{zone:1436}的{npc:7024}，{zone:1431}第二轮路线结束时会去",

	-- Step 65: Collin Mauren
	-- {object:2164} The Slaughtered Lamb · {object:2101} Mage Quarter · {npc:6122} Gakin the Darkbinder
	["{object:2164} is in the {object:2101}. Warlocks: {npc:6122} is in its cellar."] = "{object:2164}位于{object:2101}。术士：{npc:6122}在其地下室。",
	-- {npc:6122} Gakin the Darkbinder · {npc:6244} Takar the Seer · {zone:1413} Barrens
	["{npc:6122}: {npc:6244} in the {zone:1413} takes it, later"] = "{npc:6122}：之后交给{zone:1413}的{npc:6244}",

	-- Step 66: Trade District
	-- {zone:1453} Stormwind · {zone:1431} Duskwood
	["Next: training in {zone:1453}, then the road east through Elwynn and south to {zone:1431}."] = "接下来：在{zone:1453}学习技能，沿路向东穿过艾尔文森林，再向南前往{zone:1431}。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north from the glaive (Druids: south along the road from {area:442}) to the {area:448}, where {npc:11218} sleeps beside Arbal. Take his quest, open his chest for the {item:13536}, use it to wake him and lead him south along the road into {area:331} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep.\nCareful: Scripted ambushes of three mobs each attack along the road: furbolgs on the {zone:1439} stretch and undead nearer {area:413}."] = "从巨刃处向北返回（德鲁伊：从{area:442}沿路向南），前往{area:448}，{npc:11218}睡在Arbal旁边。接下他的任务，打开他的箱子取得{item:13536}，用它唤醒他，沿路向南带他进入{area:331}，前往{area:413}的{npc:11219}处。每当他睡着时，就再吹一次号角。\n小心：途中会触发伏击，每波三只怪物；{zone:1439}路段是熊怪，靠近{area:413}时则是亡灵。",
	-- ["Back north from the glaive (Druids: south along the road from {area:442}) to the {area:448}, where {npc:11218} sleeps beside Arbal. Take his quest: it gives you the {item:13536}. Use the horn to wake him and lead him south along the road to his bag at the southern edge of {zone:1439}; blow it again whenever he falls asleep. Then go on to {npc:11219} at {area:413}.\nCareful: Scripted ambushes of three mobs each attack along the road."] = "从巨刃处向北返回（德鲁伊：从{area:442}沿路向南），前往{area:448}，{npc:11218}睡在阿尔巴尔旁边。接下他的任务，任务会给你{item:13536}。用号角唤醒他，带他沿路向南走到{zone:1439}南部边缘他的背包处；每当他睡着时，就再吹一次号角。然后继续前往{area:413}找{npc:11219}。\n小心：途中会触发伏击，每波三只怪物。",
	-- ["Back north through the {area:1276}: west of {area:421}, the stardust bushes grow among the ruins."] = "向北穿过{area:1276}返回：星尘灌木长在{area:421}西边的废墟里。",
	-- ["Back to the Cathedral of Light: {npc:928} stands inside."] = "回到光明大教堂：{npc:928}站在里面。",
	-- ["Back west along the road from {npc:3916}, {area:415} is on the way to {npc:3664}: {npc:3894} is inside the building beyond the inn."] = "从{npc:3916}处沿路向西返回，前往{npc:3664}的路上会经过{area:415}：{npc:3894}在旅店后方的建筑内。",
	-- ["Back west along the road into Menethil: {npc:2096} by the road in, {npc:2111} and {npc:1480} at the inn, {npc:2086} in the keep, {npc:2094} on the west side by the docks, {npc:1242} on the pier north of the inn."] = "沿路向西返回米奈希尔港：{npc:2096}在进城的路旁，{npc:2111}和{npc:1480}在旅店，{npc:2086}在城堡里，{npc:2094}在西侧码头旁，{npc:1242}在旅店北边的栈桥上。",
	-- ["Black Oozes"] = "{npc:1032}",
	-- ["Black Oozes creep through the marsh north of the {area:1025} road, west of {npc:2093}'s camp. Any ooze may hold {npc:2111}'s bag."] = "{npc:1032}在{area:1025}道路北边、{npc:2093}营地西边的沼泽里蠕动。任何软泥怪都可能带着{npc:2111}的包。",
	-- ["Cathedral of Light"] = "光明大教堂",
	-- ["Dragonmaw camp"] = "龙喉营地",
	-- ["Escort Kerlonian to {area:413} in {zone:1440}."] = "护送克罗尼亚·恒影到{zone:1440}的{area:413}。",
	-- ["Escort {npc:11218} to {area:413} in {area:331}."] = "护送{npc:11218}到{area:331}的{area:413}。",
	-- ["Fen Creepers"] = "{npc:1040}",
	-- ["Fen Creepers hide in the marsh pools north-west of the {area:1025}."] = "{npc:1040}躲在{area:1025}西北方的沼泽水塘里。",
	-- ["Follow the coast north to the {area:414}. {npc:3846} camps on the beach; Wrathtail nagas fill the shore."] = "沿海岸向北到{area:414}。{npc:3846}在海滩上扎营；岸边满是怒尾纳迦。",
	-- ["Follow the road east to the {area:419}; {npc:3916} stands by the moonwell."] = "沿道路向东到{area:419}；{npc:3916}站在月亮井旁。",
	-- ["Follow the road east. Young Wetlands Crocolisks lurk in the pools north of the excavation site."] = "沿道路向东。{npc:1417}潜伏在挖掘场北边的水塘里。",
	-- ["Follow the road north to {area:205}, at the foot of the {area:881}. {npc:1071} stands in the dwarves' camp."] = "沿道路向北到{area:881}脚下的{area:205}。{npc:1071}站在矮人营地里。",
	-- ["Follow the road south-east from {area:413} back to {area:415}: {npc:3845} by the flight master, {npc:3691} in the inn, {npc:3894} inside."] = "从{area:413}沿路向东南返回{area:415}：{npc:3845}在飞行管理员旁，{npc:3691}在旅店，{npc:3894}在建筑里。",
	-- ["Follow the road south-east from {area:413} back to {area:415}: {npc:3845} stands by the flight master."] = "从{area:413}沿路向东南返回{area:415}：{npc:3845}站在飞行管理员旁。",
	-- ["Follow the road south-east to {area:415}, on the island in the lake."] = "沿道路向东南到湖心岛上的{area:415}。",
	-- ["For Bolvar Fordragon in {object:2117}: keep it"] = "交给{object:2117}的伯瓦尔·弗塔根公爵：先留着",
	-- ["For the giant crocolisks of the north coast, on your next visit"] = "留给北部海岸的巨型湿地鳄鱼，下次来时完成",
	-- ["For {npc:2228} in {area:271}: keep it"] = "交给{area:271}的{npc:2228}：先留着",
	-- ["For {npc:3649}, back in {area:442} (06-wetlands)"] = "回{area:442}交给{npc:3649}（06-wetlands）",
	-- ["From the {area:418} head north-west to the {area:417} and go in from the east side: {npc:3664} and his guards hold a hill inside it. Pull his guards first."] = "从{area:418}向西北走到{area:417}，从东侧进去。{npc:3664}和他的卫兵守着里面的一座小山。先把卫兵拉出来。",
	-- ["From {area:17203} take the boat to {area:442}; {npc:3649} stands at the north end of the village. Then ride south along the road through {zone:1439}."] = "从{area:17203}乘船前往{area:442}；{npc:3649}站在村子北端。然后沿道路向南骑行穿过{zone:1439}。",
	-- ["From {area:415} head south-west to the {area:412} south of the shrine: {npc:3664} and his voidwalkers hold them. Pull his guards first."] = "从{area:415}向西南前往神殿南边的{area:412}：{npc:3664}和他的虚空行者占据着那里。先引出他的守卫。",
	-- ["From {npc:3987}'s camp head south-west past {area:415} (its hand-ins wait for the way back) to the {area:412} south of the shrine: {npc:3664} and his voidwalkers hold them. Pull his guards first."] = "从{npc:3987}的营地向西南，经过{area:415}（任务等返程时再交），前往神殿南边的{area:412}，那里由{npc:3664}和他的虚空行者占据。先引出他的守卫。",
	-- ["Head south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}, by the {area:2160}."] = "向南经过{area:421}，进入{area:1276}隧道；出口在石爪山的{area:461}，就在{area:2160}旁。",
	-- ["Head west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "向西前往{area:441}岸边。泰洛尼斯躺在盐沫鱼人之间，任意鱼人均有几率掉落{item:5463}。",
	-- ["Hearth to Menethil"] = "用炉石返回米奈希尔港",
	-- ["Hearthstone on cooldown? Ride back north through the {area:1276}."] = "炉石在冷却？向北骑行穿过{area:1276}返回。",
	-- ["Kerlonian sleeps at the {area:448} in southern {zone:1439}. Use the {item:13536} to wake him and lead him south along the road into {zone:1440} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep."] = "克罗尼亚·恒影睡在{zone:1439}南部的{area:448}。使用{item:13536}唤醒他，带他沿道路向南进入{zone:1440}，到{area:413}找{npc:11219}；他每次睡着时都再吹一次号角。",
	-- ["Mosshide Fenrunners and Mistweavers roam the riverbanks just west and south of {npc:1244}; almost every one drops flint."] = "{npc:1010}和藓皮织雾者在{npc:1244}西边和南边的河岸游荡；几乎每个都会掉落燧石。",
	-- ["Mottled Raptors and Screechers roam the hills west of the excavation site."] = "{npc:1020}和杂斑尖啸龙在挖掘场西边的山丘上游荡。",
	-- ["Next: fly to {area:42}."] = "下一步：飞往{area:42}。",
	-- ["North-west from {npc:1244}: Mosshide Fenrunners and Mistweavers roam the riverbanks on the way, and almost every one drops flint. Black, Crimson and Monstrous Oozes fill {area:309}, just west of the road to {area:205} and north of Einar's camp. Any ooze there may hold {npc:2111}'s bag."] = "从{npc:1244}处向西北。途中河岸上有藓皮沼泽行者和藓皮织雾者，几乎每只都会掉落打火石。黑色软泥怪、红色软泥怪和残忍的软泥怪遍布{area:309}，就在通往{area:205}的道路西边、埃纳尔·石钳营地的北边。那里的任意软泥怪都有可能掉落{npc:2111}的背包。",
	-- ["Only if you looted {quest:337} in {zone:1431}"] = "仅当你在{zone:1431}拾取了{quest:337}",
	-- ["Only once {quest:97914} is handed in: for {npc:3649}, back in {area:442} (06-wetlands)"] = "须先交{quest:97914}：之后回{area:442}交给{npc:3649}（06-wetlands）",
	-- ["Raptor valley"] = "迅猛龙山谷",
	-- ["Ride east along the {zone:1437} road, south through {area:836} into {zone:1432} and west through the tunnel into {zone:1426} to {area:1537}."] = "沿{zone:1437}的道路向东骑行，向南穿过{area:836}进入{zone:1432}，再向西穿过隧道进入{zone:1426}，到达{area:1537}。",
	-- ["Ride south past {area:421} into the {area:1276} tunnel; it comes out in Stonetalon's {area:461}. {npc:4080} and {npc:4077} camp on the {area:1076} south-west of the crag."] = "向南骑过{area:421}，进入{area:1276}隧道；出口在石爪山脉的{area:461}。{npc:4080}和{npc:4077}在峭壁西南方的{area:1076}扎营。",
	-- ["Ride west to the shore of {area:441}. Teronis lies among the Saltspittle murlocs; any murloc can drop the {item:5463}."] = "向西骑到{area:441}岸边。泰洛尼斯的尸体躺在盐沫鱼人中间；任何鱼人都可能掉落{item:5463}。",
	-- ["South from {npc:3987}'s camp, {area:415} is on the way west: {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "从{npc:3987}的营地向南，再向西前往{area:415}：{npc:3691}在旅店里，{npc:3894}在旅店后方的建筑内。",
	-- ["South of the murlocs, {npc:3585} waits at the {area:416}."] = "在鱼人南边，{npc:3585}在{area:416}等候。",
	-- ["Take the boat from {area:17203} to {area:442} and fly to {area:702}; {npc:11401} is in the Temple of the Moon. Then fly back to {area:442}."] = "从{area:17203}乘船前往{area:442}，再飞往{area:702}；{npc:11401}在月神殿。然后飞回{area:442}。",
	-- ["Take the boat from {area:17203} to {area:442}. Join the two half pendants into the {item:15885} and cast {spell:18960}: {npc:11802} is in {area:2361}. Then fly to {area:702} (by way of {area:442})."] = "从{area:17203}乘船前往{area:442}。把两块吊坠碎片合成{item:15885}，然后施放{spell:18960}：{npc:11802}在{area:2361}。之后飞往{area:702}（途经{area:442}）。",
	-- ["Take the boat from {area:17203} to {area:442}. Join the two half pendants into the {item:15885} and cast {spell:18960}: {npc:11802} is in {area:2361}. Then {npc:11800} in {area:2361} flies Druids straight to {area:702}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "从{area:17203}乘船前往{area:442}。把两块吊坠碎片合成{item:15885}，然后施放{spell:18960}：{npc:11802}在{area:2361}。之后{area:2361}的{npc:11800}可以把德鲁伊直接送到{area:702}。{npc:11802}站在他所在建筑的楼上：从里面上楼，箭头无法区分楼层。",
	-- ["Take the portal up to the {area:1658}, then fly back to {area:442}."] = "乘传送门上到{area:1658}，然后飞回{area:442}。",
	-- ["Take the {area:2257} from {object:171524} to {zone:1453}'s {object:28027}, then walk to the {object:2098}."] = "从{object:171524}乘{area:2257}前往{zone:1453}的{object:28027}，然后步行到{object:2098}。",
	-- ["The Bluegill hovels"] = "蓝腮鱼人小屋",
	-- ["The Dragonmaw camp lies south of the road, just west of the {area:1025}: Raiders, Swamprunners and Bonewarders. {npc:2092}'s quest in {zone:1426} needs level 28."] = "龙喉营地在道路南边、{area:1025}西边不远处：龙喉袭击者、龙喉沼泽行者和龙喉白骨守卫。{npc:2092}在{zone:1426}的任务需要28级。",
	-- ["The Foulweald furbolgs live in the woods south of the road, south-east of {area:415}. The Den Watcher and the Ursas guard the den."] = "污林熊怪住在道路南边、{area:415}东南方的树林里。污林卫兵和污林巨熊怪守卫着洞穴。",
	-- ["The bigger raptors hunt in the valley just west of the dig."] = "更大的迅猛龙在挖掘场西边的山谷里捕猎。",
	-- ["The excavation site sits on the hill south of the road."] = "挖掘场位于道路南边的山丘上。",
	-- ["The raptor hills"] = "迅猛龙山丘",
	-- ["The road from {area:413} comes in by the flight master: {npc:3845} and {npc:4079} stand there, {npc:3691} in the inn, {npc:3894} inside the building beyond it."] = "从{area:413}过来的道路通向飞行管理员旁：{npc:3845}和{npc:4079}站在那里，{npc:3691}在旅店，{npc:3894}在旅店后方的建筑内。",
	-- ["The tram comes in at the {object:28027}; walk west to the {object:2098}. {npc:1646} stands at its east side, {npc:376} in the Cathedral of Light."] = "地铁在{object:28027}停靠，向西走到{object:2098}。{npc:1646}站在广场东侧，{npc:376}在圣光大教堂里。",
	-- ["The tram comes in at the {object:28027}; walk west to the {object:2098}: {npc:1646} stands at its east side. (The route hands his letter in at the end of 03-loch-modan; this is for a character still carrying it.)"] = "地铁在{object:28027}停靠；向西走到{object:2098}，{npc:1646}站在广场东侧。（本路线在03-loch-modan末尾已交还他的信；此处供仍带着信的角色交还。）",
	-- ["The {area:1025}"] = "{area:1025}",
	-- ["Three containers in the murloc hovels, south to north: the {object:261}, then the {object:142151}, then the {object:259} at the north end."] = "鱼人小屋里的三个容器，从南到北：{object:261}，然后是{object:142151}，最后是北端的{object:259}。",
	-- ["Venture Co. loggers"] = "风险投资公司伐木者",
	-- ["West of Mystral Lake, the stardust bushes grow among the ruins."] = "在密斯特拉湖以西，星尘覆盖的草丛生长在废墟中。",
	-- ["grind on Dragonmaw Raiders and Swamprunners at the Dragonmaw camp, {zone:1437}"] = "在{zone:1437}的龙喉营地刷{npc:1034}和龙喉沼泽行者",
	-- ["{item:15885}: join the two halves"] = "{item:15885}：合并两块碎片",
	-- ["{item:2611}: Mosshide Fenrunners and Mistweavers"] = "{item:2611}：藓皮沼泽行者和藓皮织雾者",
	-- ["{npc:1078}: the bigger raptors in the valley west of the dig are for your next {zone:1437} visit, at about 27"] = "{npc:1078}：挖掘场西边山谷里的较大迅猛龙，留到下次来{zone:1437}时击杀，约27级",
	-- ["{npc:11218} sleeps at the {area:448} in southern {zone:1439}. Use the {item:13536} to wake him and lead him south along the road into {area:331} to {npc:11219} at {area:413}; blow the horn again whenever he falls asleep.\nCareful: Scripted ambushes of three mobs each attack along the road: furbolgs on the {zone:1439} stretch and undead nearer {area:413}."] = "{npc:11218}睡在{zone:1439}南部的{area:448}。使用{item:13536}唤醒他，带他沿道路向南进入{area:331}，到{area:413}找{npc:11219}；他每次睡着时都再吹一次号角。\n小心：沿途会有预设的伏击，每次三个怪：{zone:1439}路段是熊怪，靠近{area:413}时是亡灵。",
	-- ["{npc:11406} and {npc:258785} are in the {object:32386}, in the {object:32362}."] = "{npc:11406}和{npc:258785}在{object:32362}的{object:32386}。",
	-- ["{npc:1242}: for {npc:2104} in the keep"] = "{npc:1242}：交给城堡里的{npc:2104}",
	-- ["{npc:1242}: offered once {quest:286} (286) is handed in; for {npc:2104} in the keep"] = "{npc:1242}：交还{quest:286}（286）后提供；交给城堡里的{npc:2104}",
	-- ["{npc:1440}, in the Royal Library"] = "{npc:1440}，在皇家图书馆",
	-- ["{npc:1444}, in the {object:2098}"] = "{npc:1444}，在{object:2098}",
	-- ["{npc:1573}, in the {object:32372}"] = "{npc:1573}，在{object:32372}",
	-- ["{npc:2086}, by the keep"] = "{npc:2086}，在城堡旁",
	-- ["{npc:2094}, by the north gate"] = "{npc:2094}，在北门旁",
	-- ["{npc:2097}, by the north gate"] = "{npc:2097}，在北门旁",
	-- ["{npc:2104} stands in {area:2103}, a short walk from {npc:1242}."] = "{npc:2104}站在{area:2103}，离{npc:1242}不远。",
	-- ["{npc:2104}, on the top floor of the keep"] = "{npc:2104}，在城堡顶层",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on."] = "{npc:210995}可能不会向所有职业提供这些任务；如果没有，就继续路线。",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on.; walks around {area:1276}: the map marks where to look"] = "{npc:210995}可能不会向所有职业提供这些任务；没有任务就继续路线。他在{area:1276}附近巡逻，地图标出了寻找范围。",
	-- ["{npc:3649}: Alexston's reply"] = "{npc:3649}：巴隆斯·阿历克斯顿的回信",
	-- ["{npc:3663}: its circles are for your next {zone:1440} visit, at about 28"] = "{npc:3663}：法阵留到下次来{zone:1440}时处理，约28级",
	-- ["{npc:3664} and his voidwalkers hold the {area:412} south of the shrine. Pull his guards first."] = "{npc:3664}和他的虚空行者占据着神殿南边的{area:412}。先拉他的卫兵。",
	-- ["{npc:3691}: {quest:990}, from {area:442} (others take it on the next {area:331} visit)"] = "{npc:3691}：交{area:442}接到的{quest:990}（其他人在下次来{area:331}时接）",
	-- ["{npc:3693} stands by the flight master, at the east end of the main street; then back west to the dock."] = "{npc:3693}站在飞行管理员旁边，位于主街东端；然后向西返回码头。",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals (23-25) wade in the lake.\nCareful: {npc:12759}, a level 27 water elemental, walks the lake's west shore among them: leave it be."] = "{npc:3885}在{area:421}东岸的{area:420}。污浊的水元素（23-25级）在湖中涉水活动。\n注意：27级水元素{npc:12759}会在湖西岸的水元素之间走动，避开它。",
	-- ["{npc:3885} stands at the {area:420} on the east shore of {area:421}. Befouled Water Elementals wade in the lake. Careful: {npc:12759}, a level 27 water elemental, walks the lake among them; she drops the bracers too, but the small elementals are the safer kills at this level."] = "{npc:3885}站在{area:421}东岸的{area:420}。污浊的水元素在湖里涉水。小心：27级水元素{npc:12759}在它们之间的湖里走动；她也会掉落护腕，但以你现在的等级，打小元素更安全。",
	-- ["{npc:3987} (25) leads the Thistlefur furbolgs at the camp north of {area:415}. Clear his guards first, one at a time.\nCareful: The furbolgs near him usually join in when he is pulled. Killing the ones along his path first lets you fight him alone."] = "25 级的{npc:3987}带领蓟皮熊怪驻扎在{area:415}北侧营地。先逐个清理守卫。\n注意：拉首领时，附近熊怪通常也会参战。先清掉他巡逻路线上的熊怪，便可单独与他战斗。",
	-- ["{npc:3987} (25) leads the Thistlefur gnolls at the camp north of {area:415}. Clear his guards first, one at a time."] = "{npc:3987}（25级）率领{area:415}北边营地的蓟皮豺狼人。先清理他的卫兵，一次一个。",
	-- ["{npc:4201}, in the hut north of them"] = "{npc:4201}，在他们北边的小屋里",
	-- ["{npc:4276} mines in the {area:2160} at the east end of the crag. Talk to him and fend off the Venture Co. raiders while he mines."] = "{npc:4276}在峭壁东端的{area:2160}采矿。和他交谈，在他采矿时击退风险投资公司的袭击者。",
	-- ["{npc:4276} mines in the {area:2160} at the east end of the crag. Talk to him and fend off the Venture Co. raiders while he mines.\nCareful: The kobolds arrive in waves. The first wave is melee fighters, and the second adds casters to the mix. Regular mobs in the mine respawn quickly and can join the fight while the waves are coming. A group is recommended."] = "{npc:4276}在峭壁东端的{area:2160}内采矿。与他交谈，并在他采矿期间击退风险投资公司的袭击者。\n注意：狗头人会分波次出现，第一波是近战敌人，第二波开始加入施法者。矿洞内普通怪刷新很快，可能在伏击期间加入战斗。建议组队。",
	-- ["{npc:482}, the cheese shop in the {object:2096}"] = "{npc:482}，在{object:2096}的奶酪店",
	-- ["{npc:4959} and {npc:482}"] = "{npc:4959}和{npc:482}",
	-- ["{npc:4982}, in the Cathedral of Light"] = "{npc:4982}，在光明大教堂",
	-- ["{npc:5082}, Mikhail and Tapoke Jahn are all at Menethil's inn; Tapoke fights you when you talk to Mikhail, but gives up once beaten. {npc:1480} stands a short walk north-east of the inn.\n{npc:2104} stands on the top floor of {area:2103}."] = "{npc:5082}、米克海尔和塔波克·贾恩都在米奈希尔的旅店里；和米克海尔交谈时塔波克会攻击你，被打败后就会认输。{npc:1480}站在旅店东北方不远处。\n{npc:2104}站在{area:2103}的顶层。",
	-- ["{object:176634}, beside him"] = "他旁边的{object:176634}",
	-- ["{object:2164} is in the {object:2101}."] = "{object:2164}在{object:2101}。",
	-- ["{quest:1009} walks the northern tip of the {area:414} with Wrathtail guards."] = "{quest:1009}带着怒尾卫兵在{area:414}北端巡逻。",
	-- ["{zone:1455} priests"] = "{zone:1455}的牧师",
}
