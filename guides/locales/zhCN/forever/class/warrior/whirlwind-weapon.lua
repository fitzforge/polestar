-- Chinese (simplified) (zhCN): the guide forever/class/warrior/whirlwind-weapon (forever/class/warrior/whirlwind-weapon.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:2458} Berserker Stance · {spell:1680} Whirlwind
	["{spell:2458} at 30 and a {spell:1680} axe, sword or warhammer at 40."] = "30级的{spell:2458}，以及40级的{spell:1680}斧、剑或战锤。",

	-- Step 1: The Islander (Stormwind)
	-- {npc:5479} Wu Shen · {npc:5480} Ilsa Corbin · {object:2100} Old Town · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:5479}, beside {npc:5480} in the warrior trainers' building of {object:2100}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "30级时，{object:2100} 战士训练师建筑内、{npc:5480} 身旁的 {npc:5479} 会派你去 {zone:1413} 的 {area:720} 找 {npc:6236}。",

	-- Step 2: The Islander (Ironforge)
	-- {npc:5113} Kelv Sternhammer · {zone:1455} Ironforge · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:5113}, the warrior trainer of {zone:1455}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "30级时，{zone:1455}的战士训练师{npc:5113}会让你去{zone:1413}的{area:720}找{npc:6236}。",

	-- Step 3: The Islander (Orgrimmar)
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:3354} in the {object:172958} sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "30级时，{object:172958}的{npc:3354}会让你去{zone:1413}的{area:720}找{npc:6236}。",

	-- Step 4: The Islander (Thunder Bluff)
	-- {npc:3041} Torm Ragetotem · {zone:1456} Thunder Bluff · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:3041}, the warrior trainer of {zone:1456}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "30级时，{zone:1456}的战士训练师{npc:3041}会让你去{zone:1413}的{area:720}找{npc:6236}。",

	-- Step 5: The Islander (Undercity)
	-- {npc:4595} Baltus Fowler · {zone:1458} Undercity · {npc:6236} Klannoc Macleod · {area:720} Fray Island · {zone:1413} Barrens
	["At 30, {npc:4595}, a warrior trainer of the {zone:1458}, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "30级时，{zone:1458}的一位战士训练师{npc:4595}会让你去{zone:1413}的{area:720}找{npc:6236}。",

	-- Step 6: Fray Island
	-- {area:392} Ratchet · {area:391} Merchant Coast · {area:720} Fray Island · {npc:6236} Klannoc Macleod
	["Fly to {area:392} and go south along the {area:391}. {area:720} lies offshore to the south-east: wade across on the shallow sand bar; off it the water is deep and fatigue sets in. {npc:6236} stands by the arena."] = "飞往 {area:392}，再沿 {area:391} 南下。{area:720} 是东南近海的岛屿：沿浅水沙洲涉水过去；偏离沙洲后水很深，会开始出现疲劳。{npc:6236} 站在竞技场旁。",

	-- Step 7: The Affray
	-- {npc:6248} Twiggy Flathead · {npc:6238} Big Will · {spell:1160} Demoralizing Shout
	["There are 10 minutes, and the grate in the middle of the crowd starts it: {npc:6248} announces the challengers (level 26-27), who come one at a time, 15-20 seconds apart, and only while you stand near the grate. Off the grate between kills there is time to eat or bandage. Six of them, then {npc:6238} (level 33, not elite) walks out; he stays neutral until attacked. {spell:1160} sends the challengers running and more of them pile in at once. If nothing starts, stepping off and on the grate again, or taking the quest again, restarts it."] = "限时 10 分钟。踩上人群中央的格栅即可开始，{npc:6248} 会宣告挑战者（26-27 级）入场。挑战者每次来 1 名，间隔 15-20 秒，而且只有你站在格栅附近时才会出场。打倒一名后，可以走下格栅，趁间隙吃东西或打绷带。打完 6 名挑战者，{npc:6238}（33 级，非精英）就会出来。你主动攻击前，他会保持中立。{spell:1160} 会让挑战者逃跑，导致更多挑战者同时涌上来。如果挑战没有开始，先走下格栅再踩上去，或重新接任务。",
	["the grate"] = "格栅",

	-- Step 8: Bath'rah the Windwatcher
	-- {npc:6176} Bath'rah the Windwatcher · {area:272} Tarren Mill · {zone:1416} Alterac Mountains · {area:271} Southshore · {quest:1712} Cyclonian · {item:6929} Bath'rah's Parchment · {item:3357} Liferoot · {item:6851} Essence of the Exile
	-- plural, as words: Bloodscalp Tusks = {item:3901} Bloodscalp Tusk
	["{npc:6176} camps by ruins on the east bank of the river that runs past {area:272}, a short walk north-east of the town, just over the border in {zone:1416}; his cauldron stands beside him. Horde: fly to {area:272}. Alliance: fly to {area:271} and go north along the river; {area:272}'s guards are level 42 elites, so keep away from the town. Accepting {quest:1712} gives you {item:6929}, the list of what he needs: 8 {item:3357}, 30 Bloodscalp Tusks and the {item:6851} from his cauldron. The cauldron's {item:6851} is not a quest you take: it never shows in your quest log. Come back with its charms and hand them in at the cauldron."] = "{npc:6176}在流经{area:272}的河流东岸废墟旁扎营，从镇子往东北走不远、刚过边界进入{zone:1416}即可找到；他的大锅就在旁边。部落飞往{area:272}。联盟飞往{area:271}，再沿河向北；{area:272}的守卫是42级精英，远离镇子。接受{quest:1712}可获得{item:6929}，上面列出他需要的材料：8个{item:3357}、30个血顶巨魔的獠牙，以及从大锅取得的{item:6851}。大锅的{item:6851}不是需要接取的任务：它永远不会出现在任务日志中。带着咒符回来，在大锅处交还。",

	-- Step 9: Liferoot
	-- {item:3357} Liferoot · {zone:1437} Wetlands · {zone:1417} Arathi Highlands · {zone:1434} Stranglethorn Vale · {npc:1302} Bernard Gump · {npc:1313} Maria Lumere · {zone:1453} Stormwind · {npc:844} Antonio Perelli · {area:460} Sun Rock Retreat · {zone:1441} Thousand Needles
	["You need 8 {item:3357}. Herbalists pick it by rivers and lakes in the {zone:1437}, {zone:1417} and {zone:1434}; otherwise the auction house. Herb vendors keep only one at a time and restock every two hours: {npc:1302} and {npc:1313} in {zone:1453}, {npc:844} on the road in eastern Elwynn, Jeeda at {area:460} in Stonetalon, Montarr in {zone:1441}. Kurzen Medicine Men in northern Stranglethorn drop one about one kill in twelve."] = "需要8株 {item:3357}。草药师可以在 {zone:1437}、{zone:1417} 和 {zone:1434} 的河流、湖泊旁采集；其他人可在拍卖行购买。草药商人每次只存一株，每两小时补货：{zone:1453} 的 {npc:1302} 和 {npc:1313}、艾尔文森林东部路上的 {npc:844}、石爪山脉 {area:460} 的基达，以及 {zone:1441} 的莫塔尔。荆棘谷北部的库尔森巫医也会掉落，概率约为十二分之一。",

	-- Step 10: Bloodscalp Tusks
	-- plural, as words: Bloodscalp Tusks = {item:3901} Bloodscalp Tusk
	["Bloodscalp Tusks"] = "血顶巨魔的獠牙",
	-- {area:117} Grom'gol Base Camp · {area:123} Bal'lal Ruins
	["You need 30 tusks. Every Bloodscalp troll (level 33-37) of north-west Stranglethorn drops one about one kill in three, so plan on some 80 kills: the camps and ruins north and north-west of {area:117} and around the {area:123} on the coast. They enrage below 30% health and the Warriors disarm; back in 5 minutes."] = "需要 30 根獠牙。荆棘谷西北部的所有血顶巨魔（33-37 级）都有约三分之一的概率掉落一根，预计要杀约 80 只：前往 {area:117} 北边和西北的营地及遗迹，以及海岸 {area:123} 周围。它们在生命值低于 30% 时会狂暴，战士还会缴械；5 分钟刷新。",

	-- Step 11: The exiles of Arathi
	["The exiles of Arathi"] = "阿拉希的流放者",
	-- {area:334} Circle of West Binding · {area:320} Refuge Pointe · {area:336} Circle of Outer Binding · {spell:403} Lightning Bolt · {area:333} Circle of East Binding · {area:321} Hammerfall · {spell:122} Frost Nova
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile · Thundering Exiles = {npc:2762} Thundering Exile · Cresting Exiles = {npc:2761} Cresting Exile
	["The cauldron wants 8 of each charm, 24 in all, and each exile drops its charm about one kill in three, so plan on some 70 kills. All are level 38-39, not elite: the guide waits for level 38 first, and a friend helps. Burning Exiles (fire) by the {area:334} in the north-west, north-west of {area:320}; Thundering Exiles (air) by the {area:336} south-east of {area:320}, casting {spell:403} from 40 yards; Cresting Exiles (water) by the {area:333}, north-west of {area:321}, with {spell:122}. About a dozen of each, back in under 7 minutes. The charms trade and sell on the auction house; using one banishes another kind of exile for a while (Burning on Thundering, Thundering on Cresting, Cresting on Burning)."] = "大锅需要每种咒符各 8 个，总共 24 个；每只流放者掉落对应咒符的概率约为三分之一，因此预计需要击杀约 70 只。它们都是 38-39 级的非精英怪：指南会先等到 38 级，有朋友帮忙会更好。烈焰流放者（火）位于西北部的 {area:334} 旁、{area:320} 西北方；雷霆流放者（风）位于 {area:320} 东南方的 {area:336} 旁，会从 40 码外施放 {spell:403}；水浪流放者（水）位于 {area:321} 西北方的 {area:333} 旁，会使用 {spell:122}。每种约十二只，不到 7 分钟就会刷新。咒符可以交易，也能在拍卖行买卖；使用一种咒符可暂时放逐另一种流放者（烈焰对雷霆、雷霆对水浪、水浪对烈焰）。",
	-- {item:4479} Burning Charm
	-- plural, as words: Burning Exiles = {npc:2760} Burning Exile
	["{item:4479}, from Burning Exiles"] = "{item:4479}，由烈焰流放者掉落",
	-- {item:4480} Thundering Charm
	-- plural, as words: Thundering Exiles = {npc:2762} Thundering Exile
	["{item:4480}, from Thundering Exiles"] = "{item:4480}，由雷霆流放者掉落",
	-- {item:4481} Cresting Charm
	-- plural, as words: Cresting Exiles = {npc:2761} Cresting Exile
	["{item:4481}, from Cresting Exiles"] = "{item:4481}，由水浪流放者掉落",

	-- Step 12: Essence of the Exile
	-- {object:89931} Bath'rah's Cauldron · {quest:1712} Cyclonian · {quest:1714} Essence of the Exile
	["Click {object:89931} with the 24 charms in your bags and {quest:1712} in your log. Its window asks for the charms straight away, with nothing to accept: Continue, then Complete, and it hands you the {quest:1714}."] = "背包里带着 24 个咒符、任务日志中有{quest:1712}时，点击{object:89931}。它的窗口会直接索要咒符，没有需要接受的任务：先点“继续”，再点“完成任务”，它就会给你{quest:1714}。",
	-- {quest:1714} Essence of the Exile · {npc:6176} Bath'rah the Windwatcher
	["{quest:1714}, from the cauldron by {npc:6176}"] = "{quest:1714}，从 {npc:6176} 旁的锅中获得",

	-- Step 13: The Summoning
	-- {npc:6176} Bath'rah the Windwatcher · {quest:1713} The Summoning · {quest:1712} Cyclonian · {item:6052} Nature Protection Potion · {spell:10101} Knock Away · {item:6894} Whirlwind Heart
	["Back to {npc:6176}. Accepting {quest:1713} starts his ritual, and {quest:1712} appears just north of his camp. {quest:1712} is elite (level 40): grouping up is encouraged; it needs a group of two or three around level 40. It deals nature damage (a {item:6052} soaks it), whirls, and {spell:10101} throws you far while it heals itself as you run back: fight with your back to a slope or rock. The {item:6894} always drops. If the fight fails {npc:6176} stops answering: abandon {quest:1713} and take it again for a new summon; the earlier items are not needed again."] = "回到 {npc:6176} 处。接受 {quest:1713} 后他就会开始仪式，{quest:1712} 会出现在营地正北方。{quest:1712} 是40级精英：建议组队，需要两到三名40级左右的玩家。它会造成自然伤害（可以用 {item:6052} 吸收）、旋转攻击，并用 {spell:10101} 将你击飞很远；当你跑回来时，它会自行治疗：战斗时背靠山坡或岩石。{item:6894} 必定掉落。如果失败，{npc:6176} 就不再回应：放弃 {quest:1713} 再重接，即可重新召唤；不需要再次收集之前的物品。",
	-- {item:6894} Whirlwind Heart · {quest:1712} Cyclonian
	["{item:6894}, from {quest:1712}"] = "{item:6894}，来自{quest:1712}",
	-- {npc:6176} Bath'rah the Windwatcher · {item:6975} Whirlwind Axe
	["{npc:6176}: {item:6975}, Sword or Warhammer"] = "{npc:6176}：{item:6975}、剑或战锤",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At 30, {npc:5479} in {object:2100}, beside the Pig and Whistle, sends you to {npc:6236} on {area:720} in the {zone:1413}."] = "30级时，{object:2100}酒馆旁的{npc:5479}会让你去{zone:1413}的{area:720}找{npc:6236}。",
	-- ["Defeat the challengers and {npc:6238}"] = "击败挑战者和{npc:6238}",
	-- ["Put the 24 charms into {object:89931}: it hands you the {quest:1714}."] = "把24个咒符放入{object:89931}：它会给你{quest:1714}。",
	-- ["Ride south along the coast from {area:392} to {area:720}. {npc:6236} stands by the arena: step on the grate to start the fight; the challengers come one at a time, then {npc:6238} (33)."] = "从{area:392}沿海岸向南骑到{area:720}。{npc:6236}站在竞技场旁：踩上格栅开始战斗；挑战者一个接一个上场，最后是{npc:6238}（33级）。",
	-- ["The Bloodscalp trolls hold the north-west of {zone:1434}; they drop the {item:3901}."] = "血顶巨魔占据着{zone:1434}西北部；他们掉落{item:3901}。",
	-- ["The cauldron wants 8 of each charm, 24 in all, and each exile drops its charm about one kill in three, so plan on some 70 kills. All are level 38-39, not elite, and hit hard at 30-33: bring a friend or come at 35 or more. Burning Exiles (fire) by the {area:334} in the north-west, north-west of {area:320}; Thundering Exiles (air) by the {area:336} south-east of {area:320}, casting {spell:403} from 40 yards; Cresting Exiles (water) by the {area:333}, north-west of {area:321}, with {spell:122}. About a dozen of each, back in under 7 minutes. The charms trade and sell on the auction house; using one banishes another kind of exile for a while (Burning on Thundering, Thundering on Cresting, Cresting on Burning)."] = "大锅需要每种咒符各 8 个，总共 24 个；每只流放者掉落对应咒符的概率约为三分之一，因此预计需要击杀约 70 只。它们都是 38-39 级的非精英怪，但对 30-33 级玩家伤害很高：带朋友来，或等到 35 级及以上。烈焰流放者（火）位于西北部的 {area:334} 旁、{area:320} 西北方；雷霆流放者（风）位于 {area:320} 东南方的 {area:336} 旁，会从 40 码外施放 {spell:403}；水浪流放者（水）位于 {area:321} 西北方的 {area:333} 旁，会使用 {spell:122}。每种约十二只，不到 7 分钟就会刷新。咒符可以交易，也能在拍卖行买卖；使用一种咒符可暂时放逐另一种流放者（烈焰对雷霆、雷霆对水浪、水浪对烈焰）。",
	-- ["The cauldron wants 8 of each charm, 24 in all, and each exile drops its charm about one kill in three, so plan on some 70 kills. All are level 38-39, not elite: the guide waits for level 37 first, and a friend helps. Burning Exiles (fire) by the {area:334} in the north-west, north-west of {area:320}; Thundering Exiles (air) by the {area:336} south-east of {area:320}, casting {spell:403} from 40 yards; Cresting Exiles (water) by the {area:333}, north-west of {area:321}, with {spell:122}. About a dozen of each, back in under 7 minutes. The charms trade and sell on the auction house; using one banishes another kind of exile for a while (Burning on Thundering, Thundering on Cresting, Cresting on Burning)."] = "大锅需要每种咒符各 8 个，总共 24 个；每只流放者掉落对应咒符的概率约为三分之一，因此预计需要击杀约 70 只。它们都是 38-39 级的非精英怪：指南会先等到 37 级，有朋友帮忙会更好。烈焰流放者（火）位于西北部的 {area:334} 旁、{area:320} 西北方；雷霆流放者（风）位于 {area:320} 东南方的 {area:336} 旁，会从 40 码外施放 {spell:403}；水浪流放者（水）位于 {area:321} 西北方的 {area:333} 旁，会使用 {spell:122}。每种约十二只，不到 7 分钟就会刷新。咒符可以交易，也能在拍卖行买卖；使用一种咒符可暂时放逐另一种流放者（烈焰对雷霆、雷霆对水浪、水浪对烈焰）。",
	-- ["Three kinds of elemental exiles roam {zone:1417}: Burning Exiles in the north-west, Thundering Exiles in the middle, Cresting Exiles in the north-east. Each drops its charm."] = "{zone:1417}有三种元素流放者：西北部的{npc:2760}、中部的{npc:2762}、东北部的{npc:2761}。每种都掉落各自的护符。",
	-- ["You have 10 minutes. Eat and drink to full, then step onto the grate in the middle of the crowd: {npc:6248} announces the challengers (level 26-27), who come one at a time, 15-20 seconds apart, and only while you stand near the grate. After each kill, step off the grate to eat or bandage; step back on when ready for the next. Six of them, then {npc:6238} (level 33, not elite) walks out; he stays neutral until you attack him, so bandage or eat first. Do not use {spell:1160}: it sends the challengers running and more of them pile in at once. If nothing starts, step off and on the grate again, or abandon the quest and take it again."] = "你有10分钟。先吃喝回满，再站到人群中央的栅格上：{npc:6248} 会宣布挑战者入场（26—27级），每次一名，间隔15—20秒，而且只有你站在栅格附近时才会出场。每杀一名，先走下栅格吃东西或打绷带；准备好迎接下一名再站回去。一共六名，之后 {npc:6238}（33级，非精英）会走出来；在你主动攻击前他会保持中立，因此先吃东西或打绷带。不要用 {spell:1160}：它会让挑战者逃跑，导致更多挑战者同时涌入。如果没有开始，先离开栅格再站上去，或放弃任务后重新接受。",
	-- ["{item:3357}: {skill:182}, or the auction house"] = "{item:3357}：{skill:182}，或拍卖行",
	-- ["{item:4479} from the Burning Exiles"] = "{item:4479}，来自{npc:2760}",
	-- ["{item:4480} from the Thundering Exiles"] = "{item:4480}，来自{npc:2762}",
	-- ["{item:4481} from the Cresting Exiles"] = "{item:4481}，来自{npc:2761}",
	-- ["{item:6894} from {quest:1712}"] = "{item:6894}，来自{quest:1712}",
	-- ["{npc:6176} camps by ruins on the east bank of the river that runs past {area:272}, a short walk north-east of the town, just over the border in {zone:1416}; his cauldron stands beside him. Horde: fly to {area:272}. Alliance: fly to {area:271} and go north along the river; {area:272}'s guards are level 42 elites, so keep away from the town. Accepting {quest:1712} gives you {item:6929}, the list of what he needs: 8 {item:3357}, 30 Bloodscalp Tusks and the {quest:1714} from his cauldron. Click the cauldron for that quest."] = "{npc:6176}在流经{area:272}的河流东岸废墟旁扎营，从镇子往东北走不远、刚过边界进入{zone:1416}即可找到；他的大锅就在旁边。部落飞往{area:272}。联盟飞往{area:271}，再沿河向北；{area:272}的守卫是42级精英，远离镇子。接受{quest:1712}可获得{item:6929}，上面列出他需要的材料：8个{item:3357}、30个血顶巨魔的獠牙，以及从大锅取得的{quest:1714}。点击大锅接受该任务。",
	-- ["{npc:6176} camps in the south-east of {zone:1416}, above {zone:1424}; his cauldron stands beside him. He asks for a {item:3357}, a {item:3901} and the {quest:1714}, which his cauldron brews from three charms."] = "{npc:6176}在{zone:1416}东南部、{zone:1424}上方扎营；他的大锅就在旁边。他要一个{item:3357}、一个{item:3901}和{quest:1714}，后者由他的大锅用三个护符熬制。",
	-- ["{quest:1712} waits just north of {npc:6176}'s camp and carries the {item:6894}. {quest:1712} is elite: grouping up is advised."] = "{quest:1712}在{npc:6176}营地北边不远处等候，身上带着{item:6894}。{quest:1712}是精英：建议组队。",
}
