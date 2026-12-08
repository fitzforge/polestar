-- Chinese (simplified) (zhCN): the guide forever/collectibles/mounts/horde/wolf (forever/collectibles/mounts/horde/wolf.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Wolf"] = "狼",

	-- Step 1: Learn to ride
	["Learn to ride"] = "学习骑术",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:97194} Learning to Ride
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} to Orcs for 100g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:97194}, as you train: it sends you to {npc:3362} for your free first wolf. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:4752}和{npc:3362}的狼舍位于{faction:76}的{object:172958}。40级时，{npc:4752}会以100金的价格向兽人教授{skill:762}（与{faction:76}达到尊敬时便宜10%）。训练时接取{npc:4752}的任务{quest:97194}：它会引导你去找{npc:3362}领取免费的第一只狼。其他种族在本种族的骑术训练师处学习{skill:762}，并获得各自免费的第一只坐骑。",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}，骑术训练师",

	-- Step 2: Your free wolf
	["Your free wolf"] = "你的免费狼",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride · {quest:96994} Your First Riding Wolf
	["{npc:3362} takes {quest:97194} and offers {quest:96994}: talk to each wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward. It's one free mount per character."] = "{npc:3362}接收{quest:97194}并提供{quest:96994}：与狼舍里的每只狼对话，然后回到{npc:3362}处，挑选你喜欢的一只作为奖励。每个角色只能免费获得一只坐骑。",
	["pick your wolf"] = "挑选你的狼",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "其他种族学习{spell:825}",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "任何部落种族都能购买这些狼，但骑乘还需要 {spell:825}，只有兽人会在学习 {skill:762} 时获得它。其他种族与 {faction:76} 达到崇拜后，{npc:4752} 才会教授（奥格瑞玛声望指南有详细路线）。在那之前，不要为这个角色买狼。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑选颜色",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first wolf is free through the quest above. {npc:3362} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "通过上面的任务，你的第一只狼是免费的。{npc:3362}出售其他颜色（在永久服客户端中每只20金）：想买哪只就买哪只，不买也行。",
	-- {item:1132} Horn of the Timber Wolf
	["{item:1132}, 20g"] = "{item:1132}，20金",
	-- {item:5665} Horn of the Dire Wolf
	["{item:5665}, 20g"] = "{item:5665}，20金",
	-- {item:5668} Horn of the Brown Wolf
	["{item:5668}, 20g"] = "{item:5668}，20金",
	-- {item:1041} Horn of the Black Wolf
	["{item:1041} is in the client (20g) but our data has no vendor selling it."] = "{item:1041}存在于客户端中（20金），但我们的数据中没有出售它的商人。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362}出售其他颜色（无限 客户端中每只20金）。想要哪只就买哪只；如果喜欢送你的那只，也可以不买。",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} to Orcs for 100g (10% less at Honored with {faction:76}), and it comes with a wolf. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4752} 和 {npc:3362} 的兽栏位于 {faction:76} 的 {object:172958}。40级时，兽人可以花100金币向 {npc:4752} 学习 {skill:762}（{faction:76} 声望达到尊敬可优惠10%），并获得一只狼。其他种族则要到各自种族的骑术训练师处学习 {skill:762}，同时获得自己的第一只坐骑。",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {zone:1454}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "{npc:4752}和{npc:3362}的狼舍在{zone:1454}的{object:172958}。40级时{npc:4752}教授{skill:762}（据暴雪设计师称100金），学会后会获得一匹坐骑。Forever 客户端允许所有部落种族骑乘这些坐骑。",
}
