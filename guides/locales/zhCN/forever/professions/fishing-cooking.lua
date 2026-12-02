-- Chinese (simplified) (zhCN): the guide forever/professions/fishing-cooking (forever/professions/fishing-cooking.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "学习{skill:185}",
	["No character level needed."] = "无角色等级要求。",

	-- Step 2: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "学习{skill:356}",

	-- Step 3: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "购买一根{item:6256}",
	["A tool: you fish with it in your hands."] = "这是钓鱼用的工具，钓鱼时要拿在手上。",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "装备{item:6256}",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "手持鱼竿才能{skill:356}。",

	-- Step 5: Buy 1 Shiny Bauble
	-- {item:6529} Shiny Bauble
	["Buy 1 {item:6529}"] = "购买 1 个{item:6529}",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 25."] = "{skill:356}低于 25 时，这里有些水域会有鱼脱钩。",

	-- Step 6: Fish 50 Raw Brilliant Smallfish · Fishing: Professions tab (K by default)
	-- {item:6291} Raw Brilliant Smallfish · {skill:356} Fishing
	["Fish 50 {item:6291} · {skill:356}: Professions tab (K by default)"] = "钓 50 条{item:6291} · {skill:356}：专业技能页（默认 K 键）",
	-- {item:6290} Brilliant Smallfish · {skill:356} Fishing
	["For 50 {item:6290}. {skill:356} 1 to 75 on the way."] = "用来做 50 份{item:6290}。途中{skill:356}从 1 升到 75。",

	-- Step 7: Buy Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Buy {item:6325}"] = "购买{item:6325}",
	-- {skill:185} Cooking
	["The next {skill:185} recipe."] = "接下来要用的{skill:185}食谱。",

	-- Step 8: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "使用{item:6325}",
	["Using it teaches the recipe."] = "使用后学会此食谱。",

	-- Step 9: Go to a cooking fire
	["Go to a cooking fire"] = "到烹饪用的火堆旁",
	-- {skill:185} Cooking · {item:279981} Basic Campfire Kit
	["{skill:185} needs a fire or a {item:279981}."] = "{skill:185}需要火堆或{item:279981}。",

	-- Step 10: Cook 50 Brilliant Smallfish until Cooking 50
	-- {item:6290} Brilliant Smallfish · {skill:185} Cooking
	["Cook 50 {item:6290} until {skill:185} 50"] = "制作 50 份{item:6290} 至 {skill:185} 50",

	-- Step 11: Fish until Fishing 50 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 50 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 50 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs {skill:356} 50."] = "学习中级{skill:356}需要{skill:356}达到 50。",

	-- Step 12: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "学习中级{skill:356}",
	["Needs level 10."] = "需要角色 10 级。",

	-- Step 14: Fish 50 Raw Slitherskin Mackerel · Fishing: Professions tab (K by default)
	-- {item:6303} Raw Slitherskin Mackerel · {skill:356} Fishing
	["Fish 50 {item:6303} · {skill:356}: Professions tab (K by default)"] = "钓 50 条{item:6303} · {skill:356}：专业技能页（默认 K 键）",
	-- {item:787} Slitherskin Mackerel
	["For 50 {item:787}."] = "用于制作 50 份{item:787}。",

	-- Step 15: Buy Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Buy {item:6326}"] = "购买{item:6326}",

	-- Step 16: Use Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Use {item:6326}"] = "使用{item:6326}",

	-- Step 18: Cook 50 Slitherskin Mackerel until Cooking 50
	-- {item:787} Slitherskin Mackerel · {skill:185} Cooking
	["Cook 50 {item:787} until {skill:185} 50"] = "制作 50 份{item:787} 至 {skill:185} 50",

	-- Step 19: Fish until Fishing 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 75 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 75 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	["{skill:356} 75 first: the next waters need it."] = "先把{skill:356}练到 75，下一片水域需要这个技能等级。",

	-- Step 21: Fish 25 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 25 {item:6289} · {skill:356}: Professions tab (K by default)"] = "钓 25 条{item:6289} · {skill:356}：专业技能页（默认 K 键）",
	-- {item:4592} Longjaw Mud Snapper
	["For 25 {item:4592}."] = "用于制作 25 份{item:4592}。",

	-- Step 22: Buy Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Buy {item:6328}"] = "购买{item:6328}",

	-- Step 23: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "使用{item:6328}",

	-- Step 25: Cook 25 Longjaw Mud Snapper until Cooking 75
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 25 {item:4592} until {skill:185} 75"] = "制作 25 份{item:4592} 至 {skill:185} 75",
	["Orange: a point every craft."] = "食谱显示为橙色，每制作一次必涨 1 点技能。",

	-- Step 26: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "学习中级{skill:185}",

	-- Step 27: Fish until Fishing 130 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 130 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 130 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	["{skill:356} 130 first: the next waters need it."] = "先把{skill:356}练到 130，下一片水域需要这个技能等级。",

	-- Step 28: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	["Read {item:16083}"] = "阅读{item:16083}",
	-- {npc:2626} Old Man Heming
	["{npc:2626} sells it; it needs level 20."] = "可向{npc:2626}购买，阅读需要角色 20 级。",
	-- {item:16083} Expert Fishing - The Bass and You · {skill:356} Fishing
	["Buy and read {item:16083} (Expert {skill:356})"] = "购买并阅读{item:16083}（高级{skill:356}）",

	-- Step 29: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "购买 2 个闪光的小珠",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 150."] = "{skill:356}低于 150 时，这里有些水域会有鱼脱钩。",

	-- Step 30: Fish 28 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 28 {item:6289} · {skill:356}: Professions tab (K by default)"] = "钓 28 条{item:6289} · {skill:356}：专业技能页（默认 K 键）",
	-- {item:4592} Longjaw Mud Snapper
	["For 28 {item:4592}."] = "用于制作 28 份{item:4592}。",

	-- Step 33: Cook 27 Longjaw Mud Snapper until Cooking 100
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 27 {item:4592} until {skill:185} 100"] = "制作 27 份{item:4592} 至 {skill:185} 100",

	-- Step 34: Fish 53 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 53 {item:6308} · {skill:356}: Professions tab (K by default)"] = "钓 53 条{item:6308} · {skill:356}：专业技能页（默认 K 键）",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "用于制作 53 份{item:4593}。",

	-- Step 35: Buy Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Buy {item:6330}"] = "购买{item:6330}",

	-- Step 36: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "使用{item:6330}",

	-- Step 38: Cook 52 Bristle Whisker Catfish until Cooking 150
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 52 {item:4593} until {skill:185} 150"] = "制作 52 份{item:4593} 至 {skill:185} 150",

	-- Step 39: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "阅读{item:16072}",
	-- {npc:3955} Shandrina · {npc:12033} Wulan
	["{npc:3955} and {npc:12033} sell it."] = "{npc:3955}和{npc:12033}都出售这本书。",
	-- {item:16072} Expert Cookbook · {skill:185} Cooking
	["Buy and read {item:16072} (Expert {skill:185})"] = "购买并阅读{item:16072}（高级{skill:185}）",

	-- Step 40: Fish until Fishing 205 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 205 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 205 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	["{skill:356} 205 first: the next waters need it."] = "先把{skill:356}练到 205，下一片水域需要这个技能等级。",

	-- Step 41: Fish 86 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 86 {item:6308} · {skill:356}: Professions tab (K by default)"] = "钓 86 条{item:6308} · {skill:356}：专业技能页（默认 K 键）",
	-- {item:4593} Bristle Whisker Catfish
	["For 86 {item:4593}."] = "用于制作 86 份{item:4593}。",

	-- Step 44: Cook 69 Bristle Whisker Catfish until Cooking 175
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 69 {item:4593} until {skill:185} 175"] = "制作 69 份{item:4593} 至 {skill:185} 175",

	-- Step 45: Buy 4 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 4 Shiny Baubles"] = "购买 4 个闪光的小珠",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 225."] = "{skill:356}低于 225 时，这里有些水域会有鱼脱钩。",

	-- Step 46: Fish 53 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 53 {item:8365} · {skill:356}: Professions tab (K by default)"] = "钓 53 条{item:8365} · {skill:356}：专业技能页（默认 K 键）",
	-- {spell:20916} Mithril Headed Trout
	["For 53 {spell:20916}."] = "用来做 53 份{spell:20916}。",

	-- Step 47: Buy Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Buy {item:17062}"] = "购买{item:17062}",

	-- Step 48: Use Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Use {item:17062}"] = "使用{item:17062}",

	-- Step 50: Cook 52 Mithril Headed Trout until Cooking 225
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 52 {spell:20916} until {skill:185} 225"] = "制作 52 份{spell:20916} 至 {skill:185} 225",

	-- Step 51: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "获取 12 枚巨蛋",
	-- {npc:2929} Savage Owlbeast · {zone:1425} The Hinterlands
	["{npc:2929} (54%) in {zone:1425} drop them."] = "{npc:2929}有 54% 的概率掉落巨蛋，这种枭兽出没于{zone:1425}。",

	-- Step 52: Buy 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Buy 20 {item:8932}"] = "购买 20 份{item:8932}",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "用于任务{quest:6610}，完成后可学会专家级{skill:185}。",

	-- Step 53: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "获取 10 份{item:7974}",
	-- plural, as words: Big-mouth Clams = {item:7973} Big-mouth Clam
	["Big-mouth Clams from Muckshell crabs by Theramore."] = "击杀塞拉摩岛附近的污壳龙虾人，拾取并打开掉落的巨型蚌壳。",

	-- Step 54: Fish until Fishing 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 225 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 225 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	["Artisan {skill:356} needs {skill:356} 225."] = "学习专家级{skill:356}需要{skill:356}达到 225。",

	-- Step 55: Reach level 35
	["Reach level 35"] = "角色达到 35 级",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "接取{npc:12919}的任务需要角色达到 35 级。",

	-- Step 56: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "接取{quest:6607} · {npc:12919}，{zone:1445}",
	["His island lies off the coast south of Theramore."] = "他在塞拉摩岛南面近海的小岛上。",

	-- Step 57: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "钓一条{item:16968} · {zone:1443} · {skill:356}：专业技能页（默认 K 键）",
	["It bites only here, about one catch in five."] = "这种鱼只能在这里钓到，约每五次上钩就有一次。",

	-- Step 58: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "购买 2 份{item:6532}",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "钓鱼技能低于 300 时，在{zone:1444}钓鱼会有鱼脱钩。",

	-- Step 59: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "钓一条{item:16967} · {zone:1444} · {skill:356}：专业技能页（默认 K 键）",

	-- Step 60: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "钓一条{item:16969} · {zone:1434} · {skill:356}：专业技能页（默认 K 键）",

	-- Step 61: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "钓一条{item:16970} · {zone:1435} · {skill:356}：专业技能页（默认 K 键）",

	-- Step 62: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "交还{quest:6607} · {npc:12919}，{zone:1445}",

	-- Step 63: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "学习专家级{skill:356}",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "交完任务后，{npc:12919}会传授这项技能。",

	-- Step 64: Fish until Fishing 255 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 255 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 255 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	["{skill:356} 255 first: the next waters need it."] = "先把{skill:356}练到 255，下一片水域需要这个技能等级。",

	-- Step 65: Fish 86 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 86 {item:8365} · {skill:356}: Professions tab (K by default)"] = "钓 86 条{item:8365} · {skill:356}：专业技能页（默认 K 键）",
	-- {spell:20916} Mithril Headed Trout
	["For 86 {spell:20916}."] = "用来做 86 份{spell:20916}。",

	-- Step 66: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "接取任务{quest:6610}",
	-- {skill:185} Cooking
	["Needs {skill:185} skill 225 and level 35."] = "需要{skill:185}技能达到 225，角色达到 35 级。",

	-- Step 67: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "交还任务{quest:6610}",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "交完任务后可学会专家级{skill:185}。",
	-- {skill:185} Cooking
	["Artisan {skill:185}"] = "专家级{skill:185}",

	-- Step 70: Cook 69 Mithril Headed Trout until Cooking 250
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 69 {spell:20916} until {skill:185} 250"] = "制作 69 份{spell:20916} 至 {skill:185} 250",

	-- Step 71: Buy 11 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 11 {item:6530}"] = "购买 11 份{item:6530}",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 300."] = "{skill:356}低于 300 时，这里有些水域会有鱼脱钩。",

	-- Step 72: Fish 47 Raw Redgill · Fishing: Professions tab (K by default)
	-- {item:13758} Raw Redgill · {skill:356} Fishing
	["Fish 47 {item:13758} · {skill:356}: Professions tab (K by default)"] = "钓 47 条{item:13758} · {skill:356}：专业技能页（默认 K 键）",
	["For 47 Filets of Redgill."] = "用来做 47 份油炸红腮鱼。",

	-- Step 73: Buy Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Buy {item:13941}"] = "购买{item:13941}",

	-- Step 74: Use Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Use {item:13941}"] = "使用{item:13941}",

	-- Step 76: Cook 43 Filets of Redgill until Cooking 285
	-- {skill:185} Cooking
	["Cook 43 Filets of Redgill until {skill:185} 285"] = "制作 43 份油炸红腮鱼 至 {skill:185} 285",

	-- Step 77: Fish 18 Raw Nightfin Snapper · Fishing: Professions tab (K by default)
	-- {item:13759} Raw Nightfin Snapper · {skill:356} Fishing
	["Fish 18 {item:13759} · {skill:356}: Professions tab (K by default)"] = "钓 18 条{item:13759} · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups. {skill:356} 264 to 272 on the way."] = "用来做 18 份夜鳞鱼汤。途中{skill:356}从 264 升到 272。",

	-- Step 78: Fish until Fishing 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 300 · {skill:356}: Professions tab (K by default)"] = "钓鱼 至 {skill:356} 300 · {skill:356}：专业技能页（默认 K 键）",
	-- {skill:356} Fishing · {skill:185} Cooking
	["{skill:356} 300 first: the guide ends with {skill:185}."] = "先把{skill:356}练到 300，最后再练{skill:185}。",

	-- Step 79: Buy Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Buy {item:13945}"] = "购买{item:13945}",

	-- Step 80: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "使用{item:13945}",

	-- Step 81: Buy 17 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 17 {item:159}"] = "购买 17 份{item:159}",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 17 Nightfin Soups."] = "用来做 17 份夜鳞鱼汤。",

	-- Step 83: Cook 17 Nightfin Soups until Cooking 300
	-- {skill:185} Cooking
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 17 Nightfin Soups until {skill:185} 300"] = "制作 17 份夜鳞鱼汤 至 {skill:185} 300",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1454} sends you; it needs skill 225 and level 35."] = "专家级{skill:185}由{area:976}（{zone:1446}）的{npc:8125}教授。{zone:1454}的烹饪训练师会指引你前往；需要技能225和等级35级。",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1455} sends you; it needs skill 225 and level 35."] = "专家级{skill:185}由{area:976}（{zone:1446}）的{npc:8125}教授。{zone:1455}的烹饪训练师会指引你前往；需要技能225和等级35级。",
	-- ["Artisan {skill:356}"] = "专家级{skill:356}",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1454} sends you to him; the quest needs skill 225 and level 35."] = "专家级{skill:356}（上限300）由{zone:1445}的{npc:12919}传授。{zone:1454}的钓鱼训练师会让你去找他；任务需要技能225和35级。",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1455} sends you to him; the quest needs skill 225 and level 35."] = "专家级{skill:356}（上限300）由{zone:1445}的{npc:12919}传授。{zone:1455}的钓鱼训练师会让你去找他；任务需要技能225和35级。",
	-- ["Expert {skill:185}"] = "高级{skill:185}",
	-- ["Expert {skill:356}"] = "高级{skill:356}",
	-- ["Fish along the coast of {zone:1443} ({area:598} in the north-west, or the shore west of {area:2408}) until you catch a {item:16968}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "沿 {zone:1443} 海岸钓鱼（西北面的 {area:598}，或 {area:2408} 西面的海岸），直到钓到 {item:16968}：那里每次上钩约有五分之一概率是它，其他地方钓不到。技能225时，这里不会有鱼逃脱。",
	-- ["Fish along the {area:2521} in {zone:1444} (south-east of {area:2577}) until you catch a {item:16967}: about one catch in five there brings it up, and it bites nowhere else. This water loses fish below skill 300: at 225 most get away, so put {item:6532} (+75) on the pole first."] = "在 {zone:1444} 的 {area:2521} 沿岸垂钓（{area:2577} 东南方），直到钓到一条 {item:16967}：那里约每五次收获有一次能钓到，其他水域都钓不到。技能低于300时，这片水域的鱼会逃脱：225点时大多数都会跑掉，因此先给鱼竿装上 {item:6532}（+75）。",
	-- ["Fish along the {area:300} (the east shore of {zone:1435}) until you catch a {item:16970}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "沿{area:300}（{zone:1435}东海岸）钓鱼，直到钓起一个{item:16970}：在这里约每五次能钓起一个，其他地方则钓不到。技能225时，这里的鱼都不会逃脱。",
	-- ["Fish along {zone:1434}'s {area:301} (the west shore) until you catch a {item:16969}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "沿 {zone:1434} 的 {area:301}（西海岸）钓鱼，直到钓到 {item:16969}：那里每次上钩约有五分之一概率是它，其他地方钓不到。技能225时，这里不会有鱼逃脱。",
	-- ["Giant Eggs"] = "巨蛋",
	-- ["Innkeepers and food vendors sell {item:8932}; the arrow picks the nearest."] = "旅店老板和食物商人出售 {item:8932}；箭头会选择最近的一位。",
	-- ["Journeyman {skill:185}"] = "中级{skill:185}",
	-- ["Journeyman {skill:356}"] = "中级{skill:356}",
	-- ["{item:7974} comes from Big-mouth Clams: open each one, every clam holds one. The Muckshell crabs on the {zone:1445} coast south-west of Theramore drop a clam about seven kills in ten, so ten clams take about fifteen kills, on your way to {zone:1446}. The Steeljaw Snappers on {zone:1446}'s east coast drop them about one kill in three."] = "{item:7974} 来自巨型蚌壳：逐个打开，每个里面都有一个。{zone:1445} 海岸、塞拉摩西南的泥壳蟹约每十次击杀有七次掉落蚌壳，所以在前往 {zone:1446} 的途中，杀约十五只就能获得十个蚌壳。{zone:1446} 东海岸的钢腭钳嘴龟掉率约为三分之一。",
	-- ["{npc:12919} fishes from the shore of a small island off the east coast, south of Theramore; swim over from the coast."] = "{npc:12919}在东海岸外、塞拉摩南面的一座小岛岸边钓鱼；从海岸游过去。",
}
