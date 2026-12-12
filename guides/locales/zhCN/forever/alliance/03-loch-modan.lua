-- Chinese (simplified) (zhCN): the guide forever/alliance/03-loch-modan (forever/alliance/03-loch-modan.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Boat to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Boat to {area:150}"] = "乘船去{area:150}",
	-- {area:442} Auberdine
	["Sell and repair in {area:442} first: the next stretch is a long one."] = "先在{area:442}把东西卖了、装备修好：接下来是很长一段路。",

	-- Step 2: Menethil Harbor
	-- {zone:1437} Wetlands · {zone:1440} Ashenvale · {zone:1442} Stonetalon Mountains
	["Off the boat, walk up the pier to the flight master by the inn. Nothing to take here yet: Menethil's quests are for your {zone:1437} visit, after {zone:1440} and the {zone:1442}."] = "下船后沿码头前往旅店旁的飞行管理员。这里暂时没有要接的任务：米奈希尔的任务留到你走完{zone:1440}和{zone:1442}、来{zone:1437}时再做。",

	-- Step 3: Into Loch Modan
	-- {zone:1432} Loch Modan
	["Into {zone:1432}"] = "进入{zone:1432}",
	-- {area:836} Dun Algaz · {zone:1437} Wetlands
	["Follow the road east out of Menethil and south through the {area:836} pass. Keep to the road: the {zone:1437} crocolisks and raptors beside it are over your level."] = "沿路向东离开米奈希尔，再向南穿过{area:836}山口。沿着大路走：路旁{zone:1437}的鳄鱼和迅猛龙等级都比你高。",

	-- Step 4: Algaz Station
	-- {npc:1343} Mountaineer Stormpike · {area:925} Algaz Station
	["{npc:1343} stands at the {area:925}, at the south end of the pass."] = "{npc:1343}站在{area:925}，就在山口南端。",

	-- Step 5: Mountaineer Stormpike
	-- {npc:1343} Mountaineer Stormpike · {npc:1416} Grimand Elmore
	["{npc:1343}: {npc:1416}'s package"] = "{npc:1343}：{npc:1416}的包裹",

	-- Step 6: Mountaineer Rockgar
	-- {npc:1342} Mountaineer Rockgar · {area:925} Algaz Station · {quest:455} The Algaz Gauntlet · {zone:1437} Wetlands
	["{npc:1342} stands right at {area:925}: take {quest:455} for your {zone:1437} return."] = "",
	-- {npc:1342} Mountaineer Rockgar · {zone:1437} Wetlands · {area:836} Dun Algaz
	["{npc:1342}: worked on the {zone:1437} guide's {area:836} pass"] = "",

	-- Step 7: Silver Stream Mine
	["East along the hills to the mine: the Miners' League crates sit in its tunnels among the Tunnel Rat kobolds."] = "沿山丘向东前往矿洞：矿工联盟的箱子在洞内坑道中，周围有坑道鼠狗头人。",
	-- {item:2640} Miners' Gear
	["{item:2640}, from the crates; below ground"] = "{item:2640}，开箱获得；在地下",

	-- Step 8: Back to the Algaz Station
	-- {area:925} Algaz Station
	["Back to the {area:925}"] = "返回{area:925}",

	-- Step 9: Stonewrought Dam
	["Chief Engineer Hinderweir stands on top of the dam, up the ramp at its west end."] = "主工程师辛德维尔七世站在大坝顶上，从西端的坡道上去。",

	-- Step 10: The Suspicious Barrel
	-- {object:257} Suspicious Barrel
	["The {object:257}"] = "{object:257}",
	-- plural, as words: Dark Iron Sappers = {npc:1222} Dark Iron Sapper
	["Walk east along the dam, down its eastern ramp, then back west along the foot of the dam on the land side: two Dark Iron Sappers guard the barrel. Kill them, then open the barrel: it ends this quest and starts the next."] = "沿坝顶向东走，从东端坡道下去，再沿陆地一侧的坝脚向西走：有两名黑铁工兵守着桶。杀掉他们，再打开桶：这个任务就此结束，下一个任务随之开始。",

	-- Step 11: Stonewrought Dam
	-- {npc:1093} Chief Engineer Hinderweir VII · {npc:1073} Ashlan Stonesmirk · {area:205} Dun Modr · {zone:1437} Wetlands
	["{npc:1093}: for {npc:1073} in {area:205}, on the {zone:1437} visit"] = "",

	-- Step 12: The loch
	["The loch"] = "洛克湖",
	-- {object:665289} Discarded Fishing Toolbox · {area:144} Thelsamar · {item:278051} Monogrammed Silver Hair Clip
	["South along the west shore. The {object:665289} lies on the loch bed at one of several places: east of {area:144} (48.1,39.7), a little south-west of there (45.7,43.4), or at the south end of the loch (48.7,54.4 or 50.6,53.3). If it isn't at the arrow, try the next place. Click it for the quest; the {item:278051} comes with it."] = "沿西岸向南走。{object:665289}在湖底，可能在几处位置之一：{area:144}以东（48.1,39.7）、其西南一点（45.7,43.4）、或湖南端（48.7,54.4 或 50.6,53.3）。箭头指的那处没有，就试下一处。点击它接任务，{item:278051}也会一并获得。",
	-- {object:665289} Discarded Fishing Toolbox
	["{object:665289}; underwater"] = "{object:665289}；在水下",

	-- Step 13: Thelsamar
	-- {npc:1684} Khara Deepwater · {npc:1105} Jern Hornhelm
	["{npc:1684} stands on the shore north-east of town, {npc:1105} by the inn."] = "{npc:1684}站在镇子东北的岸边，{npc:1105}在旅店旁。",

	-- Step 14: Ironband's Excavation
	-- {npc:1345} Magmar Fellhew · {npc:1344} Prospector Ironband
	["Round the south end of the loch and head east to the dig. {npc:1345} and {npc:1344} stand together at its west edge."] = "绕过湖南端，向东前往挖掘场。{npc:1345}和{npc:1344}一起站在挖掘场西侧。",

	-- Step 15: The dig site
	["The dig site"] = "挖掘场",
	-- {item:2636} Carved Stone Idol · {quest:86613} Excavation Tools
	-- plural, as words: Stonesplinter Diggers = {npc:1167} Stonesplinter Digger · Berserk Troggs = {npc:1393} Berserk Trogg
	["Stonesplinter Diggers, Geomancers and Berserk Troggs hold the dig east of Ironband; any of them can drop a {item:2636}. Piles of Excavation Tools lie around the dig: open one and right-click the tools to start {quest:86613}, then gather six.\nCareful: Berserk Troggs (19-20) enrage below 40% health."] = "铁环挖掘场里到处是碎石怪掘地工、碎石怪地卜师和狂暴穴居人，三种怪都可能掉{item:2636}。地上到处是工具堆：先打开一堆捡一个工具，在背包里右键点击它接受{quest:86613}，一共要收集六个。\n小心：狂暴穴居人（19-20级）血量低于40%时会狂暴。",
	-- {quest:86613} Excavation Tools
	["{quest:86613}: open a pile at the dig"] = "{quest:86613}：打开挖掘场的一堆工具",
	-- {quest:86613} Excavation Tools
	["Right-click the {quest:86613}"] = "右键点击{quest:86613}",

	-- Step 17: Bingles' Missing Supplies
	-- {npc:6577} Bingles Blastenheimer
	["Stop by {npc:6577} on the east shore of the loch: his four toolboxes lie on the small islands just west in the water."] = "",

	-- Step 18: The Farstrider Lodge
	-- {npc:1154} Marek Ironheart · {npc:1187} Daryl the Youngling
	["North-east to the lodge on the hill. {npc:1154} stands inside, {npc:1187} outside."] = "向东北前往山上的小屋。{npc:1154}和{npc:1187}都在屋内。",
	-- {npc:1154} Marek Ironheart
	["{npc:1154}, inside"] = "{npc:1154}，在屋内",
	-- {npc:1154} Marek Ironheart
	["{npc:1154}: the loch crocolisks below the lodge"] = "{npc:1154}：小屋下方的洛克鳄",
	-- {npc:1187} Daryl the Youngling
	["{npc:1187}: 15 minutes"] = "{npc:1187}：15分钟",

	-- Step 19: Mountain Buzzards
	-- plural, as words: Mountain Buzzards = {npc:1194} Mountain Buzzard
	["Mountain Buzzards"] = "山鹫",
	-- {quest:257} A Hunter's Boast
	-- plural, as words: Mountain Buzzards = {npc:1194} Mountain Buzzard
	["Mountain Buzzards circle the hills west and south of the lodge, back toward the dig. {quest:257} runs for 15 minutes."] = "山鹫在小屋西面和南面、通往挖掘场的山丘间盘旋。{quest:257}限时15分钟。",

	-- Step 20: Daryl the Youngling
	["12 minutes"] = "12分钟",

	-- Step 21: Elder Mountain Boars
	-- plural, as words: Elder Mountain Boars = {npc:1192} Elder Mountain Boar
	["Elder Mountain Boars"] = "老山猪",
	-- {quest:258} A Hunter's Challenge
	-- plural, as words: Elder Mountain Boars = {npc:1192} Elder Mountain Boar
	["The Elder Mountain Boars roam the hills north-west of the lodge, along the east shore. {quest:258} runs for 12 minutes: kill five and go straight back to Daryl; the crocolisks come after."] = "老山猪出没于小屋西北、沿东岸一带的山丘。{quest:258}限时12分钟：杀五只后直接回去找达瑞尔；鳄鱼之后再打。",

	-- Step 23: Daggerfang and the loch crocolisks
	-- {npc:270693} Daggerfang
	["{npc:270693} and the loch crocolisks"] = "{npc:270693}和洛克鳄",
	-- {npc:270693} Daggerfang
	-- plural, as words: Loch Crocolisks = {npc:1693} Loch Crocolisk
	["Back down to the east shore below the boars' hills: {npc:270693}, a crocolisk, patrols it among the Loch Crocolisks."] = "回到野猪所在山丘下方的东岸：鳄鱼{npc:270693}在洛克鳄群中巡逻。",
	-- {item:2924} Crocolisk Meat
	-- plural, as words: Loch Crocolisks = {npc:1693} Loch Crocolisk
	["{item:2924}: Loch Crocolisks"] = "{item:2924}：{npc:1693}",

	-- Step 25: Thelsamar
	-- {area:144} Thelsamar · {npc:1105} Jern Hornhelm · {npc:1572} Thorgrum Borrelson
	["Back west along the south shore to {area:144}: {npc:1105} by the inn, then {npc:1572} with the gryphons on the west side of town, on the way south."] = "沿南岸向西返回{area:144}：先找旅店旁的{npc:1105}，再找镇子西边狮鹫旁的{npc:1572}，正好顺路往南走。",
	-- {npc:1356} Prospector Stormpike · {zone:1455} Ironforge
	["For {npc:1356} in {zone:1455}"] = "交给{zone:1455}的{npc:1356}",

	-- Step 26: Mountaineer Ylva
	-- {npc:269185} Headsplitter · {zone:1418} Badlands
	-- plural, as words: Stonevault Cave Hunters = {npc:4856} Stonevault Cave Hunter
	["South of Thelsamar, Ylva lies dead in the mouth of a trogg cave. Take her banner, raise it beside her and hold the spot: troggs come in waves from both sides, then {npc:269185}.\nCareful: Stonevault Cave Hunters (36, elite) patrol the {zone:1418} pass just south of Ylva: stand north of the banner and pull {npc:269185} north away from the pass."] = "",
	-- {item:253247} Banner of Ironforge · {npc:269185} Headsplitter
	-- was: ["{item:253247}: raise it beside Ylva, then hold the spot until {npc:269185} comes"] = "{item:253247}：在巡山人伊尔瓦身旁竖起旗帜，守在原地，直到{npc:269185}出现。"
	["{item:253247}: raise it north of Ylva, then hold the spot until {npc:269185} comes"] = "",
	-- {npc:269185} Headsplitter
	["{npc:269185}, pulled north away from the pass"] = "",

	-- Step 27: The tunnel post
	["The tunnel post"] = "隧道哨所",
	-- {zone:1426} Dun Morogh
	["West to the dwarven post at the tunnel to {zone:1426}."] = "向西前往通往{zone:1426}的隧道口矮人哨所。",

	-- Step 28: Captain Rugelfuss
	-- {npc:1092} Captain Rugelfuss
	["{npc:1092} is inside the bunker at the tunnel post: go in by its door on the south-east side."] = "{npc:1092}在隧道哨所的地堡里：从地堡东南侧的门进去。",
	-- {npc:1092} Captain Rugelfuss
	["{npc:1092}, inside"] = "{npc:1092}，在屋内",

	-- Step 29: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "飞往{area:1537}",
	-- {area:1537} Ironforge · {area:144} Thelsamar · {zone:1426} Dun Morogh
	["You have the {area:1537} flight path: back north to {area:144}'s gryphons, quicker than walking through the tunnel and across {zone:1426}."] = "你已经开通了{area:1537}的飞行路线：向北返回{area:144}的狮鹫处，比穿过隧道再横穿{zone:1426}要快。",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "{area:144}的飞行管理员",

	-- Step 30: Into Dun Morogh
	-- {zone:1426} Dun Morogh
	["Into {zone:1426}"] = "进入{zone:1426}",
	-- {zone:1455} Ironforge · {area:144} Thelsamar
	["Through the South Gate tunnel and west along the road to {zone:1455}. Know the {zone:1455} flight path already? Fly from {area:144} instead: these two waypoints drop once you are in the city."] = "穿过南门隧道，沿路向西前往{zone:1455}。已经开通{zone:1455}的飞行路线了？那就从{area:144}直接飞过去：进城后这两个路径点会自动跳过。",

	-- Step 31: Into Ironforge
	-- {zone:1455} Ironforge
	["Into {zone:1455}"] = "进入{zone:1455}",

	-- Step 32: Ironforge
	-- {npc:1573} Gryth Thurden · {object:32372} Great Forge · {npc:1356} Prospector Stormpike · {object:32356} Hall of Explorers · {object:171524} Tinker Town
	["{npc:1573} keeps the gryphons in the {object:32372}; {npc:1356} is in the {object:32356}, north-east of it, on the way to the tram in {object:171524}."] = "{npc:1573}在{object:32372}照看狮鹫；{npc:1356}在其东北方向的{object:32356}内，前往{object:171524}的地铁时顺路经过。",
	-- {npc:1573} Gryth Thurden · {object:32372} Great Forge
	["{npc:1573}, in the {object:32372}"] = "{npc:1573}，在{object:32372}",

	-- Step 33: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "乘坐地铁前往{zone:1453}",

	-- Step 34: Elwynn Forest
	-- {zone:1453} Stormwind · {area:87} Goldshire
	["From the tram, leave {zone:1453} by the main gate and follow the road through {area:87} and east through Elwynn to Redridge."] = "下地铁后从城门离开{zone:1453}，沿大路穿过{area:87}，再一路向东穿过艾尔文森林前往赤脊山。",
	["The road east to Redridge"] = "向东去赤脊山的路",

	-- Step 35: Henze Faulk
	-- {area:86} Stone Cairn Lake · {npc:6172} Henze Faulk · {item:6866} Symbol of Life · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["From the bridge, head north to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "从桥向北前往{area:86}。{npc:6172}躺在湖南边：对他使用{item:6866}。他周围的{npc:474}带着{item:6846}。",
	-- {item:6866} Symbol of Life · {npc:6172} Henze Faulk
	["Use the {item:6866} on {npc:6172}"] = "对{npc:6172}使用{item:6866}",
	-- {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{item:6846}: Defias Rogue Wizards"] = "{item:6846}：{npc:474}",

	-- Step 36: Henze Faulk
	-- {npc:6172} Henze Faulk · {quest:1786} The Tome of Divinity · {area:86} Stone Cairn Lake · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{npc:6172} is already raised: take the next part of {quest:1786} from him, south of {area:86}. The Defias Rogue Wizards around him carry the {item:6846}."] = "{npc:6172}已经复活：在{area:86}以南从他那里接取{quest:1786}的下一部分。他周围的迪菲亚巫师（{npc:474}）身上带着{item:6846}。",

	-- Step 37: Three Corners
	-- {area:1002} Three Corners · {npc:464} Guard Parker
	["The road crosses into Redridge at {area:1002}. {npc:464} walks around the crossroads."] = "大路在{area:1002}进入赤脊山。{npc:464}就在路口附近走动。",
	-- {npc:464} Guard Parker · {area:1002} Three Corners
	["{npc:464} walks around {area:1002}: look inside the circle on the map"] = "{npc:464}在{area:1002}附近走动：查看右上角小地图显示的位置",

	-- Step 38: Lakeridge Highway
	-- {area:68} Lake Everstill · {npc:1070} Deputy Feldon
	["Follow the road along the south shore of {area:68} to the gryphon master. {npc:1070} stands by the road next to her."] = "沿{area:68}南岸的大路一直走到狮鹫管理员处，{npc:1070}就在旁边的路边。",

	-- Step 39: Lakeshire
	-- {npc:8965} Shawn · {npc:8962} Hilary · {npc:341} Foreman Oslow · {npc:415} Verner Osgood · {npc:344} Magistrate Solomon · {npc:381} Dockmaster Baren · {npc:266} Wiley the Black · {npc:379} Darcy · {npc:343} Chef Breanna
	["Cross the long bridge north into town: {npc:8965} and {npc:8962} play by the shore at its north end, {npc:341} stands there too, {npc:415} by the smithy, {npc:344} in the town hall, {npc:381} on the docks, {npc:266} upstairs in the inn and {npc:379} and {npc:343} inside it."] = "向北穿过长桥进镇：{npc:8965}和{npc:8962}在桥北端的岸边玩耍，{npc:341}也在那里；{npc:415}在铁匠铺旁，{npc:344}在市政厅，{npc:381}在码头，{npc:266}在旅店楼上，{npc:379}和{npc:343}也在旅店内。",
	-- {npc:415} Verner Osgood · {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:415}: for {npc:514} in {area:87}"] = "{npc:415}：交给{area:87}的{npc:514}",
	-- {npc:344} Magistrate Solomon · {npc:466} General Marcus Jonathan · {zone:1453} Stormwind
	["{npc:344}, in the town hall: for {npc:466} in {zone:1453}"] = "{npc:344}，在市政厅：交给{zone:1453}的{npc:466}",
	-- {npc:266} Wiley the Black
	["{npc:266}, in the inn; upstairs"] = "{npc:266}，在旅店楼上",
	-- {npc:379} Darcy
	["{npc:379}, inside"] = "{npc:379}，在里面",
	-- {npc:343} Chef Breanna
	["{npc:343}, inside"] = "{npc:343}，在屋里",

	-- Step 40: Guard Parker
	-- {area:1002} Three Corners
	["West along the road to {area:1002} first; the gnolls are on the way back east."] = "先沿大路向西到{area:1002}，豺狼人在回程往东的路上。",

	-- Step 41: Lakeridge Highway: kill these as you meet them
	-- {area:1001} Lakeridge Highway
	["{area:1001}: kill these as you meet them"] = "{area:1001}：沿途击杀以下目标",
	-- {area:1002} Three Corners
	-- plural, as words: Redridge Mongrels = {npc:423} Redridge Mongrel · Great Goretusks = {npc:547} Great Goretusk · Dire Condors = {npc:428} Dire Condor
	["Redridge Mongrels and Thrashers hold the hills east of {area:1002}, north of the road; Poachers camp south of the road. Great Goretusks root around the same hills and Dire Condors circle south of the lake; Tarantulas crawl round {area:1002}."] = "{npc:423}和赤脊山鞭笞者占着{area:1002}东边、大路北侧的山丘；偷猎者在路南边扎营。{npc:547}在同一片山丘拱土，{npc:428}在湖的南边盘旋；狼蛛在{area:1002}一带爬行。",
	-- {item:280911} Spiked Collar
	-- plural, as words: Redridge Thrashers = {npc:712} Redridge Thrasher
	["{item:280911}: Redridge Thrashers"] = "{item:280911}：赤脊山鞭笞者",
	-- {item:1081} Crisp Spider Meat
	["{item:1081}: Tarantulas"] = "{item:1081}：狼蛛掉落",

	-- Step 42: Deputy Feldon
	-- {npc:1070} Deputy Feldon
	["East along the road to the gryphon master; {npc:1070} stands beside her."] = "沿路向东前往狮鹫管理员；{npc:1070}站在她旁边。",

	-- Step 43: Sunken Chest
	-- {area:68} Lake Everstill · {item:1467} Spotted Sunfish
	-- plural, as words: Murloc Flesheaters = {npc:422} Murloc Flesheater · Lake Threshers = {npc:14357} Lake Thresher
	["Back toward town, swim east from the bridge into {area:68}; the chest lies on the lake bed beside a sunken boat. Murloc Flesheaters and Tidecallers line the south shore around it: any of them can carry a {item:1467}.\nCareful: Lake Threshers, level 25 elites, swim in the lake: keep your distance from them while you dive for the chest."] = "往镇子方向回走，从桥边向东游进{area:68}：箱子就在湖床上、沉船旁。{npc:422}和鱼人潮行者在南岸一带出没，每个都可能带着{item:1467}。\n小心：{npc:14357}是25级精英，在湖里游动：潜水找箱子时与它们保持距离。",
	-- {item:1309} Oslow's Toolbox
	["{item:1309}; underwater"] = "{item:1309}；水下",

	-- Step 44: Hilary's Necklace
	-- {object:154357} Glinting Mud
	["Then west under the bridge: a {object:154357} mound on the lake bed beside town holds the necklace. Only one mound shows at a time, anywhere from under the dock to past the bridge."] = "然后向西游到桥下：镇子旁的湖底有一堆{object:154357}，项链就在里面。每次只出现一堆，可能在码头下方到桥另一侧之间的任何位置。",
	-- {quest:3741} Hilary's Necklace
	["{quest:3741}; underwater"] = "{quest:3741}；在水下",

	-- Step 45: Lakeshire
	-- {npc:8962} Hilary · {npc:341} Foreman Oslow · {npc:381} Dockmaster Baren · {npc:342} Martie Jainrose · {npc:379} Darcy · {npc:343} Chef Breanna
	["Through town east to west: {npc:8962} and {npc:341} at the north end of the bridge, {npc:381} on the docks, then {npc:342}'s garden at the west end; {npc:379} and {npc:343} are in the inn."] = "从东向西穿过镇子：{npc:8962}和{npc:341}在桥北端，{npc:381}在码头，然后去镇子西端{npc:342}的花园；{npc:379}和{npc:343}在旅店内。",
	-- {zone:1436} Westfall
	["Its pikes and rivets come from the gnolls north of the lake, on the loop after {zone:1436}"] = "所需的铁矛和铁铆钉由湖北面的豺狼人掉落，完成{zone:1436}后绕行时再收集",

	-- Step 46: Dockmaster Baren
	-- {npc:381} Dockmaster Baren · {quest:150} Murloc Poachers · {area:69} Lakeshire
	["From level 20 {npc:381} gives {quest:150}: take it now if he offers it (otherwise on the last {area:69} stop). Its murlocs are for your next Redridge visit, at about 24."] = "20级后{npc:381}会给{quest:150}：现在能接就接（接不到就等最后一趟到{area:69}时再接）。这个任务的鱼人留到下次来赤脊山再打，约24级。",
	-- {npc:381} Dockmaster Baren
	["{npc:381}, on the docks"] = "{npc:381}，在码头",

	-- Step 47: Goldshire
	-- {area:1002} Three Corners · {area:87} Goldshire
	["West out of Redridge by {area:1002} and along the road through Elwynn to {area:87}."] = "从{area:1002}向西离开赤脊山，沿大路穿过艾尔文森林到{area:87}。",

	-- Step 48: Smith Argus
	-- {npc:514} Smith Argus · {area:87} Goldshire
	["{npc:514} works at the {area:87} smithy."] = "{npc:514}在{area:87}的铁匠铺干活。",

	-- Step 49: Stormwind's gate
	-- {zone:1453} Stormwind
	["{zone:1453}'s gate"] = "{zone:1453}的城门",
	-- {npc:234} Gryan Stoutmantle · {zone:1436} Westfall · {area:87} Goldshire · {zone:1453} Stormwind · {npc:466} General Marcus Jonathan · {object:2096} Trade District · {area:69} Lakeshire · {area:1617} Valley of Heroes
	["No Defias Brotherhood from Wiley (it starts with {npc:234}'s letter in {zone:1436}): skip {zone:1436}. North along the road from {area:87} to {zone:1453}: {npc:466} sits on his horse at the far end of the bridge outside the main gate. Then the gryphons in the {object:2096}, back to {area:69}.\nIf {npc:466} isn't at the arrow, he is walking his horse along the {area:1617} nearby: look along the avenue or wait a moment."] = "如果没从黑衣威利那里接到「迪菲亚兄弟会」（任务线从{zone:1436}的{npc:234}那封信开始），就跳过{zone:1436}。从{area:87}沿大路向北到{zone:1453}，{npc:466}骑马停在城门外大桥的远端。然后去{object:2096}乘狮鹫飞回{area:69}。\n如果箭头指的位置找不到{npc:466}，他就在附近的{area:1617}骑马慢行。沿大道找找，或原地等一会儿。",
	-- {npc:466} General Marcus Jonathan
	["{npc:466}, outside the main gate"] = "{npc:466}，在城门里",

	-- Step 50: Westfall
	-- {zone:1436} Westfall
	["West through Westbrook into {zone:1436}."] = "向西穿过西泉，进入{zone:1436}。",

	-- Step 51: Sentinel Hill
	-- {area:108} Sentinel Hill · {npc:234} Gryan Stoutmantle
	["Down the road to {area:108}. {npc:234} stands at the top of the stone tower."] = "沿路前往{area:108}。{npc:234}站在石塔顶上。",
	-- {npc:332} Master Mathias Shaw · {zone:1453} Stormwind
	["For {npc:332} in {zone:1453}"] = "交给{zone:1453}的{npc:332}",

	-- Step 52: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "飞往{zone:1453}",
	-- {area:108} Sentinel Hill
	["{area:108} flight master"] = "{area:108}的飞行管理员",

	-- Step 53: Stormwind
	-- {npc:332} Master Mathias Shaw · {object:2100} Old Town · {npc:466} General Marcus Jonathan · {object:2096} Trade District · {area:1617} Valley of Heroes
	["{npc:332} is upstairs in the SI:7 building in {object:2100}: the stairs are hard to see at first. {npc:466} sits on his horse at the far end of the bridge outside the main gate, then back to the gryphons in the {object:2096}.\nIf {npc:466} isn't at the arrow, he is walking his horse along the {area:1617} nearby: look along the avenue or wait a moment."] = "{npc:332}在{object:2100}的军情七处大楼楼上，楼梯不太显眼。{npc:466}骑马停在城门外大桥的远端，之后回{object:2096}的狮鹫飞行点。\n如果箭头指的位置找不到{npc:466}，他就在附近的{area:1617}骑马慢行。沿大道找找，或原地等一会儿。",
	-- {npc:332} Master Mathias Shaw
	["{npc:332}, SI:7; upstairs"] = "{npc:332}，军情七处（SI:7）；楼上",

	-- Step 54: Sentinel Hill
	-- {npc:234} Gryan Stoutmantle
	["{npc:234}, at the top of the tower"] = "{npc:234}，在塔顶",

	-- Step 55: Moonbrook and the Defias hills
	-- {area:20} Moonbrook
	["{area:20} and the Defias hills"] = "{area:20}和匕首岭",
	-- {area:20} Moonbrook · {area:1581} The Deadmines
	-- plural, as words: Defias Pathstalkers = {npc:121} Defias Pathstalker
	["Defias Pathstalkers and Knuckledusters walk {area:20}; Highwaymen (level 17) patrol the hills south and east of it in pairs: pull them apart. {area:1581} entrance in the smithy is a group dungeon.\nCareful: The camps in the hills hold mixed groups of Defias, so it is easy to pull more than one at a time if you are low level."] = "{npc:121}和迪菲亚拳匪在{area:20}巡逻；迪菲亚路霸（17级）成对在它南边和东边的匕首岭巡逻：把它们分开拉。铁匠铺里的{area:1581}入口是小队地下城。\n小心：匕首岭上的营地有混编的迪菲亚，如果你等级低，很容易一次拉到不止一个。",
	-- {item:254676} Suspicious Industrial Supplies · {area:20} Moonbrook
	["{item:254676}, from the crates around {area:20}"] = "{item:254676}，来自{area:20}周围的箱子",

	-- Step 56: The Defias Messenger
	-- {npc:550} Defias Messenger
	["The {npc:550}"] = "{npc:550}",
	-- {area:20} Moonbrook · {npc:550} Defias Messenger · {area:113} Gold Coast Quarry · {area:111} Jangolode Mine
	["South along the road to {area:20}. The {npc:550} starts in front of the {area:20} smithy and walks north to the {area:113} and the back of the {area:111}, then back: look along his road. Slow him when he runs at 30% health."] = "沿大路向南到{area:20}。{npc:550}从{area:20}铁匠铺前出发，向北走到{area:113}和{area:111}后面，再往回走：沿着他这条路线找。他血量掉到30%会开始逃跑，记得给他减速。",
	-- {item:1381} A Mysterious Message · {npc:550} Defias Messenger
	["{item:1381}: the {npc:550}"] = "{item:1381}：{npc:550}掉落",

	-- Step 57: Half Pendant of Aquatic Endurance
	-- {area:113} Gold Coast Quarry · {object:177790} Strange Lockbox
	["Druids on Trial of the Sea Lion: from the {area:113}, west to the shore and north along it. The {object:177790} lies on the sea floor off the coast (about 18,33); then back south along the coast to the lighthouse."] = "进行海狮试炼的德鲁伊：从{area:113}向西到海岸，再沿海岸向北。{object:177790}位于近海海底（约18,33）；然后沿海岸向南返回灯塔。",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177790} Strange Lockbox
	["{item:15882}: the {object:177790}"] = "{item:15882}：{object:177790}",

	-- Step 58: Westfall Lighthouse
	-- {area:20} Moonbrook · {npc:392} Captain Grayson · {npc:391} Old Murk-Eye
	["South-west from {area:20} to the lighthouse on the point: {npc:392} waits on its steps. {npc:391} walks the beach and the shallows north-east of it among the murlocs: pull him away from the Oracles."] = "从{area:20}向西南到海角上的灯塔：{npc:392}在台阶上等着。{npc:391}在灯塔东北的海滩和浅滩一带活动，混在鱼人堆里：把他从神谕者身边引开。",
	-- {npc:392} Captain Grayson · {npc:391} Old Murk-Eye
	["{npc:392}: clear the murlocs along the beach while hunting {npc:391}"] = "",
	-- {item:3636} Scale of Old Murk-Eye · {npc:391} Old Murk-Eye
	["{item:3636}: {npc:391}, on the beach north-east of the lighthouse"] = "{item:3636}：{npc:391}，在灯塔东北的海滩",

	-- Step 59: Captain Grayson
	-- {zone:1436} Westfall · {npc:392} Captain Grayson
	-- plural, as words: Harvest Watchers = {npc:114} Harvest Watcher
	["Kept five Flasks of Oil from {zone:1436}'s Harvest Watchers? {npc:392} takes them for his lighthouse fire."] = "从{zone:1436}的{npc:114}身上留了五瓶灯油吗？{npc:392}要拿去给灯塔点火。",

	-- Step 60: Sentinel Hill
	-- {area:108} Sentinel Hill · {npc:467} The Defias Traitor
	["Back north up the road to {area:108}. {npc:467} waits at the foot of the tower ramp; if he is missing, someone is escorting him and he is back within minutes."] = "向北沿路返回{area:108}。{npc:467}在通往塔的坡道底部；如果不在，就是有人正在护送他，几分钟内便会回来。",

	-- Step 61: The Defias Traitor
	-- {area:20} Moonbrook
	["Stay with the traitor as he walks south to {area:20}; he does not stop for fights, so clear what follows him. His walk ends at the Defias hideout below {area:20}."] = "一路跟紧叛徒往南走到{area:20}；他不会停下来打架，跟上来的怪都得你清掉。他最后会停在{area:20}下方的迪菲亚藏身处。",
	-- {npc:467} The Defias Traitor
	["{npc:467}, at the foot of the tower ramp"] = "{npc:467}，在通往塔的坡道底部",

	-- Step 62: Gryan Stoutmantle
	-- {npc:234} Gryan Stoutmantle · {area:1581} The Deadmines · {npc:639} Edwin VanCleef · {npc:820} Scout Riell · {quest:214} Red Silk Bandanas
	["Back north to {npc:234}. For your {area:1581} run he then sends you after {npc:639}, and {npc:820}, beside him at the top of the tower, wants {quest:214}. Look for a group now if you have none yet."] = "向北返回{npc:234}处。为{area:1581}之行，他随后会派你去对付{npc:639}；他身边塔顶上的{npc:820}需要{quest:214}。如果还没有队伍，现在就开始找。",
	-- {npc:820} Scout Riell
	["{npc:820}, at the top of the tower"] = "{npc:820}，在塔顶",

	-- Step 63: The Deadmines
	-- {area:1581} The Deadmines · {area:20} Moonbrook · {quest:214} Red Silk Bandanas · {npc:639} Edwin VanCleef · {zone:1453} Stormwind
	["{area:1581} is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its door is the mine below {area:20}, where the traitor led you: the portal is at the far end of the mine's tunnels.\nInside: the Defias drop the {quest:214}, and {npc:639} waits on the ship at the end. Open the Unsent Letter he drops: its quest goes to {zone:1453}, where this guide hands it in."] = "{area:1581}是适合17-24级左右五人小队的地下城，完整打一次约需一小时。入口是{area:20}下方的矿井，就是叛徒带你去过的地方：传送门在矿井隧道的最深处。\n副本内：迪菲亚掉落{quest:214}的物品，{npc:639}在尽头的船上等着。打开他掉落的未寄出的信：信开启的任务要交到{zone:1453}，本指南会在那里交还。",
	-- {item:915} Red Silk Bandana
	["{item:915}: the Defias"] = "{item:915}：迪菲亚",

	-- Step 64: Gryan Stoutmantle
	-- {area:108} Sentinel Hill · {npc:234} Gryan Stoutmantle
	["Out of the mine and north up the road to {area:108}: {npc:234} stands at the top of the tower."] = "出矿井后沿路向北前往{area:108}：{npc:234}站在塔顶。",

	-- Step 65: Scout Riell
	-- {npc:820} Scout Riell · {area:108} Sentinel Hill
	["{npc:820} keeps watch at the top of the {area:108} tower."] = "{npc:820}在{area:108}的塔顶放哨。",

	-- Step 66: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "飞往{area:69}",

	-- Step 67: Sentinel Hill
	-- {npc:234} Gryan Stoutmantle
	["Back north to {npc:234} and the gryphons."] = "向北返回{npc:234}和狮鹫处。",

	-- Step 68: Lakeshire
	-- {npc:415} Verner Osgood · {npc:344} Magistrate Solomon
	["From the gryphons, over the bridge into town: {npc:415} by the smithy, {npc:344} in the town hall."] = "从狮鹫处过桥进镇：{npc:415}在铁匠铺旁，{npc:344}在市政厅。",
	-- {npc:344} Magistrate Solomon
	["{npc:344}, in the town hall"] = "{npc:344}，在市政厅",

	-- Step 69: Redridge Canyons
	-- {spell:133} Fireball
	-- plural, as words: Redridge Brutes = {npc:426} Redridge Brute · Iron Pikes = {item:2856} Iron Pike · Black Dragon Whelps = {npc:441} Black Dragon Whelp
	["Redridge Brutes and Mystics hold the hills north and north-west of town; both carry the Iron Pikes and Rivets. Black Dragon Whelps nest in the same hills.\nCareful: The whelps cast {spell:133} from range, and the gnolls run for help at low health."] = "{npc:426}和赤脊山秘法师占着镇子北边和西北边的山丘，两种怪都带铁矛和铁铆钉；{npc:441}也在同一片山丘上筑巢。\n小心：雏龙会远程放{spell:133}，豺狼人血少了会跑去叫帮手。",
	-- {item:1221} Underbelly Whelp Scale
	-- plural, as words: Black Dragon Whelps = {npc:441} Black Dragon Whelp
	["{item:1221}: Black Dragon Whelps"] = "{item:1221}：黑龙雏龙掉落",

	-- Step 70: Lakeshire
	-- {npc:415} Verner Osgood · {npc:341} Foreman Oslow · {npc:381} Dockmaster Baren
	["Back down into town: {npc:415} by the smithy, {npc:341} at the north end of the bridge, {npc:381} on the docks."] = "下山回镇：{npc:415}在铁匠铺旁，{npc:341}在桥北端，{npc:381}在码头。",
	-- {npc:381} Dockmaster Baren
	["{npc:381}, on the docks: the murlocs are for your next Redridge visit"] = "{npc:381}，在码头：鱼人留到下次来赤脊山时再打",

	-- Step 71: Fly to Stormwind
	-- {area:442} Auberdine · {zone:1439} Darkshore · {zone:1453} Stormwind
	["Back to {area:442} for {zone:1439}'s southern loops: the gryphon to {zone:1453}, then the boat from the harbour. The hearthstone is bound in {area:442} since the first {zone:1439} visit, and these steps drop once you are in {zone:1439}."] = "回{area:442}走{zone:1439}南部的路线。先坐狮鹫飞往{zone:1453}，再去港口乘船。第一次到{zone:1439}时就已把炉石绑在{area:442}。进入{zone:1439}后，这几步会自动隐藏。",
	-- {area:69} Lakeshire
	["{area:69} flight master"] = "{area:69}的飞行管理员",

	-- Step 73: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {object:28027} Dwarven District
	["{npc:1646} stands at the east side of {object:2098}, on the way from the {object:28027} to the harbour."] = "{npc:1646}站在{object:2098}东侧，在从{object:28027}去港口的路上。",
	-- {npc:1646} Baros Alexston · {area:442} Auberdine
	["{npc:1646}: Thundris' letter from {area:442}"] = "{npc:1646}：来自{area:442}的桑迪斯的信",
	-- {npc:3649} Thundris Windweaver
	["For {npc:3649}, where the boat lands"] = "交给{npc:3649}，在船靠岸的地方",

	-- Step 74: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square
	["Thundris' letter is already with {npc:1646}: his reply waits at the east side of {object:2098}."] = "桑德里斯的信已经交给{npc:1646}：他的回信在{object:2098}东侧等你。",

	-- Step 75: Gazin Tenorm
	-- {npc:6173} Gazin Tenorm · {npc:6171} Duthorian Rall · {object:2098} Cathedral Square
	["{npc:6173} and {npc:6171} are in the Cathedral of Light, on {object:2098}, on the way to the harbour."] = "{npc:6173}和{npc:6171}在光明大教堂内，位于{object:2098}，在去港口的路上。",
	["Cathedral of Light"] = "光明大教堂",
	-- {npc:6171} Duthorian Rall
	["{npc:6171}: Redemption"] = "{npc:6171}：救赎",

	-- Step 76: Class trainer
	["Class trainer"] = "职业训练师",
	-- {object:2100} Old Town · {object:2101} Mage Quarter · {object:28027} Dwarven District
	["Train on the way to the harbour: {object:2100} (Warriors, Rogues), the Cathedral of Light (Paladins, Priests), the {object:2101} (Mages, Warlocks), the {object:28027} (Hunters)."] = "去港口的路上顺便训练：{object:2100}（战士、潜行者），光明大教堂（圣骑士、牧师），{object:2101}（法师、术士），{object:28027}（猎人）。",

	-- Step 77: Baros Alexston
	-- {npc:1646} Baros Alexston · {quest:389} Bazil Thredd · {area:717} Stockade
	["{npc:1646}, the city architect, is on your way west to the harbour. His next errand, {quest:389}, leads into the {area:717}: it is for a {area:717} run at about 29, so leave it unless you chose that dungeon."] = "城市建筑师{npc:1646}就在你向西去港口的路上。他的下一个任务{quest:389}通往{area:717}：那是29级左右{area:717}之行的任务，除非你选择了这个地下城，否则先不要接。",

	-- Step 78: Baros Alexston
	-- {area:717} Stockade · {zone:1453} Stormwind
	["For your {area:717} run, later in {zone:1453}: keep it until then."] = "为之后在{zone:1453}的{area:717}之行做准备：先留着，到时再用。",
	-- {npc:1646} Baros Alexston · {npc:1719} Warden Thelwater · {area:717} Stockade
	["{npc:1646}: for {npc:1719}, at the {area:717}'s gate"] = "{npc:1646}：交给{area:717}大门处的{npc:1719}",

	-- Step 79: Argos Nightwhisper
	-- {npc:4984} Argos Nightwhisper · {npc:8997} Gershala Nightwhisper · {area:442} Auberdine
	["On the way to the harbour: {npc:4984}'s message goes to {npc:8997} in {area:442}, beside Terenthis, where the boat lands."] = "去港口时带上{npc:4984}的口信，交给{npc:8997}。她就在{area:442}船靠岸的地方，特伦希斯旁边。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to {area:442} for {zone:1439}'s southern loops: the gryphon to {zone:1453}, then the boat from the harbour. Hearthstone ready (bound in {area:442} since the first {zone:1439} visit)? Use it instead: these steps drop once you are in {zone:1439}."] = "返回{area:442}，继续{zone:1439}南边的路线：先坐狮鹫到{zone:1453}，再从港口坐船。炉石可用（自第一次来{zone:1439}起就绑定在{area:442}）？那就直接用炉石：一到{zone:1439}，这些步骤就会自动消失。",
	-- ["Back toward town, swim east from the bridge into {area:68}; the chest lies on the lake bed beside a sunken boat. Murloc Flesheaters and Tidecallers line the south shore around it: any of them can carry a {item:1467}."] = "往镇子方向回走，从桥边向东游进{area:68}：箱子就在湖床上、沉船旁。{npc:422}和鱼人潮行者在南岸一带出没，每个都可能带着{item:1467}。",
	-- ["Elder Mountain Boars and {npc:270693}"] = "老山猪和{npc:270693}",
	-- ["No Defias Brotherhood from Wiley (it starts with {npc:234}'s letter in {zone:1436}): skip {zone:1436}. North along the road from {area:87} to {zone:1453}: {npc:466} sits on his horse at the far end of the bridge outside the main gate. Then the gryphons in the {object:2096}, back to {area:69}."] = "不要从威利那里接「迪菲亚兄弟会」（它由{zone:1436}里{npc:234}的信开启）：跳过{zone:1436}。从{area:87}沿大路向北到{zone:1453}：{npc:466}骑着马守在城门里大桥的尽头。然后去{object:2096}的狮鹫处，飞回{area:69}。",
	-- ["South along the west shore. A {object:665289} lies on the loch bed east of {area:144} (it moves between several spots): open it for the {item:278051}, which starts the quest."] = "沿西岸向南走。{area:144}东面的湖底有一个{object:665289}（会在几处位置间变换）：打开可获得{item:278051}，用它接任务。",
	-- ["South of Thelsamar, Ylva lies dead in the mouth of a trogg cave. Take her banner, raise it beside her and hold the spot: troggs come in waves from both sides, then {npc:269185}.\nCareful: Stonevault Cave Hunters (36, elite) hold the pass just south of Ylva, toward the {zone:1418}: stay by the banner and don't chase troggs south."] = "塞尔萨玛南边，伊尔瓦的遗体躺在一个穴居人洞口。右键点击背包里的旗帜，将它竖在遗体旁并守住：穴居人会从两侧分波来袭，最后出现{npc:269185}。\n小心：石窟猎手（36级，精英）守在伊尔瓦南边、通往{zone:1418}的山口：待在旗帜旁，别向南追穴居人。",
	-- ["The Elder Mountain Boars roam the hills north-west of the lodge, along the east shore. {npc:270693}, a crocolisk, patrols the shore below them. {quest:258} runs for 12 minutes."] = "老山猪出没于小屋西北、东岸沿线的山丘。鳄鱼{npc:270693}在山丘下方的岸边巡逻。{quest:258}限时12分钟。",
	-- ["Through the South Gate tunnel and west along the road to {zone:1455}."] = "穿过南门隧道，沿路向西前往{zone:1455}。",
	-- ["{item:253247}: raise it beside Ylva, then hold the spot until {npc:269185} comes"] = "{item:253247}：在巡山人伊尔瓦身旁竖起旗帜，守在原地，直到{npc:269185}出现。",
	-- ["{npc:261} guards the bridge on this road east, past the {area:91}: {npc:240}'s {quest:35}, from your walk through {area:87}, goes to him."] = "{npc:261}守在向东大路的桥上、{area:91}以东：你在{area:87}从{npc:240}那里接的{quest:35}就交给他。",
	-- ["{npc:332} is upstairs in the SI:7 building in {object:2100}: the stairs are hard to see at first. {npc:466} sits on his horse at the far end of the bridge outside the main gate, then back to the gryphons in the {object:2096}."] = "{npc:332}在{object:2100}的军情七处（SI:7）大楼楼上：楼梯起初不太显眼。{npc:466}骑着马守在城门里大桥的尽头；之后返回{object:2096}的狮鹫处。",
	-- ["{npc:341}: {quest:98386}, for your next Redridge visit"] = "{npc:341}：{quest:98386}，留到下次来赤脊山时再做",
	-- ["{npc:382}: the Blackrock camps are for your next Redridge visit, at about 24"] = "{npc:382}：黑石营地留到下次约24级来赤脊山时再做",
}
