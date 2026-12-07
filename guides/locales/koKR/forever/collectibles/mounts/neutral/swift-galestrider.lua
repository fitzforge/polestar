-- Korean (koKR): the guide forever/collectibles/mounts/neutral/swift-galestrider (forever/collectibles/mounts/neutral/swift-galestrider.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Galestrider"] = "날쌘 돌풍타조",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "수습 {skill:762}",
	-- {skill:762} Riding
	["Swift Galestriders need level 60 and Journeyman {skill:762}. Train it at your own race's riding trainer; see the Level 60 mount guides for where."] = "날쌘 돌풍타조를 타려면 60레벨과 수습 {skill:762}이(가) 필요합니다. 자기 종족의 탈것 상급자에게 배우세요. 위치는 60레벨 탈것 가이드를 참고하세요.",

	-- Step 2: Skyboat from Dalaran
	-- {area:279} Dalaran
	["Skyboat from {area:279}"] = "{area:279}에서 하늘배 타기",
	-- {zone:2521} Zephras Isle · {area:279} Dalaran · {zone:1456} Thunder Bluff
	["{zone:2521} is the Skyborne starting island; anyone may visit. A skyboat leaves the north side of {area:279} about every five minutes (another flies from north of {zone:1456}; either faction may take either). Skip this if you are already on the island."] = "{zone:2521}은(는) 스카이본의 시작 섬이며 누구나 방문할 수 있습니다. 하늘배가 약 5분마다 {area:279} 북쪽에서 출발합니다({zone:1456} 북쪽에서도 출발하며, 어느 진영이든 둘 다 탈 수 있습니다). 이미 섬에 있다면 건너뛰세요.",
	-- {zone:2521} Zephras Isle
	["Skyboat to {zone:2521}"] = "{zone:2521}행 하늘배",

	-- Step 3: Skyboat from Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["Skyboat from {zone:1456}"] = "{zone:1456}에서 하늘배 타기",
	-- {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {zone:1456} Thunder Bluff · {area:279} Dalaran
	["{zone:2521} is the Skyborne starting island; anyone may visit. A skyboat leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes (another flies from {area:279}; either faction may take either). Skip this if you are already on the island."] = "{zone:2521}은(는) 스카이본의 시작 섬이며 누구나 방문할 수 있습니다. 하늘배가 약 5분마다 {zone:1456} 북쪽, {area:17045} 남쪽 절벽에서 출발합니다({area:279}에서도 출발하며, 어느 진영이든 둘 다 탈 수 있습니다). 이미 섬에 있다면 건너뛰세요.",

	-- Step 4: Journeyman Riding with Genn Fairweather
	-- {skill:762} Riding · {npc:265756} Genn Fairweather
	["Journeyman {skill:762} with {npc:265756}"] = "수습 {skill:762}, {npc:265756}에게서",
	-- {skill:762} Riding · {npc:265756} Genn Fairweather · {quest:99203} Swift as the Wind · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["Skyborne train Journeyman {skill:762} with {npc:265756} himself for 1,000g. Take his quest, {quest:99203}, as you train: once you've trained he gives you your first Swift Galestrider for free through his next quest. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "",
	-- {npc:265756} Genn Fairweather
	["{npc:265756}, riding trainer"] = "{npc:265756}, 탈것 상급자",

	-- Step 5: Your free Swift Galestrider
	["Your free Swift Galestrider"] = "",
	-- {npc:265756} Genn Fairweather · {quest:99203} Swift as the Wind · {quest:99216} An Epic Ride
	["{npc:265756} takes {quest:99203} and offers {quest:99216}: talk to each armored Galestrider at his stables, then go back to him and pick the one you like as your reward."] = "",
	["talk to each armored Galestrider at the stables"] = "",
	["pick your Swift Galestrider"] = "",

	-- Step 6: Galestrider Riding for other races
	-- {spell:1285849} Galestrider Riding
	["{spell:1285849} for other races"] = "{spell:1285849} (다른 종족)",
	-- {spell:1285849} Galestrider Riding · {skill:762} Riding · {npc:265756} Genn Fairweather
	["Any race can buy Galestriders, but riding one also takes {spell:1285849}, which only the Skyborne get with {skill:762}. Other races can learn it too, but how is not known yet: in Classic another race's riding needed Exalted with its home faction, here the High Order (Alliance) or the Windshapers (Horde). Ask {npc:265756} before you buy."] = "모든 종족이 갤러스트라이더를 살 수 있지만 탑승에는 {spell:1285849}도 필요하며 스카이본만 {skill:762}과(와) 함께 받습니다. 다른 종족도 배울 수 있지만 방법은 아직 알려지지 않았습니다. 클래식에서는 다른 종족의 승마에 본진 평판 확고한 동맹이 필요했고 여기서는 얼라이언스는 최고단, 호드는 바람조형사입니다. 사기 전에 {npc:265756}에게 물어보세요.",

	-- Step 7: Genn Fairweather
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. A Skyborne's first Swift Galestrider is free through his quest above; the Forever client lists each Swift Galestrider at 200g."] = "",
	["200g"] = "200골드",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Skyborne train Journeyman {skill:762} with {npc:265756} himself for 1,000g; Blizzard says it comes with a mount. He stands at the {area:17684} in {area:16638}, near the skyboat docks."] = "스카이본은 {npc:265756}에게서 수습 {skill:762}을(를) 1,000골드에 배우고, 블리자드는 탈것이 함께 온다고 합니다. 그는 {area:16638}의 {area:17684}, 하늘배 부두 근처에 있습니다.",
	-- ["{npc:265756} is at the {area:17684} in {area:16638}, the island's harbour town, near the skyboat docks. The Forever client lists each Swift Galestrider at 200g; choose one."] = "{npc:265756}은(는) 섬의 항구 마을인 {area:16638}의 {area:17684}, 하늘배 선착장 근처에 있습니다. Forever 클라이언트에서는 날쌘 돌풍타조를 각 200골드에 팝니다. 하나를 고르세요.",
}
