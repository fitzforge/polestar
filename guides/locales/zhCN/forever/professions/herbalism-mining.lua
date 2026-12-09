-- Chinese (simplified) (zhCN): the guide forever/professions/herbalism-mining (forever/professions/herbalism-mining.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "学习{skill:182}",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "无角色等级要求。也可用{zone:2521}的书学习。",

	-- Step 2: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "学习{skill:186}",

	-- Step 3: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "购买{item:2901}",
	["A tool: it stays in your bags, and every vein needs it."] = "开采任何矿点都需要这件工具，放在背包里即可。",

	-- Step 4: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "开启{spell:2580} · 专业标签页（默认快捷键 K）",
	["One kind at a time; the map marks both."] = "一次只能追踪一种资源，地图会标出矿点和草药。",

	-- Step 5: Gather Peacebloom and Silverleaf and mine Copper until 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf
	["Gather {item:2447} and {item:765} and mine Copper until 15"] = "采集{item:2447}、{item:765}并开采铜矿 至 15",
	["Starting-area herbs and veins come back fast."] = "起始区域的草药和矿点刷新很快。",

	-- Step 6: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 50"] = "采集{item:2447}、{item:765}、{item:2449}并开采铜矿 至 50",
	-- {item:2449} Earthroot
	["{item:2449} opens at 15, more points a sweep."] = "技能达到 15 就能采{item:2449}，跑一圈能多涨几点。",

	-- Step 7: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "学习中级{skill:182}",
	["Needs skill 50; starting-area trainers stop at 75."] = "需要技能达到 50。新手区的训练师只教到 75。",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "学习中级{skill:186}",
	-- {skill:182} Herbalism
	["Needs skill 50, as {skill:182} did."] = "和{skill:182}一样，需要技能达到 50。",

	-- Step 9: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 70"] = "采集{item:2447}、{item:765}、{item:2449}并开采铜矿 至 70",
	["The next zones hold more herbs and veins."] = "接下来的区域有更多草药和矿点。",

	-- Step 10: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 85
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 85"] = "采集{item:2447}、{item:765}、{item:2450}并开采铜矿和锡矿 至 85",
	-- {item:2450} Briarthorn
	["The next zones hold {item:2450} and Tin."] = "接下来的区域有{item:2450}和锡矿。",

	-- Step 11: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 100"] = "采集{item:2447}、{item:765}、{item:2450}并开采铜矿和锡矿 至 100",
	["Herbs outnumber veins: the veins set the pace."] = "草药比矿点多，两项技能一起练时，进度主要取决于矿点。",

	-- Step 12: Gather Briarthorn and Bruiseweed and mine Tin until 125
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed
	["Gather {item:2450} and {item:2453} and mine Tin until 125"] = "采集{item:2450}、{item:2453}并开采锡矿 至 125",

	-- Step 13: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "学习高级{skill:182}",
	["Needs skill 125; no points past 150 without it."] = "需要技能达到 125。学会后技能才能超过 150。",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "学习高级{skill:186}",
	-- {skill:182} Herbalism
	["Needs skill 125, as {skill:182} did."] = "和{skill:182}一样，需要技能达到 125。",

	-- Step 15: Gather Wild Steelbloom and Kingsblood and mine Iron until 150
	-- {item:3356} Kingsblood
	["Gather Wild Steelbloom and {item:3356} and mine Iron until 150"] = "采集野钢花、{item:3356}并开采铁矿 至 150",
	-- {item:3356} Kingsblood
	["{item:3356} and Iron open at 125."] = "技能达到 125 就能采集{item:3356}和开采铁矿。",

	-- Step 16: Gather Wild Steelbloom, Kingsblood and Liferoot and mine Iron until 175
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot
	["Gather {object:1623}, {item:3356} and {item:3357} and mine Iron until 175"] = "采集{object:1623}、{item:3356}、{item:3357}并开采铁矿 至 175",
	["The areas get busier as both skills rise."] = "两项技能提高后，路线会经过更热闹的区域。",

	-- Step 17: Gather Liferoot, Fadeleaf and Goldthorn and mine Mithril until 185
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3818} and {item:3821} and mine Mithril until 185"] = "采集{item:3357}、{item:3818}、{item:3821}并开采秘银矿 至 185",
	["Mithril opens at 175."] = "技能达到 175 就能开采秘银矿。",

	-- Step 18: Gather Liferoot, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 200
	-- {item:3357} Liferoot · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 200"] = "采集{item:3357}、{item:3821}、卡德加的胡须并开采铁矿和秘银矿 至 200",

	-- Step 19: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "学习专家级{skill:182}",
	["Needs skill 200; no points past 225 without it."] = "需要技能达到 200，学习后才能突破 225。",

	-- Step 20: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "学习专家级{skill:186}",
	-- {skill:182} Herbalism
	["Needs skill 200, as {skill:182} did."] = "和{skill:182}一样，需要技能达到 200。",

	-- Step 21: Gather Fadeleaf, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 210
	-- {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3818}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 210"] = "采集{item:3818}、{item:3821}、卡德加的胡须并开采铁矿和秘银矿 至 210",
	["Higher zones: their creatures ask your level."] = "这些区域等级较高，留意怪物等级。",

	-- Step 22: Gather Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 230
	-- {item:3821} Goldthorn
	["Gather {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 230"] = "采集{item:3821}、卡德加的胡须并开采铁矿和秘银矿 至 230",

	-- Step 23: Gather Sungrass and mine Mithril and Truesilver until 245
	-- {item:8838} Sungrass
	["Gather {item:8838} and mine Mithril and Truesilver until 245"] = "采集{item:8838}并开采秘银矿和真银矿 至 245",
	-- {item:8838} Sungrass
	["{item:8838} opens at 230."] = "技能达到 230 就能采集{item:8838}。",

	-- Step 24: Gather Purple Lotus and Sungrass and mine Mithril and Small Thorium until 260
	-- {item:8831} Purple Lotus · {item:8838} Sungrass
	["Gather {item:8831} and {item:8838} and mine Mithril and Small Thorium until 260"] = "采集{item:8831}、{item:8838}并开采秘银矿和瑟银矿脉 至 260",
	["Small Thorium opens at 245."] = "技能达到 245 就能开采瑟银矿脉。",

	-- Step 25: Gather Sungrass and Golden Sansam and mine Mithril and Small Thorium until 275
	-- {item:8838} Sungrass · {item:13464} Golden Sansam
	["Gather {item:8838} and {item:13464} and mine Mithril and Small Thorium until 275"] = "采集{item:8838}、{item:13464}并开采秘银矿和瑟银矿脉 至 275",

	-- Step 26: Gather Gromsblood, Golden Sansam and Dreamfoil and mine Small Thorium and Rich Thorium until 285
	-- {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil
	["Gather {item:8846}, {item:13464} and {item:13463} and mine Small Thorium and Rich Thorium until 285"] = "采集{item:8846}、{item:13464}、{item:13463}并开采瑟银矿脉和富瑟银矿 至 285",
	["Rich Thorium opens at 275."] = "技能达到 275 就能开采富瑟银矿。",

	-- Step 27: Gather Dreamfoil, Mountain Silversage and Plaguebloom and mine Small Thorium and Rich Thorium until 300
	-- {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom
	["Gather {item:13463}, {item:13465} and {item:13466} and mine Small Thorium and Rich Thorium until 300"] = "采集{item:13463}、{item:13465}、{item:13466}并开采瑟银矿脉和富瑟银矿 至 300",
}
