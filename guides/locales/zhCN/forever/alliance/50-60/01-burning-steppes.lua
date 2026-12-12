-- Chinese (simplified) (zhCN): the guide forever/alliance/50-60/01-burning-steppes (forever/alliance/50-60/01-burning-steppes.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["{zone:1455}, the {zone:1419}, and the {zone:1428} in one Eastern Kingdoms sweep before the Plaguelands."] = "",

	-- Step 1: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "前往{zone:1455}",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {zone:1457} Darnassus
	-- was: ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "炉石已绑定在{zone:1455}(按{zone:1425}指南绑定)。在安戈洛环形山用炉石回旅店。"
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from {zone:1457}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "{zone:1455}旅店",

	-- Step 2: Tymor
	-- {npc:8507} Tymor · {object:32362} Mystic Ward
	["Hand Arcane Runes' follow-up to {npc:8507} in the {object:32362}."] = "",

	-- Step 3: Laris Geardawdle
	-- {zone:1448} Felwood · {npc:9616} Laris Geardawdle · {object:32356} Hall of Explorers
	["Hand the filled {zone:1448} ooze jars to {npc:9616} in the {object:32356}."] = "",
	-- {npc:9616} Laris Geardawdle
	["{npc:9616}' next task fills his jars in Un'Goro: skip it."] = "",

	-- Step 5: Royal Historian Archesonus
	-- {object:171709} High Seat · {quest:3701} The Smoldering Ruins of Thaurissan · {area:251} Flame Crest
	["Archesonus stands beside King Magni in the {object:171709}: take {quest:3701} for the southern ruins below {area:251} (now at level 54-55)."] = "",
	-- {zone:1428} Burning Steppes
	["The relics are in the {zone:1428}: keep it"] = "圣物在{zone:1428}：留着",

	-- Step 6: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "飞往{area:144}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455}飞行管理员",

	-- Step 9: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "飞往{area:1537}",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "{area:144}的飞行管理员",

	-- Step 11: Fly to Aerie Peak
	-- {area:348} Aerie Peak
	["Fly to {area:348}"] = "飞往{area:348}",

	-- Step 12: The Super Snapper FX
	-- {item:9328} Super Snapper FX · {zone:1425} Hinterlands · {area:307} Overlook Cliffs
	["Gammerita need not die: target her and use the {item:9328}. She is a level 48 elite, so keep your distance.\nGammerita walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "加莫里塔不用杀，选中她后使用{item:9328}。她是48级精英，注意保持距离。\n加莫里塔沿{zone:1425}的{area:307}下方海岸活动，从箭头位置往南到约75,66，往北到约82,52。箭头处没看到她，就沿海岸找。",
	-- {item:9328} Super Snapper FX
	["the {item:9328} on Gammerita: no kill"] = "对加莫里塔使用{item:9328}，不用击杀",

	-- Step 13: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "飞往{area:1438}",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "{area:348}的飞行管理员",

	-- Step 17: Ambassador Ardalan
	-- {area:1438} Nethergarde Keep
	["Ardalan is inside {area:1438}."] = "阿尔达兰在{area:1438}里面。",
	-- {quest:2990} Thadius Grimshade
	["{quest:2990}, at the top of the keep"] = "{quest:2990}，在城堡顶层",
	-- {npc:8022} Thadius Grimshade · {item:9471} Nekrum's Medallion · {area:978} Zul'Farrak
	["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "{npc:8022}的下一个任务{item:9471}是{area:978}任务：跳过。",
	-- {npc:3546} Bernie Heisten · {quest:87295} Deflective Surface
	["{npc:3546}: {quest:87295}, the scales come from the basilisks ahead"] = "{npc:3546}：{quest:87295}，鳞片来自前方的蜥蜴",

	-- Step 18: Lieutenant Connar: Into the Darkness
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {area:1440} Serpent's Coil
	["{npc:266524} stands inside {area:1438}: his follow-up sends you into {area:1440} just south of the keep."] = "",

	-- Step 19: Swamp of Sorrows
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:10996} Fallen Hero · {area:75} Stonard
	["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east."] = "向北骑出{zone:1419}，进入{zone:1435}：{npc:10996}站在从{zone:1419}过来的道路旁。远离东北方的部落城镇{area:75}。",

	-- Step 20: Fallen Hero of the Horde
	-- was: ["Listen to his tale, then ride back south to Kum'isha."] = "听完他的故事后，向南骑回库米沙处。"
	["Listen to his tale, then ride back south to the bloodmages."] = "",

	-- Step 21: Back to the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Back to the {zone:1419}"] = "返回{zone:1419}",

	-- Step 22: Bloodmage Lynnore: The Burning Beast
	-- {quest:81917} Chains That Bind
	["{quest:81917}: Shadowsworn cultists at the eastern camp"] = "",

	-- Step 24: Blasted Lands: kill these as you meet them
	-- {zone:1419} Blasted Lands
	["{zone:1419}: kill these as you meet them"] = "{zone:1419}：沿途击杀以下目标",
	-- {zone:1419} Blasted Lands · {npc:5982} Black Slayer · {npc:221740} Calefactus the Unleashed · {npc:247015} Vek'zol · {npc:8301} Clack the Reaver · {npc:8298} Akubar the Seer · {area:1440} Serpent's Coil · {item:8244} Flawless Draenethyst Sphere
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang · Scorpok Stingers = {npc:5988} Scorpok Stinger · Ashmane Boars = {npc:5992} Ashmane Boar · Redstone Basilisks = {npc:5990} Redstone Basilisk · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else.\nCareful: {npc:8301} (53, a rare scorpid) walks the north around 47,36, {npc:8298} (54, rare) the middle around 45,48, and Snickerfang Matriarchs (60) roam the ground east of here, between Kum'isha's hill and the {area:1440} (about 54-62, 31-47): give them room.\nAny mob here may drop a {item:8244}: keep it for Kum'isha."] = "向南返回{zone:1419}，打血法师要的野兽。饥饿的弯牙土狼在血法师营地南边干燥的山丘上游荡，厚甲毒刺蝎在北部中段爬行，秃鹫{npc:5982}在这片区域上空盘旋。灰鬃野猪和红石蜥蜴都在要塞西南的山坡上。\n小心，这里有两只精英游荡。{npc:221740}(50级)在地图中部44,34附近，{npc:247015}(55级)在39,32附近的山脊上。遇到就换个地方打。\n小心，{npc:8301}(53级稀有蝎子)在北部47,36附近游荡，{npc:8298}(54级稀有)在中部45,48附近。弯牙土狼族母(60级)在这里以东、库米沙的山丘和{area:1440}之间游荡(约54-62, 31-47)，离它们远一点。\n这里的怪都有可能掉落{item:8244}，留给库米沙。",
	-- {item:8244} Flawless Draenethyst Sphere
	["{item:8244}, a rare drop"] = "{item:8244}，低概率掉落",
	-- {item:280181} Redstone Basilisk Scale
	-- plural, as words: Redstone Basilisks = {npc:5990} Redstone Basilisk
	["{item:280181}, from the Redstone Basilisks south-west of the keep"] = "",

	-- Step 25: Shadowsworn Cultists: Chains That Bind
	-- {quest:81917} Chains That Bind
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["Shadowsworn Cultists: {quest:81917}"] = "",
	-- plural, as words: Shadowsworn Cultists = {npc:6004} Shadowsworn Cultist
	["The Shadowsworn Cultists, Thugs and Adepts (51-53) camp in the eastern hills south-east of the basilisks."] = "",

	-- Step 26: Serpent's Coil: Sergeant Danneth
	-- {area:1440} Serpent's Coil · {area:1438} Nethergarde Keep · {npc:266508} Sergeant Danneth · {npc:7666} Archmage Allistarj
	["Ride into the {area:1440} caverns just south-east of {area:1438} to find {npc:266508} and escort him safely back out.\nCareful: {npc:7666} (58, elite) guards the deeper western cavern away from Danneth's ledge — stay along the entry passage to Danneth."] = "",
	-- {npc:266508} Sergeant Danneth · {area:1440} Serpent's Coil
	["{npc:266508}, inside {area:1440}"] = "",
	-- {quest:96811} Escaping the Shadows · {area:1438} Nethergarde Keep
	["{quest:96811}: escort Danneth out back to {area:1438}"] = "",
	-- {npc:266508} Sergeant Danneth · {area:1440} Serpent's Coil
	["Escort {npc:266508} out of {area:1440}"] = "",

	-- Step 27: Kum'isha the Collector
	-- {item:10593} Imperfect Draenethyst Fragment · {area:2517} Rise of the Defiler · {npc:7664} Razelikh the Defiler · {npc:247015} Vek'zol
	["Optional: if an {item:10593} dropped from the beasts you hunted, Kum'isha waits at the {area:2517} south-west of the keep. Approach straight from the keep along the road and leave the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites, and {npc:247015} (55, elite) patrols near Kum'isha's hill (about 50,35): slip in from the keep road and leave without pulling the Dreadmaul or Shadowsworn camps around it."] = "",
	-- {npc:7363} Kum'isha the Collector
	["{npc:7363} walks around here: look inside the circle on the map"] = "{npc:7363}在附近巡逻，请在地图标示的圆圈内寻找",

	-- Step 28: The bloodmages
	["The bloodmages"] = "血法师",
	-- {zone:1419} Blasted Lands
	-- was: ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "向北骑到通往{zone:1419}的道路旁的血法师营地。"
	["Ride north-west to the bloodmages' camp beside the road into the {zone:1419}."] = "",
	["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "血法师的第二阶段用增益物品而不是经验来交换同样的材料：跳过。",

	-- Step 29: Bloodmage Lynnore: Chains That Bind hand-in
	-- {npc:7506} Bloodmage Lynnore · {quest:81917} Chains That Bind
	["{npc:7506}: {quest:81917} hand-in"] = "",

	-- Step 30: Nethergarde Keep
	-- {area:1438} Nethergarde Keep · {npc:3546} Bernie Heisten · {npc:266524} Lieutenant Connar · {area:2418} Morgan's Vigil
	["Back to {area:1438} to hand {npc:3546} his basilisk scales and finish {npc:266524}'s chain before flying north to {area:2418}."] = "",

	-- Step 31: Lieutenant Connar: A Heavy Responsibility
	-- {npc:266524} Lieutenant Connar · {area:1438} Nethergarde Keep · {npc:266593} Sergeant Danneth · {quest:96812} Thicker Than Water · {npc:34365} Orphan Matron Aria · {area:3197} Chillwind Camp
	["Report back to {npc:266524} inside {area:1438}, then speak with {npc:266593} nearby to take {quest:96812} for {npc:34365} on the way to {area:3197}."] = "",
	-- {quest:96812} Thicker Than Water · {npc:34365} Orphan Matron Aria
	["{quest:96812}: handed in to {npc:34365} on 04-western-plaguelands"] = "",

	-- Step 32: Fly to Morgan's Vigil
	-- {area:2418} Morgan's Vigil
	["Fly to {area:2418}"] = "飞往{area:2418}",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "{area:1438}的飞行管理员",

	-- Step 33: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "飞往{area:69}",

	-- Step 34: Morgan's Vigil flight master
	-- {area:2418} Morgan's Vigil
	["{area:2418} flight master"] = "{area:2418}的飞行管理员",
	-- {area:69} Lakeshire · {zone:1428} Burning Steppes · {area:2418} Morgan's Vigil
	["Ride east out of {area:69} and up the pass into the {zone:1428}: {area:2418} stands at the top."] = "从{area:69}向东骑出，沿山口上行进入{zone:1428}：{area:2418}就在山顶。",

	-- Step 35: Morgan's Vigil
	-- {area:2418} Morgan's Vigil · {area:249} Dreadmaul Rock · {quest:4283} FIFTY! YEP! · {npc:9177} Oralius
	-- plural, as words: Ember Worgs = {npc:9690} Ember Worg · Blackrock Medallions = {item:11467} Blackrock Medallion
	["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge. Take {area:249} and {quest:4283} from {npc:9177}: the Ember Worgs and Blackrock orcs you fight across the Steppes drop Blackrock Medallions as you go."] = "",
	-- {npc:9177} Oralius · {quest:4283} FIFTY! YEP!
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion · Ember Worgs = {npc:9690} Ember Worg
	["{npc:9177}: {quest:4283}, Blackrock Medallions from Ember Worgs and Blackrock orcs across the Steppes"] = "",

	-- Step 36: Dreadmaul Rock
	-- {area:2418} Morgan's Vigil · {area:249} Dreadmaul Rock · {npc:9602} Hahk'Zor · {npc:9604} Gorgon'och
	-- plural, as words: Firegut Ogres = {npc:7033} Firegut Ogre · Firegut Brutes = {npc:7035} Firegut Brute · Escaped Core Hounds = {npc:227746} Escaped Core Hound
	["Ride north from {area:2418} to {area:249}: the Firegut Ogres (50) and Ogre Mages (51) hold the near side and cave, with the Firegut Brutes (52-53) on the east side.\nCareful: Firegut Brutes (52-53) and the Firegut chiefs {npc:9602} and {npc:9604} (54) hold the east side of {area:249}, and Escaped Core Hounds (level 60) and Volchan (60, rare) roam the Steppes around the rock: pull the ogres on the rock itself."] = "",
	-- {npc:7034} Firegut Ogre Mage
	["{npc:7034}, below ground"] = "{npc:7034}：在地下",

	-- Step 37: Morgan's Vigil: Gor'tesh
	-- {npc:9177} Oralius · {area:2418} Morgan's Vigil · {quest:3824} Gor'tesh the Brute Lord
	["Return south to {npc:9177} at {area:2418} to unlock {quest:3824} before riding west."] = "",

	-- Step 38: Gor'tesh the Brute Lord
	-- {zone:1428} Burning Steppes · {npc:9176} Gor'tesh · {quest:4283} FIFTY! YEP!
	-- plural, as words: Blackrock Worgs = {npc:7055} Blackrock Worg · Blackrock Medallions = {item:11467} Blackrock Medallion
	["Ride west across the {zone:1428} to the ruins south of the Blackrock camp: {npc:9176} (54) stands among the Blackrock Worgs, Soldiers and Sorcerers (54-55) — all of them drop Blackrock Medallions for {quest:4283} as you clear around him. Pull nearby Slayers first and watch for Gruklash (59, rare) patrolling the hills nearby."] = "",

	-- Step 39: Burning Steppes: FIFTY! YEP!
	-- {area:2418} Morgan's Vigil · {area:251} Flame Crest
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion · Slavering Ember Worgs = {npc:9694} Slavering Ember Worg · Ember Worgs = {npc:9690} Ember Worg
	["Optional: Blackrock Medallions drop across the Steppes as you quest. If you want to finish all fifty now rather than keeping the quest for later, work the level 51-54 worgs along this loop — Slavering Ember Worgs (53-54) across the central plains (63.1,54.3 to 72.4,46.9) and Ember Worgs (51-52) east of {area:2418} (84.1,60.6 to 89.3,50.7), clear of the Blackrock camps to the north and Black Dragonflight drakes to the south-west and far east. You can move straight on to {area:251} at any time."] = "",
	-- {item:11467} Blackrock Medallion
	-- plural, as words: Ember Worgs = {npc:9690} Ember Worg · Slavering Ember Worgs = {npc:9694} Slavering Ember Worg
	["{item:11467}, from Ember Worgs and Slavering Ember Worgs across the southern and eastern Steppes"] = "",

	-- Step 40: Flame Crest
	-- {npc:9176} Gor'tesh · {area:251} Flame Crest
	["Ride north-east from {npc:9176} to the goblin camp on {area:251}."] = "",
	-- {npc:9536} Maxwort Uberglint · {quest:4296} Tablet of the Seven · {area:250} Ruins of Thaurissan
	["{npc:9536}: {quest:4296}, south-west in the {area:250}"] = "",

	-- Step 41: Tablet of the Seven
	-- {area:250} Ruins of Thaurissan · {quest:4296} Tablet of the Seven · {npc:8978} Thauris Balgarr
	["Ride south-west into the {area:250} to the giant dwarf statue and copy the {quest:4296} at its foot. Watch for {npc:8978} (57, rare) nearby."] = "",

	-- Step 42: Ruins of Thaurissan: kill these as you meet them
	-- {area:250} Ruins of Thaurissan
	["{area:250}: kill these as you meet them"] = "{area:250}：沿途击杀以下目标",
	-- {item:12284} Draco-Incarcinatrix 900 · {npc:7047} Black Broodling · {area:251} Flame Crest · {npc:8981} Malfunctioning Reaver · {npc:7040} Black Dragonspawn
	["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, Volchan (60, a rare fire elemental) roams the hills east of {area:251}, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "在{area:251}东侧的山坡上，把一只{npc:7047}打到濒死，对它使用{item:12284}，再拾取它留下的精华。\n小心，一只{npc:8981}(56级稀有)在小龙附近的山坡上走动，沃尔查(60级稀有火元素)在{area:251}以东的山丘上游荡，周围的{npc:7040}和龙族都是精英。挑边缘的小龙使用龙灵采集器，每次引怪前先观察四周。",

	-- Step 43: Ruins of Thaurissan: Thaurissan Relics
	-- {area:250} Ruins of Thaurissan
	-- plural, as words: Thaurissan Relics = {object:153556} Thaurissan Relic
	["{area:250}: Thaurissan Relics"] = "",
	-- {area:251} Flame Crest · {npc:8978} Thauris Balgarr
	-- plural, as words: Thaurissan Relics = {object:153556} Thaurissan Relic
	["Gather twelve Thaurissan Relics along the southern edge of the ruins below {area:251}, well clear of {npc:8978} (57, rare) to the west."] = "",

	-- Step 44: Flame Crest
	-- {quest:4808} Felnok Steelspring · {area:2255} Everlook · {zone:1452} Winterspring · {zone:2482} Mount Hyjal
	["Ends with {quest:4808} in {area:2255}, {zone:1452} (after {zone:2482}): keep it"] = "",

	-- Step 45: Cyrus Therepentous
	-- {npc:9459} Cyrus Therepentous · {item:10569} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt
	-- plural, as words: Frenzied Black Drakes = {npc:9461} Frenzied Black Drake
	-- was: ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "打开从{zone:1427}拿到的{item:10569}，取出里面的{item:10575}，再告诉{npc:9459}你带来了功绩的证明。这里不用打幼龙。\n小心，沃尔查(60级稀有火元素)在{npc:9459}的洞穴周围游荡。如果他在附近，等他走过去再行动。"
	["Approach {npc:9459}'s cave from the north-west slope and slip straight inside without pulling the Frenzied Black Drakes (54, elite) outside. Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "",
	["Below ground"] = "在地下",
	-- {item:10575} Black Dragonflight Molt
	["{item:10575}, from the hoard"] = "{item:10575}：从宝藏中获取",

	-- Step 47: A Taste of Flame
	-- {npc:9461} Frenzied Black Drake
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone."] = "这里都是精英怪，建议找人组队。{npc:9461}是54级精英，多数职业到56级能单挑，但也可能需要帮忙。只有一个人就跳过。",

	-- Step 49: Morgan's Vigil: Ogre Head On A Stick
	-- {area:2418} Morgan's Vigil
	["{area:2418}: Ogre Head On A Stick"] = "",
	-- {area:2418} Morgan's Vigil · {npc:9176} Gor'tesh · {area:249} Dreadmaul Rock
	["Ride south to {area:2418} to turn in {npc:9176}'s head and take the quick follow-up back atop {area:249}."] = "",

	-- Step 50: Dreadmaul Rock summit
	-- {area:249} Dreadmaul Rock
	["{area:249} summit"] = "",
	-- {object:160840} Soft Dirt Mound · {area:249} Dreadmaul Rock · {area:2418} Morgan's Vigil
	["The {object:160840} waits at the top of {area:249}, north of {area:2418}."] = "",

	-- Step 51: Morgan's Vigil
	-- {npc:9177} Oralius · {area:2418} Morgan's Vigil · {zone:1455} Ironforge
	["Ride back south to {npc:9177} at {area:2418}, then fly straight north to {zone:1455} for the Plaguelands."] = "",

	-- Step 52: Morgan's Vigil: FIFTY! YEP!
	-- {npc:9177} Oralius
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion
	["Hand your fifty Blackrock Medallions to {npc:9177} before flying north."] = "",

	-- Step 53: Fly to Ironforge
	-- {area:1537} Ironforge · {zone:1423} Eastern Plaguelands
	["Fly north to {area:1537} for the Western and {zone:1423}."] = "",

	-- Step 54: Royal Historian Archesonus
	-- {object:171709} High Seat
	["Archesonus stands beside King Magni in the {object:171709}: the relics you read in the Steppes are his."] = "阿克瑟努斯站在{object:171709}中麦格尼国王旁边：你在燃烧平原阅读的圣物都是他要的。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {zone:1419} mob dropped a {item:8244}: Kum'isha pays for it too."] = "在{zone:1419}打到的{item:8244}也可以交给库米沙换奖励。",
	-- ["Archesonus stands beside King Magni in the {object:171709}."] = "阿克瑟努斯站在{object:171709}中麦格尼国王旁边。",
	-- ["Back north into {area:1438}: Connar, then Danneth again once he is home. {npc:3546} takes his scales here too."] = "向北返回{area:1438}，先找康纳尔，等丹内斯中士回到要塞后再找他。鳞片也在这里交给{npc:3546}。",
	-- ["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "向北回到崖脚下{npc:8395}的营地，下坐骑。他会再次把你传送到克希雷姆那里。",
	-- ["Back south-west to {area:3137}."] = "向西南返回{area:3137}。",
	-- ["Back to Truesong at {area:3137} before you hearth."] = "用炉石前先回{area:3137}找真歌指挥官。",
	-- ["Back to Truesong at {area:3137}: {zone:1448}, the next guide, is a short ride west."] = "回{area:3137}找真歌。下一份指南的{zone:1448}往西一小段就到。",
	-- ["Back to {npc:3546} in {area:1438} before you hearth."] = "使用炉石前，先回到{area:1438}的{npc:3546}处。",
	-- ["Back to {zone:1438}"] = "返回{zone:1438}",
	-- ["Back up through {npc:8395}'s teleport."] = "通过{npc:8395}的传送再次上去。",
	-- ["Bloodmages' camp"] = "血法师营地",
	-- ["Class trainer"] = "职业训练师",
	-- ["Climb back to {npc:8405} at the {area:1224}, above the ruins."] = "爬回废墟上方{area:1224}的{npc:8405}处。",
	-- ["Climb to the top of {area:249} and plant the head in the soft dirt mound."] = "爬到{area:249}顶端，把头颅插在松软的土堆上。",
	-- ["Druid training"] = "德鲁伊训练",
	-- ["East along the road to {area:1235}"] = "沿道路向东前往{area:1235}",
	-- ["Ends with {quest:4808} in {area:2255}, {zone:1452}: keep it"] = "在{zone:1452}{area:2255}的{quest:4808}处结束：留着",
	-- ["Fly from {zone:1455} to {area:150} and take the boat to {area:442}."] = "从{zone:1455}飞往{area:150}，乘船前往{area:442}。",
	-- ["Fly from {zone:1455} to {area:69}."] = "从{zone:1455}飞往{area:69}。",
	-- ["Fly to {area:1438}."] = "飞往{area:1438}。",
	-- ["Fly to {area:150}"] = "飞往{area:150}",
	-- ["Fly to {area:150} and take the boat to {area:442}, then the boat on to {area:702}."] = "飞往{area:150}，乘船前往{area:442}，再乘船前往{area:702}。",
	-- ["Fly to {area:271}"] = "飞往{area:271}",
	-- ["Fly to {area:415}"] = "飞往{area:415}",
	-- ["Fly to {area:702}"] = "飞往{area:702}",
	-- ["Follow the road west, then climb north to the goblin camp on {area:251}."] = "沿道路向西，然后向北爬到{area:251}上的地精营地。",
	-- ["For {npc:10838} at {area:3197}, the next stop"] = "下一站交给{area:3197}的{npc:10838}",
	-- ["For {npc:34365} in Alterac, on the Western & {zone:1423} guide's ride to {area:3197}: keep it"] = "留给奥特兰克的{npc:34365}。按西瘟疫之地和{zone:1423}指南前往{area:3197}时顺路交",
	-- ["For {npc:5594} in {area:976}, on the {zone:1422} guide: keep it"] = "交给{area:976}的{npc:5594}（{zone:1422}指南）：先留着",
	-- ["For {zone:1453}: keep it"] = "交给{zone:1453}：先留着",
	-- ["From the {area:442} dock, fly to {area:415}."] = "从{area:442}码头飞往{area:415}。",
	-- ["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {area:1235} lies just over the border, in {zone:1447}'s south-west corner."] = "从{area:415}沿道路向东，经过{area:2358}进入{zone:1447}：{area:1235}就在边界另一侧，位于{zone:1447}西南角。",
	-- ["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "先下坐骑再与{npc:8395}交谈：他会将你传送到营地上方悬崖上的{npc:8379}之塔。",
	-- ["Hearth back to {zone:1455}'s inn."] = "用炉石返回{zone:1455}的旅店。",
	-- ["Help her escape the camp"] = "帮助她逃出营地",
	-- ["If you skipped {quest:4022}, grind here to level 52.08 to stay on the route's plan. Or, with a group, run the {area:1417} dungeon instead."] = "如果跳过了{quest:4022}，就在这里刷到52.08级，以跟上路线进度。也可以组队去{area:1417}地下城。",
	-- ["Into {zone:1447}"] = "进入{zone:1447}",
	-- ["Just north-east of the shrine: {npc:239822} and {npc:240482} keep the Alliance camp at {area:3137}."] = "神殿东北方不远处：{npc:239822}和{npc:240482}驻守在{area:3137}的联盟营地。",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32): take the fragments from the mobs on the way from the keep, not beside him."] = "收藏家库米沙在城堡西南侧山丘的{area:2517}等候。沿途{zone:1419}的怪物会掉落不完美的德莱尼水晶碎片，将收集到的交给她。\n注意：费尔库拉、{npc:7664}和伊利法尔都是 60 级精英。污染者拉瑟莱克会施放{spell:2691}、{spell:8255}和屠杀；生命值降低后还会陆续使用{object:141891}、{spell:10854}，并在 15% 时激怒。\n注意：55级精英{npc:247015}站在库米沙的山丘旁（约50,35）以及西边（约39,32）：在从城堡过来的路上从怪物身上拿碎片，别在他旁边打。",
	-- ["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have. Come at her hill straight from the keep, along the road, and leave by the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32), and the Dreadmaul and Shadowsworn camps around it are 53-55: take the fragments from the mobs on the way from the keep, not beside him."] = "收藏家库米沙在城堡西南侧山丘的{area:2517}等候。沿途{zone:1419}的怪物会掉落不完美的德莱尼水晶碎片，将收集到的交给她。从城堡沿道路直接前往她的山丘，再原路返回。\n注意：费尔库拉、{npc:7664}和伊利法尔都是60级精英。污染者拉瑟莱克会施放{spell:2691}、{spell:8255}和屠杀；生命值降低后还会陆续使用{object:141891}、{spell:10854}，并在15%时激怒。\n注意：55级精英{npc:247015}站在库米沙的山丘旁（约50,35）以及西边（约39,32），周围的恐槌和暗誓营地怪物为53-55级：在从城堡过来的路上从怪物身上拿碎片，别在他旁边打。",
	-- ["Level 51.3 on the way north"] = "北上途中升到51.3级",
	-- ["Level 52"] = "等级 52",
	-- ["Level 52 at {area:249}"] = "在{area:249}升到52级",
	-- ["Level 52.08"] = "等级 52.08",
	-- ["Listen to his tale, then ride back south to Kum'isha."] = "听完他的故事后，向南骑回库米沙处。",
	-- ["Mosshoof Coursers"] = "苔蹄快步者",
	-- ["Mosshoof Runners"] = "苔蹄奔跑者",
	-- ["On the road back south, {npc:235903} takes the satyrs."] = "南返途中，把萨特交给{npc:235903}。",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight."] = "打开来自{zone:1427}的{item:10569}，取出其中的{item:10575}，然后告诉{npc:9459}你带来了功绩的证明：无需与幼龙战斗。",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "打开从{zone:1427}拿到的{item:10569}，取出里面的{item:10575}，再告诉{npc:9459}你带来了功绩的证明。这里不用打幼龙。\n小心，沃尔查(60级稀有火元素)在{npc:9459}的洞穴周围游荡。如果他在附近，等他走过去再行动。",
	-- ["Optional: {npc:8395} wants two Undamaged Hippogryph Feathers from the hippogryphs around his camp. The data lists no experience for it."] = "可选：{npc:8395}要两根完好无损的角鹰兽羽毛，从他营地周围的角鹰兽身上获取。数据显示这个任务没有经验。",
	-- ["Optional: {npc:8888}'s ghost stands on his tomb on the great chain inside {area:254}, and only the dead can see him. If you die near the mountain anyway, run your spirit to him before resurrecting."] = "可选：{npc:8888}的鬼魂站在{area:254}内巨型锁链上他的墓上，只有死者能看见他。如果你反正在山附近死了，复活前让灵魂跑去找他。",
	-- ["Portal to {zone:1438}"] = "通往{zone:1438}的传送门",
	-- ["Priests and Mages trained here at the end of the Un'Goro guide"] = "牧师和法师已在安戈洛指南的结尾于此处训练过",
	-- ["Read the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript."] = "在{area:251}西南方废墟中的{object:147516}营地阅读石板，抄写文本。",
	-- ["Ride back east along the road to the Vigil."] = "沿道路向东骑回守望堡。",
	-- ["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else."] = "向南骑回{zone:1419}，为血法师收集野兽材料：饥饿的弯牙土狼在血法师营地南边的干燥山丘上游荡，厚甲毒刺蝎在北部中央一带爬行，{npc:5982}秃鹫在整片区域上空盘旋。灰鬃野猪和红石蜥蜴分布在城堡西南的山坡上。\n注意：这里有两个精英游荡：{npc:221740}（50级）在地区中部约44,34一带，{npc:247015}（55级）在约39,32的山脊上。看到它们就换个地方打。",
	-- ["Ride back south to the camp."] = "向南骑回营地。",
	-- ["Ride back to {area:1438} and fly to {area:348}. The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "骑回{area:1438}，飞往{area:348}。枭兽羽毛散落在{area:348}南边和东边的{zone:1425}地上，枭兽在那里游荡；这里的怪物现在比你低很多。",
	-- ["Ride back west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "向西骑行返回{npc:8395}的营地，先下坐骑：他会再次把人传送到克希雷姆那里。",
	-- ["Ride east along the road out of {zone:1440} into {zone:1447} to the Sentinels' camp at {area:3137}."] = "沿道路向东离开{zone:1440}进入{zone:1447}，前往{area:3137}的哨兵营地。",
	-- ["Ride east from Kum'isha's hill to the mouth of the {area:1440} caverns, due south of {area:1438}: Danneth hides just inside.\nCareful: Snickerfang Matriarchs (60) roam the ground between Kum'isha's hill and the caverns: watch for them on the ride and go round them, there and back.\nCareful: Shadowsworn Cultists, Thugs and Adepts (51-52) guard the caves, and the deeper chambers hold {npc:7728} (55, elite) and {npc:7666} (58, elite): stay near the mouth, pull one at a time, and lead Danneth straight out.\nWalk him out of the caves and north to {area:1438}: Connar takes him there."] = "从库米沙的山丘往东到{area:1440}洞口，就在{area:1438}正南方。丹内斯中士躲在洞口里面不远处。\n小心，弯牙土狼族母(60级)在库米沙的山丘和洞穴之间游荡，来回路上都要留意并绕开。\n小心，魔誓祭司、魔誓暴徒和魔誓专家(51-52级)守着洞穴。深处还有{npc:7728}(55级精英)和{npc:7666}(58级精英)。留在洞口附近，一次只引一只怪，直接把丹内斯中士带出去。\n步行护送他出洞，再向北到{area:1438}，在那里把他交给康纳尔。",
	-- ["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them. Her quest goes to {npc:266524} in {area:1438}, where this guide flies later."] = "从{area:271}向北骑进奥特兰克，再向西到{area:279}的城墙：{npc:34365}站在墙外。她的任务交给{area:1438}的{npc:266524}，本指南之后会飞到那里。",
	-- ["Ride north from {area:271} up the road through Alterac to {area:3197}."] = "从{area:271}沿路骑马向北，穿过奥特兰克前往{area:3197}。",
	-- ["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east. Listen to his tale, then ride back south to Kum'isha."] = "向北骑出{zone:1419}，进入{zone:1435}：{npc:10996}站在从{zone:1419}过来的道路旁。远离东北方的部落城镇{area:75}。听完他的故事后，向南骑回库米沙处。",
	-- ["Ride north out of {area:69} through the pass into the {zone:1428}; {area:2418} sits at the top, in the south-east of the Steppes."] = "从{area:69}向北穿过山口进入{zone:1428}；{area:2418}在山口顶端，位于燃烧平原东南部。",
	-- ["Ride north to the bloodmages' camp beside the road into the {zone:1419}."] = "向北骑到通往{zone:1419}的道路旁的血法师营地。",
	-- ["Ride north-east from the shrine: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "从神殿向东北骑行：{npc:8405}在道路上方山丘中的{area:1224}扎营。",
	-- ["Ride west out of the keep to the bloodmages' camp beside the road into the {zone:1419}."] = "从要塞向西出来，到通往{zone:1419}的道路旁找血法师营地。",
	-- ["Skeletal Flayers and Slavering Ghouls (50) roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "骷髅剥皮者和被奴役的食尸鬼(50级)在营地北面的田野活动，这里的天灾亡灵都会掉落天灾石。\n小心，这些亡灵的警戒距离很远，引到一只时，附近的亡灵也会参战。\n小心，{npc:10411}(3个刷新点，15分钟刷新)在非战斗时会隐形，开战后召来石翼石像鬼。",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "骷髅剥皮者和被奴役的食尸鬼在营地北侧田野活动，这里的天灾亡灵都会掉落天灾石。\n注意：这些亡灵的警戒距离很远，拉到一只时，周围亡灵也会参战。\n注意：{npc:10411}有三个刷新点，每 15 分钟刷新一次，非战斗时会隐形，开战后召唤石翼石像鬼。",
	-- ["Spitelash naga guard the {area:1221}."] = "恶鞭纳迦守卫着{area:1221}。",
	-- ["Swim to the small island off the southern tip of {area:16}: {npc:8392} waits by the monument."] = "游到{area:16}南端外的小岛：{npc:8392}在纪念碑旁等候。",
	-- ["Swim to the small island off the southern tip of {zone:1447}. If {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "游到{zone:1447}南端外的小岛。如果{npc:8392}不在那里，就发射你的{item:10444}向他发出信号，然后等他降落。",
	-- ["Swim to the small island off the southern tip of {zone:1447}: {npc:8392} waits by the monument."] = "游到{zone:1447}南端外的小岛：{npc:8392}在雕像旁等候。",
	-- ["Thaurissan Relics"] = "索瑞森遗物",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull."] = "火腹食人魔占据守望堡北边的巨石，火腹蛮兵在巨石东侧。\n小心：逃脱的熔火恶犬（60级）在燃烧平原游荡，有几只在{area:249}西边和南边的山坡上：就在巨石上拉食人魔，每次拉怪前先观察四周。",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52: take the ogres on the near side first and pull the Brutes one at a time.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull.\nCareful: the Firegut chiefs {npc:9602} and {npc:9604} (54) stand on the rock's east side among the Brutes: leave them be."] = "火腹食人魔占据摩根的岗哨北边的巨岩，火腹蛮兵在巨岩东侧。\n小心，火腹食人魔50级，火腹食人魔法师51级，巨岩东侧的火腹蛮兵52级。先打近侧的食人魔，再一次引一只蛮兵。\n小心，逃脱的熔火恶犬（60级）在燃烧平原游荡，有几只在{area:249}西边和南边的山坡上。引巨岩上的食人魔，每次引怪前先观察四周。\n小心，火腹首领{npc:9602}和{npc:9604}(54级)就在巨岩东侧的蛮兵中间，别招惹他们。",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it."] = "上层精灵的鬼魂在神殿周围的废墟中游荡；哈达尔萨特占据神殿北边不远的营地。",
	-- ["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it. {npc:222478} is held in the satyrs' camp: free her and walk her out."] = "上层精灵的鬼魂在神殿周围的废墟中游荡；哈达尔萨特占据神殿北边不远的营地。{npc:222478}被关押在萨特营地中：解救她并护送她出去。",
	-- ["The Mosshoof Runners (45-47) graze the hills north of {area:3137}, on the way to the satyrs."] = "苔蹄奔跑者（45-47级）在{area:3137}北边的山丘上活动，正好在前往萨特的路上。",
	-- ["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "恶鞭海妖在{npc:8395}南面、{area:1223}周围的废墟和海滩上游荡。只有海妖掉落珊瑚，恶鞭尖啸者不掉。",
	-- ["The Spitelash Warriors (46-47) and Screamers (47-48) hold the western shore north-east of the satyrs."] = "恶鞭战士（46-47级）和恶鞭尖啸者（47-48级）占据萨特营地东北方的西海岸。",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. Tymor's runes stand among the ruins: use his {item:10445} on each."] = "{area:1221}的恶鞭纳迦身上有{item:13815}。泰摩尔的符文就在废墟里，用他的{item:10445}逐个描下来。",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s four runes stand among the ruins: use his {item:10445} on each."] = "{area:1221}的恶鞭纳迦携带{item:13815}。{npc:8507}的四个符文立在废墟中：对每个使用他的{item:10445}。",
	-- ["The Spitelash naga of the {area:1221} carry {item:13815}. {npc:8507}'s runes stand among the ruins: use his {item:10445} on each. The naga here are the ones the top-up below asks for, so these kills count towards it."] = "{area:1221}的恶鞭纳迦携带{item:13815}。{npc:8507}的符文立在废墟中：对每个使用他的{item:10445}。这里的纳迦正是下面补经验步骤要刷的目标，击杀数会计入。",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics, top-up or not. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "无论是否在补经验，这片废墟的恶鞭纳迦都会掉落埃达拉斯圣物。{npc:239939}（52级）站在埃达拉斯废墟中，恶鞭侍从的西南方：单独把他拉出来。",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "这片废墟的恶鞭纳迦会掉落真歌要的埃达拉斯圣物。{npc:239939}(52级)在埃达拉斯废墟里，位于恶鞭侍从的西南边。单独把他引出来。",
	-- ["The Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam; the mobs here are well below you now."] = "枭兽羽毛散落于{zone:1425}各处地面，主要在{area:348}以南和以东的枭兽活动区域。这里怪物的等级现在远低于你。",
	-- ["The apprentice at the top of the tower sends you back down."] = "塔顶的学徒会把你送回下面。",
	-- ["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "血精灵在前往{npc:8420}途中的{area:1220}",
	-- ["The boat lands in {area:442}: fly straight on to {area:415}. Erelas, Jenal and Gracina take their deliveries on the {zone:1448} guide's {zone:1457} stop, which goes there anyway."] = "船到{area:442}后直接飞往{area:415}。按{zone:1448}指南走时本来就会到{zone:1457}，届时再分别交给艾瑞拉斯、耶纳尔和格拉希娜。",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south."] = "最近的苔蹄快步者在{area:1224}东北方的山丘上吃草，朝{area:1219}方向；更大的一群在南边的开阔地游荡。",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53, a level or two over you here: pull them one at a time from the herd's edge."] = "最近的苔蹄快步者在{area:1224}东北方的山丘上吃草，朝{area:1219}方向；更大的一群在南边的开阔地游荡。\n注意：苔蹄快步者是52-53级，比你高一两级：从兽群边缘一只一只地拉。",
	-- ["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53: pull them one at a time from the herd's edge."] = "最近的苔蹄快步者在{area:1224}东北边、朝{area:1219}方向的山丘上吃草。更大的一群在南边的开阔地游荡。\n小心，苔蹄快步者是52-53级，从兽群边缘一次引一只。",
	-- ["The portal in {area:702} leads up to {zone:1457}: {npc:9047} waits in the {area:1658}, in the north of the city."] = "{area:702}的传送门通往{zone:1457}：{npc:9047}在城市北部的{area:1658}等候。",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered."] = "遗物是散布在{area:251}周围{area:250}中的雕刻石块：点击它们直到收集完信息。",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered.\nRead the tablet in the {object:147516} camp among the ruins, south-west of {area:251}, to copy the transcript.\nUse the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "遗物是散落于{area:251}周围{area:250}的雕刻石块，反复点击直到取回信息。\n阅读{area:251}西南侧废墟中、{object:147516}营地里的石板，抄录内容。\n在{area:251}东侧山坡，将{npc:7047}打到濒死时对它使用{item:12284}，再拾取留下的精华。\n注意：一只{npc:8981}（56级，稀有）在小龙附近的山坡上走动，周围的{npc:7040}和龙人都是精英：在边缘对一只小龙使用龙灵采集器，每次拉怪前先观察四周。",
	-- ["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered. Take the ones on the ruins' southern edge, nearest {area:251}.\nCareful: the ruins' War Reavers and Thaurissan Firewalkers are 53-55, and {npc:8978} (57) holds the {object:147516} camp south-west of {area:251}: take the relics at the edge of the ruins, pull one at a time, and keep away from the camp."] = "遗物是散落于{area:251}周围{area:250}的雕刻石块，反复点击直到取回信息。去拿废墟南缘、最靠近{area:251}的那些。\n注意：废墟中的战争掠夺者和索瑞森驭火者是53-55级，{npc:8978}（57级）守着{area:251}西南的{object:147516}营地：在废墟边缘拿遗物，一只一只地拉，远离营地。",
	-- ["The shrine lies in the south-west corner of {area:16}, south of {area:3137}."] = "神殿位于{area:16}西南角，{area:3137}南边。",
	-- ["The shrine lies in the south-west corner of {zone:1447}, south of {area:3137}."] = "神殿位于{zone:1447}西南角，{area:3137}南边。",
	-- ["The western shore"] = "西海岸",
	-- ["The wildkin are in {zone:1452}: keep it"] = "枭兽在{zone:1452}：留着",
	-- ["The {area:1221}"] = "{area:1221}",
	-- ["The {area:1223}"] = "{area:1223}",
	-- ["The {quest:4296}"] = "{quest:4296}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} (level 48 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "这些是精英敌人，建议寻找其他玩家组队完成。{npc:7977}（48 级精英）需要 2 人小队。独自一人时可跳过，路线会安排刷怪补回经验。",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} (level 48 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "这些是精英敌人，建议寻找其他玩家组队完成。{npc:7977}（48 级精英）需要 2 人小队。独自一人时可跳过，路线会安排刷怪补回经验。\n{npc:7977}在{area:307}下方的{zone:1425}海岸巡游，从箭头处向南约到75,66，向北约到82,52：如果她不在箭头处，就沿海岸寻找。",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "这些是精英敌人，建议寻找其他玩家组队完成。{npc:9461}是 54 级精英，多数职业到 56 级可以尝试单独击败，但可能仍需帮助。独自一人时可跳过，路线会安排刷怪补回经验。",
	-- ["Top up first to level 52 on the Firegut Ogres (50-51) on the near side of {area:249}, north of the Vigil: the Brutes on its east side are 52-53. Or, with a group, run the {area:1417} dungeon instead."] = "先在守望堡北边、{area:249}近侧刷火腹食人魔（50-51级）补到52级：东侧的蛮兵是52-53级。也可以组队去{area:1417}地下城。",
	-- ["Top up here to level 52 on the ogres of {area:249}, on the way to {area:251}: the hand-ins there take you to level 53. Or, with a group, run the {area:1417} dungeon instead."] = "前往{area:251}途中，在这里刷{area:249}的食人魔补到52级：交完那里的任务会升到53级。也可以组队去{area:1417}地下城。",
	-- ["Top up to level 51.3 on the Spitelash Myrmidons (50-51) of the ruins between {npc:8395}'s camp and the north: the blood elves at {npc:8420}'s camp are 51-53. Or, with a group, run the {area:1417} dungeon instead."] = "在{npc:8395}营地与北部之间的废墟刷恶鞭侍从（50-51级），补到51.3级：{npc:8420}营地的血精灵是51-53级。也可以组队去{area:1417}地下城。",
	-- ["Tymor in {zone:1455}, on the {zone:1422} guide's {zone:1455} stop: keep it"] = "先留着，交给{zone:1455}的泰摩尔。按{zone:1422}指南到{zone:1455}时再交",
	-- ["Upstairs"] = "在楼上",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves."] = "在{area:251}东边山坡上的{npc:7047}快死时对它使用{item:12284}，然后拾取它留下的精华。",
	-- ["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "在{area:251}东侧山坡，将{npc:7047}打到濒死时对它使用{item:12284}，再拾取留下的精华。\n注意：一只{npc:8981}（56级，稀有）在小龙附近的山坡上走动，周围的{npc:7040}和龙人都是精英：在边缘对一只小龙使用龙灵采集器，每次拉怪前先观察四周。",
	-- ["Wildkin feathers"] = "枭兽羽毛",
	-- ["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "克希雷姆的最后一个任务 “毁灭摩弗拉斯” 要去{area:1417}：跳过。",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "炉石已绑定在{zone:1455}(按{zone:1425}指南绑定)。在安戈洛环形山用炉石回旅店。",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn."] = "你的炉石绑定在{zone:1455}（{zone:1425}指南会把它绑在那里）：用炉石回到旅店。",
	-- ["grind on {npc:6196}"] = "反复击杀{npc:6196}补足经验",
	-- ["grind on {npc:6375}"] = "反复击杀{npc:6375}补足经验",
	-- ["grind on {npc:7033}"] = "反复击杀{npc:7033}补足经验",
	-- ["grind on {npc:7033}: {npc:9177} gives {quest:4283} from level 51"] = "刷{npc:7033}升级：{npc:9177}从51级起提供{quest:4283}",
	-- ["grind on {npc:7034}"] = "反复击杀{npc:7034}补足经验",
	-- ["grind on {npc:9690}"] = "反复击杀{npc:9690}补足经验",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1422} guide"] = "先留着，按{zone:1422}指南走到{area:199}的大锅时再做",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1452} guide's Chillwind stop, at about 55"] = "留着：{area:199}的大锅留到{zone:1452}指南约55级时的冰风岗停留点",
	-- ["{area:197}: kill these as you meet them"] = "{area:197}：沿途击杀以下目标",
	-- ["{area:199} cauldron"] = "{area:199}的大锅",
	-- ["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge."] = "{area:2418}位于燃烧平原东南部，从赤脊山上来的山口顶端。",
	-- ["{area:3197} first, then the {zone:1428} and the {zone:1419}, then {zone:1447}."] = "先去{area:3197}，再去{zone:1428}和{zone:1419}，然后是{zone:1447}。",
	-- ["{area:3197} flight master"] = "{area:3197}的飞行管理员",
	-- ["{area:442} flight master"] = "{area:442}的飞行管理员",
	-- ["{item:11467}; inside"] = "{item:11467}：在屋内",
	-- ["{item:20028}, from the blood elf surveyors and reclaimers"] = "{item:20028}，击杀血精灵勘测员和血精灵搜寻者获得",
	-- ["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}：{npc:7864}，约10%",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "{npc:10778}的鬼魂在{area:200}西边、{area:199}的农舍旁游荡；她的包裹在屋里。",
	-- ["{npc:10838} stands in the middle of the camp."] = "{npc:10838}站在营地中央。",
	-- ["{npc:10877} rides around the city's ring on his ram: catch him as he passes."] = "{npc:10877}骑着山羊绕城内环道走，趁他经过时找他。",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075}守卫着安多哈尔西边{area:199}的大锅。",
	-- ["{npc:11406}: for {npc:8405} in {zone:1447}, at the end of this guide: keep it"] = "在{npc:11406}处接了先留着，本指南最后到{zone:1447}时交给{npc:8405}",
	-- ["{npc:222478}, in the camp"] = "{npc:222478}，在营地中",
	-- ["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s camp."] = "{npc:235903}在北上通往{npc:8420}的路旁扎营：他要的萨特在{npc:8420}的营地里。",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the top-up ahead"] = "{npc:239822}：{quest:88809}，遗物由接下来补经验时击杀的纳迦掉落",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the {area:1221} ahead"] = "在{npc:239822}处接{quest:88809}，前面{area:1221}的纳迦会掉落圣物",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, keep it"] = "{npc:239822}：{quest:92345}，给{zone:1457}的{npc:4217}的任务，留着",
	-- ["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, on the {zone:1448} guide: keep it"] = "在{npc:239822}处接{quest:92345}，先留着，按{zone:1448}指南到{zone:1457}时交给{npc:4217}",
	-- ["{npc:266524}: {npc:266508} is in the {area:1440} caverns, on this loop"] = "在{npc:266524}处接任务，本段路线会到{area:1440}的洞穴找{npc:266508}",
	-- ["{npc:4217} is upstairs in the druids' building of the {area:1658}: go in by its south door."] = "{npc:4217}在{area:1658}德鲁伊建筑的楼上：从南门进入。",
	-- ["{npc:4217}, upstairs"] = "{npc:4217}：在楼上",
	-- ["{npc:5111}: the last guide binds here, so this usually ticks at once"] = "{npc:5111}：上一份指南在这里绑定炉石，所以这一步通常会立即完成",
	-- ["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, at the end of this guide: keep it"] = "在法师训练师{npc:7312}处接了先留着，本指南最后到{zone:1447}时交给{npc:8395}",
	-- ["{npc:7363} waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have."] = "{npc:7363}在城堡西南方的山丘{area:2517}等候。沿途的{zone:1419}怪物掉落不完美的德莱尼水晶碎片；把你有的都交给她。",
	-- ["{npc:7740} stands beside Tyrande in the Temple of the Moon, in the south of the city."] = "{npc:7740}站在城市南部月神殿里的泰兰德身旁。",
	-- ["{npc:7740}: {quest:162}, from {area:976}"] = "{npc:7740}：{quest:162}，来自{area:976}",
	-- ["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907}在楼上，就在{npc:7916}上方：从室内上楼，箭头无法区分楼层。",
	-- ["{npc:8395} wants two Undamaged Hippogryph Feathers from the Thunderhead hippogryphs around his camp, the ones you top up on here: about one in three carries one."] = "{npc:8395}要两根完好无损的角鹰兽羽毛，从他营地周围的雷首角鹰兽身上获取，也就是你在这里补经验的那些：大约三只中有一只携带。",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him."] = "{npc:8420}在北部的{area:1219}扎营；他的设备散落在他东南边不远的{area:1220}各处。",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "{npc:8420}在北部的{area:1219}扎营；他的装备散落在他东南方不远处的{area:1220}各处。\n注意：血精灵勘测员是51-52级，回收者是52-53级，其中还有{npc:6647}（53级）：从营地边缘拿装备，一只一只地拉血精灵。\n{npc:235903}要的萨特、盗贼和召狱者（51-53级）是{npc:8420}营地周围的莱加希；更东边的莱加希窃魂者、地狱召唤者和黑衣卫士（53级）不算在内：待在它们西边。",
	-- ["{npc:9047}, in the {area:1658}"] = "{npc:9047}：在{area:1658}",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty."] = "{npc:9176}和黑石兽人占据{area:251}西边、{area:254}脚下的营地和要塞。一次拉一个；每个兽人和座狼都可能掉落奖章，杀到凑够五十个为止。",
	-- ["{npc:9176} and the Blackrock orcs hold the camps and the stronghold at the foot of {area:254}, west of {area:251}. Pull them one at a time; every orc and worg may drop a medallion, so kill them until you have fifty.\nCareful: {npc:9176} has a guard linked to him that joins the fight, and a second soldier patrols close by; clear the patrol before pulling.\nCareful: Firesworn, level 60 fire elementals, wander the Steppes, some between the Blackrock camps: look before each pull and let them pass."] = "{npc:9176}和黑石兽人占据{area:251}以西、{area:254}山脚的营地与要塞。逐个拉怪，所有兽人和座狼均有几率掉落勋章，持续击杀直到收集五十枚。\n注意：{npc:9176}有一名联动守卫，会一同参战；附近还有第二名士兵巡逻，拉怪前先清理巡逻者。\n注意：Firesworn是60级的火元素，在燃烧平原上游荡，其中一些在黑石营地之间：每次拉怪前先看看，让它们走过去。",
	-- ["{npc:9177}' next tasks ({npc:9176}, and fifty Blackrock Medallions) send you among the Blackrock orcs of 55-58 at the foot of {area:254}: skip them."] = "{npc:9177}的后续任务（{npc:9176}和五十枚黑石奖章）会把你送到{area:254}山脚下55-58级的黑石兽人之中：跳过。",
	-- ["{npc:9177}: the Blackrock orcs drop the medallions, keep it open all through the Steppes"] = "{npc:9177}：黑石兽人掉落奖章，在整个燃烧平原期间保持此任务",
	-- ["{object:175894}, inside"] = "{object:175894}：在屋内",
	-- ["{quest:3701} is a group quest at this level: its relics stand among War Reavers and Firewalkers of 53-55, with {npc:8978} (57) close by, two to five over you, and the route has no later {zone:1428} visit. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:3701}在这个等级是小队任务：圣物位于53-55级的战争掠夺者和驭火者之间，附近还有{npc:8978}（57级），比你高二到五级，且路线之后不会再来{zone:1428}。建议寻找其他玩家组队完成。独自一人时可跳过。",
	-- ["{zone:1447}: kill these as you meet them"] = "{zone:1447}：沿途击杀以下目标",
	-- ["{zone:1455} has no druid trainer"] = "{zone:1455}没有德鲁伊训练师",
	-- ["{zone:1455} has no druid trainer: take the portal up to {zone:1457} and train in the {area:1658}, then come back down to {area:702}."] = "{zone:1455}没有德鲁伊训练师：乘传送门上到{zone:1457}，在{area:1658}训练，然后回到{area:702}。",
}
