-- Chinese (traditional) (zhTW): the guide forever/horde/50-60/05-eastern-plaguelands (forever/horde/50-60/05-eastern-plaguelands.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1448} Felwood
	["Western & {zone:1423} & {zone:1448}"] = "西瘟疫之地, {zone:1423} & {zone:1448}",
	-- {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood · {zone:1452} Winterspring
	-- was: ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152}和東西兩片瘟疫之地，然後是{zone:1448}和{zone:1452}。"
	["{area:152} and both Plaguelands, then {area:1237}, {zone:1448} and {zone:1452}."] = "",

	-- Step 1: The Bulwark
	-- {area:199} Felstone Field · {area:152} The Bulwark · {npc:11055} Shadow Priestess Vandis
	["Back west along the road from {area:199} to the {area:152}: {npc:11055} takes the cauldron's report."] = "",
	-- {npc:11615} Mickey Levine · {area:2627} Terrordale
	["{npc:11615}: his termites are in {area:2627}, later in this guide"] = "",

	-- Step 2: Dalson's Tears
	-- {area:199} Felstone Field · {npc:11077} Cauldron Lord Malvinious · {area:200} Dalson's Tears
	["East along the road past {area:199}, {npc:11077} carries the key to the cauldron at {area:200}."] = "",

	-- Step 4: Dalson's Tears farmhouse
	-- {area:200} Dalson's Tears
	["{area:200} farmhouse"] = "{area:200}農舍",
	-- {area:200} Dalson's Tears · {npc:10816} Wandering Skeleton · {npc:10836} Farmer Dalson
	["While at {area:200}, the diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A {npc:10816} (55) carries the outhouse key; {npc:10836} (56) comes out when you open the outhouse and carries the cabinet key."] = "",

	-- Step 6: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152}."] = "向西到{area:152}。",

	-- Step 7: Mulgris Deepriver
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "你在路線之前來這裡時錯過了這一步：現在先做它。它很快，還會開啟後面的任務。",
	["Inside"] = "在裡面",

	-- Step 10: Mulgris Deepriver
	-- {area:200} Dalson's Tears · {area:202} The Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Ride east past {area:200} to the {area:202} farmhouse: {npc:10739} waits inside, and his bears roam the hills north and east of it. Leave {npc:11076} (56) until after Andorhal."] = "",

	-- Step 11: Diseased Grizzlies
	["Diseased Grizzlies"] = "生病的灰熊",
	["Careful: the grizzlies are 55-56: pull them one at a time."] = "",

	-- Step 12: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{npc:10739}: {quest:4987}, for {npc:5770} in {zone:1456} later in this guide"] = "",

	-- Step 13: Sorrow Hill
	-- {area:202} The Writhing Haunt · {area:197} Sorrow Hill · {npc:10927} Marlene Redpath · {npc:10926} Pamela Redpath · {area:2262} Darrowshire
	["Ride south from the {area:202} to {area:197}: {npc:10927} stands upstairs in the house by the road and sends you across the bridge to {npc:10926} in {area:2262}."] = "",
	-- {npc:10927} Marlene Redpath
	["{npc:10927}, upstairs"] = "{npc:10927}，在樓上",

	-- Step 14: Pamela Redpath
	-- {zone:1423} Eastern Plaguelands · {area:2262} Darrowshire · {npc:10926} Pamela Redpath
	["Cross the Thondroril bridge east into the {zone:1423} and follow the southern edge to {area:2262}: {npc:10926}'s ghost stands in the ruins."] = "",

	-- Step 15: Pamela's Doll
	-- {npc:10926} Pamela Redpath
	["The doll's head and its two sides are in the houses around {npc:10926}."] = "",

	-- Step 16: Pamela Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["a message for {npc:11063} at {area:2268}"] = "給{area:2268}的{npc:11063}的口信",

	-- Step 17: Sorrow Hill
	-- {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {npc:10936} Joseph Redpath
	["Ride back west across the bridge to {npc:10927} at {area:197}; {npc:10936}'s monument is in the graveyard behind her house."] = "",

	-- Step 18: Andorhal watchtowers and silos
	["Andorhal watchtowers and silos"] = "安多哈爾的哨塔與穀倉",
	-- {npc:10667} Chromie · {quest:4971} A Matter of Time · {quest:5154} The Annals of Darrowshire · {item:12815} Beacon Torch · {npc:10996} Fallen Hero
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord
	["Ride north-west into Andorhal: {npc:10667} waits upstairs in the ruined inn on the west side of town. Turn in Joseph's monument and take both {quest:4971} and {quest:5154}, then mark the four towers with the {item:12815} and summon Temporal Parasites (55-57) by the northern silos.\nCareful: a {npc:10996} (58-59 elite) can stand north of the town hall; keep to the south-west doorway for the Annals. Skeletal Warlords (56-57 elites) stand by the first and second towers: mark from the far side once they turn away."] = "",
	-- {npc:10667} Chromie
	["{npc:10667}, upstairs"] = "{npc:10667}，樓上",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "用{item:12815}標記{npc:10903}",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "用{item:12815}標記{npc:10904}",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "用{item:12815}標記{npc:10905}",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "用{item:12815}標記{npc:10902}",

	-- Step 19: The Annals of Darrowshire
	-- {npc:10996} Fallen Hero
	-- plural, as words: Musty Tomes = {object:176150} Musty Tome
	["Enter Andorhal's town hall from the south-west side, clear of the {npc:10996} north of the hall, and open Musty Tomes until you find the Annals."] = "",

	-- Step 20: Chromie
	["Upstairs"] = "樓上",

	-- Step 21: Counting Out Time
	-- {npc:10667} Chromie · {npc:1805} Flesh Golem
	["The lockboxes sit in Andorhal's ruined houses around {npc:10667}'s inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A {npc:1805}, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it."] = "",

	-- Step 23: Target: Writhing Haunt
	-- {area:202} The Writhing Haunt · {npc:11076} Cauldron Lord Razarch
	["Ride just east from Andorhal to the {area:202} cauldron: {npc:11076} (56) guards it."] = "",
	-- {npc:11055} Shadow Priestess Vandis · {area:152} The Bulwark
	["from the cauldron, for {npc:11055} at the {area:152}"] = "來自大鍋，交給{area:152}的{npc:11055}",

	-- Step 24: The Bulwark
	-- {area:152} The Bulwark · {zone:1423} Eastern Plaguelands · {area:201} Gahrron's Withering
	["Ride west to the {area:152} to turn in the towers and cauldron before heading east into the {zone:1423}. {area:201} (level 58 Cauldron Lord) is optional if you are under 57."] = "",
	-- {area:201} Gahrron's Withering
	["{area:201} (optional if under 57)"] = "",

	-- Step 25: Apothecary Dithers
	-- {quest:838} Scholomance · {area:152} The Bulwark
	["Derrington's {quest:838} is offered from level 55: still under 55 here, the next {area:152} stop offers it again."] = "",

	-- Step 26: Skeletal Fragments
	-- {area:152} The Bulwark
	["The skeletons on the fields east of the {area:152} drop the fragments: take them on the ride east."] = "",

	-- Step 27: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "進入{zone:1423}",

	-- Step 28: Tirion Fordring
	-- {zone:1423} Eastern Plaguelands · {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride east along the road into the {zone:1423}. {npc:1855} lives in a small house by the {area:2619}, just north of the road at the border; his three hunts are on this guide's ground."] = "沿道路向東騎進{zone:1423}。{npc:1855}住在{area:2619}旁的小屋，就在邊界處道路北邊不遠；他的三個狩獵任務都在本指南的範圍內。",

	-- Step 30: Light's Hope Chapel
	-- {zone:1423} Eastern Plaguelands · {object:92525} Argent Dawn
	["Follow the road east across the {zone:1423} to the {object:92525}'s chapel in the far east."] = "",
	-- {quest:5211} Defenders of Darrowshire · {area:2264} Corin's Crossing · {npc:11063} Carlin Redpath · {area:190} Hearthglen
	["{quest:5211}'s spirits come with {area:2264} later in this guide; {npc:11063}'s Heroes of Darrowshire needs a group in {area:190}, leave it."] = "",

	-- Step 31: Caretaker Alen
	-- {npc:11038} Caretaker Alen · {quest:5281} The Restless Souls
	["{npc:11038} offers {quest:5281} from level 55."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}: for {npc:11140} in {area:2627} later in this guide"] = "",

	-- Step 32: Zaeldarr the Outcast
	-- {area:2262} Darrowshire
	["Ride south-west past {area:2262}: Zaeldarr lurks in the crypt just west of town."] = "",
	["Below ground"] = "地下",

	-- Step 33: Eastern Plaguelands: kill these as you meet them
	-- {zone:1423} Eastern Plaguelands
	["{zone:1423}: kill these as you meet them"] = "{zone:1423}：遇到這些就殺",
	-- {item:12957} Shattered Sword of Marduk · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The {item:12957} lies at the bottom of the gorge west of {area:2264}. Careful: the biggest Plaguehounds are 56, pull them one at a time."] = "",
	-- {area:2264} Corin's Crossing
	["At the bottom of the gorge west of {area:2264}"] = "",

	-- Step 34: Pestilent Scar
	-- {area:2622} Pestilent Scar · {npc:10411} Eye of Naxxramas
	-- plural, as words: Blighted Horrors = {npc:8521} Blighted Horror · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	-- was: ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "小心：{npc:10411}脫離戰鬥時會隱形，戰鬥一開始就會召喚石翼石像鬼。總共只有3隻，每15分鐘重生一次。"
	["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "",
	["Underwater"] = "在水下",
	["Scourgestones drop only while you wear it"] = "",

	-- Step 35: Nathanos Blightcaller
	-- {npc:15193} The Banshee Queen · {area:2260} Marris Stead · {area:2261} Undercroft
	["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it."] = "",

	-- Step 36: Corin's Crossing
	-- {item:15447} Living Rot
	-- plural, as words: Unseen Servants = {npc:8538} Unseen Servant
	["{item:15447} spoils within ten minutes. Unseen Servants call for help within 25 yd at 40% health and turn invisible out of combat, so a call inside the town can pull many mobs."] = "",
	-- {npc:8530} Cannibal Ghoul · {npc:8531} Gibbering Ghoul · {npc:8532} Diseased Flayer
	["each spirit rises where a {npc:8530}, {npc:8531} or {npc:8532} dies: talk to it before it fades"] = "",
	-- plural, as words: Darrowshire Spirits = {npc:11064} Darrowshire Spirit
	["Free Darrowshire Spirits: talk to them"] = "解放達隆郡之魂：和它們交談",
	-- {npc:8530} Cannibal Ghoul · {npc:11064} Darrowshire Spirit
	["{npc:8530}: a {npc:11064} rises where one dies"] = "{npc:8530}：一個死去的地方會升起{npc:11064}",
	-- {npc:8531} Gibbering Ghoul
	["{npc:8531}: leaves a spirit too"] = "{npc:8531}：也會留下一個靈魂",
	-- {npc:8532} Diseased Flayer
	["{npc:8532}: leaves a spirit too"] = "{npc:8532}：也會留下一個靈魂",

	-- Step 37: Carlin Redpath
	-- {area:2268} Light's Hope Chapel
	["Ride east along the road to {area:2268}."] = "",

	-- Step 38: Nathanos Blightcaller
	-- {area:2260} Marris Stead · {quest:6022} To Kill With Purpose · {area:2627} Terrordale
	["Ride back west along the road to the {area:2260} to turn in {quest:6022} before heading north to {area:2627}."] = "",

	-- Step 39: Eastern Plaguelands: kill these as you meet them
	-- {area:2260} Marris Stead · {area:2627} Terrordale
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt · Plaguebats = {npc:8600} Plaguebat · Carrion Grubs = {npc:8603} Carrion Grub
	["Plaguehound Runts and Plaguebats roam the hills north of the {area:2260}, Carrion Grubs crawl among them; work north toward {area:2627}."] = "瘟疫幼犬和瘟疫蝙蝠在{area:2260}北邊的丘陵遊蕩，腐肉蟲在牠們之間爬行；一路向北往{area:2627}推進。",

	-- Step 40: Egan
	-- {npc:11140} Egan · {area:2627} Terrordale · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	-- plural, as words: Terrordale Spirits = {npc:14564} Terrordale Spirit · Crypt Horrors = {npc:8557} Crypt Horror · Crypt Walkers = {npc:8556} Crypt Walker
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
	["Ride west from {area:2627} into the {zone:1422}: {npc:11610} hides on the hill north-east of the {area:192}, on the way to the {area:152}."] = "",
	-- {npc:11615} Mickey Levine · {area:152} The Bulwark
	["Her Scarlets wait until {npc:11615} has given you the termite barrel at the {area:152}: the barrel goes down in the same lumber mill."] = "",

	-- Step 44: The Bulwark
	-- {area:152} The Bulwark
	["On west to the {area:152}."] = "",

	-- Step 48: High Executor Derrington
	-- {area:152} The Bulwark · {quest:838} Scholomance · {quest:964} Skeletal Fragments · {area:201} Gahrron's Withering
	["Under 55 on the first {area:152} stop? Derrington's {quest:838} is offered now: Dithers' {quest:964} come from the skeletons on the ride back west from {area:201}."] = "",

	-- Step 50: Scarlet Crusade
	["Scarlet Crusade"] = "血色十字軍",
	-- {area:192} Northridge Lumber Camp · {npc:11615} Mickey Levine · {object:177491} Termite Barrel · {quest:5902} A Plague Upon Thee · {npc:10996} Fallen Hero · {zone:1422} Western Plaguelands
	["Back north-east at the {area:192}, knights and magi work the camp, and the medics and hunters camp south of it. {npc:11615}'s barrel of termites goes on the crate in the middle of the lumber mill, and the {object:177491} that appears finishes {quest:5902} and gives the next part for {npc:11615}. Careful: a {npc:10996}, a level 58-59 elite, can stand at the lumber camp, as at many other spots of the {zone:1422}."] = "",

	-- Step 52: Radley and Durgen
	["Radley and Durgen"] = "萊德雷與杜爾根",
	-- {npc:11613} Huntsman Radley · {npc:11611} Cavalier Durgen · {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11613} stands east of the lumber camp; {npc:11611} guards the road north-east of {npc:11610}, toward {area:190}.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613}站在伐木場東邊；{npc:11611}守著{npc:11610}東北通往{area:190}的路。\n小心：塔底有衛兵，還有一個繞著塔巡邏。和杜爾根交戰前先清掉他們，免得他們加入戰鬥。",

	-- Step 53: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow · {area:190} Hearthglen
	["{npc:11610}'s last errand looks over {area:190}, among Scarlets of 58-60: leave it."] = "",

	-- Step 54: Plaguewood: kill these as you meet them
	-- {area:2277} Plaguewood
	["{area:2277}: kill these as you meet them"] = "{area:2277}：遇到這些就殺",
	-- {area:2277} Plaguewood · {area:2272} Northdale · {area:2271} Eastwall Tower · {area:2273} Zul'Mashar
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound · Noxious Plaguebats = {npc:8601} Noxious Plaguebat · Monstrous Plaguebats = {npc:8602} Monstrous Plaguebat
	["Ride back east across the river into {area:2277} now that you are 56+. Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s."] = "",

	-- Step 55: Nathanos Blightcaller
	-- {area:2260} Marris Stead
	["Ride south-west back to the {area:2260}."] = "",

	-- Step 56: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2619} Thondroril River
	["Ride north-west to {npc:1855}'s hut by the {area:2619} and hear him out."] = "",

	-- Step 57: Undercroft
	-- {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft · {area:2260} Marris Stead
	["{npc:11886} lurks in the {area:2261}, the crypt just south of the {area:2260}.\nCareful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "",

	-- Step 58: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Back north-west to {npc:1855}'s hut."] = "",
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
	["{npc:12384}, inside"] = "{npc:12384}，在裡面",

	-- Step 63: Target: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {area:2298} Caer Darrow · {npc:11078} Cauldron Lord Soulwrath · {area:152} The Bulwark
	["Optional if under 57: {area:201} is the farm under the eastern hills to the north of {area:2298}, and {npc:11078} (58) carries the key to its cauldron. Clear the ghouls around the cauldron before pulling him, or skip it and continue to the {area:152}."] = "",

	-- Step 64: Skeletal Fragments
	-- {area:200} Dalson's Tears · {area:199} Felstone Field
	["On the ride back west, the skeletons on the fields around {area:200} and {area:199} (50-53) drop the fragments."] = "",

	-- Step 66: The Bulwark
	-- {area:152} The Bulwark
	["West to the {area:152} one last time."] = "最後一次向西去{area:152}。",

	-- Step 68: Class trainer
	["Class trainer"] = "職業訓練師",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Train before the flight."] = "",

	-- Step 69: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "飛往{area:1638}",
	-- {area:1638} Thunder Bluff · {npc:10739} Mulgris Deepriver · {quest:4987} Glyphed Oaken Branch · {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {quest:1000} The New Frontier
	["Fly briefly to {area:1638} to hand {npc:10739}'s {quest:4987} to {npc:5770} on {area:1639} (and take {quest:1000} if still open)."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454}的飛行管理員",

	-- Step 70: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:1000} The New Frontier · {area:1237} Valormok
	["Only if {area:1638}'s {quest:1000} is still open for you: fly there before {area:1237}."] = "",

	-- Step 71: Fly to Valormok
	-- {area:1237} Valormok
	["Fly to {area:1237}"] = "飛往{area:1237}",
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark · {area:1237} Valormok · {zone:1448} Felwood
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop (Mages teleport). Then fly to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",

	-- Step 72: Fly to Thunder Bluff
	-- {zone:1454} Orgrimmar · {area:152} The Bulwark
	["Hearth to {zone:1454} from the {area:152}: the Hearthstone is still bound there from the previous guide's {zone:1454} stop. Then the flight master."] = "",

	-- Step 73: Thunder Bluff
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} (Druids) trains on {area:1639}, {npc:246344} (Paladins) in the city too."] = "{npc:3033}（德魯伊）在{area:1639}訓練，{npc:246344}（聖騎士）也在城裡。",
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{area:1639}的{npc:3033}；{npc:246344}",

	-- Step 74: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise · {npc:5769} Arch Druid Hamuul Runetotem
	["{npc:5770} stands on {area:1639}, beside {npc:5769}."] = "{npc:5770}站在{area:1639}上，就在{npc:5769}旁邊。",

	-- Step 75: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {area:1641} Hunter Rise
	["{npc:10881} stands on {area:1641}."] = "",

	-- Step 76: Arch Druid Hamuul Runetotem
	-- {area:1639} Elder Rise
	["Hamuul is on {area:1639}."] = "",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} is in {zone:1450}, later in this guide."] = "",

	-- Step 77: Fly to Valormok
	-- {zone:1456} Thunder Bluff · {area:1237} Valormok · {zone:1448} Felwood
	["Fly from {zone:1456} to {area:1237} for Andron's payment before riding west into {zone:1448}."] = "",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456}飛行管理員",

	-- Step 78: Jediga: Andron's Payment
	-- {npc:8587} Jediga
	["{npc:8587}: Andron's Payment"] = "",
	-- {npc:8587} Jediga · {area:1237} Valormok · {zone:1448} Felwood
	["Hand Andron's payment back to {npc:8587} in {area:1237}, then ride west straight into {zone:1448}."] = "",

	-- Step 79: A Final Blow
	-- {zone:1447} Azshara · {zone:1448} Felwood · {area:1763} Jaedenar · {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Ride west out of {zone:1447} into {zone:1448} and north to {area:1763}'s {area:1770}. {npc:9861}, {npc:9860} and {npc:9517} (57) wait at the back of {area:1770}, the cave in {area:1763}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies. The {area:1770} cultists also drop the {item:13140} for {npc:11018}'s rescue on the way out. The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9529} hands out on request once Cleansing Felwood is done: without one, the shards are not there to get."] = "",
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["Corrupted Soul Shards from the cultists, for {npc:9529}' Salve via Hunting"] = "",

	-- Step 80: A Strange Red Key
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold · {npc:11018} Arko'narin
	["Use the {item:13140} from {area:1770}'s cultists to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "",

	-- Step 81: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, below ground"] = "{npc:11016}，地下",
	-- {npc:11016} Captured Arko'narin · {area:1770} Shadow Hold
	["{npc:11016}: lead her out of {area:1770}"] = "",

	-- Step 82: Rescue From Jaedenar
	-- {npc:11018} Arko'narin · {npc:11019} Jessir Moonbow · {area:2479} Emerald Sanctuary
	["Escort {npc:11018}: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. {npc:11019} takes her report at the {area:2479}, next."] = "",
	-- {area:1770} Shadow Hold
	["out of {area:1770}, at its mouth"] = "",

	-- Step 83: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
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
	["Fly to {area:2255}"] = "飛往{area:2255}",
	-- {area:1997} Bloodvenom Post · {area:2255} Everlook · {npc:10468} Felnok Steelspring · {npc:11751} Rilan Howard · {quest:4842} Strange Sources
	["Ride north to {area:1997} and fly east to {area:2255} for {npc:10468}, {npc:11751}, Umi's horns and {quest:4842}."] = "",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "",

	-- Step 89: Felnok Steelspring
	-- {area:2255} Everlook · {quest:4808} Felnok Steelspring · {quest:4809} Chillwind Horns · {area:2251} Lake Kel'Theril
	["In {area:2255}, {quest:4808} takes Tinkee's letter and sends you for {quest:4809} beside {area:2251}."] = "",

	-- Step 90: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["Ride west to {npc:9298} at {area:2246} to pick up {quest:4842} ({area:2256}) on the way to the chimaeras."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: {area:2256} to the south"] = "",

	-- Step 91: Chillwind chimaeras
	["Chillwind chimaeras"] = "冰風奇美拉",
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
	-- ["A torn scroll lies at the entrance of the {area:2261}, the crypt south of the {area:2260}."] = "一張撕破的卷軸在{area:2260}南邊的地穴{area:2261}入口。",
	-- ["A {item:13140} dropped: the Jaedenar Enforcers, Darkweavers, Warlocks and Legionnaires of Shadow Hold carry one now and then. Use it to start the quest, then free {npc:11018} from her cage in the cave's south end on your way out."] = "掉了一把{item:13140}：暗影堡的加德納爾執行者、暗織者、術士和軍團士兵偶爾會帶著。使用它開始任務，離開時順便把{npc:11018}從洞穴南端的籠子裡救出來。",
	-- ["Back south to the Sanctuary, a short ride."] = "向南回到聖地，路程很短。",
	-- ["Back through the tunnel and take the {area:618} exit, then ride south to {area:2246}."] = "回到隧道，走{area:618}出口，然後向南騎到{area:2246}。",
	-- ["Back through the tunnel and take the {zone:1452} exit: {npc:11556} stands right where it comes out."] = "回到隧道，走{zone:1452}出口：{npc:11556}就站在出口處。",
	-- ["Back to {area:1638}"] = "返回{area:1638}",
	-- ["Back to {area:2268}"] = "返回{area:2268}",
	-- ["Both quests lead to {zone:1451}: keep them."] = "兩個任務都通往{zone:1451}：先留著。",
	-- ["Careful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "小心：{npc:10411}脫離戰鬥時會隱形，戰鬥一開始就會召喚石翼石像鬼。總共只有3隻，每15分鐘重生一次。",
	-- ["Drink the {item:11243} at the graveyard just east of {area:976}: it kills you, and only as a ghost can you see {npc:9299}, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard."] = "在{area:976}東邊不遠的墓地喝下{item:11243}：你會死亡，只有變成鬼魂才看得到{npc:9299}，他在墓地正北方丘陵的岩縫裡。在那裡和他交談，然後跑回屍體復活：他要你去找的顯眼的墓碑就在那座墓地裡。",
	-- ["Fly to the {zone:1458}, take the zeppelin to {zone:1454} and fly on to {area:1638}."] = "飛往{zone:1458}，搭飛艇到{zone:1454}，再飛往{area:1638}。",
	-- ["Fly to {area:1099}"] = "飛往{area:1099}",
	-- ["Fly to {area:1099}. The hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "飛往{area:1099}。角鷹獸巢在{zone:1444}南部；每個巢都有一顆蛋可放進{object:142071}。",
	-- ["Fly to {area:1997}"] = "飛往{area:1997}",
	-- ["Fly to {area:2268}"] = "飛往{area:2268}",
	-- ["Fly to {area:272}"] = "飛往{area:272}",
	-- ["Fly to {area:431}"] = "飛往{area:431}",
	-- ["Fly to {area:541}"] = "飛往{area:541}",
	-- ["Fly to {area:541}, then ride south-west through Un'Goro to the pass into {zone:1451}. The next guide opens at {area:3077}, where the pass comes out."] = "飛往{area:541}，然後向西南騎過安戈洛環形山，穿過山口進入{zone:1451}。下一份指南從山口出口的{area:3077}開始。",
	-- ["Fly to {area:976}"] = "飛往{area:976}",
	-- ["Follow the road east from the {zone:1422}, over the river and across the whole {zone:1423}, to the {object:92525}'s chapel in the far east."] = "沿著道路從{zone:1422}向東走，過河並穿越整個{zone:1423}，抵達最東邊{object:92525}的禮拜堂。",
	-- ["Frenzied Plaguehounds and Monstrous Plaguebats share the fields around {area:2272} and {area:2271}, south of {area:2273}."] = "狂怒的瘟疫犬和巨型瘟疫蝙蝠共同分布在{area:2273}南邊、{area:2272}和{area:2271}周圍的田野。",
	-- ["Frenzied Plaguehounds share the fields around {area:2272} and {area:2271}, south of {area:2273}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272} and {area:2271}. Careful: the hounds are 57-58 and the biggest Monstrous Plaguebats 58: pull them one at a time."] = "狂怒的瘟疫犬分布在{area:2273}南邊的{area:2272}和{area:2271}周圍田野；毒性瘟疫蝙蝠在北部田野上空飛行，巨型瘟疫蝙蝠則在{area:2272}和{area:2271}附近。小心：瘟疫犬是57-58級，最大的巨型瘟疫蝙蝠是58級：一次只拉一隻。",
	-- ["From the tunnel's {zone:1452} exit, ride south to {area:2246}."] = "從隧道的{zone:1452}出口向南騎到{area:2246}。",
	-- ["Go through {area:1769} and take the {area:493} branch of the tunnel. {npc:11801} is in {area:2361}."] = "穿過{area:1769}，走隧道通往{area:493}的支線。{npc:11801}在{area:2361}。",
	-- ["Go through {area:1769} and take the {zone:1450} branch of the tunnel. {npc:11801} is in {area:2361}."] = "穿過{area:1769}，走隧道通往{zone:1450}的支線。{npc:11801}在{area:2361}。",
	-- ["Hameya hides among the Mossflayer trolls of {area:2273}, in the north-east corner."] = "滲透者哈米亞躲在東北角{area:2273}的爛苔食人妖之間。",
	-- ["Hameya's mound"] = "哈米亞的土堆",
	-- ["Hameya's scroll"] = "哈米亞的卷軸",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Then the flight master."] = "用爐石回{zone:1454}：爐石仍是{zone:1447}指南時綁定在那裡的（法師可以傳送）。然後找飛行管理員。",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide (Mages teleport). Train before the flight."] = "用爐石回{zone:1454}：爐石仍是{zone:1447}指南時綁定在那裡的（法師可以傳送）。起飛前先學習技能。",
	-- ["Hearth to {zone:1454}: the Hearthstone is still bound there from the {zone:1447} guide. Then the flight master."] = "用爐石回{zone:1454}：爐石仍是{zone:1447}指南時綁定在那裡的。然後找飛行管理員。",
	-- ["Hippogryph eggs"] = "角鷹獸蛋",
	-- ["Inside: {quest:4493}, if you took it in {zone:1454} on the {zone:1447} guide"] = "在裡面：{quest:4493}，如果你在{zone:1447}指南時於{zone:1454}接了它",
	-- ["Keep the termites: {npc:11615} at the {area:813} takes them on the next guide's ride into the {zone:1422}."] = "留著白蟻：下一份指南前往{zone:1422}時，交給{area:813}的{npc:11615}。",
	-- ["Keep {quest:5152}: {npc:10927} lives at {area:197} in the {zone:1422}."] = "保留{quest:5152}：{npc:10927}住在{zone:1422}的{area:197}。",
	-- ["Level 56"] = "等級56",
	-- ["Moontouched Owlbeasts"] = "月光梟獸",
	-- ["On to {zone:1451}"] = "前往{zone:1451}",
	-- ["On {area:1641}. Have the Wool, Silk and Mageweave in your bags."] = "在{area:1641}。背包裡要帶著毛料、絲綢和魔紋布。",
	-- ["Only if a {quest:8471} dropped for you: {npc:11558} waits at the {zone:1448} entrance of {area:1769}, and speaks to you only at Neutral with the Timbermaw."] = "只有在掉落了{quest:8471}時：{npc:11558}在{area:1769}的{zone:1448}入口等著，而且只有在你對木喉熊怪為中立時才會和你交談。",
	-- ["Only if you still carry {quest:2741}: ride south from {area:1099}; the hippogryph nests are in the south of {zone:1444}, each holds an egg for the Egg-O-Matic."] = "只有在你仍帶著{quest:2741}時：從{area:1099}往南騎；角鷹獸巢在{zone:1444}南部，每個巢都有一顆蛋可放進超級蛋蛋機。",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel."] = "瘟疫犬和瘟疫幼犬在禮拜堂西南方的湖岸邊遊蕩。",
	-- ["Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. Careful: the biggest Plaguehounds are 56, pull them one at a time.\nThe shattered sword lies on the ground north-west of the lake."] = "瘟疫犬和牠們的幼犬在禮拜堂西南方的湖岸遊蕩；瘟疫蝙蝠和腐肉蟲也在同一區域。小心：最大的瘟疫犬是56級，一次只拉一隻。\n破碎的劍在湖的西北方地上。",
	-- ["Ride back south to {area:272} and fly to {area:2268}."] = "向南騎回{area:272}，再飛往{area:2268}。",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Careful: they are 57-58: pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "向東騎到{area:2255}再向北出城；月光梟獸在{area:2241}南坡的丘陵遊蕩。小心：牠們是57-58級：一次只拉一隻。\n小心：60級精英Hailspite聚集在{area:2255}東南方的雪原上，那裡也有少數月光梟獸遊蕩：待在城鎮北邊的山坡上。",
	-- ["Ride east to {area:2255} and north out of it; the Moontouched Owlbeasts roam the hills of {area:2241}'s southern slopes. Pull them one at a time.\nCareful: Hailspite, level 60 elites, gather in the snowfields south-east of {area:2255}, where a few Moontouched Owlbeasts roam too: stay on the slopes north of town."] = "向東騎到{area:2255}再向北出城；月光梟獸在{area:2241}南坡的丘陵遊蕩。一次只拉一隻。\n小心：60級精英Hailspite聚集在{area:2255}東南方的雪原上，那裡也有少數月光梟獸遊蕩：待在城鎮北邊的山坡上。",
	-- ["Ride north up the road from {area:272}. {npc:10927}'s house stands by the road at {area:197}, and {npc:10936}'s monument is in the graveyard behind it."] = "從{area:272}沿道路向北騎。{npc:10927}的房子在{area:197}的路旁，{npc:10936}的紀念碑在房子後面的墓地裡。",
	-- ["Ride north up the road. The cauldron stands in {area:1762}, just south-west of {area:1769}; the Deadwood furbolgs there are hostile."] = "沿道路向北騎。大鍋在{area:1769}西南方不遠的{area:1762}；那裡的死木熊怪是敵對的。",
	-- ["Ride north-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges."] = "向西北騎進安多哈爾。{npc:10667}在城鎮西側的旅店廢墟裡等著；裡面的骷髏是54-57級，所以沿著邊緣走。",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the end of the Un'Goro guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "從小屋沿道路向南騎到{area:2264}。{item:15447}十分鐘內就會腐壞：快速擊殺鎮上的天譴軍團，並立刻用{item:15454}磨碎七份。\n小心：隱形僕從的生命值降到40%時，會向25碼內的同伴求救。脫離戰鬥時，牠們還會用{spell:10228}隱形。如果在鎮內發生求救，可能會有大量怪物加入戰鬥。在城鎮外圍戰鬥可以降低這個風險。\n如果任務日誌中有{quest:5211}（來自安戈洛指南結尾的{npc:11063}），鎮子周圍的天譴軍團會留下達隆郡之魂：和每一個交談來解放它們。在開始收集{item:15447}之前先解放它們。",
	-- ["Ride south from the lodge to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "從小屋沿道路向南騎到{area:2264}。{item:15447}十分鐘內就會腐壞：快速擊殺鎮上的天譴軍團，並立刻用{item:15454}磨碎七份。\n小心：隱形僕從的生命值降到40%時，會向25碼內的同伴求救。脫離戰鬥時，牠們還會用{spell:10228}隱形。如果在鎮內發生求救，可能會有大量怪物加入戰鬥。在城鎮外圍戰鬥可以降低這個風險。\n如果任務日誌中有{quest:5211}（來自本指南開頭的{npc:11063}），鎮子周圍的天譴軍團會留下達隆郡之魂：和每一個交談來解放它們。在開始收集{item:15447}之前先解放它們。",
	-- ["Ride south from {area:1099}: the hippogryph nests are in the south of {zone:1444}; each holds an egg for the {object:142071}."] = "從{area:1099}往南騎：角鷹獸巢在{zone:1444}南部；每個巢都有一顆蛋可放進{object:142071}。",
	-- ["Ride south to {area:2264}, on the road. {item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once.\nCareful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228}. If a call for help happens inside the town, a large number of mobs can join the fight. Fighting near the outskirts lowers this risk.\nWith {quest:5211} in your log (from {npc:11063} at the start of this guide), the Scourge around the town leave Darrowshire Spirits: talk to each one to free it. Free them before you start on the {item:15447}."] = "沿道路向南騎到{area:2264}。{item:15447}十分鐘內就會腐壞：快速擊殺鎮上的天譴軍團，並立刻用{item:15454}磨碎七份。\n小心：無影僕從的生命值降到40%時，會向25碼內的同伴求救。脫離戰鬥時，牠們還會用{spell:10228}隱形。如果在鎮內發生求救，可能會有大量怪物加入戰鬥。在城鎮外圍戰鬥可以降低這個風險。\n如果任務日誌中有{quest:5211}（來自本指南開頭的{npc:11063}），鎮子周圍的天譴軍團會留下達隆郡居民的靈魂：和每一個交談來解放它們。在開始收集{item:15447}之前先解放它們。",
	-- ["Ride south-west into Andorhal. {npc:10667} waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the {item:12815} to mark it; keep to the edges of town. Use the {item:12627} by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room.\nCareful: Skeletal Warlords, level 56-57 elites, stand by the first and second towers (the south-western and the western one): mark those towers from the far side of the doorway once the Warlord has turned away, and never pull one. Putridius (58, rare) walks among the silos."] = "向西南騎進安多哈爾。{npc:10667}在城鎮西側被毀的旅店裡等候。拿著{item:12815}站在四座塔每座的門口來標記它；沿著城鎮邊緣走。在城鎮北側的每個穀倉旁使用{item:12627}，一個接一個，引出時間寄生蟲（{npc:10717}，55-57）：一次打一隻，放過最大的。\n小心：{npc:10996}，58-59級精英，可能站在安多哈爾，就像在{zone:1422}的許多其他地點一樣：離它遠點。\n小心：骷髏督軍（{npc:1788}），56-57級精英，站在第一和第二座塔旁（西南和西邊的那座）：等督軍轉過身後，從門口的遠側標記這些塔，絕不要拉牠們。普崔迪烏斯（58，稀有）在穀倉之間走動。",
	-- ["Ride south-west to the ruins of {area:2738}. The {object:179565} for {quest:1123} sits inside one of the ruined houses."] = "向西南騎到{area:2738}的廢墟。{quest:1123}要的{object:179565}在其中一間破屋裡。",
	-- ["Ride west to the {area:2260}."] = "向西騎到{area:2260}。",
	-- ["Scare {npc:7583} with {item:12928}"] = "用{item:12928}嚇唬{npc:7583}",
	-- ["Sword of Marduk"] = "馬杜克的破碎之劍",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one."] = "編年史在安多哈爾市政廳的發霉的書本之間；逐一打開直到找到正確的那本。",
	-- ["The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one.\nCareful: a {npc:10996}, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422}: give it room."] = "編年史在安多哈爾市政廳的發黴的書籍之間；逐一打開直到找到正確的那本。\n小心：58-59級的精英{npc:10996}可能出現在安多哈爾，{zone:1422}的許多其他地點也一樣：和它保持距離。",
	-- ["The book lies in the ruined inn of {area:2627}; the undead in the town are 54-56, so pull them one at a time.\nThe Large Termite Mounds stand all over the hills east of {area:2627}. Use the {item:15042} on each mound you pass.\nCareful: Ziggurat Protectors (58, elite) stand by the ziggurats east and north-east of the town: take the mounds nearer the town and stay clear of them."] = "書在{area:2627}的旅店廢墟裡；鎮上的不死生物是54-56級，所以一次只拉一隻。\n大白蟻丘遍布{area:2627}東邊的丘陵。經過每個蟻丘時都使用{item:15042}。\n小心：通靈塔保衛者（58級精英）站在城鎮東邊和東北邊的通靈塔旁：選靠近城鎮的蟻丘，離它們遠一點。",
	-- ["The doll's head and its two sides lie in the houses around {npc:10926}; join them from your bags."] = "娃娃的頭和兩側身體散落在{npc:10926}周圍的房屋裡；在背包中把它們組合起來。",
	-- ["The flight lands at {area:541}: {npc:9997} stands beside the flight master, and {npc:8737} by the cave a few steps away. {npc:9997}'s work is in Un'Goro on the next guide's way back north."] = "飛行點在{area:541}降落：{npc:9997}站在飛行管理員旁，{npc:8737}在幾步外的洞穴旁。{npc:9997}的活在安戈洛，下一篇指南往北回來時做。",
	-- ["The high elf Rangers, Pathstriders and Woodsmen guard the lodge by {area:2275}; the Registry lies inside. Rangers reach 60: pull one at a time. Noxious Plaguebats fly over the fields on the way.\nThe skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "高等精靈遊俠、巡路者和護林者守衛著{area:2275}旁的小屋；名冊在屋內。遊俠最高60級：一次只拉一隻。途中田野上空有毒性瘟疫蝙蝠飛行。\n頭骨在{area:2622}，周圍有荒蕪恐魔和瘟疫憎惡。",
	-- ["The pass from Un'Goro comes out at {area:3077}, the graveyard in north-east {zone:1451}. {npc:13220} stands among the graves."] = "從安戈洛來的山道出口在{area:3077}，也就是{zone:1451}東北部的墓地。{npc:13220}站在墳墓之間。",
	-- ["The shattered sword lies on the ground north-west of the lake."] = "破碎的劍躺在湖的西北方地上。",
	-- ["The skull sits in the {area:2622}, among Blighted Horrors and Plague Monstrosities."] = "頭骨在{area:2622}，周圍有荒蕪水元素和瘟疫水元素。",
	-- ["The western hills"] = "西部丘陵",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {area:2622}"] = "{area:2622}",
	-- ["The {object:142071} machine"] = "{object:142071}機器",
	-- ["The {object:177675} is just behind the {area:2261}."] = "{object:177675}就在{area:2261}後面。",
	-- ["To {area:197}"] = "前往{area:197}",
	-- ["Top up here to level 56 before the Frenzied Plaguehounds of Northdale (57-58): the Noxious Plaguebats (54-56) over the fields on the way east are at your level, and {npc:11878} wants twenty of them. Or, with a group, run the {area:1583} dungeon (Lower) instead."] = "在對上北谷的狂怒的瘟疫犬（57-58級）之前，先在這裡升到56級：往東路上田野上空的毒性瘟疫蝙蝠（54-56級）跟你等級相當，而且{npc:11878}要你殺二十隻。或者有小隊的話，改打{area:1583}地城（下層）。",
	-- ["Umi's horns, carried from your last {area:2255} stop: the yeti hills start just south-east of {area:2255}. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time."] = "烏米的角，延續上次在{area:2255}接的任務：雪人丘陵就在{area:2255}東南方不遠。只有女族長和族長會掉角，而族長最高58級：一次只拉一隻。",
	-- ["Umi's third prank targets goblins in {area:976}, Un'Goro and {area:2255}: keep it for later."] = "烏米的第三個惡作劇目標是{area:976}、安戈洛和{area:2255}的哥布林：先留著之後再做。",
	-- ["Use {item:12928} on {npc:7583}, the goblin girl in {area:976}. {npc:10977} and {npc:10978} are scared later in the route."] = "對{area:976}的哥布林女孩{npc:7583}使用{item:12928}。{npc:10977}和{npc:10978}會在路線後段被嚇到。",
	-- ["Zaeldarr lurks just west of {area:2262}."] = "被放逐者札爾達爾潛伏在{area:2262}西邊不遠處。",
	-- ["Zeppelin to {zone:1454}"] = "搭飛艇前往{zone:1454}",
	-- ["grind on {npc:8601}"] = "刷{npc:8601}",
	-- ["keep it: the Rangers (59-60) wait for the next guide's second ride into the north"] = "先留著：遊俠（59-60級）留到下一份指南第二次北上時處理",
	-- ["{area:152} and both Plaguelands, then {zone:1448} and {zone:1452}."] = "{area:152}和東西兩片瘟疫之地，然後是{zone:1448}和{zone:1452}。",
	-- ["{area:2255} flight master"] = "{area:2255}飛行管理員",
	-- ["{area:2268} flight master"] = "{area:2268}飛行管理員",
	-- ["{area:2627}: kill these as you meet them"] = "{area:2627}：遇到就擊殺",
	-- ["{area:272} flight master"] = "{area:272}飛行管理員",
	-- ["{area:976} flight master"] = "{area:976}飛行管理員",
	-- ["{item:15447} spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the {item:15454} at once."] = "{item:15447}十分鐘內就會腐壞：快速擊殺鎮上的天譴軍團，並立刻用{item:15454}磨碎七份。",
	-- ["{npc:10880} walks the {object:172982} and the streets off it: look for him on the way to the flight master's tower; the circle on the map is his walk."] = "{npc:10880}在{object:172982}及其周邊街道走動：前往飛行管理員塔的路上留意他；地圖上的圓圈是他的巡行路線。",
	-- ["{npc:10880}: for {npc:7776} at {quest:7492}, at the end of this guide"] = "{npc:10880}：交給{quest:7492}的{npc:7776}，在本指南結尾",
	-- ["{npc:10926}'s ghost stands in the ruins of {area:2262}, in the south-west."] = "{npc:10926}的鬼魂站在西南方{area:2262}的廢墟中。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner."] = "鬼魂{npc:11140}站在西北角{area:2627}的一間小屋旁。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut."] = "鬼魂{npc:11140}站在西北角{area:2627}的一間小屋旁；{npc:12384}坐在小屋裡。",
	-- ["{npc:11140} the ghost stands by a hut in {area:2627}, in the north-west corner; {npc:12384} sits inside the hut.\nCareful: Terrordale Spirits (59-60) drift through the north-west corner just north of {npc:11140}'s hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time."] = "幽靈{npc:11140}站在{area:2627}西北角的一間小屋旁；{npc:12384}坐在小屋裡。\n小心：恐懼谷之魂（{npc:14564}，59-60）在{npc:11140}的小屋以北的西北角飄蕩，墓穴恐魔（{npc:8557}，57-58）和墓穴行者（{npc:8556}，55-56）站在周圍；其中一些會定身你。慢慢走進去，一次拉一隻。",
	-- ["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558}在這裡一帶走動：看地圖圓圈內",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}."] = "{npc:15193}的勇士守在{area:2261}北邊的{area:2260}農舍。",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse, north of the {area:2261}. His {npc:8564} hunt, in the north of the zone, waits for the next guide's Plaguelands trip."] = "{npc:15193}的勇士守在{area:2261}北邊的{area:2260}農舍。他的{npc:8564}狩獵任務在地區北部，留到下一份指南再去瘟疫之地時處理。",
	-- ["{npc:15193}'s champion holds the {area:2260} farmhouse."] = "{npc:15193}的勇士佔據{area:2260}的農舍。",
	-- ["{npc:7771} camps by the {area:1336} road, south of {area:976}."] = "{npc:7771}在{area:976}南邊、通往{area:1336}的路旁紮營。",
	-- ["{npc:9299} is a ghost at the graveyard just north of {area:976}; the Conspicuous Gravestone is south of it, outside the town wall."] = "{npc:9299}是{area:976}北邊墓地的鬼魂；明顯的墓碑在它南邊、城牆外。",
	-- ["{object:1661}'s flight master is in the {object:36078}'s west tower, outside the walls."] = "{object:1661}的飛行管理員在{object:36078}城牆外的西塔。",
	-- ["{quest:3914} goes back to {npc:8737} in Un'Goro: keep it."] = "{quest:3914}要交回安戈洛環形山的{npc:8737}：先留著。",
	-- ["{quest:3941} goes to {npc:9117} in the cave here, on the next guide's return to {area:541}: keep it."] = "{quest:3941}要交給這裡洞穴裡的{npc:9117}，下一篇指南回到{area:541}時：留著它。",
	-- ["{quest:5086} are in {zone:1448}, on a later trip: keep it."] = "{quest:5086}在{zone:1448}，之後的行程再去：先留著。",
	-- ["{quest:5168}'s items lie in the later Plaguelands zones: keep it."] = "{quest:5168}的物品在之後的瘟疫之地區域：先留著。",
	-- ["{quest:5211}'s spirits come with the {area:2264} stop later in this guide: keep it."] = "{quest:5211}的靈魂會在本指南稍後前往{area:2264}時處理：先留著。",
	-- ["{quest:5510}: the {area:2627} undead drop them while you wear the {item:12846}"] = "{quest:5510}：裝備{item:12846}時，{area:2627}的不死生物會掉落",
}
