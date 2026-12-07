-- Korean (koKR): the guide forever/collectibles/mounts/alliance/mechanostrider (forever/collectibles/mounts/alliance/mechanostrider.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Mechanostrider"] = "기계타조",

	-- Step 1: Learn to ride
	["Learn to ride"] = "탈것 타기 배우기",
	-- {area:189} Steelgrill's Depot · {area:131} Kharanos · {npc:7954} Binjy Featherwhistle · {npc:7955} Milli Featherwhistle · {skill:762} Riding · {faction:54} Gnomeregan Exiles · {quest:97188} Learning to Ride
	["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 40 {npc:7954} teaches {skill:762} to Gnomes for 100g (10% less at Honored with {faction:54}). Take {npc:7954}'s quest, {quest:97188}, as you train: it sends you to {npc:7955} for your free first mechanostrider. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:7954} Binjy Featherwhistle
	["{npc:7954}, riding trainer"] = "{npc:7954}, 탈것 상급자",

	-- Step 2: Your free mechanostrider
	["Your free mechanostrider"] = "",
	-- {npc:7955} Milli Featherwhistle · {quest:97188} Learning to Ride · {quest:97046} Your First Mechanostrider
	["{npc:7955} takes {quest:97188} and offers {quest:97046}: talk to each mechanostrider at the depot, then go back to {npc:7955} and pick the one you like as your reward. It's one free mount per character."] = "",
	["pick your mechanostrider"] = "",

	-- Step 3: Mechanostrider Piloting for other races
	-- {spell:10907} Mechanostrider Piloting
	["{spell:10907} for other races"] = "{spell:10907} (다른 종족)",
	-- {spell:10907} Mechanostrider Piloting · {skill:762} Riding · {npc:7954} Binjy Featherwhistle · {faction:54} Gnomeregan Exiles
	["Any Alliance race can buy these mechanostriders, but riding one also takes {spell:10907}, which only Gnomes get with {skill:762}. {npc:7954} teaches it to other races once they are Exalted with {faction:54} (the Gnomeregan Exiles Reputation guide shows the way). Until then, don't buy a mechanostrider for this character."] = "모든 얼라이언스 종족이 이 기계산책로를 살 수 있지만 탑승에는 {spell:10907}도 필요하며 노움만 {skill:762}과(와) 함께 받습니다. {faction:54}과(와) 확고한 동맹이 되면 {npc:7954}이(가) 다른 종족에게도 가르칩니다(그노모간 추방자 평판 가이드가 안내). 그 전에는 이 캐릭터로 기계산책로를 사지 마세요.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:7955} Milli Featherwhistle
	["Your first mechanostrider is free through the quest above. {npc:7955} sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:8563} Red Mechanostrider
	["{item:8563}, 20g"] = "{item:8563}, 20골드",
	-- {item:8595} Blue Mechanostrider
	["{item:8595}, 20g"] = "{item:8595}, 20골드",
	-- {item:13321} Green Mechanostrider
	["{item:13321}, 20g"] = "{item:13321}, 20골드",
	-- {item:13322} Unpainted Mechanostrider
	["{item:13322}, 20g"] = "{item:13322}, 20골드",
	-- {spell:10907} Mechanostrider Piloting
	["In Classic only Dwarves and Gnomes could ride mechanostriders; in Forever every Alliance race can learn {spell:10907}."] = "클래식에서는 드워프와 노움만 기계타조를 탈 수 있었지만, Forever에서는 모든 얼라이언스 종족이 {spell:10907}을(를) 배울 수 있습니다.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 40 {npc:7954} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "{area:189}은(는) {area:131} 바로 동쪽에 있습니다. {npc:7954}은(는) {npc:7955}의 기계타조 옆에 서 있습니다. 40레벨에 {npc:7954}이(가) {skill:762}을(를) 가르쳐 주며(블리자드 개발진에 따르면 100골드), 배우면 탈것을 하나 받습니다. Forever 클라이언트에서는 모든 얼라이언스 종족이 이 탈것을 탈 수 있습니다.",
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 40 {npc:7954} teaches {skill:762} to Gnomes for 100g (10% less at Honored with {faction:54}), and it comes with a mechanostrider. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{area:189}은(는) {area:131} 바로 동쪽에 있고 {npc:7954}이(가) {npc:7955}의 기계산책로 곁에 서 있습니다. 40레벨에 {npc:7954}이(가) 노움에게 {skill:762}을(를) 100골드에 가르칩니다({faction:54}과(와) 우호적이면 10% 할인). 첫 탈것도 함께 줍니다. 다른 종족은 각자 종족의 승마 교관에게서 {skill:762}과(와) 첫 탈것을 배웁니다.",
	-- ["{npc:7955} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7955}이(가) 다른 색상을 팝니다(Forever 클라이언트에서 각 20골드). 원하는 것을 사거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
}
