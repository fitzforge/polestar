-- Chinese (simplified) (zhCN): the guide forever/horde/02-the-barrens (forever/horde/02-the-barrens.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Razor Hill
	-- {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:814} Southfury River · {area:362} Razor Hill · {npc:3336} Takrin Pathseeker · {npc:3142} Orgnil Soulscar
	["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}. Before it turns west to the {area:814} bridge, step east into {area:362}: {npc:3336} stands on the west side of town, {npc:3142} in the middle."] = "从正门离开{zone:1454}，沿路向南穿过{zone:1411}。在道路向西拐往{area:814}上的桥之前，向东进入{area:362}。{npc:3336}在镇西边，{npc:3142}在镇中央。",
	-- {npc:3336} Takrin Pathseeker · {npc:3337} Kargal Battlescar · {area:379} Far Watch Post
	["{npc:3336}: {npc:3337} at {area:379}, on the way"] = "{npc:3336}：顺路到{area:379}找{npc:3337}",

	-- Step 2: Orgnil Soulscar
	-- {npc:3142} Orgnil Soulscar · {area:362} Razor Hill
	["{npc:3142} stands in the middle of {area:362}."] = "{npc:3142}站在{area:362}中央。",
	-- {npc:3142} Orgnil Soulscar · {quest:99051} Threat from Below · {zone:1411} Durotar
	["{npc:3142}: {quest:99051}, from {zone:1411}'s naga beach"] = "{npc:3142}：交{quest:99051}，任务目标在{zone:1411}的娜迦海滩",

	-- Step 4: Uzzek
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth
	["{npc:5810} stands at {area:379} with {npc:3337} and {quest:809}."] = "{npc:5810}和{npc:3337}、{quest:809}一起站在{area:379}。",

	-- Step 5: Far Watch Post
	-- {area:814} Southfury River · {area:379} Far Watch Post · {zone:1413} The Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {npc:5810} Uzzek · {quest:924} The Demon Seed · {item:4986} Flawed Power Stone · {object:3525} Altar of Fire
	["Back west to the road and over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together. Orcs and Trolls: after taking {quest:924} from {quest:809}, grab a {item:4986} beside him (30-minute timer) for the {object:3525} north of the Crossroads."] = "",
	-- {quest:809} Ak'Zeloth · {npc:3337} Kargal Battlescar · {npc:3216} Neeru Fireblade · {zone:1454} Orgrimmar
	["{quest:809}, beside {npc:3337}: from {npc:3216} in {zone:1454}"] = "{quest:809}，在{npc:3337}旁边：来自{zone:1454}的{npc:3216}",
	-- {quest:809} Ak'Zeloth · {item:4986} Flawed Power Stone
	["{quest:809}: grab a {item:4986} beside him"] = "",

	-- Step 6: Far Watch Post
	-- {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:814} Southfury River · {npc:5810} Uzzek · {area:379} Far Watch Post
	["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}, then west over the {area:814} bridge: {npc:5810} stands at {area:379} just above it, on the road to the Crossroads."] = "从正门离开{zone:1454}，沿路向南穿过{zone:1411}，再向西过{area:814}上的桥：{npc:5810}就站在桥上方的{area:379}，在前往十字路口的路上。",

	-- Step 7: Far Watch Post
	-- {npc:5810} Uzzek · {area:379} Far Watch Post · {area:814} Southfury River
	["{npc:5810} stands at {area:379}, just above the {area:814} bridge."] = "{npc:5810}站在{area:379}，就在{area:814}的桥上方。",

	-- Step 8: The Crossroads
	-- {area:379} Far Watch Post · {npc:3489} Zargh · {npc:3338} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3615} Devrak · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger
	["You arrive from {area:379}. {npc:3489} and {npc:3338} stand by the inn, Helbrim and {npc:3464} by the north gate; {npc:3615}, {npc:3429} and {npc:3449} on the tower platform."] = "你从{area:379}过来。{npc:3489}和{npc:3338}站在旅店旁，赫布瑞姆和{npc:3464}在北门边；{npc:3615}、{npc:3429}和{npc:3449}在塔楼平台上。",
	-- {npc:3390} Apothecary Helbrim · {quest:1358} Sample for Helbrim
	["{npc:3390}: {quest:1358}, from Zinge"] = "{npc:3390}：{quest:1358}，由金格交给你的任务",
	-- {npc:3615} Devrak
	["{npc:3615}, on the tower"] = "{npc:3615}，在塔楼上",
	-- {npc:3449} Darsok Swiftdagger · {area:383} Dry Hills
	["{npc:3449}: the harpies come later, in the {area:383}"] = "{npc:3449}：鹰身人稍后再打，在{area:383}",

	-- Step 9: Thork
	-- {npc:3429} Thork
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:3429}'s supply crates lie in the Razormane camp's north-east, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone."] = "这些是精英怪物：鼓励组队，找人一起做。{npc:3429}的补给箱在钢鬃营地东北部，在食肉者和狂战士（18-19，精英）中间：需要3人队伍。如果你是单人，就跳过。",
	-- {npc:3429} Thork
	["{npc:3429}, on the tower"] = "{npc:3429}，在塔上",

	-- Step 10: The Demon Seed
	-- {area:384} Dreadmist Peak · {item:4986} Flawed Power Stone · {object:3525} Altar of Fire · {object:3524} Demon Seed (no name in this language: may be words)
	["Head north from the Crossroads up onto {area:384} while your {item:4986} is active: fight through the Burning Blade cultists (10-14) to the {object:3525} at the top and destroy the {object:3524}."] = "",
	-- {object:3525} Altar of Fire · {area:384} Dreadmist Peak
	["{object:3525}, on {area:384}"] = "",

	-- Step 11: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze · {area:392} Ratchet
	["{npc:5878} camps beside the road east toward {area:392}."] = "{npc:5878}在向东通往{area:392}的路旁扎营。",

	-- Step 12: Razormane camp
	["Razormane camp"] = "钢鬃营地",
	-- {object:58369} Stolen Iron Chest · {item:5026} Fire Tar
	["The Razormane camp lies east of the Crossroads. Warriors: the {object:58369} stands in the camp. Shamans: the quilboar drop the {item:5026}.\nCareful: The chest stands next to a broken wagon, guarded by a pair of Razormanes, including hunters that can pull more quilboar into the fight."] = "钢鬃营地在十字路口东边。战士：{object:58369}在营地里。萨满祭司：野猪人掉落{item:5026}。\n小心：箱子在一辆破马车旁，由两个钢鬃野猪人看守，其中的猎手可能把更多野猪人引入战斗。",

	-- Step 13: Razormane camp: Thork's quilboar
	-- {npc:3429} Thork
	["Razormane camp: {npc:3429}'s quilboar"] = "钢鬃营地：{npc:3429}的野猪人",
	-- {npc:3429} Thork
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["While you are in the camp: {npc:3429}'s Water Seekers and Thornweavers in its western half, the Hunters in the middle, and, if you took his supplies with a group, the supply crates at its eastern end.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "你在营地里时：{npc:3429}要的觅水者和织棘者在西半边，猎手在中间；如果你和队伍接了他的补给任务，补给箱在东端。\n小心：钢鬃食肉者和狂战士（18-19）是精英；它们站在营地东北部的补给箱旁：把野猪人一只只拉离它们。",

	-- Step 14: Thork's supply crates
	-- {npc:3429} Thork
	["{npc:3429}'s supply crates"] = "{npc:3429}的补给箱",
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["With your group: the supply crates sit at the camp's eastern end. Careful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand beside the crates."] = "和你的队伍一起：补给箱在营地东端。小心：钢鬃食肉者（{npc:267308}）和狂战士（18-19）是精英；它们站在箱子旁边。",

	-- Step 15: Far Watch Post: The Demon Seed
	-- {quest:924} The Demon Seed · {npc:3521} Ak'Zeloth · {area:379} Far Watch Post
	["Just east of the Razormane camp, hand {quest:924} back to {npc:3521} at {area:379}."] = "",

	-- Step 17: Telf Joolam
	-- {npc:5900} Telf Joolam · {item:6636} Fire Sapta · {npc:5893} Minor Manifestation of Fire · {item:6655} Glowing Ember
	["{npc:5900}'s shrine is back east over the bridge and up the trail, and he makes {item:6636} from the tar and pouch. The Sapta shows the {npc:5893} by the brazier next to him, and its {item:6655} goes into the brazier."] = "原路向东过桥，再沿小路上去，就是 {npc:5900} 的神龛。他会用火焰焦油和试剂袋制成 {item:6636}。喝下灵契，就能看见他身旁火盆边的 {npc:5893}。把它掉落的 {item:6655} 放进火盆。",

	-- Step 19: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {npc:2523} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:5907}: {npc:2523}, your {item:5176} and the {item:263412}"] = "{npc:5907}：{npc:2523}、你的{item:5176}和{item:263412}",

	-- Step 21: The Crossroads
	-- {area:380} The Crossroads · {npc:3338} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3615} Devrak · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:3448} Tonga Runetotem
	["{area:380} is your base for this guide. Everyone you need stands within a few steps of the inn: {npc:3338} by the inn, Helbrim and {npc:3464} by the north gate, then up the tower to {npc:3615}, the wind rider master, {npc:3429} and {npc:3449}, and {npc:3448} at the south gate on the way out."] = "{area:380}是本指南的大本营。要找的人都在旅店几步之内：{npc:3338}在旅店旁，赫布瑞姆和{npc:3464}在北门旁，然后上塔找双足飞龙管理员{npc:3615}、{npc:3429}和{npc:3449}，出门时再找南门的{npc:3448}。",
	-- {quest:860} Sergra Darkthorn · {quest:842} Crossroads Conscription · {area:379} Far Watch Post
	["{quest:860}: {quest:842}, from {area:379}"] = "{quest:860}：交在{area:379}接的{quest:842}",
	-- {npc:3429} Thork
	["{npc:3429}, at the top of the tower"] = "{npc:3429}，在塔顶",

	-- Step 23: Raptor Heads as you go
	-- plural, as words: Raptor Heads = {item:5062} Raptor Head
	["Raptor Heads as you go"] = "顺路收集迅猛龙头",
	-- plural, as words: Sunscale Screechers = {npc:3255} Sunscale Screecher
	["Sunscale raptors roam the plains north and east of the Crossroads, and about three in four drop a head: kill the ones you pass on the way. Careful: Sunscale Screechers call nearby allies within 30 yd once below 30% health."] = "赤鳞迅猛龙在十字路口北边和东边的平原上游荡，大约每四只中有三只掉落头颅：沿途遇到就击杀。小心：赤鳞尖啸龙生命值低于30%时，会呼叫30码内的同伴。",

	-- Step 24: Plainstrider Beaks as you go
	-- plural, as words: Plainstrider Beaks = {item:5087} Plainstrider Beak
	["Plainstrider Beaks as you go"] = "顺路收集陆行鸟的喙",
	-- {zone:1413} The Barrens
	["Plainstriders roam the plains all over the {zone:1413}, and about one in four drops a beak: kill the ones you pass on the way."] = "平原陆行鸟遍布{zone:1413}的平原，大约四只中有一只掉落喙：杀掉沿途遇到的。",

	-- Step 25: Razormane camp
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates (with a group only) sit at its eastern end.\nPlainstriders here count toward the beaks.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "营地里，觅水者和织棘者占据西半边，猎手在中间；补给箱（仅限组队）在东端。\n这里的平原陆行鸟也算在鸟喙里。\n小心：钢鬃食肉者和狂战士（18-19）是精英；它们站在营地东北部的补给箱旁：把野猪人一只只拉离它们。",

	-- Step 27: Finish the Plainstrider Beaks
	-- plural, as words: Plainstrider Beaks = {item:5087} Plainstrider Beak
	["Finish the Plainstrider Beaks"] = "收集完陆行鸟的喙",
	["Still short of seven? Plainstriders are thickest on the plains north of the Crossroads, along the road north."] = "还不够七个？十字路口北边、沿北向道路的平原上陆行鸟最多。",

	-- Step 30: Thork
	-- {npc:3438} Kreenig Snarlsnout
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:3438} and the Geomancers and Defenders of The Disruption Ends stand in the camp's eastern half, among the Flesheaters and Berserkers (18-19, elite): it needs a group of 3. Skip it if you are alone."] = "这些是精英怪物：鼓励组队，找人一起做。{npc:3438}以及动乱之末的地卜师和防御者站在营地东半边，在食肉者和狂战士（18-19，精英）中间：需要3人队伍。如果你是单人，就跳过。",

	-- Step 31: The Zhevra
	-- {area:392} Ratchet
	-- plural, as words: Zhevra Runners = {npc:3242} Zhevra Runner
	["Zhevra Runners graze along the road east toward {area:392}: take their hooves on the way out."] = "快步斑马在向东通往{area:392}的路边吃草：出发时顺路收集它们的蹄子。",

	-- Step 32: Ratchet
	-- {area:392} Ratchet · {npc:3391} Gazlowe · {npc:7161} Wrenix the Wretched · {npc:3442} Sputtervalve · {npc:16227} Bragok · {npc:3446} Mebok Mizzyrix · {quest:1492} Wharfmaster Dizzywig
	["Follow the road south-east to {area:392} on the coast: {npc:3391} and {npc:7161} at the north end of town, {npc:3442} and {npc:16227}, {npc:3446} and the WANTED poster, then {quest:1492} on the dock on the way out south."] = "沿路向东南前往海边的{area:392}。先在镇北端找{npc:3391}和{npc:7161}，再找{npc:3442}和{npc:16227}，然后找{npc:3446}和通缉告示。最后往南离开时，在码头找{quest:1492}。",
	-- {npc:3391} Gazlowe
	["{npc:3391}, upstairs"] = "{npc:3391}：在楼上",
	-- {npc:3442} Sputtervalve · {area:382} Sludge Fen
	["{npc:3442}: the console is in the {area:382}, later"] = "{npc:3442}：控制台在{area:382}，稍后",
	-- {npc:16227} Bragok · {npc:3442} Sputtervalve
	["{npc:16227}, beside {npc:3442}"] = "{npc:16227}，在{npc:3442}旁边",
	-- {npc:3446} Mebok Mizzyrix · {area:392} Ratchet
	["{npc:3446}, beside the WANTED poster: the Sunscale raptors come on the next {area:392} stop, at 18"] = "{npc:3446}在通缉告示旁。赤鳞迅猛龙的任务留到18级，再回{area:392}时做",
	-- {npc:3467} Baron Longshore · {area:392} Ratchet
	["The WANTED poster: {npc:3467} comes on the next {area:392} stop too"] = "通缉告示：{npc:3467}也留到下次来{area:392}时再打",
	-- {quest:1492} Wharfmaster Dizzywig
	["{quest:1492}, on the dock"] = "{quest:1492}，在码头上",
	-- {quest:1492} Wharfmaster Dizzywig · {area:381} Boulder Lode Mine
	["{quest:1492}: the emerald comes from the {area:381}, later"] = "{quest:1492}：翡翠来自{area:381}，稍后再做",
	-- {npc:3446} Mebok Mizzyrix · {quest:865} Raptor Horns · {npc:3467} Baron Longshore · {area:392} Ratchet
	["Keep {npc:3446}'s {quest:865} and {npc:3467} for the next {area:392} stop, at 18: Scytheclaws you meet on the plains before then drop the horns too."] = "{npc:3446}的{quest:865}和{npc:3467}留到下一次来{area:392}时（18级）再做：在此之前平原上遇到的镰爪龙也会掉落龙角。",

	-- Step 33: The Barrens: kill these as you meet them
	-- {zone:1413} The Barrens
	["{zone:1413}: kill these as you meet them"] = "{zone:1413}：沿途遇到就击杀",
	-- {area:392} Ratchet · {npc:3467} Baron Longshore
	["The pirates camp on the beach south of {area:392}: the piles of complicated parts lie in the sand among them. {npc:3467} (16) stands at the camp's southern end: leave him for the next {area:392} stop."] = "海盗在{area:392}南边的海滩上扎营：复杂零件堆散落在营地间的沙地上。{npc:3467}（16级）站在营地最南端：留到下一次来{area:392}时再打。",

	-- Step 34: Ratchet
	-- {npc:3391} Gazlowe · {area:392} Ratchet
	["{npc:3391}: the crates lie at the south end of the beach camp, on the next {area:392} stop at 18"] = "{npc:3391}：箱子在海滩营地南端，下一次来{area:392}时（18级）再拿",

	-- Step 35: Fly to Crossroads
	["Fly to Crossroads"] = "飞往十字路口",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392}的飞行管理员",

	-- Step 37: Gur'ak
	-- {npc:267310} Gur'ak · {quest:97003} Chol'aruk the Ravener · {npc:267307} Chol'aruk · {area:1699} Thorn Hill · {npc:3438} Kreenig Snarlsnout
	["{npc:267310} stands on the north-east side of the Crossroads. {quest:97003} is a group quest: {npc:267307} is a level 20 elite boar in the Razormane's {area:1699} cave, east of the town, where the route goes back for {npc:3438} later."] = "{npc:267310}站在十字路口的东北侧。{quest:97003}是组队任务：{npc:267307}是一头20级精英野猪，在镇子东边钢鬃的{area:1699}洞穴里，路线稍后会为{npc:3438}回到那里。",

	-- Step 38: Regthar Deathgate
	-- {npc:3389} Regthar Deathgate
	["West to {npc:3389}'s watch post on the Kolkar border."] = "向西前往{npc:3389}位于科卡尔边界的哨所。",

	-- Step 39: The Barrens: kill these as you meet them
	-- {npc:3389} Regthar Deathgate · {npc:3394} Barak Kodobane · {quest:4021} Counterattack! · {npc:9456} Warlord Krom'zar
	-- plural, as words: Laden Mushrooms = {object:3640} Laden Mushroom · Kolkar Invaders = {npc:9524} Kolkar Invader
	["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers. {npc:3394} stands in the Kolkar camp west of the pools.\nCareful: the Kolkar stand in packs around their camp west of the pools, and the Stormers cast from range: pull them one at a time from the edge. When anyone starts {npc:3389}'s {quest:4021}, Kolkar Invaders (16-17) and {npc:9456} (20, elite) charge his watch post: keep away from it until the attack is over."] = "水池就在{npc:3389}以北。走进水里探索它们；赫布瑞姆要的饱满的蘑菇（{object:3640}）长在周围。经过的每个科卡尔都杀掉，收集护腕。{npc:3394}站在水池以西的科卡尔营地里。\n小心：科卡尔成群站在水池以西的营地周围，风暴召唤者会远程施法：从边缘一次拉一只。当有人开始{npc:3389}的{quest:4021}时，科卡尔入侵者（{npc:9524}，16-17）和{npc:9456}（20，精英）会冲向他的哨所：攻击结束前离远点。",

	-- Step 40: Regthar Deathgate
	-- {npc:3389} Regthar Deathgate · {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis
	["{npc:3389}: {npc:3395} comes out when you kill the Kolkar at the {area:388}, later"] = "{npc:3389}：在{area:388}击杀科卡尔时{npc:3395}会出现，稍后再做",

	-- Step 41: Dry Hills
	-- {area:383} Dry Hills · {npc:3389} Regthar Deathgate
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler · Witchwing Ambushers = {npc:3279} Witchwing Ambusher
	["West to the {area:383}. Any Witchwing harpy drops a talon: keep to the eastern slopes, where the Witchwing Harpies and Roguefeathers (14-15) nest; the Slayers and Windcallers (16-17) hold the western hills. Savannah Prowlers hunt the plains between {npc:3389} and the hills: take their claws on the way.\nCareful: There are 2 Witchwing Ambushers (level 17-18). They stay stealthed with Sneak while out of combat."] = "向西前往{area:383}。任何巫翼鹰身人都会掉落爪子：待在东侧山坡，巫翼鹰身人和巫翼淫妇（14-15级）在那里筑巢；西边山丘是杀手和唤风者（16-17级）。草原徘徊者在{npc:3389}和山丘之间的平原上狩猎：顺路收集它们的爪子。\n注意：有2个巫翼伏击者（等级17-18）。它们脱离战斗时保持潜行。",

	-- Step 42: Samophlange
	-- {object:4141} Control Console · {area:382} Sludge Fen · {item:5089} Console Key · {npc:3471} Tinkerer Sniggles
	["The {object:4141} stands at the Venture Co. research site west of the {area:382}. Close the three valves around the drill, use the console again, then take the {item:5089} from {npc:3471} beside it.\nCareful: Several guards stand within aggro range of the valves, respawn in under about 3 minutes, and run at low health to bring back help; nearby mobs also join if you use a valve while they are close."] = "{object:4141} 位于 {area:382} 西侧的风险投资公司研究场。关闭钻机周围的三个阀门，再次使用控制台，然后从旁边的 {npc:3471} 处取得 {item:5089}。\n小心：有几名守卫处于阀门的引怪范围内，它们约不到 3 分钟就会刷新，生命值低时会逃跑并带回援兵；在附近怪物靠近时使用阀门，也会使它们加入战斗。",
	["Inside"] = "在里面",
	-- {npc:3442} Sputtervalve · {area:392} Ratchet
	["{npc:3442} in {area:392}: on the next {area:392} stop"] = "{area:392}的{npc:3442}：下次到{area:392}时再做",

	-- Step 43: The Disruption Ends
	-- {npc:3438} Kreenig Snarlsnout · {npc:267307} Chol'aruk · {area:1699} Thorn Hill
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["Back to the Razormane camp. Geomancers and Defenders hold its eastern half; {npc:3438} walks among them. Careful: Razormane Flesheaters and Berserkers (18-19) are elites in the camp's north-east, near {npc:3438} and the supply crates, and {npc:267307} (20, elite) lies in the cave under {area:1699} beside them: pull {npc:3438} and the quilboar away from them one at a time, and leave the cave alone unless you are in a group."] = "回到钢鬃营地。钢鬃地卜师和钢鬃防御者占据营地东半部；{npc:3438}在它们之间走动。小心：钢鬃食肉者和钢鬃狂战士（18-19级）是精英，位于营地东北部、{npc:3438}和补给箱附近，旁边{area:1699}下方的洞穴里还有{npc:267307}（20级，精英）：把{npc:3438}和野猪人一只一只地从它们身边引开，除非组队，否则别碰那个洞穴。",

	-- Step 44: Chol'aruk
	-- {npc:267307} Chol'aruk · {area:1699} Thorn Hill
	-- plural, as words: Razormane Flesheaters = {npc:267308} Razormane Flesheater
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:267307} (level 20 elite) needs a group of 3 and sits deep in the cave under {area:1699}, past the Razormane Flesheaters and Berserkers (18-19, elite). Skip it if you are alone."] = "这些是精英敌人，建议寻找其他玩家组队完成。{npc:267307}（20级精英）需要3人小队，它待在{area:1699}下方洞穴深处，要经过钢鬃食肉者和钢鬃狂暴者（18-19级，精英）。如果你是单人，就跳过。",

	-- Step 45: The Crossroads
	-- {npc:3338} Sergra Darkthorn · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:3432} Mankrik · {npc:3448} Tonga Runetotem · {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis · {area:383} Dry Hills · {quest:853} Apothecary Zamah · {zone:1456} Thunder Bluff
	["{npc:3338} by the inn first, then Helbrim by the north gate, {npc:3429} and {npc:3449} on the tower platform, {npc:3432} by the inn, and {npc:3448} at the south gate last. His seed test waits for the {npc:3395} pass at the {area:388}: go straight on north-west to the {area:383}. After the spores Helbrim offers {quest:853}, a delivery to {zone:1456} within 45 minutes: this route doesn't go there, so leave it (Druids take it on the next Crossroads stop, right before their flight to {zone:1456})."] = "先找旅店旁的{npc:3338}，然后是北门旁的赫布瑞姆、塔楼平台上的{npc:3429}和{npc:3449}、旅店旁的{npc:3432}，最后是南门的{npc:3448}。他的种子测试要等到前往{area:388}找{npc:3395}那一趟再做：现在直接向西北前往{area:383}。交了孢子后，赫布瑞姆会提供{quest:853}，要在45分钟内送到{zone:1456}：这条路线不去那里，所以先不接（德鲁伊会在下一次经过十字路口时接取，正好在飞往{zone:1456}之前）。",
	-- {npc:3432} Mankrik
	["{npc:3432}: his wife lies at the north edge of the Bristleback camps, later"] = "{npc:3432}：他妻子的遗体在刺背营地北缘，稍后再找",
	-- {npc:3448} Tonga Runetotem · {area:388} Stagnant Oasis · {npc:3395} Verog the Dervish
	["{npc:3448}: the bubbling fissure at the {area:388}, on the {npc:3395} pass"] = "{npc:3448}：{area:388}冒泡的裂隙，在去找{npc:3395}的那一趟",

	-- Step 48: Harpy Lieutenants
	-- {area:383} Dry Hills
	-- plural, as words: Witchwing Slayers = {npc:3278} Witchwing Slayer
	["North-west to the {area:383}: the Witchwing Slayers hold their western end; they wear the rings.\nCareful: Some stealthed harpy ambushers wait in the area and stay hidden until you get close. A level 19 elite harpy also patrols there."] = "向西北前往{area:383}：巫翼杀戮者占据其西端；戒指在它们身上。\n注意：一些潜行的鹰身人伏击者埋伏在该区域，你靠近前不会现身。还有一只19级精英鹰身人在那里巡逻。",

	-- Step 50: Vrang Wildgore
	-- {quest:881} Echeyakee · {npc:3682} Vrang Wildgore
	["East from the keg toward {quest:881}: {npc:3682} camps below the hills, and his errands lie in the plains beside his camp."] = "从酒桶向东朝{quest:881}方向：{npc:3682}在山丘下方扎营，他的差事就在营地旁的平原上。",

	-- Step 51: Savannah lions
	["Savannah lions"] = "草原狮",
	-- {npc:3682} Vrang Wildgore
	-- plural, as words: Savannah Patriarchs = {npc:3241} Savannah Patriarch · Sprung Traps = {object:640104} Sprung Trap
	["Savannah Patriarchs roam the plains east of {npc:3682}'s camp, and the Sprung Traps lie among them."] = "草原狮王在{npc:3682}营地东边的平原上游荡，爆炸陷阱就在它们中间。",

	-- Step 52: Vrang Wildgore
	-- {npc:261366} Walton · {npc:3682} Vrang Wildgore · {area:383} Dry Hills · {npc:3452} Serena Bloodfeather
	["{npc:261366}, the hermit on the ridge behind {npc:3682}: on the next {area:383} visit, with {npc:3452}"] = "{npc:261366}，{npc:3682}身后山脊上的隐士：下次去{area:383}时，和{npc:3452}一起",

	-- Step 53: Echeyakee
	-- {quest:881} Echeyakee
	["South-east on the way back to the Crossroads: {quest:881}, a white lion, prowls the plains north of the Razormane camp.\nCareful: Savannah Huntresses roam around the lair. They respawn quickly and often join the fight alongside {quest:881}, so clear them out before you blow the horn.\nSunscale raptors here count toward the heads."] = "返回十字路口途中向东南走：白狮{quest:881}在钢鬃营地北边的平原上游荡。\n小心：草原雌狮在巢穴周围游荡。它们刷新很快，经常和{quest:881}一起加入战斗，吹号角前先清理掉。\n这里的赤鳞迅猛龙也计入头颅收集数量。",

	-- Step 54: Finish the Raptor Heads
	-- plural, as words: Raptor Heads = {item:5062} Raptor Head
	["Finish the Raptor Heads"] = "收集完迅猛龙头",
	-- {quest:881} Echeyakee
	-- plural, as words: Sunscale Screechers = {npc:3255} Sunscale Screecher
	["Still short of twelve? Sunscale Screechers are thickest on the open plains just north of {quest:881}'s lair: finish there, then head back south-west to the Crossroads, keeping west of the Razormane camp."] = "还差十二个？日鳞尖啸者（{npc:3255}）在{quest:881}巢穴以北的开阔平原上最多：在那里补齐，然后向西南回到十字路口，保持在钢鬃营地以西。",

	-- Step 55: The Crossroads
	-- {npc:3464} Gazrog · {npc:3338} Sergra Darkthorn · {npc:3449} Darsok Swiftdagger · {npc:3429} Thork
	["In from the north gate: {npc:3464} first, {npc:3338} by the inn, then up to {npc:3449} and {npc:3429} on the tower platform, where the flight master stands."] = "从北门进来：先找{npc:3464}，再找旅店旁的{npc:3338}，然后上到飞行管理员所在的塔楼平台，找{npc:3449}和{npc:3429}。",
	-- {npc:3464} Gazrog · {quest:3281} Stolen Silver · {area:385} Northwatch Hold
	["{npc:3464}: the {quest:3281}, in a raptor nest north-west of {area:385}"] = "{npc:3464}：{quest:3281}，在{area:385}西北方的迅猛龙巢中",
	-- {npc:3390} Apothecary Helbrim · {zone:1456} Thunder Bluff
	["{npc:3390}: 45 minutes, for Zamah on the {zone:1456} step next"] = "{npc:3390}：限时45分钟，交给紧接着{zone:1456}步骤中的扎玛",
	-- {npc:3338} Sergra Darkthorn
	["{npc:3338}: the raptor nests south of the Crossroads"] = "{npc:3338}：十字路口南边的迅猛龙巢",
	-- {npc:3449} Darsok Swiftdagger · {quest:876} Serena Bloodfeather · {area:383} Dry Hills
	["{npc:3449}, on the tower: {quest:876} leads the harpies in the {area:383}"] = "塔上的{npc:3449}：{quest:876}是{area:383}鹰身人的首领",
	-- {npc:3429} Thork · {area:1703} Mor'shan Rampart
	["{npc:3429}, on the tower, from level 17. Keep it: Kadrak at the {area:1703}, next guide"] = "塔上的{npc:3429}，17级可接。先留着：下一份指南去{area:1703}找卡德拉克",

	-- Step 56: Thunder Bluff
	-- {area:1638} Thunder Bluff · {quest:853} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["Fly from the Crossroads to {area:1638}. {quest:853} waits in the {area:2197}, the cave under {area:1640}: hand in the spores there first, while their time runs. Then {npc:3033} trains you on {area:1639}."] = "从十字路口飞往{area:1638}。{quest:853}在{area:1640}下方的洞穴{area:2197}里：趁限时未到，先去那里交还孢子。然后{npc:3033}在{area:1639}为你训练。",
	-- {quest:853} Apothecary Zamah · {area:2197} Pools of Vision
	["{quest:853}, in the {area:2197}"] = "{quest:853}，在{area:2197}",

	-- Step 57: Moonglade
	-- {spell:18960} Teleport: Moonglade
	["Cast {spell:18960}"] = "施放{spell:18960}",

	-- Step 58: Trial of the Lake
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {area:656} Lake Elune'ara · {area:2362} Shrine of Remulos · {npc:11799} Tajarri · {quest:28} Trial of the Lake
	-- plural, as words: Shrine Baubles = {item:15877} Shrine Bauble
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart. The Shrine Baubles lie on the bed of {area:656} and fade within minutes: swim one straight to the {area:2362} on the north-west shore, use it there and speak to {npc:11799}. {quest:28} runs on a timer: no teleport or Hearthstone until {npc:11799} has it."] = "{npc:11802}在{area:2361}他那栋建筑的楼上：从室内上楼，箭头无法区分楼层。神殿灵珠躺在{area:656}的湖底，几分钟内就会消失：拿到一个后直接游到西北岸的{area:2362}，在那里使用它并与{npc:11799}交谈。{quest:28}有时间限制：在{npc:11799}收下之前，不要传送或使用炉石。",
	-- {quest:6127} The Principal Source · {area:384} Dreadmist Peak
	["{quest:6127}: {area:384}, next guide"] = "{quest:6127}：{area:384}，见下一个指南",
	-- {item:15877} Shrine Bauble · {object:177785} Bauble Container
	["{item:15877}, from a {object:177785} in the lake"] = "{item:15877}，来自湖中的{object:177785}",
	-- {area:2362} Shrine of Remulos · {npc:11799} Tajarri
	["At the {area:2362} terrace, beside {npc:11799}"] = "",
	-- {npc:11799} Tajarri · {area:2362} Shrine of Remulos
	["{npc:11799}, at the {area:2362}"] = "{npc:11799}，在{area:2362}",
	-- {quest:30} Trial of the Sea Lion · {area:382} Sludge Fen · {area:287} Hillsbrad
	["{quest:30}, carried: one half pendant in the {area:382} in this guide, the other underwater off Silverpine on the way to {area:287} at 21; the pendant is handed in after {area:287}"] = "保留{quest:30}：一半坠饰在本指南的{area:382}，另一半在21级前往{area:287}途中、银松森林近海的水下；完成{area:287}的路线后再交还坠饰",
	-- {npc:11798} Bunthen Plainswind · {area:2361} Nighthaven
	["{npc:11798} in {area:2361} flies druids there"] = "{area:2361}的{npc:11798}载德鲁伊飞往那里",

	-- Step 59: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "飞往{area:392}",
	-- {zone:1456} Thunder Bluff · {area:392} Ratchet
	["Fly from {zone:1456} straight on to {area:392}."] = "从{zone:1456}继续直飞{area:392}。",

	-- Step 60: Fly to Ratchet
	["Crossroads flight master"] = "十字路口飞行管理员",

	-- Step 61: Ratchet
	["WANTED poster"] = "通缉告示",

	-- Step 62: Mebok Mizzyrix
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix · {quest:1491} Smart Drinks
	["For your {area:718} run: {npc:3446}'s next errand, {quest:1491}."] = "为{area:718}之行做准备：{npc:3446}的下一个任务{quest:1491}。",

	-- Step 63: Ratchet
	-- {npc:3292} Brewmaster Drohn · {npc:3682} Vrang Wildgore · {area:378} Camp Taurajo
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["{npc:3292}: tusks and kidneys below {npc:3682}'s camp, horn from Stormsnouts near {area:378}"] = "",

	-- Step 64: Ratchet
	-- {npc:3442} Sputtervalve · {quest:1483} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442}: keep it, {quest:1483} is on the {area:1076} in Stonetalon, at the end of this guide"] = "{npc:3442}：先留着，{quest:1483}在石爪山脉的{area:1076}，本指南结尾会去",
	-- {npc:3442} Sputtervalve · {npc:9316} Wenikee Boltbucket · {area:382} Sludge Fen
	["{npc:3442}: {npc:9316} stands on the road north of the Crossroads, on the way to the {area:382}"] = "{npc:3442}：{npc:9316}站在十字路口北边、通往{area:382}的道路上",

	-- Step 65: Bruuz
	-- {npc:209797} Bruuz
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:209797} (level 20 elite) needs a group of 2. Skip it if you are alone."] = "这些是精英怪：建议组队，找人一起做。{npc:209797}（20 级精英）需要两人小队。独自一人就跳过。",

	-- Step 66: Ratchet
	-- {npc:3391} Gazlowe
	["{npc:3391} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:3391} 站在自己那座建筑的楼上：从屋内上楼，箭头无法区分楼层。",

	-- Step 67: Raptor nests
	["Raptor nests"] = "迅猛龙巢穴",
	-- {item:5165} Sunscale Feather
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["Sunscale Scytheclaws guard the three nests. Most Sunscale raptors drop a {item:5165}, and each nest takes one."] = "三处巢穴都有赤鳞镰爪龙看守。大多数赤鳞迅猛龙会掉落 {item:5165}，每处巢穴放一根。",

	-- Step 68: Raptor Grounds: kill these as you meet them
	-- {area:1697} Raptor Grounds
	["{area:1697}: kill these as you meet them"] = "{area:1697}：沿途遇到就击杀",
	-- {area:1697} Raptor Grounds · {npc:3446} Mebok Mizzyrix · {area:392} Ratchet · {npc:3682} Vrang Wildgore · {area:385} Northwatch Hold
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["Sunscale Scytheclaws hunt the plains around the {area:1697}; they drop the horns. {npc:3446} takes them back in {area:392}; any still missing come with {npc:3682}'s hills later.\nSouth-east toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "赤鳞镰爪龙在{area:1697}周围的平原上觅食，会掉落角。回到{area:392}交给{npc:3446}；还缺的稍后在{npc:3682}的山丘补齐。\n向东南朝海岸走：被偷走的银币在{area:385}西北方的迅猛龙巢中。",

	-- Step 69: Stolen Booty
	-- {npc:3467} Baron Longshore
	["East to the beach, at the south end of the pirate camp: the crate of boots and the fragile crate with the lens sit there, and {npc:3467} (16) stands beside them."] = "向东到海滩，在海盗营地南端找装靴子的箱子和装镜片的易碎品箱子，{npc:3467}（16级）就站在旁边。",

	-- Step 70: Ratchet
	-- {area:392} Ratchet
	["Back north along the beach to {area:392}."] = "沿海滩向北回到{area:392}。",
	-- {npc:3446} Mebok Mizzyrix
	["{npc:3446}, beside the WANTED poster"] = "{npc:3446}，在通缉告示旁",

	-- Step 75: Dreadmist Peak
	-- {npc:3490} Hula'mahi · {npc:3448} Tonga Runetotem · {item:2449} Earthroot
	["{npc:3490} beside {npc:3448} sells {item:2449}, three at a time until he restocks."] = "{npc:3490} 就在 {npc:3448} 身边，卖 {item:2449}。一批只有三份，卖完要等补货。",
	-- {item:2449} Earthroot · {npc:3490} Hula'mahi
	["{item:2449} from {npc:3490}; herbalists pick it on the plains"] = "向{npc:3490}购买{item:2449}；草药师可以在平原上采集",

	-- Step 76: Kolkar camp
	["Kolkar camp"] = "科卡尔营地",
	-- {npc:3389} Regthar Deathgate · {item:2449} Earthroot
	-- plural, as words: Lost Barrens Kodos = {npc:3234} Lost Barrens Kodo
	["Lost Barrens Kodos roam the plains around the Kolkar camp north-west of {npc:3389}; herbalists pick {item:2449} there too."] = "落单的草原科多兽在{npc:3389}西北的科卡尔营地周围平原上游荡；草药师也可以在那里采集{item:2449}。",

	-- Step 77: Wenikee Boltbucket
	-- {area:382} Sludge Fen · {npc:9316} Wenikee Boltbucket
	["North along the road from the Crossroads toward the {area:382}: {npc:9316} stands at her camp beside the road."] = "",

	-- Step 78: Ignition
	-- {npc:3439} Wizzlecrank's Shredder · {area:382} Sludge Fen · {npc:3445} Supervisor Lugwizzle
	["{npc:3439} stands inside the Venture Co. camp in the {area:382}; {npc:3445} carries the key."] = "{npc:3439}在{area:382}的风险投资公司营地内；{npc:3445}带着钥匙。",

	-- Step 79: Strange Lockbox
	-- {object:177794} Strange Lockbox · {area:382} Sludge Fen · {item:15883} Half Pendant of Aquatic Agility · {quest:30} Trial of the Sea Lion
	["The {object:177794} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177794}位于{area:382}北缘、风险投资公司的塔旁。里面装着{quest:30}所需的{item:15883}。",

	-- Step 80: The Escape
	-- {npc:3442} Sputtervalve · {area:392} Ratchet
	["Wizzlecrank drives his shredder out of the camp: stay with him and kill whatever attacks him. {npc:3442} takes it in {area:392}.\nCareful: The route leads west and climbs a ramp. Once you reach the top, two Venture Company mobs ambush you."] = "维兹克兰克会驾驶伐木机离开营地：跟着他，杀死所有攻击他的敌人。在 {area:392} 找 {npc:3442} 交还任务。\n小心：路线会向西并爬上一道斜坡。到达坡顶后，两名风险投资公司的怪物会伏击你。",

	-- Step 81: Nugget Slugs
	-- {area:382} Sludge Fen
	["The tool buckets with the slugs lie around the Venture Co. drill site in the {area:382}."] = "装着高强度齿轮的工具桶散落在{area:382}的风险投资公司钻探场周围。",

	-- Step 82: Boulder Lode Mine
	-- {item:5097} Cats Eye Emerald
	-- plural, as words: Venture Co. Overseers = {npc:3286} Venture Co. Overseer
	["The Venture Co. Overseers and Enforcers at the mine in the north-east corner of the zone drop the {item:5097}."] = "地区东北角矿洞的风险投资公司监督和风险投资公司执行者掉落{item:5097}。",

	-- Step 83: Wenikee Boltbucket
	-- {npc:9316} Wenikee Boltbucket · {area:383} Dry Hills · {npc:261366} Walton · {quest:876} Serena Bloodfeather
	["West from the mine to {npc:9316}'s camp, then west toward the {area:383} for {npc:261366} and {quest:876}."] = "",
	-- {quest:3923} Rilli Greasygob · {zone:1454} Orgrimmar · {object:172958} Valley of Honor
	["Keep it: {quest:3923} is in {zone:1454}'s {object:172958}, on the {zone:1454} trip at 20"] = "先留着：{quest:3923}在{zone:1454}的{object:172958}，20级去{zone:1454}时再做",

	-- Step 84: Chen's Empty Keg: lions and plainstriders
	-- {quest:821} Chen's Empty Keg
	["{quest:821}: lions and plainstriders"] = "",
	-- {npc:9316} Wenikee Boltbucket · {area:383} Dry Hills
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler · Ornery Plainstriders = {npc:3245} Ornery Plainstrider
	["Savannah Prowlers (14-15) and Ornery Plainstriders (16-17) roam the plains west of {npc:9316} on the way to the {area:383}: gather the tusks and kidneys here."] = "",

	-- Step 85: Walton
	-- {npc:261366} Walton · {npc:3682} Vrang Wildgore
	["{npc:261366}, the hermit, stands on the ridge behind {npc:3682}'s camp."] = "{npc:261366}，那个隐士，站在{npc:3682}营地后方的山脊上。",

	-- Step 86: Trouble in the Valley
	-- {npc:262119} Corporal Adamore · {npc:261366} Walton
	["{npc:262119} and his marines hold the wrecked caravan south of {npc:261366}. The marines are linked: pulling one calls the rest. Pull from the edge and run; they leash short, so you can thin the camp one at a time before tackling the Corporal."] = "{npc:262119}和他的水兵守着{npc:261366}南边被毁的商队。这些水兵会互相联动，拉到一个会引来其余敌人。从边缘引怪后拉开距离，它们脱战距离较短，可以逐个清理营地，再对付下士。",

	-- Step 87: Walton
	-- {npc:261366} Walton · {npc:261367} Terry Longdrink · {area:21} Kul Tiras
	["Assist {npc:261366}: stay by him when {npc:261367} and the {area:21} marines come up the ridge"] = "协助{npc:261366}：当{npc:261367}和{area:21}水兵走上山脊时，待在他身边",

	-- Step 88: The Barrens: kill these as you meet them
	-- {area:383} Dry Hills · {npc:261366} Walton · {quest:876} Serena Bloodfeather
	-- was: ["North to the {area:383}: {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "向北前往{area:383}：{quest:876}带领西边山丘中的巫翼鹰身人。\n注意：进入的路会经过隐身的巫翼伏击者和一只巡逻的精英鹰身人。"
	["West along the {area:383} ridge from {npc:261366}: {quest:876} (level 20) leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "",
	-- {quest:865} Raptor Horns · {npc:3682} Vrang Wildgore
	-- plural, as words: Sunscale Scytheclaws = {npc:3256} Sunscale Scytheclaw
	["{quest:865}, if still open: Sunscale Scytheclaws prowl among the lions below {npc:3682}'s camp"] = "如果 {quest:865} 还没完成：赤鳞镰爪龙就在{npc:3682}营地下方的狮群之间游荡",

	-- Step 89: the Crossroads
	["the Crossroads"] = "十字路口",
	-- {npc:3449} Darsok Swiftdagger · {npc:3448} Tonga Runetotem
	["South down the road to the Crossroads: {npc:3449} stands on the tower platform, {npc:3448} at the south gate."] = "沿路向南到十字路口：{npc:3449}在塔楼平台上，{npc:3448}在南门。",
	-- {item:15826} Curative Animal Salve
	["He gives you the {item:15826}"] = "他会给你{item:15826}",

	-- Step 90: Verog the Dervish
	-- {npc:3395} Verog the Dervish · {area:388} Stagnant Oasis
	["{npc:3395} doesn't wander on his own: he comes out when you kill the Kolkar centaurs at the {area:388}."] = "{npc:3395} 平时不会在外游荡。击杀 {area:388} 的科卡尔半人马，他才会现身。",
	["Underwater"] = "在水下",
	-- {npc:12296} Sickly Gazelle · {item:15826} Curative Animal Salve
	["{npc:12296}: use the {item:15826} on them; they roam the plains all around the Crossroads"] = "{npc:12296}：对它们使用{item:15826}；它们在十字路口四周的平原上游荡",
	-- {npc:12296} Sickly Gazelle
	["Cure {npc:12296}"] = "治愈{npc:12296}",

	-- Step 91: Bristleback camps
	["Bristleback camps"] = "刺背野猪人营地",
	-- {area:378} Camp Taurajo · {area:458} Gold Road · {npc:3432} Mankrik · {npc:3430} Mangletooth · {quest:883} Lakota'mani
	["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. {npc:3432}'s wife lies at their north edge, on your way south. Leave the quilboar for now: {npc:3430} in {area:378} wants the same camps cleared. {quest:883}, a grey kodo (level 22), sometimes wanders here: his hoof starts a quest. Leave him alone below level 21."] = "刺背野猪人营地分布在 {area:378} 北面的平原上，位于 {area:458} 两侧。{npc:3432} 的妻子就在营地北边缘，南下时会经过。暂时先别杀野猪人：{area:378} 的 {npc:3430} 也要你清理这些营地。灰色科多兽 {quest:883}（22级）有时会在这里游荡：它的蹄子可以触发任务。低于21级时别惹它。",

	-- Step 92: Camp Taurajo
	-- {area:458} Gold Road · {area:378} Camp Taurajo
	["Follow the {area:458} south to {area:378}."] = "沿{area:458}向南前往{area:378}。",
	-- {npc:3430} Mangletooth
	["{npc:3430}, in the cage"] = "{npc:3430}，在笼子里",

	-- Step 93: Bramblescar
	-- {npc:3432} Mankrik · {npc:3430} Mangletooth · {item:5075} Blood Shard
	["Back north into the Bristleback camps. Any Bristleback can drop a tusk for {npc:3432}, so collect them while you kill these for {npc:3430}. Keep one {item:5075}."] = "向北回到刺背营地。所有刺背野猪人都有可能掉落 {npc:3432} 需要的獠牙，因此为 {npc:3430} 击杀这些敌人时顺便收集。保留一个 {item:5075}。",

	-- Step 96: Chen's Empty Keg: Stormsnouts
	-- {quest:821} Chen's Empty Keg
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["{quest:821}: Stormsnouts"] = "",
	-- {area:1700} Agama'gor · {area:378} Camp Taurajo · {item:4895} Thunder Lizard Horn
	-- plural, as words: Stormsnouts = {npc:3240} Stormsnout
	["Stormsnouts (18-19) roam the plains just west of {area:1700} and north of {area:378}: kill them for the {item:4895} on the way back north to the Crossroads."] = "",

	-- Step 97: The Crossroads
	-- {area:458} Gold Road · {npc:3448} Tonga Runetotem · {npc:3432} Mankrik · {npc:3428} Korran · {item:5075} Blood Shard · {npc:3430} Mangletooth · {area:378} Camp Taurajo
	["North up the {area:458} to the Crossroads: {npc:3448} at the south gate, {npc:3432} by the inn, {npc:3428} west of the north gate. Keep the {item:5075}: {npc:3430} takes it on the next stop in {area:378}."] = "沿{area:458}向北到十字路口：{npc:3448}在南门，{npc:3432}在旅店旁，{npc:3428}在北门西边。留着{item:5075}：下一站到{area:378}时交给{npc:3430}。",
	-- {npc:3448} Tonga Runetotem · {area:387} Lushwater Oasis · {npc:3396} Hezrul Bloodmark · {zone:1454} Orgrimmar
	-- plural, as words: Oasis Snapjaws = {npc:3461} Oasis Snapjaw
	["{npc:3448}: the Oasis Snapjaws at {area:387}, with {npc:3396} after the {zone:1454} trip"] = "{npc:3448}：{area:387}的绿洲钳嘴龟，去过{zone:1454}之后和{npc:3396}一起做",
	-- {npc:3432} Mankrik · {quest:95774} Her Name Is Olgra · {quest:4921} Lost in Battle
	["{npc:3432} offers {quest:95774} once {quest:4921} is handed in"] = "{quest:4921}交还后，{npc:3432}会提供{quest:95774}",
	-- {npc:3428} Korran · {quest:868} Egg Hunt · {zone:1413} The Barrens
	["{npc:3428}'s {quest:868} waits for this guide's last Crossroads stop: its eggs come on the next {zone:1413} guide's walk south, at about 25."] = "{npc:3428}的{quest:868}留到本指南最后一次经过十字路口时再接：蛋在下一份{zone:1413}指南南下时收集，约25级。",

	-- Step 98: Ishamuhale
	-- {area:392} Ratchet · {quest:882} Ishamuhale · {item:10338} Fresh Zhevra Carcass · {object:147538} Dead Tree (no name in this language: may be words)
	-- was: ["{quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, then use it at the {object:147538} north-west of {area:392}, north of the road to the Crossroads, and be ready when he arrives."] = "大型赤鳞迅猛龙{quest:882}只会被新鲜猎物吸引：先从斑马身上拾取{item:10338}，再到{area:392}西北方、通往十字路口的道路北边，在枯树旁使用，并准备迎战。"
	["Head east from the Crossroads toward {area:392}. {quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, lay it at the {object:147538} north-west of {area:392}, north of the road, and be ready when he arrives."] = "",
	-- {item:10338} Fresh Zhevra Carcass
	-- plural, as words: Zhevra Chargers = {npc:3426} Zhevra Charger
	["{item:10338}, from any zhevra; Zhevra Chargers graze around the tree"] = "{item:10338}，任何斑马都可能掉落；冲锋斑马在树周围吃草",
	-- {object:147538} Dead Tree (no name in this language: may be words) · {quest:882} Ishamuhale
	["At the {object:147538}: summons {quest:882}"] = "在枯树处：召唤 {quest:882}",

	-- Step 99: Ratchet
	-- {npc:3446} Mebok Mizzyrix · {object:19541} Deepmoss Eggs · {area:1076} Webwinder Path
	["{npc:3446}: {object:19541} along the {area:1076} at the end of this guide"] = "",

	-- Step 100: Brewmaster Drohn
	-- {npc:3292} Brewmaster Drohn · {area:392} Ratchet · {zone:1413} The Barrens
	["{npc:3292} stands beside the inn in {area:392}. Keep his next keg errand for the southern {zone:1413} in the next {zone:1413} guide."] = "",
	-- {npc:3292} Brewmaster Drohn · {item:4896} Kodo Liver · {item:4897} Thunderhawk Saliva Gland · {zone:1413} The Barrens
	-- plural, as words: Lightning Glands = {item:4898} Lightning Gland
	["{npc:3292}: Lightning Glands, {item:4896} and {item:4897} in southern {zone:1413}, next {zone:1413} guide"] = "",

	-- Step 101: Northwatch Hold: kill these as you meet them
	-- {area:385} Northwatch Hold
	["{area:385}: kill these as you meet them"] = "{area:385}：沿途遇到就击杀",
	-- {area:385} Northwatch Hold · {npc:3393} Captain Fairmount
	-- plural, as words: Theramore Marines = {npc:3385} Theramore Marine
	["South along the beach past the pirate camp to {area:385}, on the coast. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls.\nCareful: Each named target is linked to a healer and guards, and Fairmount has three extra marines with her. Killing the healer first makes the fight easier."] = "沿海滩向南经过海盗营地，前往海岸上的{area:385}。塞拉摩水兵和塞拉摩医师（15-16级）掉落勋章；{npc:3393}（20级）和两名炮手（19级）在堡垒内及城墙上。\n小心：每个具名目标都与一名治疗者和守卫联动，法莫斯身边还额外有三名水兵。先击杀治疗者会轻松些。",
	["On the top floor"] = "在最顶层",
	["Upstairs"] = "在楼上",

	-- Step 102: Free From the Hold
	-- {npc:3465} Gilthares Firebough · {area:392} Ratchet
	["{npc:3465} is chained inside the hold. Talk to him to start the escort and stay close: Theramore soldiers attack on the way out. He walks you back to {area:392}."] = "{npc:3465}被锁在要塞里。和他交谈开始护送，并紧跟着他：出去的路上会有塞拉摩士兵袭击。他会和你一起走回{area:392}。",

	-- Step 105: Ratchet: Wailing Caverns quests
	-- {area:392} Ratchet · {area:718} Wailing Caverns
	["{area:392}: {area:718} quests"] = "{area:392}：{area:718}任务",
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix · {npc:3665} Crane Operator Bigglefuzz · {npc:3396} Hezrul Bloodmark
	["Your {area:718} quests, if you have not taken them yet: {npc:3446} beside the WANTED poster, {npc:3665} on the dock by the flight master. The run is later in this guide, after {npc:3396}."] = "如果还没接{area:718}的任务，就去找通缉告示旁的{npc:3446}，以及飞行管理员旁边码头上的{npc:3665}。本指南稍后会安排打副本，在{npc:3396}之后。",

	-- Step 106: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "飞往{area:1637}",
	-- {area:1637} Orgrimmar · {npc:16227} Bragok · {area:392} Ratchet
	["Train your level 20 ranks in {area:1637} now: fly from {npc:16227} in {area:392}, then hearth back to the Crossroads."] = "",

	-- Step 107: Orgrimmar
	-- {npc:3354} Sorek · {object:172958} Valley of Honor · {npc:5892} Searn Firewarder · {object:172957} Valley of Wisdom
	["{npc:3354} is in the {object:172958}, {npc:5892} in the {object:172957}."] = "{npc:3354}在{object:172958}，{npc:5892}在{object:172957}。",

	-- Step 108: Valley of Honor
	-- {quest:3923} Rilli Greasygob · {object:172958} Valley of Honor
	["{quest:3923} stands by the {object:172958}'s water, east of the Drag."] = "{quest:3923}站在{object:172958}水边，暗巷区东面。",

	-- Step 109: Shenthul
	-- {quest:2458} Deep Cover · {npc:7233} Taskmaster Fizzule · {area:382} Sludge Fen
	["{quest:2458}: {npc:7233}, by the {area:382} on the next guide's walk north"] = "{quest:2458}：{npc:7233}在{area:382}旁，下一份指南向北走时再找",

	-- Step 110: Orgrimmar class quests
	-- {zone:1454} Orgrimmar
	["{zone:1454} class quests"] = "{zone:1454}职业任务",
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits
	["{npc:6018} stands in the {object:172961} on the city's west side."] = "{npc:6018}在城西侧的{object:172961}。",

	-- Step 111: Gan'rul Bloodeye
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["The {object:172960} is the canyon under the {object:172982}."] = "{object:172960}是{object:172982}下方的峡谷。",
	-- {npc:5909} Cazul
	["{npc:5909}, a few steps away"] = "{npc:5909}，就在几步之外",

	-- Step 112: Ur'kyo
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits
	["{npc:6018} stands in the {object:172961}, on the city's west side."] = "{npc:6018}站在城西侧的{object:172961}。",
	-- {npc:6018} Ur'kyo · {npc:4606} Aelthalyste · {zone:1458} Undercity
	["{npc:6018}: {npc:4606} in the {zone:1458}, two guides on"] = "{npc:6018}：{zone:1458}的{npc:4606}，见后面第二个指南",

	-- Step 114: Thunder Bluff
	-- {npc:246344} Alodan the Hopeful · {area:1638} Thunder Bluff · {zone:1454} Orgrimmar · {area:378} Camp Taurajo · {zone:1412} Mulgore · {npc:2995} Tal
	["Train your level 20 ranks: {npc:246344} teaches Paladins in {area:1638}; {zone:1454} has no Paladin trainer. You have no flight path there yet: fly to {area:378}, head west through {zone:1412} and up a lift, and take the flight path from {npc:2995} on the central rise."] = "学习20级技能：{npc:246344}在{area:1638}训练圣骑士；{zone:1454}没有圣骑士训练师。你尚未解锁那里的飞行路线：先飞到{area:378}，向西穿过{zone:1412}并乘升降梯上去，再向中央高地的{npc:2995}解锁飞行路线。",

	-- Step 116: The Great Cat Spirit
	-- {area:392} Ratchet · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:499} Cat Form · {spell:526} Cure Poison · {zone:1450} Moonglade · {npc:11798} Bunthen Plainswind
	-- was: ["Fly from the Crossroads to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and on to {area:392}."] = "从十字路口飞往{area:1638}，学习20级技能：{npc:3033}在{area:1639}。{spell:499}和{spell:526}随后在同一趟行程中于{zone:1450}学习，然后{npc:11798}会载你飞回这里，再飞往{area:392}。"
	["Fly from {area:392} to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and you hearth to the Crossroads."] = "",

	-- Step 117: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["Cast {spell:18960}. {npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "施放{spell:18960}。{npc:11802}在{area:2361}他那栋建筑的楼上：从室内上楼，箭头无法区分楼层。",

	-- Step 119: Moonglade
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["{npc:11802} stands upstairs in his building in {area:2361}: go up inside, the arrow cannot tell the floors apart."] = "{npc:11802}在{area:2361}他所在建筑的楼上：从室内上去，箭头无法区分楼层。",

	-- Step 120: Moonglade
	-- {npc:11802} Dendrite Starblaze · {npc:3033} Turak Runetotem
	["{npc:11802}: the welcome from {npc:3033}"] = "{npc:11802}：{npc:3033}的问候",

	-- Step 121: The Stormrage Barrow Dens
	-- {area:2363} Stormrage Barrow Dens
	["The {area:2363}"] = "{area:2363}",
	-- {npc:11957} Great Cat Spirit · {npc:272054} Avatar of Saeyleenan · {item:280680} Relic of the Silent Shadow
	-- plural, as words: Territorial Terrans = {npc:230558} Territorial Terran
	["Tauren: the {npc:11957} waits on the southern hill above the bridge. Skyborne: the {npc:272054} stands south of the twin bridges. Then the dens east of the lake: leave your form, click the statue at the entrance for five minutes of stealth, keep clear of the spirits inside and take one of each relic; the {item:280680} lies at the foot of the white cat statue. Careful: the spirits are Territorial Terrans (level 60) that kill whoever they see: stay off their paths, and click the statue again before the stealth runs out."] = "牛头人：{npc:11957}在桥上方的南边山丘上等候。天裔：{npc:272054}站在双桥南边。然后前往湖东边的兽穴：解除变形，点击入口处的雕像获得五分钟潜行，避开里面的灵魂，每种遗物各拿一件；{item:280680}在白色猎豹雕像脚下。小心：这些灵魂是Territorial Terran（60级），见人就杀：避开它们的路线，并在潜行结束前再次点击雕像。",

	-- Step 124: Fly to Ratchet
	-- {area:392} Ratchet · {npc:5901} Islen Waterseer
	["Fly to {area:392} for {npc:5901} on the hill south of town, then hearth back to the Crossroads."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454}飞行管理员",

	-- Step 125: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} waits on the hill south of {area:392}."] = "{npc:5901}在{area:392}南边的山丘上等候。",

	-- Step 126: The Crossroads
	-- {area:392} Ratchet
	["Back to the Crossroads (use your hearthstone if it is ready, or fly from {area:392})."] = "",

	-- Step 127: Gazrog
	-- {npc:3464} Gazrog
	["{npc:3464}, by the Crossroads' north gate"] = "{npc:3464}，在十字路口北门旁",

	-- Step 130: Ken'zigla
	-- {npc:4197} Ken'zigla · {area:2539} Malaka'jin · {npc:3389} Regthar Deathgate
	["{npc:4197} lives in {area:2539}, the troll village just inside Stonetalon at the end of the road west from {npc:3389}."] = "{npc:4197}住在{area:2539}，那是从{npc:3389}处向西的道路尽头、刚进入石爪山脉的巨魔村庄。",

	-- Step 131: To Regthar Deathgate
	-- {npc:3389} Regthar Deathgate
	["To {npc:3389}"] = "前往{npc:3389}处",

	-- Step 133: Hezrul Bloodmark
	-- {npc:3396} Hezrul Bloodmark · {area:387} Lushwater Oasis · {npc:3389} Regthar Deathgate · {npc:3448} Tonga Runetotem
	-- plural, as words: Oasis Snapjaws = {npc:3461} Oasis Snapjaw
	["{npc:3396} leads the Kolkar on the west shore of {area:387}, south of {npc:3389}. He walks that shore, from about 46,36 in the north to 46,42 in the south: if he isn't at the arrow, follow the shore until you meet him. Hand his head to {npc:3389} on your last Crossroads stop. Oasis Snapjaws crawl in the oasis' water there: their shells are for {npc:3448}."] = "{npc:3396}带领科卡尔盘踞在{npc:3389}南边的{area:387}西岸。他沿岸游走，北端约46,36，南端约46,42：若箭头处没看到他，就沿岸寻找。最后一次到十字路口时，把他的头交给{npc:3389}。绿洲钳嘴龟在那里的绿洲水中爬行：它们的壳是给{npc:3448}的。",

	-- Step 134: Nalpak and Ebru
	-- {npc:5767} Nalpak · {npc:5768} Ebru
	["{npc:5767} and {npc:5768}"] = "{npc:5767}和{npc:5768}",
	-- {area:718} Wailing Caverns · {npc:5767} Nalpak · {npc:5768} Ebru
	["For your {area:718} run: {npc:5767} and {npc:5768} stand in a hidden cave in the rocks above the entrance, at the north end of the oasis' west shore: climb up from the west side. Follow the arrow up."] = "为{area:718}之行做准备：{npc:5767}和{npc:5768}站在入口上方岩石中的隐蔽洞穴里，位于绿洲西岸北端：从西侧爬上去。跟着箭头上去。",

	-- Step 135: Wailing Caverns
	-- {area:718} Wailing Caverns · {npc:3396} Hezrul Bloodmark · {area:387} Lushwater Oasis · {npc:5767} Nalpak · {npc:3655} Mad Magglish · {item:5334} 99-Year-Old Port · {npc:5768} Ebru · {item:6464} Wailing Essence · {npc:3678} Disciple of Naralex · {npc:3654} Mutanus the Devourer · {item:10441} Glowing Shard · {area:392} Ratchet · {npc:8418} Falla Sagewind
	["{area:718} is a dungeon for a group of five, about levels 17 to 24, and a full run takes about an hour. Its mouth is just north of {npc:3396}'s shore, at the north end of {area:387}, under {npc:5767}'s cave.\nIn the caves before the portal: {npc:3655}, stealthed, with the {item:5334} (he moves between a few spots and comes back slowly: leave him if he's gone). Inside: the Deviates for {npc:5768}, and their hides for {npc:5767} (they drop rarely: one run may not be enough, so leave the rest for another run), {item:6464} from the Ectoplasms. After the four Fanglords, the {npc:3678} at the entrance leads you to Naralex: {npc:3654} drops the {item:10441}: its quest (someone in {area:392}, then {npc:8418} above the caverns) is not on this route; the Dungeons page's hand-in guide takes it."] = "{area:718}是适合17-24级左右五人小队的地下城，完整打一次约需一小时。洞口就在{npc:3396}所在湖岸的北边，位于{area:387}北端、{npc:5767}的洞穴下方。\n传送门前的洞穴里：处于潜行状态的{npc:3655}带着{item:5334}（他会在几个地点之间移动，刷新很慢：不在就别等了）。副本内：{npc:5768}要的变异生物，以及{npc:5767}要的它们的皮（掉率很低：打一次可能不够，剩下的留到下次），{item:6464}来自软泥怪。击败四个尖牙领主后，入口处的{npc:3678}会带你去找纳拉雷克斯：{npc:3654}掉落{item:10441}，它的任务（先找{area:392}的某人，再找洞穴上方的{npc:8418}）不在本路线中；由地下城页面的交还指南处理。",
	-- {item:6464} Wailing Essence
	["{item:6464}: the Ectoplasms"] = "{item:6464}：软泥怪",

	-- Step 136: Nalpak
	["Back out of the caverns and up to the cave above the entrance."] = "从洞穴出来，爬到入口上方的洞穴。",

	-- Step 138: Olgra's Adornments
	-- {area:458} Gold Road · {area:378} Camp Taurajo · {item:277277} Olgra's Adornments · {npc:3432} Mankrik
	-- plural, as words: Razormane Raiders = {npc:268624} Razormane Raider
	["On the way back down the {area:458} to {area:378}: the Razormane Raiders among the Bristleback camps, either side of the road north of the camp, carry {item:277277}. Hand them to {npc:3432} on your last Crossroads stop."] = "沿{area:458}返回{area:378}的路上：营地北边道路两侧的刺背营地中，钢鬃掠夺者带着{item:277277}。最后一次到十字路口时，把它们交给{npc:3432}。",

	-- Step 139: Camp Taurajo
	-- {area:458} Gold Road · {area:378} Camp Taurajo
	["Down the {area:458} to {area:378} again."] = "再次沿{area:458}向南前往{area:378}。",
	-- {npc:12696} Senani Thunderheart · {zone:1440} Ashenvale
	["Keep it: {npc:12696} in {zone:1440}, next guide"] = "留着它：交给{zone:1440}的{npc:12696}，见下一个指南",
	-- {npc:6394} Ruga Ragetotem
	["{npc:6394}, inside"] = "{npc:6394}：在屋内",

	-- Step 141: Grunt Dogran
	["Dogran is chained up in the quilboar camp west of the road."] = "多格兰被锁在道路西边的野猪人营地里。",
	-- {npc:5875} Gan'rul Bloodeye · {zone:1454} Orgrimmar
	["Keep it: {npc:5875} in {zone:1454}, on the next guide's {zone:1454} stop"] = "先留着：{zone:1454}的{npc:5875}，下一份指南到{zone:1454}时再找",

	-- Step 142: Enraged Thunder Lizards
	-- {area:378} Camp Taurajo · {quest:884} Owatanka
	["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard (level 24), roams among them: his Tailspike starts a quest. Leave him alone below level 23."] = "电角蜥蜴在{area:378}正南的平原上吃草。{quest:884}是一只蓝色的雷霆蜥蜴（24级），在它们中间游荡：它的尾刺可以开始一个任务。低于23级时别惹它。",

	-- Step 143: Jorn Skyseer
	-- {quest:1824} Trial at the Field of Giants · {npc:6394} Ruga Ragetotem
	-- plural, as words: Silithid Mounds = {object:3685} Silithid Mound
	["Warriors: take {quest:1824} from {npc:6394} now: it runs for 30 minutes from the accept. The antennae come first, at the Silithid Mounds south of the camp, then straight back to {npc:6394}; the thunderhawks after."] = "战士：现在就从{npc:6394}处接取{quest:1824}：接受后限时30分钟。先到营地南边的异种蝎土丘收集触角，然后直接返回{npc:6394}处；雷鹰之后再打。",

	-- Step 144: Twitching Antennae
	["Twitching Antennae"] = "颤抖的触角",
	-- {area:390} Field of Giants · {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem · {npc:4196} Silithid Swarm · {npc:5781} Silithid Creeper Egg · {npc:3253} Silithid Harvester
	-- plural, as words: Silithid Swarmers = {npc:3252} Silithid Swarmer · Silithid Mounds = {object:3685} Silithid Mound · Silithid Creepers = {npc:3250} Silithid Creeper
	["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the Silithid Mounds in the {area:390}, south of {area:378}, until you have five, then take them straight to {npc:6394} in {area:378}, before the thunderhawks. Careful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds; Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds. A {npc:3253} (24, rare) also wanders the mounds: leave it."] = "触角掉落十五分钟后会消失：在{area:378}南边{area:390}的异种蝎土丘击杀异种群居蝎和异种爬行者，直到凑满五个，然后在打雷鹰之前直接交给{area:378}的{npc:6394}。小心：异种群居蝎（21-22级）在战斗内外都会施放{npc:4196}，引来数只小怪；异种爬行者（20-21级）在战斗中会定期施放{npc:5781}，召出额外的小怪。还有一只{npc:3253}（24级，稀有）在土丘间游荡：别管它。",
	["Twitching Antennae from the silithid"] = "从异种蝎身上获得颤抖的触角",

	-- Step 145: Ruga Ragetotem
	-- {area:378} Camp Taurajo · {npc:6394} Ruga Ragetotem
	["Back north into {area:378} before the antennae fade: {npc:6394} is inside."] = "趁触角还没消失，向北返回{area:378}：{npc:6394}在屋内。",

	-- Step 146: Cry of the Thunderhawk
	-- plural, as words: Thunderhawk Cloudscrapers = {npc:3424} Thunderhawk Cloudscraper
	["Thunderhawk Cloudscrapers circle over the plains south of the camp."] = "雷鹰破云者在营地南边的平原上空盘旋。",

	-- Step 147: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo
	["{npc:5899}'s hut is on the ridge above the quilboar watering hole, south of {area:378}."] = "{npc:5899} 的小屋在野猪人水坑上方的山脊上，就在 {area:378} 南边。",
	-- {item:7766} Empty Brown Waterskin
	["Fill the {item:7766} at the quilboar watering hole"] = "在野猪人水坑装满{item:7766}",
	-- {object:107045} Spring Well · {area:272} Tarren Mill · {area:287} Hillsbrad
	["Keep it: the {object:107045} is beside {area:272}, on the {area:287} guide"] = "先留着：{object:107045}在{area:272}旁，{area:287}指南中再做",

	-- Step 148: Camp Taurajo
	-- {area:378} Camp Taurajo
	["Back north into {area:378} on the way to the Crossroads: Jorn takes the thunderhawk wings."] = "向北回到{area:378}，在前往十字路口的路上：乔恩收取雷鹰翅膀。",

	-- Step 149: The Crossroads
	-- {area:458} Gold Road · {npc:3448} Tonga Runetotem · {npc:3432} Mankrik · {npc:3428} Korran
	["North up the {area:458} to the Crossroads: {npc:3448} at the south gate, {npc:3432} by the inn, {npc:3428} west of the north gate."] = "沿{area:458}向北到十字路口：{npc:3448}在南门，{npc:3432}在旅店旁，{npc:3428}在北门西边。",
	-- {npc:3428} Korran · {quest:868} Egg Hunt · {zone:1413} The Barrens · {area:378} Camp Taurajo
	["{npc:3428}, west of the north gate: keep {quest:868}, its eggs lie on the next {zone:1413} guide's walk south from {area:378}, at about 25"] = "北门西边的{npc:3428}：保留{quest:868}，蝎卵在下一篇{zone:1413}指南中从{area:378}向南的路上，约25级时",

	-- Step 150: Thun'grim Firegaze
	-- {npc:5878} Thun'grim Firegaze
	["{npc:5878} camps beside the road east of the Crossroads."] = "{npc:5878}在十字路口东边的路旁扎营。",
	-- {quest:1838} Brutal Armor · {area:1717} Razorfen Kraul
	["He offers {quest:1838} next (1838, level 30): it needs {area:1717} and sends you all over Kalimdor and the Eastern Kingdoms. The Warrior class guide {quest:1838} covers it."] = "他接下来会提供{quest:1838}（1838，30级）：它需要{area:1717}，还会让你跑遍卡利姆多和东部王国。战士职业指南{quest:1838}涵盖了它。",

	-- Step 152: Counterattack!
	-- {npc:3389} Regthar Deathgate · {npc:9456} Warlord Krom'zar
	["Speak to {npc:3389} again to start the attack: the Kolkar charge the bunkers just west of him in waves. Fight beside the grunts until {npc:9456} (elite, 20) arrives with two bodyguards, usually from the south, then click the banner over his body."] = "再次与{npc:3389}交谈，开始进攻：科卡尔会分波冲击他西边的碉堡。与步兵并肩作战，直到{npc:9456}（20级精英）带着两名保镖到来，通常从南边出现，然后点击他尸体上方的旗帜。",

	-- Step 153: Seereth Stonebreak's camp
	-- {npc:4049} Seereth Stonebreak
	["{npc:4049}'s camp"] = "{npc:4049}的营地",

	-- Step 154: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak · {npc:11857} Makaba Flathoof
	["{npc:4049} and {npc:11857} share the camp on the road west to Stonetalon."] = "{npc:4049}和{npc:11857}同在向西通往石爪山脉的路旁营地。",
	-- {npc:4049} Seereth Stonebreak · {area:461} Windshear Crag
	["{npc:4049}: the Venture loggers at {area:461}"] = "{npc:4049}：{area:461}的风险投资公司樵夫",

	-- Step 155: Grimtotem camp
	["Grimtotem camp"] = "恐怖图腾营地",
	-- {npc:11857} Makaba Flathoof
	["The Grimtotem camp is just north of {npc:11857}, a short walk off the road: Ruffians and Mercenaries stand among the tents."] = "恐怖图腾营地就在{npc:11857}北边，离路不远：恶徒和雇佣兵站在帐篷间。",

	-- Step 156: Makaba Flathoof
	-- {npc:11857} Makaba Flathoof
	["Back down to {npc:11857}."] = "往回下行，找{npc:11857}。",
	-- {npc:11858} Grundig Darkcloud · {area:1076} Webwinder Path
	["{npc:11858} waits up the {area:1076}"] = "{npc:11858}在{area:1076}上方等着",

	-- Step 157: To Malaka'jin
	-- {area:2539} Malaka'jin
	["To {area:2539}"] = "前往{area:2539}",

	-- Step 158: Malaka'jin
	-- {npc:4049} Seereth Stonebreak · {area:2539} Malaka'jin
	["Follow the road on west from {npc:4049} into Stonetalon. The troll village of {area:2539} sits at the entrance of the canyon."] = "从 {npc:4049} 处继续沿路向西进入石爪山脉。巨魔村落 {area:2539} 就在峡谷入口。",
	-- {npc:12816} Xen'Zilla · {area:1076} Webwinder Path
	["{npc:12816}: the spiders along the {area:1076}"] = "{npc:12816}：{area:1076}沿途的蜘蛛",

	-- Step 159: Webwinder Path: kill these as you meet them
	-- {area:1076} Webwinder Path
	["{area:1076}: kill these as you meet them"] = "{area:1076}：沿途遇到就击杀",
	-- {area:2539} Malaka'jin · {npc:11858} Grundig Darkcloud · {object:19541} Deepmoss Eggs · {npc:3446} Mebok Mizzyrix
	-- plural, as words: Grimtotem Brutes = {npc:11912} Grimtotem Brute · Deepmoss Creepers = {npc:4005} Deepmoss Creeper
	["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers lurk in the webs on both sides of the path. Pick up {object:19541} among the webs for {npc:3446} as you go."] = "",
	-- {object:19541} Deepmoss Eggs · {area:1076} Webwinder Path
	["{object:19541}, along the eastern {area:1076} clear of Besseleth"] = "",

	-- Step 160: Webwinder Path: Deepmoss Venomspitters
	-- {area:1076} Webwinder Path
	-- plural, as words: Deepmoss Venomspitters = {npc:4007} Deepmoss Venomspitter
	["{area:1076}: Deepmoss Venomspitters"] = "",
	-- {area:1076} Webwinder Path
	-- plural, as words: Deepmoss Venomspitters = {npc:4007} Deepmoss Venomspitter
	["Work the Deepmoss Venomspitters along the eastern {area:1076} clear of Besseleth (21, elite) in the south-west web."] = "",

	-- Step 161: Ziz Fizziks
	-- {area:1076} Webwinder Path · {quest:1483} Ziz Fizziks · {area:461} Windshear Crag
	["The road climbs north as the {area:1076}. {quest:1483} has a hut where the road forks east to {area:461}."] = "道路向北攀升，即{area:1076}。{quest:1483}的小屋在道路向东分岔通往{area:461}的地方。",
	-- {quest:1483} Ziz Fizziks
	["{quest:1483}, inside"] = "{quest:1483}：在屋内",

	-- Step 162: Windshear Crag
	-- {area:461} Windshear Crag
	["East of Ziz, the Venture Company is clear-cutting {area:461}; one of the Operators carries the blueprints."] = "风险投资公司正在 菲兹克斯东面的 {area:461} 大肆伐木；其中一名操作员携带蓝图。",
	-- plural, as words: Venture Co. Loggers = {npc:3989} Venture Co. Logger
	["Venture Co. Loggers, all over the clear-cut"] = "风险投资公司樵夫，遍布砍伐过的林地",

	-- Step 163: Piznik
	-- {npc:4276} Piznik · {area:2160} Windshear Mine
	["{npc:4276}'s defence is hard alone at this level: grouping up is encouraged, look for people to do it with. Skip it if you are alone.\n{npc:4276} mines at the bottom of the {area:2160} on the east side of the crag, past its kobolds (levels 19-23). Talk to him, then keep him alive for five minutes while he mines: a dozen or more kobolds come at him in waves, melee fighters first, then casters, and the mine's own kobolds respawn into the fight. If he dies, the quest fails."] = "在这个等级，{npc:4276} 的防守任务很难独自完成：建议找人组队。独自一人就跳过。\n{npc:4276} 在山崖东侧的 {area:2160} 底部采矿，需要穿过其中的狗头人（19-23级）。与他交谈，然后在他采矿期间保护他存活五分钟：至少十二只狗头人会分批来袭，先是近战敌人，随后是施法者，矿洞原有的狗头人也会刷新并加入战斗。如果他死亡，任务就会失败。",
	-- {npc:4276} Piznik
	["{npc:4276}, below ground"] = "{npc:4276}：在地下",

	-- Step 164: Ziz Fizziks: Gerenzo's Orders
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}：在屋内",

	-- Step 165: Ziz Fizziks
	-- {npc:4201} Ziz Fizziks · {npc:3442} Sputtervalve · {area:392} Ratchet · {zone:1413} The Barrens
	["{npc:4201}: for {npc:3442}, beside {area:392}'s flight master at the end of the {zone:1413} & Stonetalon guide"] = "{npc:4201}：交给{area:392}飞行管理员旁的{npc:3442}，在{zone:1413}和石爪山脉指南结尾时交",

	-- Step 166: Kaya Flathoof
	-- {area:1076} Webwinder Path · {npc:11856} Kaya Flathoof · {npc:11858} Grundig Darkcloud · {area:2538} Camp Aparaje
	["On the way back down the {area:1076}, {npc:11856} is held in {npc:11858}'s hut at the bend in the road. Once you take her quest she walks straight off south-east to {area:2538}, the burned village, without waiting: stay close, or the quest fails.\nCareful: Three Grimtotems ambush her at the burned village and go for her, not you: pull them off her and kill their caster quickly."] = "沿{area:1076}返回下山的路上，{npc:11856}被关在道路拐弯处{npc:11858}的小屋里。接受她的任务后，她会立即向东南直奔被烧毁的村庄{area:2538}，不会等你：紧跟着她，否则任务失败。\n小心：三个恐怖图腾会在被烧毁的村庄伏击她，并且只攻击她而不是你：把它们从她身上拉开，尽快击杀其中的施法者。",
	-- {npc:11856} Kaya Flathoof · {npc:11858} Grundig Darkcloud
	["{npc:11856}, inside {npc:11858}'s hut"] = "{npc:11856}，在{npc:11858}的小屋里",

	-- Step 167: Malaka'jin
	-- {area:2539} Malaka'jin · {npc:12816} Xen'Zilla
	["West from the burned village to {area:2539}: {npc:12816} stands just outside it, before the village."] = "从被烧毁的村庄向西前往{area:2539}：{npc:12816}就在村外、进村之前。",

	-- Step 169: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak · {npc:11857} Makaba Flathoof
	["East along the road to {npc:4049} and {npc:11857}'s camp, on the way back out of Stonetalon."] = "离开石爪山脉的路上，沿道路向东到{npc:4049}和{npc:11857}的营地。",
	-- {npc:4049} Seereth Stonebreak · {quest:1063} The Elder Crone · {zone:1456} Thunder Bluff
	["{npc:4049}: {quest:1063}, Magatha in {zone:1456}, on the {zone:1456} stop ahead"] = "",
	-- {npc:11857} Makaba Flathoof · {npc:11864} Tammra Windfield · {area:460} Sun Rock Retreat · {zone:1413} The Barrens
	["{npc:11857}: keep it, {npc:11864} at {area:460} in the {zone:1413} & Stonetalon guide"] = "{npc:11857}：先留着，{zone:1413}和石爪山脉指南中交给{area:460}的{npc:11864}",
	-- {zone:1413} The Barrens · {area:1703} Mor'shan Rampart · {zone:1440} Ashenvale
	["The next guide goes north-east across the {zone:1413} to the {area:1703} and {zone:1440}."] = "下一份指南向东北穿过{zone:1413}，前往{area:1703}和{zone:1440}。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["At the {area:2362}"] = "在{area:2362}",
	-- ["Back down the beach, past the pirate camp: the crate of boots and the fragile crate with the lens sit at its south end."] = "沿海滩往回走，经过海盗营地：一箱靴子和装着镜片的易碎品箱在营地南端。",
	-- ["Back down the beach, past the pirate camp: the crate of boots and the fragile crate with the lens sit at its south end.\nSunscale raptors here count toward the heads."] = "沿海滩往回走，经过海盗营地：一箱靴子和装着镜片的易碎品箱在营地南端。\n这里的赤鳞迅猛龙也算在头的数量里。",
	-- ["Back down the {area:1076}: {npc:12816} stands just outside {area:2539}, before the village."] = "沿{area:1076}返回下方：{npc:12816}就在{area:2539}外、进村之前。",
	-- ["Back east over the bridge and up the trail to {npc:5900}'s shrine again. {npc:5900} makes {item:6636} from the tar and pouch. Use it by the brazier next to him to reveal the {npc:5893}, kill it for the {item:6655}, then place the ember in the brazier."] = "向东返回，过桥后沿小径上山，再次前往{npc:5900}的神龛。{npc:5900}会用焦油和袋子制作{item:6636}。在他旁边的火盆处使用，显现出{npc:5893}，击杀它取得{item:6655}，然后将余烬放进火盆。",
	-- ["Back north into {area:378} on the way to the Crossroads: {npc:3387} takes the thunderhawk wings. Warriors: {npc:6394} first, before the antennae fade."] = "返回十字路口途中向北进{area:378}：把雷鹰的翅膀交给{npc:3387}。战士：趁触角还没消失，先找{npc:6394}。",
	-- ["Back to the Razormane camp. Geomancers and Defenders hold its eastern half; {npc:3438} walks among them."] = "回到钢鬃营地。钢鬃地卜师和钢鬃防御者占据营地东半部；{npc:3438}在他们中间走动。",
	-- ["Back west along the road."] = "沿道路向西返回。",
	-- ["Back west to the road and over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together."] = "向西回到大路，过{area:814}上的桥。{area:379}就在{zone:1413}一侧的桥头上方。{npc:3337}、{quest:809}和{npc:5810}站在一起。",
	-- ["Bristleback Geomancers"] = "刺背地卜师",
	-- ["Burning Blade Cultists hold {area:1898} in northern {area:14}; they drop the {item:6652}. The {item:5026} comes from the Razormane on your next visit to their camp."] = "火刃祭司占据{area:14}北部的{area:1898}；它们掉落{item:6652}。{item:5026}在你下次去钢鬃营地时从钢鬃野猪人身上获得。",
	-- ["Burning Blade Cultists hold {area:1898} in northern {zone:1411}; they drop the {item:6652}. The {item:5026} comes from the Razormane on your next visit to their camp."] = "火刃祭司占据{zone:1411}北部的{area:1898}；它们掉落{item:6652}。{item:5026}在你下次去钢鬃营地时从钢鬃野猪人身上获得。",
	-- ["Cast {spell:18960}. Tauren: join the two pendant halves at the {area:2362}, on the north-west shore of the lake, before you see {npc:11802} in {area:2361}. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "施放{spell:18960}。牛头人：先在湖西北岸的{area:2362}合并两半坠饰，再去{area:2361}找{npc:11802}。{npc:11802}站在建筑楼上：从室内上楼，箭头无法区分楼层。",
	-- ["East from {npc:261366} toward the {area:382}: {npc:9316} stands at the camp on the road north of the Crossroads."] = "从{npc:261366}向东朝{area:382}走：{npc:9316}站在十字路口北边道路旁的营地里。",
	-- ["East of Ziz, the Venture Company is clear-cutting {area:461}; one of the Operators carries the blueprints. {npc:4276} mines in the small mine on the east side: stay with him while he mines, Venture Co. thugs come for him.\nCareful: The kobolds arrive in waves. The first wave is melee fighters, and the second adds casters to the mix. Regular mobs in the mine respawn quickly and can join the fight while the waves are coming. A group is recommended."] = "风险投资公司正在 菲兹克斯 东面的{area:461}大肆伐木；其中一名操作员携带蓝图。{npc:4276}在东侧的小矿洞采矿：采矿期间守在他身旁，风险投资公司的打手会来袭击他。\n小心：狗头人会分批到来。第一波是近战敌人，第二波还会加入施法者。矿洞里的普通怪刷新很快，可能在抵御波次时加入战斗。建议组队。",
	-- ["East to the beach, at the south end of the pirate camp: the crate of boots and the fragile crate with the lens sit there, a short walk north of {area:385}."] = "向东到海滩，在海盗营地南端找装靴子的箱子和装镜片的易碎品箱子；那里就在{area:385}北边不远处。",
	-- ["East to the {area:1703}; {npc:9316} stands at the camp just south of it."] = "向东前往{area:1703}；{npc:9316}站在其南边不远的营地。",
	-- ["East to {area:392}, on the coast."] = "向东前往海岸上的{area:392}。",
	-- ["Fly back to the Crossroads; the road west to Stonetalon starts at {npc:3389}'s bunkers."] = "飞回十字路口；向西通往石爪山脉的道路从{npc:3389}的碉堡起始。",
	-- ["Fly from the Crossroads to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}. {spell:499} and {spell:526} follow in {zone:1450} on the same trip, then {npc:11798} flies you back here and on to {area:392}."] = "从十字路口飞往{area:1638}，学习20级技能：{npc:3033}在{area:1639}。{spell:499}和{spell:526}随后在同一趟行程中于{zone:1450}学习，然后{npc:11798}会载你飞回这里，再飞往{area:392}。",
	-- ["Fly from the Crossroads to {area:1638}: {npc:3033} trains you on {area:1639}."] = "从十字路口飞往{area:1638}：{npc:3033}在{area:1639}提供训练。",
	-- ["Fly from {zone:1456} on to {area:392}."] = "从{zone:1456}继续飞往{area:392}。",
	-- ["Fly on to {area:392} from Doras on the tower in the {object:172982}."] = "在{object:172982}的塔楼上找多拉斯，继续飞往{area:392}。",
	-- ["Fly to {area:1638} to train: {npc:3033} is on {area:1639}."] = "飞往{area:1638}训练：{npc:3033}在{area:1639}。",
	-- ["Follow the road east to the outpost above the {area:814}."] = "沿道路向东前往{area:814}上方的哨站。",
	-- ["Follow the road south-east to {area:392} on the coast."] = "沿道路向东南前往海岸上的{area:392}。",
	-- ["Follow the road south-east to {area:392} on the coast: {npc:3391} and {npc:7161} at the north end of town, {npc:3442} and {npc:16227}, {npc:3446} and the {object:3972} poster, then {quest:1492} on the dock on the way out south."] = "沿路向东南前往海岸的{area:392}：镇子北端找{npc:3391}和{npc:7161}，然后是{npc:3442}和{npc:16227}、{npc:3446}和{object:3972}告示，最后向南离开时在码头找{quest:1492}。",
	-- ["Head north from the Crossroads to {area:384} and fill the {item:15842} at the {object:19464}, then back to {npc:3448} in the Crossroads. No {skill:182}? {npc:3490} beside him sells {item:2449}, three at a time until he restocks."] = "从十字路口向北前往{area:384}，在{object:19464}装满{item:15842}，再回十字路口找{npc:3448}。没有{skill:182}？他旁边的{npc:3490}出售{item:2449}，每次补货前有三个存货。",
	-- ["In from the north gate: {npc:3464} first, {npc:3338} by the inn, {npc:3448} at the south gate, then up to {npc:3449} and {npc:3429} on the tower platform, where the flight master stands."] = "从北门进来：先找{npc:3464}，再找旅店旁的{npc:3338}和南门的{npc:3448}，然后上到飞行管理员所在的塔楼平台，找{npc:3449}和{npc:3429}。",
	-- ["In from the north gate: {npc:3464}, {npc:3449} on the tower platform, {npc:3338} by the inn, then {npc:3448} and Mura at the south gate. The next guide starts here and takes you to {zone:1454} and the zeppelin to {zone:1420}."] = "从北门进来：{npc:3464}，塔楼平台上的{npc:3449}，旅店旁的{npc:3338}，然后是南门的{npc:3448}和穆拉。下一份指南从这里开始，带你前往{zone:1454}并乘飞艇前往{zone:1420}。",
	-- ["In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates sit at its eastern end.\nPlainstriders here count toward the beaks."] = "营地里，钢鬃寻水者和钢鬃织棘者占据西半部，钢鬃猎手在中部；补给箱在营地东端。\n这里的陆行鸟也算在喙的数量里。",
	-- ["In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates sit at its eastern end.\nPlainstriders here count toward the beaks.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "营地里，钢鬃寻水者和钢鬃织棘者占据西半部，钢鬃猎手在中部；补给箱在营地东端。\n这里的陆行鸟也算在喙的数量里。\n小心：钢鬃食肉者和钢鬃狂战士（18-19级）是精英；它们站在营地东北部的补给箱旁：把野猪人一只一只地从它们身边引开。",
	-- ["Keep it: {quest:3923} stands outside {zone:1454}; a later guide hands it in"] = "留着：{quest:3923}站在{zone:1454}外；之后的指南会交还",
	-- ["Kolkar Wranglers and Stormers hold the camps south of {npc:3389}."] = "科卡尔牧民和科卡尔召雷师占据{npc:3389}南边的营地。",
	-- ["Kolkar camps"] = "科卡尔营地",
	-- ["Leave {zone:1454} by the main gate and follow the road south through {zone:1411}, then west over the {area:814} bridge: {area:379} sits just above it on the {zone:1413} side. {npc:3337}, {quest:809} and {npc:5810} stand together."] = "从正门离开{zone:1454}，沿路向南穿过{zone:1411}，再向西过{area:814}上的桥：{area:379}就在桥北侧的{zone:1413}一边。{npc:3337}、{quest:809}和{npc:5810}站在一起。",
	-- ["Level 20"] = "20级",
	-- ["North to the {area:383}. {npc:3682} camps below the hills; {npc:261366}, the hermit on the ridge behind him, has work for you only once {npc:3682} sends you up."] = "向北前往{area:383}。{npc:3682}在山下扎营；他身后山脊上的隐士{npc:261366}要等{npc:3682}派你上去后才会给你任务。",
	-- ["North to the {area:383}: {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "向北前往{area:383}：{quest:876}带领西边山丘中的巫翼鹰身人。\n注意：进入的路会经过隐身的巫翼伏击者和一只巡逻的精英鹰身人。",
	-- ["North up the road from {area:2539}: {npc:11858} and his Grimtotem Brutes hold the bend in the road, and the Deepmoss Creepers and Venomspitters lurk in the webs on both sides of the path all the way up."] = "从{area:2539}沿路向北：{npc:11858}和恐怖图腾蛮兵占据道路拐弯处，深苔爬行者和深苔毒蜘蛛一路潜伏在道路两侧的蛛网中。",
	-- ["North up the {area:458} to the Crossroads: {npc:3432} stands by the inn, {npc:3428} west of the north gate."] = "沿{area:458}向北到十字路口：{npc:3432}在旅店旁，{npc:3428}在北门西边。",
	-- ["North up the {area:458} to the Crossroads: {npc:3432} stands by the inn, {npc:3428} west of the north gate. Keep the {item:5075}: {npc:3430} takes it on the next stop in {area:378}."] = "沿{area:458}向北到十字路口：{npc:3432}在旅店旁，{npc:3428}在北门西边。留着{item:5075}：下一站到{area:378}时交给{npc:3430}。",
	-- ["North-east to the {area:1703}; {npc:9316} stands at the camp just south of it."] = "向东北前往{area:1703}；{npc:9316}站在其南边不远的营地。",
	-- ["Oasis Snapjaws crawl around {area:387}, south-west of the Crossroads, and around the {area:388}."] = "绿洲钳嘴龟在十字路口西南方的{area:387}周围，以及{area:388}周围爬行。",
	-- ["Oasis Snapjaws crawl around {area:387}, south-west of the {area:380}, and around the {area:388}."] = "{npc:3461}在{area:380}西南方的{area:387}周围和{area:388}周围爬行。",
	-- ["On the way east to {quest:881}: Sunscale Scytheclaws prowl the plains east of the {area:383}; any of them can drop an {item:5055} for {npc:3446} in {area:392}."] = "向东前往{quest:881}的路上：赤鳞镰爪龙在{area:383}东边的平原上游荡；它们都有可能掉落{item:5055}，交给{area:392}的{npc:3446}。",
	-- ["On the way north-east to {npc:9316}: Sunscale Scytheclaws prowl the plains east of the {area:383}; any of them can drop an {item:5055} for {npc:3446} in {area:392}."] = "向东北前往{npc:9316}的途中：赤鳞镰爪龙在{area:383}东边的平原上徘徊；任何一只都可能掉落{item:5055}，交给{area:392}的{npc:3446}。",
	-- ["Over the {area:814} bridge below {area:379} and south along the {zone:1411} bank to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "过{area:379}下方的{area:814}桥，沿{zone:1411}岸边向南，走到一条攀上山的窄路：{npc:5900}看守着山顶的神龛。上山时注意边缘，下山时原路返回。",
	-- ["Plainstriders and Sunscale raptors roam the plains all around the {area:380}, thickest to the north."] = "平原陆行鸟和赤鳞迅猛龙在{area:380}四周的平原上游荡，北边最多。",
	-- ["Plainstriders and raptors"] = "陆行鸟和迅猛龙",
	-- ["Raptor nests"] = "迅猛龙巢穴",
	-- ["Savannah Patriarchs roam the plains east of the hills, and the Sprung Traps lie among them. {quest:876} leads the Witchwing harpies in the hills to the west.\nCareful: The route in passes stealthed Harpy Ambushers and an elite harpy that patrols."] = "草原狮王在山丘东边的平原游荡，爆炸陷阱散落其间。{quest:876} 带领着西边山丘中的巫翼鹰身人。\n小心：进去的路线会经过潜行的鹰身人伏击者，以及一只巡逻的精英鹰身人。",
	-- ["South of Camp Taurajo, the Silithid Mounds dot the {area:390}; the eggs lie in them, and Silithid Swarmers come out to defend them.\nCareful: Silithid Swarmers in the area release many tiny adds that interrupt spells; damage shields such as Thorns kill them in one hit."] = "陶拉祖营地南边的{area:390}散布着异种蝎土丘；卵就在里面，异种群居蝎会出来保护它们。\n小心：这里的异种群居蝎会放出大量打断施法的小怪；荆棘术等伤害护盾可以一下将其击杀。",
	-- ["South to {npc:3389}'s watch post on the Kolkar border."] = "向南前往{npc:3389}在科卡尔边界的哨站。",
	-- ["South-east of the Crossroads. Test the seeds at the bubbling fissure on the oasis' east bank."] = "十字路口东南方。在绿洲东岸冒泡的裂隙处试种种子。",
	-- ["South-east of the Crossroads. Test the seeds at the bubbling fissure on the oasis' east bank; {npc:3448} takes the result on the next Crossroads stop, so carry on north-west to the {area:383} from here."] = "十字路口东南方。在绿洲东岸冒泡的裂隙处试种种子；下次到十字路口时再把结果交给{npc:3448}，所以从这里继续向西北前往{area:383}。",
	-- ["South-east of the {area:380}. Test the seeds at the bubbling fissure on the oasis' east bank."] = "在{area:380}东南方。在绿洲东岸冒泡的裂缝处测试种子。",
	-- ["South-east on the way back to the {area:380}: {quest:881}, a white lion, prowls the plains north of the Razormane camp.\nCareful: Savannah Huntresses roam around the lair. They respawn quickly and often join the fight alongside {quest:881}, so clear them out before you blow the horn.\nSunscale raptors here count toward the heads."] = "返回{area:380}时向东南走：{quest:881}是一头白狮，在钢鬃营地北边的平原上徘徊。\n注意：草原女猎手在巢穴周围游荡。她们刷新很快，经常和{quest:881}一起加入战斗，所以吹号角前先清掉她们。\n这里的赤鳞迅猛龙也算在头的数量里。",
	-- ["South-west from {area:392} across the plains to the {area:1697}: the three nests sit together south-west of the oasis, and Sunscale Scytheclaws guard them."] = "从{area:392}向西南穿过平原，到达{area:1697}：三个巢穴聚在绿洲西南方，由赤鳞镰爪龙看守。",
	-- ["South-west from {area:392} across the plains to the {area:1697}: the three nests sit together south-west of the oasis, and Sunscale Scytheclaws guard them. Each nest needs a {item:5165}: kill Sunscale raptors (most drop one) until you have three, then use a feather at each nest."] = "从{area:392}向西南穿过平原，到达{area:1697}：三个巢穴聚在绿洲西南方，由赤鳞镰爪龙看守。每个巢穴需要一根{item:5165}：击杀赤鳞迅猛龙（大多会掉落一根），收集到三根后，在每个巢穴处各使用一根羽毛。",
	-- ["Southsea beach"] = "南海海滩",
	-- ["Still short of seven? Plainstriders are thickest on the plains north of the {area:380}, along the road north."] = "还不够七个？{area:380}北边沿北向道路的平原上陆行鸟最多。",
	-- ["Still short of twelve? Sunscale Lashtails and Screechers roam the plains north-east of the Crossroads, on the way back south from {quest:881}'s lair."] = "还没凑够十二个？从{quest:881}巢穴向南返回途中，十字路口东北边的平原上有赤鳞鞭尾龙和赤鳞尖啸龙。",
	-- ["Still short of twelve? The Sunscale Screechers are thickest on the plains around {quest:881}'s lair, north of the Razormane camp."] = "还不够十二个？钢鬃营地北边、{quest:881}巢穴周围的平原上赤鳞尖啸龙最多。",
	-- ["Sunscale Scytheclaws hunt the plains around the {area:1697}; they drop the horns. {npc:3446} takes them when the escort brings you back to {area:392}.\nSouth-east toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "赤鳞镰爪龙在{area:1697}周围的平原上觅食，会掉落角。护送任务带你回到{area:392}时，交给{npc:3446}。\n向东南朝海岸走：被偷走的银币在{area:385}西北方的迅猛龙巢中。",
	-- ["Sunscale raptors here count toward the heads."] = "这里的赤鳞迅猛龙也算在头的数量里。",
	-- ["Sunscale raptors roam the plains north and east of the {area:380}, and about three in four drop a head: kill the ones you pass on the way. Careful: Sunscale Screechers call nearby allies within 30 yd once below 30% health."] = "赤鳞迅猛龙在{area:380}北边和东边的平原上游荡，大约四只中有三只掉落头：杀掉沿途遇到的。注意：赤鳞尖啸龙生命值低于30%时会呼叫30码内的同伴。",
	-- ["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. {npc:3432}'s wife lies at their north edge, on your way south. Leave the quilboar for now: {npc:3430} in {area:378} wants the same camps cleared. {quest:883}, a grey kodo, sometimes wanders here: his hoof starts a quest."] = "刺背野猪人营地分布在 {area:378} 北面的平原上，位于 {area:458} 两侧。{npc:3432} 的妻子就在营地北边缘，南下时会经过。暂时先别杀野猪人：{area:378} 的 {npc:3430} 也要你清理这些营地。灰色科多兽 {quest:883} 有时会在这里游荡：它的蹄子可以触发任务。",
	-- ["The Razormane camp lies east of the {area:380}. Warriors: the {object:58369} stands in the camp. Shamans: the quilboar drop the {item:5026}.\nCareful: The chest stands next to a broken wagon, guarded by a pair of Razormanes, including hunters that can pull more quilboar into the fight."] = "钢鬃营地位于{area:380}东边。战士：{object:58369}在营地里。萨满祭司：野猪人掉落{item:5026}。\n注意：箱子在一辆破马车旁，由两个钢鬃野猪人看守，其中包括会把更多野猪人拉进战斗的猎手。",
	-- ["The Savannah Prowlers hunt the plains between town and the Razormane camp to the east. In the camp, Water Seekers and Thornweavers hold the western half, Hunters the middle; the supply crates sit at its eastern end."] = "草原徘徊者在镇子和东边钢鬃营地之间的平原上狩猎。营地里，钢鬃寻水者和钢鬃织棘者占据西半部，钢鬃猎手在中部；补给箱在营地东端。",
	-- ["The Witchwing Slayers hold the western {area:383}; they wear the rings."] = "巫翼杀戮者占据{area:383}西部；戒指在它们身上。",
	-- ["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the same mounds until you have five, then take them straight to {npc:6394} in {area:378}, before the thunderhawks. Careful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds; Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds. A {npc:3253} (24, rare) also wanders the mounds: leave it."] = "触角掉落十五分钟后会消失：在同一批虫丘击杀异种虫群和异种蝎爬行者，直到凑满五个，然后在坐雷鹰之前直接交给{area:378}的{npc:6394}。小心：异种虫群（21-22级）在战斗内外都会施放{npc:4196}，引来数只小怪；异种蝎爬行者（20-21级）在战斗中会定期施放{npc:5781}，召出额外的小怪。还有一只{npc:3253}（24级，稀有）在虫丘间游荡：别管它。",
	-- ["The antennae vanish fifteen minutes after they drop: kill the Silithid Swarmers and Creepers at the {area:390}' mounds, just south of {npc:3387}'s thunderhawks, until you have five, then take them straight to {npc:6394} in {area:378}.\nCareful: Silithid Swarmers (level 21-22) cast {npc:4196} both in and out of combat, which brings several small adds. Silithid Creepers (level 20-21) periodically cast {npc:5781} in combat, which spawns extra adds."] = "触角掉落后十五分钟就会消失：在{area:390}的土丘处击杀异种群居蝎和异种爬行者，就在{npc:3387}要你猎杀的雷鹰南边，收集五根后立刻交给{area:378}的{npc:6394}。\n小心：异种群居蝎（21-22级）无论是否在战斗中都会施放{npc:4196}，召来数只小怪。异种爬行者（20-21级）会在战斗中定期施放{npc:5781}，生成额外小怪。",
	-- ["The pirates camp on the beach south of {area:392}. The piles of complicated parts lie in the sand among them."] = "海盗在{area:392}南边的海滩上扎营。一堆错综复杂的零件散落在他们之间的沙子里。",
	-- ["The pirates camp on the beach south of {area:392}. The piles of complicated parts lie in the sand among them.\nThe pirates camp on the beach south of {area:392}; {npc:3467} stands at its southern end."] = "海盗在{area:392}南方海滩扎营。复杂零件堆就在营地间的沙地上。\n海盗在{area:392}南方海滩扎营；{npc:3467}站在营地最南端。",
	-- ["The pirates camp on the beach south of {area:392}: the piles of complicated parts lie in the sand among them, and {npc:3467} stands at the camp's southern end."] = "海盗在{area:392}南方海滩扎营：复杂零件堆散落在营地间的沙地上，{npc:3467}站在营地最南端。",
	-- ["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers."] = "水池就在{npc:3389}北边。走进水里即可探索；给赫布瑞姆的丰满的蘑菇长在水池周围。杀死途中的每个科卡尔半人马获取护腕。",
	-- ["The pools lie just north of {npc:3389}. Walk into the water to explore them; the Laden Mushrooms for Helbrim grow around them. Kill every Kolkar you pass for bracers. {npc:3394} stands in the Kolkar camp west of the pools."] = "水池就在{npc:3389}北边。走进水里即可探索；给赫布瑞姆的丰满的蘑菇长在水池周围。杀死途中的每个科卡尔半人马获取护腕。{npc:3394}站在水池西边的科卡尔营地里。",
	-- ["The three nests sit together in the {area:1697} south-west of the oasis; Sunscale Scytheclaws guard them."] = "三个巢穴一起位于绿洲西南方的{area:1697}；赤鳞镰爪龙守卫着它们。",
	-- ["The thunder lizards across the river"] = "河对岸的雷霆蜥蜴",
	-- ["The tool buckets with the slugs lie around the Venture Co. drill site in the {area:382}, east of {npc:9316}."] = "装有高强度齿轮的工具桶散落在{npc:9316}东边{area:382}中的风险投资公司钻探点周围。",
	-- ["The {area:383}"] = "{area:383}",
	-- ["The {object:3972} poster: {npc:3467} comes on the next {area:392} stop too"] = "{object:3972}告示：{npc:3467}也留到下一次来{area:392}时再做",
	-- ["The {object:4141} stands at the Venture Co. research site west of the {area:382}. Close the three valves around the drill, use the console again, then take the {item:5089} from {npc:3471} beside it."] = "{object:4141}位于{area:382}西边的风险投资公司研究站。关闭钻机周围的三个阀门，再次使用控制台，然后从旁边的{npc:3471}身上拿到{item:5089}。",
	-- ["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:209797} (level 20 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "这些是精英怪：建议组队，找人一起做。{npc:209797}（20 级精英）需要两人小队。独自一人就跳过：路线会让你打怪补回这部分经验。",
	-- ["Thun'grim camps beside the road from the {area:380} to {area:392}. The {object:58369} sits in the south of the Razormane camp just north of him."] = "索恩格瑞姆在从{area:380}到{area:392}的路旁扎营。{object:58369}在他北边不远的钢鬃营地南部。",
	-- ["Thunder Lizards and Lightning Hides graze just across the bridge below {area:379}."] = "雷霆蜥蜴和闪电蜥蜴就在{area:379}下方桥对面吃草。",
	-- ["Thunder Lizards and Lightning Hides graze just across the bridge below {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "雷霆蜥蜴和闪电蜥蜴就在{area:379}下方桥对面吃草。\n小心：12级精英哈利科尔在{area:369}的蜥蜴群中游荡：拉怪前先留意他的位置。",
	-- ["Thunder lizards across the river"] = "河对岸的雷霆蜥蜴",
	-- ["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard, roams among them: his Tailspike starts a quest."] = "电角蜥蜴在{area:378}正南的平原上吃草。{quest:884}是一只蓝色的雷霆蜥蜴，在它们中间游荡：它的尾刺可以开始一个任务。",
	-- ["Train your level 20 ranks in {area:1637} now: fly from {npc:3615} on the Crossroads' tower."] = "现在去{area:1637}学习20级技能：在十字路口塔楼上找{npc:3615}乘坐飞行坐骑。",
	-- ["Verog walks with the Kolkar at the {area:388}: later, in the 19-23 {area:17} guide"] = "维罗格和科卡尔半人马一起在{area:388}走动：稍后，在19-23级{area:17}指南中",
	-- ["Walk back south to the {area:380}. The next guide starts here and takes you to {zone:1454} and the zeppelin to {zone:1420}."] = "向南走回{area:380}。下一份指南从这里开始，带你前往{zone:1454}并乘飞艇前往{zone:1420}。",
	-- ["Walk back west along the road to the {area:380}."] = "沿道路向西走回{area:380}。",
	-- ["Warriors: take {quest:1824} from {npc:6394} now: it runs for 30 minutes from the accept. The eggs and the antennae come first, at the same mounds, then straight back to {npc:6394}; the thunderhawks after."] = "战士：现在就从{npc:6394}处接取{quest:1824}：接受后限时30分钟。先在同一批虫丘收集蛋和触角，然后直接返回{npc:6394}处；雷鹰之后再打。",
	-- ["West from the mine to {npc:9316}'s camp, then south down the road to the Crossroads."] = "从矿区向西到{npc:9316}的营地，再沿路向南到十字路口。",
	-- ["West to the {area:383}. The Witchwing harpies nest all over them; any of them can drop a talon. {quest:819} lies in their hills."] = "向西前往{area:383}。巫翼鹰身人在那里到处筑巢；任何一只都可能掉落爪子。{quest:819}就在它们的山丘中。",
	-- ["West to the {area:383}. The Witchwing harpies nest all over them; any of them can drop a talon. {quest:819} lies in their hills. Savannah Prowlers hunt the plains between {npc:3389} and the hills: take their claws on the way.\nCareful: There are 2 Witchwing Ambushers (level 17-18). They stay stealthed with Sneak while out of combat."] = "向西前往{area:383}。巫翼鹰身人在那里到处筑巢；任何一只都可能掉落爪子。{quest:819}就在它们的山丘中。草原徘徊者在{npc:3389}和山丘之间的平原上狩猎：顺路收集它们的爪子。\n注意：有2个巫翼伏击者（等级17-18）。它们脱离战斗时保持潜行。",
	-- ["While you are in the camp: {npc:3429}'s Water Seekers and Thornweavers in its western half, the Hunters in the middle, the supply crates at its eastern end."] = "既然在营地里：{npc:3429}要的钢鬃寻水者和钢鬃织棘者在西半部，钢鬃猎手在中部，补给箱在营地东端。",
	-- ["While you are in the camp: {npc:3429}'s Water Seekers and Thornweavers in its western half, the Hunters in the middle, the supply crates at its eastern end.\nCareful: Razormane Flesheaters and Berserkers (18-19) are elites; they stand in the camp's north-east, beside the supply crates: pull the quilboar away from them one at a time."] = "既然在营地里：{npc:3429}要的钢鬃寻水者和钢鬃织棘者在西半部，钢鬃猎手在中部，补给箱在营地东端。\n小心：钢鬃食肉者和钢鬃狂战士（18-19级）是精英；它们站在营地东北部的补给箱旁：把野猪人一只一只地从它们身边引开。",
	-- ["Your {area:718} quests, if you have not taken them yet: {npc:3446} beside the {object:3972} poster, {npc:3665} on the dock by the flight master. The run is later in this guide, after {npc:3396}."] = "你的{area:718}任务，如果还没接：{object:3972}告示旁的{npc:3446}，以及飞行管理员旁码头上的{npc:3665}。地下城之行在本指南稍后，在{npc:3396}之后。",
	-- ["Zhevra"] = "斑马",
	-- ["Zhevra Runners graze north and east of town."] = "快步斑马在镇子北边和东边吃草。",
	-- ["grind on {npc:3263}"] = "刷{npc:3263}",
	-- ["{area:1898} cultists"] = "{area:1898}的祭司",
	-- ["{area:380} is your base for this guide. Everyone you need stands within a few steps of the inn."] = "{area:380}是本指南的大本营。你要找的人都在旅店几步之内。",
	-- ["{area:385}, on the coast just south of the pirate camp. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls, and they are why the hold waits until now.\nCareful: Each named target is linked to a healer and guards, and Fairmount has three extra marines with her. Killing the healer first makes the fight easier."] = "{area:385}在海盗营地南边不远处的海岸上。塞拉摩水兵和塞拉摩医师（15-16级）掉落勋章；{npc:3393}（20级）和两名炮手（19级）在堡垒内及城墙上，因此现在才来这里。\n小心：每个具名目标都与一名治疗者和守卫联动，法莫斯身边还额外有三名水兵。先击杀治疗者会轻松些。",
	-- ["{item:15885}: use a half at the {area:2362}"] = "{item:15885}：在{area:2362}使用其中一半",
	-- ["{npc:3337}: {quest:840}, from {zone:1411}"] = "{npc:3337}：{quest:840}，来自{zone:1411}",
	-- ["{npc:3338} by the inn first, then the innkeeper, Helbrim by the north gate, {npc:3429} and {npc:3449} on the tower platform, {npc:3432} by the inn, and {npc:3448} at the south gate on the way out."] = "先找旅店旁的{npc:3338}，再找旅店老板、北门旁的赫布瑞姆、塔楼平台上的{npc:3429}和{npc:3449}、旅店旁的{npc:3432}，出门时再找南门的{npc:3448}。",
	-- ["{npc:3389}: {npc:3395} walks with the Kolkar at the {area:388}, later"] = "{npc:3389}：{npc:3395}在{area:388}的科卡尔中游荡，稍后再做",
	-- ["{npc:3391}: the crates lie at the south end of the beach camp, on the walk to {area:385} at 18"] = "{npc:3391}：箱子在海滩营地南端，18级前往{area:385}时顺路拿",
	-- ["{npc:3395} doesn't wander on his own: he comes out when you kill the Kolkar centaurs at the {area:388}, south-east of the Crossroads. Keep killing them around the oasis until he appears. Test {npc:3448}'s seeds at the bubbling fissure on the oasis' east bank while you are there."] = "{npc:3395}不会自己游荡：在十字路口东南方的{area:388}击杀科卡尔半人马时他才会出现。在绿洲周围持续击杀，直到他出现。趁在那里，到绿洲东岸冒泡的裂隙处测试{npc:3448}的种子。",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the Crossroads."] = "{npc:3395}在十字路口东南方{area:388}的科卡尔中游荡。",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the Crossroads. Oasis Snapjaws crawl in the water around it: their shells are for {npc:3448}."] = "{npc:3395}在十字路口东南方{area:388}的科卡尔中游荡。绿洲钳嘴龟在周围的水中爬行：它们的壳交给{npc:3448}。",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the Crossroads. Test {npc:3448}'s seeds at the bubbling fissure on the oasis' east bank while you are there."] = "{npc:3395}在十字路口东南方{area:388}的科卡尔中游荡。趁在那里，到绿洲东岸冒泡的裂隙处测试{npc:3448}的种子。",
	-- ["{npc:3396} leads the Kolkar on the west shore of {area:387}, south of {npc:3389}. He walks that shore, from about 46,36 in the north to 46,42 in the south: if he isn't at the arrow, follow the shore until you meet him. Hand his head to {npc:3389} on your last Crossroads stop."] = "{npc:3396}带领科卡尔盘踞在{npc:3389}南边的{area:387}西岸。他沿岸游走，北端约46,36，南端约46,42：若箭头处没看到他，就沿岸寻找。最后一次到十字路口时，把他的头交给{npc:3389}。",
	-- ["{npc:3428}: the eggs are in the {area:390}, south of {area:378}, after the {zone:1454} trip"] = "{npc:3428}：卵在{area:378}南边的{area:390}，去过{zone:1454}后再做",
	-- ["{npc:3442} in {area:392}: later, on the way"] = "{area:392}的{npc:3442}：稍后，顺路",
	-- ["{npc:3446}, beside the {object:3972} poster"] = "{npc:3446}，在{object:3972}告示旁边",
	-- ["{npc:3446}, beside the {object:3972} poster: take it now if he did not offer it on the first {area:392} stop"] = "{object:3972}告示旁的{npc:3446}：如果第一次到{area:392}时他没提供这个任务，现在接取",
	-- ["{npc:3446}, beside the {object:3972} poster: the Sunscale raptors come on the next {area:392} stop, at 18"] = "{object:3972}告示旁的{npc:3446}：赤鳞迅猛龙留到下一次来{area:392}时（18级）再做",
	-- ["{npc:3448}: the Oasis Snapjaws at the {area:388}, with {npc:3395}"] = "{npc:3448}：{area:388}的绿洲钳嘴龟，和{npc:3395}一起做",
	-- ["{npc:3615}, the wind rider master"] = "{npc:3615}，双足飞龙管理员",
	-- ["{npc:4049}: {quest:1063}, Magatha in {zone:1456}, on the next guide's way back from Zoram'gar"] = "{npc:4049}：{quest:1063}，找{zone:1456}的玛加萨，在下一篇指南从佐拉姆加返回的路上",
	-- ["{npc:5878} camps beside the road from the Crossroads to {area:392}. The {object:58369} sits in the south of the Razormane camp just north of him."] = "{npc:5878}在十字路口通往{area:392}的路旁扎营。{object:58369}在他北边不远处钢鬃营地的南部。",
	-- ["{npc:5878} camps beside the road from the {area:380} to {area:392}. The {object:58369} sits in the south of the Razormane camp just north of him."] = "{npc:5878}在从{area:380}到{area:392}的路旁扎营。{object:58369}在他北边不远的钢鬃营地南部。",
	-- ["{npc:5899}'s hut stands on the ridge above the quilboar watering hole, south of {area:378}: fill the {item:7766} at the watering hole below it."] = "{npc:5899}的小屋在{area:378}南边、野猪人水池上方的山脊上：到屋下的水池装满{item:7766}。",
	-- ["{npc:5900} makes {item:6636} from the tar and pouch. Use it by the brazier next to him to reveal the {npc:5893}, kill it for the {item:6655}, then place the ember in the brazier."] = "{npc:5900}用焦油和材料袋制作{item:6636}。在他旁边的火盆处使用它，显现出{npc:5893}，杀死它获得{item:6655}，然后把余烬放进火盆。",
	-- ["{npc:5900} waits on the riverbank south of {area:379}, across the bridge."] = "{npc:5900}在{area:379}南边、桥对面的河岸上等候。",
	-- ["{npc:5901} waits on the hill south of {area:392}, on your way north."] = "{npc:5901}在{area:392}南边的山上等候，就在你北上的路上。",
	-- ["{npc:5907} stands on the ridge north of the Razormane camp."] = "{npc:5907}站在钢鬃营地北边的山脊上。",
	-- ["{object:3972} poster"] = "{object:3972}告示",
	-- ["{quest:3301}: the {area:228} in {zone:1421}, next guide"] = "{quest:3301}：{zone:1421}的{area:228}，下一份指南",
	-- ["{quest:865}, if still open: Sunscale Scytheclaws prowl among the lions"] = "如果 {quest:865} 还没完成：赤鳞镰爪龙就在狮群之间游荡",
	-- ["{quest:881}, a white lion, prowls the plains north of the Razormane camp."] = "{quest:881}是一头白狮，在钢鬃营地北边的平原上徘徊。",
	-- ["{quest:882}, a big Sunscale raptor, only comes to a fresh kill: loot a {item:10338} from a zhevra, then use it at the {object:147538} north-west of {area:392}, north of the road to the Crossroads, and be ready when he arrives."] = "大型赤鳞迅猛龙{quest:882}只会被新鲜猎物吸引：先从斑马身上拾取{item:10338}，再到{area:392}西北方、通往十字路口的道路北边，在枯树旁使用，并准备迎战。",
	-- ["{zone:1454}'s level 20 class quests come right after the Crossroads, and they are offered only from 20. Still short of 20? The Bristleback Geomancers (19-20) hold {area:1700} around you: kill them until level 20. Or, with a group, run the {area:718} dungeon instead."] = "{zone:1454}的20级职业任务紧接在十字路口之后，且20级才会提供。还没到20级？周围的{area:1700}有刺背地卜师（19-20级）：杀到20级为止。或者组队去打{area:718}地下城。",
	-- ["{zone:1456} flight master"] = "{zone:1456}飞行管理员",
}
