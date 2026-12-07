-- Korean (koKR): the guide forever/collectibles/mounts/alliance/swift-horse (forever/collectibles/mounts/alliance/swift-horse.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Horse"] = "날쌘 말",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "수습 {skill:762}",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:99206} Swift as the Wind
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} to Humans for 1,000g (10% less at Honored with {faction:72}). Take {npc:4732}'s quest, {quest:99206}, as you train: it sends you to {npc:384} for your free first swift horse. Other races train it at their own race's riding trainer. More swift horses cost 200g each here."] = "",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, 탈것 상급자",

	-- Step 2: Your free swift horse
	["Your free swift horse"] = "",
	-- {npc:384} Katie Hunter · {quest:99206} Swift as the Wind · {quest:99213} An Epic Ride
	["{npc:384} takes {quest:99206} and offers {quest:99213}: talk to each armored horse in her pen, then go back to {npc:384} and pick the one you like as your reward."] = "",
	["pick your swift horse"] = "",

	-- Step 3: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "{spell:824} (다른 종족)",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "모든 얼라이언스 종족이 이 말을 살 수 있지만 탑승에는 {spell:824}도 필요하며 인간만 {skill:762}과(와) 함께 받습니다. {faction:72}과(와) 확고한 동맹이 되면 {npc:4732}이(가) 다른 종족에게도 가르칩니다(스톰윈드 평판 가이드가 안내). 그 전에는 이 캐릭터로 말을 사지 마세요.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:384} Katie Hunter
	["Your first swift horse is free through the quest above. {npc:384} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18776} Swift Palomino
	["{item:18776}, 200g"] = "{item:18776}, 200골드",
	-- {item:18777} Swift Brown Steed
	["{item:18777}, 200g"] = "{item:18777}, 200골드",
	-- {item:18778} Swift White Steed
	["{item:18778}, 200g"] = "{item:18778}, 200골드",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:384} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384}이(가) 다른 색상을 판매합니다(Forever 클라이언트에서 각각 200골드). 원하는 것을 사거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift horse for 200g at level 60."] = "{npc:4732}와(과) {npc:384}의 말 우리는 {zone:1429} 동쪽 {area:88}에 있습니다. 60레벨에 {npc:4732}이(가) 수습 {skill:762}을(를) 가르칩니다(Blizzard 개발진에 따르면 1,000골드). Blizzard에 따르면 탈것 기술을 배우면 탈것을 받습니다. Forever 클라이언트에서는 날쌘 말을 60레벨에 각각 200골드에 판매합니다.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 60 {npc:4732} teaches Journeyman {skill:762} to Humans for 1,000g (10% less at Honored with {faction:72}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift horse costs 200g here."] = "{npc:4732}과(와) {npc:384}의 말 우리가 동부 {zone:1429}의 {area:88}에 있습니다. 60레벨에 {npc:4732}이(가) 인간에게 수습 {skill:762}을(를) 1,000골드에 가르칩니다({faction:72}과(와) 우호적이면 10% 할인). 블리자드는 탈것이 함께 온다고 합니다. 다른 종족은 각자 종족의 승마 교관에서 배웁니다. 여기서 빠른 말은 마리당 200골드입니다.",
}
