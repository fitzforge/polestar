-- Chinese (simplified) (zhCN): the guide forever/professions/enchanting (forever/professions/enchanting.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Enchanting
	-- {skill:333} Enchanting
	["Learn {skill:333}"] = "学习{skill:333}",
	["No character level needed."] = "",

	-- Step 2: Buy 1 Copper Rod
	-- {item:6217} Copper Rod
	["Buy 1 {item:6217}"] = "",
	-- {item:6218} Runed Copper Rod
	["For 1 {item:6218}."] = "",

	-- Step 3: Buy 19 Motes of Magic
	["Buy 19 Motes of Magic"] = "",
	-- {item:6218} Runed Copper Rod · {spell:7418} Enchant Bracer - Inferior Stamina
	["For 1 {item:6218} and 18 {spell:7418}."] = "",

	-- Step 4: Craft 1 Runed Copper Rod
	-- {item:6218} Runed Copper Rod
	["Craft 1 {item:6218}"] = "",
	-- {skill:333} Enchanting
	["{skill:333} 1-75: vendor goods"] = "{skill:333} 1–75：商人材料",
	-- {item:6217} Copper Rod · {item:247786} Mote of Magic · {zone:1453} Stormwind City · {npc:1318} Jessara Cordell · {zone:1454} Orgrimmar · {npc:3346} Kithas
	["Buy the whole bracket's share in one go: 1 {item:6217} (1s 24c) and 32 {item:247786} (3s 20c); about 4s 44c in all. The arrow picks the nearest seller of your faction ({zone:1453}: {npc:1318}; {zone:1454}: {npc:3346})."] = "一次买齐本阶段所需的1根{item:6217}（1银24铜）和32份{item:247786}（3银20铜），总计约4银44铜。箭头会指向最近的本阵营商人，{zone:1453}找{npc:1318}，{zone:1454}找{npc:3346}。",

	-- Step 3: Get Strange Dust
	-- {item:10940} Strange Dust
	["Get {item:10940}"] = "获取{item:10940}",
	-- {item:10940} Strange Dust · {skill:333} Enchanting · {spell:7420} Enchant Chest - Inferior Stamina
	["You need 51 {item:10940} for {skill:333} 1-75: {spell:7420}. {skill:333}: disenchant green items of item level 5-20. Or buy them at the Auction House."] = "",
	["It takes {skill:333} to about 2. A tool: it stays in your bags, and every enchant needs it."] = "",
	["Disenchant your green items until 20 · Disenchant: Professions tab (K by default)"] = "",
	["Nearly every item gives a point below 20."] = "",
	["No green items left to break"] = "",

	-- Step 6: Craft 18 Enchant Bracer - Inferior Stamina until 20
	-- {spell:7418} Enchant Bracer - Inferior Stamina
	["Craft 18 {spell:7418} until 20"] = "",
	["Only if disenchanting didn't get you to 20. Any bracer you wear or carry takes them all, one over the last."] = "",

	-- Step 7: Get 50 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 50 {item:10940} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["For 50 {spell:7420}."] = "",

	-- Step 7: Journeyman Enchanting
	-- {skill:333} Enchanting
	["Journeyman {skill:333}"] = "中级{skill:333}",
	-- {skill:333} Enchanting · {npc:5157} Gimble Thistlefuzz · {zone:1455} Ironforge · {npc:1317} Lucan Cordell · {zone:1453} Stormwind City · {npc:4213} Taladan · {zone:1457} Darnassus · {npc:7949} Xylinnia Starshine · {zone:1444} Feralas · {npc:3345} Godan · {zone:1454} Orgrimmar · {npc:4616} Lavinia Crowe · {zone:1458} Undercity · {npc:3011} Teg Dawnstrider · {zone:1456} Thunder Bluff · {spell:7771} Enchant Cloak - Minor Protection · {item:1210} Shadowgem · {item:6338} Silver Rod · {item:10938} Lesser Magic Essence · {item:10940} Strange Dust · {item:11083} Soul Dust
	["Journeyman raises the cap from 75 to 150 for 5s (Classic's price; Forever's is not in the data); it needs {skill:333} 50 and character level 10, so you can take it on any visit from 50. Not every {skill:333} trainer teaches it: Alliance {npc:5157} ({zone:1455}), {npc:1317} ({zone:1453}), {npc:4213} ({zone:1457}) and {npc:7949} ({zone:1444}); Horde {npc:3345} ({zone:1454}), {npc:4616} ({zone:1458}) and {npc:3011} ({zone:1456}). The arrow picks the nearest of your faction. Learn now: {spell:7771} (from 70, 2s). 75-150 takes about 2s of recipes, plus 1 {item:1210}, 1 {item:6338}, 4 {item:10938}, 121 {item:10940} and 20 {item:11083} to gather or buy."] = "中级训练可将上限从75提高到150，费用5银币（这是经典版价格；数据中没有无限服的价格）；需要 {skill:333} 50及角色10级，因此从50点起，任何一次拜访都可以学习。并非所有 {skill:333} 训练师都会教：联盟有 {npc:5157}（{zone:1455}）、{npc:1317}（{zone:1453}）、{npc:4213}（{zone:1457}）和 {npc:7949}（{zone:1444}）；部落有 {npc:3345}（{zone:1454}）、{npc:4616}（{zone:1458}）和 {npc:3011}（{zone:1456}）。箭头会选择最近的本阵营训练师。现在学习：{spell:7771}（70点起可学，2银币）。75—150阶段的配方费用约2银币，另需收集或购买1颗 {item:1210}、1根 {item:6338}、4份 {item:10938}、121份 {item:10940} 和20份 {item:11083}。",

	-- Step 8: Enchanting 75-150: vendor goods
	-- {skill:333} Enchanting
	["{skill:333} 75-150: vendor goods"] = "{skill:333} 75-150：商人材料",
	-- {item:10938} Lesser Magic Essence
	["Buy the whole bracket's share in one go: 4 {item:10938} (32s). The arrow picks the nearest seller of your faction. {item:10938}: no vendor of the other faction sells it; that side gathers or buys it at the Auction House (next steps)."] = "一次买齐本阶段的用量：4个{item:10938}（32银币）。箭头会指向本阵营最近的商人。{item:10938}：另一阵营没有商人出售；该阵营需要自己获取或在拍卖行购买（见后续步骤）。",

	-- Step 9: Get Shadowgem
	-- {item:1210} Shadowgem
	["Get {item:1210}"] = "获取{item:1210}",
	-- {item:1210} Shadowgem · {skill:333} Enchanting · {item:6339} Runed Silver Rod · {object:1731} Copper Vein · {object:1732} Tin Vein · {object:1733} Silver Vein
	["You need 1 {item:1210} for {skill:333} 75-150: {item:6339}. {item:1210} turns up in about one {object:1731}, {object:1732} or {object:1733} in 100: keep the ones you find while mining. Or buy it at the Auction House."] = "",

	-- Step 10: Get Silver Rod
	-- {item:6338} Silver Rod
	["Get {item:6338}"] = "获取{item:6338}",
	-- {item:6338} Silver Rod · {skill:333} Enchanting · {item:6339} Runed Silver Rod · {skill:164} Blacksmithing
	["You need 1 {item:6338} for {skill:333} 75-150: {item:6339}. {skill:164}: {item:6338}. Or buy it at the Auction House."] = "",

	-- Step 11: Get Strange Dust
	-- {item:10940} Strange Dust · {skill:333} Enchanting · {spell:7420} Enchant Chest - Inferior Stamina · {spell:7771} Enchant Cloak - Minor Protection · {item:6339} Runed Silver Rod
	["You need 121 {item:10940} for {skill:333} 75-150: {spell:7420}, {spell:7771} and {item:6339}. {skill:333}: disenchant green items of item level 5-20. Or buy them at the Auction House."] = "",

	-- Step 12: Get Soul Dust
	-- {item:11083} Soul Dust
	["Get {item:11083}"] = "获取{item:11083}",
	-- {item:11083} Soul Dust · {skill:333} Enchanting · {spell:13501} Enchant Bracer - Lesser Stamina
	["You need 20 {item:11083} for {skill:333} 75-150: {spell:13501}. {skill:333}: disenchant green items of item level 21-30. Or buy them at the Auction House."] = "",

	-- Step 13: Enchanting 75-150: Auction House
	-- {skill:333} Enchanting
	["{skill:333} 75-150: Auction House"] = "{skill:333} 75-150：拍卖行",
	-- {item:10938} Lesser Magic Essence
	["What 75-150 takes that the Auction House sells and no step above farms: 4 {item:10938}. The counts drop by what your bags, bank and mail hold."] = "附魔75–150阶段需要4份{item:10938}，前面的步骤没有安排获取，可以在拍卖行购买。所需数量会扣除背包、银行和邮件中已有的材料。",

	-- Step 14: Enchant Chest - Inferior Stamina to 90
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Learn {spell:7420}"] = "",

	-- Step 9: Craft 50 Enchant Chest - Inferior Stamina until 70
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 50 {spell:7420} until 70"] = "",
	["About 50 crafts. Any chest piece you wear or carry takes them all."] = "",

	-- Step 10: Get 69 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 69 {item:10940} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:7420} Enchant Chest - Inferior Stamina · {spell:7457} Enchant Bracer - Minor Stamina · {spell:7771} Enchant Cloak - Minor Protection
	["For 21 {spell:7420}, 15 {spell:7457} and 9 {spell:7771}."] = "",

	-- Step 11: Train Journeyman Enchanting
	-- {skill:333} Enchanting
	["Train Journeyman {skill:333}"] = "",
	["Needs level 10."] = "",

	-- Step 12: Learn Enchant Bracer - Minor Stamina
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Learn {spell:7457}"] = "",
	["For 85-100: taught here now, so no second trip."] = "",

	-- Step 13: Learn Enchant Cloak - Minor Protection
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Learn {spell:7771}"] = "",
	["For 100-109: taught here now, so no second trip."] = "",

	-- Step 14: Learn Enchant Chest - Inferior Stamina
	["Taught at 20, before the part of the guide you started from."] = "",

	-- Step 15: Craft 21 Enchant Chest - Inferior Stamina until 85
	-- {spell:7420} Enchant Chest - Inferior Stamina
	["Craft 21 {spell:7420} until 85"] = "",
	["About 21 crafts."] = "",

	-- Step 16: Craft 15 Enchant Bracer - Minor Stamina until 100
	-- {spell:7457} Enchant Bracer - Minor Stamina
	["Craft 15 {spell:7457} until 100"] = "",
	["About 15 crafts."] = "",

	-- Step 17: Craft 9 Enchant Cloak - Minor Protection until 109
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 9 {spell:7771} until 109"] = "",
	["About 9 crafts. Any cloak you wear or carry takes them all."] = "",

	-- Step 18: Get 1 Shadowgem
	-- {item:1210} Shadowgem
	["Get 1 {item:1210}"] = "",
	-- {item:6339} Runed Silver Rod
	["For 1 {item:6339}."] = "",

	-- Step 19: Get 1 Silver Rod
	-- {item:6338} Silver Rod
	["Get 1 {item:6338}"] = "",

	-- Step 20: Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Lesser Magic Essences = {item:10938} Lesser Magic Essence
	["Get 4 Lesser Magic Essences · Disenchant: Professions tab (K by default)"] = "",

	-- Step 21: Get 3 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 3 {item:10940} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 22: Learn Runed Silver Rod
	-- {spell:7795} Runed Silver Rod
	["Learn {spell:7795}"] = "",

	-- Step 23: Craft 1 Runed Silver Rod
	-- {item:6339} Runed Silver Rod
	["Craft 1 {item:6339}"] = "",
	-- {skill:333} Enchanting
	["It takes {skill:333} to about 110. A tool: the enchants from 130 need this rod in your bags."] = "",

	-- Step 24: Get 138 Strange Dust · Disenchant: Professions tab (K by default)
	-- {item:10940} Strange Dust
	["Get 138 {item:10940} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:7771} Enchant Cloak - Minor Protection · {spell:7863} Enchant Boots - Minor Stamina
	["For 29 {spell:7771} and 20 {spell:7863}."] = "",

	-- Step 25: Learn Enchant Cloak - Minor Protection
	["Taught at 70, before the part of the guide you started from."] = "",

	-- Step 26: Craft 29 Enchant Cloak - Minor Protection until 130
	-- {spell:7771} Enchant Cloak - Minor Protection
	["Craft 29 {spell:7771} until 130"] = "",
	["About 29 crafts. Short of 130 after these? The boots next carry on from where you are."] = "",

	-- Step 27: Learn Enchant Boots - Minor Stamina
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Learn {spell:7863}"] = "",

	-- Step 28: Craft 20 Enchant Boots - Minor Stamina until 150
	-- {spell:7863} Enchant Boots - Minor Stamina
	["Craft 20 {spell:7863} until 150"] = "",
	["About 20 crafts. Any boots you wear or carry take them all."] = "",

	-- Step 29: Buy 41 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 41 Leaded Vials"] = "",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil · Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 16 Minor Mana Oils and 25 Lesser Wizard Oils."] = "",

	-- Step 30: Buy 32 Maple Seeds
	-- plural, as words: Maple Seeds = {item:17034} Maple Seed
	["Buy 32 Maple Seeds"] = "",
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["For 16 Minor Mana Oils."] = "",

	-- Step 31: Buy 50 Stranglethorn Seeds
	-- plural, as words: Stranglethorn Seeds = {item:17035} Stranglethorn Seed
	["Buy 50 Stranglethorn Seeds"] = "",
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 25 Lesser Wizard Oils."] = "",

	-- Step 32: Get 1 Iridescent Pearl
	-- {item:5500} Iridescent Pearl
	["Get {item:5500} (Alliance)"] = "获取{item:5500}（联盟）",
	-- {item:5500} Iridescent Pearl · {skill:333} Enchanting · {item:11130} Runed Golden Rod
	-- plural, as words: Giant Clams = {object:2744} Giant Clam
	["You need 1 {item:5500} for {skill:333} 150-225: {item:11130}. Open the Giant Clams at the marked spot. Or buy it at the Auction House."] = "",

	-- Step 19: Get Iridescent Pearl (Horde)
	-- {item:5500} Iridescent Pearl
	["Get {item:5500} (Horde)"] = "获取{item:5500}（部落）",

	-- Step 20: Get Greater Astral Essence
	-- {item:11082} Greater Astral Essence
	["Get {item:11082}"] = "获取{item:11082}",
	-- {item:11082} Greater Astral Essence · {skill:333} Enchanting · {item:11130} Runed Golden Rod
	["You need 1 {item:11082} for {skill:333} 150-225: {item:11130}. {skill:333}: disenchant green items of item level 16-25. Or buy it at the Auction House."] = "",
	["Get 1 {item:5500}"] = "",
	["For 1 {item:11130}."] = "",
	["Get 1 {item:11082} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 34: Get 1 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 1 {item:11083} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 35: Get 1 Golden Rod
	-- {item:11128} Golden Rod
	["Get {item:11128}"] = "获取{item:11128}",
	-- {item:11128} Golden Rod · {skill:333} Enchanting · {item:11130} Runed Golden Rod · {skill:164} Blacksmithing
	["You need 1 {item:11128} for {skill:333} 150-225: {item:11130}. {skill:164}: {item:11128}. Or buy it at the Auction House."] = "",

	-- Step 23: Get Greater Mystic Essence
	-- {item:11135} Greater Mystic Essence
	["Get {item:11135}"] = "获取{item:11135}",
	-- {item:11135} Greater Mystic Essence · {skill:333} Enchanting · {item:11145} Runed Truesilver Rod
	["You need 1 {item:11135} for {skill:333} 150-225: {item:11145}. {skill:333}: disenchant green items of item level 26-35. Or buy it at the Auction House."] = "",

	-- Step 24: Get Vision Dust
	-- {item:11137} Vision Dust
	["Get {item:11137}"] = "获取{item:11137}",
	-- {item:11137} Vision Dust · {skill:333} Enchanting · {item:11145} Runed Truesilver Rod · {spell:13746} Enchant Cloak - Greater Defense
	["You need 21 {item:11137} for {skill:333} 150-225: {item:11145} and {spell:13746}. {skill:333}: disenchant green items of item level 31-40. Or buy them at the Auction House."] = "",

	-- Step 25: Get Truesilver Rod
	-- {item:11144} Truesilver Rod
	["Get {item:11144}"] = "获取{item:11144}",
	-- {item:11144} Truesilver Rod · {skill:333} Enchanting · {item:11145} Runed Truesilver Rod · {skill:164} Blacksmithing
	["You need 1 {item:11144} for {skill:333} 150-225: {item:11145}. {skill:164}: {item:11144}. Or buy it at the Auction House."] = "",

	-- Step 26: Enchanting 150-225: Auction House
	["Get 1 {item:11128}"] = "",
	-- {skill:333} Enchanting
	["Train Expert {skill:333}"] = "",
	["Needs level 20."] = "",

	-- Step 37: Learn Runed Golden Rod
	-- {spell:13628} Runed Golden Rod
	["Learn {spell:13628}"] = "",

	-- Step 38: Craft 1 Runed Golden Rod
	-- {item:11130} Runed Golden Rod
	["Craft 1 {item:11130}"] = "",
	-- {skill:333} Enchanting
	["It takes {skill:333} to about 151. A tool: the enchants from 160 need this rod in your bags."] = "",

	-- Step 39: Get 60 Soul Dust · Disenchant: Professions tab (K by default)
	-- {item:11083} Soul Dust
	["Get 60 {item:11083} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:13637} Enchant Boots - Lesser Agility
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["For 16 Minor Mana Oils and 44 {spell:13637}."] = "",

	-- Step 40: Buy Formula: Minor Mana Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "",

	-- Step 41: Buy Formula: Minor Mana Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20752} Formula: Minor Mana Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20752} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "",

	-- Step 42: Use Formula: Minor Mana Oil
	-- {item:20752} Formula: Minor Mana Oil
	["Use {item:20752}"] = "",
	-- {item:20745} Minor Mana Oil
	["It teaches {item:20745}."] = "",

	-- Step 43: Craft 16 Minor Mana Oils until 165
	-- plural, as words: Minor Mana Oils = {item:20745} Minor Mana Oil
	["Craft 16 Minor Mana Oils until 165"] = "",
	["About 16 crafts."] = "",

	-- Step 44: Learn Enchant Boots - Lesser Agility
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Learn {spell:13637}"] = "",

	-- Step 45: Craft 44 Enchant Boots - Lesser Agility until 200
	-- {spell:13637} Enchant Boots - Lesser Agility
	["Craft 44 {spell:13637} until 200"] = "",
	["About 44 crafts. Yellow from 180: short of 200? A few more do it."] = "",

	-- Step 46: Get 1 Black Pearl
	-- {item:7971} Black Pearl
	["What 150-225 takes that the Auction House sells and no step above farms: 1 {item:7971}. The counts drop by what your bags, bank and mail hold."] = "附魔150–225阶段需要1颗{item:7971}，前面的步骤没有安排获取，可以在拍卖行购买。所需数量会扣除背包、银行和邮件中已有的材料。",
	["Get 1 {item:7971}"] = "",
	["For 1 {item:11145}."] = "",

	-- Step 47: Get 1 Greater Mystic Essence · Disenchant: Professions tab (K by default)
	-- {item:11135} Greater Mystic Essence
	["Get 1 {item:11135} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 48: Get 1 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 1 {item:11137} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 49: Get 1 Truesilver Rod
	-- {item:11144} Truesilver Rod
	["Get 1 {item:11144}"] = "",

	-- Step 50: Learn Runed Truesilver Rod
	-- {spell:13702} Runed Truesilver Rod
	["Learn {spell:13702}"] = "",

	-- Step 51: Craft 1 Runed Truesilver Rod
	-- {item:11145} Runed Truesilver Rod
	["Craft 1 {item:11145}"] = "",
	-- {skill:333} Enchanting
	["It takes {skill:333} to about 201. A tool: the enchants from 205 need this rod in your bags."] = "",

	-- Step 52: Get 30 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 30 {item:11137} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:13746} Enchant Cloak - Greater Defense
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["For 25 Lesser Wizard Oils and 5 {spell:13746}."] = "",

	-- Step 53: Buy Formula: Lesser Wizard Oil · Jessara Cordell, Vaean, Tilli Thistlefuzz, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:1318} Jessara Cordell · {npc:4228} Vaean · {npc:5158} Tilli Thistlefuzz · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:1318}, {npc:4228}, {npc:5158}, {npc:15419} or {npc:257020}"] = "",

	-- Step 54: Buy Formula: Lesser Wizard Oil · Kithas, Nata Dawnstrider, Thaddeus Webb, Lilly, Leo Sarn, Kania or Nasalanna Windsinger
	-- {item:20753} Formula: Lesser Wizard Oil · {npc:3346} Kithas · {npc:3012} Nata Dawnstrider · {npc:4617} Thaddeus Webb · {npc:5757} Lilly · {npc:5758} Leo Sarn · {npc:15419} Kania · {npc:257020} Nasalanna Windsinger
	["Buy {item:20753} · {npc:3346}, {npc:3012}, {npc:4617}, {npc:5757}, {npc:5758}, {npc:15419} or {npc:257020}"] = "",

	-- Step 55: Use Formula: Lesser Wizard Oil
	-- {item:20753} Formula: Lesser Wizard Oil
	["Use {item:20753}"] = "",
	-- {item:20746} Lesser Wizard Oil
	["It teaches {item:20746}."] = "",

	-- Step 56: Craft 25 Lesser Wizard Oils until 220
	-- plural, as words: Lesser Wizard Oils = {item:20746} Lesser Wizard Oil
	["Craft 25 Lesser Wizard Oils until 220"] = "",
	["About 25 crafts."] = "",

	-- Step 57: Learn Enchant Cloak - Greater Defense
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Learn {spell:13746}"] = "",

	-- Step 58: Craft 5 Enchant Cloak - Greater Defense until 225
	-- {spell:13746} Enchant Cloak - Greater Defense
	["Craft 5 {spell:13746} until 225"] = "",
	["About 5 crafts."] = "",

	-- Step 59: Buy 52 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 52 Crystal Vials"] = "",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil · Wizard Oils = {item:20750} Wizard Oil
	["For 26 Lesser Mana Oils and 26 Wizard Oils."] = "",

	-- Step 60: Get 34 Vision Dust · Disenchant: Professions tab (K by default)
	-- {item:11137} Vision Dust
	["Get 34 {item:11137} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:13815} Enchant Gloves - Agility
	["For 34 {spell:13815}."] = "",

	-- Step 61: Go to Uldaman
	-- {area:1517} Uldaman
	["Go to {area:1517}"] = "",
	-- {npc:11073} Annora
	["Needs level 35. {npc:11073}, the only Artisan trainer, is inside this dungeon."] = "",

	-- Step 62: Train Artisan Enchanting · Annora
	-- {skill:333} Enchanting · {npc:11073} Annora
	["Train Artisan {skill:333} · {npc:11073}"] = "",
	["She appears only once every creature in her room is dead: a group is advised."] = "",

	-- Step 63: Learn Enchant Gloves - Agility
	-- {spell:13815} Enchant Gloves - Agility
	["Learn {spell:13815}"] = "",

	-- Step 64: Craft 34 Enchant Gloves - Agility until 250
	-- {spell:13815} Enchant Gloves - Agility
	["Craft 34 {spell:13815} until 250"] = "",
	["About 34 crafts. Yellow from 230: short of 250? A few more do it."] = "",

	-- Step 65: Get 26 Purple Lotus
	-- {item:8831} Purple Lotus
	["Get 26 {item:8831}"] = "",
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["For 26 Lesser Mana Oils."] = "",

	-- Step 66: Get 26 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 26 {item:11176} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 67: Buy Formula: Lesser Mana Oil · Kania
	-- {item:20754} Formula: Lesser Mana Oil · {npc:15419} Kania
	["Buy {item:20754} · {npc:15419}"] = "",

	-- Step 68: Use Formula: Lesser Mana Oil
	-- {item:20754} Formula: Lesser Mana Oil
	["Use {item:20754}"] = "",
	-- {item:20747} Lesser Mana Oil
	["It teaches {item:20747}."] = "",

	-- Step 69: Craft 26 Lesser Mana Oils until 270
	-- plural, as words: Lesser Mana Oils = {item:20747} Lesser Mana Oil
	["Craft 26 Lesser Mana Oils until 270"] = "",
	["About 26 crafts."] = "",

	-- Step 70: Get 30 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 30 {item:11176} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 5 {spell:20017}."] = "",

	-- Step 71: Buy Formula: Enchant Shield - Greater Stamina · Mythrin'dir
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4229} Mythrin'dir
	["Buy {item:16217} · {npc:4229}"] = "",

	-- Step 72: Buy Formula: Enchant Shield - Greater Stamina · Daniel Bartlett
	-- {item:16217} Formula: Enchant Shield - Greater Stamina · {npc:4561} Daniel Bartlett
	["Buy {item:16217} · {npc:4561}"] = "",

	-- Step 73: Use Formula: Enchant Shield - Greater Stamina
	-- {item:16217} Formula: Enchant Shield - Greater Stamina
	["Use {item:16217}"] = "",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["It teaches {spell:20017}."] = "",

	-- Step 74: Craft 5 Enchant Shield - Greater Stamina until 275
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 5 {spell:20017} until 275"] = "",
	["About 5 crafts. Any shield you carry takes them all; they come back at 295."] = "",

	-- Step 75: Get 52 Firebloom
	-- {object:2866} Firebloom
	["Get 52 {object:2866}"] = "",
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["For 26 Wizard Oils."] = "",

	-- Step 76: Get 78 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 78 {item:16204} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 77: Buy Formula: Wizard Oil · Kania
	-- {item:20755} Formula: Wizard Oil · {npc:15419} Kania
	["Buy {item:20755} · {npc:15419}"] = "",

	-- Step 78: Use Formula: Wizard Oil
	-- {item:20755} Formula: Wizard Oil
	["Use {item:20755}"] = "",
	-- {item:20750} Wizard Oil
	["It teaches {item:20750}."] = "",

	-- Step 79: Craft 26 Wizard Oils until 295
	-- plural, as words: Wizard Oils = {item:20750} Wizard Oil
	["Craft 26 Wizard Oils until 295"] = "",

	-- Step 80: Get 48 Dream Dust · Disenchant: Professions tab (K by default)
	-- {item:11176} Dream Dust
	["Get 48 {item:11176} · Disenchant: Professions tab (K by default)"] = "",
	-- {spell:20017} Enchant Shield - Greater Stamina
	["For 8 {spell:20017}."] = "",

	-- Step 81: Use Formula: Enchant Shield - Greater Stamina
	["Taught at 270, before the part of the guide you started from."] = "",

	-- Step 82: Craft 8 Enchant Shield - Greater Stamina until 299
	-- {spell:20017} Enchant Shield - Greater Stamina
	["Craft 8 {spell:20017} until 299"] = "",
	["About 8 crafts. No use for the rod yet? One more shield gives the last point."] = "",

	-- Step 83: Get 1 Golden Pearl
	-- {item:13926} Golden Pearl
	["Get 1 {item:13926}"] = "",
	-- {item:16207} Runed Arcanite Rod
	["For 1 {item:16207}."] = "",

	-- Step 84: Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Small Brilliant Shards = {item:14343} Small Brilliant Shard
	["Get 4 Small Brilliant Shards · Disenchant: Professions tab (K by default)"] = "",

	-- Step 85: Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)
	-- plural, as words: Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Get 2 Large Brilliant Shards · Disenchant: Professions tab (K by default)"] = "",

	-- Step 86: Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)
	-- plural, as words: Greater Eternal Essences = {item:16203} Greater Eternal Essence
	["Get 4 Greater Eternal Essences · Disenchant: Professions tab (K by default)"] = "",

	-- Step 87: Get 10 Illusion Dust · Disenchant: Professions tab (K by default)
	-- {item:16204} Illusion Dust
	["Get 10 {item:16204} · Disenchant: Professions tab (K by default)"] = "",

	-- Step 88: Get 1 Arcanite Rod
	-- {item:16206} Arcanite Rod
	["Get 1 {item:16206}"] = "",

	-- Step 89: Buy Formula: Runed Arcanite Rod · Lorelae Wintersong
	-- {item:16243} Formula: Runed Arcanite Rod · {npc:12022} Lorelae Wintersong
	["Buy {item:16243} · {npc:12022}"] = "",

	-- Step 90: Use Formula: Runed Arcanite Rod
	-- {item:16243} Formula: Runed Arcanite Rod
	["Use {item:16243}"] = "",
	-- {item:16207} Runed Arcanite Rod
	["It teaches {item:16207}."] = "",

	-- Step 91: Craft 1 Runed Arcanite Rod until 300
	-- {item:16207} Runed Arcanite Rod
	["Craft 1 {item:16207} until 300"] = "",
	["A tool: many enchants at 300 need this rod."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["1 {item:11082} for {item:11130}: {skill:333}: disenchant green items of item level 16-25."] = "为{item:11130}准备1个{item:11082}：{skill:333}：分解物品等级16-25的绿色物品。",
	-- ["1 {item:11128} for {item:11130}: {skill:164}: {item:11128}."] = "为{item:11130}准备1个{item:11128}：{skill:164}：制作{item:11128}。",
	-- ["1 {item:11135} for {item:11145}: {skill:333}: disenchant green items of item level 26-35."] = "为{item:11145}准备1个{item:11135}：{skill:333}：分解物品等级26-35的绿色物品。",
	-- ["1 {item:11144} for {item:11145}: {skill:164}: {item:11144}."] = "为{item:11145}准备1个{item:11144}：{skill:164}：制作{item:11144}。",
	-- ["1 {item:1210} for {item:6339}: {item:1210} turns up in about one {object:1731}, {object:1732} or {object:1733} in 100: keep the ones you find while mining."] = "为{item:6339}准备1个{item:1210}：约每100个{object:1731}、{object:1732}或{object:1733}出一个{item:1210}：留着采矿时找到的。",
	-- ["1 {item:5500} for {item:11130}: open the Giant Clams at the marked spot."] = "为 {item:11130} 准备 1 个 {item:5500}：打开标记位置的巨型蚌壳获取。",
	-- ["1 {item:6338} for {item:6339}: {skill:164}: {item:6338}."] = "为{item:6339}准备1个{item:6338}：{skill:164}：制作{item:6338}。",
	-- ["121 {item:10940} for {spell:7420}, {spell:7771} and {item:6339}: {skill:333}: disenchant green items of item level 5-20."] = "为{spell:7420}、{spell:7771}和{item:6339}准备121个{item:10940}：{skill:333}：分解物品等级5-20的绿色物品。",
	-- ["20 {item:11083} for {spell:13501}: {skill:333}: disenchant green items of item level 21-30."] = "为{spell:13501}准备20个{item:11083}：{skill:333}：分解物品等级21-30的绿色物品。",
	-- ["208 {item:11176} for {item:20747} and {spell:20017}: {skill:333}: disenchant green items of item level 41-50."] = "为{item:20747}和{spell:20017}准备208个{item:11176}：{skill:333}：分解物品等级41-50的绿色物品。",
	-- ["21 {item:11137} for {item:11145} and {spell:13746}: {skill:333}: disenchant green items of item level 31-40."] = "为{item:11145}和{spell:13746}准备21个{item:11137}：{skill:333}：分解物品等级31-40的绿色物品。",
	-- ["34 {item:8831} for {item:20747}: {skill:182}: {item:8831} (skill 210) in {zone:1425} (40-50), {zone:1444} (40-50) and {zone:1447} (45-55). The densest patch of {item:8831} in {zone:1425} is marked."] = "为{item:20747}准备34个{item:8831}：通过{skill:182}在{zone:1425}（40-50级）、{zone:1444}（40-50级）和{zone:1447}（45-55级）采集{item:8831}（需要技能210）。已标记{zone:1425}中{item:8831}最密集的区域。",
	-- ["34 {item:8831} for {item:20747}: {skill:182}: {item:8831} (skill 210) in {zone:1425} (40-50), {zone:1444} (40-50) and {zone:1447} (45-55). The densest patch of {item:8831} in {zone:1444} is marked."] = "准备34个{item:8831}制作{item:20747}：{skill:182}：在{zone:1425}（40-50级）、{zone:1444}（40-50级）和{zone:1447}（45-55级）采集{item:8831}（技能210）。已标记{zone:1444}中{item:8831}最密集的位置。",
	-- ["39 {item:11137} for {spell:13815}: {skill:333}: disenchant green items of item level 31-40."] = "为{spell:13815}准备39个{item:11137}：{skill:333}：分解物品等级31-40的绿色物品。",
	-- ["51 {item:10940} for {spell:7420}: {skill:333}: disenchant green items of item level 5-20."] = "为{spell:7420}准备51个{item:10940}：{skill:333}：分解物品等级5-20的绿色物品。",
	-- ["71 {item:11083} for {item:11130}, {spell:13501} and {spell:13637}: {skill:333}: disenchant green items of item level 21-30."] = "为{item:11130}、{spell:13501}和{spell:13637}准备71个{item:11083}：{skill:333}：分解物品等级21-30的绿色物品。",
	-- ["Apprentice {skill:333}"] = "初级{skill:333}",
	-- ["Apprentice {skill:333} lets you craft up to 75 for 10c, at any character level. Not every {skill:333} trainer teaches it: Alliance {npc:3606} ({zone:1438}), {npc:11068} ({zone:1453}), {npc:257004} (Zephras Isle), {npc:11070} ({zone:1457}), {npc:257020} (Zephras Isle) and {npc:11065} ({zone:1455}); Horde {npc:257004} (Zephras Isle), {npc:11066} ({zone:1454}), {npc:11067} ({zone:1458}), {npc:11071} ({zone:1456}), {npc:257020} (Zephras Isle), {npc:266881} ({zone:1411}) and {npc:5695} ({zone:1420}). The arrow picks the nearest of your faction. Buy a {item:6217} and {item:247786} from an enchanting supplies vendor (in the capitals and on Zephras Isle; the starting-area trainers have none beside them, and the next step's arrow picks the nearest). From now on, disenchant every green you do not wear: that is where the dust and essences come from. Two starter quests teach Disenchant on a quest item: An Enchanting Lesson from {npc:11072} ({area:91}, {zone:1429}) and A Pain in the Neck from {npc:266881} ({area:367}, {zone:1411}). 1-75 takes about 50c of recipes and 4s 44c of vendor goods, plus 51 {item:10940} to gather or buy."] = "初级{skill:333}允许你将技能练至75，学习费用10铜，没有角色等级要求。并非所有{skill:333}训练师都会教：联盟有{npc:3606}（{zone:1438}）、{npc:11068}（{zone:1453}）、{npc:257004}（泽风岛）、{npc:11070}（{zone:1457}）、{npc:257020}（泽风岛）和{npc:11065}（{zone:1455}）；部落有{npc:257004}（泽风岛）、{npc:11066}（{zone:1454}）、{npc:11067}（{zone:1458}）、{npc:11071}（{zone:1456}）、{npc:257020}（泽风岛）、{npc:266881}（{zone:1411}）和{npc:5695}（{zone:1420}）。箭头会选择本阵营最近的训练师。向附魔供应商购买一个{item:6217}和一个{item:247786}（各大主城和泽风岛都有；初始地区训练师旁没有供应商，下一步箭头会选择最近的一位）。从现在起，分解所有不穿的绿色装备：粉尘和精华都由此而来。两个入门任务会教你对任务物品使用分解：{npc:11072}（{zone:1429}的{area:91}）的附魔入门任务，以及{npc:266881}（{zone:1411}的{area:367}）的“脖子上的麻烦”。1-75约需50铜学习配方、4银44铜购买商人物品，另需收集或购买51个{item:10940}。",
	-- ["Apprentice {skill:333} lets you craft up to 75 for 10c, at any character level. Not every {skill:333} trainer teaches it: Alliance {npc:3606} ({zone:1438}), {npc:11068} ({zone:1453}), {npc:257004} (Zephras Isle), {npc:5157} ({zone:1455}), {npc:11072} ({zone:1429}), {npc:11070} ({zone:1457}), {npc:1317} ({zone:1453}), {npc:257020} (Zephras Isle), {npc:4213} ({zone:1457}), {npc:11065} ({zone:1455}), {npc:5158} ({zone:1455}) and {npc:7949} ({zone:1444}); Horde {npc:257004} (Zephras Isle), {npc:3345} ({zone:1454}), {npc:11074} ({zone:1442}), Jhag ({zone:1454}), {npc:4616} ({zone:1458}), {npc:11067} ({zone:1458}), {npc:11071} ({zone:1456}), {npc:257020} (Zephras Isle), {npc:3011} ({zone:1456}) and {npc:5695} ({zone:1420}). The arrow picks the nearest of your faction. Buy a {item:6217} and {item:247786} from an enchanting supplies vendor (in the capitals and on Zephras Isle; the starting-area trainers have none beside them, and the next step's arrow picks the nearest). From now on, disenchant every green you do not wear: that is where the dust and essences come from. Two starter quests teach Disenchant on a quest item: An Enchanting Lesson from {npc:11072} ({area:91}, {zone:1429}) and A Pain in the Neck from {npc:266881} ({area:367}, {zone:1411}). 1-75 takes about 50c of recipes and 4s 44c of vendor goods, plus 51 {item:10940} to gather or buy."] = "初级{skill:333}允许你将技能练至75，学习费用10铜，没有角色等级要求。并非所有{skill:333}训练师都会教：联盟有{npc:3606}（{zone:1438}）、{npc:11068}（{zone:1453}）、{npc:257004}（泽风岛）、{npc:5157}（{zone:1455}）、{npc:11072}（{zone:1429}）、{npc:11070}（{zone:1457}）、{npc:1317}（{zone:1453}）、{npc:257020}（泽风岛）、{npc:4213}（{zone:1457}）、{npc:11065}（{zone:1455}）、{npc:5158}（{zone:1455}）和{npc:7949}（{zone:1444}）；部落有{npc:257004}（泽风岛）、{npc:3345}（{zone:1454}）、{npc:11074}（{zone:1442}）、夏格（{zone:1454}）、{npc:4616}（{zone:1458}）、{npc:11067}（{zone:1458}）、{npc:11071}（{zone:1456}）、{npc:257020}（泽风岛）、{npc:3011}（{zone:1456}）和{npc:5695}（{zone:1420}）。箭头会选择本阵营最近的训练师。向附魔供应商购买一个{item:6217}和一个{item:247786}（各大主城和泽风岛都有；初始地区训练师旁没有供应商，下一步箭头会选择最近的一位）。从现在起，分解所有不穿的绿色装备：粉尘和精华都由此而来。两个入门任务会教你对任务物品使用分解：{npc:11072}（{zone:1429}的{area:91}）的附魔一课，以及{npc:266881}（{zone:1411}的{area:367}）的“脖子上的麻烦”。1-75约需50铜学习配方、4银44铜购买商人物品，另需收集或购买51个{item:10940}。",
	-- ["Artisan needs character level 35 and {skill:333} 200; it raises the cap to 300. Materials for 225-300 are worth about 30s in all."] = "专家级需要角色等级35和{skill:333} 200，可将上限提高到300。225-300的材料总价约30银。",
	-- ["Artisan raises the cap from 225 to 300 for 5g (Classic's price; Forever's is not in the data); it needs {skill:333} 200 and character level 35, so you can take it on any visit from 200. {npc:11073} teaches Artisan {skill:333} inside the {area:1517} dungeon ({zone:1418}); bring a group. Learn now: {spell:13815} (from 210). 225-300 takes about 2g 20s of recipes and 1g 70s of vendor goods, plus 34 {item:8831}, 39 {item:11137} and 208 {item:11176} to gather or buy."] = "大师级将上限从225提高到300，费用5金币（这是经典版价格；无限服价格未收录）；需要{skill:333}200、角色35级，因此达到200后每次路过都可学习。{npc:11073}在{area:1517}地下城（{zone:1418}）内教授大师级{skill:333}；请组队前往。现在学习：{spell:13815}（210起）。225-300约需2金20银学习配方、1金70银购买商人物品，另需收集或购买34个{item:8831}、39个{item:11137}和208个{item:11176}。",
	-- ["Artisan {skill:333}"] = "专家级{skill:333}",
	-- ["Back to an {skill:333} trainer: {spell:13501} is taught from {skill:333} 155."] = "回到{skill:333}训练师处：{spell:13501}在{skill:333}达到155时可学。",
	-- ["Back to an {skill:333} trainer: {spell:13628}, {spell:13637} are taught from {skill:333} 180."] = "回到{skill:333}训练师处：{spell:13628}、{spell:13637}在{skill:333}达到180时可学。",
	-- ["Back to an {skill:333} trainer: {spell:13661} is taught from {skill:333} 200."] = "回到{skill:333}训练师处：{spell:13661}在{skill:333}达到200时可学。",
	-- ["Back to an {skill:333} trainer: {spell:13935} is taught from {skill:333} 255."] = "回到{skill:333}训练师处：{spell:13935}在{skill:333}达到255时可学。",
	-- ["Back to an {skill:333} trainer: {spell:13948} is taught from {skill:333} 270."] = "回到{skill:333}训练师处：{spell:13948}在{skill:333}达到270时可学。",
	-- ["Back to an {skill:333} trainer: {spell:7420} (from 15, 50c). Also learn {spell:1230643} (1s): Forever's {skill:333} camp item, 1 {item:4470} and 1 {item:10940}, placed at a campsite beside a campfire for its buff. The Camping 101: {skill:333} quest from your starting area's camping guide (after The Great Outdoors) sends you to an enchanting trainer who teaches it free."] = "回去找 {skill:333} 训练师：学习 {spell:7420}（15点起可学，50铜币）。同时学习 {spell:1230643}（1银币）：这是无限服的 {skill:333} 露营物品，需要1根 {item:4470} 和1份 {item:10940}，放在营地的营火旁可获得增益效果。起始地区的露营向导在“广阔天地”之后提供的“露营基础：{skill:333}”任务，会指引你找附魔训练师免费学习它。",
	-- ["Back to an {skill:333} trainer: {spell:7426} is taught from {skill:333} 90."] = "回到{skill:333}训练师处：{spell:7426}在{skill:333}达到90时可学。",
	-- ["Back to an {skill:333} trainer: {spell:7788} is taught from {skill:333} 120."] = "回到{skill:333}训练师处：{spell:7788}在{skill:333}达到120时可学。",
	-- ["Back to an {skill:333} trainer: {spell:7795} (from 100) and {spell:13501} (from 130)."] = "返回 {skill:333} 训练师处：学习 {spell:7795}（技能 100 起）和 {spell:13501}（技能 130 起）。",
	-- ["Back to an {skill:333} trainer: {spell:7795} is taught from {skill:333} 130."] = "回到{skill:333}训练师处：{spell:7795}在{skill:333}达到130时可学。",
	-- ["Buy the whole bracket's share in one go: 1 {item:6217} (1s 24c) and 32 {item:247786} (3s 20c); about 4s 44c in all. The arrow picks the nearest seller of your faction ({zone:1453}: {npc:1286} and {npc:1318}; {zone:1454}: {npc:3367}, {npc:3346} and {npc:5817})."] = "一次买齐本阶段所需：1个{item:6217}（1银24铜）和32个{item:247786}（3银20铜）；总计约4银44铜。箭头指向本阵营最近的出售者（{zone:1453}：{npc:1286}和{npc:1318}；{zone:1454}：{npc:3367}、{npc:3346}和{npc:5817}）。",
	-- ["Buy the whole bracket's share in one go: 34 {item:8925} (1g 70s); about 1g 70s in all. The arrow picks the nearest seller of your faction ({zone:1453}: {npc:1286}, Eldraeith and {npc:1325}; {zone:1454}: {npc:3367}, {npc:3348} and {npc:3334})."] = "一次买齐本阶段所需：34个{item:8925}（1金70银）；总计约1金70银。箭头指向本阵营最近的出售者（{zone:1453}：{npc:1286}、艾达伊斯和{npc:1325}；{zone:1454}：{npc:3367}、{npc:3348}和{npc:3334}）。",
	-- ["Buy the whole bracket's share in one go: 4 {item:10938} (32s). The arrow picks the nearest seller of your faction. {item:10938}: no vendor of the other faction sells it; that side gathers or buys it at the Auction House (next steps)."] = "一次买齐本阶段的用量：4个{item:10938}（32银币）。箭头会指向本阵营最近的商人。{item:10938}：另一阵营没有商人出售；该阵营需要自己获取或在拍卖行购买（见后续步骤）。",
	-- ["Expert needs character level 20 and {skill:333} 125; it raises the cap to 225. Materials for 150-225 are worth about 13s in all."] = "高级需要角色等级20和{skill:333} 125，可将上限提高到225。150-225的材料总价约13银。",
	-- ["Expert raises the cap from 150 to 225 for 50s (Classic's price; Forever's is not in the data); it needs {skill:333} 125 and character level 20, so you can take it on any visit from 125. Only a few trainers teach it: Alliance {npc:11072} ({zone:1429}); Horde {npc:11074} ({zone:1442}). The arrow picks the nearest of your faction. Learn now: {spell:13628} (from 150). 150-225 takes 1 {item:5500}, 1 {item:7971}, 1 {item:11082}, 71 {item:11083}, 1 {item:11128}, 1 {item:11135}, 21 {item:11137} and 1 {item:11144} to gather or buy. Come with all of it in your bags (the steps above, the rest from the Auction House): these trainers also teach {spell:13637} (from 160), {item:11145} (from 200) and {spell:13746} (from 205), and the crafts need no station, so craft right here and learn each recipe as you reach its skill. One trip instead of 3."] = "高级可将技能上限从150提高到225，费用50银币（经典旧世价格；数据中没有无限价格）；需要{skill:333}125和角色20级，因此技能125后任何一次经过时都可学习。只有少数训练师能教：联盟{npc:11072}（{zone:1429}）；部落{npc:11074}（{zone:1442}）。箭头指向本阵营最近的一位。现在学习：{spell:13628}（需要技能150）。150-225需收集或购买1个{item:5500}、1个{item:7971}、1个{item:11082}、71个{item:11083}、1个{item:11128}、1个{item:11135}、21个{item:11137}和1个{item:11144}。带齐材料再来（按上方步骤准备，其余从拍卖行购买）：这些训练师还教授{spell:13637}（需要160）、{item:11145}（需要200）及{spell:13746}（需要205），而制作无需工作台，所以可就在这里制作，技能达标就学习对应配方。这样只需跑1趟，不用3趟。",
	-- ["Expert {skill:333}"] = "高级{skill:333}",
	-- ["Journeyman needs character level 10 and {skill:333} 50; it raises the cap to 150. Materials for 75-150 are worth about 7g 51s in all."] = "中级需要角色等级10和{skill:333} 50，可将上限提高到150。75-150的材料总价约7金51银。",
	-- ["Journeyman raises the cap from 75 to 150 for 5s (Classic's price; Forever's is not in the data); it needs {skill:333} 50 and character level 10, so you can take it on any visit from 50. Not every {skill:333} trainer teaches it: Alliance {npc:5157} ({zone:1455}), {npc:11072} ({zone:1429}), {npc:1317} ({zone:1453}), {npc:4213} ({zone:1457}) and {npc:7949} ({zone:1444}); Horde {npc:3345} ({zone:1454}), {npc:11074} ({zone:1442}), {npc:4616} ({zone:1458}) and {npc:3011} ({zone:1456}). The arrow picks the nearest of your faction. Learn now: {spell:7771} (from 70, 2s). 75-150 takes about 2s of recipes, plus 1 {item:1210}, 1 {item:6338}, 4 {item:10938}, 121 {item:10940} and 20 {item:11083} to gather or buy."] = "中级训练可将上限从75提高到150，费用5银币（这是经典版价格；数据中没有无限服的价格）；需要 {skill:333} 50及角色10级，因此从50点起，任何一次拜访都可以学习。并非所有 {skill:333} 训练师都会教：联盟有 {npc:5157}（{zone:1455}）、{npc:11072}（{zone:1429}）、{npc:1317}（{zone:1453}）、{npc:4213}（{zone:1457}）和 {npc:7949}（{zone:1444}）；部落有 {npc:3345}（{zone:1454}）、{npc:11074}（{zone:1442}）、{npc:4616}（{zone:1458}）和 {npc:3011}（{zone:1456}）。箭头会选择最近的本阵营训练师。现在学习：{spell:7771}（70点起可学，2银币）。75—150阶段的配方费用约2银币，另需收集或购买1颗 {item:1210}、1根 {item:6338}、4份 {item:10938}、121份 {item:10940} 和20份 {item:11083}。",
	-- ["Journeyman raises the cap from 75 to 150 for 5s (Classic's price; Forever's is not in the data); it needs {skill:333} 50 and character level 10, so you can take it on any visit from 50. Not every {skill:333} trainer teaches it: Alliance {npc:5157} ({zone:1455}), {npc:1317} ({zone:1453}), {npc:4213} ({zone:1457}) and {npc:7949} ({zone:1444}); Horde {npc:3345} ({zone:1454}), {npc:4616} ({zone:1458}) and {npc:3011} ({zone:1456}). The arrow picks the nearest of your faction. Learn now: {spell:7771} (from 70, 2s). 75-150 takes about 2s of recipes, plus 1 {item:1210}, 1 {item:6338}, 4 {item:10938}, 121 {item:10940} and 20 {item:11083} to gather or buy."] = "中级训练可将上限从75提高到150，费用5银币（这是经典版价格；数据中没有无限服的价格）；需要 {skill:333} 50及角色10级，因此从50点起，任何一次拜访都可以学习。并非所有 {skill:333} 训练师都会教：联盟有 {npc:5157}（{zone:1455}）、{npc:1317}（{zone:1453}）、{npc:4213}（{zone:1457}）和 {npc:7949}（{zone:1444}）；部落有 {npc:3345}（{zone:1454}）、{npc:4616}（{zone:1458}）和 {npc:3011}（{zone:1456}）。箭头会选择最近的本阵营训练师。现在学习：{spell:7771}（70点起可学，2银币）。75—150阶段的配方费用约2银币，另需收集或购买1颗 {item:1210}、1根 {item:6338}、4份 {item:10938}、121份 {item:10940} 和20份 {item:11083}。",
	-- ["Journeyman {skill:333}"] = "中级{skill:333}",
	-- ["Open Giant Clams here. The Auction House works too."] = "在这里打开巨型蚌壳。拍卖行也能买到。",
	-- ["Orange (a point every craft) until 135, yellow until 155, green until 175. Enchant your own gear: any item for that slot will do. {skill:333} 150 is a Legacy System milestone."] = "橙色（每次制作必得一点）到135，黄色到155，绿色到175。附魔自己的装备即可：该部位的任何物品都行。{skill:333} 150是传承系统的里程碑。",
	-- ["Orange (a point every craft) until 20, yellow until 22, green until 25. Enchant your own gear: any item for that slot will do."] = "橙色（每次制作必得一点）到20，黄色到22，绿色到25。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Orange (a point every craft) until 80, yellow until 100, green until 120. Enchant your own gear: any item for that slot will do."] = "橙色（每次制作必得一点）到80，黄色到100，绿色到120。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Orange (a point every craft) until 80, yellow until 100, green until 120. Enchant your own gear: any item for that slot will do. 75 is the Apprentice cap."] = "橙色（每次制作必得一点）到80，黄色到100，绿色到120。附魔自己的装备即可：该部位的任何物品都行。75是初级上限。",
	-- ["Skinned, disenchanted or crafted by another profession: gather them yourself or buy them on the Auction House."] = "剥皮、分解或由其他专业制作：自己收集，或在拍卖行购买。",
	-- ["Still at the Expert trainer: {spell:13637} (from 160)."] = "继续在高级训练师处学习{spell:13637}（技能 160 起可学）。",
	-- ["Still at the Expert trainer: {spell:13702} (from 200) and {spell:13746} (from 205)."] = "继续留在高级训练师处：学习 {spell:13702}（200起）和 {spell:13746}（205起）。",
	-- ["Teaches {spell:13419} (needs {skill:333} 110). Vendors sell it in limited stock that restocks."] = "教授{spell:13419}（需要{skill:333} 110）。商人限量出售并会补货。",
	-- ["What 1-75 takes that the Auction House sells: 51 {item:10940}. The counts drop by what your bags, bank and mail hold."] = "1-75阶段所需材料中拍卖行有售的：51个{item:10940}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What 150-225 takes that the Auction House sells: 1 {item:5500}, 1 {item:7971}, 1 {item:11082}, 71 {item:11083}, 1 {item:11128}, 1 {item:11135}, 21 {item:11137} and 1 {item:11144}. The counts drop by what your bags, bank and mail hold."] = "150-225阶段所需材料中拍卖行有售的：1个{item:5500}、1个{item:7971}、1个{item:11082}、71个{item:11083}、1个{item:11128}、1个{item:11135}、21个{item:11137}和1个{item:11144}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What 225-300 takes that the Auction House sells: 34 {item:8831}, 39 {item:11137} and 208 {item:11176}. The counts drop by what your bags, bank and mail hold."] = "225-300阶段所需材料中拍卖行有售的：34个{item:8831}、39个{item:11137}和208个{item:11176}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What 75-150 takes that the Auction House sells: 1 {item:1210}, 1 {item:6338}, 4 {item:10938}, 121 {item:10940} and 20 {item:11083}. The counts drop by what your bags, bank and mail hold."] = "75-150阶段所需材料中拍卖行有售的：1个{item:1210}、1个{item:6338}、4个{item:10938}、121个{item:10940}和20个{item:11083}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["Yellow until 110, green until 130: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到110，绿色到130：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 140, green until 160: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到140，绿色到160：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 170, green until 190: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到170，绿色到190：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 175, green until 195: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到175，绿色到195：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 200, green until 220: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到200，绿色到220：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 220, green until 240: not every craft gives a point. Enchant your own gear: any item for that slot will do. {skill:333} 225 is a Legacy System milestone."] = "黄色到220，绿色到240：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。{skill:333} 225是传承系统的里程碑。",
	-- ["Yellow until 245, green until 265: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到245，绿色到265：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 275, green until 295: not every craft gives a point. Enchant your own gear: any item for that slot will do."] = "黄色到275，绿色到295：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。",
	-- ["Yellow until 290, green until 310: not every craft gives a point. Enchant your own gear: any item for that slot will do. {skill:333} 300 is a Legacy System milestone."] = "黄色到290，绿色到310：并非每次制作都会加点。附魔自己的装备即可：该部位的任何物品都行。{skill:333} 300是传承系统的里程碑。",
	-- ["a tool: keep it in your bags"] = "工具：放在背包里",
	-- ["from the recipe in your bags"] = "使用背包里的配方",
	-- ["{item:1210} (Alliance)"] = "{item:1210}（联盟）",
	-- ["{item:1210} (Horde)"] = "{item:1210}（部落）",
	-- ["{item:1210} comes from {object:1731} nodes ({skill:186}); this is the densest cluster in the data. The Auction House works too."] = "{item:1210}来自{object:1731}（{skill:186}）；这里是数据中最密集的矿点。拍卖行也能买到。",
	-- ["{item:16217} teaches {spell:20017} ({skill:333} 265) for 1g 20s. Sold by Alliance: {npc:4229} ({zone:1457}), limited stock; Horde: {npc:4561} ({zone:1458}), limited stock. Its sellers keep one or two in stock that come back some time after a sale; it binds when picked up, so the Auction House never has it."] = "{item:16217} 可教你 {spell:20017}（{skill:333} 265），售价1金币20银币。联盟商人：{npc:4229}（{zone:1457}），限量供应；部落商人：{npc:4561}（{zone:1458}），限量供应。商人通常只有一两份库存，售出一段时间后才会补货；该物品拾取绑定，所以拍卖行不会有售。",
	-- ["{item:20747} is orange at 253 (yellow 260, green 270, grey 280): about 34 crafts to 275. Each takes 1 {item:11176}, 1 {item:8831} and 1 {item:8925}. One {item:11176} (level 41-50 greens) and one {item:8831} (herbalists) a craft; the oil sells well. {npc:15419} sells the formula at the inn of {area:3425} ({zone:1451}): fly there, the mobs around it are level 55 and up."] = "{item:20747}在技能253时为橙色（260变黄，270变绿，280变灰）：约制作34次可到275。每次需要1个{item:11176}、1个{item:8831}和1个{item:8925}。也就是每次1个{item:11176}（来自41-50级绿色物品）及1个{item:8831}（草药师采集）；这种油很好卖。{npc:15419}在{area:3425}（{zone:1451}）的旅店出售公式：飞过去，周围怪物为55级及以上。",
	-- ["{item:20747} to 275"] = "制作{item:20747}，提升至 275",
	-- ["{item:20754} teaches {item:20747} ({skill:333} 250) for 1g. Sold by {npc:15419} ({zone:1451})."] = "{item:20754} 可教你制作 {item:20747}（{skill:333} 250），售价1金币。由 {npc:15419}（{zone:1451}）出售。",
	-- ["{item:5500} (Alliance)"] = "{item:5500}（联盟）",
	-- ["{item:5500} (Horde)"] = "{item:5500}（部落）",
	-- ["{item:7971} (Alliance)"] = "{item:7971}（联盟）",
	-- ["{item:7971} (Horde)"] = "{item:7971}（部落）",
	-- ["{item:8153} (Alliance)"] = "{item:8153}（联盟）",
	-- ["{item:8153} (Horde)"] = "{item:8153}（部落）",
	-- ["{item:8153} comes from {item:8831} nodes ({skill:182}); this is the densest patch in the data. The Auction House works too."] = "{item:8153}来自{item:8831}（{skill:182}）；这里是数据中最密集的草点。拍卖行也能买到。",
	-- ["{item:8831} (Alliance)"] = "{item:8831}（联盟）",
	-- ["{item:8831} (Horde)"] = "{item:8831}（部落）",
	-- ["{npc:11073} teaches Artisan {skill:333} inside the {area:1517} dungeon ({zone:1418}); bring a group"] = "{npc:11073}在{area:1517}地下城（{zone:1418}）内教授专家级{skill:333}；需要组队",
	-- ["{npc:5431} (level 48-50) drop it here. The Auction House works too."] = "这里的{npc:5431}（48-50级）会掉落。拍卖行也能买到。",
	-- ["{npc:922} (level 40-41) drop it here. The Auction House works too."] = "这里的{npc:922}（40-41级）会掉落。拍卖行也能买到。",
	-- ["{skill:164}: {item:11128} (or the Auction House)"] = "{skill:164}：{item:11128}（或去拍卖行）",
	-- ["{skill:164}: {item:11144} (or the Auction House)"] = "{skill:164}：{item:11144}（或去拍卖行）",
	-- ["{skill:164}: {item:6338} (or the Auction House)"] = "{skill:164}：{item:6338}（或去拍卖行）",
	-- ["{skill:171}: {item:6371} (or the Auction House)"] = "{skill:171}：{item:6371}（或去拍卖行）",
	-- ["{skill:333} 1-75: Auction House"] = "{skill:333} 1-75：拍卖行",
	-- ["{skill:333} 1-75: vendor goods"] = "{skill:333} 1–75：商人材料",
	-- ["{skill:333} 150-225: Auction House"] = "{skill:333} 150-225：拍卖行",
	-- ["{skill:333} 225-300: Auction House"] = "{skill:333} 225-300：拍卖行",
	-- ["{skill:333} 225-300: vendor goods"] = "{skill:333} 225–300：商人材料",
	-- ["{skill:333} 75-150: Auction House"] = "{skill:333} 75-150：拍卖行",
	-- ["{skill:333} 75-150: vendor goods"] = "{skill:333} 75-150：商人材料",
	-- ["{skill:333} materials for 150-225"] = "{skill:333} 150-225所需材料",
	-- ["{skill:333} materials for 225-300"] = "{skill:333} 225-300所需材料",
	-- ["{skill:333} materials for 75-150"] = "{skill:333} 75-150所需材料",
	-- ["{skill:333} recipes at 120"] = "120点的{skill:333}配方",
	-- ["{skill:333} recipes at 130"] = "130点的{skill:333}配方",
	-- ["{skill:333} recipes at 155"] = "155点的{skill:333}配方",
	-- ["{skill:333} recipes at 160"] = "{skill:333}：技能 160 时学习的配方",
	-- ["{skill:333} recipes at 180"] = "180点的{skill:333}配方",
	-- ["{skill:333} recipes at 200"] = "200点的{skill:333}配方",
	-- ["{skill:333} recipes at 205"] = "{skill:333}：技能 205 时学习的配方",
	-- ["{skill:333} recipes at 25"] = "{skill:333}：技能 25 时学习的配方",
	-- ["{skill:333} recipes at 255"] = "255点的{skill:333}配方",
	-- ["{skill:333} recipes at 292"] = "292点的{skill:333}配方",
	-- ["{skill:333} recipes at 90"] = "90点的{skill:333}配方",
	-- ["{skill:333} runs alongside leveling. Forever's Legacy System rewards crafting professions at skill 150, 225 and 300 (the Journeyman, Expert and Artisan caps), so each of those checkpoints counts. Materials for 1-75 are worth about 4g 3s in all."] = "{skill:333}与升级同步进行。Forever的传承系统会在专业技能达到150、225和300（中级、高级和专家级上限）时奖励制造专业，所以每个节点都很重要。1-75的材料总价约4金3银。",
	-- ["{skill:333}: disenchant uncommon (green) gear (or the Auction House)"] = "{skill:333}：分解优秀（绿色）装备（或去拍卖行）",
	-- ["{spell:13419} to 150"] = "{spell:13419}练到150",
	-- ["{spell:13501} is orange at 130 (yellow 155, green 175, grey 195): about 20 crafts to 150, a point every craft. Each takes 1 {item:11083}. One {item:11083} a craft (level 21-30 greens). Make the {item:6339} first: the recipe needs it in your bags, so keep it there. {item:10938} (4 for 75-150): Alliance: {skill:333}: disenchant green items of item level 5-15; or the Auction House. Enchant any item for that slot in your bags, even a grey one. {skill:333} 150 is a Legacy System milestone."] = "{spell:13501}在技能130时为橙色（155变黄，175变绿，195变灰）：约制作20次可到150，每次涨一点。每次需要1个{item:11083}。也就是每次1个{item:11083}（来自21-30级绿色物品）。先制作{item:6339}：使用此配方时需将它保留在背包中。{item:10938}（75-150需4个）：联盟：用{skill:333}分解物品等级5-15的绿色物品，或从拍卖行购买。背包中对应装备栏位的任意物品均可用于附魔，灰色物品也行。{skill:333}150是传承系统的一个里程碑。",
	-- ["{spell:13501} is orange at 130 (yellow 155, green 175, grey 195): about 20 crafts to 150, a point every craft. Each takes 1 {item:11083}. One {item:11083} a craft (level 21-30 greens). Make the {item:6339} first: the recipe needs it in your bags, so keep it there. {item:1210} (1 for 75-150): {item:1210} turns up in about one {object:1731}, {object:1732} or {object:1733} in 100: buy it at the Auction House, or keep the ones you find while mining. {item:6338} (1 for 75-150): {skill:164}: {item:6338}; or the Auction House. {item:10938} (4 for 75-150): {skill:333}: disenchant green items of item level 5-15; or the Auction House. {item:11083} (20 for 75-150): {skill:333}: disenchant green items of item level 21-30; or the Auction House. Enchant any item for that slot in your bags, even a grey one. {skill:333} 150 is a Legacy System milestone."] = "{spell:13501}在130时为橙色（155变黄，175变绿，195变灰）：制作约20次可升至150，每次都升一点。每次需要1个{item:11083}。每次一个{item:11083}（来自21-30级绿色装备）。先制作{item:6339}：配方要求它在背包里，因此一直留着。{item:1210}（75-150阶段需要1个）：约一百个{object:1731}、{object:1732}或{object:1733}出一个{item:1210}：去拍卖行买，或留着采矿时找到的。{item:6338}（75-150阶段需要1个）：{skill:164}：制作{item:6338}；或从拍卖行购买。{item:10938}（75-150阶段需要4个）：{skill:333}：分解物品等级5-15的绿色装备；或从拍卖行购买。{item:11083}（75-150阶段需要20个）：{skill:333}：分解物品等级21-30的绿色装备；或从拍卖行购买。背包里对应部位的任意物品都能附魔，即使是灰色物品。{skill:333}150是传承系统的里程碑。",
	-- ["{spell:13501} is orange at 150 (yellow 155, green 175, grey 195): about 11 crafts to 160. Each takes 1 {item:11083}. One {item:11083} a craft (level 21-30 greens). Make the {item:11130} now, while it still gives a point: a later recipe needs it in your bags, so keep it there. Enchant any item for that slot in your bags, even a grey one."] = "{spell:13501}在技能150时为橙色（155变黄，175变绿，195变灰）：约制作11次可到160。每次需要1个{item:11083}。也就是每次1个{item:11083}（来自21-30级绿色物品）。趁现在还能涨点，制作{item:11130}：之后的配方要求背包里有它，请保留在背包中。背包中对应装备栏位的任意物品均可用于附魔，灰色物品也行。",
	-- ["{spell:13501} is orange at 150 (yellow 155, green 175, grey 195): about 11 crafts to 160. Each takes 1 {item:11083}. One {item:11083} a craft (level 21-30 greens). Make the {item:11130} now, while it still gives a point: a later recipe needs it in your bags, so keep it there. Enchant any item for that slot in your bags, even a grey one. If you got here without learning {spell:13501}, learn it now: an earlier step teaches it."] = "{spell:13501}在150时为橙色（黄色155，绿色175，灰色195）：大约制作11次到160。每次需要1个{item:11083}。每次一个{item:11083}（21-30级绿色物品）。现在就做{item:11130}，趁它还能加点：后面的配方需要它在你的背包里，所以留着。给背包里该部位的任何物品附魔，灰色的也行。如果你到这里还没学会{spell:13501}，现在就学：之前的步骤会教。",
	-- ["{spell:13501} is orange at 150 (yellow 155, green 175, grey 195): about 11 crafts to 160. Each takes 1 {item:11083}. One {item:11083} a craft (level 21-30 greens). Make the {item:11130} now, while it still gives a point: a later recipe needs it in your bags, so keep it there. {item:11082} (1 for 150-225): {skill:333}: disenchant green items of item level 16-25; or the Auction House. {item:11083} (71 for 150-225): {skill:333}: disenchant green items of item level 21-30; or the Auction House. {item:11128} (1 for 150-225): {skill:164}: {item:11128}; or the Auction House. Enchant any item for that slot in your bags, even a grey one."] = "{spell:13501} 在150点时为橙色（155变黄，175变绿，195变灰）：制作约11次可到160。每次需要1份 {item:11083}。每次制作消耗一份 {item:11083}（来自21—30级绿色物品）。现在就制作 {item:11130}，趁它还能提升技能：之后的配方需要它在背包中，因此要保留。{item:11082}（150—225阶段需要1份）：{skill:333}：分解物品等级16—25的绿色物品；也可在拍卖行购买。{item:11083}（150—225阶段需要71份）：{skill:333}：分解物品等级21—30的绿色物品；也可在拍卖行购买。{item:11128}（150—225阶段需要1根）：{skill:164}：制作 {item:11128}；也可在拍卖行购买。可以给背包中任意符合该部位的物品附魔，即使是灰色物品也行。",
	-- ["{spell:13501} to 150"] = "{spell:13501}练到150",
	-- ["{spell:13501} to 160"] = "制作{spell:13501}，提升至 160",
	-- ["{spell:13501} to 180"] = "{spell:13501}练到180",
	-- ["{spell:13637} is orange at 160 (yellow 180, green 200, grey 220): about 59 crafts to 205. Each takes 1 {item:11083}. {item:11083} again. Enchant any item for that slot in your bags, even a grey one."] = "{spell:13637}在160时为橙色（180变黄，200变绿，220变灰）：约制作59次可升至205。每次需要1个{item:11083}。继续使用{item:11083}。背包里对应部位的任意物品都能附魔，即使是灰色物品。",
	-- ["{spell:13637} to 200"] = "{spell:13637}练到200",
	-- ["{spell:13637} to 205"] = "制作{spell:13637}，提升至 205",
	-- ["{spell:13661} to 225"] = "{spell:13661}练到225",
	-- ["{spell:13746} is orange at 205 (yellow 225, green 245, grey 265): about 20 crafts to 225, a point every craft. Each takes 1 {item:11137}. One {item:11137} a craft (level 31-40 greens). Make the {item:11145} first: the recipe needs it in your bags, so keep it there. {item:7971} (1 for 150-225): {item:7971} is a rare drop (no mob gives it one time in 50): buy it at the Auction House, or keep the ones you find. Enchant any item for that slot in your bags, even a grey one. {skill:333} 225 is a Legacy System milestone."] = "{spell:13746}在技能205时为橙色（225变黄，245变绿，265变灰）：约制作20次可到225，每次涨一点。每次需要1个{item:11137}。也就是每次1个{item:11137}（来自31-40级绿色物品）。先制作{item:11145}：使用此配方时需将它保留在背包中。{item:7971}（150-225需1个）：{item:7971}掉落稀有（没有怪物的掉率达到五十分之一），可从拍卖行购买，或保留途中找到的。背包中对应装备栏位的任意物品均可用于附魔，灰色物品也行。{skill:333}225是传承系统的一个里程碑。",
	-- ["{spell:13746} to 225"] = "{spell:13746}练到225",
	-- ["{spell:13746} to 255"] = "{spell:13746}练到255",
	-- ["{spell:13815} is orange at 225 (yellow 230, green 250, grey 270): about 39 crafts to 253. Each takes 1 {item:11137}. {npc:11073} teaches it with Artisan: learn it on that visit. {item:11137} again; bring about 40. Enchant any item for that slot in your bags, even a grey one."] = "{spell:13815}在225时为橙色（230变黄，250变绿，270变灰）：约制作39次可升至253。每次需要1个{item:11137}。{npc:11073}在教授大师级时也会教这个配方：那次就一起学。继续使用{item:11137}，带约40个。背包里对应部位的任意物品都能附魔，即使是灰色物品。",
	-- ["{spell:13815} to 253"] = "制作{spell:13815}，提升至 253",
	-- ["{spell:13935} to 292"] = "{spell:13935}练到292",
	-- ["{spell:13948} to 300"] = "{spell:13948}练到300",
	-- ["{spell:20017} is orange at 275 (yellow 285, green 305, grey 325): about 29 crafts to 300. Each takes 6 {item:11176}. Six {item:11176} a craft: the dearest stretch, so disenchant every level 41-50 green you find. Enchant any item for that slot in your bags, even a grey one. {skill:333} 300 is a Legacy System milestone."] = "{spell:20017}在275时为橙色（285变黄，305变绿，325变灰）：约制作29次可升至300。每次需要6个{item:11176}。每次六个{item:11176}：这是最贵的一段，因此分解所有找到的41-50级绿色装备。背包里对应部位的任意物品都能附魔，即使是灰色物品。{skill:333}300是传承系统的里程碑。",
	-- ["{spell:20017} to 300"] = "{spell:20017}练到300",
	-- ["{spell:7418} is orange at 1 (yellow 20, green 22, grey 25): about 31 crafts to 25. Each takes 1 {item:247786}. One {item:247786} (10c) a craft; grey at 25 on Forever. Make the {item:6218} first: the recipe needs it in your bags, so keep it there. Enchant any item for that slot in your bags, even a grey one."] = "{spell:7418} 在技能1时为橙色（20变黄，22变绿，25变灰）：大约制作31次升到25。每次需要1份 {item:247786}。每次用一份 {item:247786}（10铜币）；在无限服中25变灰。先制作 {item:6218}：配方要求背包里有它，做好后请留在包中。可以给背包里任何对应部位的物品附魔，灰色品质也行。",
	-- ["{spell:7418} to 25"] = "{spell:7418}练到25",
	-- ["{spell:7420} is orange at 25 (yellow 70, green 90, grey 110): about 51 crafts to 75. Each takes 1 {item:10940}. One {item:10940} a craft: the dust most level 5-20 greens break into, armour above all. {item:10938} (from weapons) does the same job through Bracer - Minor Deflect or Chest - {spell:7423} if you have more of it. Enchant any item for that slot in your bags, even a grey one."] = "{spell:7420}在25时为橙色（70变黄，90变绿，110变灰）：约制作51次可升至75。每次需要1个{item:10940}。每次一个{item:10940}：多数物品等级5-20的绿色装备都能分解出这种粉尘，尤其是护甲。如果{item:10938}（主要来自武器）更多，也可用护腕 - 初级偏斜或胸甲 - {spell:7423}完成这一阶段。背包里对应部位的任意物品都能附魔，即使是灰色物品。",
	-- ["{spell:7420} is yellow at 75 (yellow 70, green 90, grey 110): about 22 crafts to 90. Each takes 1 {item:10940}. One {item:10940} a craft: the dust most level 5-20 greens break into, armour above all. {item:10938} (from weapons) does the same job through Bracer - Minor Deflect or Chest - {spell:7423} if you have more of it. Enchant any item for that slot in your bags, even a grey one."] = "{spell:7420} 在技能 75 时为黄色（70 变黄、90 变绿、110 变灰）：约制作 22 次可到 90。每次需要 1 个 {item:10940}。每次只用一个 {item:10940}：多数 5-20 级绿色物品，尤其是护甲，分解后都会获得这种尘。如果手头 {item:10938}（来自武器）更多，也可以通过“附魔护腕 - 初级偏斜”或“附魔胸甲 - {spell:7423}”达到同样目的。对背包中对应部位的任意装备附魔即可，灰色品质也行。",
	-- ["{spell:7420} is yellow at 75 (yellow 70, green 90, grey 110): about 22 crafts to 90. Each takes 1 {item:10940}. One {item:10940} a craft: the dust most level 5-20 greens break into, armour above all. {item:10938} (from weapons) does the same job through Bracer - Minor Deflect or Chest - {spell:7423} if you have more of it. Enchant any item for that slot in your bags, even a grey one. If you got here without learning {spell:7420}, learn it now: an earlier step teaches it."] = "{spell:7420}在75时为黄色（黄色70，绿色90，灰色110）：大约制作22次到90。每次需要1个{item:10940}。每次一个{item:10940}：大部分5-20级绿色物品分解出的粉尘，尤其是护甲。{item:10938}（来自武器）通过护腕 - 初级偏斜或胸甲 - {spell:7423}也能起同样作用，如果你这种更多的话。给背包里该部位的任何物品附魔，灰色的也行。如果你到这里还没学会{spell:7420}，现在就学：之前的步骤会教。",
	-- ["{spell:7420} to 75"] = "{spell:7420}练到75",
	-- ["{spell:7420} to 90"] = "制作{spell:7420}，提升至 90",
	-- ["{spell:7426} to 120"] = "{spell:7426}练到120",
	-- ["{spell:7428} to 75"] = "{spell:7428}练到75",
	-- ["{spell:7428} to 90"] = "{spell:7428}练到90",
	-- ["{spell:7771} is orange at 90 (yellow 110, green 130, grey 150): about 48 crafts to 130. Each takes 2 {item:10940}. Two {item:10940} a craft (the trainer teaches it from 70 for 2s); keep disenchanting the greens of the 10-20 zones. Enchant any item for that slot in your bags, even a grey one."] = "{spell:7771} 在90点时为橙色（110变黄，130变绿，150变灰）：制作约48次可到130。每次需要2份 {item:10940}。每次制作消耗两份 {item:10940}（训练师在70点起教授，费用2银币）；继续分解10—20级地区的绿色物品。可以给背包中任意符合该部位的物品附魔，即使是灰色物品也行。",
	-- ["{spell:7771} to 130"] = "制作{spell:7771}，提升至 130",
	-- ["{spell:7788} to 130"] = "{spell:7788}练到130",
	-- ["{spell:7861} to 155"] = "{spell:7861}练到155",
}
