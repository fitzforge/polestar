-- Korean (koKR): the guide forever/collectibles/mounts/horde/great-kodo (forever/collectibles/mounts/horde/great-kodo.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Great Kodo"] = "거대한 코도",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "수습 {skill:762}",
	-- {npc:3690} Kar Stormsinger · {npc:3685} Harb Clawhoof · {area:222} Bloodhoof Village · {zone:1412} Mulgore · {skill:762} Riding · {faction:81} Thunder Bluff · {quest:99202} Swift as the Wind
	["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} to Tauren for 1,000g (10% less at Honored with {faction:81}). Take {npc:3690}'s quest, {quest:99202}, as you train: it sends you to {npc:3685} for your free first great kodo. Other races train it at their own race's riding trainer. More great kodos cost 200g each here."] = "",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, 탈것 상급자",

	-- Step 2: Your free great kodo
	["Your free great kodo"] = "",
	-- {npc:3685} Harb Clawhoof · {quest:99202} Swift as the Wind · {quest:99217} An Epic Ride
	["{npc:3685} takes {quest:99202} and offers {quest:99217}: talk to each armored kodo beside him, then go back to {npc:3685} and pick the one you like as your reward."] = "",
	["pick your great kodo"] = "",

	-- Step 3: Kodo Riding for other races
	-- {spell:18995} Kodo Riding
	["{spell:18995} for other races"] = "{spell:18995} (다른 종족)",
	-- {spell:18995} Kodo Riding · {skill:762} Riding · {npc:3690} Kar Stormsinger · {faction:81} Thunder Bluff
	["Any Horde race can buy these kodos, but riding one also takes {spell:18995}, which only Tauren get with {skill:762}. {npc:3690} teaches it to other races once they are Exalted with {faction:81} (the Thunder Bluff Reputation guide shows the way). Until then, don't buy a kodo for this character."] = "모든 호드 종족이 이 코도를 살 수 있지만 탑승에는 {spell:18995}도 필요하며 타우렌만 {skill:762}과(와) 함께 받습니다. {faction:81}과(와) 확고한 동맹이 되면 {npc:3690}이(가) 다른 종족에게도 가르칩니다(썬더 블러프 평판 가이드가 안내). 그 전에는 이 캐릭터로 코도를 사지 마세요.",

	-- Step 4: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:3685} Harb Clawhoof
	["Your first great kodo is free through the quest above. {npc:3685} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:18793} Great White Kodo
	["{item:18793}, 200g"] = "{item:18793}, 200골드",
	-- {item:18794} Great Brown Kodo
	["{item:18794}, 200g"] = "{item:18794}, 200골드",
	-- {item:18795} Great Gray Kodo
	["{item:18795}, 200g"] = "{item:18795}, 200골드",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:3685} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:3685}이(가) 다른 색상을 팝니다(Forever 클라이언트 기준 각 200골드). 원하는 것을 구매하거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
	-- ["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each great kodo for 200g at level 60."] = "{zone:1412} {area:222}에 {npc:3690}와(과) {npc:3685}의 코도가 있습니다. 60레벨에 {npc:3690}이(가) 수습 {skill:762}을(를) 가르칩니다(블리자드 설계 기준 1,000골드). 블리자드에 따르면 탈것 타기를 배우면 탈것을 하나 얻습니다. Forever 클라이언트는 거대한 코도를 60레벨에 각 200골드에 팝니다.",
	-- ["{npc:3690} and {npc:3685}'s kodos are in {area:222}, {zone:1412}. At 60 {npc:3690} teaches Journeyman {skill:762} to Tauren for 1,000g (10% less at Honored with {faction:81}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each great kodo costs 200g here."] = "{npc:3690}과(와) {npc:3685}의 코도가 {zone:1412}의 {area:222}에 있습니다. 60레벨에 {npc:3690}이(가) 타우렌에게 수습 {skill:762}을(를) 1,000골드에 가르칩니다({faction:81}과(와) 우호적이면 10% 할인). 블리자드는 탈것이 함께 온다고 합니다. 다른 종족은 각자 종족의 승마 교관에서 배웁니다. 여기서 큰 코도는 마리당 200골드입니다.",
}
