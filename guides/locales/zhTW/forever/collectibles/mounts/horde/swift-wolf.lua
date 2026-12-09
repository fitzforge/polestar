-- Chinese (traditional) (zhTW): the guide forever/collectibles/mounts/horde/swift-wolf (forever/collectibles/mounts/horde/swift-wolf.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Wolf"] = "迅捷戰狼",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "中級{skill:762}",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:99204} Swift as the Wind
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:99204}, as you train: it sends you to {npc:3362} for your free first swift wolf. Other races train it at their own race's riding trainer. More swift wolves cost 200g each here."] = "",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "騎術訓練師{npc:4752}",

	-- Step 2: Your free swift wolf
	["Your free swift wolf"] = "",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:99204} Swift as the Wind · {quest:99215} An Epic Ride
	["{npc:3362} takes {quest:99204} and offers {quest:99215}: talk to each armored wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward."] = "",
	["pick your swift wolf"] = "",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "其他種族的{spell:825}",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "任何部落種族都能買這些狼，但騎乘還需{spell:825}，只有獸人隨{skill:762}獲得。其他種族在{faction:76}達到崇拜後，{npc:4752}會教它（奧格瑪聲望指南有路線）。在此之前，別為這個角色買狼。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑選顏色",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first swift wolf is free through the quest above. {npc:3362} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18796} Horn of the Swift Brown Wolf
	["{item:18796}, 200g"] = "{item:18796}，200金",
	-- {item:18797} Horn of the Swift Timber Wolf
	["{item:18797}, 200g"] = "{item:18797}，200金",
	-- {item:18798} Horn of the Swift Gray Wolf
	["{item:18798}, 200g"] = "{item:18798}，200金",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362}出售其他顏色（Forever用戶端中每隻200金）。想要哪隻就買，如果你喜歡獲贈的那隻，也可以都不買。",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift wolf costs 200g here."] = "{npc:4752}和{npc:3362}的獸欄在{faction:76}的{object:172958}。60級時{npc:4752}以1,000金教獸人中級{skill:762}（{faction:76}尊敬時便宜10%）；暴雪稱會附贈坐騎。其他種族在本族騎術訓練師處學習。此處每匹迅捷狼200金。",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {zone:1454}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift wolf for 200g at level 60."] = "{npc:4752}和{npc:3362}的狼舍在{zone:1454}的{object:172958}。60級時{npc:4752}教授中級{skill:762}（依暴雪設計師為1,000金）；暴雪表示學會騎術會獲得一隻坐騎。Forever用戶端在60級時以每隻200金出售迅捷戰狼。",
}
