-- Chinese (simplified) (zhCN): the guide forever/collectibles/mounts/horde/raptor (forever/collectibles/mounts/horde/raptor.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Raptor"] = "迅猛龙",

	-- Step 1: Learn to ride
	["Learn to ride"] = "学习骑术",
	-- {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {area:367} Sen'jin Village · {zone:1411} Durotar · {skill:762} Riding · {faction:530} Darkspear Trolls · {quest:97200} Learning to Ride
	["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}). Take {npc:7953}'s quest, {quest:97200}, as you train: it sends you to {npc:7952} for your free first raptor. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "{npc:7953}和{npc:7952}的迅猛龙都在{zone:1411}沿海的{area:367}。巨魔达到40级后，可花100金币向{npc:7953}学习{skill:762}，{faction:530}声望达到尊敬可优惠10%。学骑术时接取{npc:7953}的{quest:97200}，再去找{npc:7952}免费领取第一只迅猛龙。其他种族可向本族的骑术训练师学习{skill:762}，并免费领取本族的第一只坐骑。",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}，骑术训练师",

	-- Step 2: Your free raptor
	["Your free raptor"] = "免费领取迅猛龙",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride · {quest:96989} Your First Riding Raptor
	["{npc:7952} takes {quest:97200} and offers {quest:96989}: talk to each raptor beside him, then go back to {npc:7952} and pick the one you like as your reward. It's one free mount per character."] = "向{npc:7952}交还{quest:97200}，再接取{quest:96989}。与他旁边的每只迅猛龙交谈，再回去找{npc:7952}选一只作为奖励。每个角色只能免费领取一只坐骑。",
	["pick your raptor"] = "选择一只迅猛龙",

	-- Step 3: Raptor Riding for other races
	-- {spell:10861} Raptor Riding
	["{spell:10861} for other races"] = "其他种族学习{spell:10861}",
	-- {spell:10861} Raptor Riding · {skill:762} Riding · {npc:7953} Xar'Ti · {faction:530} Darkspear Trolls
	["Any Horde race can buy these raptors, but riding one also takes {spell:10861}, which only Trolls get with {skill:762}. {npc:7953} teaches it to other races once they are Exalted with {faction:530} (the Darkspear Trolls Reputation guide shows the way). Until then, don't buy a raptor for this character."] = "所有部落种族都能购买这些迅猛龙，但骑乘还需要{spell:10861}，只有巨魔学习{skill:762}时会同时获得。其他种族需先将{faction:530}声望提升至崇拜，再找{npc:7953}学习（详见暗矛巨魔声望指南）。在那之前，不要为这个角色买迅猛龙。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑选颜色",
	-- {npc:7952} Zjolnir
	["Your first raptor is free through the quest above. {npc:7952} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "完成上面的任务可免费领取第一只迅猛龙。{npc:7952}也卖其他颜色的迅猛龙，无限服客户端标价为每只20金币，可按需购买。",
	-- {item:8588} Whistle of the Emerald Raptor
	["{item:8588}, 20g"] = "{item:8588}，20金",
	-- {item:8591} Whistle of the Turquoise Raptor
	["{item:8591}, 20g"] = "{item:8591}，20金",
	-- {item:8592} Whistle of the Violet Raptor
	["{item:8592}, 20g"] = "{item:8592}，20金",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:7952} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7952}出售其他颜色（无限 客户端中每只20金）。想要哪只就买哪只；如果喜欢送你的那只，也可以不买。",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "{npc:7953}和{npc:7952}的迅猛龙在{zone:1411}海岸的{area:367}。40级时{npc:7953}教授{skill:762}（据暴雪设计师称100金），学会后会获得一匹坐骑。Forever 客户端允许所有部落种族骑乘这些坐骑。",
	-- ["{npc:7953} and {npc:7952}'s raptors are in {area:367} on the {zone:1411} coast. At 40 {npc:7953} teaches {skill:762} to Trolls for 100g (10% less at Honored with {faction:530}), and it comes with a raptor. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:7953} 和 {npc:7952} 的迅猛龙位于 {zone:1411} 海岸的 {area:367}。40级时，{npc:7953} 以100金币向巨魔教授 {skill:762}（{faction:530} 达到尊敬可优惠10%），并附赠一只迅猛龙。其他种族在本族的骑术训练师处学习 {skill:762}，同时获得本族的第一只坐骑。",
}
