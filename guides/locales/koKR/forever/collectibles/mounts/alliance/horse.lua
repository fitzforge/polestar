-- Korean (koKR): the guide forever/collectibles/mounts/alliance/horse (forever/collectibles/mounts/alliance/horse.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Horse"] = "말",

	-- Step 1: Learn to ride
	["Learn to ride"] = "탈것 타기 배우기",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:97170} Learning to Ride
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}). Take his quest, {quest:97170}, as you train: it sends you to {npc:384} for your free first horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "{npc:4732}, 탈것 상급자",

	-- Step 2: Learning to Ride to Katie Hunter
	-- {quest:97170} Learning to Ride · {npc:384} Katie Hunter
	["{quest:97170} to {npc:384}"] = "",
	-- {npc:384} Katie Hunter · {quest:97170} Learning to Ride
	["{npc:384}, at the horse pen, takes {quest:97170} and then gives you your first horse for free through her quest."] = "",

	-- Step 3: Your free horse
	["Your free horse"] = "",
	-- {npc:384} Katie Hunter · {quest:97045} Your First Horse · {npc:268313} Black Stallion · {npc:1460} Unger Statforth · {area:150} Menethil Harbor
	["{npc:384}'s {quest:97045}: talk to each of the three horses in her pen, then go back to her and pick the one you like as your reward. It's one free mount per character. Want the {npc:268313}? It isn't one of hers: skip this step and take {npc:1460}'s {quest:97045} in {area:150} instead (the next-but-one step)."] = "",
	["pick your horse"] = "",

	-- Step 4: Horse Riding for other races
	-- {spell:824} Horse Riding
	["{spell:824} for other races"] = "{spell:824} (다른 종족)",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "모든 얼라이언스 종족이 이 말을 살 수 있지만 탑승에는 {spell:824}도 필요하며 인간만 {skill:762}과(와) 함께 받습니다. {faction:72}과(와) 확고한 동맹이 되면 {npc:4732}이(가) 다른 종족에게도 가르칩니다(스톰윈드 평판 가이드가 안내). 그 전에는 이 캐릭터로 말을 사지 마세요.",

	-- Step 5: Pick a colour
	["Pick a colour"] = "색상 고르기",
	-- {npc:384} Katie Hunter
	["Your first horse is free through {npc:384}'s quest. She sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:2414} Pinto Bridle
	["{item:2414}, 20g"] = "{item:2414}, 20골드",
	-- {item:5655} Chestnut Mare Bridle
	["{item:5655}, 20g"] = "{item:5655}, 20골드",
	-- {item:5656} Brown Horse Bridle
	["{item:5656}, 20g"] = "{item:5656}, 20골드",

	-- Step 6: Your free Black Stallion
	-- {npc:268313} Black Stallion
	["Your free {npc:268313}"] = "",
	-- {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands · {quest:97171} Your First Horse · {npc:268313} Black Stallion · {npc:384} Katie Hunter
	["{npc:1460}, at the stables of {area:150} in the {zone:1437}, gives his own {quest:97171}, with the {npc:268313} among the choices: talk to each of his horses, then go back to him and pick it. It's the same one free mount per character, so only if you skipped {npc:384}'s."] = "",
	-- {npc:268313} Black Stallion
	["pick the {npc:268313}"] = "",

	-- Step 7: Black Stallion in Menethil Harbor
	-- {npc:268313} Black Stallion · {area:150} Menethil Harbor
	-- was: ["{npc:5404} in {area:150}"] = "{area:150}의 {npc:5404}"
	["{npc:268313} in {area:150}"] = "",
	-- {npc:268313} Black Stallion · {npc:384} Katie Hunter · {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands
	["The {npc:268313} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "",
	-- {item:2411} Black Stallion Bridle · {npc:1460} Unger Statforth
	["{item:2411}, 20g, {npc:1460}"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{item:2411} is in the client, but no vendor is confirmed to sell it in Forever."] = "{item:2411}은(는) 클라이언트에 있지만, Forever에서 판매하는 상인은 확인되지 않았습니다.",
	-- ["{npc:384} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384}이(가) 다른 색상을 판매합니다(Forever 클라이언트에서 각 20골드). 원하는 것을 구매하거나, 받은 탈것이 마음에 들면 사지 않아도 됩니다.",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "{npc:4732}와(과) {npc:384}의 말 우리는 {zone:1429} 동쪽 {area:88}에 있습니다. 40레벨에 {npc:4732}이(가) {skill:762}을(를) 가르치며(블리자드 개발진 기준 100골드), 배우면 탈것을 하나 받습니다. Forever 클라이언트에서는 모든 얼라이언스 종족이 이 탈것을 탈 수 있습니다.",
	-- ["{npc:5404} in {area:150}"] = "{area:150}의 {npc:5404}",
}
