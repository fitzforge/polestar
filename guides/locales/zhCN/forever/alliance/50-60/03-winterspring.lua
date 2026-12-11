-- Chinese (simplified) (zhCN): the guide forever/alliance/50-60/03-winterspring (forever/alliance/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring
	["{area:2255} first, then Un'Goro, then {zone:1448} and {zone:1452} again."] = "先去{area:2255}，再去安戈洛，然后再回到{zone:1448}和{zone:1452}。",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "飞往{area:2255}",

	-- Step 2: Everlook
	-- {area:2255} Everlook · {npc:11754} Meggi Peppinrocker
	["The flight lands in {area:2255}: {npc:11754} and Umi stand around the town before you ride west."] = "飞抵{area:2255}。{npc:11754}和乌米都在镇上，之后再往西骑。",
	-- {npc:11754} Meggi Peppinrocker · {npc:9298} Donova Snowden · {area:2255} Everlook
	["{npc:11754}, for {npc:9298}: walks around {area:2255}, look inside the circle on the map"] = "{npc:11754}（{npc:9298}的任务）在{area:2255}四处走动，请在地图圈出的范围内寻找。",
	-- {npc:10305} Umi Rumplesnicker
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{npc:10305}: the Rogue Ice Thistles on the road west carry the furs"] = "{npc:10305}要的毛皮由西边路上的游荡的冰蓟雪人掉落。",

	-- Step 3: The road west: feathers
	["The road west: feathers"] = "",
	-- {npc:9298} Donova Snowden
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast · Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride. Leave the Rogue Ice Thistles and Fledgling Chillwinds for the return pass at 54+."] = "",

	-- Step 4: Donova Snowden
	-- {npc:9298} Donova Snowden
	["{npc:9298} camps beside the hot springs at the western end of the road."] = "{npc:9298}的营地在道路西端的温泉旁。",
	-- {item:11243} Videre Elixir
	["With the {item:11243} from Gregan"] = "带上从格雷甘·山酒那里拿到的{item:11243}。",

	-- Step 5: Donova Snowden
	-- {quest:5082} Threat of the Winterfall · {area:1769} Timbermaw Hold · {area:1998} Talonbranch Glade · {area:392} Ratchet
	["Take {quest:5082} now and clear the Winterfall camp on the return pass at 54+; head through {area:1769} to {area:1998} for {area:392} and Un'Goro first."] = "",
	["Worked on the return pass at 54+: keep it"] = "",
	-- {npc:9299} Gaeriyan · {area:976} Gadgetzan
	["{npc:9299}, at the graveyard just east of {area:976}, later in this guide"] = "{npc:9299}在{area:976}东边不远的墓地，本指南稍后会去那里。",

	-- Step 6: Felwood
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden · {zone:1448} Felwood · {area:1998} Talonbranch Glade
	-- was: ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "从{area:1769}的隧道穿过去，入口就在{npc:9298}北边不远处，另一头通往{zone:1448}。"
	["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448} and south to {area:1998}."] = "",
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{area:1769}, {zone:1448} side"] = "{area:1769}靠{zone:1448}的一侧",

	-- Step 7: Talonbranch Glade
	-- {area:1998} Talonbranch Glade
	-- was: ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "从洞口往南骑到{area:1998}，那是路旁的暗夜精灵营地。"
	["Ride south to {area:1998}, the night elves' camp on the road."] = "",

	-- Step 8: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "飞往{area:392}",

	-- Step 9: Fly to Theramore
	["Fly to Theramore"] = "飞往塞拉摩岛",

	-- Step 10: The Barrens
	-- {zone:1413} The Barrens · {area:392} Ratchet
	["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "从塞拉摩出发，向西骑入{zone:1413}，再沿海岸向北到{area:392}。",

	-- Step 11: Ratchet
	-- {npc:8496} Liv Rizzlefix
	["{npc:8496}: the ash is in Un'Goro; inside"] = "{npc:8496}在屋内，火山灰在安戈洛环形山。",

	-- Step 12: The Stone Circle
	-- {quest:3444} The Stone Circle
	["{quest:3444} stands on the hill just south-west of the flight master."] = "{quest:3444}就在飞行管理员西南边不远的山丘上。",

	-- Step 13: Islen Waterseer
	-- {npc:5901} Islen Waterseer
	["{npc:5901} stands on the coast south-east of town."] = "{npc:5901}站在城镇东南方的海岸上。",
	-- {zone:1448} Felwood
	["For Greta in {zone:1448}, later in this guide: keep it"] = "先留着，稍后按本指南交给{zone:1448}的格雷塔·苔蹄。",

	-- Step 14: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "飞往{area:976}",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392}的飞行管理员",

	-- Step 15: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {quest:4243} Chasing A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} ({quest:4243}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "{area:976}的拍卖行是安戈洛之前的最后一个。在那里，{npc:9623}（{quest:4243}）会在护送前要一个{item:10561}，这是一件{skill:202}物品：如果你想做这条任务线，就在这里买一个。",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}：在屋内",
	-- {npc:7876} Tran'rek
	["{npc:7876}, north side of town: the tar is in Un'Goro"] = "{npc:7876}在城镇北侧，沥青在安戈洛环形山。",

	-- Step 16: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir
	["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299}是镇子东边不远处墓地里的鬼魂：在那里喝下一瓶{item:11243}，它会杀死你，释放灵魂后以鬼魂形态和他交谈。然后跑回尸体处复活：墓碑就在附近。",
	-- {npc:8737} Linken · {area:541} Marshal's Refuge
	["{npc:8737} in {area:541}, Un'Goro: keep it"] = "先留着，之后去找{npc:8737}，他在安戈洛环形山的{area:541}。",

	-- Step 17: Broken Pillar
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar
	["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "向西南骑行到{area:1938}的{npc:7771}营地。",
	-- {npc:7771} Marvon Rivetseeker · {area:1417} Sunken Temple
	["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "{npc:7771}的后续任务「深入神庙」要进{area:1417}做，跳过。",

	-- Step 19: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "飞往{area:541}",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976}的飞行管理员",

	-- Step 20: Marshal's Refuge
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9999} Ringo · {npc:9117} J.D. Collie · {npc:9618} Karna Remtravel
	-- was: ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "从{area:976}飞往{area:541}。{npc:9997}的朋友{npc:9999}失踪了。{npc:8737}站在营地最里面，{npc:9117}在他身后的洞里。{npc:9618}就在营地外，往东出去的路上。"
	["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:9117} waits in the cave at the back of the refuge; {npc:9618} stands just outside, on the way out east."] = "",
	-- {npc:9997} Spraggle Frock
	["The wooden sign beside {npc:9997}"] = "{npc:9997}旁边的木牌",

	-- Step 21: J.D. Collie: Northern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: catch-up if not done on the first Un'Goro visit"] = "",

	-- Step 22: Linken
	-- {npc:8737} Linken · {npc:9117} J.D. Collie
	["{npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}：在地下",
	-- {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["For {npc:9116} in {zone:1448}, later in this guide: keep it"] = "先留着，稍后按本指南交给{npc:9116}，地点在{zone:1448}。",

	-- Step 23: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9997} Spraggle Frock · {npc:6584} King Mosh
	-- was: ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "水晶塔在营地东边的山坡上。{npc:9166}在附近的山坡上盘旋，击杀它们可推进{npc:9997}的任务。\n小心，{npc:6584}是60级稀有魔暴龙，在环形山西部的27,46附近游荡，遇到就骑乘离开。"
	["{npc:9166} circle the slopes east of the refuge: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "",

	-- Step 24: Northern Pylon
	["Northern Pylon"] = "北部水晶塔",
	["The pylon stands on the slope east of the refuge."] = "水晶塔在避难所东边的山坡上。",

	-- Step 25: A-Me 01
	-- {area:1943} Ironstone Plateau
	["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "向东骑行到{area:1943}，机器人站在猩猩中间。别进那里的深洞。",
	["Below ground"] = "在地下",

	-- Step 26: A-Me 01, with a Mithril Casing
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing
	["{npc:9623}, with a {item:10561}"] = "",
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {npc:9618} Karna Remtravel · {area:541} Marshal's Refuge
	["{npc:9623} takes your {item:10561}, then asks you to see her back to {npc:9618} at {area:541}."] = "",

	-- Step 27: Escort A-Me 01
	-- {npc:9623} A-Me 01
	["Escort {npc:9623}"] = "",
	-- {npc:9623} A-Me 01 · {area:541} Marshal's Refuge
	["Stay with {npc:9623} on the walk down to {area:541}: the plateau's gorillas and the crater's beasts go for her on the way."] = "",

	-- Step 28: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau
	["{area:1943}: kill these as you meet them"] = "{area:1943}：沿途击杀以下目标",
	-- {area:1943} Ironstone Plateau · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "猩猩生活在水晶塔东边不远处的{area:1943}：趁着人在上面，现在就收集交给{npc:9619}的毛皮。不要进入最深处的洞穴，里面的{npc:9622}为 55 级。\n注意：50–51 级的安戈洛猩猩生命值降到 25% 时，会召集 20 码内盟友支援。这里有一座满是猩猩的洞穴，在洞内战斗会引来许多额外敌人。",
	-- {item:11478} Un'Goro Gorilla Pelt
	["{item:11478}; below ground"] = "{item:11478}：在地下",
	-- {item:11479} Un'Goro Stomper Pelt
	["{item:11479}; below ground"] = "{item:11479}：在地下",
	-- {item:11480} Un'Goro Thunderer Pelt
	["{item:11480}; below ground"] = "{item:11480}：在地下",

	-- Step 30: J.D. Collie: Eastern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon"] = "",

	-- Step 31: Lakkari Tar Pits: kill these as you meet them
	-- {area:538} Lakkari Tar Pits
	["{area:538}: kill these as you meet them"] = "{area:538}：沿途击杀以下目标",
	-- {area:538} Lakkari Tar Pits
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lords = {npc:6519} Tar Lord
	["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "焦油兽和焦油领主在{area:538}打滚，位于避难所南边、下到环形山的路上。",

	-- Step 32: The crater
	["The crater"] = "环形山",
	-- {area:538} Lakkari Tar Pits · {area:537} Fire Plume Ridge · {area:540} Slithering Scar · {item:11018} Un'Goro Soil
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Gorishi Workers = {npc:6552} Gorishi Worker
	["Tar Beasts wallow in the {area:538}; the fire elementals of {area:537} in the middle carry the ash; the Gorishi wasps of the {area:540} in the south carry the gland. Every creature in the crater can drop {item:11018}.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "焦油兽在{area:538}打滚，中央{area:537}的火元素携带灰烬，南侧{area:540}的格里什毒蜂携带腺体。环形山内所有生物都有几率掉落{item:11018}。\n注意：格里什工蝎生命值低于 45% 时，有 50% 几率呼叫 25 码内盟友支援。",

	-- Step 33: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:4292} The Bait for Lar'korwi · {zone:1451} Silithus
	["{npc:9619} camps at the foot of the ramp into the crater. Hold {quest:4292} (level 56) for the {zone:1451} guide's Un'Goro stop at 58+."] = "",
	-- {quest:4291} The Scent of Lar'korwi
	["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}，如果第一次来时接的还在身上",
	["Worked on 06-silithus at 58+: keep it"] = "",
	-- {area:1943} Ironstone Plateau
	["The pelts come from the gorillas on {area:1943}"] = "毛皮由{area:1943}上的猩猩掉落",
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}，如果第一次来之后有迅猛龙掉落了鳞片",

	-- Step 34: Damaged Blue Crystal
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417}在{npc:9619}营地西边不远处。",

	-- Step 37: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau · {area:541} Marshal's Refuge · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "猩猩生活在{area:541}以东的{area:1943}，保留毛皮交给{npc:9619}。不要进入最深处的洞穴，里面的{npc:9622}为 55 级。\n注意：50–51 级的安戈洛猩猩生命值降到 25% 时，会召集 20 码内盟友支援。这里有一座满是猩猩的洞穴，在洞内战斗会引来许多额外敌人。",

	-- Step 38: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {zone:1451} Silithus
	["Hold {quest:4301} (level 55) for the {zone:1451} guide's Un'Goro stop at 59+."] = "",
	["Worked on 06-silithus at 59+: keep it"] = "",

	-- Step 39: The abandoned camp
	["The abandoned camp"] = "",
	-- {item:11113} Crate of Foodstuffs
	["The expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "",

	-- Step 40: Eastern Pylon
	["Eastern Pylon"] = "东部水晶塔",
	["The pylon stands on the eastern cliffs above the eastern jungle."] = "",

	-- Step 41: The Marshlands: kill these as you meet them
	-- {area:1942} The Marshlands
	["{area:1942}: kill these as you meet them"] = "{area:1942}：沿途击杀以下目标",

	-- Step 42: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["Gather twenty {quest:3764} from dirt piles and creatures around the crater for Jenal in {zone:1457} (handed in on the next guide)."] = "",
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["{quest:3764}, 20 for Jenal in {zone:1457}"] = "",

	-- Step 43: The Gorishi hive
	["The Gorishi hive"] = "格里什虫巢",
	["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "沿环形山南部向西：这里全是格雷什虫巢。对孵化室（挂着幼虫的房间）使用刮擦瓶。",

	-- Step 44: Bones and equipment
	["Bones and equipment"] = "骨头和设备",
	-- {item:11112} Research Equipment
	-- plural, as words: Dinosaur Bones = {item:11114} Dinosaur Bone
	["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle.\nCareful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away."] = "穿过环形山南部向西走。西南部的精英剑龙周围，地上散落着恐龙骨头。先在剑龙周围捡骨头，缺的再打双帆龙补齐。探险队的{item:11112}就在西南部的丛林里。\n小心，57级稀有怪格鲁夫在南部的38,75附近游荡，遇到就避开。",

	-- Step 45: Western Pylon
	["Western Pylon"] = "西部水晶塔",
	["The pylon stands on the western cliffs."] = "水晶塔位于西部悬崖上。",

	-- Step 46: Krakle
	-- {area:543} Golakka Hot Springs · {npc:10302} Krakle
	["North-east from the pylon to {area:543}: {npc:10302} the goblin sits by the water."] = "从水晶塔往东北到{area:543}，地精{npc:10302}坐在水边。",

	-- Step 47: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	["The lava vents are near the top of {area:537}, to the east."] = "往东走，熔岩喷口就在{area:537}接近山顶的地方。",

	-- Step 48: Krakle
	-- {npc:10302} Krakle
	["Back west to {npc:10302} at the hot springs."] = "向西回到温泉，找{npc:10302}。",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}, later in this guide: keep it"] = "先留着，这个任务最终要交给{npc:9298}，本指南稍后会去{zone:1452}。",

	-- Step 49: Ringo
	-- {npc:9999} Ringo · {area:537} Fire Plume Ridge
	["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999}坐在环形山中央{area:537}的东南坡上。",

	-- Step 50: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "护送{npc:9999}",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "前往{area:541}的路上，{npc:9999}会晕倒，用{item:11804}唤醒他。",

	-- Step 51: J.D. Collie: Northern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon hand-in"] = "",

	-- Step 52: J.D. Collie: Eastern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon hand-in"] = "",

	-- Step 54: Fly to Gadgetzan
	-- {area:541} Marshal's Refuge
	["{area:541} flight master"] = "{area:541}的飞行管理员",

	-- Step 55: Gadgetzan
	-- {npc:10041} Gorishi Hive Queen · {area:540} Slithering Scar
	["Pestlezugg's next task, Pawn Captures Queen, sends you back to the {npc:10041} in the {area:540}: skip it."] = "匹斯特苏格的下一个任务《捕捉皇后》要你回去找{npc:10041}，它在{area:540}。跳过这个任务。",

	-- Step 57: Liv Rizzlefix
	-- {npc:8496} Liv Rizzlefix
	["{npc:8496}, inside"] = "{npc:8496}：在屋内",

	-- Step 58: Fly to Talrendis Point
	-- {area:3137} Talrendis Point
	["Fly to {area:3137}"] = "飞往{area:3137}",
	-- {area:3137} Talrendis Point · {zone:1447} Azshara · {zone:1448} Felwood · {area:1225} Ursolan
	["Fly north to {area:3137} in {zone:1447} (on the same flight line to {zone:1448}) to clear northern {zone:1447}'s level 53-54 {area:1225} and Legashi quests at level before riding west into {zone:1448}."] = "",

	-- Step 59: Ekkal: Report to Rageroar
	-- {area:3137} Talrendis Point · {npc:235903} Ekkal · {quest:86752} Report to Rageroar
	["Ride north-east up the road from {area:3137}: stop by {npc:235903} to pick up {quest:86752}."] = "",

	-- Step 60: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap
	["Ride north-east up the road to the furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 61: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 62: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235470} Satyrweed · {item:235471} Fel Mote · {npc:250023} Blackmaw Thrall
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather five {item:235470} and a {item:235471} right around the camp.\nCareful: {npc:250023} (55-57, elite) patrols the western edge of the camp: steer around him while gathering {item:235470}."] = "",
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 63: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces · {npc:235892} Prince Halanox
	["Step east to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54).\nCareful: {npc:235892} (55, elite) stands deep inside the stronghold: pull the Hellraisers, Soulstealers and Blackguards at the outer edge away from him."] = "",

	-- Step 64: Elder Bramblesnap: Tincture and Panacea
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906}: Tincture and Panacea"] = "",
	-- {npc:235906} Elder Bramblesnap · {area:1225} Ursolan · {npc:235909} Furze
	["Ride west back to {npc:235906} at {area:1225}: test his tincture on three weakened beasts right beside camp, then deliver the panacea to {npc:235909}."] = "",

	-- Step 65: Felwood
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride south-west out of {zone:1447} into {zone:1440} and north along the road into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",

	-- Step 66: The Emerald Sanctuary
	-- {npc:10924} Ivy Leafrunner · {npc:11079} Wynd Nightchaser · {area:2253} Starfall Village
	["{npc:10924}: for {npc:11079} in {area:2253}, later in this guide; keep it"] = "留着{npc:10924}给的任务，本指南后面会带你找{npc:11079}交任务，地点在{area:2253}。",
	-- {quest:4084} Silver Heart · {item:11172} Silvery Claws · {item:11173} Irontree Heart · {area:1767} Irontree Woods · {area:1770} Shadow Hold
	["{quest:4084}: {item:11172} from the bears and {item:11173} from {area:1767} north of {area:1770}"] = "",

	-- Step 67: Jadefire Glen and Ruins of Constellas
	-- {area:2480} Jadefire Glen · {area:2481} Ruins of Constellas
	["{area:2480} and {area:2481}"] = "",
	-- {npc:9454} Xavathras · {area:2481} Ruins of Constellas
	["The Jadefire satyrs hold the glen west of the road, with {npc:9454} (54) at the back of the {area:2481} around 32.2,67.1. Clear the stealthed Shadowstalkers around him first, then pull {npc:9454} alone at full health."] = "",

	-- Step 68: Shadow Hold braziers
	-- {area:1770} Shadow Hold
	["{area:1770} braziers"] = "{area:1770}的火盆",
	-- {area:1770} Shadow Hold · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {npc:9528} Arathandris Silversky
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell."] = "{area:1770}到处都是 53-55 级的暗影议会怪物。它们成大群聚集，会一起被引来，其中许多会使用眩晕技能。击杀加德纳尔暗法师、加德纳尔术士或加德纳尔执行者，平均约三十只掉落一把{item:13140}，可用来打开关押{npc:11018}的牢房。"
	["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell. Keep six Corrupted Soul Shards for {npc:9528} by the Sanctuary."] = "",
	-- {object:176159} Brazier of Malice
	["{object:176159}, below ground"] = "{object:176159}：在地下",
	-- {object:176160} Brazier of Suffering
	["{object:176160}, below ground"] = "{object:176160}：在地下",
	-- {object:176158} Brazier of Pain
	["{object:176158}, below ground"] = "{object:176158}：在地下",
	-- {object:176161} Brazier of Hatred
	["{object:176161}, below ground"] = "{object:176161}：在地下",
	-- {item:11515} Corrupted Soul Shard · {npc:9528} Arathandris Silversky
	["{item:11515}, from the same cultists for {npc:9528}"] = "",
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, in her cell; below ground"] = "{npc:11016}，在地下的牢房内",

	-- Step 69: Arko'narin
	-- {area:1770} Shadow Hold
	["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "带她离开{area:1770}，在出洞前确保她存活：先清理回程路上的怪物。",

	-- Step 70: Statue of Malorne
	-- {area:1770} Shadow Hold · {area:1767} Irontree Woods · {object:661778} Statue of Malorne (no name in this language: may be words) · {quest:86611} Stag Lord's Bauble
	["On the ride north-east from {area:1770} toward {area:1767}, click the {object:661778} for {quest:86611}."] = "",
	-- {object:661778} Statue of Malorne (no name in this language: may be words) · {npc:9465} Golhine the Hooded · {area:1998} Talonbranch Glade
	["{object:661778}: for {npc:9465} at {area:1998}"] = "",

	-- Step 71: Irontree Woods: Silver Heart
	-- {area:1767} Irontree Woods · {item:11173} Irontree Heart · {item:11172} Silvery Claws
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper · Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Ride north-east to the northern edge of {area:1767} for an {item:11173} from the Irontree Stompers (52-53), staying north of the Ancient Irontree Walkers (59, elite), and take {item:11172} from the Angerclaw bears along the road back south."] = "",
	-- {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper
	["{item:11173}, from Irontree Stompers"] = "",
	-- {item:11172} Silvery Claws
	-- plural, as words: Angerclaw Bears = {npc:8956} Angerclaw Bear
	["{item:11172}, from Angerclaw Bears and Felpaw Wolves"] = "",

	-- Step 72: Talonbranch Glade: Stag Lord's Bauble
	-- {area:1998} Talonbranch Glade · {npc:9465} Golhine the Hooded
	["Step east into {area:1998} to hand the bauble to {npc:9465}."] = "",

	-- Step 73: The Emerald Sanctuary
	-- {quest:4906} Further Corruption · {npc:10648} Xavaric · {quest:5204} Retribution of the Light · {npc:9518} Rakaiah · {quest:5242} A Final Blow · {npc:9517} Shadow Lord Fel'dan · {zone:1451} Silithus · {zone:1448} Felwood
	["Ride back south to the Sanctuary. Hold {quest:4906} ({npc:10648} 55), {quest:5204} ({npc:9518} 56) and {quest:5242} ({npc:9517} 57) for the {zone:1451} guide's {zone:1448} pass at 59+."] = "",
	-- {quest:5242} A Final Blow
	["{quest:5242}: worked on 06-silithus at 59+: keep it"] = "",
	-- {quest:5204} Retribution of the Light
	["{quest:5204}: worked alongside 5242 on 06-silithus at 59+: keep it"] = "",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}：在屋内",
	-- {quest:4906} Further Corruption
	["{quest:4906}: worked on 06-silithus at 59+: keep it"] = "",
	-- {quest:4005} Aquementas · {zone:1446} Tanaris · {zone:1451} Silithus
	["{quest:4005}: summoned in {zone:1446} on the {zone:1451} guide's way south: keep it"] = "",

	-- Step 74: Arathandris Silversky
	-- {npc:9528} Arathandris Silversky · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	-- was: ["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into {area:1770}) on the spot."] = "{npc:9528}在从翡翠圣地沿路走不远的废墟里。两次进入{area:1770}时收集的六块被污染的灵魂碎片，就在这里交给他。"
	["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards from {area:1770} on the spot."] = "",

	-- Step 75: Felpaw Village
	-- {area:1762} Felpaw Village · {area:1769} Timbermaw Hold
	["Ride north up the road to {area:1762}, west of {area:1769}'s cave mouth.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "",

	-- Step 76: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "仅当木喉要塞对你已是中立时：死木熊怪大约每三十只掉落一个{quest:8470}，交给{area:1769}入口内侧的{npc:11558}。声望低于中立时她不接这个任务：跳过。",

	-- Step 77: Nafien
	-- {npc:11556} Salfa · {zone:1452} Winterspring
	["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "{npc:11556}在隧道通往{zone:1452}的那一头",

	-- Step 78: Nafien: Feathers
	-- {npc:15395} Nafien
	["{npc:15395}: Feathers"] = "",

	-- Step 79: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Step into the cave mouth of {area:1769}."] = "",

	-- Step 80: Kernda
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["{npc:11558} stands just inside the {area:1769} cave: she takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "{npc:11558}就在{area:1769}洞口内不远处。木喉要塞声望达到中立后，她才会收下图腾，否则跳过这一步。",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}在附近走动：到地图标示的圆圈内寻找",

	-- Step 81: Meilosh
	-- {npc:11557} Meilosh · {npc:11558} Kernda · {quest:6031} Runecloth
	["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} only from Friendly with the Timbermaw; otherwise skip it."] = "{npc:11557}就在洞口内不远处，{npc:11558}旁边。木喉要塞声望达到友善后，他才会接受三十份{quest:6031}，否则跳过这一步。",
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	-- was: ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "木喉要塞声望达到友善后，把{item:14047}留给{npc:11557}。"
	["{quest:6031}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "",
	-- {npc:11557} Meilosh
	["{npc:11557}; below ground"] = "{npc:11557}，在地下",

	-- Step 82: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "进入{zone:1452}",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Through {area:1769}'s tunnel to its {zone:1452} end."] = "穿过{area:1769}的隧道，从{zone:1452}一侧出来。",

	-- Step 83: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}就站在{area:1769}隧道的{zone:1452}出口处，也就是你出来的地方。",

	-- Step 84: Donova Snowden
	-- {npc:9298} Donova Snowden · {npc:10302} Krakle · {quest:4842} Strange Sources · {zone:1451} Silithus · {area:2255} Everlook · {quest:5250} Starfall
	["Ride on to {npc:9298}'s camp beside the hot springs: hand in {npc:10302}'s note and take {quest:4842} (worked at 58+ on the {zone:1451} guide), then ride east along the road for {area:2255} and {quest:5250} before clearing the Winterfall camp at 54+."] = "",
	-- {quest:4842} Strange Sources · {area:2249} Frostwhisper Gorge
	["{quest:4842}: worked from {area:2249} on 06-silithus at 58+: keep it"] = "",

	-- Step 85: The road to Everlook: furs and horns
	-- {area:2255} Everlook
	["The road to {area:2255}: furs and horns"] = "去{area:2255}的路上收集毛皮和角",
	-- {area:2255} Everlook
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind · Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti · Chillwind Chimaeras = {npc:7448} Chillwind Chimaera
	-- was: ["Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of {area:2255}, toward {npc:9298}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "还缺厚雪人毛皮或完整的冰风奇美拉角？游荡的冰蓟雪人和冰风奇美拉幼兽都是53-55级，出没在{area:2255}以西、通往{npc:9298}的路边。{area:2255}以东的丘陵只有冰蓟雪人（55-56级）、冰蓟雪人女王、冰蓟雪人王、冰风奇美拉（55-57级）和冰风破坏者（57-59级）。别在那里刷这两样东西。"
	["The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road east toward {area:2255}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "",
	-- {item:12366} Thick Yeti Fur
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{item:12366}, from the Rogue Ice Thistles"] = "从游荡的冰蓟雪人身上拾取{item:12366}。",
	-- {item:12444} Uncracked Chillwind Horn
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["{item:12444}, from the Fledgling Chillwinds"] = "从冰风奇美拉幼兽身上拾取{item:12444}。",

	-- Step 86: Everlook
	-- {area:2255} Everlook · {quest:977} Are We There, Yeti? · {zone:1451} Silithus
	["Ride east into {area:2255}: hold {quest:977} part 2 (Matriarchs 56-58) for the {zone:1451} guide's {area:2255} pass at 58+."] = "",
	-- {npc:11755} Harlo Wigglesworth · {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["{npc:11755}: for {npc:10301} in {area:2253}, just back up the road"] = "{npc:11755}给的任务要交给{npc:10301}，他在{area:2253}，沿原路往回走不远。",
	-- {npc:10431} Gregor Greystone
	["{npc:10431}: keep it for the Plaguelands, on the next guide; inside"] = "{npc:10431}在屋内。先留着任务，按下一份指南到瘟疫之地再做。",

	-- Step 87: Starfall Village
	-- {area:2253} Starfall Village · {npc:11079} Wynd Nightchaser · {npc:10301} Jaron Stoneshaper
	["Ride back north-west to {area:2253} on its hill: {npc:11079} and {npc:10301} stand together."] = "向西北骑回山丘上的{area:2253}，{npc:11079}和{npc:10301}站在一起。",
	-- {quest:5250} Starfall
	["The relics are in the ruins just south of {quest:5250}"] = "遗物在{quest:5250}南边不远的废墟里。",

	-- Step 88: The Ruins of Kel'Theril
	-- {npc:10304} Aurora Skycaller · {zone:1423} Eastern Plaguelands
	["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "下一份指南会带你去{zone:1423}找{npc:10304}，把四块遗物碎片交给她。",

	-- Step 89: Jaron Stoneshaper's camp
	-- {npc:10301} Jaron Stoneshaper
	["{npc:10301}'s camp"] = "{npc:10301}的营地",
	-- {npc:10301} Jaron Stoneshaper · {area:2245} Mazthoril
	["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "向东南沿山谷而下，到{area:2245}雪地里{npc:10301}的破损箱子处，他被毁的马车就在东边。",

	-- Step 90: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}：沿途击杀以下目标",
	-- {npc:9298} Donova Snowden · {item:12771} Empty Firewater Flask · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	-- plural, as words: Winterfall Ritual Totems = {quest:8471} Winterfall Ritual Totem
	["Ride back north up the valley and west along the road to the Winterfall camp beside {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty), which {npc:11558} takes inside {area:1769} if you are Neutral with the Timbermaw.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "",

	-- Step 91: Winterfall Ritual Totem
	-- {npc:11558} Kernda
	["{npc:11558} takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "木喉要塞声望达到中立后，{npc:11558}才会收下图腾，否则跳过这一步。",
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold · {area:493} Moonglade
	["For {npc:11558} in {area:1769} on the way into {area:493}"] = "",

	-- Step 92: Donova Snowden
	-- {area:1762} Felpaw Village · {zone:1448} Felwood
	-- was: ["The Deadwood cauldron in {area:1762}, at the {zone:1448} end of the tunnel"] = "死木蒸锅在{area:1762}，靠近隧道通往{zone:1448}的出口。"
	["The Deadwood cauldron in {area:1762}, just outside the {zone:1448} end of the tunnel"] = "",

	-- Step 93: Salfa: Winterfall Activity
	-- {area:1769} Timbermaw Hold · {quest:8464} Winterfall Activity · {npc:11556} Salfa · {zone:1451} Silithus · {area:2255} Everlook
	["On the way north into {area:1769}, take {quest:8464} from {npc:11556} at the tunnel mouth for the {zone:1451} guide's {area:2255} pass at 58+."] = "",
	-- {area:2255} Everlook
	["Worked from {area:2255} on 06-silithus at 58+: keep it"] = "",

	-- Step 94: Deadwood Cauldron
	-- {area:1769} Timbermaw Hold · {area:1762} Felpaw Village · {area:493} Moonglade · {npc:9298} Donova Snowden · {quest:5085} Mystery Goo · {zone:1451} Silithus · {zone:1452} Winterspring
	["Step into {area:1769}'s tunnel to the Deadwood cauldron at the top of {area:1762}, just west of the cave mouth, then take the {area:493} branch straight down to {area:493} ({npc:9298} takes {quest:5085} on the {zone:1451} guide's return through {zone:1452})."] = "",
	-- {quest:5085} Mystery Goo · {npc:9298} Donova Snowden
	["{quest:5085}: handed to {npc:9298} on 06-silithus at 58+: keep it"] = "",

	-- Step 95: Kernda: Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: Winterfall totem"] = "",
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold · {area:493} Moonglade
	["Hand the {quest:8471} to {npc:11558} inside {area:1769} on your way into {area:493}."] = "",

	-- Step 96: Sindrayl
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:10897} Sindrayl · {area:2361} Nighthaven
	["Take the {area:493} branch of {area:1769}'s tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any Winterfall furbolg can drop the totem, about one kill in thirty: if the top-up did not bring one, keep killing them here until it drops, then right-click it."] = "任何冬泉熊怪都有几率掉落图腾，平均每击杀三十只掉落一个。若补经验时没有获得，就在这里继续击杀，直到掉落，再右键点击。",
	-- ["Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh."] = "这里的熊怪都可能掉落{item:12771}（约每十只掉一个，完成这些任务所需的击杀过程中就能拿到）和{quest:8471}（约每三十只掉一个）：掉了哪个就右键点击哪个。熊怪掉落的{item:14047}留给梅罗什。",
	-- ["Back into {area:1770}: the succubus {npc:9518} (56) waits on the way to its deepest chamber, with Trey Lightforge's remains beside her.\nCareful: {npc:9518} is level 56: clear the cultists around her first and fight her at full health."] = "返回{area:1770}。往最深处的洞室走，路上会遇到魅魔{npc:9518}（56级），特雷·莱弗治的残骸就在她旁边。\n小心，{npc:9518}是56级。先清掉她周围的信徒，满血再开打。",
	-- ["Back north through {area:1769}'s tunnel to {npc:9298}."] = "向北原路穿过{area:1769}的隧道，回去找{npc:9298}。",
	-- ["Back through the tunnel to {zone:1448} and south past {area:1998}: the {quest:5086} (53) roam the north-eastern tip of {area:1767}."] = "穿过隧道回到{zone:1448}，向南经过{area:1998}。{quest:5086}的目标（53级）在{area:1767}的东北角游荡。",
	-- ["Back to the hills: only the Ice Thistle Matriarchs (56-57) and Patriarchs (57-58) carry the horns.\nCareful: take the Matriarchs at the edge of the hills, one at a time, and leave the Patriarchs: their horns drop from both."] = "回到丘陵：只有冰蓟雪人女王（56-57级）和冰蓟雪人族长（57-58级）身上有角。\n注意：在丘陵边缘逐个击杀冰蓟雪人女王，别碰族长：两者都会掉落角。",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns."] = "返回山丘：只有冰蓟雪人女王和冰蓟雪人王携带角。",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns. Keep killing yetis until level 54: Harlo's wildkin quests are red before that."] = "回到山丘：只有冰蓟雪人女王和冰蓟雪人族长携带角。一直杀雪人到54级：在此之前哈尔罗·巴纳比的枭兽任务是红色的。",
	-- ["Back to {npc:11053} at {area:3197}."] = "回到{area:3197}找{npc:11053}。",
	-- ["Boat to {area:150}"] = "乘船前往{area:150}",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "小心：59级精英古老铁木行者站在{quest:5086}的目标之间：在营地东北角（约50.6,22.4）一次一只地打恐魔，每次拉怪前都先看看有没有行者。",
	-- ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "注意：{npc:10411}在非战斗状态下会隐形，开战后会召唤石翼石像鬼。总共只有三个刷新点，刷新间隔为 15 分钟。",
	-- ["Check the two outdoor Matriarchs (56) on the western slope of the yetis' hills. Leave the Patriarchs (57) and the cave alone. If you don't get both horns on this pass, skip the hunt and Umi's hand-in."] = "到雪人出没的山丘西坡，找洞外的两只冰蓟雪人女王（56级）。别打冰蓟雪人王（57级），也别进洞。这趟没拿齐两根角，就跳过收集和找乌米交任务。",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "穿过环形山南部，到坡道旁找{npc:9619}。",
	-- ["Eastern Pylon and the crate"] = "东部水晶塔和箱子",
	-- ["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him; {npc:9618} stands just outside, on the way out east."] = "从{area:976}飞往{area:541}。{npc:9997}的朋友{npc:9999}失踪了。{npc:8737}站在营地最里面，{npc:9117}在他身后的洞里。{npc:9618}就在营地外，往东出去的路上。",
	-- ["Fly to {area:271}"] = "飞往{area:271}",
	-- ["Fly to {area:3197}"] = "飞往{area:3197}",
	-- ["Fly to {area:415}"] = "飞往{area:415}",
	-- ["Follow the road east across the zone to the chapel."] = "沿道路向东穿过该地区前往圣光之愿礼拜堂。",
	-- ["Follow the road west to {npc:9298}'s camp beside the hot springs."] = "沿道路向西前往温泉旁{npc:9298}的营地。",
	-- ["Follow the southern road east into the {area:139}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "沿南边的道路向东进入{area:139}；{area:2262}的废墟在道路以南。{npc:10926}的鬼魂在南端的废屋旁玩耍。",
	-- ["Follow the southern road east into the {zone:1423}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "沿南边的道路向东进入{zone:1423}；{area:2262}的废墟在道路以南。{npc:10926}的鬼魂在南端的废屋旁玩耍。",
	-- ["Follow {npc:9298}'s directions to the mouth of {area:2256}, past the Frostmaul giants: pass them one at a time."] = "按{npc:9298}的指引前往{area:2256}入口，途经霜槌巨人：一次只引一个过去。",
	-- ["For Kernda in {area:1769}: keep it"] = "交给{area:1769}的克尔达：保留它",
	-- ["For {npc:11558} in {area:1769}, later in this guide: keep it"] = "先留着，稍后按本指南去找{npc:11558}，把图腾交给他。地点在{area:1769}。",
	-- ["Free Darrowshire Spirits: talk to them"] = "解放{npc:11064}：与它们交谈",
	-- ["From {area:271}, ride north up the road through Alterac to {area:3197}."] = "从{area:271}出发，沿道路向北穿过奥特兰克前往{area:3197}。",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}."] = "冰蓟雪人住在{area:2244}以南的山丘，冰风奇美拉在通往{area:2255}的山谷中。",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}.\nCareful: the Ice Thistle Yetis are 55-56 and the Chimaeras 55-57: take the Rogue Ice Thistles (53-55) and the Fledgling Chillwinds (53-55) at the edge of the hills, and leave the Chillwind Ravagers (57-59) alone."] = "冰蓟雪人住在{area:2244}以南的丘陵，冰风奇美拉在通往{area:2255}的山谷中。\n注意：冰蓟雪人为55-56级，冰风奇美拉为55-57级：在丘陵边缘击杀游荡的冰蓟雪人（53-55级）和冰风奇美拉幼兽（53-55级），别碰冰风破坏者（57-59级）。",
	-- ["Inside"] = "在里面",
	-- ["Into {zone:1423}"] = "进入{zone:1423}",
	-- ["Its jars are filled on the {zone:1451} guide's Un'Goro visit: keep it"] = "罐子会在{zone:1451}指南前往安戈洛时装满：保留它",
	-- ["Keep it: Gregan in {zone:1444} brews the elixir later"] = "保留它：之后{zone:1444}的格雷甘·山酒会调制药剂",
	-- ["Lead {npc:9999} north to {area:541}. When he faints, use {item:11804} on him to wake him."] = "向北护送{npc:9999}前往{area:541}。他昏倒时，对他使用{item:11804}唤醒。",
	-- ["Level 55 at {area:2246}"] = "在{area:2246}升到55级",
	-- ["Level 55.05"] = "等级 55.05",
	-- ["Loot the horns from Ice Thistle Matriarchs"] = "从冰蓟雪人女王身上拾取雪人角。",
	-- ["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride.\nThe same road crosses the Rogue Ice Thistles' ground (about one in three drops a {item:12366} for Umi) and the Fledgling Chillwinds' (about one in five drops an {item:12444} for {npc:10468}): work both here, around the road's middle.\nCareful: both are 53-55: pull the lower ones and take them one at a time."] = "往西去找{npc:9298}的路上，地上一路都有月光羽毛，53级的蓬毛枭兽在这一带游荡。骑过去时顺路捡起羽毛。\n这条路也穿过游荡的冰蓟雪人和冰风奇美拉幼兽的活动范围。雪人约每三只掉一张乌米要的{item:12366}，奇美拉约每五只掉一个{item:12444}，是{npc:10468}要的。在这条路的中段附近打这两种怪。\n小心，两种怪都是53-55级。挑等级较低的怪引过来，一次只打一只。",
	-- ["North-west out of the camp to {area:199}, west of Andorhal: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54)."] = "从营地向西北前往安多哈尔以西的{area:199}：{npc:11075}（53级）在喋喋不休的食尸鬼（54级）之间守着大锅。",
	-- ["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the same ghost in {area:2262}."] = "沿道路向东离开{area:3197}，{npc:10927}的农舍位于{area:197}：她的{quest:5142}也是交给{area:2262}的那个鬼魂。",
	-- ["On {npc:10978}, by the inn"] = "在旅店旁的{npc:10978}处",
	-- ["Optional: {area:1417}"] = "可选：{area:1417}",
	-- ["Pick up the supplies around the wagon and take {npc:10301}'s amulet back from the owlbeasts nearby."] = "拾取马车周围的补给，并从附近的枭兽身上夺回{npc:10301}的护符。",
	-- ["Pristine Yeti Horns"] = "完美的雪人角",
	-- ["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "纯心、杜玛、瓦罗菲斯特和麦克唐奈站在营地中央附近，飞行管理员旁边。",
	-- ["Ride back north up the valley and west along the road to the tunnel at {zone:1452}'s western end, where Salfa stands. Walk into {area:1769} and take the {area:493} branch of the tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "骑马沿山谷向北返回，再沿路向西到{zone:1452}最西端的隧道，萨尔法就站在那里。步行进入{area:1769}，沿通往{area:493}的岔道下到{area:493}。{npc:10897}是{area:493}的飞行管理员，位于湖的南边、{area:2361}外。找他开通飞行点。{area:2361}里的飞行管理员只在对话中为德鲁伊提供飞行服务，那里没有可学的飞行路线。下一份指南从这里起飞。",
	-- ["Ride back south-east to the Sanctuary."] = "向东南骑回翡翠圣地。",
	-- ["Ride east along the road to {area:2255}."] = "沿道路向东骑往{area:2255}。",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "向东骑行到{area:537}，爬上去，在山顶附近的熔岩喷口使用{npc:10541}。",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "沿东侧向北骑行到猩猩高地。55级的猩猩{npc:9622}坐在最深的洞里：先清理洞口的猩猩。",
	-- ["Ride north out of {area:415} into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "从{area:415}骑马向北进入{zone:1448}，前往路旁的德鲁伊营地{area:2479}。",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "向北骑到{area:2627}。{npc:12384}住在破屋里，他的收据簿在附近的废弃旅店里。",
	-- ["Ride north up the road to the cave mouth of {area:1769}."] = "沿道路向北骑到{area:1769}的洞口。",
	-- ["Ride north up the valley, past {area:2255}, to {area:2253}."] = "沿山谷向北骑行，经过 {area:2255}，到达 {area:2253}。",
	-- ["Ride north-west back to the village."] = "向西北骑回村子。",
	-- ["Ride on to {npc:9298}'s camp beside the hot springs."] = "继续骑到{npc:9298}在温泉旁的营地。",
	-- ["Ride south from the cave to {area:1998}, the night elves' camp on the road."] = "从洞口往南骑到{area:1998}，那是路旁的暗夜精灵营地。",
	-- ["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "向东南沿山谷而下，到{area:2245}雪地里{npc:10301}的破损箱子处，他被毁的马车就在东边。",
	-- ["Ride south-east from {area:2255} down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "从{area:2255}骑马沿山谷向东南下行，去找{npc:10301}留在{area:2245}雪地里的「破损的箱子」。他被毁的马车就在箱子东边。",
	-- ["Ride west along the road to the night elf village."] = "沿道路向西骑到暗夜精灵的村子（坠星村）。",
	-- ["Ride west along the road to {npc:10301}."] = "沿道路向西骑到{npc:10301}处。",
	-- ["Scare {npc:10978} with {item:12928}"] = "用{item:12928}吓唬{npc:10978}",
	-- ["Short of level 54 after the yetis? Running the {area:1417} (50-54) instead of grinding gets you there faster in a group. Come back to {area:2255} afterwards."] = "打完雪人还不到54级？组队刷{area:1417}（50-54）比练级更快。之后回到{area:2255}。",
	-- ["Still short of Thick Yeti Furs or Uncracked Chillwind Horns? The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road west of {area:2255}, toward {npc:9298}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "还缺厚雪人毛皮或完整的冰风奇美拉角？游荡的冰蓟雪人和冰风奇美拉幼兽都是53-55级，出没在{area:2255}以西、通往{npc:9298}的路边。{area:2255}以东的丘陵只有冰蓟雪人（55-56级）、冰蓟雪人女王、冰蓟雪人王、冰风奇美拉（55-57级）和冰风破坏者（57-59级）。别在那里刷这两样东西。",
	-- ["The Deadwood cauldron in {area:1762}, at the {zone:1448} end of the tunnel"] = "死木蒸锅在{area:1762}，靠近隧道通往{zone:1448}的出口。",
	-- ["The Deadwood cauldron in {zone:1448}: keep it"] = "{zone:1448}的死木熊怪大锅：保留它",
	-- ["The Deadwood cauldron stands at the top of {area:1762}, just west of the cave mouth."] = "死木蒸锅在{area:1762}的高处，就在洞口西边不远处。",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it."] = "{area:2264}周围、礼拜堂西边的天灾军团会掉落两种天灾石；{npc:11064}会从它们身上升起：和每一个交谈以解放它。",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "礼拜堂西侧、{area:2264}周围的天灾怪物会掉落两种天灾石，击杀后会出现达隆郡居民的灵魂：逐一交谈，解放它们。\n注意：{npc:10411}在非战斗状态下会隐身，进入战斗后会召唤石翼石像鬼。这种眼球只有3只，每15分钟刷新一次。",
	-- ["The Winterfall camp"] = "冬泉熊怪营地",
	-- ["The Winterfall furbolg village lies east of {area:2255}: Shaman (56-57), Den Watchers (55-56) and Ursa (57-58), all above you. Kill the Shaman first, they heal, and pull from the edge. {npc:10738} in the cave at the back is elite: stay out."] = "冬泉熊怪的村子位于{area:2255}以东：冬泉萨满祭司（56-57）、冬泉巢穴守卫（55-56）和冬泉巨熊怪（57-58），都比你等级高。先杀萨满祭司，它们会治疗，从边缘开始引怪。后方洞穴里的{npc:10738}是精英：别进去。",
	-- ["The next guide starts here and flies to {area:3197}."] = "下一份指南从这里开始，飞往{area:3197}。",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "水晶塔位于{npc:9684}巢穴上方的东部悬崖上；考察队的{item:11113}在东部丛林的废弃营地里。",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "水晶塔在营地东边的山坡上。{npc:9166}在附近的山坡上盘旋，击杀它们可推进{npc:9997}的任务。\n小心，{npc:6584}是60级稀有魔暴龙，在环形山西部的27,46附近游荡，遇到就骑乘离开。",
	-- ["The road west: feathers, furs and horns"] = "向西沿路收集羽毛、毛皮和角",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins and the Moontouched Feathers on the ground where the wildkin roam."] = "废墟位于{area:2253}以南的冰湖周围。拾取废墟中的四块遗物碎片，以及枭兽游荡处地上的月光羽毛。",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "娃娃的三个部件在{area:2262}的废屋里；拾取时可能引出鬼魂。把它们合成娃娃。",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten) and, rarely, a {quest:8471}: right-click whichever drops. Keep the {quest:6031} the furbolgs drop for Meilosh."] = "西边的冬泉熊怪营地位于{npc:11556}和{npc:9298}之间的山丘。这里任何熊怪都可能掉落{item:12771}（约十分之一），少数会掉落{quest:8471}：掉落哪个就右键点击哪个。保留熊怪掉落的{quest:6031}，交给梅罗什。",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty: it comes within the top-ups): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh.\nThe rest of {zone:1452}'s work is level 55-58: stay on this camp until level 54, so your first kills also count for {npc:9298} and {npc:11556}."] = "西侧的冬泉熊怪营地位于{npc:11556}与{npc:9298}之间的丘陵。这里的熊怪都可能掉落{item:12771}（约每十只掉一个，完成这些任务所需的击杀过程中就能拿到）和{quest:8471}（约每三十只掉一个，补经验时就能拿到）：掉了哪个就右键点击哪个。熊怪掉落的{item:14047}留给梅罗什。\n{zone:1452}余下的任务为55-58级：先在这处营地刷到54级，让前面的击杀也计入{npc:9298}和{npc:11556}的任务进度。",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Top up here first to level 55 on its Pathfinders (53-54) at the camp's edge: the Den Watchers inside are 55-56. Killing them raises your Timbermaw reputation and fills your bags with {item:14047} for Meilosh. Or, with a group, run {area:1584} or {area:2577} instead."] = "西侧的冬泉熊怪营地位于{npc:11556}与{npc:9298}之间的丘陵。先在这里营地边缘击杀冬泉探路者（53-54级），补到55级：营地内的冬泉巢穴守卫为55-56级。击杀它们能提升木喉声望，还能攒下留给梅罗什的{item:14047}。也可以组队去{area:1584}或{area:2577}。",
	-- ["The western Winterfall camp sits in the hills between {npc:9298} and the tunnel. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty) and {item:14047}, which only matter if you are Neutral (the totem) or Friendly ({npc:11557}'s {item:14047}) with the Timbermaw: keep them then.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "冬泉熊怪的西部营地在{npc:9298}和隧道之间的山里。这里的熊怪都可能掉落{item:12771}，约每十只掉一个。做这些任务时打的熊怪就足够了，捡到后右键点击瓶子。它们还会掉落冬泉仪祭图腾（约每三十只掉一个）和{item:14047}。木喉要塞声望达到中立就留着图腾，达到友善就留着{npc:11557}需要的{item:14047}。\n小心，冬泉探路者是53级，冬泉图腾师是54级，营地里面的冬泉巢穴守卫是55级。从营地边缘引怪，一次只引一只。",
	-- ["The western Winterfall furbolgs drop the beads."] = "西边的冬泉熊怪掉落珠子。",
	-- ["The {area:2247}"] = "{area:2247}",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["The {quest:5086} are just back through the tunnel, in {zone:1448}"] = "{quest:5086}的目标就在隧道另一头，原路返回{zone:1448}就能找到。",
	-- ["The {quest:5087} (57) carry their crates along the road between {area:2246} and {zone:1448}'s tunnel.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest.\nCareful: the {quest:5087} are 57, over you here: pull one at a time, away from the camp."] = "{quest:5087}（57级）带着箱子，沿{area:2246}和通往{zone:1448}的隧道之间的道路走动。\n小心，交任务时会刷出三到四只56-57级的冬泉伏击者来攻击你。可以骑坐骑跑开、潜行离开，或用{spell:5384}脱身。之后它们会聚到湖边，你就能接下一个任务。\n小心，{quest:5087}是57级，比你现在等级高。一次只引一只，拉离营地再打。",
	-- ["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448}."] = "从{area:1769}的隧道穿过去，入口就在{npc:9298}北边不远处，另一头通往{zone:1448}。",
	-- ["To {zone:1455}"] = "前往{zone:1455}",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for."] = "先在这里补到55.05级，再去{area:2255}交还任务，交完会升到56级。击杀{area:2246}附近营地的冬泉熊怪（冬泉探路者、冬泉图腾师、冬泉巢穴守卫）：既能提升木喉声望，满足这里的任务和穿越{area:1769}的要求，又能拿到它们掉落的{quest:8471}，并攒够梅罗什需要的三十块符文布。",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for. Or, with a group, run {area:1584} or {area:2577} instead."] = "先在这里补到55.05级，再去{area:2255}交还任务，交完会升到56级。击杀{area:2246}附近营地的冬泉熊怪（冬泉探路者、冬泉图腾师、冬泉巢穴守卫）：既能提升木喉声望，满足这里的任务和穿越{area:1769}的要求，又能拿到它们掉落的{quest:8471}，并攒够梅罗什需要的三十块符文布。也可以组队去{area:1584}或{area:2577}。",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need. Or, with a group, run the {area:1584} dungeon or the {area:1583} dungeon (Lower) instead."] = "在这里补到55.05级，再去{area:2255}交任务，交完会升到56级。刷{area:2246}附近营地的冬泉熊怪（冬泉探路者、冬泉图腾师、冬泉巢穴守卫）：击杀可提升木喉声望，这里的任务和穿越{area:1769}都需要。也可以组队去{area:1584}副本或{area:1583}副本（下层）。",
	-- ["Umi's next task scares three goblins in {area:2255}, {area:976} and Un'Goro, behind the route now: skip it."] = "乌米的下一个任务要去{area:2255}、{area:976}和安戈洛环形山吓唬三个地精。现在做这个任务要走回头路，跳过。",
	-- ["Wait a moment for {npc:9116}"] = "稍等{npc:9116}片刻",
	-- ["Walk through {area:1769} to {zone:1448} and fly on to the Eastern Kingdoms ({area:442}, the boat to {area:150}). Fly to {area:271} and ride north up the road through Alterac to {area:3197}."] = "穿过{area:1769}前往{zone:1448}，再飞往东部王国（{area:442}，乘船前往{area:150}）。飞往{area:271}，沿道路向北穿过奥特兰克前往{area:3197}。",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there at 47, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "你的炉石没有绑定在{zone:1455}（{zone:1425}指南会在47级时绑定在那里，本指南也会经由那里离开{zone:1452}）：改为绑定在{area:2255}，方便往返城镇。",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "你的炉石没有绑定在{zone:1455}（{zone:1425}指南会绑定在那里，本指南也会经由那里离开{zone:1452}）：改为绑定在{area:2255}，方便往返城镇。",
	-- ["Your Hearthstone is still set at {zone:1455}: from there the gryphon to {area:3197} is about ten minutes quicker than {area:2255}'s flight to Theramore and the boat."] = "你的炉石仍绑定在{zone:1455}：从那里乘狮鹫飞往{area:3197}，比从{area:2255}飞往塞拉摩岛再乘船快大约十分钟。",
	-- ["Zaeldarr is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "流亡者塞达尔是精英：建议组队。他在该地区西南的墓穴{area:2261}底层等候。",
	-- ["grind on {npc:7442}"] = "刷{npc:7442}升级",
	-- ["grind on {npc:7460} at the {area:2247}, {zone:1452}"] = "在{zone:1452}的{area:2247}刷{npc:7460}",
	-- ["{area:150} flight master"] = "{area:150}的飞行管理员",
	-- ["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell."] = "{area:1770}到处都是 53-55 级的暗影议会怪物。它们成大群聚集，会一起被引来，其中许多会使用眩晕技能。击杀加德纳尔暗法师、加德纳尔术士或加德纳尔执行者，平均约三十只掉落一把{item:13140}，可用来打开关押{npc:11018}的牢房。",
	-- ["{area:199} cauldron"] = "{area:199}的大锅",
	-- ["{area:2247}: kill these as you meet them"] = "{area:2247}：沿途击杀以下目标",
	-- ["{area:2255} flight master"] = "{area:2255}的飞行管理员",
	-- ["{area:2255}'s inn"] = "{area:2255}的旅店",
	-- ["{area:2269}: kill these as you meet them"] = "{area:2269}：沿途击杀以下目标",
	-- ["{area:489} flight master"] = "{area:489}的飞行管理员",
	-- ["{item:11515}, from the same cultists: {npc:9528} takes six by the Sanctuary if you did Cleansing Felwood"] = "刚才那些信徒也会掉落{item:11515}。完成《净化费伍德》后，可找翡翠圣地附近的{npc:9528}交六块。",
	-- ["{item:12383}, 110 yd north"] = "{item:12383}，往北110码",
	-- ["{item:12771}, a rare drop"] = "{item:12771}，稀有掉落",
	-- ["{item:12886}; inside"] = "{item:12886}：在屋内",
	-- ["{item:12888}; inside"] = "{item:12888}：在屋内",
	-- ["{item:14047}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "木喉要塞声望达到友善后，把{item:14047}留给{npc:11557}。",
	-- ["{item:15785}; below ground"] = "{item:15785}：在地下",
	-- ["{npc:10301}'s supplies"] = "{npc:10301}的补给",
	-- ["{npc:10431}: keep both for the Plaguelands"] = "{npc:10431}：两样都保留，用于瘟疫之地",
	-- ["{npc:10431}: keep both for the Plaguelands; inside"] = "{npc:10431}位于屋内：保留两个任务，留待瘟疫之地处理",
	-- ["{npc:10431}: keep it for the Plaguelands; inside"] = "{npc:10431}：留待瘟疫之地处理；在屋内",
	-- ["{npc:10739} stands by the farm at the {area:202}, on the road east to the {zone:1423}."] = "{npc:10739}站在{area:202}的农场旁，沿路向东前往{zone:1423}时会经过。",
	-- ["{npc:10838}: the watchtowers are in Andorhal, keep it"] = "{npc:10838}：哨塔在安多哈尔，先留着",
	-- ["{npc:10926}'s doll"] = "{npc:10926}的娃娃",
	-- ["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}：保留它，用于{area:2262}",
	-- ["{npc:10978}: {npc:7583} and {npc:10977} come later"] = "{npc:10978}：{npc:7583}和{npc:10977}之后再去",
	-- ["{npc:11020}, below ground"] = "{npc:11020}：在地下",
	-- ["{npc:11038}: Zaeldarr is a level 54 elite"] = "{npc:11038}：流亡者塞达尔是 54 级精英",
	-- ["{npc:11038}: {npc:12250} is a level 54 elite"] = "{npc:11038}：{npc:12250}是54级精英",
	-- ["{npc:11053}: the cauldron is at {area:200}, keep it"] = "{npc:11053}：瘟疫之锅在{area:200}，先留着",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "{npc:11063}的后续任务在{area:2264}，周围是57-60级的天灾军团：跳过。",
	-- ["{npc:11118}: the last guide binds here, so this usually ticks at once"] = "{npc:11118}：上一份指南在这里绑定炉石，所以这一步通常会立即完成",
	-- ["{npc:11556} guards the mouth of {area:1769}, north-west of {npc:9298}."] = "{npc:11556}守在{npc:9298}西北的{area:1769}入口处。",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}就站在{area:1769}隧道的{zone:1452}出口处，也就是你出来的地方。",
	-- ["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} from Friendly with the Timbermaw; the reputation guide gets you there."] = "{npc:11557}在洞口里面，就在{npc:11558}旁边。木喉要塞声望达到友善后，可以交给他三十块{quest:6031}。按声望指南提升声望。",
	-- ["{npc:11558} stands just inside the {area:1769} cave: she needs Neutral with the Timbermaw; the reputation guide gets you there."] = "{npc:11558}就在{area:1769}洞口里面，要求木喉要塞声望达到中立。按声望指南提升声望。",
	-- ["{npc:11558} takes the totem; the quest needs Neutral with the Timbermaw; the reputation guide gets you there."] = "图腾交给{npc:11558}。这个任务需要木喉要塞声望达到中立，按声望指南做即可达到。",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}：白蚁之后在{area:2627}收集",
	-- ["{npc:11629}: keep it for {area:2262}"] = "{npc:11629}：保留它，用于{area:2262}",
	-- ["{npc:11629}: keep it for {area:2262}; inside"] = "{npc:11629}位于屋内：保留任务，等前往{area:2262}时处理",
	-- ["{npc:11754} walks around {area:2255}: look inside the circle on the map"] = "{npc:11754}在{area:2255}巡逻，请在地图标示的圆圈内寻找",
	-- ["{npc:12250} is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "{npc:12250}是精英：建议组队。他在该地区西南的墓穴{area:2261}底层等候。",
	-- ["{npc:9116} stands inside, in the {area:2479}."] = "{npc:9116}站在里面，在{area:2479}中。",
	-- ["{npc:9116}'s next task, Silver Heart, sends you to the Irontree Stompers in the north and back here: skip it."] = "{npc:9116}的下一个任务《银爪铁心》要去北边找铁木践踏者，再回到这里。跳过这个任务。",
	-- ["{npc:9116}'s next task, {quest:4261}, ends with {npc:3848} at {area:2358}, south of the route once {zone:1448} is done: skip it."] = "{npc:9116}的下一个任务《{quest:4261}》要找{npc:3848}交，他在{area:2358}。做完{zone:1448}后，那里在后续路线以南，跳过这个任务。",
	-- ["{npc:9517}; below ground"] = "{npc:9517}：在地下",
	-- ["{npc:9518}, below ground"] = "{npc:9518}：在地下",
	-- ["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards (from both trips into {area:1770}) on the spot."] = "{npc:9528}在从翡翠圣地沿路走不远的废墟里。两次进入{area:1770}时收集的六块被污染的灵魂碎片，就在这里交给他。",
	-- ["{npc:9616} works in the {object:32356}: hand him {zone:1448}'s ooze jars now, on your way through."] = "{npc:9616}在{object:32356}工作：顺路现在就把{zone:1448}的软泥罐交给他。",
	-- ["{npc:9619} camps at the foot of the ramp into the crater."] = "{npc:9619}的营地在进入环形山的斜坡底部。",
	-- ["{npc:9684} is level 56, a level or two above you here, and raptors surround his lair."] = "{npc:9684}是 56 级，比你此时高一两级，巢穴周围都是迅猛龙。",
	-- ["{npc:9860}, below ground"] = "{npc:9860}：在地下",
	-- ["{npc:9861} and {npc:9860} guard {npc:9517} in {area:1770}'s deepest chamber, just past {npc:9518}.\nCareful: The three bosses fight as a group. Kill the nearby mobs first so you don't pull extra enemies."] = "{npc:9861}和{npc:9860}守着{npc:9517}，都在{area:1770}最深处的洞室，过了{npc:9518}就到。\n小心，三个首领会一起参战。先清掉附近的小怪，避免开打时引到额外的敌人。",
	-- ["{npc:9861}, below ground"] = "{npc:9861}：在地下",
	-- ["{object:175894}, inside"] = "{object:175894}：在屋内",
	-- ["{quest:5085}: {npc:9298}, on this guide's {zone:1452} loop: keep it"] = "{quest:5085}先留着。稍后按本指南去找{npc:9298}，绕行{zone:1452}时会经过那里。",
	-- ["{quest:5152}, in the {area:28}: keep it"] = "{quest:5152}，在{area:28}：保留它",
	-- ["{quest:5152}, in the {zone:1422}: keep it"] = "{quest:5152}，在{zone:1422}：保留它",
	-- ["{quest:5242} is a group quest at this level: {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57) fight together at the back of {area:1770}. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "按当前等级，{quest:5242}建议组队做。{npc:9861}（52级）、{npc:9860}（54级）和{npc:9517}（57级）在{area:1770}的深处，会一起参战。找人一起做，单人就跳过。",
	-- ["{quest:6031}, for Meilosh later"] = "{quest:6031}，之后交给梅罗什",
	-- ["{quest:8471}, a rare drop"] = "{quest:8471}，稀有掉落",
	-- ["{quest:980}' follow-up, Strange Sources, is at {area:2256}'s mouth among elite giants and Hederine: skip it."] = "{quest:980}的后续任务《奇怪的源头》要去{area:2256}入口，那里有精英巨人和赫达琳恶魔。跳过这个任务。",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}：沿途击杀以下目标",
	-- ["{zone:1455} flight master"] = "{zone:1455}的飞行管理员",
	-- ["{zone:1455} inn"] = "{zone:1455}旅店",
}
