-- Korean (koKR): the guide forever/collectibles/mounts/alliance/swift-mechanostrider (forever/collectibles/mounts/alliance/swift-mechanostrider.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Swift Mechanostrider"] = "날쌘 기계타조",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "수습 {skill:762}",
	-- {area:189} Steelgrill's Depot · {area:131} Kharanos · {npc:7954} Binjy Featherwhistle · {npc:7955} Milli Featherwhistle · {skill:762} Riding · {faction:54} Gnomeregan Exiles · {quest:99207} Swift as the Wind
	["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} to Gnomes for 1,000g (10% less at Honored with {faction:54}). Take {npc:7954}'s quest, {quest:99207}, as you train: it sends you to {npc:7955} for your free first swift mechanostrider. Other races train it at their own race's riding trainer. More swift mechanostriders cost 200g each here."] = "",
	-- {npc:7954} Binjy Featherwhistle
	["{npc:7954}, riding trainer"] = "{npc:7954}, 탈것 상급자",

	-- Step 2: Your free swift mechanostrider
	["Your free swift mechanostrider"] = "",
	-- {npc:7955} Milli Featherwhistle · {quest:99207} Swift as the Wind · {quest:99212} An Epic Ride
	["{npc:7955} takes {quest:99207} and offers {quest:99212}: talk to each armored mechanostrider at the depot, then go back to {npc:7955} and pick the one you like as your reward."] = "",
	["pick your swift mechanostrider"] = "",

	-- Step 3: Mechanostrider Piloting for other races
	-- {spell:10907} Mechanostrider Piloting
	["{spell:10907} for other races"] = "{spell:10907} (다른 종족)",
	-- {spell:10907} Mechanostrider Piloting · {skill:762} Riding · {npc:7954} Binjy Featherwhistle · {faction:54} Gnomeregan Exiles
	["Any Alliance race can buy these mechanostriders, but riding one also takes {spell:10907}, which only Gnomes get with {skill:762}. {npc:7954} teaches it to other races once they are Exalted with {faction:54} (the Gnomeregan Exiles Reputation guide shows the way). Until then, don't buy a mechanostrider for this character."] = "모든 얼라이언스 종족이 이 기계산책로를 살 수 있지만 탑승에는 {spell:10907}도 필요하며 노움만 {skill:762}과(와) 함께 받습니다. {faction:54}과(와) 확고한 동맹이 되면 {npc:7954}이(가) 다른 종족에게도 가르칩니다(그노모간 추방자 평판 가이드가 안내). 그 전에는 이 캐릭터로 기계산책로를 사지 마세요.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:7955} Milli Featherwhistle
	["Your first swift mechanostrider is free through the quest above. {npc:7955} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18772} Swift Green Mechanostrider
	["{item:18772}, 200g"] = "{item:18772}, 200골드",
	-- {item:18773} Swift White Mechanostrider
	["{item:18773}, 200g"] = "{item:18773}, 200골드",
	-- {item:18774} Swift Yellow Mechanostrider
	["{item:18774}, 200g"] = "{item:18774}, 200골드",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each swift mechanostrider for 200g at level 60."] = "{area:189}은(는) {area:131} 바로 동쪽에 있습니다. {npc:7954}은(는) {npc:7955}의 기계타조 옆에 서 있습니다. 60레벨에 {npc:7954}이(가) 수습 {skill:762}을(를) 가르쳐 줍니다(블리자드 개발진에 따르면 1,000골드). 블리자드에 따르면 탈것 타기를 배우면 탈것을 받습니다. Forever 클라이언트에서는 날쌘 기계타조를 60레벨에 각 200골드에 팝니다.",
	-- ["{area:189} is just east of {area:131}; {npc:7954} stands beside {npc:7955}'s mechanostriders. At 60 {npc:7954} teaches Journeyman {skill:762} to Gnomes for 1,000g (10% less at Honored with {faction:54}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each swift mechanostrider costs 200g here."] = "{area:189}은(는) {area:131} 바로 동쪽에 있고 {npc:7954}이(가) {npc:7955}의 기계산책로 곁에 서 있습니다. 60레벨에 {npc:7954}이(가) 노움에게 수습 {skill:762}을(를) 1,000골드에 가르칩니다({faction:54}과(와) 우호적이면 10% 할인). 블리자드는 탈것이 함께 온다고 합니다. 다른 종족은 각자 종족의 승마 교관에서 배웁니다. 여기서 빠른 기계산책로는 대당 200골드입니다.",
	-- ["{npc:7955} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:7955}이(가) 다른 색상을 팝니다(Forever 클라이언트에서 각 200골드). 원하는 것을 사거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
}
