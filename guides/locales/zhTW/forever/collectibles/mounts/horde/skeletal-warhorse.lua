-- Chinese (traditional) (zhTW): the guide forever/collectibles/mounts/horde/skeletal-warhorse (forever/collectibles/mounts/horde/skeletal-warhorse.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Skeletal Warhorse"] = "骷髏戰馬",

	-- Step 1: Journeyman Riding
	-- {skill:762} Riding
	["Journeyman {skill:762}"] = "中級{skill:762}",
	-- {npc:4773} Velma Warnam · {npc:4731} Zachariah Post · {area:159} Brill · {zone:1420} Tirisfal Glades · {skill:762} Riding · {faction:68} Undercity · {quest:99208} Swift as the Wind
	["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 60 {npc:4773} teaches Journeyman {skill:762} to Undead for 1,000g (10% less at Honored with {faction:68}). Take {npc:4773}'s quest, {quest:99208}, as you train: it sends you to {npc:4731} for your free first skeletal warhorse. Other races train it at their own race's riding trainer. More skeletal warhorses cost 200g each here."] = "",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "騎術訓練師{npc:4773}",

	-- Step 2: Your free skeletal warhorse
	["Your free skeletal warhorse"] = "",
	-- {npc:4731} Zachariah Post · {quest:99208} Swift as the Wind · {quest:99211} An Epic Ride
	["{npc:4731} takes {quest:99208} and offers {quest:99211}: talk to each armored skeletal horse at the stable, then go back to {npc:4731} and pick the one you like as your reward."] = "",
	["pick your skeletal warhorse"] = "",

	-- Step 3: Undead Horsemanship for other races
	-- {spell:10906} Undead Horsemanship
	["{spell:10906} for other races"] = "其他種族需要{spell:10906}",
	-- {spell:10906} Undead Horsemanship · {skill:762} Riding · {npc:4773} Velma Warnam · {faction:68} Undercity
	["Any Horde race can buy these skeletal horses, but riding one also takes {spell:10906}, which only Undead get with {skill:762}. {npc:4773} teaches it to other races once they are Exalted with {faction:68} (the Undercity Reputation guide shows the way). Until then, don't buy a skeletal horse for this character."] = "任何部落種族都能買這些骷髏馬，但騎乘還需要{spell:10906}，而只有不死族能透過{skill:762}獲得。其他種族在{faction:68}達到崇拜後，{npc:4773}才會教（幽暗城聲望攻略裡有路線）。在此之前，別給這個角色買骷髏馬。",

	-- Step 4: Pick a colour
	["Pick a colour"] = "挑選顏色",
	-- {npc:4731} Zachariah Post
	["Your first skeletal warhorse is free through the quest above. {npc:4731} sells the other colours (200g each in the Forever client): buy any you want, or none."] = "",
	-- {item:13334} Green Skeletal Warhorse
	["{item:13334}, 200g"] = "{item:13334}，200金",
	-- {item:18791} Purple Skeletal Warhorse
	["{item:18791}, 200g"] = "{item:18791}，200金",
	-- {npc:276793} Ochre Skeletal Warhorse
	-- plural, as words: Purple Skeletal Horses = {item:265840} Purple Skeletal Horse
	-- was: ["The new Forever Green, Dark and Purple Skeletal Horses and the {npc:265653} (level 60) have no known source yet."] = "Forever新增的綠色、深色和紫色骸骨戰馬以及{npc:265653}（60級）目前還沒有已知來源。"
	["The new Forever Green, Dark and Purple Skeletal Horses and the {npc:276793} (level 60) have no known source yet."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The new Forever Green, Dark and Purple Skeletal Horses and the {npc:265653} (level 60) have no known source yet."] = "Forever新增的綠色、深色和紫色骸骨戰馬以及{npc:265653}（60級）目前還沒有已知來源。",
	-- ["{npc:4731} sells the other colours (200g each in the Forever client). Buy any you want, or none if the mount you were given is the one you like."] = "{npc:4731}出售其他顏色（Forever用戶端中每隻200金）。想要哪隻就買，如果你喜歡獲贈的那隻，也可以都不買。",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 60 {npc:4773} teaches Journeyman {skill:762} (1,000g per Blizzard's designers); Blizzard says learning riding grants a mount. The Forever client sells each skeletal warhorse for 200g at level 60."] = "{npc:4773}和{npc:4731}的馬廄在{zone:1420}的{area:159}。60級時{npc:4773}教授中級{skill:762}（依暴雪設計師為1,000金）；暴雪表示學會騎術會獲得一隻坐騎。Forever用戶端在60級時以每隻200金出售骷髏戰馬。",
	-- ["{npc:4773} and {npc:4731}'s stable are in {area:159}, {zone:1420}. At 60 {npc:4773} teaches Journeyman {skill:762} to Undead for 1,000g (10% less at Honored with {faction:68}); Blizzard says it comes with a mount. Other races train it at their own race's riding trainer. Each skeletal warhorse costs 200g here."] = "{npc:4773}和{npc:4731}的馬廄位於{zone:1420}的{area:159}。60級時，{npc:4773}以1000金教導不死族中級{skill:762}（{faction:68}達到尊敬可便宜10%）；暴雪說會附贈一隻坐騎。其他種族在自己種族的騎術訓練師那裡學習。這裡的每匹骷髏戰馬售價200金。",
}
