-- Chinese (simplified) (zhCN): the guide forever/horde/07-ashenvale (forever/horde/07-ashenvale.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Zoram'gar Outpost
	-- {area:2897} Zoram'gar Outpost
	["Fly to {area:2897}"] = "飞往{area:2897}",
	-- {area:392} Ratchet · {area:378} Camp Taurajo · {area:2897} Zoram'gar Outpost
	["From {area:392}'s flight master (or from the Crossroads / {area:378}), fly to {area:2897}."] = "",

	-- Step 2: Zoram'gar Outpost
	-- {npc:12736} Je'neu Sancrea · {npc:12757} Karang Amakkar · {npc:12721} Mitsuwa
	["{npc:12736}, {npc:12757} and {npc:12721} stand in the outpost."] = "{npc:12736}、{npc:12757}和{npc:12721}站在前哨站内。",
	-- {npc:12721} Mitsuwa
	["{npc:12721}: the troll charms are in Thistlefur Hold, east of the outpost"] = "{npc:12721}：巨魔符咒在前哨站东边的蓟皮熊怪的巢穴",

	-- Step 3: Je'neu Sancrea
	-- {area:2797} Blackfathom Deeps · {npc:12736} Je'neu Sancrea
	["For your {area:2797} run, in the same tunnels as the Sapphires: {npc:12736}'s ruins errand. Look for a group now if you have none yet."] = "为{area:2797}之行做准备，与蓝宝石在同一片隧道里：{npc:12736}的遗迹任务。如果还没有队伍，现在就开始找。",

	-- Step 4: Blackfathom Deeps ruins
	-- {area:2797} Blackfathom Deeps
	["{area:2797} ruins"] = "{area:2797}废墟",
	["The way to the Sapphires is through the sunken ruins at the north end of the strand: go down the stairs into the pit."] = "去阿库麦尔蓝宝石的路要穿过海滩北端沉没的废墟：沿台阶下到坑里。",

	-- Step 5: Sapphires of Aku'Mai
	["Sapphires of Aku'Mai"] = "阿库麦尔蓝宝石",
	-- {area:2797} Blackfathom Deeps
	["The Sapphires are blue crystals on the walls of the tunnels leading to the {area:2797} portal, underground and outside the instance: swim down from the pit, under the wall, into the cave. The satyrs and naga in the tunnels are elite: grouping up is advised. The crystals respawn quickly, so there is no need to go deep."] = "阿库麦尔蓝宝石是通往{area:2797}传送门的坑道墙壁上的蓝色水晶，位于地下、副本之外：从坑里潜下去，从墙下游进洞穴。坑道里的萨特和纳迦是精英：建议组队。水晶刷新很快，不用深入。",

	-- Step 6: Blackfathom Deeps
	-- {area:2797} Blackfathom Deeps · {object:177964} Fathom Stone · {item:16762} Fathom Core · {quest:6922} Baron Aquanis · {item:16782} Strange Water Globe · {item:16790} Damp Note · {npc:12736} Je'neu Sancrea · {npc:4787} Argent Guard Thaelrid · {npc:4832} Twilight Lord Kelris · {npc:9087} Bashana Runetotem · {zone:1456} Thunder Bluff · {area:1639} Elder Rise
	["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside, the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway, among crabs, and opening it for the {item:16762} brings {quest:6922}. His {item:16782} and the {item:16790} the Tide Priestesses sometimes drop each start a quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797} 是适合约22至30级角色的五人地下城，打完整个副本约需一小时。沿当前隧道再往前走一小段，经过阿库麦尔蓝宝石后就是传送门。\n进入副本后，{object:177964} 在月光神殿废墟的池水里，位于走道下方，周围有螃蟹。打开它拿取 {item:16762} 时会引出 {quest:6922}。他掉落的 {item:16782} 和黑暗深渊海潮祭司偶尔掉落的 {item:16790} 各能开启一个交给 {npc:12736} 的任务。加摩拉房间旁有个水下侧室，{npc:4787} 就在里面的篝火旁，提供《黑暗深渊中的邪恶》。把 {npc:4832} 的头颅交给 {zone:1456} 的 {area:1639} 上的 {npc:9087}。",
	-- {quest:6921} Amongst the Ruins · {item:16762} Fathom Core · {object:177964} Fathom Stone
	["{quest:6921}: the {item:16762}, from the {object:177964}"] = "{quest:6921}：{item:16762}，来自{object:177964}",

	-- Step 7: Thistlefur Village
	["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold.\nCareful: A Shaman at 15% health or lower runs off to find help, which can pull extra furbolgs."] = "佐拉姆加以东，蓟皮熊怪遍布村庄及其据点周围的山丘。\n注意：萨满祭司的生命值降到15%或以下时会逃跑求援，可能会引来更多熊怪。",

	-- Step 8: Thistlefur Hold
	["Thistlefur Hold"] = "蓟皮熊怪的巢穴",
	-- plural, as words: Troll Chests = {object:178144} Troll Chest
	["Inside the hold, Troll Chests lie along the tunnels."] = "巢穴里，巨魔箱子（{object:178144}）沿着隧道摆放。",
	["Below ground"] = "在地下",

	-- Step 9: Ruul Snowhoof
	-- {npc:12818} Ruul Snowhoof · {area:428} Night Run · {npc:3987} Dal Bloodclaw
	["{npc:12818} is held deep inside Thistlefur Hold: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "{npc:12818}被关在蓟皮熊怪的巢穴深处：救出他，一路保护他出去，然后他会跑回{area:428}的家。\n小心：会有两次脚本伏击，每次三只蓟皮熊怪（一个萨满、一个探路者，以及一个复仇者、乌萨或巢穴守卫）：第一次在你回到洞穴内隧道岔口时，第二次就在{npc:3987}游荡的大门外。",
	-- {npc:12818} Ruul Snowhoof
	["{npc:12818}, below ground"] = "{npc:12818}：在地下",

	-- Step 10: Zoram'gar Outpost
	["Back west to Zoram'gar from Thistlefur before heading east for good."] = "从蓟皮营地向西回到佐拉姆加，然后再彻底向东出发。",
	-- {npc:12736} Je'neu Sancrea · {area:2797} Blackfathom Deeps
	["{npc:12736} offers a {area:2797} quest next; leave it unless you have a group."] = "{npc:12736}接下来会提供一个{area:2797}任务；除非你有队伍，否则别接。",
	-- {npc:12757} Karang Amakkar · {area:421} Mystral Lake · {npc:12918} Chief Murgut
	["{npc:12757}: a banner defence in the Foulweald, east of {area:421}: furbolg waves, then {npc:12918}"] = "{npc:12757}：在{area:421}东边的污林守护旗帜：几波熊怪，然后是{npc:12918}",

	-- Step 13: Je'neu Sancrea
	-- {npc:12736} Je'neu Sancrea · {quest:6564} Allegiance to the Old Gods
	["{npc:12736} then offers the next part, {quest:6564}: it is for a second run, so leave it."] = "{npc:12736}接着会提供下一部分{quest:6564}：那是第二次地下城之行的任务，所以先不要接。",

	-- Step 14: Ruins of Stardust fountain
	-- {area:418} Ruins of Stardust
	["{area:418} fountain"] = "{area:418}的喷泉",
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["{npc:12678} roams the {area:418}."] = "{npc:12678} 在 {area:418} 游荡。",

	-- Step 15: Ursangous
	-- {area:415} Astranaar · {npc:12678} Ursangous · {area:418} Ruins of Stardust · {area:421} Mystral Lake
	["Follow the main road east past {area:415} (Alliance: keep to the road). {npc:12678}, a big grizzly, roams the {area:418} south of the road, west of {area:421}. His paw starts the next hunt quest."] = "沿主路向东经过{area:415}（联盟据点：别离开道路）。{npc:12678}是一头巨大的灰熊，在道路南边、{area:421}西边的{area:418}游荡。它的爪子可以开始下一个狩猎任务。",

	-- Step 16: King of the Foulweald
	-- {area:421} Mystral Lake · {item:16972} Karang's Banner · {object:178206} Foulweald Totem Mound (no name in this language: may be words) · {npc:12918} Chief Murgut
	["The Foulweald furbolgs hold the woods east of {area:421}, south of the road. Place {item:16972} on the {object:178206} and guard it: the furbolgs come to tear it down. {npc:12918} comes last; his totem drops in the basket."] = "污林熊怪占据着{area:421}东边、道路南边的树林。把{item:16972}放在污林熊怪的图腾土堆上并守护它：熊怪会来摧毁它。{npc:12918}最后出现；他的图腾会掉进篮子里。",

	-- Step 17: Torek's Assault
	-- {npc:12858} Torek · {area:2360} Silverwing Outpost · {npc:12860} Duriel Moonfire
	["Keep east on the road. {npc:12858} waits south-west of the Warsong lumber camp. He and his grunts storm the {area:2360}: let them take aggro and stay with {npc:12858} until {npc:12860} is dead."] = "继续沿道路向东。{npc:12858}在战歌伐木营地西南等候。他和他的步兵会猛攻{area:2360}：让他们吸引仇恨，跟着{npc:12858}直到{npc:12860}死去。",

	-- Step 18: Warsong lumber camp
	["Warsong lumber camp"] = "战歌伐木营地",
	-- {area:2360} Silverwing Outpost · {npc:12867} Kuray'bin
	["From the {area:2360} head north-east to the Warsong lumber camp on the road: {npc:12867} stands there."] = "从{area:2360}向东北前往路边的战歌伐木营地：{npc:12867}站在那里。",

	-- Step 19: Ashenvale Outrunners
	-- {quest:6503} Ashenvale Outrunners · {npc:12676} Sharptalon
	-- plural, as words: Severed Sleepers = {npc:3801} Severed Sleeper
	["The night elf {quest:6503} (23-24) stalk the woods south-west of the lumber camp; stay west of {npc:12676}'s patrol and the Severed Sleepers further south-east, and watch for stealthed scouts."] = "",

	-- Step 20: Warsong lumber camp
	-- {npc:12867} Kuray'bin
	["Back to {npc:12867} at the lumber camp, on the road north to Splintertree."] = "回到伐木营地的{npc:12867}处，就在向北通往碎木岗哨的路上。",

	-- Step 22: Senani Thunderheart
	-- {npc:12696} Senani Thunderheart · {area:428} Night Run · {quest:6383} The Ashenvale Hunt · {npc:12678} Ursangous · {npc:12676} Sharptalon · {npc:12677} Shadumbra
	["{npc:12696} keeps the hunt board at {area:428}, by the flight master: take {quest:6383} and hand it straight back. {npc:12678}, {npc:12676} and {npc:12677} drop their trophies only after it."] = "{npc:12696}在{area:428}的飞行管理员旁边管理狩猎告示板：接下{quest:6383}后立即交还。只有完成它之后，{npc:12678}、{npc:12676}和{npc:12677}才会掉落它们的战利品。",

	-- Step 24: Splintertree Post
	-- {npc:12837} Yama Snowhoof
	["{npc:12837}, inside the inn"] = "{npc:12837}，在旅店里",
	-- {npc:12718} Gurda Ragescar
	["{npc:12718}: only if you carry the manual pages"] = "{npc:12718}：仅当你带着手册书页时",

	-- Step 25: Felmusk satyrs
	["Felmusk satyrs"] = "魔草萨特",
	-- plural, as words: Felmusk Rogues = {npc:3759} Felmusk Rogue
	-- was: ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "在碎木岗哨西北，魔草萨特在树林里扎营。每个萨特都可能掉落角。小心：魔草潜行者和魔草捕猎者会潜行移动，毫无预警地加入战斗。"
	["North-west of Splintertree, the Felmusk satyrs (25-27) camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "",

	-- Step 26: Shadumbra
	-- {npc:12677} Shadumbra · {area:426} Raynewood Retreat
	["{npc:12677}, a shadow panther, stalks the woods around {area:426}, west of the Felmusk camp. Her head starts the next hunt quest."] = "{npc:12677}是一只暗影豹，在魔草萨特营地西边的{area:426}周围的树林里潜行。它的头颅可以开始下一个狩猎任务。",

	-- Step 27: Laughing Sisters
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["Laughing Sisters"] = "欢笑姐妹",
	-- {area:426} Raynewood Retreat · {npc:12677} Shadumbra · {npc:4721} Zangen Stonehoof · {item:5867} Etched Phial
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["The Laughing Sisters, dryads, wander {area:426} around {npc:12677}'s woods; one of them drops {npc:4721}'s {item:5867}, which can take several kills."] = "欢笑姐妹是一群树妖，在{area:426}中{npc:12677}所在的树林一带游荡；其中某一个会掉落{npc:4721}的{item:5867}，可能需要多杀几只。",
	-- {item:5867} Etched Phial · {npc:4054} Laughing Sister
	["{item:5867}, from a {npc:4054}"] = "{item:5867}，从{npc:4054}获取",

	-- Step 28: Ashenvale Moonwell
	-- {area:421} Mystral Lake · {item:5867} Etched Phial
	["South from Raynewood, the moonwell sits in a hollow west of the river, hard to see from the road; {area:421} is west of it. Use the {item:5867} at the moonwell to fill it."] = "从雷恩森林向南，月亮井位于河西边的一处洼地里，从路上很难看到；{area:421}在它西边。在月亮井处使用{item:5867}将其灌满。",
	-- {item:5867} Etched Phial · {object:20806} Ashenvale Moonwell
	["{item:5867}, at the {object:20806}"] = "{item:5867}，在{object:20806}处使用",

	-- Step 29: Tideress
	-- {area:421} Mystral Lake · {npc:12759} Tideress · {item:16408} Befouled Water Globe · {quest:25} Stonetalon Standstill · {npc:12737} Mastok Wrilehiss
	["Back south-west to {area:421}. {npc:12759}, a corrupted water elemental, drifts around the lake's island and under the water. She drops the {item:16408} only once you have {quest:25} from {npc:12737}; it starts a quest for Splintertree."] = "向西南返回{area:421}。{npc:12759}是被腐化的水元素，在湖心岛周围和水下游荡。只有从{npc:12737}处接到{quest:25}后，她才会掉落{item:16408}；它会开启一个需到碎木岗哨交还的任务。",

	-- Step 30: Mystral Lake
	-- plural, as words: Befouled Water Elementals = {npc:3917} Befouled Water Elemental
	["Befouled Water Elementals drift around the lake's shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "污浊的水元素在湖岸周围游荡；凉亭在湖心岛上，俯瞰着联盟前哨。",
	["Underwater"] = "在水下",
	["Gazebo"] = "瞭望台",

	-- Step 31: Ursangous
	-- {npc:12678} Ursangous · {area:418} Ruins of Stardust
	["West of Mystral Lake, {npc:12678}, a big grizzly, roams the {area:418}: his paw now drops for you."] = "在密斯特拉湖西边，{npc:12678}是一头巨大的灰熊，在{area:418}游荡：现在你可以从它身上获得它的爪子了。",

	-- Step 32: Ordanus
	-- {area:426} Raynewood Retreat · {npc:4273} Keeper Ordanus · {area:460} Sun Rock Retreat · {zone:1443} Desolace
	["With your group: on the way back north-east to Splintertree, stop at the tower in {area:426} for {npc:4273} (29) and his guards. Braelyn takes his head at {area:460} on the way into {zone:1443}."] = "",
	-- {item:5686} Ordanus' Head · {area:426} Raynewood Retreat
	["{item:5686}, in the tower at {area:426}"] = "",

	-- Step 33: Sharptalon
	-- {npc:12676} Sharptalon
	["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest. Careful: {npc:12676} is a level 31 nightsaber and hits hard: pull her alone, away from the Outrunners."] = "向东北返回碎木岗哨的路上：{npc:12676}在战歌伐木营地东南边的树林里徘徊。她的爪子可以触发下一个狩猎任务。小心：{npc:12676}是一只31级的夜刃豹，攻击很重：单独把她引出来，远离灰谷先驱者。",

	-- Step 36: Splintertree Post
	-- {npc:12696} Senani Thunderheart · {quest:247} The Hunt Completed · {quest:2} Sharptalon's Claw
	["{npc:12696}: {quest:247}, once {quest:2} is in"] = "{npc:12696}：交还{quest:2}后接受{quest:247}",

	-- Step 42: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "飞往{area:1638}",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["Fly to {area:1638} from Zoram'gar. If you don't know its flight path, fly to {area:378} and walk north through {zone:1412} instead."] = "从佐拉姆加飞往{area:1638}。如果你还没开通那里的飞行路线，就飞往{area:378}，再向北步行穿过{zone:1412}。",
	-- {area:2897} Zoram'gar Outpost
	["{area:2897} flight master"] = "{area:2897}的飞行管理员",

	-- Step 43: Skywatcher Plateau
	-- {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore
	["The Earthen Ring camp and its three quests stand up on {area:17045}, north of {zone:1456}. Fly to {zone:1456} if you know its flight path and take a lift down, else fly to {area:378} and walk north through {zone:1412}; the arrow then leads round to the plateau's north end and up onto it."] = "大地之环营地及其3个任务都在{zone:1456}北面的{area:17045}上。如果已开通{zone:1456}的飞行点，就飞过去再乘升降梯下去；否则飞往{area:378}，穿过{zone:1412}向北走。之后跟着箭头绕到高地北端，再走上去。",
	["North of Thunder Bluff"] = "雷霆崖以北",

	-- Step 45: The Earthen Ring
	["The Earthen Ring"] = "大地之环",
	-- {npc:264074} Mazu'kon · {npc:264072} Yorn Grimtotem · {npc:259118} Muln Earthfury · {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}. From {zone:1456}, take a lift down; coming on foot from {area:378}, keep north past the bluffs."] = "大地之环营地在高地北面：{npc:264074}、{npc:264072}和{npc:259118}都在那里。从{zone:1456}来就乘升降梯下去；从{area:378}步行过来，则沿高地继续向北。",
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother
	["{npc:259118}: {quest:96261} comes once this is handed in"] = "{npc:259118}：交还这个任务后会提供{quest:96261}",

	-- Step 46: Gloomrise: kill these as you meet them
	-- {area:17044} Gloomrise
	["{area:17044}: kill these as you meet them"] = "{area:17044}：沿途遇到就击杀",
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {quest:96261} The Broodmother · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} (30, elite) at the north end of {area:17044} is for a group doing {quest:96261}, and her {item:273658} starts {quest:96294}."] = "{npc:264082}（30级精英）位于 {area:17044} 北端。组队完成 {quest:96261}，她掉落的 {item:273658} 可开启 {quest:96294}。",
	-- {item:273181} Crystalline Silk
	-- plural, as words: Gloomrise Spinners = {npc:264081} Gloomrise Spinner
	["{item:273181}, from Gloomrise Spinners"] = "{item:273181}，从暮升织网者获取",
	-- plural, as words: Gloomrise Toxin Samples = {item:273001} Gloomrise Toxin Sample · Gnawed Corpses = {npc:264096} Gnawed Corpse
	["Gloomrise Toxin Samples, from the Gnawed Corpses"] = "暮升毒液样本，从{npc:264096}获取",

	-- Step 47: The Earthen Ring
	-- {npc:259118} Muln Earthfury · {quest:96261} The Broodmother · {quest:96259} Defending the Dead
	["{npc:259118} offers {quest:96261} only once {quest:96259} is handed in."] = "{npc:259118}只有在{quest:96259}交还后才会提供{quest:96261}。",

	-- Step 49: Broodmother Valraxx
	-- {npc:264082} Broodmother Valraxx · {area:17044} Gloomrise · {item:273658} Bloody Parchment · {quest:96294} A Darker Truth
	["{npc:264082} sits at the north end of {area:17044}; her {item:273658} starts {quest:96294}. {npc:264082} is elite: grouping up is advised."] = "{npc:264082} 位于 {area:17044} 北端；她的 {item:273658} 可以开启 {quest:96294}。{npc:264082} 是精英：建议组队。",
	-- {item:273658} Bloody Parchment · {npc:264082} Broodmother Valraxx
	["{item:273658}, from {npc:264082}: it does not drop for everyone"] = "{item:273658}，由{npc:264082}掉落：并非所有人都能拾取到",

	-- Step 50: The Earthen Ring
	-- {zone:1456} Thunder Bluff · {area:378} Camp Taurajo
	["Back south to the camp, then up into {zone:1456} for the flight to {area:378}."] = "向南回到营地，然后上到{zone:1456}，飞往{area:378}。",

	-- Step 51: Class trainer
	["Class trainer"] = "职业训练师",

	-- Step 52: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:2995} Tal
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419}站在{area:1640}下方洞穴中的{area:2197}，在{npc:2995}西边。",

	-- Step 53: Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["{zone:1456}'s central rise"] = "{zone:1456}的中央高台",

	-- Step 54: Thunder Bluff
	-- {area:1638} Thunder Bluff · {npc:2995} Tal
	["Into {area:1638} by a lift: {npc:2995}, the wind rider master, stands on the central rise. Take his flight path if you don't know it yet."] = "乘升降梯进入{area:1638}。双足飞龙管理员{npc:2995}在中央高地；若尚未开通飞行点，先找他开通。",
	-- {npc:3057} Cairne Bloodhoof · {area:1638} Thunder Bluff · {quest:93739} Exploring the Horde
	["Speak with {npc:3057}, in {area:1638}: {quest:93739}"] = "与{area:1638}的{npc:3057}交谈：{quest:93739}",
	-- {npc:3057} Cairne Bloodhoof
	["Talk to {npc:3057}"] = "与{npc:3057}交谈",

	-- Step 55: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:4721} stands a short walk east of {npc:2995}."] = "{npc:4721}站在{npc:2995}东边不远处。",
	-- {npc:4721} Zangen Stonehoof · {npc:4722} Rau Cliffrunner · {area:484} Freewind Post
	["{npc:4721}: {npc:4722} at {area:484}, later in this guide"] = "{npc:4721}：交给{area:484}的{npc:4722}，在本指南后面",

	-- Step 56: Zangen Stonehoof
	-- {npc:4721} Zangen Stonehoof · {quest:1195} The Sacred Flame · {npc:2995} Tal
	["The phial is already with {npc:4721}: take {quest:1195} from him, a short walk east of {npc:2995}."] = "药瓶已经交给{npc:4721}：从他那里接取{quest:1195}，在{npc:2995}东边不远处。",

	-- Step 57: Tah Winterhoof
	-- {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof · {npc:2995} Tal
	["{npc:3024} stands beside {npc:4721}, east of {npc:2995}."] = "{npc:3024}站在{npc:4721}旁边，位于{npc:2995}东边。",

	-- Step 58: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "顺路提示：向{npc:11869}学习{spell:199}（10 银）；战士使用双手武器升级最快。",

	-- Step 59: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {zone:1441} Thousand Needles · {area:2237} Whitereach Post
	["{npc:3441} stands on {area:1641}, the southern rise, beside the hunter trainers: {quest:1131} prowls the far north-west of {zone:1441}, beyond {area:2237}, later in this guide."] = "{npc:3441}站在南边的高地{area:1641}上，就在猎人训练师旁边。{quest:1131}在{zone:1441}最西北边游荡，要越过{area:2237}，本指南稍后会去。",

	-- Step 60: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "飞往{area:378}",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456}飞行管理员",

	-- Step 61: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge · {area:2237} Whitereach Post
	["{npc:3433} works at his forge a few steps from the flight master: his ore sample comes from the Gravelsnout kobolds west of {area:2237}, later in this guide."] = "{npc:3433}在离飞行管理员几步远的铁炉旁打铁。他要的矿石样本由{area:2237}以西的砂齿狗头人掉落，本指南稍后会去。",

	-- Step 62: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo · {area:485} Great Lift
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole south of {area:378}, on the road to the {area:485}."] = "{npc:5899}的小屋在{area:378}南边野猪人水坑上方的山脊上，就在通往{area:485}的路上。",
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["for {npc:5901}, south of {area:392}: next guide"] = "交给{area:392}南边的{npc:5901}：见下一个指南",

	-- Step 63: Feegly the Exiled
	-- {area:485} Great Lift · {npc:3421} Feegly the Exiled · {area:359} Bael Modan · {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox · {area:2157} Bael'dun Keep
	["Just east of the road to the {area:485}, {npc:3421} camps south of {area:359}: his {item:5038} sits in {object:3646} inside {area:2157}."] = "",

	-- Step 64: The Tear of the Moons
	-- {area:2157} Bael'dun Keep · {npc:3414} General Twinbraid
	["Inside {area:2157}'s central hall, {npc:3414} (30) stands beside his Strongbox. Clear the nearby Officers (26) and Riflemen (24-25) first, then fight Twinbraid alone and loot the Strongbox."] = "",
	-- {item:5038} Tear of the Moons · {object:3646} General Twinbraid's Strongbox
	["{item:5038}, from {object:3646}"] = "",

	-- Step 65: Feegly the Exiled
	-- {npc:3421} Feegly the Exiled · {area:485} Great Lift
	["Back south to {npc:3421}, then head west to the {area:485}."] = "",

	-- Step 66: Great Lift
	-- {npc:12576} Grish Longrunner · {npc:10079} Brave Moonhorn · {area:485} Great Lift · {area:484} Freewind Post
	["{npc:12576} and {npc:10079} wait at the top of the {area:485}: Maggran's letter is for {npc:12576}, and Moonhorn's message goes down to {area:484} with you."] = "{npc:12576}和{npc:10079}在{area:485}顶端等候：马格兰的信是给{npc:12576}的，月角的消息由你带下去交到{area:484}。",
	-- {npc:10079} Brave Moonhorn · {npc:10537} Cliffwatcher Longhorn · {area:484} Freewind Post
	["{npc:10079}, at the top of the lift: {npc:10537} at {area:484}"] = "{npc:10079}，在升降梯顶端：交给{area:484}的{npc:10537}",

	-- Step 67: Freewind Post's lift
	-- {area:484} Freewind Post
	["{area:484}'s lift"] = "{area:484}的升降梯",

	-- Step 68: Freewind Post
	-- {area:484} Freewind Post
	["Ride the lift down, then follow the road east through the canyons to {area:484}, a Tauren village on top of the mesas. Its lift is on the north side."] = "乘升降梯下去，然后沿道路向东穿过峡谷前往{area:484}，那是一座建在石柱顶上的牛头人村庄。它的升降梯在北侧。",
	-- {npc:10377} Elu
	["{npc:10377}, by the wind rider master"] = "{npc:10377}，在双足飞龙管理员旁边",
	-- {npc:10537} Cliffwatcher Longhorn
	["The Wanted poster beside {npc:10537}"] = "{npc:10537}旁的通缉告示",
	-- {npc:4877} Jandia · {area:2237} Whitereach Post
	["{npc:4877}'s two harpy quests come on the next Freewind stop; their den is on the way back from {area:2237}."] = "{npc:4877}的两个鹰身人任务留到下次来乱风岗时再做。它们的巢穴在从{area:2237}回来的路上。",

	-- Step 69: Rau Cliffrunner
	-- {npc:4722} Rau Cliffrunner · {area:484} Freewind Post · {npc:4721} Zangen Stonehoof
	["{npc:4722} stands in {area:484}: {npc:4721}'s filled phial is for him."] = "{npc:4722}站在{area:484}：{npc:4721}装满的药瓶要交给他。",
	-- {npc:4722} Rau Cliffrunner · {object:20807} Ancient Brazier · {area:1557} Splithoof Hold
	["{npc:4722}: the {object:20807} in {area:1557}, among the Galak camps"] = "{npc:4722}：{area:1557}中的{object:20807}，在加拉克营地之间",

	-- Step 70: Alien Egg
	["Take the lift down. The egg lies in a nest on the canyon floor in one of three spots: south-east of the mesas (52.3,55.2), east (56.4,50.4) or south-west (37.6,56.1)."] = "乘升降梯下去。蛋在峡谷底部的一个巢里，位于三个地点之一：石柱东南（52.3,55.2）、东边（56.4,50.4）或西南（37.6,56.1）。",

	-- Step 71: Galak centaurs
	["Galak centaurs"] = "加拉克半人马",
	-- {npc:10617} Galak Messenger · {area:2237} Whitereach Post · {npc:216463} Ailgrha Splittusk
	-- plural, as words: Ravaging Tempests = {npc:216474} Ravaging Tempest
	["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks a long path between the camps: if you meet him, kill him, his note starts a quest for {area:2237}. Don't wait for him. Careful: storm elementals roam the canyon floor around the camps: Stormheart (30), the Ravaging Tempests (40) and {npc:216463} (38), all elite. Keep clear of them."] = "加拉克半人马的营地遍布乱风岗北边的峡谷；每个营地都有加拉克斥候、加拉克争斗者和加拉克逐风者。一个落单的{npc:10617}沿着一条很长的路线在营地之间走动：如果遇到他，就杀了他，他的信件可以开始一个{area:2237}的任务。不要专门等他。小心：风暴元素在营地周围的峡谷底部游荡：风暴之心（30级）、肆虐雷暴（40级）和{npc:216463}（38级），全都是精英。远离它们。",
	-- {npc:10617} Galak Messenger · {quest:4881} Assassination Plot
	["{npc:10617}'s {quest:4881}, if you meet him"] = "{npc:10617}的{quest:4881}，如果你遇到他",

	-- Step 72: Splithoof Hold
	-- {area:1557} Splithoof Hold · {object:20807} Ancient Brazier · {item:5868} Filled Etched Phial · {item:5869} Cloven Hoof · {npc:2986} Dorn Plainstalker
	-- plural, as words: Galak Flame Guards = {npc:7404} Galak Flame Guard
	["A short walk north of the Galak camps, the cave of {area:1557} leads down to its deepest chamber, where the {object:20807} burns. Use the {item:5868} on it, then loot the {item:5869} at once: the flame only stays out briefly, and if it relights the phial is gone. Then east to {npc:2986}'s mesa.\nCareful: Two Galak Flame Guards (30) stand by the brazier and a centaur guard walks the cave: pull them away one at a time before you douse the flame."] = "从加拉克营地向北走一小段，{area:1557}的洞穴通往最深处的洞室，{object:20807}就在那里燃烧。对它使用{item:5868}，然后立刻拾取{item:5869}：火焰只会熄灭很短时间，如果重新燃起，药瓶就没了。然后向东前往{npc:2986}所在的石柱。\n小心：两名加拉克火焰卫士（30级）守在火盆旁，还有一名半人马守卫在洞内巡逻：熄灭火焰前，把它们一个个引开。",
	-- {item:5868} Filled Etched Phial · {object:20807} Ancient Brazier
	["{item:5868}, at the {object:20807}"] = "{item:5868}，在{object:20807}处使用",
	-- {item:5869} Cloven Hoof · {object:20807} Ancient Brazier
	["{item:5869}, from the {object:20807}"] = "{item:5869}，从{object:20807}获取",

	-- Step 73: Dorn Plainstalker
	-- {npc:2986} Dorn Plainstalker · {quest:1149} Test of Faith
	["{npc:2986} stands on a mesa top east of the Galak camps. Taking his {quest:1149} puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death."] = "{npc:2986}站在加拉克营地东边的高原顶上。接他的{quest:1149}会把你送到西边远处的高崖上：沿石径走到木板尽头，从那里跳下，就能安全落地。从别处跳会摔死。",
	-- {npc:2986} Dorn Plainstalker
	["{npc:2986}, below ground"] = "{npc:2986}：在地下",
	["the end of the planks"] = "木板尽头",
	-- {npc:2986} Dorn Plainstalker · {npc:4490} Grenka Bloodscreech
	["{npc:2986}: {npc:4490}, in the harpy den west of the post"] = "{npc:2986}：{npc:4490}，在岗哨西边的鹰身人巢穴",
	-- {quest:1150} Test of Endurance · {npc:4490} Grenka Bloodscreech
	["{quest:1150} ({npc:4490}, 31) waits for the next Freewind visit, at about 30: keep it."] = "{quest:1150}（{npc:4490}，31级）留到下次来乱风岗时完成，约30级：先保留。",

	-- Step 74: Freewind Post
	-- {npc:11116} Innkeeper Abeqwa · {npc:4877} Jandia
	["{npc:11116}, beside {npc:4877}"] = "{npc:11116}，在{npc:4877}旁边",
	-- {npc:4877} Jandia · {area:487} Roguefeather Den
	["{npc:4877}, inside the inn: {area:487}, south-west of the post, on the way back from Whitereach"] = "{npc:4877}在旅店里。{area:487}在岗哨西南边，从白沙岗哨回来时顺路经过",

	-- Step 76: Darkcloud Pinnacle
	-- {area:2097} Darkcloud Pinnacle
	-- plural, as words: Document Chests = {object:176344} Document Chest
	["West of Freewind, the Grimtotem camps below {area:2097}. The Secret Notes are in Document Chests at the south-east, south-west and north-west camps."] = "在乱风岗西边，恐怖图腾的营地在{area:2097}下方。密信在东南、西南和西北营地的文件箱里。",
	-- {object:176344} Document Chest
	["{object:176344}, south-east camp"] = "{object:176344}，东南营地",
	-- {object:176344} Document Chest
	["{object:176344}, south-west camp"] = "{object:176344}，西南营地",
	-- {object:176344} Document Chest
	["{object:176344}, north-west camp"] = "{object:176344}，西北营地",

	-- Step 77: Level 28
	["Level 28"] = "28级",
	-- {npc:10646} Lakota Windsong · {area:2797} Blackfathom Deeps
	["Short of 28? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "还没到28级？这些营地周围的恐怖图腾（25-28级）等级正合适：爬上去找{npc:10646}之前，再杀一些。达到要求后，本步骤会自动跳过。也可组队挑战{area:2797}地下城。",
	-- {area:2097} Darkcloud Pinnacle
	["Grimtotem camps below {area:2097}"] = "{area:2097} 下方的恐怖图腾营地",
	-- {npc:10759} Grimtotem Stomper
	["grind on {npc:10759}"] = "击杀{npc:10759}刷经验",

	-- Step 78: Lakota Windsong
	-- {area:485} Great Lift · {area:2097} Darkcloud Pinnacle · {npc:10896} Arnak Grimtotem
	["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10896} (29) stands among his guards there: clear the guards, then {npc:10896}."] = "{area:485}绕路警告：箭头可能会错过通往{area:2097}的小路。如果你在峡谷底部，沿着小路和绳桥上到{area:2097}。{npc:10896}（29）站在他的卫兵中间：先清掉卫兵，再打{npc:10896}。",

	-- Step 79: Escort Lakota Windsong
	-- {npc:10646} Lakota Windsong
	["Escort {npc:10646}"] = "护送{npc:10646}",
	-- {npc:10646} Lakota Windsong · {npc:10896} Arnak Grimtotem
	["{npc:10646} is held captive beside where {npc:10896} stood: free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "{npc:10646}被关在{npc:10896}原先所站的位置旁：救出她，在下山的路上保护她；恐怖图腾伏兵会在途中来袭。",

	-- Step 80: Highperch
	-- {area:482} Highperch
	-- plural, as words: Highperch Patriarchs = {npc:4110} Highperch Patriarch
	["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "白沙岗哨以西，双足飞龙在{area:482}的悬崖上筑巢；蛋在巢里。\n小心：28-29级的双足飞龙在头顶飞过，可能毫无预警地被拉到。经过底部第一根柱子后，三只双足飞龙可能会一起伏击你。高崖族长（30-31）和稀有的裂心者（32）也在这里筑巢：绕开它们。",

	-- Step 81: Escort Pao'ka Swiftmountain
	-- {npc:10427} Pao'ka Swiftmountain
	["Escort {npc:10427}"] = "护送{npc:10427}",
	-- {npc:10427} Pao'ka Swiftmountain · {area:2237} Whitereach Post
	["{npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "{npc:10427}在筑巢地东侧等候：救出他，在回{area:2237}的路上保护他活着。",

	-- Step 82: Whitereach Post
	-- {npc:10428} Motega Firemane · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle
	["{npc:10428}: the {item:12732} grows among the Grimtotem camps below {area:2097}, on the way back east"] = "{npc:10428}：{item:12732}长在{area:2097}下方的恐怖图腾营地里，向东返回时顺路采集",

	-- Step 83: Kanati Greycloud
	-- {npc:10617} Galak Messenger · {npc:10638} Kanati Greycloud · {area:2237} Whitereach Post
	["Only if the {npc:10617} dropped his plot for you: {npc:10638} stands at {area:2237}."] = "仅当{npc:10617}给你掉落了他的阴谋书时：{npc:10638}站在{area:2237}。",

	-- Step 85: Hypercapacitor Gizmo
	-- {npc:10992} Enraged Panther
	["The {npc:10992} is a level 30 elite. Most classes can solo it at level 32, but some may need a group."] = "{npc:10992} 是30级精英。大多数职业到32级可以单挑，部分职业可能需要组队。",

	-- Step 86: Whitereach Post
	-- {npc:10720} Galak Assassin · {npc:10638} Kanati Greycloud
	["Kill the {npc:10720} that comes for {npc:10638}"] = "杀死前来袭击{npc:10638}的{npc:10720}",

	-- Step 89: Gravelsnout kobolds and Steelsnap
	-- {quest:1131} Steelsnap
	["Gravelsnout kobolds and {quest:1131}"] = "砂齿狗头人和{quest:1131}",
	-- {quest:1131} Steelsnap · {npc:3441} Melor Stonehoof
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger · Pesterhide Snarlers = {npc:4249} Pesterhide Snarler
	["North-west of Whitereach Post the Gravelsnout Diggers and Surveyors dig in the far western hills; one of them drops the ore sample. {quest:1131}, a lone hyena, prowls the same hills with the Pesterhide Snarlers: his rib is {npc:3441}'s.\nCareful: {quest:1131} is level 30 and the kobolds 28-29: pull them one at a time."] = "从白沙岗哨往西北走，砂齿掘地工和砂齿勘探员在西边远处的山丘上挖掘，矿石样本会从其中一只身上掉落。{quest:1131}是一只落单的土狼，和杂毛嚎叫者在同一片山丘上游荡。把它的肋骨带给{npc:3441}。\n小心，{quest:1131}是30级，狗头人是28至29级，一次只引一只。",
	-- plural, as words: Gravelsnout Diggers = {npc:4113} Gravelsnout Digger
	["Ore Sample, from the Gravelsnout Diggers and Surveyors"] = "未精炼的矿石样本，由砂齿掘地工和砂齿勘探员掉落",

	-- Step 90: Incendia Agave
	-- {area:2237} Whitereach Post · {item:12732} Incendia Agave · {area:2097} Darkcloud Pinnacle · {npc:216463} Ailgrha Splittusk
	["Back east past {area:2237}: the {item:12732} grows on the ground along the north-western edge of the Grimtotem camps below {area:2097}. Stay along these four north-western plants and let them respawn rather than pushing east.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "",

	-- Step 91: Roguefeather Den
	-- {area:487} Roguefeather Den · {npc:4877} Jandia · {npc:4490} Grenka Bloodscreech · {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["South of Darkcloud Pinnacle the Screeching harpies hold {area:487}; {npc:4877}'s stolen supplies lie on the ground around it.\nCareful: the harpies (28-29) stand in packs and the Windcallers cast from range: pull at the edge. {npc:4490} (31) waits deeper in the den: leave her for {npc:2986}'s {quest:1150} at about 30, in the next guide."] = "黑云峰南边，尖啸鹰身人占据着{area:487}，{npc:4877}被偷走的补给品就在巢穴周围的地上。\n小心，鹰身人（28至29级）成群站在一起，尖啸的唤风者会远程施法，从边缘引怪。{npc:4490}（31级）在巢穴深处，留到约30级做下一篇指南里{npc:2986}的{quest:1150}时再打。",
	-- {quest:98069} Stolen Freewind Supplies
	["{quest:98069}, on the ground around the den"] = "{quest:98069}，在巢穴周围的地面上",

	-- Step 92: Freewind Post
	-- {area:484} Freewind Post
	["Back east to {area:484}."] = "向东返回{area:484}。",
	-- {npc:10645} Thalia Amberhide
	["{npc:10645}, inside"] = "{npc:10645}：在屋内",
	-- {npc:4877} Jandia
	["{npc:4877}, inside the inn"] = "{npc:4877}，在旅店里",
	-- {npc:2986} Dorn Plainstalker · {quest:1150} Test of Endurance
	["Keep {npc:2986}'s {quest:1150}: Grenka comes with the next Freewind visit, at about 30."] = "先留着{npc:2986}的{quest:1150}，约30级下次来乱风岗时再打格林卡。",

	-- Step 93: Fly to Thunder Bluff
	-- {area:484} Freewind Post
	["{area:484} flight master"] = "{area:484}的飞行管理员",

	-- Step 94: Melor Stonehoof
	-- {npc:3441} Melor Stonehoof · {area:1641} Hunter Rise · {quest:1131} Steelsnap · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441} on {area:1641} takes {quest:1131}'s rib and offers {quest:1136} (killed in {zone:1416} on 30-40/05)."] = "",
	-- {npc:3441} Melor Stonehoof · {quest:1136} Frostmaw · {zone:1416} Alterac Mountains
	["{npc:3441}: {quest:1136}, in {zone:1416}"] = "",

	-- Step 95: Magatha Grimtotem
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {area:2097} Darkcloud Pinnacle
	["{npc:4046} stands on the {area:1639}, east across the bridges. Her next quest, Arikara, goes back to {area:2097} and Whitereach: leave it, the route does not go back there."] = "向东过桥到{area:1639}找{npc:4046}。她的后续任务《阿利卡拉》要返回{area:2097}和白沙岗哨，后面的路线不会再去，跳过这个任务。",

	-- Step 96: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "飞往{area:431}",
	-- {area:431} Splintertree Post · {quest:6383} The Ashenvale Hunt · {quest:2} Sharptalon's Claw · {quest:247} The Hunt Completed · {area:378} Camp Taurajo
	["Now at level 30, fly to {area:431} to finish {quest:6383} ({quest:2} and {quest:247}, 5,500 XP together) before heading to {area:378}."] = "",

	-- Step 97: Sharptalon
	-- {npc:12676} Sharptalon · {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["{npc:12676} (level 31) prowls the woods south-east of the Warsong lumber camp, a short walk south of {area:431}. Pull her alone away from the Outrunners, loot her claw and accept {quest:2}."] = "",

	-- Step 98: Fly to Splintertree Post: Sharptalon's Claw
	-- {area:431} Splintertree Post · {quest:2} Sharptalon's Claw
	["Fly to {area:431}: {quest:2}"] = "",
	-- {quest:2} Sharptalon's Claw · {area:431} Splintertree Post · {npc:12696} Senani Thunderheart
	["You already carry {quest:2}: fly to {area:431} to turn it in to {npc:12696}."] = "",

	-- Step 99: Splintertree Post
	-- {npc:12696} Senani Thunderheart
	["Back north to {npc:12696} beside the Splintertree flight master for both final hunt hand-ins."] = "",

	-- Step 100: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo · {quest:1153} A New Ore Sample
	["Fly to {area:378} to hand in {quest:1153} beside the flight master."] = "",

	-- Step 101: Tatternack Steelforge
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433} takes the ore sample beside the flight master. The next guide flies on from here."] = "把矿石样本交给飞行管理员旁的{npc:3433}。下一篇指南会从这里起飞。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east past {area:2237} to {area:484}."] = "向东经过{area:2237}，返回{area:484}。",
	-- ["Back east past {area:2237}: the {item:12732} grows on the ground among the Grimtotem camps below {area:2097}. Start with the three plants close together at the camps' north-western edge, where the arrow points, and stay on that side; the agave comes back while you work.\nCareful: the Ravaging elementals (38-40) and {npc:216463} (38, elite) hold the ground south and east of the camps, from about 36,35: don't follow the agave past them."] = "向东返回，经过{area:2237}。{item:12732}长在{area:2097}下方的恐怖图腾营地里。从箭头指向的营地西北边缘开始采，那里的三株挨得很近。留在这一侧，采集时龙舌兰会刷新。\n小心，从坐标约36,35起，营地南边和东边有肆虐的元素生物（38–40级）和{npc:216463}（38级精英）。采龙舌兰时别越过它们。",
	-- ["Back east to {area:484}: it lies on the way from {area:487} to {npc:2986}'s mesa."] = "向东回到{area:484}：它就在从{area:487}去{npc:2986}所在平顶山的路上。",
	-- ["Back south-west to {area:421}. Befouled Water Elementals drift around its shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "向西南回到{area:421}。污浊的水元素在湖岸周围漂浮；瞭望台在岛上，俯瞰着联盟的前哨站。",
	-- ["Back to Zoram'gar from the ruins before heading east for good."] = "从遗迹返回佐拉姆加，再向东离开，不再折返。",
	-- ["Back to {area:484}. The {area:2240}'s quests come with the next visit to the {area:439}, at 33."] = "返回 {area:484}。{area:2240} 的任务留到下次去 {area:439} 时再做，届时为 33 级。",
	-- ["Back west to Zoram'gar before heading east for good."] = "向西回到佐拉姆加前哨站，然后再彻底向东出发。",
	-- ["Climb the path to the top of {area:2097}. {npc:10646} is held captive beside {npc:10896} (29): clear the guards and {npc:10896} first, then free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "沿小路爬上{area:2097}顶部。{npc:10646}被囚禁在{npc:10896}（29级）旁边：先清掉守卫和{npc:10896}，再救出她并在下山路上保护她；途中会有恐怖图腾伏击者袭击你。",
	-- ["Crossroads flight master"] = "十字路口的飞行管理员",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. If your hearthstone is ready, hearth to {area:378} and fly from there instead."] = "从希瑞斯的营地沿道路向东到十字路口的双足飞龙管理员处，飞往{area:2897}。如果炉石已冷却完毕，就用炉石回{area:378}，改从那里起飞。",
	-- ["East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897}. Keep your hearthstone: {area:431}'s bind later in this guide saves more."] = "从希瑞斯的营地沿道路向东到十字路口的双足飞龙管理员处，飞往{area:2897}。先别用炉石：本指南稍后绑定在{area:431}能省更多时间。",
	-- ["East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold."] = "在佐拉姆加前哨站东边，蓟皮熊怪占满了村庄和它们巢穴周围的山丘。",
	-- ["Fly from {area:392} to {area:2897} on the {zone:1440} coast."] = "从{area:392}飞往{zone:1440}海岸的{area:2897}。",
	-- ["Fly from {zone:1456} to {area:378} and take the road south to the {area:1718} at the bottom of the {zone:1413}."] = "从{zone:1456}飞往{area:378}，沿道路向南前往{zone:1413}南端的{area:1718}。",
	-- ["Fly from {zone:1456} to {area:378}. {npc:5899}'s hut stands on the ridge above the quilboar watering hole south of the camp, on the road to the {area:1718}."] = "从{zone:1456}飞往{area:378}。{npc:5899}的小屋在营地南边野猪人水坑上方的山脊上，就在通往{area:1718}的路上。",
	-- ["Fly to {area:1638} if you know the flight path. If not, fly to {area:378}, head west into {zone:1412} past {area:222} to {area:1638} and take its flight path from {npc:2995} on the central rise."] = "如果已开通飞行路线，就飞往 {area:1638}。否则先飞往 {area:378}，向西进入 {zone:1412}，经过 {area:222} 到达 {area:1638}，并找中央高地上的 {npc:2995} 开通飞行路线。",
	-- ["Fly to {area:1638} if you know the flight path. If not, fly to {area:378}, ride west into {zone:1412} past {area:222} to {area:1638} and take its flight path from {npc:2995} on the central rise."] = "如果你知道飞行路线，就飞往{area:1638}。否则飞往{area:378}，向西骑马进入{zone:1412}，经过{area:222}前往{area:1638}，在中央高台的{npc:2995}处开通飞行路线。",
	-- ["Follow the canyon east out of the mesas onto the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "沿峡谷向东离开石柱区，来到盐滩。{area:2240}的地精和侏儒是中立的，为两个阵营提供任务。",
	-- ["Follow the canyon west to {area:2237}."] = "沿峡谷向西前往{area:2237}。",
	-- ["Gazebo"] = "瞭望台",
	-- ["Grimtotem camps"] = "恐怖图腾营地",
	-- ["His crate is for Stranglethorn, later on the route"] = "他的箱子要送去荆棘谷，在路线后面",
	-- ["If you skipped {quest:5151} and are still short of 29.49, kill harpies here first: {area:487} is your next stop anyway. The Screeching Harpies (28-29) at its edge are at your level; the Roguefeathers and Windcallers (29-30) inside hit harder. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "如果跳过了 {quest:5151}，而且还没到 29.49 级，先在此击杀鹰身人：反正下一站就是 {area:487}。外围的尖啸的鹰身人（28-29 级）与你等级相当；里面的尖啸的游荡者和尖啸的唤风者（29-30 级）打得更重。已超过这个进度则自动跳过此步骤。也可组队前往 {area:2797} 地下城。",
	-- ["Inside the hold, Troll Chests lie along the tunnels. {npc:12818} is held deep inside: free him and protect him all the way out, then he runs home to {area:428}."] = "巢穴里，巨魔的箱子散落在坑道各处。{npc:12818}被关在深处：救出他并一路护送他出去，之后他会跑回{area:428}的家。",
	-- ["Inside the hold, Troll Chests lie along the tunnels. {npc:12818} is held deep inside: free him and protect him all the way out, then he runs home to {area:428}.\nCareful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where {npc:3987} roams."] = "据点内部的隧道沿线有巨魔的箱子。{npc:12818}被囚禁在深处：释放他并一路保护他离开，之后他会跑回{area:428}的家。\n小心：会触发两次固定伏击，每次由3名蓟皮熊怪组成（一名萨满祭司、一名探路者，以及一名复仇者、巨熊战士或巢穴守卫）：第一处在洞内返回隧道岔口时，第二处在越过{npc:3987}游荡的大门后不远处。",
	-- ["Keep {npc:4877}'s two harpy quests and {npc:2986}'s {quest:1150}: {area:487} comes with the next Freewind visit, at about 30, with the {area:2240}'s quests."] = "保留{npc:4877}的两个鹰身人任务和{npc:2986}的{quest:1150}：{area:487}留到下次来乱风岗时再做，大约30级，和{area:2240}的任务一起完成。",
	-- ["Level 28.9"] = "28.9 级",
	-- ["Level 29"] = "29级",
	-- ["Level 29.49"] = "等级 29.49",
	-- ["Naga brazier"] = "纳迦火盆",
	-- ["North of the camp, spiders overrun the burial ground at {area:17044}. Use {npc:264074}'s {item:273015} on the Gnawed Corpses; the Spinners drop the {item:273181}. {npc:264082} (30, elite) sits at the north end: leave her unless you do {quest:96261} with a group; her {item:273658} starts {quest:96294}."] = "在营地北边，蜘蛛占据了{area:17044}的墓地。对被啃咬的尸体使用{npc:264074}的{item:273015}；那里的蜘蛛掉落{item:273181}。{npc:264082}（30级，精英）在北端：除非组队做{quest:96261}，否则别惹她；她的{item:273658}可以开始{quest:96294}。",
	-- ["North up the road to {area:431} and {area:428} beside it."] = "沿道路向北前往{area:431}和旁边的{area:428}。",
	-- ["North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning."] = "在碎木岗哨西北，魔草萨特在树林里扎营。每个萨特都可能掉落角。小心：魔草潜行者和魔草捕猎者会潜行移动，毫无预警地加入战斗。",
	-- ["On the road south to the {area:485}, turn east into the {area:359} dig. {npc:3421} hides at its south edge. {object:3646} stands on the bottom floor of the dwarves' fortress, beside {npc:3414} (30) and his Officers (26): pull them to you one at a time."] = "沿道路向南前往{area:485}，途中向东转入{area:359}挖掘场。{npc:3421}藏在南侧边缘。{object:3646}在矮人要塞的底层，旁边有{npc:3414}（30级）和他的军官（26级）：每次只引一个出来。",
	-- ["On the way back north-east to Splintertree: {npc:12676} prowls the woods south-east of the Warsong lumber camp."] = "在向东北返回碎木岗哨的路上：{npc:12676}在战歌伐木营地东南的树林里徘徊。",
	-- ["Paladins know {area:1638}'s flight path from {npc:246344}'s training."] = "圣骑士在接受 {npc:246344} 训练时，已学会 {area:1638} 的飞行路线。",
	-- ["Pesterhide Snarlers"] = "杂毛嚎叫者",
	-- ["Shadumbra"] = "萨杜布拉",
	-- ["Sharptalon"] = "沙普塔隆",
	-- ["Short of 28.9? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon instead."] = "还没到28.9级？这些营地周围的恐怖图腾（25-28级）等级正合适：爬上去找{npc:10646}之前，再杀一些。达到要求后，本步骤会自动跳过。也可组队挑战{area:2797}地下城。",
	-- ["Short of 28.9? The Grimtotem around these camps (27-29) are the right level: kill a few more before the climb to {npc:10646}. Past it, this step skips itself. Or, with a group, run the {area:2797} dungeon or the {area:1717} dungeon instead."] = "还没到 28.9 级？这些营地周围的恐怖图腾成员（27-29 级）等级正合适：爬山去找 {npc:10646} 前，再杀一些。已超过这个进度则自动跳过此步骤。也可组队前往 {area:2797} 副本或 {area:1717} 副本。",
	-- ["South of Darkcloud, the harpies of {area:487}. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her. The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s."] = "在黑云峰南边是{area:487}的鹰身人。{npc:4490}（31级）在它们中间走动：引她之前先清掉她周围的鹰身人。那里的尖啸的鹰身人、尖啸的游荡者和尖啸的唤风者是{npc:4877}要的。",
	-- ["South of Darkcloud, the harpies of {area:487}. {npc:4490} (31) walks among them: thin out the harpies around her before you pull her. The Screeching Harpies, Roguefeathers and Windcallers there are {npc:4877}'s; her {quest:98069} lie on the ground along the foot of the cliff and in the cave up on top."] = "黑云峰南侧是 {area:487} 的鹰身人。{npc:4490}（31 级）在它们之间走动：引她之前，先清掉周围的鹰身人。那里的尖啸的鹰身人、尖啸的游荡者和尖啸的唤风者是 {npc:4877} 要你击杀的目标；她的 {quest:98069} 散落在崖脚沿线的地面和崖顶洞穴内。",
	-- ["Take a lift down from {zone:1456}. The Earthen Ring camp stands north of the bluffs: {npc:264074}, {npc:264072} and {npc:259118}."] = "从{zone:1456}乘升降梯下去。大地之环的营地在高崖北边：{npc:264074}、{npc:264072}和{npc:259118}。",
	-- ["The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone {npc:10617} walks between the camps: kill him when you meet him, his note starts a quest for {area:2237}."] = "加拉克半人马的营地遍布乱风岗北边的峡谷；每个营地都有加拉克斥候、加拉克争斗者和加拉克逐风者。一个落单的{npc:10617}在营地之间走动：遇到就杀死他，他的信件可以开始一个{area:2237}的任务。",
	-- ["The fountain stands in the middle of the {area:418}, where {npc:12678} roams: use the {item:7767} there."] = "喷泉在{area:418}中央，{npc:12678}在那一带游荡：在那里使用{item:7767}。",
	-- ["The fountain stands in the middle of the {area:418}: use the {item:7767} there."] = "喷泉在{area:418}中央：在那里使用{item:7767}。",
	-- ["The next guide flies on from here to the Crossroads and {zone:1454}."] = "下一篇指南会从这里飞往十字路口和 {zone:1454}。",
	-- ["The next guide flies on from here to {zone:1454}."] = "下一个指南从这里飞往{zone:1454}。",
	-- ["The next guide opens with Korran's The Swarm Grows at the Crossroads, offered from level 29. Short of 29? The Pesterhide Snarlers (28-29) prowl the canyon floor just north-west of {area:484}: kill them until level 29. Or, with a group, run the {area:2797} dungeon instead."] = "下一个指南从十字路口科兰的“疯狂的虫群”开始，29级起可接。不到29级？{area:484}西北边的峡谷底部有杂毛嚎叫者（28-29级）游荡：杀到29级为止。或者组队去打{area:2797}地下城。",
	-- ["The night elf {quest:6503} (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them."] = "暗夜精灵{quest:6503}（23-24级）在伐木营地南边和东南边的树林里潜伏；他们会潜行，所以留意他们。",
	-- ["The salt flats"] = "盐滩",
	-- ["The {area:1718}"] = "{area:1718}",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:10992} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone."] = "这些都是精英怪：建议组队，找人一起完成。{npc:10992}是30级精英：大多数职业到32级可以单独击败，但你可能仍需要帮助。独自一人就跳过。",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:10992} is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone: the route has you grind the XP back."] = "这些都是精英怪：建议组队，找人一起完成。{npc:10992} 是 30 级精英：大多数职业到 32 级可以单独击败，但你可能仍需要帮助。独自一人就跳过：路线会安排刷怪补回这部分经验。",
	-- ["Thistlefur Hold"] = "蓟皮熊怪的巢穴",
	-- ["Tideress"] = "泰德雷斯",
	-- ["Ursangous"] = "乌萨苟斯",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}."] = "在白沙岗哨西边，双足飞龙在{area:482}的悬崖上筑巢；蛋就在巢里。{npc:10427}在筑巢地东侧等候：救出他，并在走回{area:2237}的路上保护他。",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom."] = "在白沙岗哨西边，双足飞龙栖息于 {area:482} 的悬崖，蛋就在巢里。{npc:10427} 在巢区东侧等候：救出他，并在返回 {area:2237} 的途中保护他。\n小心：28-29 级的双足飞龙在头顶飞行，可能毫无预警地被引来。经过底部第一根石柱后，可能遭到三只双足飞龙的伏击。",
	-- ["West of Whitereach the wyverns nest on the {area:482} cliffs; the eggs lie in the nests. {npc:10427} waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237}.\nCareful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them."] = "在白沙岗哨西边，双足飞龙在{area:482}的悬崖上筑巢；蛋就在巢里。{npc:10427}在筑巢地东侧等候：救出他，并在走回{area:2237}的路上保护他。\n小心：28-29级的双足飞龙在头顶飞行，可能毫无预警地被引来。经过底部第一根石柱后，可能遭到三只双足飞龙的伏击。雌性风巢飞龙（30-31级）和稀有怪心刃（32级）也栖息在这里：绕开它们拉怪。",
	-- ["While you're at the lake: Befouled Water Elementals drift around its shores; the gazebo stands on the island, overlooking the Alliance outpost."] = "既然到了湖边：污浊的水元素在湖岸周围漂浮；瞭望台在岛上，俯瞰着联盟的前哨站。",
	-- ["grind on the Grimtotem below {area:2097}"] = "击杀 {area:2097} 下方的恐怖图腾成员刷经验",
	-- ["grind on {npc:4100}"] = "击杀{npc:4100}刷经验",
	-- ["grind on {npc:4249}"] = "击杀{npc:4249}刷经验",
	-- ["{area:2797} is a dungeon for a group of five, about levels 22 to 30, and a full run takes about an hour. Its portal is a little further along the tunnels you are in, past the Sapphires.\nInside: the {object:177964} lies under the water of the Moonshrine Ruins' pool, beneath the walkway (clear the crabs first): open it for the {item:16762}, and {quest:6922} comes; open the {item:16782} he drops for a quest for {npc:12736}. The Tide Priestesses sometimes drop a {item:16790}: open it for another quest for {npc:12736}. {npc:4787}, by a campfire in an underwater side room off Ghamoo-ra's room, offers Blackfathom Villainy ({npc:4832}' head, for {npc:9087} on {zone:1456}'s {area:1639})."] = "{area:2797}是适合22-30级左右五人小队的地下城，完整打一次约需一小时。传送门就在你所在的隧道再往前一点，经过蓝宝石之后。\n副本内：{object:177964}在月神圣地废墟水池的水下，走道下方（先清掉螃蟹）：打开它获得{item:16762}，{quest:6922}随即出现；打开他掉落的{item:16782}可获得一个交给{npc:12736}的任务。潮汐女祭司有时会掉落{item:16790}：打开它可获得另一个交给{npc:12736}的任务。{npc:4787}在加摩拉房间旁一个水下侧室的营火边，提供“黑暗深渊的恶行”（{npc:4832}的头颅，交给{zone:1456}{area:1639}的{npc:9087}）。",
	-- ["{area:483}: kill these as you meet them"] = "{area:483}：沿途遇到就击杀",
	-- ["{area:485} detour warning: the arrow may miss the path up {area:2097}. If you are on the canyon floor, follow the path and rope bridges up {area:2097}. {npc:10646} is held captive beside {npc:10896} (29): clear the guards and {npc:10896} first, then free her and protect her on the walk down; Grimtotem ambushers come at you on the way."] = "{area:485}绕路提醒：箭头可能找不到通往{area:2097}的小路。如果你在峡谷底部，沿小路和绳桥爬上{area:2097}。{npc:10646}被囚禁在{npc:10896}（29级）旁边：先清掉守卫和{npc:10896}，再救出她并在下山路上保护她；途中会有恐怖图腾伏击者袭击你。",
	-- ["{area:485}, down into {zone:1441}"] = "经{area:485}下到{zone:1441}",
	-- ["{item:273658}, from {npc:264082}"] = "{item:273658}，从{npc:264082}获取",
	-- ["{npc:10079}, at the top of the lift"] = "{npc:10079}，在升降梯顶部",
	-- ["{npc:10428}'s next quest, Sacred Fire, ends in {zone:1456}, off this route. Skip it."] = "{npc:10428}的下一个任务（生命圣火）在{zone:1456}结束，不在本路线上。跳过它。",
	-- ["{npc:12196}, beside her"] = "{npc:12196}，在她旁边",
	-- ["{npc:12676}, a big nightsaber, prowls the woods south-east of the Warsong lumber camp, on the way north to Splintertree. Her claw starts the next hunt quest."] = "{npc:12676} 是一只巨大的夜刃豹，在战歌伐木营地东南面的树林中徘徊，位于向北通往碎木岗哨的路上。她的爪子可以触发下一个狩猎任务。",
	-- ["{npc:12676}, a big nightsaber, prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest."] = "{npc:12676}是一只巨大的夜刃豹，在战歌伐木营地东南的树林里潜行。它的爪子可以开始下一个狩猎任务。",
	-- ["{npc:12696}, once all three hunts are in"] = "{npc:12696}，三个狩猎任务全部交还后",
	-- ["{npc:12717} walks north up the strand to a naga brazier. Put the brazier out, then guard him through the naga waves until Vorsha is dead."] = "{npc:12717}沿着海滩向北走到一个纳迦火盆旁。熄灭火盆，然后在纳迦一波波来袭时保护他，直到鞭笞者沃尔沙死去。",
	-- ["{npc:12717}: starts his escort at once"] = "{npc:12717}：立即开始护送",
	-- ["{npc:12736} stands in the outpost."] = "{npc:12736} 站在前哨站内。",
	-- ["{npc:12759}, a corrupted water elemental, drifts in {area:421}. Her {item:16408} starts a quest for Splintertree."] = "{npc:12759}是一个被腐化的水元素，在{area:421}里漂浮。它掉落的{item:16408}可以开始一个碎木岗哨的任务。",
	-- ["{npc:12837}, inside the inn"] = "{npc:12837}，在旅店里",
	-- ["{npc:12867} stands at the lumber camp. The night elf Outrunners stalk the woods south-east of it; they stealth, so watch for them."] = "{npc:12867}站在伐木营地。暗夜精灵灰谷先驱者在营地东南的树林里潜伏；他们会潜行，所以留意他们。",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on."] = "{npc:210995}可能不会向所有职业提供这些任务；如果没有，就继续路线。",
	-- ["{npc:210995} may not offer these to every class; if he doesn't, carry on.; walks around {area:1276}: the map marks where to look"] = "{npc:210995}可能不会向所有职业提供这些任务；没有任务就继续路线。他在{area:1276}附近巡逻，地图标出了寻找范围。",
	-- ["{npc:210995} walks around the {area:1276}: the map marks where to look"] = "{npc:210995}在{area:1276}附近走动：地图标出了寻找范围",
	-- ["{npc:210995}, a Forever addition, stands on the west shore of {area:421} with three quick Dragonslayer quests."] = "{npc:210995}是无限新增的NPC，站在{area:421}西岸，有三个简短的屠龙者任务。",
	-- ["{npc:264082} sits at the north end of {area:17044}; her {item:273658} starts {quest:96294}."] = "{npc:264082}在{area:17044}北端；她掉落的{item:273658}可以开始{quest:96294}。",
	-- ["{npc:2986} offers {quest:1151} once {quest:1150} is in"] = "交还 {quest:1150} 后，{npc:2986} 才会提供 {quest:1151}",
	-- ["{npc:2986} stands on a mesa top east of the Galak camps. For the {quest:1149}, walk off the end of the planks beside him: you land safely."] = "{npc:2986}站在加拉克营地东边的一座石柱顶上。做{quest:1149}时，从他旁边的木板尽头走下去：你会安全落地。",
	-- ["{npc:2986}'s mesa is north-east of Freewind."] = "{npc:2986} 所在的台地在乱风岗东北侧。",
	-- ["{npc:2986}'s mesa is north-east of Freewind; from him, head south-east out to the {area:439}."] = "{npc:2986}所在的平顶山在乱风岗东北；从他那里向东南前往{area:439}。",
	-- ["{npc:3441} on {area:1641} takes {quest:1131}'s rib."] = "到{area:1641}找{npc:3441}，把{quest:1131}的肋骨交给他。",
	-- ["{npc:4454}: his letter goes to Martek in the {zone:1418}, around level 38"] = "{npc:4454}：他的信要交给{zone:1418}的马特克，大约38级时",
	-- ["{npc:4499}, a hard-hitting rock elemental, walks the cliffs of {area:482}, back west past {area:2237}. {npc:4499} is elite: grouping up is advised."] = "{npc:4499} 是一只攻击很重的岩石元素，在向西经过 {area:2237} 后的 {area:482} 悬崖间巡逻。{npc:4499} 是精英：建议组队。",
	-- ["{npc:4499}, a hard-hitting rock elemental, walks the cliffs of {area:482}. {npc:4499} is elite: grouping up is advised."] = "{npc:4499}是一个攻击力很高的石元素，在{area:482}的悬崖上走动。{npc:4499}是精英：建议组队。",
	-- ["{npc:4877}'s two harpy quests are taken when you leave Freewind; their den comes with the next Freewind visit, at about 30."] = "{npc:4877}的两个鹰身人任务在离开乱风岗时接受；它们的巢穴留到下次来乱风岗时完成，约30级。",
	-- ["{npc:4877}, inside"] = "{npc:4877}：在屋内",
	-- ["{npc:4877}, the trade supplies vendor: the Screeching harpies of {area:487}"] = "{npc:4877}，商业用品商人：{area:487}的尖啸的鹰身人",
	-- ["{npc:4877}, the trade supplies vendor: the Screeching harpies of {area:487}; inside the inn"] = "{npc:4877}，商业用品商人：{area:487}的尖啸的鹰身人；在旅店里",
	-- ["{npc:4877}: her stolen supplies lie in the same harpy den"] = "{npc:4877}：她被偷的物资也在同一处鹰身人巢穴",
	-- ["{object:19868} lies all over the flats north of the raceway. Scorpid Reavers and Sparkleshell Tortoises roam the north half, Salt Flats Scavengers circle overhead, and Saltstone Basilisks graze west of the track. The Crystalhides roam the middle of the flats and the Gazers (34-35, five levels above you: one at a time) the far south."] = "{object:19868}散落在赛道北边的盐滩上。恐蝎劫掠者和盐壳龟在北半部游荡，盐湖食腐鹫在空中盘旋，盐石蜥蜴在赛道西边吃草。盐石水晶蜥蜴在盐滩中部游荡，盐石凝视者（34-35级，比你高五级：一次引一只）在最南边。",
	-- ["{object:3646}; below ground"] = "{object:3646}：在地下",
}
