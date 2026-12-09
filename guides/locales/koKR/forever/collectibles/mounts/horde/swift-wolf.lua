-- Korean (koKR): the guide forever/collectibles/mounts/horde/swift-wolf (forever/collectibles/mounts/horde/swift-wolf.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Wolf"] = "날쌘 늑대",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "수습 {skill:762}",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:99204} Swift as the Wind
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:99204}, as you train: it sends you to {npc:3362} for your free first swift wolf. Other races train it at their own race's riding trainer. More swift wolves cost 200g each here."] = "",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, 탈것 상급자",

	-- Step 2: Your free swift wolf
	["Your free swift wolf"] = "",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:99204} Swift as the Wind · {quest:99215} An Epic Ride
	["{npc:3362} takes {quest:99204} and offers {quest:99215}: talk to each armored wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward."] = "",
	["pick your swift wolf"] = "",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "{spell:825} (다른 종족)",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "모든 호드 종족이 이 늑대를 살 수 있지만 탑승에는 {spell:825}도 필요하며 오크만 {skill:762}과(와) 함께 받습니다. {faction:76}과(와) 확고한 동맹이 되면 {npc:4752}이(가) 다른 종족에게도 가르칩니다(오그리마 평판 가이드가 안내). 그 전에는 이 캐릭터로 늑대를 사지 마세요.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first swift wolf is free through the quest above. {npc:3362} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18796} Horn of the Swift Brown Wolf
	["{item:18796}, 200g"] = "{item:18796}, 200골드",
	-- {item:18797} Horn of the Swift Timber Wolf
	["{item:18797}, 200g"] = "{item:18797}, 200골드",
	-- {item:18798} Horn of the Swift Gray Wolf
	["{item:18798}, 200g"] = "{item:18798}, 200골드",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362}이(가) 다른 색상을 팝니다(Forever 클라이언트 기준 각 200골드). 원하는 것을 구매하거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} to Orcs for 1,000g (10% less at Honored with {faction:76}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift wolf costs 200g here."] = "{npc:4752}과(와) {npc:3362}의 개 우리가 {faction:76}의 {object:172958}에 있습니다. 60레벨에 {npc:4752}이(가) 오크에게 수습 {skill:762}을(를) 1,000골드에 가르칩니다({faction:76}과(와) 우호적이면 10% 할인). 블리자드는 탈것이 함께 온다고 합니다. 다른 종족은 각자 종족의 승마 교관에서 배웁니다. 여기서 빠른 늑대는 마리당 200골드입니다.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {zone:1454}'s {object:172958}. At 60 {npc:4752} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift wolf for 200g at level 60."] = "{zone:1454} {object:172958}에 {npc:4752}와(과) {npc:3362}의 늑대 우리가 있습니다. 60레벨에 {npc:4752}이(가) 수습 {skill:762}을(를) 가르칩니다(블리자드 설계 기준 1,000골드). 블리자드에 따르면 탈것 타기를 배우면 탈것을 하나 얻습니다. Forever 클라이언트는 날쌘 늑대를 60레벨에 각 200골드에 팝니다.",
}
