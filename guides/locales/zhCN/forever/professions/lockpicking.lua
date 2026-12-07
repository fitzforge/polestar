-- Chinese (simplified) (zhCN): the guide forever/professions/lockpicking (forever/professions/lockpicking.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Reach level 16
	["Reach level 16"] = "角色达到 16 级",
	-- {spell:1804} Pick Lock
	["{spell:1804} needs level 16."] = "{spell:1804}需要角色达到 16 级。",

	-- Step 2: Learn Pick Lock
	-- {spell:1804} Pick Lock
	["Learn {spell:1804}"] = "学习{spell:1804}",
	-- {skill:633} Lockpicking
	["Any Rogue trainer teaches it; it starts {skill:633}."] = "任意潜行者训练师都能教你，学会后即可练习{skill:633}。",

	-- Step 3: Buy Thieves' Tools
	-- {item:5060} Thieves' Tools
	["Buy {item:5060}"] = "购买{item:5060}",
	-- {spell:1804} Pick Lock
	["A tool: {spell:1804} needs it in your bags."] = "使用{spell:1804}时，背包里要有这件工具。",

	-- Step 4: Pick the Buccaneer's Strongboxes until 80 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 80 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "开启海盗的保险箱 至 80 · {area:392}附近的海盗船 · 法术书中的{spell:1804}（默认 P 键）",
	["Back in seconds; the hold's Jewel spawns a deadly mob."] = "保险箱几秒就会刷新，开启底舱的南海宝珠会引出一只很危险的怪物。",
	-- {area:392} Ratchet
	["the pirate ship near {area:392}"] = "{area:392}附近的海盗船",

	-- Step 5: Pick the Practice Lockboxes until 80 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 80 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "开启练习用保险箱 至 80 · {area:68}以北（赤脊山） · 法术书中的{spell:1804}（默认 P 键）",
	["They come back within seconds."] = "箱子几秒内就会刷新。",
	-- {area:68} Lake Everstill
	["north of {area:68}, Redridge"] = "{area:68}以北（赤脊山）",

	-- Step 6: Reach level 20
	["Reach level 20"] = "角色达到 20 级",
	["Needs level 20: the skill stops at 5 times it."] = "需要 20 级，开锁技能上限为角色等级的 5 倍。",

	-- Step 7: Pick the Buccaneer's Strongboxes until 100 · the pirate ship near Ratchet · Pick Lock: Spellbook (P by default)
	-- {area:392} Ratchet · {spell:1804} Pick Lock
	["Pick the Buccaneer's Strongboxes until 100 · the pirate ship near {area:392} · {spell:1804}: Spellbook (P by default)"] = "开启海盗的保险箱 至 100 · {area:392}附近的海盗船 · 法术书中的{spell:1804}（默认 P 键）",

	-- Step 8: Pick the Practice Lockboxes until 100 · north of Lake Everstill, Redridge · Pick Lock: Spellbook (P by default)
	-- {area:68} Lake Everstill · {spell:1804} Pick Lock
	["Pick the Practice Lockboxes until 100 · north of {area:68}, Redridge · {spell:1804}: Spellbook (P by default)"] = "开启练习用保险箱 至 100 · {area:68}以北（赤脊山） · 法术书中的{spell:1804}（默认 P 键）",

	-- Step 9: Reach level 30
	["Reach level 30"] = "角色达到 30 级",
	["Needs level 30: the skill stops at 5 times it."] = "需要 30 级，开锁技能上限为角色等级的 5 倍。",

	-- Step 10: Pick the Waterlogged Footlockers until 150 · Zoram Strand shore, Ashenvale · Pick Lock: Spellbook (P by default)
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale · {spell:1804} Pick Lock
	-- plural, as words: Waterlogged Footlockers = {object:179487} Waterlogged Footlocker
	["Pick the Waterlogged Footlockers until 150 · {area:414} shore, {zone:1440} · {spell:1804}: Spellbook (P by default)"] = "开启浸水的提箱 至 150 · {area:414}海岸（{zone:1440}） · 法术书中的{spell:1804}（默认 P 键）",
	["From 110 the ones in the water work too."] = "到 110 后，水里的提箱也可以开了。",
	-- {area:414} Zoram Strand · {zone:1440} Ashenvale
	["{area:414} shore, {zone:1440}"] = "{area:414}海岸（{zone:1440}）",

	-- Step 11: Reach level 45
	["Reach level 45"] = "角色达到 45 级",
	["Needs level 45: the skill stops at 5 times it."] = "需要 45 级，开锁技能上限为角色等级的 5 倍。",

	-- Step 12: Pick the Battered Footlockers until 225 · Angor Fortress, Badlands · Pick Lock: Spellbook (P by default)
	-- {area:338} Angor Fortress · {zone:1418} Badlands · {spell:1804} Pick Lock
	-- plural, as words: Battered Footlockers = {object:179486} Battered Footlocker
	["Pick the Battered Footlockers until 225 · {area:338}, {zone:1418} · {spell:1804}: Spellbook (P by default)"] = "开启破碎的提箱 至 225 · {area:338}（{zone:1418}） · 法术书中的{spell:1804}（默认 P 键）",
	["From 175 Dented ones count too, a point each to 215."] = "从 175 起，也可以开启被砸过的箱子，每次涨一点，直到 215。",

	-- Step 13: Reach level 60
	["Reach level 60"] = "角色达到 60 级",
	["Needs level 60: the skill stops at 5 times it."] = "需要 60 级，开锁技能上限为角色等级的 5 倍。",

	-- Step 14: Pick the Dented Footlockers until 300 · The Slag Pit, Searing Gorge or Lost Rigger Cove, Tanaris · Pick Lock: Spellbook (P by default)
	-- {area:1443} The Slag Pit · {zone:1427} Searing Gorge · {area:1336} Lost Rigger Cove · {zone:1446} Tanaris · {spell:1804} Pick Lock
	-- plural, as words: Dented Footlockers = {object:179492} Dented Footlocker
	["Pick the Dented Footlockers until 300 · {area:1443}, {zone:1427} or {area:1336}, {zone:1446} · {spell:1804}: Spellbook (P by default)"] = "开启被砸过的箱子 至 300 · {area:1443}（{zone:1427}）或{area:1336}（{zone:1446}） · 法术书中的{spell:1804}（默认 P 键）",
	["Points to 300; past 290 they come less often."] = "可以练到 300，超过 290 后更难涨点。",
}
