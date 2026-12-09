-- Chinese (traditional) (zhTW): the guide forever/collectibles/mounts/alliance/swift-mechanostrider (forever/collectibles/mounts/alliance/swift-mechanostrider.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Mechanostrider"] = "迅捷機械陸行鳥",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "中級{skill:762}",
	-- {area:189} Steelgrill's Depot · {area:131} Kharanos · {npc:7954} Binjy Featherwhistle · {npc:7955} Milli Featherwhistle · {skill:762} Riding · {faction:54} Gnomeregan Exiles · {quest:99207} Swift as the Wind
	["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} to Gnomes for 1,000g (10% less at Honored with {faction:54}). Take {npc:7954}'s quest, {quest:99207}, as you train: it sends you to {npc:7955} for your free first swift mechanostrider. Other races train it at their own race's riding trainer. More swift mechanostriders cost 200g each here."] = "",
	-- {npc:7954} Binjy Featherwhistle
	["{npc:7954}, riding trainer"] = "騎術訓練師{npc:7954}",

	-- Step 2: Your free swift mechanostrider
	["Your free swift mechanostrider"] = "",
	-- {npc:7955} Milli Featherwhistle · {quest:99207} Swift as the Wind · {quest:99212} An Epic Ride
	["{npc:7955} takes {quest:99207} and offers {quest:99212}: talk to each armored mechanostrider at the depot, then go back to {npc:7955} and pick the one you like as your reward."] = "",
	["pick your swift mechanostrider"] = "",

	-- Step 3: Mechanostrider Piloting for other races
	-- {spell:10907} Mechanostrider Piloting
	["{spell:10907} for other races"] = "其他種族的{spell:10907}",
	-- {spell:10907} Mechanostrider Piloting · {skill:762} Riding · {npc:7954} Binjy Featherwhistle · {faction:54} Gnomeregan Exiles
	["Any Alliance race can buy these mechanostriders, but riding one also takes {spell:10907}, which only Gnomes get with {skill:762}. {npc:7954} teaches it to other races once they are Exalted with {faction:54} (the Gnomeregan Exiles Reputation guide shows the way). Until then, don't buy a mechanostrider for this character."] = "任何聯盟種族都能買這些機械陸行鳥，但騎乘還需要{spell:10907}，只有地精透過{skill:762}才能獲得。其他種族在{faction:54}達到崇拜後，{npc:7954}會教他們（諾莫瑞根流亡者聲望指南有詳細路線）。在此之前，別給這個角色買機械陸行鳥。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑選顏色",
	-- {npc:7955} Milli Featherwhistle
	["Your first swift mechanostrider is free through the quest above. {npc:7955} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18772} Swift Green Mechanostrider
	["{item:18772}, 200g"] = "{item:18772}，200金",
	-- {item:18773} Swift White Mechanostrider
	["{item:18773}, 200g"] = "{item:18773}，200金",
	-- {item:18774} Swift Yellow Mechanostrider
	["{item:18774}, 200g"] = "{item:18774}，200金",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift mechanostrider for 200g at level 60."] = "{area:189}就在{area:131}東邊；{npc:7954}站在{npc:7955}的機械陸行鳥旁邊。60級時{npc:7954}教授中級{skill:762}（依暴雪設計師為1,000金）；暴雪表示學會騎術會附贈一隻坐騎。Forever用戶端以200金出售每隻迅捷機械陸行鳥，需要60級。",
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} to Gnomes for 1,000g (10% less at Honored with {faction:54}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift mechanostrider costs 200g here."] = "{area:189}就在{area:131}以東；{npc:7954}站在{npc:7955}的機械陸行鳥旁。60級時，{npc:7954}以1,000金教地精中級{skill:762}（{faction:54}尊敬時便宜10%）；暴雪說它附贈一隻坐騎。其他種族在本族的騎術訓練師處學習。這裡每隻迅捷機械陸行鳥售價200金。",
	-- ["{npc:7955} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7955}出售其他顏色（Forever用戶端中每隻200金）。想要哪隻就買，如果你喜歡獲贈的那隻，也可以都不買。",
}
