-- Chinese (traditional) (zhTW): the guide forever/horde/30-40/01-hillsbrad-foothills (forever/horde/30-40/01-hillsbrad-foothills.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {quest:527} Battle of Hillsbrad · {area:272} Tarren Mill
	["For characters of 29 to 31: the {quest:527}, {area:272}'s errands and the gnolls of the foothills, all at or under your level."] = "適合29到31級的角色：{quest:527}、{area:272}的差事以及丘陵的豺狼人，全都等於或低於你的等級。",

	-- Step 1: Camp Taurajo flight master
	-- {area:378} Camp Taurajo
	["{area:378} flight master"] = "{area:378}飛行管理員",
	-- {zone:1441} Thousand Needles · {area:378} Camp Taurajo
	["Coming from the {zone:1441} guide, you stand beside {area:378}'s flight master: this guide flies on from here."] = "",

	-- Step 2: Ratchet
	-- {area:392} Ratchet · {area:378} Camp Taurajo · {zone:1441} Thousand Needles · {npc:5901} Islen Waterseer
	["Fly to {area:392} (from {area:378} if you come from the {zone:1441} guide, else from the flight master nearest you). {npc:5901} camps on the coast a short walk south of the town; fly on to the Crossroads from {area:392}."] = "",
	-- {npc:5901} Islen Waterseer · {item:6637} Water Sapta
	["{npc:5901}: your {item:6637}, for the brazier"] = "{npc:5901}：你的{item:6637}，用於火盆",

	-- Step 3: Fly to the Crossroads
	["Fly to the Crossroads"] = "飛往十字路口",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392}飛行管理員",

	-- Step 4: Fly to the Crossroads
	-- {area:378} Camp Taurajo · {zone:1441} Thousand Needles
	["Fly to the Crossroads: from {area:378} if you come from the {zone:1441} guide, else from the flight master nearest you."] = "",

	-- Step 5: Korran
	-- {npc:3428} Korran · {quest:1145} The Swarm Grows
	["{npc:3428} stands beside the Crossroads flight master. {quest:1145} is offered from level 29."] = "",
	-- {npc:3428} Korran · {npc:4485} Belgrom Rockmaul · {zone:1454} Orgrimmar
	["{npc:3428}: for {npc:4485} in {zone:1454}"] = "{npc:3428}：交給{zone:1454}的{npc:4485}",

	-- Step 6: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "飛往{area:1637}",
	["Crossroads flight master"] = "十字路口飛行管理員",

	-- Step 7: Thrall
	-- {npc:4949} Thrall · {object:172957} Valley of Wisdom
	["{npc:4949} waits in Grommash Hold, in the {object:172957}."] = "{npc:4949}在{object:172957}的格羅瑪什要塞裡等候。",
	-- {npc:4949} Thrall
	["{npc:4949}, Grommash Hold, if you carry it"] = "{npc:4949}，Grommash Hold，如果你帶著它",

	-- Step 8: Train
	["Train"] = "訓練",
	["Train your new spells."] = "學習你的新法術。",

	-- Step 9: Belgrom Rockmaul
	-- {npc:4485} Belgrom Rockmaul · {object:172958} Valley of Honor
	["{npc:4485} stands in the {object:172958}, on the way out to the main gate."] = "{npc:4485}站在{object:172958}裡，在出城前往正門的路上。",
	-- {npc:4483} Moktar Krin · {area:439} Shimmering Flats
	["for {npc:4483} in the {area:439}, next guide"] = "交給{area:439}的{npc:4483}，見下一個指南",

	-- Step 10: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "搭飛艇前往{zone:1458}",

	-- Step 11: Garen Largo
	-- {npc:260093} Garen Largo · {zone:1458} Undercity
	["{npc:260093} trains Paladins in the {zone:1458}."] = "{npc:260093}在{zone:1458}訓練聖騎士。",

	-- Step 12: Undercity flight master
	-- {zone:1458} Undercity
	["{zone:1458} flight master"] = "{zone:1458}飛行管理員",

	-- Step 13: Brazier of Everfount
	-- {area:228} Sepulcher · {object:113791} Brazier of Everfount (no name in this language: may be words) · {npc:5895} Minor Manifestation of Water · {item:7813} Shard of Water · {npc:5901} Islen Waterseer · {area:272} Tarren Mill
	["Fly to the {area:228}. The {object:113791} stands on the hill just south-west of it: beat the Corrupt Manifestation of Water beside it, place its bracers in the brazier, speak to the {npc:5895} and keep the {item:7813} for {npc:5901}. Fly on to {area:272} from the {area:228}."] = "飛往{area:228}。{object:113791}就在它西南的小山上：擊敗旁邊的墮落水之化身，把它的護腕放進火盆，與{npc:5895}交談，並把{item:7813}留給{npc:5901}。然後從{area:228}飛往{area:272}。",
	-- {item:6637} Water Sapta
	["{item:6637}: drink it by the standing stone to see the elemental"] = "{item:6637}：在立石旁喝下，就能看見元素",
	-- {npc:5901} Islen Waterseer
	["for {npc:5901}, next guide"] = "交給{npc:5901}，見下一個指南",

	-- Step 14: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "飛往{area:272}",
	-- {area:228} Sepulcher
	["{area:228} flight master"] = "{area:228}飛行管理員",

	-- Step 16: Tarren Mill
	-- {quest:567} Dangerous! · {npc:2216} Apothecary Lydon · {npc:2388} Innkeeper Shay · {npc:2393} Christoph Jeffcoat
	["The {quest:567} poster hangs by the inn; {npc:2216} stands inside it, beside {npc:2388}: bind your Hearthstone here, it brings you back from the mine and the town hall. {npc:2393}, the cook by the inn, wants turtle meat and sells the spices for it."] = "",
	-- {quest:567} Dangerous!
	["{quest:567}, the poster by the inn"] = "{quest:567}，旅店旁的告示",
	-- {npc:2216} Apothecary Lydon
	["{npc:2216}, inside"] = "{npc:2216}，在裡面",
	-- {npc:2393} Christoph Jeffcoat · {quest:7321} Soothing Turtle Bisque
	["{npc:2393}: {quest:7321}, the Snapjaws of the river south of town"] = "{npc:2393}：{quest:7321}，鎮南河邊的鉗嘴龜",
	-- {item:3713} Soothing Spices · {npc:2393} Christoph Jeffcoat
	["{item:3713}, from {npc:2393}"] = "{item:3713}，來自{npc:2393}",

	-- Step 17: Apothecary Lydon: Blood of Innocents
	-- {item:5628} Zamah's Note · {npc:2216} Apothecary Lydon · {quest:1066} Blood of Innocents · {area:275} Durnholde Keep
	-- plural, as words: Syndicate Shadow Mages = {npc:2244} Syndicate Shadow Mage
	["Hand {item:5628} to {npc:2216} inside the inn and take {quest:1066} for the Syndicate Shadow Mages east at {area:275}."] = "",
	-- {quest:1066} Blood of Innocents · {area:275} Durnholde Keep
	-- plural, as words: Syndicate Shadow Mages = {npc:2244} Syndicate Shadow Mage
	["{quest:1066}: Syndicate Shadow Mages at {area:275}"] = "",

	-- Step 18: Apothecary Lydon: Blood of Innocents
	-- {item:5628} Zamah's Note · {quest:1066} Blood of Innocents · {npc:2216} Apothecary Lydon
	["If you already handed {item:5628} in earlier, take {quest:1066} from {npc:2216} inside the inn."] = "",

	-- Step 19: High Executor Darthalia
	-- {area:287} Hillsbrad
	["You missed Darthalia's first errands, from the 23-25 {area:287} guide. They come along on this guide's loops: the fields on the way to {area:287} town, the peasants on the yeti loop, the smithy on the way to the mine."] = "",

	-- Step 20: Krusk
	-- {npc:2229} Krusk · {area:275} Durnholde Keep
	["{npc:2229}, inside the inn, wants his two scouts freed from {area:275}: it is on the river loop, east of the river."] = "",
	-- {npc:2229} Krusk
	["{npc:2229}, inside"] = "{npc:2229}，在裡面",

	-- Step 22: High Executor Darthalia: Scout Support
	-- {npc:2215} High Executor Darthalia · {npc:270438} Deathstalker Masoj · {item:3502} Mudsnout Blossoms
	["{npc:2215} sends you south along the river to {npc:270438}, right on the way to the {item:3502}."] = "",
	-- {npc:2215} High Executor Darthalia · {quest:98094} Scout Support · {npc:270438} Deathstalker Masoj · {area:272} Tarren Mill
	["{npc:2215}: {quest:98094}, for {npc:270438} south of {area:272}"] = "",

	-- Step 23: The river south of Tarren Mill: kill these as you meet them
	-- {area:272} Tarren Mill
	["The river south of {area:272}: kill these as you meet them"] = "{area:272}南邊的河：遇到就擊殺",
	-- {area:272} Tarren Mill · {area:271} Southshore · {item:3712} Turtle Meat
	-- was: ["South from {area:272} along the river: Snapjaws (29) sun themselves on its banks all the way down to the hills above {area:271}. Some of them carry {item:3712}."] = "從{area:272}沿著河往南：鉗嘴龜（29級）在河岸上曬太陽，一路延伸到{area:271}上方的山丘。其中一些身上帶有{item:3712}。"
	["South from {area:272} along the river: Snapjaws (29-31) sun themselves on its banks all the way down to the hills above {area:271}. Some of them carry {item:3712}."] = "",
	-- {item:3712} Turtle Meat
	["{item:3712}, from the Snapjaws"] = "{item:3712}，來自鉗嘴龜",

	-- Step 24: Deathstalker Masoj
	-- {npc:270438} Deathstalker Masoj
	["{npc:270438} scouts the hills south of the river bend, just north of the Mudsnout gnolls."] = "",
	-- {npc:270438} Deathstalker Masoj · {quest:98095} Valuable Vantages
	["{npc:270438}: {quest:98095}, three vials placed on this guide's loops"] = "",

	-- Step 25: Durnholde Keep: Blood of Innocents
	-- {area:275} Durnholde Keep
	-- plural, as words: Syndicate Shadow Mages = {npc:2244} Syndicate Shadow Mage
	["East of the river at {area:275}, collect five Vials of Innocent Blood from the Syndicate Shadow Mages (level 21-22)."] = "",
	-- {item:5620} Vial of Innocent Blood
	-- plural, as words: Syndicate Shadow Mages = {npc:2244} Syndicate Shadow Mage
	["{item:5620}, from Syndicate Shadow Mages"] = "",

	-- Step 26: Durnholde Keep
	-- {area:275} Durnholde Keep · {npc:2238} Tog'thar · {npc:2427} Jailor Eston · {item:3467} Dull Iron Key · {npc:2428} Jailor Marlgen · {item:3499} Burnished Gold Key
	-- was: ["South-east of Tarren Mill. Drull and {npc:2238} are chained in the keep's courtyard buildings, and each lock needs its key: {npc:2427} carries the {item:3467} for Drull's, {npc:2428} the {item:3499} for {npc:2238}'s, both in the keep. Kill them first, then open both locks."] = "在塔倫米爾東南。德爾和{npc:2238}被鎖在要塞庭院的建築裡，每把鎖都需要鑰匙：{npc:2427}帶著德爾的{item:3467}，{npc:2428}帶著{npc:2238}的{item:3499}，都在要塞裡。先殺他們，再開啟兩把鎖。"
	["From the river, east to {area:275}. Drull and {npc:2238} are chained in the keep's courtyard buildings, and each lock needs its key: {npc:2427} carries the {item:3467} for Drull's, {npc:2428} the {item:3499} for {npc:2238}'s, both in the keep. Kill them first, then open both locks; then south-west to the Mudsnout gnolls."] = "",
	-- {item:3467} Dull Iron Key · {npc:2427} Jailor Eston
	["{item:3467}, from {npc:2427}"] = "{item:3467}，來自{npc:2427}",
	-- {item:3499} Burnished Gold Key · {npc:2428} Jailor Marlgen
	["{item:3499}, from {npc:2428}"] = "{item:3499}，來自{npc:2428}",
	-- {npc:2238} Tog'thar
	["{npc:2238}'s ball and chain"] = "{npc:2238}的腳鐐",
	["Drull's ball and chain"] = "德盧爾的腳鐐",

	-- Step 27: Mudsnout Blossoms
	-- {area:290} Dun Garok
	["South of the river's bend, the Mudsnout gnolls (26-28) camp in the hills above {area:290}; the blossoms grow among their tents. The Shamans heal and call their friends: pull them first."] = "在河灣南邊，泥鼻豺狼人（26-28級）在{area:290}上方的山丘紮營；花朵長在他們的帳篷之間。薩滿會治療並呼叫同伴：先拉他們。",

	-- Step 28: Southern vantage
	["Southern vantage"] = "",
	-- {area:290} Dun Garok
	["Just east of the Mudsnout gnolls, climb the ridge above {area:290} and place Masoj's southern vial."] = "",
	["Southern vial placed"] = "",

	-- Step 29: North of Southshore
	["North of Southshore"] = "南海鎮北邊",
	-- {area:287} Hillsbrad · {area:271} Southshore
	["From the blossoms, back north along the river and then west to {area:287} town, well north of {area:271} (its guards are 55)."] = "從花朵處沿著河往北回去，再向西到{area:287}鎮，位於{area:271}北方很遠處（那裡的守衛是55級）。",

	-- Step 30: Hillsbrad Fields
	-- {area:287} Hillsbrad · {npc:232} Farmer Ray · {npc:2403} Farmer Getz · {npc:2451} Farmer Kalaba · {quest:567} Dangerous!
	-- plural, as words: Kirin Tor Guards = {npc:246848} Kirin Tor Guard
	-- was: ["West past the hills to the farms east of {area:287} town. {npc:232} works the field by the northern farmhouse, {npc:2403} the one further south-east; Farmhands and Farmers are everywhere.\nCareful: Kirin Tor Guards (55) patrol {area:287}'s fields and roads and attack the Horde: keep an eye out for them and stay out of their way."] = "往西越過山丘，前往{area:287}鎮東邊的農場。{npc:232}在北邊農舍旁的田裡工作，{npc:2403}在更東南邊的那片田裡；雇農和農夫到處都是。\n小心：祈倫托守衛（55級）在{area:287}的田地和道路上巡邏，會攻擊部落：留意牠們，別擋到牠們的路。"
	["West to the farms east of {area:287} town. {npc:232} works the field by the northern farmhouse, {npc:2403} the one further south-east; Farmhands and Farmers are everywhere. {npc:2451}, for {quest:567}, works the field south-east of the town.\nCareful: Kirin Tor Guards (55) patrol {area:287}'s fields and roads and attack the Horde: keep an eye out for them and stay out of their way."] = "",

	-- Step 31: The smithy
	["The smithy"] = "鐵匠鋪",
	-- {area:287} Hillsbrad · {npc:2404} Blacksmith Verringtan · {object:1736} Shipment of Iron · {npc:2449} Citizen Wilkes · {npc:2451} Farmer Kalaba
	["West across the foothills to {area:287} town: the smithy stands in the middle of it. {npc:2404} and his apprentices work at the forge; the {object:1736} is stacked beside it. {npc:2449} walks the west side of the town; {npc:2451} works the field south-east of the town."] = "向西穿過丘陵前往{area:287}鎮：鐵匠鋪就在鎮中央。{npc:2404}和他的學徒在熔爐旁工作；{object:1736}堆在旁邊。{npc:2449}在鎮子西邊走動；{npc:2451}在鎮子東南邊的田裡幹活。",
	["Inside"] = "在裡面",
	-- {npc:2449} Citizen Wilkes
	["{npc:2449}, on the west side of the town"] = "{npc:2449}，在鎮子西邊",

	-- Step 32: Krusk
	-- {area:272} Tarren Mill · {npc:2229} Krusk
	["Back east to {area:272}: {npc:2229} is inside the inn."] = "",

	-- Step 33: High Executor Darthalia
	-- {area:272} Tarren Mill
	["Back east to {area:272}."] = "向東返回{area:272}。",
	["the peasants, on the yeti loop"] = "",

	-- Step 35: Tarren Mill
	-- {npc:2055} Master Apothecary Faranell · {zone:1458} Undercity
	["for {npc:2055}, on the {zone:1458} stop at the end of this guide"] = "給{npc:2055}的，在本指南結尾前往{zone:1458}時繳交",
	-- {npc:2429} Novice Thaivand · {item:3708} Helcular's Rod · {area:288} Azurelode Mine
	["{npc:2429}, in the town: {item:3708}, worked after {area:288} at the end of this guide"] = "",
	-- {npc:2418} Deathguard Samsa · {npc:2393} Christoph Jeffcoat
	-- plural, as words: Hillsbrad Human Skulls = {item:3692} Hillsbrad Human Skull
	["{npc:2418}, beside {npc:2393}: Hillsbrad Human Skulls, from the townsfolk and miners this guide fights next"] = "",

	-- Step 36: Apothecary Lydon: Blood of Innocents hand-in
	-- {npc:2216} Apothecary Lydon · {quest:1066} Blood of Innocents
	["{npc:2216}: {quest:1066} hand-in"] = "",
	-- {npc:2216} Apothecary Lydon · {zone:1456} Thunder Bluff
	["{npc:2216}, inside (skip Return to {zone:1456})"] = "",

	-- Step 37: Hillsbrad Peasants
	-- plural, as words: Hillsbrad Peasants = {npc:2267} Hillsbrad Peasant
	["Hillsbrad Peasants"] = "希爾斯布萊德農民",
	-- {area:287} Hillsbrad
	["West to the eastern fields north of the road, away from {area:287} town hall. Careful: A fleeing peasant that reaches the town hall can bring back adds; snares or roots keep them from escaping. Their skulls count for Samsa."] = "",

	-- Step 38: Town hall
	["Town hall"] = "市政廳",
	-- {area:287} Hillsbrad · {npc:2335} Magistrate Burnside · {npc:2448} Clerk Horrace Whitesteed
	-- was: ["On to {area:287} town, south-west of the yeti caves. The town hall is on the town's west side: {npc:2335} (30) and {npc:2448} are inside with the Town Registry; the Proclamation is pinned up beside it. Councilmen walk the town."] = "接著前往雪人洞穴西南的{area:287}鎮。市政廳在鎮子西側：{npc:2335}（30級）和{npc:2448}在裡面，旁邊是希爾斯布萊德城鎮文件；希爾斯布萊德宣言就貼在它旁邊。希爾斯布萊德議員在鎮上走動。"
	["On to {area:287} town, south-west of the yeti caves. The town hall is on the town's west side: {npc:2335} (30) and {npc:2448} are inside with the Town Registry; the Proclamation is pinned up beside it. Councilmen walk the town. Every {area:287} human you kill from here on can drop a skull for Samsa: keep them."] = "",
	-- {object:1761} Hillsbrad Proclamation
	["{object:1761}, inside"] = "{object:1761}，在裡面",

	-- Step 39: Clerk Horrace Whitesteed
	-- {area:287} Hillsbrad · {npc:2448} Clerk Horrace Whitesteed · {quest:567} Dangerous!
	["On into {area:287} town: {npc:2448}, for {quest:567}, is inside the town hall on the town's west side. Every {area:287} human you kill can drop a skull for Samsa: keep them."] = "",

	-- Step 40: High Executor Darthalia
	["the smithy, on the way to the mine"] = "",

	-- Step 42: Melisara
	-- {npc:2278} Melisara · {area:272} Tarren Mill · {npc:2410} Magus Wordeen Voidglare
	["For your City of Dalaran run, later in this guide: {npc:2278} stands in {area:272}, a short walk east of {npc:2410}."] = "為了你稍後在本指南中的達拉然城之行：{npc:2278}站在{area:272}，在{npc:2410}東邊不遠處。",

	-- Step 43: City of Dalaran
	["City of Dalaran"] = "達拉然城",
	-- {item:277507} Dalaran Sewer Key · {npc:247126} Atrexis the Grave Knight · {npc:2278} Melisara · {npc:268743} Rexxie Copperclutch
	["The City of Dalaran is a dungeon for a group of five, about levels 28 to 33, under the violet dome. Without the {item:277507}, go in through the sewer pipe north-west of the crater: the arrow leads there.\nInside: {npc:247126} is {npc:2278}'s. {npc:268743}, in the sewer, gives Opportunistic Education and takes it back there."] = "達拉然城是五人地城，約28到33級，位於紫色的穹頂之下。沒有{item:277507}的話，就從巨坑西北方的下水道管道進去：箭頭會帶你去那裡。\n裡面：{npc:247126}是{npc:2278}要的。下水道裡的{npc:268743}會給你「投機教育」，並在那裡收回。",
	-- {quest:96986} The Grave Knight
	["{quest:96986}: Atrexis, inside"] = "",

	-- Step 44: The smithy
	-- {area:287} Hillsbrad · {npc:2404} Blacksmith Verringtan · {object:1736} Shipment of Iron · {npc:2449} Citizen Wilkes
	["West across the foothills to {area:287} town, on the way to the mine: the smithy stands in the middle of it. {npc:2404} and his apprentices work at the forge; the {object:1736} is stacked beside it. {npc:2449} walks the west side of the town."] = "",

	-- Step 45: Azurelode Mine
	-- {area:287} Hillsbrad · {area:288} Azurelode Mine · {npc:2305} Foreman Bonds · {npc:2450} Miner Hackett
	["Head south-west past {area:287} town to the {area:288}. The miners work inside the {area:288}, below the hill: go in at its mouth on the west side, where the arrow leads first. Miners (26-27) work the tunnels; {npc:2305} (30) and {npc:2450} (29) are deep inside. Keep killing Miners until Samsa's thirty skulls are in your bags: most {area:287} humans drop one."] = "向西南經過{area:287}鎮到{area:288}。礦工在{area:288}裡面、山丘下方工作：從西側的入口進去，箭頭首先帶你去那裡。礦工（26-27）在隧道裡幹活；{npc:2305}（30）和{npc:2450}（29）在深處。一直殺礦工，直到薩姆薩要的三十個頭骨都在你的背包裡：大部分{area:287}人類都會掉落一個。",
	-- {item:3692} Hillsbrad Human Skull · {area:287} Hillsbrad
	["{item:3692}, from the Miners and every {area:287} human"] = "",

	-- Step 46: Foreman Bonds
	-- {npc:2305} Foreman Bonds · {area:288} Azurelode Mine
	["The same tunnels: Darthalia's Miners and {npc:2305} (30), deep inside. The miners work inside the {area:288}, below the hill: go in at its mouth on the west side, where the arrow leads first."] = "",
	-- {area:288} Azurelode Mine
	["Inside {area:288}"] = "在{area:288}裡面",

	-- Step 47: Helcular's Rod
	-- {area:272} Tarren Mill · {area:277} Foothill Caverns
	-- plural, as words: Cave Yetis = {npc:2248} Cave Yeti · Hulking Mountain Lions = {npc:2407} Hulking Mountain Lion · Giant Yetis = {npc:2251} Giant Yeti
	["On your way back north-east to {area:272}, work the lower mouth of {area:277} where Cave Yetis (30-31) spawn; about one in sixteen carries the rod. Stay in these caverns at the lower cave mouth: Hulking Mountain Lions (33-34) prowl the upper slope to the north-west, and Mountain and Giant Yetis (32-34) hold the cave further north."] = "",

	-- Step 48: Western vantage
	["Western vantage"] = "",
	-- plural, as words: Mountain Lions = {npc:2406} Mountain Lion
	["Climb the hill just north-west of the yeti caverns onto the Alterac border ridge, keeping clear of any Mountain Lions on the slope."] = "",
	["Western vial placed"] = "",

	-- Step 49: Finish the Turtle Meat
	-- {item:3712} Turtle Meat
	["Finish the {item:3712}"] = "收集完{item:3712}",
	-- {item:3712} Turtle Meat · {area:272} Tarren Mill
	["Still short of ten {item:3712}? The Snapjaws line the river just east of {area:272}, a short way from town."] = "",

	-- Step 50: High Executor Darthalia
	-- {area:272} Tarren Mill · {area:271} Southshore
	["North-east back to {area:272}, passing well north of {area:271} (its guards are 55)."] = "往東北返回{area:272}，從{area:271}北邊遠遠繞過（那裡的守衛是55級）。",
	["Her next errands, the town hall and the mine's foreman, are two more walks out and back from here: this guide leaves them."] = "",

	-- Step 51: High Executor Darthalia
	-- {npc:2215} High Executor Darthalia · {quest:539} Battle of Hillsbrad · {npc:2419} Deathguard Humbert · {area:290} Dun Garok
	["{npc:2215}: her next {quest:539}, and {npc:2419}'s sword, are elite group quests at {area:290}: take them only with a group"] = "{npc:2215}：她的下一個任務{quest:539}和{npc:2419}的劍，都是{area:290}的精英組隊任務：只有在有隊伍時才接",

	-- Step 52: Tarren Mill
	-- {area:271} Southshore
	["Thaivand's next errand, charging the three flames, waits for the 37-38 Alterac visit when the yetis and {area:271} guards are easier to skirt."] = "",
	-- {npc:2229} Krusk · {item:3703} Southshore Stout · {npc:2333} Henchman Valik
	["{npc:2229}, inside: buy {item:3703} from the innkeeper for {npc:2333} right north of town"] = "",

	-- Step 53: Southshore Stout
	-- {item:3703} Southshore Stout · {npc:2333} Henchman Valik
	["{item:3703}, for {npc:2333}"] = "{item:3703}，給{npc:2333}",

	-- Step 54: Henchman Valik
	-- {area:272} Tarren Mill · {quest:535} Valik
	-- was: ["Follow the road north out of {area:272} into the Alterac foothills. {quest:535} waits by the Syndicate camp; hand him the stout."] = "沿道路從{area:272}向北進入奧特蘭克山麓。{quest:535}在辛迪加營地旁等著；把烈性黑啤酒交給他。"
	["Follow the road north out of {area:272} into the Alterac foothills: {quest:535} waits by the Syndicate camp. Hand him the stout at once for the Syndicate Missive Krusk wants."] = "",

	-- Step 55: Krusk
	-- {npc:2229} Krusk · {area:272} Tarren Mill
	["Back south to {npc:2229} inside {area:272}'s inn."] = "",
	-- {npc:2229} Krusk · {npc:2316} Gol'dir
	["{npc:2229}, inside (his follow-up {npc:2316} waits for the 37-39 Alterac visit)"] = "",

	-- Step 56: Level 30
	["Level 30"] = "30級",
	-- {npc:2410} Magus Wordeen Voidglare · {zone:1454} Orgrimmar · {area:272} Tarren Mill · {zone:1437} Wetlands
	["{npc:2410}'s quests in the inn and Alliance Relations in {zone:1454}, the next guide's first stop, are offered from level 30. Still short of 30 after these hand-ins? The Snapjaws (29-31) line the river just east and south of {area:272}: kill them until level 30, then walk back into town. Or, with a group, run the Excavation Site dungeon (in the {zone:1437}) instead."] = "",
	["Snapjaws"] = "鉗嘴龜",
	["grind on Snapjaw"] = "",

	-- Step 57: Voidglare, Bel'varil and Tallow
	-- {npc:2770} Tallow
	["Voidglare, Bel'varil and {npc:2770}"] = "虛無之光、貝瓦里爾和{npc:2770}",
	-- {npc:2410} Magus Wordeen Voidglare · {npc:2437} Keeper Bel'varil · {npc:2229} Krusk · {npc:2770} Tallow · {area:272} Tarren Mill
	-- was: ["{npc:2410} and {npc:2437} are inside the inn, {npc:2770} just outside it. Their quests are offered from level 30; below it, the 38-39 guide's first {area:272} stop takes them."] = "{npc:2410}和{npc:2437}在旅店裡，{npc:2770}就在旅店外。他們的任務要30級才能接；不到30級的話，38-39級指南第一次到{area:272}時會接。"
	["{npc:2410}, {npc:2437} and {npc:2229} are inside the inn, {npc:2770} just outside it. Their quests are offered from level 30; below it, the 38-39 guide's first {area:272} stop takes them."] = "",
	-- {npc:2410} Magus Wordeen Voidglare · {quest:544} Prison Break In · {area:279} Dalaran
	["{npc:2410}, inside: {quest:544}, for the 38-39 visit (the {area:279} crater's traitors are 33-35)"] = "{npc:2410}，在裡面：{quest:544}，留到38-39級再來時做（{area:279}巨坑的叛徒是33-35級）",
	-- {npc:2410} Magus Wordeen Voidglare · {quest:93680} Key to the City · {quest:544} Prison Break In
	["{npc:2410}: {quest:93680}, with {quest:544} on the 38-39 visit"] = "{npc:2410}：{quest:93680}，38-39級再來時與{quest:544}一起做",
	-- {npc:2437} Keeper Bel'varil · {quest:556} Stone Tokens · {area:279} Dalaran
	["{npc:2437}, inside: {quest:556} at the southern rim of the {area:279} crater next"] = "",
	-- {npc:2229} Krusk · {quest:1361} Regthar Deathgate · {zone:1445} Dustwallow Marsh
	["{npc:2229}, inside: {quest:1361}, handed in by the Crossroads on the way to {zone:1445}"] = "",
	-- {npc:2770} Tallow
	-- was: ["{npc:2770}, outside the inn: the Boulderfist ogres (32-34) on the 38-39 Arathi visit"] = "旅店外的{npc:2770}：石拳巨魔（32-34級），留到38-39級去阿拉希時做"
	["{npc:2770}, outside the inn: the Boulderfist ogres (32-34) on the 37-39 Arathi visit"] = "",
	-- {quest:544} Prison Break In · {quest:93680} Key to the City · {quest:1361} Regthar Deathgate · {area:321} Hammerfall
	["Keep {quest:544}, {quest:93680}, {quest:1361} and {area:321} in your log for later visits."] = "",

	-- Step 58: The Dalaran crater: Stone Tokens
	-- {area:279} Dalaran · {quest:556} Stone Tokens
	["The {area:279} crater: {quest:556}"] = "",
	-- {area:279} Dalaran · {npc:2414} Kegan Darkmar
	-- plural, as words: Kirin Tor Guards = {npc:246848} Kirin Tor Guard · Dalaran Shield Guards = {npc:2271} Dalaran Shield Guard · Worn Stone Tokens = {item:3714} Worn Stone Token
	["West along the foothills to the outer south-west edge of the {area:279} crater (14.2,88.4 to 17.6,91.2), staying well clear of the violet dome, {npc:2414} and the level 55 Kirin Tor Guards and Enforcers: Dalaran Shield Guards (31-32) here drop the Worn Stone Tokens safely."] = "",

	-- Step 59: Tarren Mill: Stone Tokens
	-- {area:272} Tarren Mill · {quest:556} Stone Tokens
	["Head back east to {area:272} to hand in Bel'varil's {quest:556} (Bracers of Binding waits for the 36-38 Alterac visit)."] = "",
	-- {npc:2437} Keeper Bel'varil
	["{npc:2437}, inside"] = "{npc:2437}，室內",

	-- Step 60: Melisara
	-- {quest:96986} The Grave Knight · {npc:2278} Melisara · {npc:2410} Magus Wordeen Voidglare
	["{quest:96986} from your City of Dalaran run: {npc:2278}, a short walk east of {npc:2410}."] = "你達拉然城之行的{quest:96986}：{npc:2278}，在{npc:2410}東邊不遠處。",

	-- Step 61: Battle of Hillsbrad with a group
	-- {quest:539} Battle of Hillsbrad
	["{quest:539} with a group"] = "{quest:539}，組隊去做",
	-- {area:290} Dun Garok · {area:271} Southshore · {npc:2304} Captain Ironhill
	["Darthalia's last battle is at {area:290}, the dwarven keep south-east of {area:271}: every dwarf there is elite (28-32), {npc:2304} too. Great XP if you have a group for it."] = "達薩利亞的最後一戰在{area:290}，即{area:271}東南方的矮人堡壘：那裡的每個矮人都是精英（28-32級），{npc:2304}也是。組隊去打經驗很可觀。",

	-- Step 62: Humbert's Sword with a group
	-- {quest:547} Humbert's Sword
	["{quest:547} with a group"] = "{quest:547}，組隊去做",
	-- {npc:2419} Deathguard Humbert · {area:290} Dun Garok
	["{npc:2419}'s sword drops from the same {area:290} dwarves (about one in twelve)."] = "{npc:2419}的長劍也掉自同一批{area:290}矮人（大約十二分之一）。",

	-- Step 63: Dun Garok
	-- {area:290} Dun Garok
	["Clear {area:290} from the gate in; the dwarves run for help at 30% health."] = "從大門開始往裡清理{area:290}；這些矮人血量到30%時會逃跑呼救。",

	-- Step 64: Tarren Mill
	-- {npc:2425} Varimathras · {zone:1458} Undercity
	["for {npc:2425} in the {zone:1458}, at the end of this guide"] = "交給{zone:1458}的{npc:2425}，在本指南末尾",

	-- Step 66: Northern vantage
	["Northern vantage"] = "",
	-- {area:275} Durnholde Keep · {npc:270438} Deathstalker Masoj
	["East of Tarren Mill on the ridge above {area:275}, then dip south to {npc:270438} before heading on into Arathi."] = "",
	["Northern vial placed"] = "",

	-- Step 67: Deathstalker Masoj
	-- {npc:270438} Deathstalker Masoj · {quest:98095} Valuable Vantages · {area:1057} Thoradin's Wall · {zone:1417} Arathi Highlands
	["Dip south to {npc:270438} to hand in {quest:98095}, then head north-east through {area:1057} into {zone:1417}."] = "",

	-- Step 68: Hammerfall
	-- {area:272} Tarren Mill · {area:1057} Thoradin's Wall · {area:321} Hammerfall · {area:313} Northfold Manor
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider · Plains Creepers = {npc:2563} Plains Creeper
	["Head east out of {area:272} through {area:1057} and follow the road east to {area:321}, the orc stronghold. Take its flight path and its lower-level Arathi quests (Highland Striders 30-31, Plains Creepers 32-33, and {area:313} 30-32)."] = "",
	-- {npc:2792} Gor'mul
	["{npc:2792}, by the gate"] = "{npc:2792}，在大門旁",
	-- {npc:2706} Tor'gan
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider
	["{npc:2706}: Highland Striders (30-31)"] = "",
	-- {npc:2706} Tor'gan · {quest:671} Foul Magics · {area:313} Northfold Manor
	["{npc:2706}: {quest:671} at {area:313} (30-32)"] = "",
	-- {npc:12920} Doctor Gregory Victor
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["{npc:12920}, at the south gate: Plains Creepers (32-33). If he offers nothing, another player may be running Triage: wait a moment and talk to him again."] = "",

	-- Step 69: Highland Striders
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider
	["Highland Striders"] = "",
	-- {area:321} Hammerfall
	-- plural, as words: Highland Striders = {npc:2559} Highland Strider · Highland Thrashers = {npc:2560} Highland Thrasher
	["Highland Striders (30-31) roam the hills south of {area:321}; stick to the Striders and leave the higher Highland Thrashers (33-34) alone."] = "",

	-- Step 70: Hammerfall: Raising Spirits
	-- {area:321} Hammerfall · {npc:2706} Tor'gan · {area:313} Northfold Manor
	["Back north to {area:321} for {npc:2706}'s quick chain before heading west to {area:313}."] = "",

	-- Step 71: Northfold Manor
	-- {area:313} Northfold Manor · {npc:2706} Tor'gan
	-- plural, as words: Bloodstone Amulets = {item:4495} Bloodstone Amulet
	["Head west across the highlands to the north-western edge of {area:313} (29.1,28.4 to 29.3,26.9): Syndicate Highwaymen (30-31) hold the western yards and drop Bloodstone Amulets for {npc:2706}, clear of the rare mob Singer further south-east."] = "",
	-- {item:4495} Bloodstone Amulet
	["{item:4495}, north-west Northfold Manor Syndicate"] = "",

	-- Step 72: Hammerfall: Foul Magics
	-- {npc:2706} Tor'gan · {area:321} Hammerfall
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["Back east along the road to {npc:2706} in {area:321} before clearing the Plains Creepers south of town."] = "",

	-- Step 73: Plains Creepers
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["Plains Creepers"] = "",
	-- {item:278225} Surgical Spidersilk · {npc:12920} Doctor Gregory Victor
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["South of Hammerfall, Plains Creepers (32-33) spin their webs in the grass and drop {item:278225} for {npc:12920}."] = "",
	-- {item:278225} Surgical Spidersilk
	-- plural, as words: Plains Creepers = {npc:2563} Plains Creeper
	["{item:278225}, from Plains Creepers"] = "{item:278225}，由平原狼蛛掉落",

	-- Step 74: Hammerfall: Doctor Gregory Victor
	-- {npc:12920} Doctor Gregory Victor · {area:321} Hammerfall
	["Back north to {npc:12920} at the south gate of {area:321}."] = "",
	-- {npc:12920} Doctor Gregory Victor · {item:278462} Packaged Tonics
	["{npc:12920}: {item:278462} at Go'shek Farm, just south-west of the spiders"] = "",

	-- Step 75: Go'shek Farm
	["Go'shek Farm"] = "戈謝克農場",
	-- {npc:2733} Apothecary Jorell · {item:278462} Packaged Tonics
	["South-west to {npc:2733}'s lab shack at Go'shek Farm: the case of {item:278462} sits inside."] = "",

	-- Step 76: Hammerfall
	-- {npc:12920} Doctor Gregory Victor · {area:321} Hammerfall · {zone:1458} Undercity
	["Back north-east to {npc:12920} at {area:321}'s south gate before flying to the {zone:1458}."] = "",
	-- {npc:12920} Doctor Gregory Victor
	["{npc:12920}, at the south gate"] = "{npc:12920}，在南門",

	-- Step 77: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "飛往{area:1497}",
	-- {area:321} Hammerfall
	["{area:321} flight master"] = "",

	-- Step 78: Master Apothecary Faranell
	-- {npc:2055} Master Apothecary Faranell · {object:36126} Royal Quarter
	["{npc:2055} stands in the Apothecarium, in the {object:36126}."] = "{npc:2055}站在皇家藥劑師協會，位於{object:36126}。",
	-- {quest:513} Elixir of Agony · {item:3388} Lesser Troll's Blood Elixir · {skill:171} Alchemy · {area:287} Hillsbrad
	["Faranell's next {quest:513} needs a {item:3388} ({skill:171}) and the {area:287} coast: leave it."] = "法拉尼爾的下一個任務{quest:513}需要一瓶{item:3388}（{skill:171}），還要去{area:287}海岸：先不要接。",

	-- Step 79: Varimathras
	-- {npc:2425} Varimathras · {object:36126} Royal Quarter
	["{npc:2425} stands beside Sylvanas in the {object:36126}."] = "{npc:2425}站在{object:36126}中希爾瓦娜斯旁邊。",
	-- {npc:2425} Varimathras
	["{npc:2425}: Darthalia's commendation"] = "{npc:2425}：達薩利亞的獎狀",

	-- Step 80: Calder Gray
	-- {npc:270038} Calder Gray · {quest:97985} Thundering Hearts · {area:484} Freewind Post · {area:439} Shimmering Flats
	["{npc:270038} stands in the Apothecarium. His {quest:97985} is for Stormheart, a level 30 elite who walks the canyon east of {area:484}, on the next guide's way to the {area:439}."] = "{npc:270038}站在皇家藥劑師協會。他的{quest:97985}目標是風暴之心，一隻30級精英，在{area:484}東邊的峽谷中走動，就在下一份指南前往{area:439}的路上。",
	-- {npc:270038} Calder Gray · {zone:1458} Undercity
	["{npc:270038}: back to him on the next {zone:1458} stop, at about 38"] = "{npc:270038}：下次約38級到{zone:1458}時再回來找他",

	-- Step 81: Undercity trainers
	-- {zone:1458} Undercity
	["{zone:1458} trainers"] = "{zone:1458}的訓練師",
	-- {zone:1458} Undercity · {object:36070} War Quarter · {object:36073} Rogues' Quarter · {object:36082} Magic Quarter · {npc:260093} Garen Largo
	["Train while you are in the {zone:1458}: the trainers stand in the {object:36070}, the {object:36073} and the {object:36082} (Paladins: {npc:260093})."] = "趁你在{zone:1458}時學習：訓練師都在{object:36070}、{object:36073}和{object:36082}（聖騎士：{npc:260093}）。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to the fields: the Peasants work south of the farmhouses. Careful: A fleeing peasant that reaches the town hall can bring back adds; snares or roots keep them from escaping."] = "回到農田：農民在農舍南邊工作。小心：逃跑的農民如果跑到鎮公所，可能會帶回更多敵人；用緩速或定身可以阻止他們逃跑。",
	-- ["Back to {area:272}"] = "返回{area:272}",
	-- ["Back to {area:272}."] = "返回{area:272}。",
	-- ["Below ground"] = "地下",
	-- ["Boulderfist camp"] = "石拳營地",
	-- ["Daggerspine naga"] = "刺脊納迦",
	-- ["Daggerspine shore"] = "刺脊海岸",
	-- ["Fly from {area:484} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to the Crossroads from there."] = "從{area:484}飛往{area:1638}，在{area:1639}找{npc:3033}訓練，然後從那裡飛往十字路口。",
	-- ["Fly from {area:484} to {area:392}. {npc:5901} camps on the coast a short walk south of the town; fly on to the Crossroads from {area:392}."] = "從{area:484}飛往{area:392}。{npc:5901}在鎮子南邊不遠處的海岸紮營；從{area:392}飛往十字路口。",
	-- ["Follow the road north out of {area:272} into the Alterac foothills. {quest:535} waits by the Syndicate camp; hand him the stout."] = "沿道路從{area:272}向北進入奧特蘭克山麓。{quest:535}在辛迪加營地旁等著；把烈性黑啤酒交給他。",
	-- ["For characters of 29 to 33, but most quests here are level 32-34, a few up to 36: on purpose, for their experience. The Syndicate, {area:279}'s guards and the Boulderfist ogres are 31-35, so pull them one at a time."] = "適合29到33級的角色，但這裡的大多數任務是32-34級，少數高達36級：這是刻意安排的，為了它們的經驗值。辛迪加、{area:279}的守衛和石拳巨魔為31-35級，所以一次拉一隻。",
	-- ["From {area:271} head north past {area:272} and follow the road on into the Alterac foothills. {quest:535} waits by the Syndicate camp. He offers his errand only while you carry {npc:2229}'s Infiltration: hand him the stout at once, and his reward is the Syndicate Missive Krusk wants. A missive from the Syndicate here does the same: with one in your bags the guide passes {quest:535}."] = "從{area:271}往北經過{area:272}，沿著道路一直走進奧特蘭克山麓。{quest:535}在辛迪加營地旁等著。只有你身上帶著{npc:2229}的「秘密潛入」時，他才會給出差事：立刻把酒交給他，他的獎勵就是克魯斯克要的辛迪加信件。從這裡的辛迪加身上拿到的信件也一樣：背包裡有一封，指南就會略過{quest:535}。",
	-- ["Head back south down the road to {area:272}."] = "沿道路往南返回{area:272}。",
	-- ["Head south-west past {area:287} town to the {area:288}. Miners work the tunnels; {npc:2305} (30) and {npc:2450} (29) are deep inside."] = "往西南經過{area:287}鎮，前往{area:288}。礦工在坑道裡工作；{npc:2305}（30級）和{npc:2450}（29級）在深處。",
	-- ["Keep Infiltration in your log: its Syndicate (32-35) are over you now, and the 38-39 guide (Alterac and Arathi) works it on its first {area:272} loop."] = "把「滲透」留在任務日誌裡：辛迪加成員（32-35級）現在比你高，38-39級指南（奧特蘭克和阿拉希）第一次繞回{area:272}時會完成它。",
	-- ["Keep these in your log: their camps are two to four levels over you now, and the 38-39 guide works them on its first {area:272} loop and in {area:321}."] = "把這些留在任務日誌裡：它們的營地現在比你高二到四級，38-39級指南第一次繞回{area:272}時以及在{area:321}會完成它們。",
	-- ["North of Southshore's graveyard"] = "南海鎮墓地北邊",
	-- ["On to {area:287} town, south-west of the yeti caves. The town hall is on the town's west side: {npc:2335} (30) and {npc:2448} are inside with the Town Registry; the Proclamation is pinned up beside it. Councilmen walk the town."] = "接著前往雪人洞穴西南的{area:287}鎮。市政廳在鎮子西側：{npc:2335}（30級）和{npc:2448}在裡面，旁邊是希爾斯布萊德城鎮文件；希爾斯布萊德宣言就貼在它旁邊。希爾斯布萊德議員在鎮上走動。",
	-- ["Only if {quest:535}'s missive didn't come your way: the Syndicate Footpads and Thieves (32-34) around the camps west of the road carry missives too; about one in three drops one. Careful: at 31-32 they are still above you and stand close together, with Wizards (34-35) among them: pull one at a time from the camp's edge."] = "只有在沒拿到{quest:535}的信件時才做：道路西邊營地周圍的辛迪加劫匪和竊賊（32-34級）也帶著信件，約每三隻掉一封。小心：31-32級時他們仍比你高，而且站得很近，其中還有巫師（34-35級）：從營地邊緣一次拉一隻。",
	-- ["Shindigger keg"] = "鐵鏟酒桶",
	-- ["South from {area:272} along the river: Snapjaws (29) sun themselves on its banks all the way down to the hills above {area:271}. Some of them carry {item:3712}."] = "從{area:272}沿著河往南：鉗嘴龜（29級）在河岸上曬太陽，一路延伸到{area:271}上方的山丘。其中一些身上帶有{item:3712}。",
	-- ["South-east of Tarren Mill. Drull and {npc:2238} are chained in the keep's courtyard buildings, and each lock needs its key: {npc:2427} carries the {item:3467} for Drull's, {npc:2428} the {item:3499} for {npc:2238}'s, both in the keep. Kill them first, then open both locks."] = "在塔倫米爾東南。德爾和{npc:2238}被鎖在要塞庭院的建築裡，每把鎖都需要鑰匙：{npc:2427}帶著德爾的{item:3467}，{npc:2428}帶著{npc:2238}的{item:3499}，都在要塞裡。先殺他們，再開啟兩把鎖。",
	-- ["South-east of Tarren Mill. Drull and {npc:2238} are chained in the keep's courtyard buildings: {npc:2427} carries the {item:3467} and {npc:2428} the {item:3499}, both in the keep. Kill them, then open both locks."] = "在塔倫米爾東南方。德盧爾和{npc:2238}被鎖在城堡庭院的建築裡：{npc:2427}帶著{item:3467}，{npc:2428}帶著{item:3499}，兩人都在城堡裡。殺死他們，然後打開兩道鎖。",
	-- ["South-west, the Cave and Ferocious Yetis (30-32) fill the {area:277} in the hills west of {area:272}; about one in sixteen carries the rod. Stay in these caverns: the Mountain and Giant Yetis (32-34) of the cave further north carry it too, but at 29-30 they hit hard and come in pairs."] = "往西南走，洞穴雪人和兇惡的雪人（30-32級）遍布{area:272}西側山中的{area:277}；約每十六隻有一隻帶著魔棒。待在這片洞穴裡：更北邊那個洞穴的山嶺雪人和巨型雪人（32-34級）也帶著魔棒，但29-30級時牠們打得很痛，而且成對出現。",
	-- ["Still short of ten {item:3712}? The Snapjaws line the river east of {area:272}, on your way back from the mine."] = "還沒湊滿十個{item:3712}？鉗嘴龜分布在{area:272}東邊的河邊，就在你從礦坑回來的路上。",
	-- ["Syndicate missives"] = "辛迪加信件",
	-- ["Thaivand's next errand, the flames, sends you among the Mountain and Giant Yetis (32-34) and to Helcular's grave inside {area:271}: leave it."] = "塞萬德的下一個差事「火焰」會讓你去山嶺雪人和巨型雪人（32-34級）之間，還要到{area:271}裡的赫爾庫拉之墓：先別接。",
	-- ["The Syndicate Footpads and Thieves (32-33) around the camps west of the road carry the missives; about one in three drops one."] = "道路西邊營地周圍的辛迪加劫匪和辛迪加竊賊（32-33級）身上帶著信件；約三分之一會掉落。",
	-- ["The keg stands with a few others at the Syndicate camp on the south-east coast of {area:287}."] = "酒桶和其他幾個酒桶放在{area:287}東南海岸的辛迪加營地裡。",
	-- ["The orc stronghold at the eastern end of the road. {npc:2851}, the wind rider master, stands by the gate."] = "位於道路東端的獸人要塞。雙足飛龍管理員{npc:2851}站在大門旁。",
	-- ["The third flame burns in the smaller cave up in the hills north of the caverns.\nCareful: Giant and Mountain Yetis (32-34) stand around the flame, often in pairs, and Frostmaw, a rare yeti (37), roams nearby. At 30-31 they are over your level: pull the yetis one at a time from the cave mouth before you use the Rod, and watch for Frostmaw before you go in."] = "第三團火焰在洞穴群北邊山上的小洞穴裡燃燒。\n小心：巨型雪人和山嶺雪人（32-34級）站在火焰周圍，常常成對出現，稀有雪人霜喉雪人（37級）在附近遊蕩。30-31級時牠們比你等級高：使用魔棒前，先從洞口一次拉一隻雪人，進去前留意霜喉雪人。",
	-- ["The {area:279} crater's eastern rim"] = "{area:279}巨坑的東緣",
	-- ["The {quest:567} poster hangs by the inn; {npc:2216} stands inside it. {npc:2393}, the cook by the inn, wants turtle meat and sells the spices for it."] = "{quest:567}告示掛在旅店旁；{npc:2216}站在旅店裡。旅店旁的廚師{npc:2393}要海龜肉，並販售所需的香料。",
	-- ["Torn Fin beach"] = "碎鰭海灘",
	-- ["Torn Fin murlocs"] = "碎鰭魚人",
	-- ["West across the foothills to {area:287} town: the smithy stands in the middle of it. {npc:2404} and his apprentices work at the forge; the {object:1736} is stacked beside it."] = "往西穿過丘陵前往{area:287}鎮：鐵匠鋪就在鎮中央。{npc:2404}和他的學徒在熔爐旁工作；{object:1736}堆在旁邊。",
	-- ["West across the foothills to {area:287} town: the smithy stands in the middle of it. {npc:2404} and his apprentices work at the forge; the {object:1736} is stacked beside it. {npc:2449} walks by the smithy; {npc:2451} works the field south-east of the town."] = "往西穿過丘陵前往{area:287}鎮：鐵匠鋪就在鎮中央。{npc:2404}和他的學徒在熔爐旁工作；{object:1736}堆在旁邊。{npc:2449}在鐵匠鋪附近走動；{npc:2451}在鎮東南方的田裡工作。",
	-- ["West of Tarren Mill, the Cave and Ferocious Yetis (30-32) fill the {area:277} in the hills; about one in sixteen carries the rod. Stay in these caverns: the Mountain and Giant Yetis (32-34) of the cave further north carry it too, but they hit hard and come in pairs."] = "在塔倫米爾西邊，洞穴雪人和兇惡的雪人（30-32級）遍布山中的{area:277}；約每十六隻有一隻帶著魔棒。待在這片洞穴裡：更北邊那個洞穴的山嶺雪人和巨型雪人（32-34級）也帶著魔棒，但牠們打得很痛，而且成對出現。",
	-- ["West past the hills to the farms east of {area:287} town. {npc:232} works the field by the northern farmhouse, {npc:2403} the one further south-east; Farmhands and Farmers are everywhere.\nCareful: Kirin Tor Guards (55) patrol {area:287}'s fields and roads and attack the Horde: keep an eye out for them and stay out of their way."] = "往西越過山丘，前往{area:287}鎮東邊的農場。{npc:232}在北邊農舍旁的田裡工作，{npc:2403}在更東南邊的那片田裡；雇農和農夫到處都是。\n小心：祈倫托守衛（55級）在{area:287}的田地和道路上巡邏，會攻擊部落：留意牠們，別擋到牠們的路。",
	-- ["With a {item:3388} in your bags, {npc:2055} offers {quest:513} in the Apothecarium; {npc:2216} takes the elixir in {area:272}."] = "背包裡有{item:3388}時，{npc:2055}會在皇家藥劑師協會提供{quest:513}；{npc:2216}在{area:272}收下藥劑。",
	-- ["You missed Darthalia's first errands, from the 22-25 {area:287} guide: they come first now. They are a few levels below you and quick, and they open the rest of the {quest:527} in this guide."] = "你錯過了22-25級{area:287}指南中達薩利亞最早的幾個差事：現在先做這些。它們比你低幾級，很快就能完成，還會開啟本指南中{quest:527}的後續任務。",
	-- ["grind on {npc:2375}"] = "擊殺{npc:2375}練等",
	-- ["{area:272} flight master"] = "{area:272}飛行管理員",
	-- ["{area:484} flight master"] = "{area:484}飛行管理員",
	-- ["{item:3388}: auction house or an alchemist, for {quest:513}."] = "{item:3388}：拍賣場或鍊金術師，用於{quest:513}。",
	-- ["{item:3703}, for {npc:2333}"] = "{item:3703}，給{npc:2333}",
	-- ["{npc:2229} wants his two scouts freed from {area:275} before he trusts you with Infiltration."] = "{npc:2229}要你先把他的兩名斥候從{area:275}救出來，然後才會把「秘密潛入」交給你。",
	-- ["{npc:2229} wants his two scouts freed from {area:275}."] = "{npc:2229}要你把他的兩名斥候從{area:275}救出來。",
	-- ["{npc:2229}, inside: Infiltration, worked on the 38-39 visit (its Syndicate are 32-35)"] = "{npc:2229}，在裡面：「滲透」，在38-39級再來時進行（辛迪加成員是32-35級）",
	-- ["{npc:2410} and {npc:2437} are inside the inn, {npc:2770} just outside it. Their quests are offered from level 30; below it, the 38-39 guide's first {area:272} stop takes them."] = "{npc:2410}和{npc:2437}在旅店裡，{npc:2770}就在旅店外。他們的任務要30級才能接；不到30級的話，38-39級指南第一次到{area:272}時會接。",
	-- ["{npc:2410}'s quests on the next {area:272} stop and Alliance Relations in {zone:1454}, the next guide's first stop, are offered from level 30. Short of 30? The Torn Fin Muckdwellers and Coastrunners (28-30) crowd the coast south of the {area:288}, a short walk: kill them until level 30. Their Oracles (30-31) cast from the shore further east. Or, with a group, run the Excavation Site dungeon (in the {zone:1437}) instead."] = "下次到{area:272}時{npc:2410}的任務，以及下一份指南第一站{zone:1454}的「聯盟關係」，都要30級才能接。還不到30級？碎鰭泥漿魚人和灘行魚人（28-30級）擠滿{area:288}南邊的海岸，走一小段就到：殺到30級為止。牠們的神諭者（30-31級）在更東邊的岸上施法。或者，有小隊的話，改去打挖掘場地城（在{zone:1437}）。",
	-- ["{npc:2429}, in the town: {item:3708}, from the yetis on the way to the town hall"] = "鎮裡的{npc:2429}：{item:3708}，從前往鎮公所路上的雪人身上取得",
	-- ["{npc:2437}, inside: {quest:556}, with the crater on the 38-39 visit"] = "{npc:2437}，在裡面：{quest:556}，38-39級再來時與巨坑一起做",
	-- ["{npc:2770}, outside the inn: the Boulderfist ogres (32-34) on the 38-39 Arathi visit"] = "旅店外的{npc:2770}：石拳巨魔（32-34級），留到38-39級去阿拉希時做",
	-- ["{npc:2792}, by the gate"] = "{npc:2792}，在大門旁",
	-- ["{npc:3428} stands beside the Crossroads flight master. {quest:1145} is offered from level 29; below it, the next guide's {zone:1454} stop takes it."] = "{npc:3428}站在十字路口的飛行管理員旁。{quest:1145}29級起可接；未達等級時，下一份指南的{zone:1454}站會接它。",
	-- ["{quest:96986}: {npc:247126}, inside"] = "{quest:96986}：{npc:247126}，在裡面",
	-- ["{zone:1456} flight master"] = "{zone:1456}飛行管理員",
}
