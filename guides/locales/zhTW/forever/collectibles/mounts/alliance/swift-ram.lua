-- Chinese (traditional) (zhTW): the guide forever/collectibles/mounts/alliance/swift-ram (forever/collectibles/mounts/alliance/swift-ram.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Ram"] = "迅捷山羊",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "中級{skill:762}",
	-- {area:803} Amberstill Ranch · {area:131} Kharanos · {zone:1432} Loch Modan · {npc:4772} Ultham Ironhorn · {npc:1261} Veron Amberstill · {skill:762} Riding · {faction:47} Ironforge · {quest:99209} Swift as the Wind
	["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}). Take {npc:4772}'s quest, {quest:99209}, as you train: it sends you to {npc:1261} for your free first swift ram. Other races train it at their own race's riding trainer. More swift rams cost 200g each here."] = "",
	-- {npc:4772} Ultham Ironhorn
	["{npc:4772}, riding trainer"] = "騎術訓練師{npc:4772}",

	-- Step 2: Your free swift ram
	["Your free swift ram"] = "",
	-- {npc:1261} Veron Amberstill · {quest:99209} Swift as the Wind · {quest:99210} An Epic Ride
	["{npc:1261} takes {quest:99209} and offers {quest:99210}: talk to each armored ram at the ranch, then go back to {npc:1261} and pick the one you like as your reward."] = "",
	["pick your swift ram"] = "",

	-- Step 3: Ram Riding for other races
	-- {spell:826} Ram Riding
	["{spell:826} for other races"] = "其他種族需要{spell:826}",
	-- {spell:826} Ram Riding · {skill:762} Riding · {npc:4772} Ultham Ironhorn · {faction:47} Ironforge
	["Any Alliance race can buy these rams, but riding one also takes {spell:826}, which only Dwarves get with {skill:762}. {npc:4772} teaches it to other races once they are Exalted with {faction:47} (the Ironforge Reputation guide shows the way). Until then, don't buy a ram for this character."] = "任何聯盟種族都能購買這些山羊，但騎乘還需要{spell:826}，只有矮人透過{skill:762}獲得。其他種族與{faction:47}達到崇拜後可由{npc:4772}教授（鐵爐堡聲望攻略給出了路線）。在此之前，別給這個角色買山羊。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑選顏色",
	-- {npc:1261} Veron Amberstill
	["Your first swift ram is free through the quest above. {npc:1261} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18785} Swift White Ram
	["{item:18785}, 200g"] = "{item:18785}，200金",
	-- {item:18786} Swift Brown Ram
	["{item:18786}, 200g"] = "{item:18786}，200金",
	-- {item:18787} Swift Gray Ram
	["{item:18787}, 200g"] = "{item:18787}，200金",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift ram for 200g at level 60."] = "{area:803}位於{area:131}東邊、通往{zone:1432}的路上；{npc:4772}站在{npc:1261}的山羊旁。60級時{npc:4772}教授中級{skill:762}（依暴雪設計師為1,000金）；暴雪表示學會騎術會獲得一隻坐騎。Forever用戶端在60級時以每隻200金出售迅捷山羊。",
	-- ["{area:803} is east of {area:131} on the road to {zone:1432}; {npc:4772} stands beside {npc:1261}'s rams. At 60 {npc:4772} teaches Journeyman {skill:762} to Dwarves for 1,000g (10% less at Honored with {faction:47}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift ram costs 200g here."] = "{area:803}位於{area:131}以東、通往{zone:1432}的路上；{npc:4772}站在{npc:1261}的山羊旁。60級時{npc:4772}以1000金向矮人教授中級{skill:762}（與{faction:47}達到尊敬時便宜10%）；暴雪稱會附帶一隻坐騎。其他種族在本族的騎術訓練師處學習。這裡的迅捷山羊每隻200金。",
	-- ["{npc:1261} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:1261}出售其他顏色（Forever用戶端中每隻200金）。想要哪隻就買，如果你喜歡獲贈的那隻，也可以都不買。",
}
