-- Chinese (traditional) (zhTW): the guide forever/collectibles/mounts/alliance/horse (forever/collectibles/mounts/alliance/horse.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Horse"] = "馬",

	-- Step 1: Learn to ride
	["Learn to ride"] = "學習騎術",
	-- {npc:4732} Randal Hunter · {npc:384} Katie Hunter · {area:88} Eastvale Logging Camp · {zone:1429} Elwynn Forest · {skill:762} Riding · {faction:72} Stormwind · {quest:97170} Learning to Ride
	["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}). Take his quest, {quest:97170}, as you train: it sends you to {npc:384} for your free first horse. Other races learn {skill:762}, and get their own free first mount, at their own race's riding trainer."] = "",
	-- {npc:4732} Randal Hunter
	["{npc:4732}, riding trainer"] = "騎術訓練師{npc:4732}",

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
	["{spell:824} for other races"] = "其他種族的{spell:824}",
	-- {spell:824} Horse Riding · {skill:762} Riding · {npc:4732} Randal Hunter · {faction:72} Stormwind
	["Any Alliance race can buy these horses, but riding one also takes {spell:824}, which only Humans get with {skill:762}. {npc:4732} teaches it to other races once they are Exalted with {faction:72} (the Stormwind Reputation guide shows the way). Until then, don't buy a horse for this character."] = "任何聯盟種族都能買這些馬，但騎乘還需要{spell:824}，只有人類能隨{skill:762}獲得。其他種族達到{faction:72}崇拜後可由{npc:4732}教授（暴風城聲望攻略給出了路線）。在此之前，別給這個角色買馬。",

	-- Step 5: Pick a colour
	["Pick a colour"] = "挑選顏色",
	-- {npc:384} Katie Hunter
	["Your first horse is free through {npc:384}'s quest. She sells the other colours (20g each in the Forever client): buy any you want, or none."] = "",
	-- {item:2414} Pinto Bridle
	["{item:2414}, 20g"] = "{item:2414}，20金",
	-- {item:5655} Chestnut Mare Bridle
	["{item:5655}, 20g"] = "{item:5655}，20金",
	-- {item:5656} Brown Horse Bridle
	["{item:5656}, 20g"] = "{item:5656}，20金",

	-- Step 6: Your free Black Stallion
	-- {npc:268313} Black Stallion
	["Your free {npc:268313}"] = "",
	-- {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands · {quest:97171} Your First Horse · {npc:268313} Black Stallion · {npc:384} Katie Hunter
	["{npc:1460}, at the stables of {area:150} in the {zone:1437}, gives his own {quest:97171}, with the {npc:268313} among the choices: talk to each of his horses, then go back to him and pick it. It's the same one free mount per character, so only if you skipped {npc:384}'s."] = "",
	-- {npc:268313} Black Stallion
	["pick the {npc:268313}"] = "",

	-- Step 7: Black Stallion in Menethil Harbor
	-- {npc:268313} Black Stallion · {area:150} Menethil Harbor
	-- was: ["{npc:5404} in {area:150}"] = "{npc:5404}在{area:150}"
	["{npc:268313} in {area:150}"] = "",
	-- {npc:268313} Black Stallion · {npc:384} Katie Hunter · {npc:1460} Unger Statforth · {area:150} Menethil Harbor · {zone:1437} Wetlands
	-- was: ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "{npc:5404}不在{npc:384}處：它由{npc:1460}出售，地點在{zone:1437}的{area:150}馬廄（Forever客戶端裡20金）。除非你想要那個顏色，否則跳過。"
	["The {npc:268313} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "",
	-- {item:2411} Black Stallion Bridle · {npc:1460} Unger Statforth
	["{item:2411}, 20g, {npc:1460}"] = "{item:2411}，20金，{npc:1460}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The {npc:5404} is not at {npc:384}: {npc:1460} sells it, at the stables of {area:150} in the {zone:1437} (20g in the Forever client). Skip this unless you want that colour."] = "{npc:5404}不在{npc:384}處：它由{npc:1460}出售，地點在{zone:1437}的{area:150}馬廄（Forever客戶端裡20金）。除非你想要那個顏色，否則跳過。",
	-- ["{item:2411} is in the client, but no vendor is confirmed to sell it in Forever."] = "{item:2411}存在於用戶端中，但尚未確認Forever中有商人出售。",
	-- ["{npc:384} sells the other colours (20g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:384}出售其他顏色（Forever用戶端中每隻20金）。想要哪隻就買，如果你喜歡獲贈的那隻，也可以都不買。",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} (100g per Blizzard's designers), and learning it gives you a mount. The Forever client lets every Alliance race ride these."] = "{npc:4732}和{npc:384}的馬欄在{zone:1429}東部的{area:88}。40級時{npc:4732}教授{skill:762}（依暴雪設計師為100金），學會後會獲得一隻坐騎。Forever用戶端允許所有聯盟種族騎乘。",
	-- ["{npc:4732} and {npc:384}'s horse pen are at {area:88} in eastern {zone:1429}. At 40 {npc:4732} teaches {skill:762} to Humans for 100g (10% less at Honored with {faction:72}), and it comes with a horse. Other races learn {skill:762}, with their own first mount, at their own race's riding trainer."] = "{npc:4732}和{npc:384}的馬廄在{zone:1429}東部的{area:88}。40級時{npc:4732}以100金教人類{skill:762}（{faction:72}尊敬時便宜10%），並附贈一匹馬。其他種族在本族的騎術訓練師處學習{skill:762}，同時獲得自己的第一隻坐騎。",
	-- ["{npc:5404} in {area:150}"] = "{npc:5404}在{area:150}",
}
