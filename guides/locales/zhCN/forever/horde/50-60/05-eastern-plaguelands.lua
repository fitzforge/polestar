-- Chinese (simplified) (zhCN): the guide forever/horde/50-60/05-eastern-plaguelands (forever/horde/50-60/05-eastern-plaguelands.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1448} Felwood
	["Western & {zone:1423} & {zone:1448}"] = "西瘟疫之地、{zone:1423}、{zone:1448}",
	-- {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood · {zone:1452} Winterspring
	-- was: ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152}和东西两片瘟疫之地，然后是{zone:1448}和{zone:1452}。"
	["{area:152} and both Plaguelands, then {area:1237}, {zone:1448} and {zone:1452}."] = "",

	-- Step 1: The Bulwark
	-- {area:199} Felstone Field · {area:152} The Bulwark · {npc:11055} Shadow Priestess Vandis
	["Back west along the road from {area:199} to the {area:152}: {npc:11055} takes the cauldron's report."] = "从{area:199}沿路向西返回{area:152}，把大锅的报告交给{npc:11055}。",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: his termites are in {area:2627}, later in this guide"] = "{npc:11615}要的白蚁在{area:2627}，按本指南稍后会去那里。",

	-- Step 2: Dalson's Tears
	-- {area:199} Felstone Field · {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears
	["East along the road past {area:199}, {npc:11077} carries the key to the cauldron at {area:200}."] = "沿路向东，经过 {area:199} 后可找到 {npc:11077}。他带着 {area:200} 的瘟疫之锅钥匙。",

	-- Step 4: Dalson's Tears farmhouse
	-- {area:200} Dalson's Tears
	["{area:200} farmhouse"] = "{area:200}的农舍",
	-- {area:200} Dalson's Tears · {npc:10816} Wandering Skeleton · {npc:10836} Farmer Dalson
	["While at {area:200}, the diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} (55) carries the outhouse key; {npc:10836} (56) comes out when you open the outhouse and carries the cabinet key."] = "",

	-- Step 6: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152}."] = "向西前往 {area:152}。",

	-- Step 7: Mulgris Deepriver
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "你在路线之前来这里时错过了这一步：现在先做它。它很快，还会开启后面的任务。",
	["Inside"] = "在里面",

	-- Step 10: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} The Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Ride east past {area:200} to the {area:202} farmhouse: {npc:10739} waits inside, and his bears roam the hills north and east of it. Leave {npc:11076} (56) until after Andorhal."] = "",

	-- Step 11: Diseased Grizzlies
	["Diseased Grizzlies"] = "生病的灰熊",
	["Careful: the grizzlies are 55-56: pull them one at a time."] = "小心，灰熊是55-56级，一次只引一只。",

	-- Step 12: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{npc:10739}: {quest:4987}, for {npc:5770} in {zone:1456} later in this guide"] = "",

	-- Step 13: Sorrow Hill
	-- {area:202} The Writhing Haunt · {area:197} Sorrow Hill · {npc:10927} Marlene Redpath · {npc:10926} Pamela Redpath · {area:2262} Darrowshire
	["Ride south from the {area:202} to {area:197}: {npc:10927} stands upstairs in the house by the road and sends you across the bridge to {npc:10926} in {area:2262}."] = "",
	-- {npc:10927} Marlene Redpath
	["{npc:10927}, upstairs"] = "{npc:10927}，在楼上",

	-- Step 14: Pamela Redpath
	-- {zone:1423} Eastern Plaguelands · {area:2262} Darrowshire · {npc:10926} Pamela Redpath
	["Cross the Thondroril bridge east into the {zone:1423} and follow the southern edge to {area:2262}: {npc:10926}'s ghost stands in the ruins."] = "",

	-- Step 15: Pamela's Doll
	-- {npc:10926} Pamela Redpath
	["The doll's head and its two sides are in the houses around {npc:10926}."] = "洋娃娃的头、左半身和右半身都在 {npc:10926} 附近的房子里。",

	-- Step 16: Pamela Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["a message for {npc:11063} at {area:2268}"] = "带给{area:2268}的{npc:11063}的口信",

	-- Step 17: Sorrow Hill
	-- {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {npc:10936} Joseph Redpath
	["Ride back west across the bridge to {npc:10927} at {area:197}; {npc:10936}'s monument is in the graveyard behind her house."] = "",

	-- Step 18: Andorhal watchtowers and silos
	["Andorhal watchtowers and silos"] = "安多哈尔的哨塔和粮仓",
	-- {npc:10667} Chromie · {quest:4971} A Matter of Time · {quest:5154} The Annals of Darrowshire · {item:12815} Beacon Torch · {npc:10996} Fallen Hero
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord
	["Ride north-west into Andorhal: {npc:10667} waits upstairs in the ruined inn on the west side of town. Turn in Joseph's monument and take both {quest:4971} and {quest:5154}, then mark the four towers with the {item:12815} and summon Temporal Parasites (55-57) by the northern silos.\nCareful: a {npc:10996} (58-59 elite) can stand north of the town hall; keep to the south-west doorway for the Annals. Skeletal Warlords (56-57 elites) stand by the first and second towers: mark from the far side once they turn away."] = "",
	-- {npc:10667} Chromie
	["{npc:10667}, upstairs"] = "{npc:10667}：在楼上",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "用{item:12815}标记{npc:10903}",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "用{item:12815}标记{npc:10904}",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "用{item:12815}标记{npc:10905}",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "用{item:12815}标记{npc:10902}",

	-- Step 19: The Annals of Darrowshire
	-- {npc:10996} Fallen Hero
	-- plural, as words: Musty Tomes = {object:176150} Musty Tome
	["Enter Andorhal's town hall from the south-west side, clear of the {npc:10996} north of the hall, and open Musty Tomes until you find the Annals."] = "",

	-- Step 20: Chromie
	["Upstairs"] = "在楼上",

	-- Step 21: Counting Out Time
	-- {npc:10667} Chromie · {npc:1805} Flesh Golem
	["The lockboxes sit in Andorhal's ruined houses around {npc:10667}'s inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A {npc:1805}, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it."] = "保险箱在安多哈尔的废屋里，就在{npc:10667}所在的旅店周围。小心，食尸鬼和骷髅通常守在箱子旁，靠近就会攻击。灼热的食尸鬼还会伤到附近的人，使潜行失效。旅店东边不远处的房屋之间有一只56-57级的精英{npc:1805}，先拿西边的箱子，避开它。",

	-- Step 23: Target: Writhing Haunt
	-- {area:202} The Writhing Haunt · {npc:11076} Cauldron Lord Razarch
	["Ride just east from Andorhal to the {area:202} cauldron: {npc:11076} (56) guards it."] = "",
	-- {npc:11055} Shadow Priestess Vandis · {area:152} The Bulwark
	["from the cauldron, for {npc:11055} at the {area:152}"] = "从大锅处取得，交给{area:152}的{npc:11055}",

	-- Step 24: The Bulwark
	-- {area:152} The Bulwark · {zone:1423} Eastern Plaguelands · {area:201} Gahrron's Withering
	["Ride west to the {area:152} to turn in the towers and cauldron before heading east into the {zone:1423}. {area:201} (level 58 Cauldron Lord) is optional if you are under 57."] = "",
	-- {area:201} Gahrron's Withering
	["{area:201} (optional if under 57)"] = "",

	-- Step 25: Apothecary Dithers
	-- {quest:838} Scholomance · {area:152} The Bulwark
	["Derrington's {quest:838} is offered from level 55: still under 55 here, the next {area:152} stop offers it again."] = "高级执行官德灵顿从55级起提供{quest:838}。如果到这里还没到55级，下次到{area:152}时还能接。",

	-- Step 26: Skeletal Fragments
	-- {area:152} The Bulwark
	["The skeletons on the fields east of the {area:152} drop the fragments: take them on the ride east."] = "{area:152}以东田野上的骷髅会掉落碎片，往东时顺路收集。",

	-- Step 27: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "进入{zone:1423}",

	-- Step 28: Tirion Fordring
	-- {zone:1423} Eastern Plaguelands · {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride east along the road into the {zone:1423}. {npc:1855} lives in a small house by the {area:2619}, just north of the road at the border; his three hunts are on this guide's ground."] = "沿道路向东骑入{zone:1423}。{npc:1855}住在{area:2619}边的一座小屋里，就在边界处道路北侧；他的三个狩猎任务都在本指南的区域内。",

	-- Step 30: Light's Hope Chapel
	-- {zone:1423} Eastern Plaguelands · {object:92525} Argent Dawn
	["Follow the road east across the {zone:1423} to the {object:92525}'s chapel in the far east."] = "",
	-- {quest:5211} Defenders of Darrowshire · {area:2264} Corin's Crossing · {npc:11063} Carlin Redpath · {area:190} Hearthglen
	["{quest:5211}'s spirits come with {area:2264} later in this guide; {npc:11063}'s Heroes of Darrowshire needs a group in {area:190}, leave it."] = "",

	-- Step 31: Caretaker Alen
	-- {npc:11038} Caretaker Alen · {quest:5281} The Restless Souls
	["{npc:11038} offers {quest:5281} from level 55."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}: for {npc:11140} in {area:2627} later in this guide"] = "从{npc:11038}接任务，按本指南稍后到{area:2627}找{npc:11140}。",

	-- Step 32: Zaeldarr the Outcast
	-- {area:2262} Darrowshire
	["Ride south-west past {area:2262}: Zaeldarr lurks in the crypt just west of town."] = "",
	["Below ground"] = "在地下",

	-- Step 33: Eastern Plaguelands: kill these as you meet them
	-- {zone:1423} Eastern Plaguelands
	["{zone:1423}: kill these as you meet them"] = "{zone:1423}：沿途击杀以下目标",
	-- {item:12957} Shattered Sword of Marduk · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The {item:12957} lies at the bottom of the gorge west of {area:2264}. Careful: the biggest Plaguehounds are 56, pull them one at a time."] = "瘟疫犬和瘟疫幼犬在礼拜堂西南方的湖边游荡，同一带也有瘟疫蝙蝠和腐肉虫。{item:12957}在{area:2264}以西的峡谷底部。小心，瘟疫犬最高56级，一次只引一只。",
	-- {area:2264} Corin's Crossing
	["At the bottom of the gorge west of {area:2264}"] = "在{area:2264}以西的峡谷底部",

	-- Step 34: Pestilent Scar
	-- {area:2622} Pestilent Scar · {npc:10411} Eye of Naxxramas
	-- plural, as words: Blighted Horrors = {npc:8521} Blighted Horror · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	-- was: ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "小心：{npc:10411}脱离战斗时会隐形，战斗开始后会召唤岩翼石像鬼。它们只有3只，每15分钟刷新一次。"
	["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "",
	["Underwater"] = "在水下",
	["Scourgestones drop only while you wear it"] = "",

	-- Step 35: Nathanos Blightcaller
	-- {npc:15193} The Banshee Queen · {area:2260} Marris Stead · {area:2261} Undercroft
	["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it."] = "{npc:15193}麾下的勇士驻守在{area:2260}的农舍，农舍在{area:2261}以北。他的《游侠之王的命令》要去北边打59-60级的游侠，目标等级偏高，这趟先跳过。",

	-- Step 36: Corin's Crossing
	-- {item:15447} Living Rot
	-- plural, as words: Unseen Servants = {npc:8538} Unseen Servant
	["{item:15447} spoils within ten minutes. Unseen Servants call for help within 25 yd at 40% health and turn invisible out of combat, so a call inside the town can pull many mobs."] = "{item:15447} 会在 10 分钟内变质。无影仆从的生命值降到 40% 时会向 25 码内的怪物求援，脱离战斗时会隐形。在镇里触发求援，可能会引来一大群怪物。",
	-- {npc:8530} Cannibal Ghoul · {npc:8531} Gibbering Ghoul · {npc:8532} Diseased Flayer
	["each spirit rises where a {npc:8530}, {npc:8531} or {npc:8532} dies: talk to it before it fades"] = "击杀{npc:8530}、{npc:8531}或{npc:8532}后，灵魂会在原地出现。趁它消失前与它交谈。",
	-- plural, as words: Darrowshire Spirits = {npc:11064} Darrowshire Spirit
	["Free Darrowshire Spirits: talk to them"] = "解放达隆郡之魂：与它们交谈",
	-- {npc:8530} Cannibal Ghoul · {npc:11064} Darrowshire Spirit
	["{npc:8530}: a {npc:11064} rises where one dies"] = "{npc:8530}：一个死去的地方会升起{npc:11064}",
	-- {npc:8531} Gibbering Ghoul
	["{npc:8531}: leaves a spirit too"] = "{npc:8531}：也会留下一个灵魂",
	-- {npc:8532} Diseased Flayer
	["{npc:8532}: leaves a spirit too"] = "{npc:8532}：也会留下一个灵魂",

	-- Step 37: Carlin Redpath
	-- {area:2268} Light's Hope Chapel
	["Ride east along the road to {area:2268}."] = "沿路向东前往{area:2268}。",

	-- Step 38: Nathanos Blightcaller
	-- {area:2260} Marris Stead · {quest:6022} To Kill With Purpose · {area:2627} Terrordale
	["Ride back west along the road to the {area:2260} to turn in {quest:6022} before heading north to {area:2627}."] = "",

	-- Step 39: Eastern Plaguelands: kill these as you meet them
	-- {area:2260} Marris Stead · {area:2627} Terrordale
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehound Runts and Plaguebats roam the hills north of the {area:2260}, Carrion Grubs crawl among them; work north toward {area:2627}."] = "瘟疫幼犬和瘟疫蝙蝠在{area:2260}北边的山丘上游荡，腐肉虫在它们中间爬行；一路向北朝{area:2627}推进。",

	-- Step 40: Egan
	-- {npc:11140} Egan · {area:2627} Terrordale · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit · Crypt Horrors = {npc:8557} Crypt Horror · Crypt Walkers = {npc:8556} Crypt Walker
	-- was: ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "幽灵{npc:11140}站在{area:2627}西北角的一间小屋旁，{npc:12384}坐在屋里。\n小心，恐惧谷的灵魂（59-60级）在{npc:11140}的小屋北边不远处的西北角游荡。屋子周围有地穴恐魔（57-58级）和地穴巡逻者（55-56级），其中有些会定身。慢慢走进去，一次只引一只。\n小心，{npc:16184}（60级精英）在{area:2627}和其西南方的{area:2626}巡逻。进来前先看清它的位置，等它走过去。"
	["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "",

	-- Step 41: Terrordale: Plague Termites
	-- {area:2627} Terrordale
	["{area:2627}: Plague Termites"] = "",
	-- {area:2627} Terrordale · {npc:16117} Plagued Swine
	-- plural, as words: Ziggurat Protectors = {npc:12262} Ziggurat Protector
	["The undead in {area:2627} are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town. Gather Plague Termites from the mounds on the eastern side of {area:2627} clear of the level-60 {npc:16117} to the west."] = "",
	-- {item:12841} Invader's Scourgestone · {area:2627} Terrordale · {item:12846} Argent Dawn Commission
	["{item:12841}: {area:2627}'s undead drop them while you wear the {item:12846}"] = "",
	-- {area:152} The Bulwark · {npc:11610} Kirsta Deepshadow · {area:2277} Plaguewood
	["Take the termites west to the {area:152} and clear {npc:11610}'s Scarlets now so you hit 56+ before {area:2277} and Mercutio."] = "",

	-- Step 42: Kirsta Deepshadow
	-- {area:2627} Terrordale · {zone:1422} Western Plaguelands · {npc:11610} Kirsta Deepshadow · {area:192} Northridge Lumber Camp · {area:152} The Bulwark
	-- was: ["Ride west from {npc:1855}'s hut into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "从{npc:1855}的小屋向西进入{zone:1422}。{npc:11610}藏在{area:192}东北边的山丘上，前往{area:152}时会经过那里。"
	["Ride west from {area:2627} into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "",
	-- {npc:11615} Mickey Levine · {area:152} The Bulwark
	["Her Scarlets wait until {npc:11615} has given you the termite barrel at the {area:152}: the barrel goes down in the same lumber mill."] = "等在{area:152}从{npc:11615}领到白蚁桶，再去打她任务里的血色十字军。白蚁桶也要放在同一座伐木场。",

	-- Step 44: The Bulwark
	-- {area:152} The Bulwark
	["On west to the {area:152}."] = "继续向西前往{area:152}。",

	-- Step 48: High Executor Derrington
	-- {area:152} The Bulwark · {quest:838} Scholomance · {quest:964} Skeletal Fragments · {area:201} Gahrron's Withering
	["Under 55 on the first {area:152} stop? Derrington's {quest:838} is offered now: Dithers' {quest:964} come from the skeletons on the ride back west from {area:201}."] = "第一次到{area:152}时还没到55级？现在可以找德灵顿接{quest:838}了。迪瑟斯要的{quest:964}由骷髅掉落，从{area:201}往西返回时沿路就能遇到这些骷髅。",

	-- Step 50: Scarlet Crusade
	["Scarlet Crusade"] = "血色十字军",
	-- {area:192} Northridge Lumber Camp · {npc:11615} Mickey Levine · {object:177491} Termite Barrel · {quest:5902} A Plague Upon Thee · {npc:10996} Fallen Hero · {zone:1422} Western Plaguelands
	["Back north-east at the {area:192}, knights and magi work the camp, and the medics and hunters camp south of it. {npc:11615}'s barrel of termites goes on the crate in the middle of the lumber mill, and the {object:177491} that appears finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}."] = "返回东北方的 {area:192}。骑士和法师在营地活动，医师和猎人驻扎在营地南边。把 {npc:11615} 的白蚁桶放到锯木厂中央的木箱上，等 {object:177491} 出现后，在那里交掉 {quest:5902}，再接下一步去找 {npc:11615}。小心，{npc:10996} 是 58-59 级精英，可能出现在伐木场，也可能出现在 {zone:1422} 的许多其他地方。",

	-- Step 52: Radley and Durgen
	["Radley and Durgen"] = "猎人莱德雷和骑士杜尔根",
	-- {npc:11613} Huntsman Radley · {npc:11611} Cavalier Durgen · {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11613} stands east of the lumber camp; {npc:11611} guards the road north-east of {npc:11610}, toward {area:190}.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} 站在伐木营地东边；{npc:11611} 守在 {npc:11610} 东北、通往 {area:190} 的道路旁。\n小心：塔底有守卫，另有一名绕塔巡逻。与杜根·挽锤交战前先清掉它们，避免它们加入战斗。",

	-- Step 53: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11610}'s last errand looks over {area:190}, among Scarlets of 58-60: leave it."] = "{npc:11610}的最后一个任务要去{area:190}侦察，那里有58-60级的血色十字军。跳过。",

	-- Step 54: Plaguewood: kill these as you meet them
	-- {area:2277} Plaguewood
	["{area:2277}: kill these as you meet them"] = "{area:2277}：沿途击杀以下目标",
	-- {area:2277} Plaguewood · {area:2272} Northdale · {area:2271} Eastwall Tower · {area:2273} Zul'Mashar
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound · Noxious Plaguebats = {npc:8601} Noxious Plaguebat · Monstrous Plaguebats = {npc:8602} Monstrous Plaguebat
	-- was: ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "狂怒的瘟疫犬出没在{area:2272}和{area:2271}周围的田野，这两处在{area:2273}南边。毒性瘟疫蝙蝠在北部田野上空飞，巨型瘟疫蝙蝠在{area:2272}和{area:2271}附近飞。小心，瘟疫犬是57-58级，巨型瘟疫蝙蝠最高58级。57级的一次只引一只，避开58级的。"
	["Ride back east across the river into {area:2277} now that you are 56+. Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "",

	-- Step 55: Nathanos Blightcaller
	-- {area:2260} Marris Stead
	["Ride south-west back to the {area:2260}."] = "",

	-- Step 56: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride north-west to {npc:1855}'s hut by the {area:2619} and hear him out."] = "向西北前往{area:2619}旁{npc:1855}的小屋，听他说完。",

	-- Step 57: Undercroft
	-- {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft · {area:2260} Marris Stead
	["{npc:11886} lurks in the {area:2261}, the crypt just south of the {area:2260}.\nCareful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "{npc:11886}潜伏在{area:2261}，也就是{area:2260}南边不远的地穴。\n小心，约有四只非精英小怪会随米库提奥·污血参战。它们会从别处走到坟墓前。",

	-- Step 58: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Back north-west to {npc:1855}'s hut."] = "向西北返回{npc:1855}的小屋。",
	-- {quest:5845} Of Lost Honor · {area:2272} Northdale
	["{quest:5845}: the symbol lies under {area:2272}'s lake to the north-east"] = "",

	-- Step 59: Of Lost Honor
	-- {area:2272} Northdale · {item:14625} Symbol of Lost Honor
	["Ride north-east to the lake beside {area:2272} and dive in from the south shore for the {item:14625}, keeping clear of the trolls around the village."] = "",

	-- Step 60: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Ride south back to {npc:1855}'s hut by the river."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow
	["{quest:5846}: {npc:11936} on {area:2298}"] = "",

	-- Step 61: Artist Renfray
	-- {area:2298} Caer Darrow · {npc:11936} Artist Renfray
	["Ride south-west across the river and lake to {area:2298}: {npc:11936} stands outside the south gate of the island."] = "",

	-- Step 62: Augustus the Touched
	-- {area:2627} Terrordale · {npc:12384} Augustus the Touched · {npc:11140} Egan
	["Swing north-east back past {area:2627} on your final ride west: {npc:12384} sits inside {npc:11140}'s hut, and his receipt book lies upstairs in the inn across the road."] = "",
	-- {npc:12384} Augustus the Touched
	["{npc:12384}, inside"] = "{npc:12384}，在屋内",

	-- Step 63: Target: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {area:2298} Caer Darrow · {npc:11078} Cauldron Lord Soulwrath · {area:152} The Bulwark
	["Optional if under 57: {area:201} is the farm under the eastern hills to the north of {area:2298}, and {npc:11078} (58) carries the key to its cauldron. Clear the ghouls around the cauldron before pulling him, or skip it and continue to the {area:152}."] = "",

	-- Step 64: Skeletal Fragments
	-- {area:200} Dalson's Tears · {area:199} Felstone Field
	["On the ride back west, the skeletons on the fields around {area:200} and {area:199} (50-53) drop the fragments."] = "向西返回途中，{area:200}和{area:199}周围田地里的骷髅（50-53级）会掉落碎片。",

	-- Step 66: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152} one last time."] = "最后一次向西返回{area:152}。",

	-- Step 68: Class trainer
	["Class trainer"] = "职业训练师",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Train before the flight."] = "从{area:152}用炉石回{zone:1454}。炉石仍绑定在上一份指南到访的{zone:1454}（法师用传送）。飞往下一站前先找训练师。",

	-- Step 69: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "飞往{area:1638}",
	-- {area:1638} Thunder Bluff · {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {quest:1000} The New Frontier
	["Fly briefly to {area:1638} to hand {npc:10739}'s {quest:4987} to {npc:5770} on {area:1639} (and take {quest:1000} if still open)."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454}飞行管理员",

	-- Step 70: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:1000} The New Frontier · {area:1237} Valormok
	["Only if {area:1638}'s {quest:1000} is still open for you: fly there before {area:1237}."] = "",

	-- Step 71: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "飞往{area:1237}",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then fly to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",

	-- Step 72: Fly to Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop. Then the flight master."] = "从{area:152}用炉石回{zone:1454}。炉石仍绑定在上一份指南到访的{zone:1454}。然后去找飞行管理员。",

	-- Step 73: Thunder Bluff
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} (Druids) trains on {area:1639}, {npc:246344} (Paladins) in the city too."] = "{npc:3033}（德鲁伊）在{area:1639}提供训练，{npc:246344}（圣骑士）也在城里。",
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{area:1639}的{npc:3033}；{npc:246344}",

	-- Step 74: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770} 站在 {area:1639}，位于 {npc:5769} 身旁。",

	-- Step 75: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {area:1641} Hunter Rise
	["{npc:10881} stands on {area:1641}."] = "{npc:10881}在{area:1641}。",

	-- Step 76: Arch Druid Hamuul Runetotem
	-- {area:1639} Elder Rise
	["Hamuul is on {area:1639}."] = "哈缪尔在{area:1639}。",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} is in {zone:1450}, later in this guide."] = "{quest:1123}在{zone:1450}，本指南后面会到那里。",

	-- Step 77: Fly to Valormok
	-- {zone:1456} Thunder Bluff · {area:1237} Valormok · {zone:1448} Felwood
	["Fly from {zone:1456} to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456}飞行管理员",

	-- Step 78: Jediga: Andron's Payment
	-- {npc:8587} Jediga
	["{npc:8587}: Andron's Payment"] = "",
	-- {npc:8587} Jediga · {area:1237} Valormok · {zone:1448} Felwood
	["Hand Andron's payment back to {npc:8587} in {area:1237}, then ride west straight into {zone:1448}."] = "",

	-- Step 79: A Final Blow
	-- {zone:1447} Azshara · {zone:1448} Felwood · {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "{npc:9861}、{npc:9860}和{npc:9517}（57级）在{area:1770}深处，洞口在{area:1763}北边。一路清理隧道里的怪。小心，三个首领会一起参战，先清掉周围的小怪，免得多引敌人。完成「净化费伍德」后，可以找{npc:9529}要{item:11511}。随身带着信标时，教徒才会掉落被污染的灵魂碎片。"
	["Ride west out of {zone:1447} into {zone:1448} and north to {area:1763}'s {area:1770}. {npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The {area:1770} cultists also drop the {item:13140} for {npc:11018}'s rescue on the way out. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "",
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Corrupted Soul Shards from the cultists, for {npc:9529}' Salve via Hunting"] = "从教徒身上收集被污染的灵魂碎片，用于{npc:9529}的《狩猎换药膏》",

	-- Step 80: A Strange Red Key
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold · {npc:11018} Arko'narin
	["Use the {item:13140} from {area:1770}'s cultists to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "",

	-- Step 81: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, below ground"] = "{npc:11016}：在地下",
	-- {npc:11016} Captured Arko'narin · {area:1770} Shadow Hold
	["{npc:11016}: lead her out of {area:1770}"] = "带{npc:11016}离开{area:1770}",

	-- Step 82: Rescue From Jaedenar
	-- {npc:11018} Arko'narin · {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary
	["Escort {npc:11018}: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. {npc:11019} takes her report at the {area:2479}, next."] = "护送{npc:11018}。她先去关押特雷·莱弗治、存放她装备的地方，再穿过洞穴出去。确保她活着走出去。她会和你一起战斗，进来时没清掉的信徒会攻击你们。下一站找{npc:11019}交报告，就在{area:2479}。",
	-- {area:1770} Shadow Hold
	["out of {area:1770}, at its mouth"] = "离开{area:1770}，到洞口",

	-- Step 83: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["Back south to the Sanctuary: {npc:9529} takes the shards on the west side of the camp."] = "向南返回翡翠圣地，在营地西侧把碎片交给{npc:9529}。"
	["Back south to the Sanctuary: {npc:9529} takes six Corrupted Soul Shards on the west side of the camp (optional)."] = "",

	-- Step 85: Jessir Moonbow
	-- {npc:11019} Jessir Moonbow · {npc:11018} Arko'narin · {area:1770} Shadow Hold · {npc:9518} Rakaiah
	["{npc:11019}, at the Sanctuary's east side, takes {npc:11018}'s report and sends you back into {area:1770} for {npc:9518}."] = "",

	-- Step 86: Rakaiah
	-- {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9518} Rakaiah · {npc:11020} Remains of Trey Lightforge · {npc:11019} Jessir Moonbow
	["Ride north back into {area:1763} and {area:1770} for {npc:9518} (56), then turn in at the {npc:11020} right beside her and take the follow-up for {npc:11019}."] = "",

	-- Step 87: Jessir Moonbow: Trey Lightforge
	-- {npc:11019} Jessir Moonbow
	["{npc:11019}: Trey Lightforge"] = "",
	-- {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary · {area:1997} Bloodvenom Post · {area:2255} Everlook
	["Back south to {npc:11019} at the {area:2479} before flying from {area:1997} to {area:2255}."] = "",

	-- Step 88: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "飞往{area:2255}",
	-- {area:1997} Bloodvenom Post · {area:2255} Everlook · {npc:10468} Felnok Steelspring · {npc:11751} Rilan Howard · {quest:4842} Strange Sources
	["Ride north to {area:1997} and fly east to {area:2255} for {npc:10468}, {npc:11751}, Umi's horns and {quest:4842}."] = "",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "{area:1997}飞行管理员",

	-- Step 89: Felnok Steelspring
	-- {area:2255} Everlook · {quest:4808} Felnok Steelspring · {quest:4809} Chillwind Horns · {area:2251} Lake Kel'Theril
	["In {area:2255}, {quest:4808} takes Tinkee's letter and sends you for {quest:4809} beside {area:2251}."] = "",

	-- Step 90: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["Ride west to {npc:9298} at {area:2246} to pick up {quest:4842} ({area:2256}) on the way to the chimaeras."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: {area:2256} to the south"] = "",

	-- Step 91: Chillwind chimaeras
	["Chillwind chimaeras"] = "冰风奇美拉",
	-- {area:2251} Lake Kel'Theril · {npc:9298} Donova Snowden · {area:2245} Mazthoril
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["The Fledgling Chillwinds (53-55) roam the hills beside {area:2251}, just east of {npc:9298}. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "",

	-- Step 92: Rilan Howard
	-- {area:2255} Everlook · {npc:11751} Rilan Howard · {area:2241} Frostsaber Rock
	-- plural, as words: Chillwind Ravagers = {npc:7449} Chillwind Ravager · Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["Ride north out of {area:2255} to {npc:11751} at {area:2241}'s southern ridge: his Chillwind Ravagers share the slopes right beside the Moontouched Owlbeasts."] = "",

	-- Step 93: Frostsaber slopes: Owlbeasts and Ravagers
	["Frostsaber slopes: Owlbeasts and Ravagers"] = "",
	-- {area:2241} Frostsaber Rock · {area:2255} Everlook
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast · Chillwind Ravagers = {npc:7449} Chillwind Ravager
	["Work the Moontouched Owlbeasts (57-58) and Chillwind Ravagers (57-59) across the northern slopes around {area:2241}, pulling them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "",

	-- Step 95: Pristine Yeti Horns
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Pristine Yeti Horns"] = "完美的雪人角",
	-- {area:2255} Everlook
	["Ride south past {area:2255} to the yeti hills south-east of town for Umi's horns. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "",

	-- Step 96: Darkwhisper Gorge
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge · {quest:4842} Strange Sources
	["Ride south down {area:2249} to the mouth of {area:2256} to finish {quest:4842}. The Frostmaul giants along the gorge are level 59-60 elites: stay mounted in the middle and ride straight back north once the objective ticks."] = "",

	-- Step 98: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["Quick ride west to {npc:9298} at {area:2246} to turn in {quest:4842}, then return east to {area:2255} for {zone:2482}."] = "",
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring · {zone:1451} Silithus
	["{zone:2482} is next: its way in starts right back in {area:2255}, followed by {zone:1448}/{zone:1452} cleanup and {zone:1451}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A torn scroll lies at the entrance of the {area:2261}, the crypt south of the {area:2260}."] = "一张破损的卷轴在{area:2260}南边的墓穴{area:2261}的入口处。",
	-- ["A {item:13140} dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "掉落了一把{item:13140}：暗影堡的加德纳尔执行者、织暗者、术士和军团士兵偶尔会携带。使用它接取任务，离开时顺便把{npc:11018}从洞穴南端的笼子里救出来。",
	-- ["Back north-east to the {area:192}: knights and magi work the camp, the medics and hunters camp south of it. In the middle of the lumber mill, stand by the crate and use {npc:11615}'s {item:15044} from your bags to set it on top; then click the {object:177491} that appears: it finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}: give it room."] = "向东北返回{area:192}。骑士和法师在营地活动，医师和猎人在南边扎营。到伐木场中央站在箱子旁，使用背包里{npc:11615}给的{item:15044}，把桶放到箱子上。然后点击出现的{object:177491}，完成{quest:5902}并接后续，再回去找{npc:11615}。小心，58-59级精英{npc:10996}可能出现在伐木营地，{zone:1422}的许多地方也会遇到它，注意保持距离。",
	-- ["Back south to the Sanctuary, a short ride."] = "向南回到翡翠圣地，路程很短。",
	-- ["Back south to the Sanctuary: {npc:9529} takes the shards on the west side of the camp."] = "向南返回翡翠圣地，在营地西侧把碎片交给{npc:9529}。",
	-- ["Back through the tunnel and take the {area:618} exit, then ride south to {area:2246}."] = "穿过隧道回去，走{area:618}出口，然后向南骑往{area:2246}。",
	-- ["Back through the tunnel and take the {zone:1452} exit: {npc:11556} stands right where it comes out."] = "穿过隧道回去，走{zone:1452}出口：{npc:11556}就站在出口处。",
	-- ["Back to {area:1638}"] = "返回{area:1638}",
	-- ["Back to {area:2268}"] = "返回{area:2268}",
	-- ["Both quests lead to {zone:1451}: keep them."] = "两个任务都通往{zone:1451}：留着它们。",
	-- ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "小心：{npc:10411}脱离战斗时会隐形，战斗开始后会召唤岩翼石像鬼。它们只有3只，每15分钟刷新一次。",
	-- ["Drink the {item:11243} at the graveyard just east of {area:976}: it kills you, and only as a ghost can you see {npc:9299}, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard."] = "在{area:976}东边不远处的墓地喝下{item:11243}：它会杀死你，只有以鬼魂形态才能看到{npc:9299}，他在墓地正北方山丘中的一道岩缝里。在那里和他交谈，然后跑回尸体处复活：他让你去找的显眼的墓碑就在那片墓地里。",
	-- ["East along the road past {area:199}, {npc:11077} guards the cauldron at {area:200}: kill him for the key, then use the cauldron."] = "沿路向东经过{area:199}。{npc:11077}守着{area:200}的大锅，杀掉他拿钥匙，再使用大锅。",
	-- ["East past {area:200} to the {area:202}: {npc:11076} guards its cauldron."] = "向东经过{area:200}，前往{area:202}。{npc:11076}守着那里的大锅。",
	-- ["Fly to the {zone:1458}, take the zeppelin to {zone:1454} and fly on to {area:1638}."] = "飞往{zone:1458}，乘飞艇前往{zone:1454}，再继续飞往{area:1638}。",
	-- ["Fly to {area:1099}"] = "飞往{area:1099}",
	-- ["Fly to {area:1099}. The hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "飞往{area:1099}。角鹰兽的巢在{zone:1444}南部；每个巢里都有一个蛋，用于{object:142071}。",
	-- ["Fly to {area:1497}"] = "飞往{area:1497}",
	-- ["Fly to {area:1997}"] = "飞往{area:1997}",
	-- ["Fly to {area:2268}"] = "飞往{area:2268}",
	-- ["Fly to {area:272}"] = "飞往{area:272}",
	-- ["Fly to {area:431}"] = "飞往{area:431}",
	-- ["Fly to {area:541}"] = "飞往{area:541}",
	-- ["Fly to {area:541}, then ride south-west through Un'Goro to the pass into {zone:1451}. The next guide opens at {area:3077}, where the pass comes out."] = "飞往{area:541}，然后向西南穿过安戈洛环形山，前往进入{zone:1451}的山口。下一个指南从山口出口处的{area:3077}开始。",
	-- ["Fly to {area:976}"] = "飞往{area:976}",
	-- ["Follow the road east from the {zone:1422}, over the river and across the whole {zone:1423}, to the {object:92525}'s chapel in the far east."] = "沿道路从{zone:1422}向东走，过河后穿越整个{zone:1423}，前往最东边{object:92525}的礼拜堂。",
	-- ["Frenzied Plaguehounds and Monstrous Plaguebats share the fields around {area:2272} and {area:2271}, south of {area:2273}."] = "狂怒的瘟疫犬和巨型瘟疫蝙蝠共处于{area:2273}南边、{area:2272}和{area:2271}周围的田野上。",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "狂怒的瘟疫犬出没在{area:2272}和{area:2271}周围的田野，这两处在{area:2273}南边。毒性瘟疫蝙蝠在北部田野上空飞，巨型瘟疫蝙蝠在{area:2272}和{area:2271}附近飞。小心，瘟疫犬是57-58级，巨型瘟疫蝙蝠最高58级。57级的一次只引一只，避开58级的。",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the biggest Monstrous Plaguebats 58: pull them one at a time."] = "狂怒的瘟疫犬分布在{area:2273}南边{area:2272}和{area:2271}周围的田野；毒性瘟疫蝙蝠在北部田野上空飞行，巨型瘟疫蝙蝠在{area:2272}和{area:2271}周围。小心：瘟疫犬是57-58级，最大的巨型瘟疫蝙蝠是58级：一次引一只。",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "从隧道的{zone:1452}出口向南骑往{area:2246}。",
	-- ["Go through {area:1769} and take the {area:493} branch of the tunnel. {npc:11801} is in {area:2361}."] = "穿过{area:1769}，走隧道通往{area:493}的岔路。{npc:11801}在{area:2361}。",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}."] = "穿过{area:1769}，走隧道通往{zone:1450}的岔路。{npc:11801}在{area:2361}。",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}.\n{npc:11801} offers {quest:5527} only after you have been inside {area:2577} once: if he doesn't offer it, carry on without it."] = "穿过{area:1769}，走隧道里通往{zone:1450}的岔路。{npc:11801}在{area:2361}。\n{npc:11801}给的{quest:5527}要求你至少进过一次{area:2577}。他没给任务就继续走。",
	-- ["Hameya hides among the Mossflayer trolls of {area:2273}, in the north-east corner."] = "哈米亚躲在东北角{area:2273}的烂苔巨魔中间。",
	-- ["Hameya's mound"] = "哈米亚的土堆",
	-- ["Hameya's scroll"] = "哈米亚的卷轴",
	-- ["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then the flight master."] = "从{area:152}用炉石回{zone:1454}。炉石仍绑定在上一份指南到访的{zone:1454}（法师用传送）。然后去找飞行管理员。",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Then the flight master."] = "用炉石回{zone:1454}：炉石自{zone:1447}指南起仍绑定在那里（法师可传送）。然后去找飞行管理员。",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Train before the flight."] = "用炉石回{zone:1454}：炉石自{zone:1447}指南起仍绑定在那里（法师可传送）。坐飞机前先训练。",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide. Then the flight master."] = "用炉石回{zone:1454}：炉石自{zone:1447}指南起仍绑定在那里。然后去找飞行管理员。",
	-- ["Hippogryph eggs"] = "角鹰兽蛋",
	-- ["Inside: {quest:4493}, if you took it in {zone:1454} on the {zone:1447} guide"] = "屋内：{quest:4493}，如果你在{zone:1447}指南中于{zone:1454}接了它",
	-- ["Keep the termites: {npc:11615} at the {area:152} takes them on this guide's ride back west."] = "留着白蚁，按本指南向西返回时交给{area:152}的{npc:11615}。",
	-- ["Keep the termites: {npc:11615} at the {area:813} takes them on the next guide's ride into the {zone:1422}."] = "保留白蚁：下一份指南骑往{zone:1422}时交给{area:813}的{npc:11615}。",
	-- ["Keep {quest:5152}: {npc:10927} lives at {area:197} in the {zone:1422}."] = "留着{quest:5152}：{npc:10927}住在{zone:1422}的{area:197}。",
	-- ["Level 56"] = "56级",
	-- ["Moontouched Owlbeasts"] = "月光枭兽",
	-- ["On to {zone:1451}"] = "继续前往{zone:1451}",
	-- ["On {area:1641}. Have the Wool, Silk and Mageweave in your bags."] = "在{area:1641}。把毛料、丝绸和魔纹布带在背包里。",
	-- ["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw (the {area:1769} reputation guide gets you there): {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "只有捡到{quest:8471}且木喉要塞声望达到中立时才做。按{area:1769}声望指南可升到中立。{npc:11558}在{zone:1448}一侧通往{area:1769}的入口等着。",
	-- ["Only if a {quest:8471} dropped for you and you are Neutral with the Timbermaw: {npc:11558} waits at the {zone:1448} entrance of {area:1769}."] = "只有捡到{quest:8471}且木喉要塞声望达到中立时才做：{npc:11558}在{zone:1448}一侧通往{area:1769}的入口等着。",
	-- ["Only if a {quest:8471} dropped for you: {npc:11558} waits at the {zone:1448} entrance of {area:1769}, and speaks to you only at Neutral with the Timbermaw."] = "仅当你掉落了{quest:8471}时：{npc:11558}在{area:1769}的{zone:1448}入口处等候，只有你在木喉要塞声望达到中立时才会和你说话。",
	-- ["Only if you found a {item:12820} flask in {area:618}: ride north up the road. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "仅当你在{area:618}找到了一瓶{item:12820}时：沿道路向北骑行。大锅在{area:1769}西南不远的{area:1762}；那里的死木熊怪是敌对的。",
	-- ["Only if you still carry {quest:2741}: ride south from {area:1099}; the hippogryph nests are in the south of {zone:1444}, each holds an egg for the Egg-O-Matic."] = "仅当你还带着{quest:2741}时：从{area:1099}向南骑行；角鹰兽的巢在{zone:1444}南部，每个巢里都有一个蛋，用于超级蛋蛋机。",
	-- ["Only if {area:1638}'s {quest:1000} is still open for you (the {zone:1452} guide's stop offers it from level 54): it opens {quest:1123} in {zone:1450} and her {zone:1451} chain, so fly there first."] = "只有{area:1638}的{quest:1000}还能接时，才先飞过去（{zone:1452}指南也安排了这一站，54级起可接）。它会开启{quest:1123}，任务在{zone:1450}继续，接下来是{zone:1451}的任务链。",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel."] = "瘟疫犬和瘟疫幼犬在教堂西南的湖岸上游荡。",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground.\nThe shattered sword lies on the ground north-west of the lake."] = "瘟疫犬和瘟疫犬幼崽在礼拜堂西南方的湖岸游荡，瘟疫蝙蝠和腐肉虫也在同一带活动。\n破碎的剑在湖泊西北方的地面上。",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. Careful: the biggest Plaguehounds are 56, pull them one at a time.\nThe shattered sword lies on the ground north-west of the lake."] = "瘟疫犬和瘟疫犬幼崽在礼拜堂西南方的湖岸游荡，瘟疫蝙蝠和腐肉虫也在同一带活动。小心：最大的瘟疫犬是56级，一次引一只。\n破碎的剑在湖泊西北方的地面上。",
	-- ["Ride back south to {area:272} and fly to {area:2268}."] = "向南骑回{area:272}，然后飞往{area:2268}。",
	-- ["Ride back west along the road to the {area:2260}."] = "沿路向西返回{area:2260}。",
	-- ["Ride east out of the {area:1497} along the road; the {area:152} guards the way into the {area:28}."] = "沿道路向东骑出{area:1497}；{area:152}守卫着进入{area:28}的通道。",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Careful: they are 57-58: pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "向东骑往{area:2255}，再从那里向北出去；月光枭兽在{area:2241}南坡的山丘上游荡。小心：它们是57-58级：一次引一只。\n小心：60级精英冰雹怨灵聚集在{area:2255}东南方的雪原上，那里也有少量月光枭兽游荡：待在镇子北边的山坡上。",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "向东骑往{area:2255}，再从那里向北出去；月光枭兽在{area:2241}南坡的山丘上游荡。一次引一只。\n小心：60级精英Hailspite聚集在{area:2255}东南方的雪原上，那里也有少量月光枭兽游荡：待在镇子北边的山坡上。",
	-- ["Ride north up the road from {area:272}. {npc:10927}'s house stands by the road at {area:197}, and {npc:10936}'s monument is in the graveyard behind it."] = "从{area:272}沿道路向北骑行。{npc:10927}的房子就在{area:197}的路边，{npc:10936}的纪念碑在房子后面的墓地里。",
	-- ["Ride north up the road. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "沿路向北骑行。大锅在{area:1769}西南不远处的{area:1762}；那里的死木熊怪是敌对的。",
	-- ["Ride north up the whole {zone:1448} road, past {area:1997}. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "沿{zone:1448}的道路一路向北，经过{area:1997}。大锅在{area:1762}，就在{area:1769}西南不远处。那里的死木熊怪会主动攻击。",
	-- ["Ride north-west along the road out of {zone:1440} into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "沿路向西北离开{zone:1440}，进入{zone:1448}。{area:2479}就是刚过边界的德鲁伊营地。",
	-- ["Ride north-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges."] = "向西北骑进安多哈尔。{npc:10667}在镇子西侧被毁的旅店里等候；里面的骷髅是54-57级，所以沿着边缘走。",
	-- ["Ride north-west to {area:1763} and go down into {area:1770}, the cave in its north: the four braziers stand inside. Use Greta's {item:12906} from your bags on each one. Careful: Shadow Council mobs of level 53-55 fill the cave and often come in linked groups, many with stuns: pull them one group at a time."] = "向西北前往{area:1763}，下到北边的洞穴{area:1770}，四个火盆都在里面。对每个火盆使用背包里格雷塔给的{item:12906}。小心，洞里到处是53-55级的暗影议会怪物，经常成群联动，不少还会用昏迷技能。一次只引一组。",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk."] = "从小屋沿道路向南骑往{area:2264}。{item:15447}十分钟内就会变质：快速杀死镇上的天灾军团，然后立刻用{item:15454}把七块研磨好。\n小心：隐形仆从血量降到40%时会呼叫25码内的同伴求援。脱离战斗时它们还会用{spell:10228}隐形。如果在镇子里触发求援，大量怪物可能加入战斗。在镇子外围战斗可以降低这种风险。",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the end of the Un'Goro guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "从小屋沿道路向南骑往{area:2264}。{item:15447}十分钟内就会变质：快速杀死镇上的天灾军团，然后立刻用{item:15454}把七块研磨好。\n小心：隐形仆从血量降到40%时会呼叫25码内的同伴求援。脱离战斗时它们还会用{spell:10228}隐形。如果在镇子里触发求援，大量怪物可能加入战斗。在镇子外围战斗可以降低这种风险。\n如果你的任务日志里有{quest:5211}（来自安戈洛指南末尾的{npc:11063}），镇子周围的天灾军团死后会留下达隆郡之魂：与每一个交谈以解放它。先解放它们，再开始收集{item:15447}。",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "从小屋沿道路向南骑往{area:2264}。{item:15447}十分钟内就会变质：快速杀死镇上的天灾军团，然后立刻用{item:15454}把七块研磨好。\n小心：隐形仆从血量降到40%时会呼叫25码内的同伴求援。脱离战斗时它们还会用{spell:10228}隐形。如果在镇子里触发求援，大量怪物可能加入战斗。在镇子外围战斗可以降低这种风险。\n如果你的任务日志里有{quest:5211}（来自本指南开头的{npc:11063}），镇子周围的天灾军团死后会留下达隆郡之魂：与每一个交谈以解放它。先解放它们，再开始收集{item:15447}。",
	-- ["Ride south from {area:1099}: the hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "从{area:1099}向南骑行：角鹰兽的巢在{zone:1444}南部；每个巢里都有一个蛋，用于{object:142071}。",
	-- ["Ride south to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "沿道路向南骑往{area:2264}。{item:15447}十分钟内就会变质：快速杀死镇上的天灾军团，然后立刻用{item:15454}把七块研磨好。\n小心：无影仆从血量降到40%时会呼叫25码内的同伴求援。脱离战斗时它们还会用{spell:10228}隐形。如果在镇子里触发求援，大量怪物可能加入战斗。在镇子外围战斗可以降低这种风险。\n如果你的任务日志里有{quest:5211}（来自本指南开头的{npc:11063}），镇子周围的天灾军团死后会留下达隆郡居民的灵魂：与每一个交谈以解放它。先解放它们，再开始收集{item:15447}。",
	-- ["Ride south-east to {area:201}, the farm under the eastern hills: {npc:11078} (58) guards its cauldron. Kill him for the key, then use the cauldron.\nCareful: Soulwrath is about two levels over you here: clear the ghouls around the cauldron first, start at full health and use your cooldowns on him."] = "向东南前往东边山脚下的农场{area:201}。{npc:11078}（58级）守着大锅。击杀他拿到钥匙，再使用大锅。\n小心，索瓦斯大约比你高两级。先清掉大锅周围的食尸鬼，满血再开打，把冷却技能用在他身上。",
	-- ["Ride south-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the {item:12815} to mark it; keep to the edges of town. Use the {item:12627} by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room.\nCareful: Skeletal Warlords, level 56-57 elites, stand by the first and second towers (the south-western and the western one): mark those towers from the far side of the doorway once the Warlord has turned away, and never pull one. Putridius (58, rare) walks among the silos."] = "向西南骑进安多哈尔。{npc:10667}在镇子西侧被毁的旅店里等候。拿着{item:12815}站在四座塔每座的门口来标记它；沿着镇子边缘走。在镇子北侧的每个粮仓旁使用{item:12627}，一个接一个，引出时间寄生虫（{npc:10717}，55-57）：一次打一只，放过最大的。\n小心：{npc:10996}，58-59级精英，可能站在安多哈尔，就像在{zone:1422}的许多其他地点一样：离它远点。\n小心：骷髅督军（{npc:1788}），56-57级精英，站在第一和第二座塔旁（西南和西边的那座）：等督军转过身后，从门口的远侧标记这些塔，绝不要拉它们。普崔迪乌斯（58，稀有）在粮仓之间走动。",
	-- ["Ride south-west to the ruins of {area:2738}. The {object:179565} for {quest:1123} sits inside one of the ruined houses."] = "向西南骑到{area:2738}的废墟，{quest:1123}所需的{object:179565}就在一栋破屋内。",
	-- ["Ride west from {npc:1855}'s hut into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "从{npc:1855}的小屋向西进入{zone:1422}。{npc:11610}藏在{area:192}东北边的山丘上，前往{area:152}时会经过那里。",
	-- ["Ride west to the {area:2260}."] = "向西骑往{area:2260}。",
	-- ["Scare {npc:7583} with {item:12928}"] = "用{item:12928}吓唬{npc:7583}",
	-- ["Sword of Marduk"] = "马杜克的破碎之剑",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one."] = "编年史混在安多哈尔市政厅的霉烂的书卷中；逐一打开，直到找到正确的那本。",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room."] = "编年史混在安多哈尔市政厅的发霉的书籍中；逐一打开，直到找到正确的那本。\n小心：安多哈尔可能有{npc:10996}（58-59级精英），{zone:1422}的许多其他地点也会出现：离它远点。",
	-- ["The book lies in the ruined inn of {area:2627}; the undead in the town are 54-56, so pull them one at a time.\nThe Large Termite Mounds stand all over the hills east of {area:2627}. Use the {item:15042} on each mound you pass.\nCareful: Ziggurat Protectors (58, elite) stand by the ziggurats east and north-east of the town: take the mounds nearer the town and stay clear of them."] = "书在{area:2627}被毁的旅店里；镇上的亡灵是54-56级，一次引一只。\n大白蚁丘遍布{area:2627}东边的山丘。路过每个白蚁丘时都对它使用{item:15042}。\n小心：通灵塔保护者（58级，精英）守在镇子东边和东北边的通灵塔旁：选靠近镇子的白蚁丘，远离它们。",
	-- ["The doll's head and its two sides lie in the houses around {npc:10926}; join them from your bags."] = "娃娃的头和两侧身体散落在{npc:10926}周围的房屋里；在背包里把它们组合起来。",
	-- ["The flight from {area:1997} lands in {zone:1456}: {npc:3033} (Druids) trains on {area:1639}, {npc:246344} (Paladins) in the city too."] = "从{area:1997}起飞的航班降落在{zone:1456}：{npc:3033}（德鲁伊）在{area:1639}训练，{npc:246344}（圣骑士）也在城里。",
	-- ["The flight lands at {area:541}: {npc:9997} stands beside the flight master, and {npc:8737} by the cave a few steps away. {npc:9997}'s work is in Un'Goro on the next guide's way back north."] = "飞行落点在{area:541}：{npc:9997}站在飞行管理员旁，{npc:8737}在几步外的洞穴边。{npc:9997}的差事要到安戈洛环形山完成，下份指南向北返回时会顺路去。",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way."] = "高等精灵游侠、巡路者和护林者守卫着{area:2275}旁的奎尔林斯小屋；奎尔萨拉斯名册就在小屋里。游侠最高60级：一次引一个。路上的田野上空有毒性瘟疫蝙蝠飞过。",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way.\nThe skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "高等精灵游侠、巡路者和伐木工守卫着{area:2275}旁的小屋；登记册在屋内。游侠最高60级：逐个引怪。途中田野上空有毒性瘟疫蝙蝠飞过。\n头骨在{area:2622}，周围有荒芜水元素和瘟疫畸兽。",
	-- ["The pass from Un'Goro comes out at {area:3077}, the graveyard in north-east {zone:1451}. {npc:13220} stands among the graves."] = "从安戈洛环形山出来的山口通往{area:3077}，那是{zone:1451}东北部的墓地。{npc:13220}站在坟墓之间。",
	-- ["The shattered sword lies on the ground north-west of the lake."] = "马杜克的破碎之剑就躺在湖西北的地上。",
	-- ["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "头骨就在{area:2622}里，周围是荒芜水元素和瘟疫水元素。",
	-- ["The undead in {area:2627} are level 54-56, and elite level 58 Ziggurat Protectors guard the ziggurats east and north-east of town."] = "{area:2627} 的亡灵是 54-56 级。镇子东边和东北边的通灵塔由 58 级精英通灵塔保护者看守。",
	-- ["The western hills"] = "西部山丘",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {area:2622}"] = "{area:2622}",
	-- ["The {object:142071} machine"] = "{object:142071}机器",
	-- ["The {object:177675} is just behind the {area:2261}."] = "{object:177675}就在{area:2261}后面。",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:11897} is a level 60 elite: most classes solo it at level 62, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "这些是精英怪：建议组队，找人一起做。{npc:11897} 是 60 级精英：多数职业在 62 级能单人击败，但你可能需要帮助。独自一人就跳过：路线会让你打怪补回这部分经验。",
	-- ["To {area:197}"] = "前往{area:197}",
	-- ["Top up here to level 56 before the Frenzied Plaguehounds of Northdale (57-58): the Noxious Plaguebats (54-56) over the fields on the way east are at your level, and {npc:11878} wants twenty of them. Or, with a group, run the {area:1583} dungeon (Lower) instead."] = "在对付北谷的狂怒的瘟疫犬（57-58级）之前，先在这里升到56级：向东途中田野上空的毒性瘟疫蝙蝠（54-56级）与你等级相当，{npc:11878}正好要你杀二十只。或者组队去打{area:1583}地下城（下层）。",
	-- ["Umi's horns, carried from your last {area:2255} stop: the yeti hills start just south-east of {area:2255}. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "乌米的角，从上次{area:2255}之行带过来的任务：雪人山丘就在{area:2255}东南不远处。只有雪人女族长和雪人族长会掉落角，族长最高58级：一次引一只。",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it for later."] = "乌米的第三个恶作剧目标是{area:976}、安戈洛环形山和{area:2255}的地精：先留着以后做。",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it. {zone:2482} is next: its way in starts here in {area:2255}; {area:976}, Linken's sword and {zone:1451} follow it."] = "乌米的第三次恶作剧要吓唬{area:976}、安戈洛环形山和{area:2255}的地精，先留着。下一份指南是{zone:2482}，从这里的{area:2255}出发。之后再去{area:976}，做《林克的剑》，然后前往{zone:1451}。",
	-- ["Upstairs"] = "在楼上",
	-- ["Use {item:12928} on {npc:7583}, the goblin girl in {area:976}. {npc:10977} and {npc:10978} are scared later in the route."] = "对{area:976}的地精女孩{npc:7583}使用{item:12928}。{npc:10977}和{npc:10978}在路线后面再吓唬。",
	-- ["Zaeldarr lurks just west of {area:2262}."] = "扎尔达尔潜伏在{area:2262}西边不远处。",
	-- ["Zeppelin to {zone:1454}"] = "乘飞艇前往{zone:1454}",
	-- ["from the cauldron, for {npc:11055} at the {area:152}: on the way back west, after the {zone:1423}"] = "从大锅接任务。去完{zone:1423}后，往西返回时交给{area:152}的{npc:11055}。",
	-- ["grind on {npc:8601}"] = "刷{npc:8601}",
	-- ["keep it: the Rangers (59-60) wait for the next guide's second ride into the north"] = "先保留：游侠（59-60级）留到下一份指南第二次骑往北部时再打",
	-- ["{area:1099} flight master"] = "{area:1099}的飞行管理员",
	-- ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152}和东西两片瘟疫之地，然后是{zone:1448}和{zone:1452}。",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs, often in linked groups, and many of them can stun. The braziers take Greta's {item:12906}."] = "{area:1770} 到处都是 53-55 级的暗影议会怪物，经常成群联动，其中不少会击晕你。用格雷塔·苔蹄给的 {item:12906} 熄灭火盆。",
	-- ["{area:201} is the farm under the eastern hills to the south-east, and {npc:11078} (58) carries the key to its cauldron.\nCareful: Soulwrath is about two levels over you here, and ghouls stand around the cauldron."] = "{area:201} 是东南方、东边山脚下的农场，{npc:11078}（58 级）带着那里的瘟疫之锅钥匙。\n小心，索瓦斯大约比你高两级，瘟疫之锅周围还有食尸鬼。",
	-- ["{area:2255} flight master"] = "{area:2255}的飞行管理员",
	-- ["{area:2268} flight master"] = "{area:2268}的飞行管理员",
	-- ["{area:2627}: kill these as you meet them"] = "{area:2627}：遇到就顺手击杀",
	-- ["{area:272} flight master"] = "{area:272}的飞行管理员",
	-- ["{area:976} flight master"] = "{area:976}的飞行管理员",
	-- ["{item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once."] = "{item:15447}十分钟内就会变质：快速杀死镇上的天灾军团，然后立刻用{item:15454}把七块研磨好。",
	-- ["{npc:10739} waits inside the farmhouse at the {area:202}, by the cauldron; his bears roam the hills north and east of it, towards the {zone:1423}."] = "{npc:10739}在{area:202}大锅旁的农舍里。他要你打的熊出没在农舍以北和以东的山丘上，靠{zone:1423}方向。",
	-- ["{npc:10778}'s farm is the first one east of the {area:152}. Jabbering Ghouls on the farm carry the other half of her charm; {npc:11075} guards the cauldron in the field.\nCareful: One or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron."] = "{npc:10778}的农场是{area:152}以东第一座农场。农场里的喋喋不休的食尸鬼携带她护符的另一半；{npc:11075}守着田里的大锅。\n小心：通常有一两只亡灵与他并肩战斗，使用大锅后还可能有更多护锅者来袭。",
	-- ["{npc:10880} walks the {object:172982} and the streets off it: look for him on the way to the flight master's tower; the circle on the map is his walk."] = "{npc:10880}在{object:172982}及其周边街道巡逻：在前往飞行管理员塔楼的路上留意他；地图上的圆圈就是他的巡逻范围。",
	-- ["{npc:10880}: for {npc:7776} at {quest:7492}, at the end of this guide"] = "{npc:10880}：交给{quest:7492}的{npc:7776}，在本指南末尾",
	-- ["{npc:10922}: the Cleansed Water from Islen in the {zone:1413}"] = "找{npc:10922}交净化过的水，水是从{zone:1413}的伊斯伦那里拿的",
	-- ["{npc:10926}'s ghost stands in the ruins of {area:2262}, in the south-west."] = "{npc:10926}的鬼魂站在西南方{area:2262}的废墟中。",
	-- ["{npc:11019}, at the Sanctuary's east side, takes {npc:11018}'s report."] = "{npc:11019}在翡翠圣地东侧，把{npc:11018}的报告交给他。",
	-- ["{npc:11019}: {npc:9518}, in {area:1763}, on the last guide's ride north through {zone:1448}"] = "从{npc:11019}接任务，目标{npc:9518}在{area:1763}，跟随最后一份指南沿{zone:1448}北上时再做",
	-- ["{npc:11038} offers {quest:5281} from level 55; under it, the next {spell:437801} stop offers it again."] = "55级起可从{npc:11038}接{quest:5281}。本篇后面到{spell:437801}礼拜堂时还能接。",
	-- ["{npc:11038}, if you didn't take {quest:5281} on the last stop"] = "上次停留时没接{quest:5281}的话，这次找{npc:11038}接。",
	-- ["{npc:11063}'s Heroes of Darrowshire needs a group in {area:190} and a ride back here at the end: leave it."] = "{npc:11063}的《达隆郡的英雄》要在{area:190}组队完成，最后还得回这里交，跳过。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner."] = "鬼魂{npc:11140}站在西北角{area:2627}的一间小屋旁。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut."] = "鬼魂{npc:11140}站在西北角{area:2627}的一间小屋旁；{npc:12384}坐在小屋里。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time."] = "幽灵{npc:11140}站在{area:2627}西北角的一间小屋旁；{npc:12384}坐在小屋里。\n小心：恐惧谷之魂（{npc:14564}，59-60）在{npc:11140}的小屋以北的西北角飘荡，墓穴恐魔（{npc:8557}，57-58）和墓穴行者（{npc:8556}，55-56）站在周围；其中一些会定身你。慢慢走进去，一次拉一只。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "幽灵{npc:11140}站在{area:2627}西北角的一间小屋旁，{npc:12384}坐在屋里。\n小心，恐惧谷的灵魂（59-60级）在{npc:11140}的小屋北边不远处的西北角游荡。屋子周围有地穴恐魔（57-58级）和地穴巡逻者（55-56级），其中有些会定身。慢慢走进去，一次只引一只。\n小心，{npc:16184}（60级精英）在{area:2627}和其西南方的{area:2626}巡逻。进来前先看清它的位置，等它走过去。",
	-- ["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558}在附近巡逻，请在地图标示的圆圈内寻找",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}."] = "{npc:15193}的勇士占据着{area:2261}北边{area:2260}的农舍。",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His {npc:8564} hunt, in the north of the zone, waits for the next guide's Plaguelands trip."] = "{npc:15193}的勇士占据着{area:2261}北边{area:2260}的农舍。他的{npc:8564}狩猎任务在本地区北部，留到下一份指南再来瘟疫之地时完成。",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse."] = "{npc:15193}的勇士占据着{area:2260}的农舍。",
	-- ["{npc:1855}'s next errand, Of Lost Honor, leads into the Mossflayer trolls (57-59) of the far north-east: leave it."] = "{npc:1855}的下一个任务《失落的荣耀》要去最东北边烂苔巨魔（57-59级）出没的地方，跳过。",
	-- ["{npc:7771} camps by the {area:1336} road, south of {area:976}."] = "{npc:7771}在{area:976}南边通往{area:1336}的路旁扎营。",
	-- ["{npc:8565} walks around {area:2276}: look inside the circle on the map"] = "{npc:8565}在{area:2276}附近巡逻，请在地图标出的圆圈内寻找",
	-- ["{npc:9299} is a ghost at the graveyard just north of {area:976}; the Conspicuous Gravestone is south of it, outside the town wall."] = "{npc:9299}是{area:976}正北墓地里的一个鬼魂；明显的墓碑在它南边、城墙外面。",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "{npc:9861}、{npc:9860}和{npc:9517}（57级）在{area:1770}深处，洞口在{area:1763}北边。一路清理隧道里的怪。小心，三个首领会一起参战，先清掉周围的小怪，免得多引敌人。完成「净化费伍德」后，可以找{npc:9529}要{item:11511}。随身带着信标时，教徒才会掉落被污染的灵魂碎片。",
	-- ["{npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The cultists' Corrupted Soul Shards show only while you carry {npc:9529}'s {item:11511} (from Cleansing Felwood): without it, skip them."] = "{npc:9861}、{npc:9860}和{npc:9517}（57级）都在{area:1770}深处，洞口在{area:1763}北边。一路清理隧道里的怪。小心，三个首领会一起参战。先清掉周围的小怪，免得多引敌人。只有带着{npc:9529}在《净化费伍德》中给的{item:11511}，教徒才会掉落被污染的灵魂碎片。没带信标就跳过碎片。",
	-- ["{object:1661}'s flight master is in the {object:36078}'s west tower, outside the walls."] = "{object:1661}的飞行管理员在{object:36078}城墙外的西塔上。",
	-- ["{quest:3914} goes back to {npc:8737} in Un'Goro: keep it."] = "{quest:3914}要交还给安戈洛的{npc:8737}：留着它。",
	-- ["{quest:3941} goes to {npc:9117} in the cave here, on the next guide's return to {area:541}: keep it."] = "{quest:3941}要交给这里洞穴中的{npc:9117}，下一份指南返回{area:541}时再交，先保留任务。",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it if you have it."] = "{quest:5086}在{zone:1448}，之后那一趟再去：如果你有就留着。",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086}在{zone:1448}，以后才会去，先保留任务。",
	-- ["{quest:5168}'s items lie in the later Plaguelands zones: keep it."] = "{quest:5168}要的物品在之后的瘟疫之地地区：留着它。",
	-- ["{quest:5211}'s spirits come with the {area:2264} stop later in this guide: keep it."] = "{quest:5211}的灵魂会在本指南稍后前往{area:2264}时完成：留着它。",
	-- ["{quest:5510}: the {area:2627} undead drop them while you wear the {item:12846}"] = "{quest:5510}：佩戴{item:12846}时，{area:2627}的亡灵会掉落",
}
