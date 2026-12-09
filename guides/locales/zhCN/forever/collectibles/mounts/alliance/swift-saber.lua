-- Chinese (simplified) (zhCN): the guide forever/collectibles/mounts/alliance/swift-saber (forever/collectibles/mounts/alliance/swift-saber.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Saber"] = "迅捷豹",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "中级{skill:762}",
	-- {npc:4753} Jartsam · {npc:4730} Lelanai · {area:1658} Cenarion Enclave · {faction:69} Darnassus · {skill:762} Riding · {quest:99205} Swift as the Wind
	["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}). Take {npc:4753}'s quest, {quest:99205}, as you train: it sends you to {npc:4730} for your free first swift saber. Other races train it at their own race's riding trainer. More swift sabers cost 200g each here."] = "{npc:4753}和{npc:4730}的豹都在{faction:69}的{area:1658}骑术训练场。暗夜精灵达到60级后，可花1,000金币向{npc:4753}学习中级{skill:762}，{faction:69}声望达到尊敬可优惠10%。学骑术时接取{npc:4753}的{quest:99205}，再去找{npc:4730}免费领取第一只迅捷豹。其他种族可向本族的骑术训练师学习。这里的迅捷豹每只售价200金币。",
	-- {npc:4753} Jartsam
	["{npc:4753}, riding trainer"] = "{npc:4753}，骑术训练师",

	-- Step 2: Your free swift saber
	["Your free swift saber"] = "免费领取迅捷豹",
	-- {npc:4730} Lelanai · {quest:99205} Swift as the Wind · {quest:99214} An Epic Ride
	["{npc:4730} takes {quest:99205} and offers {quest:99214}: talk to each armored saber in the riding grounds, then go back to {npc:4730} and pick the one you like as your reward."] = "向{npc:4730}交还{quest:99205}，再接取{quest:99214}。与训练场里的每只披甲豹交谈，再回去找{npc:4730}选一只作为奖励。",
	["pick your swift saber"] = "选择一只迅捷豹",

	-- Step 3: Tiger Riding for other races
	-- {spell:828} Tiger Riding
	["{spell:828} for other races"] = "其他种族学习{spell:828}",
	-- {spell:828} Tiger Riding · {skill:762} Riding · {npc:4753} Jartsam · {faction:69} Darnassus
	["Any Alliance race can buy these sabers, but riding one also takes {spell:828}, which only Night Elves get with {skill:762}. {npc:4753} teaches it to other races once they are Exalted with {faction:69} (the Darnassus Reputation guide shows the way). Until then, don't buy a saber for this character."] = "联盟任何种族都能购买这些夜刃豹，但骑乘还需要 {spell:828}，只有暗夜精灵学习 {skill:762} 时会一并获得。其他种族在 {faction:69} 声望达到崇拜后，可向 {npc:4753} 学习（“达纳苏斯声望”指南中有具体方法）。达到之前，不要给这个角色购买夜刃豹。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑选颜色",
	-- {npc:4730} Lelanai
	["Your first swift saber is free through the quest above. {npc:4730} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "完成上面的任务可免费领取第一只迅捷豹。{npc:4730}也卖其他颜色的迅捷豹，无限服客户端标价为每只200金币，可按需购买。",
	-- {item:18766} Reins of the Swift Frostsaber
	["{item:18766}, 200g"] = "{item:18766}，200金",
	-- {item:18767} Reins of the Swift Mistsaber
	["{item:18767}, 200g"] = "{item:18767}，200金",
	-- {item:18902} Reins of the Swift Stormsaber
	["{item:18902}, 200g"] = "{item:18902}，200金",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:4730} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4730}出售其他颜色（无限 客户端中每只200金）。想要哪只就买哪只；如果喜欢送你的那只，也可以不买。",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {faction:69}. At 60 {npc:4753} teaches Journeyman {skill:762} to Night Elves for 1,000g (10% less at Honored with {faction:69}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift saber costs 200g here."] = "{npc:4753} 和 {npc:4730} 的夜刃豹位于 {faction:69} 境内 {area:1658} 的骑术训练场。60级时，{npc:4753} 以1,000金币向暗夜精灵教授中级 {skill:762}（{faction:69} 达到尊敬可优惠10%）；暴雪称会附赠一只坐骑。其他种族在本族的骑术训练师处学习。这里每只迅捷夜刃豹售价200金币。",
	-- ["{npc:4753} and {npc:4730}'s sabers are in the {area:1658}'s riding grounds in {zone:1457}. At 60 {npc:4753} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift saber for 200g at level 60."] = "{npc:4753}和{npc:4730}的豹子在{zone:1457}{area:1658}的骑术场。60级时{npc:4753}教授中级{skill:762}（据暴雪设计师称1,000金）；暴雪称学会骑术会获得一匹坐骑。Forever 客户端中每只迅捷豹售价200金，需要60级。",
}
