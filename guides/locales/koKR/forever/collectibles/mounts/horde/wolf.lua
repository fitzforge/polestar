-- Korean (koKR): the guide forever/collectibles/mounts/horde/wolf (forever/collectibles/mounts/horde/wolf.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Wolf"] = "늑대",

	-- Step 1: Learn to ride
	["Learn to ride"] = "탈것 타기 배우기",
	-- {npc:4752} Kildar · {npc:3362} Ogunaro Wolfrunner · {faction:76} Orgrimmar · {object:172958} Valley of Honor · {skill:762} Riding · {quest:97194} Learning to Ride
	["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} to Orcs for 100g (10% less at Honored with {faction:76}). Take {npc:4752}'s quest, {quest:97194}, as you train: it sends you to {npc:3362} for your free first wolf. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, 탈것 상급자",

	-- Step 2: Your free wolf
	["Your free wolf"] = "",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride · {quest:96994} Your First Riding Wolf
	["{npc:3362} takes {quest:97194} and offers {quest:96994}: talk to each wolf at the kennel, then go back to {npc:3362} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your wolf"] = "",

	-- Step 3: Wolf Riding for other races
	-- {spell:825} Wolf Riding
	["{spell:825} for other races"] = "{spell:825} (다른 종족)",
	-- {spell:825} Wolf Riding · {skill:762} Riding · {npc:4752} Kildar · {faction:76} Orgrimmar
	["Any Horde race can buy these wolves, but riding one also takes {spell:825}, which only Orcs get with {skill:762}. {npc:4752} teaches it to other races once they are Exalted with {faction:76} (the Orgrimmar Reputation guide shows the way). Until then, don't buy a wolf for this character."] = "모든 호드 종족이 이 늑대를 살 수 있지만 탑승에는 {spell:825}도 필요하며 오크만 {skill:762}과(와) 함께 받습니다. {faction:76}과(와) 확고한 동맹이 되면 {npc:4752}이(가) 다른 종족에게도 가르칩니다(오그리마 평판 가이드가 안내). 그 전에는 이 캐릭터로 늑대를 사지 마세요.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:3362} Ogunaro Wolfrunner
	["Your first wolf is free through the quest above. {npc:3362} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:1132} Horn of the Timber Wolf
	["{item:1132}, 20g"] = "{item:1132}, 20골드",
	-- {item:5665} Horn of the Dire Wolf
	["{item:5665}, 20g"] = "{item:5665}, 20골드",
	-- {item:5668} Horn of the Brown Wolf
	["{item:5668}, 20g"] = "{item:5668}, 20골드",
	-- {item:1041} Horn of the Black Wolf
	["{item:1041} is in the client (20g) but our data has no vendor selling it."] = "{item:1041}은(는) 클라이언트에 있지만(20골드) 저희 데이터에는 판매하는 상인이 없습니다.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3362} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3362}이(가) 다른 색상을 판매합니다(Forever 클라이언트에서 각 20골드). 원하는 것을 구매하거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {faction:76}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} to Orcs for 100g (10% less at Honored with {faction:76}), and it comes with a wolf. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4752}과(와) {npc:3362}의 개 우리가 {faction:76}의 {object:172958}에 있습니다. 40레벨에 {npc:4752}이(가) 오크에게 {skill:762}을(를) 100골드에 가르칩니다({faction:76}과(와) 우호적이면 10% 할인). 첫 탈것도 함께 줍니다. 다른 종족은 각자 종족의 승마 교관에게서 {skill:762}과(와) 첫 탈것을 배웁니다.",
	-- ["{npc:4752} and {npc:3362}'s kennel are in {zone:1454}'s {object:172958}. At 40 {npc:4752} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Horde race ride these."] = "{npc:4752}와(과) {npc:3362}의 늑대 우리는 {zone:1454}의 {object:172958}에 있습니다. 40레벨에 {npc:4752}이(가) {skill:762}을(를) 가르치며(블리자드 개발진 기준 100골드), 배우면 탈것을 하나 받습니다. Forever 클라이언트에서는 모든 호드 종족이 이 탈것을 탈 수 있습니다.",
}
