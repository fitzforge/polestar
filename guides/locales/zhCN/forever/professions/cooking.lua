-- Chinese (simplified) (zhCN): the guide forever/professions/cooking (forever/professions/cooking.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Choose how you get your ingredients
	["Choose how you get your ingredients"] = "选择获取材料的方式",
	["Meat from the beasts on your route"] = "沿途野兽掉落的肉",
	["Cook what you kill while leveling"] = "升级途中边打怪边烹饪",
	["Fish you catch or buy"] = "自己钓的或购买的鱼",
	["Fish / Auction House"] = "钓鱼 / 拍卖行",
	["You can switch later, on this step."] = "之后可以在这一步切换。",

	-- Step 2: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "学习{skill:185}",
	["No character level needed."] = "无角色等级要求。",

	-- Step 3: Buy 55 Mild Spices
	-- {item:2678} Mild Spices
	["Buy 55 {item:2678}"] = "购买 55 份{item:2678}",
	-- plural, as words: Herb Baked Eggs = {item:6888} Herb Baked Egg
	["For 55 Herb Baked Eggs."] = "用于制作 55 份香草烤蛋。",

	-- Step 4: Get 55 Chunks of Boar Meat
	["Get 55 Chunks of Boar Meat"] = "获取 55 块野猪肉",
	-- plural, as words: Roasted Boar Meats = {spell:2540} Roasted Boar Meat
	["For 55 Roasted Boar Meats."] = "用于制作 55 份烤野猪肉。",

	-- Step 5: Go to a cooking fire
	["Go to a cooking fire"] = "到烹饪用的火堆旁",
	-- {item:279981} Basic Campfire Kit
	["A {item:279981} placed from your bags counts too."] = "也可以用背包里的{item:279981} 就地生火。",

	-- Step 6: Cook 55 Roasted Boar Meats until 50
	-- plural, as words: Roasted Boar Meats = {spell:2540} Roasted Boar Meat
	["Cook 55 Roasted Boar Meats until 50"] = "制作 55 份烤野猪肉至 50",
	["Boars near your starting town drop the meat."] = "出生地附近的野猪会掉落这种肉。",

	-- Step 7: Get 55 Stringy Wolf Meat
	-- {item:2672} Stringy Wolf Meat
	["Get 55 {item:2672}"] = "获取 55 块{item:2672}",
	-- plural, as words: Charred Wolf Meats = {spell:2538} Charred Wolf Meat
	["For 55 Charred Wolf Meats."] = "用于制作 55 份焦狼肉。",

	-- Step 9: Cook 55 Charred Wolf Meats until 50
	-- plural, as words: Charred Wolf Meats = {spell:2538} Charred Wolf Meat
	["Cook 55 Charred Wolf Meats until 50"] = "制作 55 份焦狼肉至 50",
	["Tirisfal's darkhounds drop the meat."] = "提瑞斯法林地的暗色猎犬会掉落这种肉。",

	-- Step 11: Get 55 Small Eggs
	-- plural, as words: Small Eggs = {item:6889} Small Egg
	["Get 55 Small Eggs"] = "获取 55 个小蛋",

	-- Step 13: Cook 55 Herb Baked Eggs until 50
	-- plural, as words: Herb Baked Eggs = {item:6888} Herb Baked Egg
	["Cook 55 Herb Baked Eggs until 50"] = "制作 55 份香草烤蛋至 50",
	-- {zone:1438} Teldrassil
	["{zone:1438}'s owls drop the eggs."] = "{zone:1438}的猫头鹰会掉落这种蛋。",

	-- Step 14: Get 55 Raw Brilliant Smallfish
	-- {item:6291} Raw Brilliant Smallfish
	["Get 55 {item:6291}"] = "获取 55 条{item:6291}",
	-- {item:6290} Brilliant Smallfish
	["For 55 {item:6290}."] = "用于制作 55 份{item:6290}。",

	-- Step 15: Buy Recipe: Brilliant Smallfish · Tharynn Bouden, Catherine Leland, Nyoma, Gretta Ganter or Khara Deepwater
	-- {item:6325} Recipe: Brilliant Smallfish · {npc:66} Tharynn Bouden · {npc:5494} Catherine Leland · {npc:4265} Nyoma · {npc:8508} Gretta Ganter · {npc:1684} Khara Deepwater
	["Buy {item:6325} · {npc:66}, {npc:5494}, {npc:4265}, {npc:8508} or {npc:1684}"] = "购买{item:6325} · {npc:66}、{npc:5494}、{npc:4265}、{npc:8508} 或{npc:1684}",

	-- Step 16: Buy Recipe: Brilliant Smallfish · Sewa Mistrunner, Lizbeth Cromwell, Harn Longcast or Martine Tramblay
	-- {item:6325} Recipe: Brilliant Smallfish · {npc:3029} Sewa Mistrunner · {npc:4574} Lizbeth Cromwell · {npc:5940} Harn Longcast · {npc:3550} Martine Tramblay
	["Buy {item:6325} · {npc:3029}, {npc:4574}, {npc:5940} or {npc:3550}"] = "购买{item:6325} · {npc:3029}、{npc:4574}、{npc:5940} 或{npc:3550}",

	-- Step 17: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "使用{item:6325}",
	-- {item:6290} Brilliant Smallfish
	["It teaches {item:6290}."] = "使用后学会制作{item:6290}。",

	-- Step 19: Cook 55 Brilliant Smallfish until 50
	-- {item:6290} Brilliant Smallfish
	["Cook 55 {item:6290} until 50"] = "制作 55 份{item:6290} 至 50",

	-- Step 20: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "学习中级{skill:185}",

	-- Step 21: Buy 37 Mild Spices
	-- {item:2678} Mild Spices
	["Buy 37 {item:2678}"] = "购买 37 份{item:2678}",
	-- plural, as words: Crab Cakes = {spell:2544} Crab Cake
	["For 37 Crab Cakes."] = "用于制作 37 份蟹肉蛋糕。",

	-- Step 22: Buy 20 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 20 {item:2692}"] = "购买 20 份{item:2692}",
	-- plural, as words: Big Bear Steaks = {spell:3397} Big Bear Steak
	["For 20 Big Bear Steaks."] = "用于制作 20 份大熊排。",

	-- Step 23: Buy 55 Shiny Red Apples
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["Buy 55 Shiny Red Apples"] = "购买 55 个红苹果",
	-- plural, as words: Strider Stews = {item:5477} Strider Stew
	["For 55 Strider Stews."] = "用于制作 55 份陆行鸟炖肉。",

	-- Step 24: Buy 55 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 55 {item:2692}"] = "购买 55 份{item:2692}",
	-- plural, as words: Crispy Lizard Tails = {item:5479} Crispy Lizard Tail
	["For 55 Crispy Lizard Tails."] = "用于制作 55 份香脆蜥蜴尾。",

	-- Step 25: Get 55 Coyote Meat
	-- {item:2673} Coyote Meat
	["Get 55 {item:2673}"] = "获取 55 块{item:2673}",
	-- plural, as words: Coyote Steaks = {spell:2541} Coyote Steak
	["For 55 Coyote Steaks."] = "用于制作 55 份郊狼肉排。",

	-- Step 26: Learn Coyote Steak
	-- {spell:2541} Coyote Steak
	["Learn {spell:2541}"] = "学习{spell:2541}",

	-- Step 28: Cook 55 Coyote Steaks until 100
	-- plural, as words: Coyote Steaks = {spell:2541} Coyote Steak
	["Cook 55 Coyote Steaks until 100"] = "制作 55 份郊狼肉排至 100",
	-- {zone:1436} Westfall
	["{zone:1436}'s coyotes drop the meat."] = "{zone:1436}的郊狼会掉落这种肉。",

	-- Step 30: Get 37 Crawler Meat
	-- {item:2674} Crawler Meat
	["Get 37 {item:2674}"] = "获取 37 块{item:2674}",

	-- Step 31: Learn Crab Cake
	-- {spell:2544} Crab Cake
	["Learn {spell:2544}"] = "学习{spell:2544}",

	-- Step 33: Cook 37 Crab Cakes until 130
	-- plural, as words: Crab Cakes = {spell:2544} Crab Cake
	["Cook 37 Crab Cakes until 130"] = "制作 37 份蟹肉蛋糕至 130",
	-- {zone:1436} Westfall · {zone:1439} Darkshore
	["Crawlers of the {zone:1436} and {zone:1439} coasts."] = "{zone:1436}和{zone:1439}海岸的爬行者。",

	-- Step 35: Get 20 Big Bear Meat
	-- {item:3730} Big Bear Meat
	["Get 20 {item:3730}"] = "获取 20 块{item:3730}",

	-- Step 36: Buy Recipe: Big Bear Steak · Ulthaan or Super-Seller 680
	-- {item:3734} Recipe: Big Bear Steak · {npc:3960} Ulthaan · {npc:12246} Super-Seller 680
	["Buy {item:3734} · {npc:3960} or {npc:12246}"] = "购买{item:3734} · {npc:3960} 或{npc:12246}",

	-- Step 37: Use Recipe: Big Bear Steak
	-- {item:3734} Recipe: Big Bear Steak
	["Use {item:3734}"] = "使用{item:3734}",
	-- {spell:3397} Big Bear Steak
	["It teaches {spell:3397}."] = "使用后学会{spell:3397}。",

	-- Step 39: Cook 20 Big Bear Steaks until 150
	-- plural, as words: Big Bear Steaks = {spell:3397} Big Bear Steak
	["Cook 20 Big Bear Steaks until 150"] = "制作 20 份大熊排至 150",
	-- {zone:1440} Ashenvale
	["{zone:1440}'s bears drop the meat."] = "{zone:1440}的熊会掉落这种肉。",

	-- Step 41: Get 55 Strider Meat
	-- {item:5469} Strider Meat
	["Get 55 {item:5469}"] = "获取 55 块{item:5469}",

	-- Step 42: Buy Recipe: Strider Stew · Tari'qa
	-- {item:5486} Recipe: Strider Stew · {npc:3482} Tari'qa
	["Buy {item:5486} · {npc:3482}"] = "购买{item:5486} · {npc:3482}",

	-- Step 43: Use Recipe: Strider Stew
	-- {item:5486} Recipe: Strider Stew
	["Use {item:5486}"] = "使用{item:5486}",
	-- {item:5477} Strider Stew
	["It teaches {item:5477}."] = "使用后学会制作{item:5477}。",

	-- Step 45: Cook 55 Strider Stews until 100
	-- plural, as words: Strider Stews = {item:5477} Strider Stew
	["Cook 55 Strider Stews until 100"] = "制作 55 份陆行鸟炖肉至 100",
	-- {zone:1413} The Barrens
	["{zone:1413}' plainstriders drop the meat."] = "{zone:1413}的平原陆行鸟会掉落这种肉。",

	-- Step 47: Get 55 Thunder Lizard Tails
	-- plural, as words: Thunder Lizard Tails = {item:5470} Thunder Lizard Tail
	["Get 55 Thunder Lizard Tails"] = "获取 55 条雷霆蜥蜴尾巴",

	-- Step 48: Buy Recipe: Crispy Lizard Tail · Tari'qa
	-- {item:5488} Recipe: Crispy Lizard Tail · {npc:3482} Tari'qa
	["Buy {item:5488} · {npc:3482}"] = "购买{item:5488} · {npc:3482}",

	-- Step 49: Use Recipe: Crispy Lizard Tail
	-- {item:5488} Recipe: Crispy Lizard Tail
	["Use {item:5488}"] = "使用{item:5488}",
	-- {item:5479} Crispy Lizard Tail
	["It teaches {item:5479}."] = "使用后学会制作{item:5479}。",

	-- Step 51: Cook 55 Crispy Lizard Tails until 150
	-- plural, as words: Crispy Lizard Tails = {item:5479} Crispy Lizard Tail
	["Cook 55 Crispy Lizard Tails until 150"] = "制作 55 份香脆蜥蜴尾至 150",
	-- {zone:1413} The Barrens
	["{zone:1413}' thunder lizards drop the tails."] = "{zone:1413}的雷霆蜥蜴会掉落尾巴。",

	-- Step 52: Get 55 Raw Longjaw Mud Snapper
	-- {item:6289} Raw Longjaw Mud Snapper
	["Get 55 {item:6289}"] = "获取 55 条{item:6289}",
	-- {item:4592} Longjaw Mud Snapper
	["For 55 {item:4592}."] = "用于制作 55 份{item:4592}。",

	-- Step 53: Buy Recipe: Longjaw Mud Snapper · Tharynn Bouden, Tansy Puddlefizz, Khara Deepwater, Nyoma or Nyalah Brightfire
	-- {item:6328} Recipe: Longjaw Mud Snapper · {npc:66} Tharynn Bouden · {npc:5162} Tansy Puddlefizz · {npc:1684} Khara Deepwater · {npc:4265} Nyoma · {npc:257006} Nyalah Brightfire
	["Buy {item:6328} · {npc:66}, {npc:5162}, {npc:1684}, {npc:4265} or {npc:257006}"] = "购买{item:6328} · {npc:66}、{npc:5162}、{npc:1684}、{npc:4265} 或{npc:257006}",

	-- Step 54: Buy Recipe: Longjaw Mud Snapper · Naal Mistrunner, Lizbeth Cromwell, Harn Longcast, Killian Sanatha or Nyalah Brightfire
	-- {item:6328} Recipe: Longjaw Mud Snapper · {npc:3027} Naal Mistrunner · {npc:4574} Lizbeth Cromwell · {npc:5940} Harn Longcast · {npc:5748} Killian Sanatha · {npc:257006} Nyalah Brightfire
	["Buy {item:6328} · {npc:3027}, {npc:4574}, {npc:5940}, {npc:5748} or {npc:257006}"] = "购买{item:6328} · {npc:3027}、{npc:4574}、{npc:5940}、{npc:5748} 或{npc:257006}",

	-- Step 55: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "使用{item:6328}",
	-- {item:4592} Longjaw Mud Snapper
	["It teaches {item:4592}."] = "使用后学会制作{item:4592}。",

	-- Step 57: Cook 55 Longjaw Mud Snapper until 100
	-- {item:4592} Longjaw Mud Snapper
	["Cook 55 {item:4592} until 100"] = "制作 55 份{item:4592} 至 100",

	-- Step 58: Get 53 Raw Bristle Whisker Catfish
	-- {item:6308} Raw Bristle Whisker Catfish
	["Get 53 {item:6308}"] = "获取 53 条{item:6308}",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "用于制作 53 份{item:4593}。",

	-- Step 59: Buy Recipe: Bristle Whisker Catfish · Catherine Leland, Lindea Rabonne, Kilxx or Gritta Chumwater
	-- {item:6330} Recipe: Bristle Whisker Catfish · {npc:5494} Catherine Leland · {npc:2383} Lindea Rabonne · {npc:3497} Kilxx · {npc:260487} Gritta Chumwater
	["Buy {item:6330} · {npc:5494}, {npc:2383}, {npc:3497} or {npc:260487}"] = "购买{item:6330} · {npc:5494}、{npc:2383}、{npc:3497} 或{npc:260487}",

	-- Step 60: Buy Recipe: Bristle Whisker Catfish · Naal Mistrunner, Ronald Burch, Derak Nightfall, Sewa Mistrunner, Kilxx or Gritta Chumwater
	-- {item:6330} Recipe: Bristle Whisker Catfish · {npc:3027} Naal Mistrunner · {npc:4553} Ronald Burch · {npc:2397} Derak Nightfall · {npc:3029} Sewa Mistrunner · {npc:3497} Kilxx · {npc:260487} Gritta Chumwater
	["Buy {item:6330} · {npc:3027}, {npc:4553}, {npc:2397}, {npc:3029}, {npc:3497} or {npc:260487}"] = "购买{item:6330} · {npc:3027}、{npc:4553}、{npc:2397}、{npc:3029}、{npc:3497} 或{npc:260487}",

	-- Step 61: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "使用{item:6330}",
	-- {item:4593} Bristle Whisker Catfish
	["It teaches {item:4593}."] = "使用后学会制作{item:4593}。",

	-- Step 63: Cook 53 Bristle Whisker Catfish until 150
	-- {item:4593} Bristle Whisker Catfish
	["Cook 53 {item:4593} until 150"] = "制作 53 份{item:4593} 至 150",

	-- Step 64: Buy Expert Cookbook · Shandrina
	-- {item:16072} Expert Cookbook · {npc:3955} Shandrina
	["Buy {item:16072} · {npc:3955}"] = "购买{item:16072} · {npc:3955}",

	-- Step 65: Buy Expert Cookbook · Wulan
	-- {item:16072} Expert Cookbook · {npc:12033} Wulan
	["Buy {item:16072} · {npc:12033}"] = "购买{item:16072} · {npc:12033}",

	-- Step 66: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "阅读{item:16072}",
	-- {skill:185} Cooking
	["It teaches Expert {skill:185} from your bags."] = "在背包里阅读这本书，即可学会高级{skill:185}。",

	-- Step 67: Buy 83 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 83 {item:2692}"] = "购买 83 份{item:2692}",
	-- plural, as words: Curiously Tasty Omelets = {spell:3376} Curiously Tasty Omelet · Roast Raptors = {item:12210} Roast Raptor
	["For 28 Curiously Tasty Omelets and 55 Roast Raptors."] = "用于制作 28 份美味煎蛋卷和 55 份烤迅猛龙。",

	-- Step 68: Buy 83 Hot Spices
	-- {spell:3398} Hot Lion Chops
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 28 {spell:3398} and 55 Roast Raptors."] = "用于制作 28 份{spell:3398} 和 55 份烤迅猛龙。",

	-- Step 69: Get 28 Raptor Eggs
	-- plural, as words: Raptor Eggs = {item:3685} Raptor Egg
	["Get 28 Raptor Eggs"] = "获取 28 个迅猛龙蛋",
	-- plural, as words: Curiously Tasty Omelets = {spell:3376} Curiously Tasty Omelet
	["For 28 Curiously Tasty Omelets."] = "用于制作 28 份美味煎蛋卷。",

	-- Step 70: Buy Recipe: Curiously Tasty Omelet · Kendor Kabonka
	-- {item:3682} Recipe: Curiously Tasty Omelet · {npc:340} Kendor Kabonka
	["Buy {item:3682} · {npc:340}"] = "购买{item:3682} · {npc:340}",

	-- Step 71: Use Recipe: Curiously Tasty Omelet
	-- {item:3682} Recipe: Curiously Tasty Omelet
	["Use {item:3682}"] = "使用{item:3682}",
	-- {spell:3376} Curiously Tasty Omelet
	["It teaches {spell:3376}."] = "使用后学会制作{spell:3376}。",

	-- Step 73: Cook 28 Curiously Tasty Omelets until 175
	-- plural, as words: Curiously Tasty Omelets = {spell:3376} Curiously Tasty Omelet
	["Cook 28 Curiously Tasty Omelets until 175"] = "制作 28 份美味煎蛋卷至 175",
	-- {zone:1437} Wetlands
	["The {zone:1437} raptors drop the eggs."] = "{zone:1437}的迅猛龙会掉落蛋。",

	-- Step 74: Buy 28 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 28 {item:2692}"] = "",
	-- {spell:3398} Hot Lion Chops
	["For 28 {spell:3398}."] = "用于制作 28 份{spell:3398}。",

	-- Step 75: Get 28 Lion Meat
	-- {item:3731} Lion Meat
	["Get 28 {item:3731}"] = "获取 28 块{item:3731}",

	-- Step 76: Buy Recipe: Hot Lion Chops · Zargh or Vendor-Tron 1000
	-- {item:3735} Recipe: Hot Lion Chops · {npc:3489} Zargh · {npc:12245} Vendor-Tron 1000
	["Buy {item:3735} · {npc:3489} or {npc:12245}"] = "购买{item:3735} · {npc:3489} 或{npc:12245}",

	-- Step 77: Use Recipe: Hot Lion Chops
	-- {item:3735} Recipe: Hot Lion Chops
	["Use {item:3735}"] = "使用{item:3735}",
	-- {spell:3398} Hot Lion Chops
	["It teaches {spell:3398}."] = "使用后学会制作{spell:3398}。",

	-- Step 79: Cook 28 Hot Lion Chops until 175
	-- {spell:3398} Hot Lion Chops
	["Cook 28 {spell:3398} until 175"] = "制作 28 份{spell:3398} 至 175",
	-- {area:287} Hillsbrad
	["{area:287}'s mountain lions drop the meat."] = "{area:287}的山狮会掉落这种肉。",

	-- Step 80: Buy 55 Hot Spices
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 55 Roast Raptors."] = "用于制作 55 份烤迅猛龙肉。",

	-- Step 81: Get 55 Raptor Fleshes
	["Get 55 Raptor Fleshes"] = "获取 55 份迅猛龙肉",

	-- Step 82: Buy Recipe: Roast Raptor · Hammon Karwn, Helenia Olden, Corporal Bluth or Vendor-Tron 1000
	-- {item:12228} Recipe: Roast Raptor · {npc:2810} Hammon Karwn · {npc:4897} Helenia Olden · {npc:734} Corporal Bluth · {npc:12245} Vendor-Tron 1000
	["Buy {item:12228} · {npc:2810}, {npc:4897}, {npc:734} or {npc:12245}"] = "购买{item:12228} · {npc:2810}、{npc:4897}、{npc:734} 或{npc:12245}",

	-- Step 83: Buy Recipe: Roast Raptor · Keena, Ogg'marr, Nerrist or Vendor-Tron 1000
	-- {item:12228} Recipe: Roast Raptor · {npc:2821} Keena · {npc:4879} Ogg'marr · {npc:1148} Nerrist · {npc:12245} Vendor-Tron 1000
	["Buy {item:12228} · {npc:2821}, {npc:4879}, {npc:1148} or {npc:12245}"] = "购买{item:12228} · {npc:2821}、{npc:4879}、{npc:1148} 或{npc:12245}",

	-- Step 84: Use Recipe: Roast Raptor
	-- {item:12228} Recipe: Roast Raptor
	["Use {item:12228}"] = "使用{item:12228}",
	-- {item:12210} Roast Raptor
	["It teaches {item:12210}."] = "使用后学会制作{item:12210}。",

	-- Step 86: Cook 55 Roast Raptors until 225
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["Cook 55 Roast Raptors until 225"] = "制作 55 份烤迅猛龙肉 至 225",
	["Stranglethorn and Arathi raptors drop the flesh."] = "荆棘谷和阿拉希高地的迅猛龙会掉落迅猛龙肉。",

	-- Step 87: Buy 83 Hot Spices
	-- {item:5527} Goblin Deviled Clams
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 28 {item:5527} and 55 Roast Raptors."] = "用于制作 28 份{item:5527} 和 55 份烤迅猛龙肉。",

	-- Step 88: Get 28 Tangy Clam Meat
	-- {item:5504} Tangy Clam Meat
	["Get 28 {item:5504}"] = "获取 28 份{item:5504}",
	-- {item:5527} Goblin Deviled Clams
	["For 28 {item:5527}."] = "用于制作 28 份{item:5527}。",

	-- Step 89: Learn Goblin Deviled Clams
	-- {spell:6500} Goblin Deviled Clams
	["Learn {spell:6500}"] = "学习{spell:6500}",

	-- Step 91: Cook 28 Goblin Deviled Clams until 175
	-- {item:5527} Goblin Deviled Clams
	["Cook 28 {item:5527} until 175"] = "制作 28 份{item:5527} 至 175",

	-- Step 99: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "获取 12 枚巨蛋",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "用于任务{quest:6610}，完成后可学会专家级{skill:185}。",

	-- Step 100: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "获取 10 份{item:7974}",

	-- Step 101: Get 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Get 20 {item:8932}"] = "获取 20 块{item:8932}",

	-- Step 102: Reach level 35
	["Reach level 35"] = "角色达到 35 级",
	-- {quest:6610} Clamlette Surprise
	["{quest:6610} asks for level 35."] = "任务{quest:6610} 要求角色达到 35 级。",

	-- Step 103: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "接取任务{quest:6610}",

	-- Step 104: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "交还任务{quest:6610}",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "交完任务后可学会专家级{skill:185}。",

	-- Step 105: Buy 227 Soothing Spices
	-- {item:3713} Soothing Spices
	["Buy 227 {item:3713}"] = "购买 227 份{item:3713}",
	-- plural, as words: Tender Wolf Steaks = {item:18045} Tender Wolf Steak · Monster Omelets = {item:12218} Monster Omelet
	["For 55 Tender Wolf Steaks and 86 Monster Omelets."] = "用于制作 55 份嫩狼肉排和 86 份怪物煎蛋卷。",

	-- Step 106: Get 55 Tender Wolf Meat
	-- {item:12208} Tender Wolf Meat
	["Get 55 {item:12208}"] = "获取 55 块{item:12208}",
	-- plural, as words: Tender Wolf Steaks = {item:18045} Tender Wolf Steak
	["For 55 Tender Wolf Steaks."] = "用于制作 55 份嫩狼肉排。",

	-- Step 107: Buy Recipe: Tender Wolf Steak · Truk Wildbeard, Innkeeper Fizzgrimble, Dirge Quikcleave or Innkeeper Zizplink
	-- {item:18046} Recipe: Tender Wolf Steak · {npc:4782} Truk Wildbeard · {npc:7733} Innkeeper Fizzgrimble · {npc:8125} Dirge Quikcleave · {npc:255894} Innkeeper Zizplink
	["Buy {item:18046} · {npc:4782}, {npc:7733}, {npc:8125} or {npc:255894}"] = "购买{item:18046} · {npc:4782}、{npc:7733}、{npc:8125} 或{npc:255894}",

	-- Step 108: Buy Recipe: Tender Wolf Steak · Innkeeper Fizzgrimble, Dirge Quikcleave or Innkeeper Zizplink
	-- {item:18046} Recipe: Tender Wolf Steak · {npc:7733} Innkeeper Fizzgrimble · {npc:8125} Dirge Quikcleave · {npc:255894} Innkeeper Zizplink
	["Buy {item:18046} · {npc:7733}, {npc:8125} or {npc:255894}"] = "购买{item:18046} · {npc:7733}、{npc:8125} 或{npc:255894}",

	-- Step 109: Use Recipe: Tender Wolf Steak
	-- {item:18046} Recipe: Tender Wolf Steak
	["Use {item:18046}"] = "使用{item:18046}",
	-- {item:18045} Tender Wolf Steak
	["It teaches {item:18045}."] = "使用后学会制作{item:18045}。",

	-- Step 111: Cook 55 Tender Wolf Steaks until 275
	-- plural, as words: Tender Wolf Steaks = {item:18045} Tender Wolf Steak
	["Cook 55 Tender Wolf Steaks until 275"] = "制作 55 份嫩狼肉排至 275",
	-- {zone:1444} Feralas · {zone:1425} Hinterlands
	["{zone:1444} and {zone:1425} wolves drop the meat."] = "{zone:1444}和{zone:1425}的狼会掉落这种肉。",

	-- Step 112: Buy 172 Soothing Spices
	-- {item:3713} Soothing Spices
	["Buy 172 {item:3713}"] = "",
	-- plural, as words: Monster Omelets = {item:12218} Monster Omelet
	["For 86 Monster Omelets."] = "用于制作 86 份怪物煎蛋卷。",

	-- Step 113: Get 86 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 86 Giant Eggs"] = "获取 86 个巨型蛋",

	-- Step 114: Buy Recipe: Monster Omelet · Malygen or Himmik
	-- {item:16110} Recipe: Monster Omelet · {npc:2803} Malygen · {npc:11187} Himmik
	["Buy {item:16110} · {npc:2803} or {npc:11187}"] = "购买{item:16110} · {npc:2803} 或{npc:11187}",

	-- Step 115: Buy Recipe: Monster Omelet · Bale or Himmik
	-- {item:16110} Recipe: Monster Omelet · {npc:2806} Bale · {npc:11187} Himmik
	["Buy {item:16110} · {npc:2806} or {npc:11187}"] = "购买{item:16110} · {npc:2806} 或{npc:11187}",

	-- Step 116: Use Recipe: Monster Omelet
	-- {item:16110} Recipe: Monster Omelet
	["Use {item:16110}"] = "使用{item:16110}",
	-- {item:12218} Monster Omelet
	["It teaches {item:12218}."] = "使用后学会制作{item:12218}。",

	-- Step 118: Cook 86 Monster Omelets until 300
	-- plural, as words: Monster Omelets = {item:12218} Monster Omelet
	["Cook 86 Monster Omelets until 300"] = "制作 86 份怪物煎蛋卷 至 300",
	-- {zone:1425} Hinterlands
	["{zone:1425} owlbeasts and rocs drop the eggs."] = "{zone:1425}的枭兽和大鹏会掉落这种蛋。",

	-- Step 119: Buy 18 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 18 {item:159}"] = "购买 18 瓶{item:159}",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups."] = "用于制作 18 份夜鳞鱼汤。",

	-- Step 120: Get 72 Raw Spotted Yellowtail
	-- {item:4603} Raw Spotted Yellowtail
	["Get 72 {item:4603}"] = "获取 72 条{item:4603}",
	-- {item:6887} Spotted Yellowtail
	["For 72 {item:6887}."] = "用于制作 72 份{item:6887}。",

	-- Step 121: Buy Recipe: Spotted Yellowtail · Gikkix
	-- {item:13939} Recipe: Spotted Yellowtail · {npc:8137} Gikkix
	["Buy {item:13939} · {npc:8137}"] = "购买{item:13939} · {npc:8137}",

	-- Step 122: Use Recipe: Spotted Yellowtail
	-- {item:13939} Recipe: Spotted Yellowtail
	["Use {item:13939}"] = "使用{item:13939}",
	-- {item:6887} Spotted Yellowtail
	["It teaches {item:6887}."] = "使用后学会制作{item:6887}。",

	-- Step 124: Cook 72 Spotted Yellowtail until 285
	-- {item:6887} Spotted Yellowtail
	["Cook 72 {item:6887} until 285"] = "制作 72 份{item:6887} 至 285",

	-- Step 126: Get 18 Raw Nightfin Snapper
	-- {item:13759} Raw Nightfin Snapper
	["Get 18 {item:13759}"] = "获取 18 条{item:13759}",

	-- Step 127: Buy Recipe: Nightfin Soup · Gikkix
	-- {item:13945} Recipe: Nightfin Soup · {npc:8137} Gikkix
	["Buy {item:13945} · {npc:8137}"] = "购买{item:13945} · {npc:8137}",

	-- Step 128: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "使用{item:13945}",
	-- {item:13931} Nightfin Soup
	["It teaches {item:13931}."] = "使用后学会制作{item:13931}。",

	-- Step 130: Cook 18 Nightfin Soups until 300
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 18 Nightfin Soups until 300"] = "制作 18 份夜鳞鱼汤 至 300",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any {skill:185} trainer of your faction teaches Apprentice {skill:185} (any character level, 1s); the arrow picks the nearest. Forever: every cook knows {object:29784}. Craft a {item:279981} from one {item:4470} (38c) with {item:4471} (1s 35c, kept in your bags), then place the kit to light a cooking fire anywhere; make a few in advance (one use every 5 minutes). The first kits also raise {skill:185} to about 5. The Camping 101: {skill:185} quest at your starting area's camp sends you to this trainer."] = "本阵营任意{skill:185}训练师都能教授初级{skill:185}（无角色等级要求，1银币）；箭头指向最近的一位。无限：每位厨师都掌握{object:29784}。用1个{item:4470}（38铜币）配合{item:4471}（1银35铜，保留在背包中）制作{item:279981}，再放置套件，即可随地点起烹饪用火；提前做几个备用（每5分钟可使用一次）。最初制作的几个套件还能将{skill:185}提高到约5点。初始地区营地的“露营基础：{skill:185}”任务会让你来找这位训练师。",
	-- ["Any {skill:185} trainer of your faction teaches Apprentice {skill:185} (character level 5); the arrow picks the nearest."] = "本阵营的任何{skill:185}训练师都能教授初级{skill:185}（角色等级5级）；箭头指向最近的训练师。",
	-- ["Any {skill:185} trainer of your faction teaches Apprentice {skill:185} (character level 5, 1s); the arrow picks the nearest. Forever: every cook knows {object:29784}. Craft a {item:279981} from one {item:4470} (38c) with {item:4471} (1s 35c, kept in your bags), then place the kit to light a cooking fire anywhere; make a few in advance (one use every 5 minutes). The first kits also raise {skill:185} to about 5. The Camping 101: {skill:185} quest at your starting area's camp sends you to this trainer."] = "本阵营任意{skill:185}训练师都能教授初级{skill:185}（角色5级，1银币）；箭头指向最近的一位。无限：每位厨师都掌握{object:29784}。用1个{item:4470}（38铜币）配合{item:4471}（1银35铜，保留在背包中）制作{item:279981}，再放置套件，即可随地点起烹饪用火；提前做几个备用（每5分钟可使用一次）。最初制作的几个套件还能将{skill:185}提高到约5点。初始地区营地的“露营 101: {skill:185}”任务会让你来找这位训练师。",
	-- ["Artisan {skill:185}"] = "专家级{skill:185}",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1454} sends you; it needs skill 225 and level 35."] = "专家级{skill:185}由{area:976}（{zone:1446}）的{npc:8125}教授。{zone:1454}的烹饪训练师会指引你前往；需要技能225和等级35级。",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1455} sends you; it needs skill 225 and level 35."] = "专家级{skill:185}由{area:976}（{zone:1446}）的{npc:8125}教授。{zone:1455}的烹饪训练师会指引你前往；需要技能225和等级35级。",
	-- ["Buy and read {item:16072} (Expert {skill:185})"] = "购买并阅读{item:16072}（高级{skill:185}）",
	-- ["Catch about 50 {item:6291} here by fishing (see the {skill:356} guide)."] = "在这里钓约50条{item:6291}（参见{skill:356}指南）。",
	-- ["Catch about 68 {item:6361} here by fishing (see the {skill:356} guide)."] = "在这里钓约68条{item:6361}（参见{skill:356}指南）。",
	-- ["Coyote (54%), {npc:833} (51%) in {zone:1436}, or wherever the arrow points"] = "{zone:1436}的山狗（54%）、{npc:833}（51%），或箭头指向的其他地点",
	-- ["Expert {skill:185}"] = "高级{skill:185}",
	-- ["Expert {skill:185} raises the cap to 225; it needs skill 125 and character level 20: it is a book, {item:16072} (1g); the arrow picks its nearest seller for your faction. Buy it and read it."] = "高级{skill:185}将上限提高到225；需要技能125、角色20级：通过书籍{item:16072}学习（1金币）；箭头会选择本阵营最近的售书商。买来阅读。",
	-- ["Expert {skill:185} raises the cap to 225; it needs skill 125 and character level 20: it is a book, {item:16072}; the arrow picks its nearest seller for your faction. Buy it and read it."] = "高级{skill:185}将上限提高到225；需要技能125和角色等级20级：它是一本书，即{item:16072}；箭头指向本阵营最近的出售者。买下并阅读。",
	-- ["Get {item:12184}"] = "获取{item:12184}",
	-- ["Get {item:12207}"] = "获取{item:12207}",
	-- ["Get {item:2672}"] = "获取{item:2672}",
	-- ["Get {item:2673}"] = "获取{item:2673}",
	-- ["Get {item:2674}"] = "获取{item:2674}",
	-- ["Get {item:2677}"] = "获取{item:2677}",
	-- ["Get {item:3173}"] = "获取{item:3173}",
	-- ["Get {item:3685}"] = "获取{item:3685}",
	-- ["Get {item:3731}"] = "获取{item:3731}",
	-- ["Get {item:5469}"] = "获取{item:5469}",
	-- ["Get {item:5470}"] = "获取{item:5470}",
	-- ["Get {item:5503}"] = "获取{item:5503}",
	-- ["Get {item:6889}"] = "获取{item:6889}",
	-- ["Get {item:769}"] = "获取{item:769}",
	-- ["Giant Eggs"] = "巨蛋",
	-- ["Giant Eggs drop from the Ironbeak owls of {zone:1448}."] = "巨蛋由{zone:1448}的铁喙猫头鹰掉落。",
	-- ["Innkeepers and food vendors sell {item:8932}; the arrow picks the nearest."] = "旅店老板和食物商人出售 {item:8932}；箭头会选择最近的一位。",
	-- ["Journeyman {skill:185}"] = "中级{skill:185}",
	-- ["Journeyman {skill:185} raises the cap to 150; it needs skill 50 and character level 10: the arrow picks the nearest {skill:185} trainer of your faction."] = "中级{skill:185}将上限提高到150；需要技能50和角色等级10级：箭头指向本阵营最近的{skill:185}训练师。",
	-- ["Journeyman {skill:185} raises the cap to 150; it needs skill 50 and character level 10: the arrow picks the nearest {skill:185} trainer of your faction; training costs 5s."] = "中级{skill:185}将上限提高到150；需要技能50和角色等级10：箭头会指向你所在阵营最近的{skill:185}训练师；训练花费5银。",
	-- ["Journeyman {skill:185} raises the cap to 150; it needs skill 50 and no character level: the arrow picks the nearest {skill:185} trainer of your faction; training costs 5s."] = "中级{skill:185}将上限提高到150；需要技能50，没有角色等级要求：箭头会指向你所在阵营最近的{skill:185}训练师；训练花费5银。",
	-- ["Prowler (86%) in {zone:1429}, or wherever the arrow points"] = "觅食的灰狼（86%），在{zone:1429}，或前往箭头指向的地点",
	-- ["The arrow picks the nearest vendor of your faction for each item."] = "箭头会为每种物品指向本阵营最近的商人。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 240 {item:3713} (3g 84s)."] = "箭头会为每件物品选择本阵营最近的商人。需要 240 个 {item:3713}（3 金 84 银）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 30 {item:2692} (12s)."] = "箭头会为每种物品选择离你最近的本阵营商人。你需要 30 个 {item:2692}（12 银）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 40 {item:159} (2s)."] = "箭头会为每件物品选择本阵营最近的商人。你需要40个{item:159}（2银）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 44 {item:2678} (90c)."] = "箭头会为每种物品选择距离最近的本阵营商人。需要44份 {item:2678}（90铜币）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 45 {item:2692} (18s)."] = "箭头会为每件物品选择本阵营最近的商人。需要 45 个 {item:2692}（18 银币）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 46 {item:2692} (18s 40c)."] = "箭头会为每种物品选择距离最近的本阵营商人。需要46份 {item:2692}（18银币40铜币）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 50 {item:2678} (1s)."] = "箭头会为每种物品选取本阵营最近的商人。你需要50个{item:2678}（1银币）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 52 {item:2678} (1s 10c)."] = "箭头会为每件物品选择本阵营最近的商人。你需要52个{item:2678}（1银10铜）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 52 {item:2692} (20s 80c)."] = "箭头会为每种物品选择离你最近的本阵营商人。你需要 52 个 {item:2692}（20 银 80 铜）。",
	-- ["The arrow picks the nearest vendor of your faction for each item. You need 52 {item:4536} (2s 75c)."] = "箭头会为每种物品选择距离最近的本阵营商人。需要52个 {item:4536}（2银币75铜币）。",
	-- ["The trainers teach it, not the book's seller."] = "这道菜由烹饪训练师教授，教材则向售书商购买。",
	-- ["Vuldren, {npc:250874} in Zephras Isle, or wherever the arrow points"] = "泽风岛的瓦尔德伦、{npc:250874}，或箭头指向的地点",
	-- ["What {item:12210} takes that the Auction House sells: 52 {item:12184}. The counts drop by what your bags, bank and mail hold."] = "{item:12210}所需材料中拍卖行有售的：52个{item:12184}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {item:12218} takes that the Auction House sells: 120 {item:12207}. The counts drop by what your bags, bank and mail hold."] = "{item:12218}所需材料中拍卖行有售的：120个{item:12207}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {item:5477} takes that the Auction House sells: 52 {item:5469}. The counts drop by what your bags, bank and mail hold."] = "{item:5477}所需材料中拍卖行有售的：52个{item:5469}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {item:5479} takes that the Auction House sells: 30 {item:5470}. The counts drop by what your bags, bank and mail hold."] = "{item:5479}所需材料中拍卖行有售的：30个{item:5470}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {item:6888} takes that the Auction House sells: 50 {item:6889}. The counts drop by what your bags, bank and mail hold."] = "{item:6888}所需材料中拍卖行有售的：50个{item:6889}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {item:6890} takes that the Auction House sells: 30 {item:3173}. The counts drop by what your bags, bank and mail hold."] = "{item:6890}所需材料中拍卖行有售的：30个{item:3173}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:2538} takes that the Auction House sells: 50 {item:2672}. The counts drop by what your bags, bank and mail hold."] = "{spell:2538}所需材料中拍卖行有售的：50个{item:2672}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:2540} takes that the Auction House sells: 50 {item:769}. The counts drop by what your bags, bank and mail hold."] = "{spell:2540}所需材料中拍卖行有售的：50个{item:769}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:2541} takes that the Auction House sells: 40 {item:2673}. The counts drop by what your bags, bank and mail hold."] = "{spell:2541}所需材料中拍卖行有售的：40个{item:2673}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:2544} takes that the Auction House sells: 44 {item:2674}. The counts drop by what your bags, bank and mail hold."] = "{spell:2544}所需材料中拍卖行有售的：44个{item:2674}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:2546} takes that the Auction House sells: 52 {item:2677}. The counts drop by what your bags, bank and mail hold."] = "{spell:2546}所需材料中拍卖行有售的：52个{item:2677}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:3376} takes that the Auction House sells: 46 {item:3685}. The counts drop by what your bags, bank and mail hold."] = "{spell:3376}所需材料中拍卖行有售的：46个{item:3685}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["What {spell:3398} takes that the Auction House sells: 45 {item:3731}. The counts drop by what your bags, bank and mail hold."] = "{spell:3398}所需材料中拍卖行有售的：45个{item:3731}。背包、银行和邮箱中已有的数量会自动扣除。",
	-- ["You need 30 {item:3173} for {item:6890} (50-80). It drops from {npc:1189} (39%) in {zone:1432}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪50–80阶段制作{item:6890}需要30份{item:3173}。{zone:1432}的{npc:1189}会掉落（39%）。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 30 {item:5470} for {item:5479} (100-130). It drops from {npc:3239} (59%), Owatanka (35%) in {zone:1413}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪100–130阶段制作{item:5479}需要30份{item:5470}。{zone:1413}的{npc:3239}（59%）和奥瓦坦卡（35%）会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 40 {item:2673} for {spell:2541} (50-90). It drops from Coyote (54%), {npc:833} (51%) in {zone:1436}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪50–90阶段制作{spell:2541}需要40份{item:2673}。{zone:1436}的山狗（54%）和{npc:833}（51%）会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 40 {item:5503} for {item:5525} (50-90). It comes in Small Barnacled Clams, which {npc:3812} (42%), {npc:3814} (42%), {npc:3944} (42%) in {zone:1439} drop: open each one. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice."] = "烹饪50–90阶段制作{item:5525}需要40份{item:5503}。{zone:1439}的{npc:3812}、{npc:3814}和{npc:3944}都会掉落小蚌壳（各42%），记得打开取肉。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。",
	-- ["You need 45 {item:3731} for {spell:3398} (130-175). It drops from {npc:2384} (42%) in {zone:1424}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪130–175阶段制作{spell:3398}需要45份{item:3731}。{zone:1424}的{npc:2384}会掉落（42%）。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 46 {item:3685} for {spell:3376} (130-175). It drops from {npc:1018} (72%), {npc:1019} (67%) in {zone:1437}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪130–175阶段制作{spell:3376}需要46个{item:3685}。{zone:1437}的{npc:1018}（72%）和{npc:1019}（67%）会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:2672} for {spell:2538} (1-50). It drops from {npc:118} (86%) in {zone:1429}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{spell:2538}需要50份{item:2672}。{zone:1429}的{npc:118}会掉落（86%）。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:2672} for {spell:2538} (1-50). It drops from {npc:1547} (72%), {npc:1548} (33%) in {zone:1420}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{spell:2538}需要50份{item:2672}。{zone:1420}的{npc:1547}（72%）和{npc:1548}（33%）会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:2672} for {spell:2538} (1-50). It drops from {npc:250873} in Zephras Isle. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{spell:2538}需要50份{item:2672}。泽风岛的{npc:250873}会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:2672} for {spell:2538} (1-50). It drops from {npc:2960} (82%), {npc:2959} (77%) in {zone:1412}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{spell:2538}需要50份{item:2672}。{zone:1412}的{npc:2960}（82%）和{npc:2959}（77%）会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:6889} for {item:6888} (1-50). It drops from {npc:1995} (58%) in {zone:1438}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{item:6888}需要50个{item:6889}。{zone:1438}的{npc:1995}会掉落（58%）。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:769} for {spell:2540} (1-50). It drops from {npc:1126} (36%), {npc:1125} (34%) in {zone:1426}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{spell:2540}需要50份{item:769}。{zone:1426}的{npc:1126}（36%）和{npc:1125}（34%）会掉落。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["You need 50 {item:769} for {spell:2540} (1-50). It drops from {npc:3099} (99%) in {zone:1411}. The arrow takes you to the best farm for your level: mobs at or below it first, then the most per minute and the nearest; it picks again as you level. The guide window shows the kills and minutes it takes there and a second choice. Or buy them at the Auction House."] = "烹饪1–50阶段制作{spell:2540}需要50份{item:769}。{zone:1411}的{npc:3099}会掉落（99%）。箭头会优先推荐等级不高于你的怪物，再按每分钟掉落量和距离挑刷怪点，升级后会重新选择。指南窗口会显示预计击杀数、耗时和一个备选地点。也可以去拍卖行购买。",
	-- ["{area:442} docks"] = "{area:442}码头",
	-- ["{area:702} docks"] = "{area:702}码头",
	-- ["{item:12210} is orange from 175 (yellow at 215, green at 235, grey at 255): about 52 crafts to 225. Cook at any fire: a town hearth or your own {object:29784}. {item:12228} costs 50s at its vendor; the arrow picks the nearest one of your faction. {zone:1417}: {npc:2810} at {area:320} (Alliance) and {npc:2821} at {area:321} (Horde) sell the recipe and {item:2692} beside the raptors. {item:17222} (any trainer from 200, 40s) is the alternative, but it takes two {item:12205} a craft and Dustwallow's spiders drop one about two kills in five."] = "{item:12210}从技能175起为橙色（215变黄，235变绿，255变灰）：约制作52次可到225。可在任意火源旁烹饪：城镇炉火或自己的{object:29784}都行。{item:12228}在对应商人处售价50银币；箭头指向本阵营最近的一位。{zone:1417}：{area:320}的{npc:2810}（联盟）和{area:321}的{npc:2821}（部落）在迅猛龙活动区旁出售食谱及{item:2692}。也可选{item:17222}（任意训练师在技能200起可教，40银币），但每次需2个{item:12205}，尘泥沼泽蜘蛛约每击杀5只掉2次。",
	-- ["{item:12210} is orange from 175 (yellow at 215, grey at 255): about 40 crafts to 215. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:12210}从175起为橙色（215变黄，255变灰）：约制作40次可到215。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:12210}: Auction House"] = "{item:12210}：拍卖行",
	-- ["{item:12210}: ingredients"] = "{item:12210}：材料",
	-- ["{item:12210}: shopping"] = "{item:12210}：购物",
	-- ["{item:12215} is orange from 215 (yellow at 240, grey at 280): about 10 crafts to 225. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:12215}从215起为橙色（240变黄，280变灰）：约制作10次可到225。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:12215} is orange from 225 (yellow at 240, grey at 280): about 15 crafts to 240. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:12215}从225起为橙色（240变黄，280变灰）：约制作15次可到240。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:12215}: ingredients"] = "{item:12215}：材料",
	-- ["{item:12215}: shopping"] = "{item:12215}：购物",
	-- ["{item:12218} is orange from 225 (yellow at 265, green at 285, grey at 305): about 120 crafts to 300. Cook at any fire: a town hearth or your own {object:29784}. {item:16110} costs 1g 20s at its vendor; the arrow picks the nearest one of your faction. {item:12218} is orange to 265 and green from 285, yet it still carries you to 300. Fishers can finish on {item:13931} ({npc:8137}, {area:977}; yellow to 310) instead; {item:13932} needs an {item:279982} on Forever."] = "{item:12218}从技能225起为橙色（265变黄，285变绿，305变灰）：约制作120次可到300。可在任意火源旁烹饪：城镇炉火或自己的{object:29784}都行。{item:16110}在对应商人处售价1金20银；箭头指向本阵营最近的一位。{item:12218}到265前为橙色，285起为绿色，但仍可用它升到300。钓鱼玩家也可最后改做{item:13931}（{area:977}的{npc:8137}出售；到310前为黄色）；无限中，{item:13932}需要{item:279982}。",
	-- ["{item:12218} is orange from 240 (yellow at 265, grey at 305): about 105 crafts to 300. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:12218}从240起为橙色（265变黄，305变灰）：约制作105次可到300。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:12218}: Auction House"] = "{item:12218}：拍卖行",
	-- ["{item:12218}: ingredients"] = "{item:12218}：材料",
	-- ["{item:12218}: shopping"] = "{item:12218}：购物",
	-- ["{item:5095} is orange from 50 (yellow at 90, grey at 130): about 68 crafts to 110. Cook at any fire: {object:29784} comes with {skill:185}. {skill:356} off the {area:442} docks catches {item:6361}."] = "{item:5095}从50起为橙色（90变黄，130变灰）：约制作68次可到110。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。在{area:442}码头{skill:356}可钓到{item:6361}。",
	-- ["{item:5095}: ingredients"] = "{item:5095}：材料",
	-- ["{item:5095}: shopping"] = "{item:5095}：购物",
	-- ["{item:5477} is orange from 50 (yellow at 90, green at 110, grey at 130): about 52 crafts to 100. Cook at any fire: a town hearth or your own {object:29784}. {item:5486} costs 4s 40c at its vendor; the arrow picks the nearest one of your faction."] = "{item:5477} 从50点起为橙色（90变黄，110变绿，130变灰）：制作约52次可到100。任意火源旁都能烹饪：城镇炉火或自己放置的 {object:29784} 均可。{item:5486} 在对应商人处售价4银币40铜币；箭头会选择最近的本阵营商人。",
	-- ["{item:5477} is orange from 50 (yellow at 90, grey at 130): about 52 crafts to 100. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:5477}从50起为橙色（90变黄，130变灰）：约制作52次可到100。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:5477}: Auction House"] = "{item:5477}：拍卖行",
	-- ["{item:5477}: ingredients"] = "{item:5477}：材料",
	-- ["{item:5477}: shopping"] = "{item:5477}：购物",
	-- ["{item:5479} is orange from 100 (yellow at 140, green at 160, grey at 180): about 30 crafts to 130. Cook at any fire: a town hearth or your own {object:29784}. {item:5488} costs 4s at its vendor; the arrow picks the nearest one of your faction. {npc:3489}, the butcher beside this vendor at the Crossroads, sells {item:3735} (18s), the recipe after Expert: buy it now."] = "{item:5479}从100起为橙色（140变黄、160变绿、180变灰），做约30次可到130。任意火源都能烹饪，包括城镇壁炉或自己的{object:29784}。{item:5488}在商人处售价4银币，箭头会指向离你最近的本阵营商人。十字路口这位商人旁边的屠夫{npc:3489}出售{item:3735}（18银币），这是学会高级烹饪后要用的食谱，现在就买。",
	-- ["{item:5479} is orange from 100 (yellow at 140, grey at 180): about 25 crafts to 125. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:5479}从100起为橙色（140变黄，180变灰）：约制作25次可到125。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:5479} is orange from 125 (yellow at 140, grey at 180): about 15 crafts to 140. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:5479}从125起为橙色（140变黄，180变灰）：约制作15次可到140。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:5479}: Auction House"] = "{item:5479}：拍卖行",
	-- ["{item:5479}: ingredients"] = "{item:5479}：材料",
	-- ["{item:5479}: shopping"] = "{item:5479}：购物",
	-- ["{item:5480} is orange from 110 (yellow at 150, grey at 190): about 15 crafts to 125. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:5480}从110起为橙色（150变黄，190变灰）：约制作15次可到125。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:5480} is orange from 125 (yellow at 150, grey at 190): about 25 crafts to 150. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:5480}从125起为橙色（150变黄，190变灰）：约制作25次可到150。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:5480}: ingredients"] = "{item:5480}：材料",
	-- ["{item:5480}: shopping"] = "{item:5480}：购物",
	-- ["{item:5525} is orange from 50 (yellow at 90, green at 110, grey at 130): about 40 crafts to 90. Cook at any fire: a town hearth or your own {object:29784}. Any {skill:185} trainer teaches it from skill 50 for 1s. The same coastal crawlers drop {item:2674} for {spell:2544} next: keep it."] = "{item:5525} 从技能 50 起为橙色（90 变黄、110 变绿、130 变灰）：约制作 40 次可升到 90。在任意火源旁烹饪即可：城镇炉火或自己的 {object:29784}。技能达到 50 后，任意 {skill:185} 训练师都可教授，费用为 1 银。同一批海岸螃蟹还会掉落下一个配方 {spell:2544} 所需的 {item:2674}：留着。",
	-- ["{item:5525}: ingredients"] = "{item:5525}：材料",
	-- ["{item:5525}: shopping"] = "{item:5525}：购物",
	-- ["{item:6290} is orange from 1 (yellow at 45, grey at 85): about 50 crafts to 50. Cook at any fire: {object:29784} comes with {skill:185}. {item:6291} is the common catch in {zone:1438}'s waters."] = "{item:6290}从1起为橙色（45变黄，85变灰）：约制作50次可到50。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。{item:6291}是{zone:1438}水域的常见渔获。",
	-- ["{item:6290}: ingredients"] = "{item:6290}：材料",
	-- ["{item:6290}: shopping"] = "{item:6290}：购物",
	-- ["{item:6316} is orange from 50 (yellow at 90, grey at 130): about 52 crafts to 100. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:6316}从50起为橙色（90变黄，130变灰）：约制作52次可到100。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:6316}: ingredients"] = "{item:6316}：材料",
	-- ["{item:6316}: shopping"] = "{item:6316}：购物",
	-- ["{item:6888} is orange from 1 (yellow at 45, green at 65, grey at 85): about 50 crafts to 50. Cook at any fire: a town hearth or your own {object:29784}. {item:6888} comes with {skill:185} (the client teaches it with the skill); {item:2678} are a cooking vendor's. The Strigid owls of {zone:1438} drop a {item:6889} more often than not, and {zone:1439}'s moonkin drop them too. Fishers can cook {item:6290} (recipe 40c) from Rut'theran's waters instead, and {npc:6286} in {area:186} gives Recipe of the Kaldorei (seven Small Spider Legs from the Webwood spiders) for {item:5472}, orange from 10 to 50."] = "{item:6888}从技能1起为橙色（45变黄，65变绿，85变灰）：约制作50次可到50。可在任意火源旁烹饪：城镇炉火或自己的{object:29784}都行。{item:6888}随{skill:185}一同掌握（客户端在学习技能时教授）；{item:2678}向烹饪商人购买。{zone:1438}的巨翼枭掉落{item:6889}的概率超过一半，{zone:1439}的枭兽也会掉落。钓鱼玩家也可改用鲁瑟兰水域钓到的鱼制作{item:6290}（食谱40铜币）；{area:186}的{npc:6286}提供“卡多雷的菜谱”（需从树林蜘蛛收集7条小蜘蛛腿），奖励{item:5472}，该配方在10-50为橙色。",
	-- ["{item:6888}: Auction House"] = "{item:6888}：拍卖行",
	-- ["{item:6888}: ingredients"] = "{item:6888}：材料",
	-- ["{item:6888}: shopping"] = "{item:6888}：购物",
	-- ["{item:6890} is orange from 50 (yellow at 80, green at 100, grey at 120): about 30 crafts to 80. Cook at any fire: a town hearth or your own {object:29784}. {item:6892} costs 2s 50c at its vendor; the arrow picks the nearest one of your faction. Black bears roam the hills of {zone:1432}."] = "{item:6890} 从50点起为橙色（80变黄，100变绿，120变灰）：制作约30次可到80。任意火源旁都能烹饪：城镇炉火或自己放置的 {object:29784} 均可。{item:6892} 在对应商人处售价2银币50铜币；箭头会选择最近的本阵营商人。黑熊在 {zone:1432} 的山丘中游荡。",
	-- ["{item:6890}: Auction House"] = "{item:6890}：拍卖行",
	-- ["{item:6890}: ingredients"] = "{item:6890}：材料",
	-- ["{item:6890}: shopping"] = "{item:6890}：购物",
	-- ["{item:724} is orange from 50 (yellow at 90, grey at 130): about 52 crafts to 100. Cook at any fire: {object:29784} comes with {skill:185}."] = "{item:724}从50起为橙色（90变黄，130变灰）：约制作52次可到100。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{item:724}: ingredients"] = "{item:724}：材料",
	-- ["{item:724}: shopping"] = "{item:724}：购物",
	-- ["{item:7974} comes from Big-mouth Clams: open each one, every clam holds one. The Muckshell crabs on the {zone:1445} coast south-west of Theramore drop a clam about seven kills in ten, so ten clams take about fifteen kills, on your way to {zone:1446}. The Steeljaw Snappers on {zone:1446}'s east coast drop them about one kill in three."] = "{item:7974} 来自巨型蚌壳：逐个打开，每个里面都有一个。{zone:1445} 海岸、塞拉摩西南的泥壳蟹约每十次击杀有七次掉落蚌壳，所以在前往 {zone:1446} 的途中，杀约十五只就能获得十个蚌壳。{zone:1446} 东海岸的钢腭钳嘴龟掉率约为三分之一。",
	-- ["{item:7974} has no drop data: buy it at the Gadgetzan Auction House, next to {npc:8125}, or open clams looted from coastal creatures."] = "{item:7974}没有掉落数据：在加基森拍卖行（{npc:8125}旁边）购买，或打开从沿海生物身上拾取的蚌壳。",
	-- ["{item:7974} has no drop data: buy it at the {object:175904} House, next to Dirge, or open clams looted from coastal creatures."] = "{item:7974}没有掉落数据：在迪尔格旁边的{object:175904}购买，或打开从海岸生物身上拾取的蚌壳。",
	-- ["{npc:1018} (72%), {npc:1019} (67%) in {zone:1437}, or wherever the arrow points"] = "{npc:1018}（72%）、{npc:1019}（67%），在{zone:1437}，或前往箭头指向的地点",
	-- ["{npc:1126} (36%), {npc:1125} (34%) in {zone:1426}, or wherever the arrow points"] = "{zone:1426} 的 {npc:1126}（36%）、{npc:1125}（34%），或箭头指向的其他地点",
	-- ["{npc:1189} (39%) in {zone:1432}, or wherever the arrow points"] = "{zone:1432} 的 {npc:1189}（39%），或箭头指向的地点。",
	-- ["{npc:1191} (31%) in {zone:1432}, or wherever the arrow points"] = "{zone:1432} 的 {npc:1191}（31%），或箭头所指的地方",
	-- ["{npc:1193} (50%) in {zone:1432}, or wherever the arrow points"] = "{npc:1193}（50%），在{zone:1432}，或前往箭头指向的地点",
	-- ["{npc:1400} (50%) in {zone:1437}, or wherever the arrow points"] = "{npc:1400}（50%），在{zone:1437}，或前往箭头指向的地点",
	-- ["{npc:1547} (72%), {npc:1548} (33%) in {zone:1420}, or wherever the arrow points"] = "{zone:1420}的{npc:1547}（72%）、{npc:1548}（33%），或箭头指向的其他地方",
	-- ["{npc:1549} (88%) in {zone:1420}, or wherever the arrow points"] = "{npc:1549}（88%），在{zone:1420}，或前往箭头指向的地点",
	-- ["{npc:1689} (38%), {npc:1127} (36%) in {zone:1426}, or wherever the arrow points"] = "{npc:1689}（38%）、{npc:1127}（36%），在{zone:1426}，或前往箭头指向的地点",
	-- ["{npc:1995} (58%) in {zone:1438}, or wherever the arrow points"] = "{zone:1438}的{npc:1995}（58%），或箭头指向的其他地方",
	-- ["{npc:2384} (42%) in {zone:1424}, or wherever the arrow points"] = "{zone:1424} 的 {npc:2384}（42%），或箭头指向的其他地点",
	-- ["{npc:2385} (56%) in {zone:1424}, or wherever the arrow points"] = "{npc:2385}（56%），在{zone:1424}，或前往箭头指向的地点",
	-- ["{npc:250873} in Zephras Isle, or wherever the arrow points"] = "泽风岛的 {npc:250873}，或箭头指向的地点。",
	-- ["{npc:2560} (38%) in {zone:1417}, or wherever the arrow points"] = "{zone:1417}的{npc:2560}（38%），或箭头指向的其他地方",
	-- ["{npc:2929} (54%) in {zone:1425}, or wherever the arrow points"] = "{zone:1425} 的 {npc:2929}（54%），或前往箭头所指的位置",
	-- ["{npc:2960} (82%), {npc:2959} (77%) in {zone:1412}, or wherever the arrow points"] = "{npc:2960}（82%）、{npc:2959}（77%），在{zone:1412}，或前往箭头指向的地点",
	-- ["{npc:3099} (99%) in {zone:1411}, or wherever the arrow points"] = "{zone:1411} 的 {npc:3099}（99%），或前往箭头所指的位置",
	-- ["{npc:3099} (99%), {npc:3100} (74%) in {zone:1411}, or wherever the arrow points"] = "{npc:3099}（99%）、{npc:3100}（74%），在{zone:1411}，或前往箭头指向的地点",
	-- ["{npc:3239} (59%), Owatanka (35%) in {zone:1413}, or wherever the arrow points"] = "{npc:3239}（59%）、奥瓦坦卡（35%），在{zone:1413}，或前往箭头指向的地点",
	-- ["{npc:3244} (33%) in {zone:1413}, or wherever the arrow points"] = "{npc:3244}（33%），在{zone:1413}，或前往箭头指向的地点",
	-- ["{npc:3246} (32%) in {zone:1413}, or wherever the arrow points"] = "{zone:1413}的{npc:3246}（32%），或箭头所指的位置",
	-- ["{npc:3812} (42%), {npc:3814} (42%), {npc:3944} (42%) in {zone:1439}, or wherever the arrow points; open each {item:5523} for its {item:5503}"] = "{zone:1439} 的 {npc:3812}（42%）、{npc:3814}（42%）、{npc:3944}（42%），或箭头指向的地点；打开每个 {item:5523}，取得其中的 {item:5503}。",
	-- ["{npc:3814} (42%), {npc:3812} (40%) in {zone:1439}, or wherever the arrow points"] = "{zone:1439} 的 {npc:3814}（42%）、{npc:3812}（40%），或前往箭头所指的位置",
	-- ["{npc:3818} (53%) in {zone:1440}, or wherever the arrow points"] = "{npc:3818}（53%），在{zone:1440}，或前往箭头指向的地点",
	-- ["{npc:4352} (52%), {npc:4351} (51%) in {zone:1445}, or wherever the arrow points"] = "{npc:4352}（52%）、{npc:4351}（51%），在{zone:1445}，或前往箭头指向的地点",
	-- ["{npc:4701} (55%), {npc:4702} (54%), {npc:4700} (40%) in {zone:1443}, or wherever the arrow points"] = "{npc:4701}（55%）、{npc:4702}（54%）、{npc:4700}（40%），在{zone:1443}，或前往箭头指向的地点",
	-- ["{npc:547} (35%), {npc:157} (34%) in {zone:1436}, or wherever the arrow points"] = "{npc:547}（35%）、{npc:157}（34%），在{zone:1436}，或前往箭头指向的地点",
	-- ["{npc:7099} (40%) in {zone:1448}, or wherever the arrow points"] = "{npc:7099}（40%），在{zone:1448}，或前往箭头指向的地点",
	-- ["{npc:830} (43%) in {zone:1436}, or wherever the arrow points"] = "{zone:1436}的{npc:830}（43%），或箭头所指的位置",
	-- ["{npc:834} (54%), {npc:833} (51%) in {zone:1436}, or wherever the arrow points"] = "{zone:1436} 的 {npc:834}（54%）、{npc:833}（51%），或箭头指向的其他地点",
	-- ["{quest:6610} asks for 12 Giant Eggs, 10 {item:7974} and 20 {item:8932}: bring all three before you go to {zone:1446}, so you make the trip once. Giant Eggs drop from the owlbeasts of {zone:1425}: {npc:2929} (54%). {item:12218} takes about 120 more after Artisan: farm them now too if you like."] = "{quest:6610} 需要 12 个巨蛋、10 个 {item:7974} 和 20 个 {item:8932}：前往 {zone:1446} 前带齐这三种材料，免得多跑一趟。巨蛋由 {zone:1425} 的枭兽掉落：{npc:2929}（54%）。学会大师级后，制作 {item:12218} 还需要约 120 个；愿意的话，现在也一并刷好。",
	-- ["{quest:6610} asks for 20 {item:8932} (check the quest log); innkeepers and food vendors sell it, and the arrow picks the nearest."] = "{quest:6610}需要20块{item:8932}（查看任务日志）；旅店老板和食物商人有售，箭头指向最近的一位。",
	-- ["{spell:2538} is orange from 1 (yellow at 45, green at 65, grey at 85): about 50 crafts to 50. Cook at any fire: a town hearth or your own {object:29784}."] = "{spell:2538} 从技能 1 起为橙色（45 变黄、65 变绿、85 变灰）：约制作 50 次可升到 50。在任意火源旁烹饪即可：城镇炉火或自己的 {object:29784}。",
	-- ["{spell:2538} is orange from 1 (yellow at 45, green at 65, grey at 85): about 50 crafts to 50. Cook at any fire: a town hearth or your own {object:29784}. The Vuldren of Zephras Isle drop {item:2672}."] = "{spell:2538} 从1点起为橙色（45变黄，65变绿，85变灰）：制作约50次可到50。任意火源旁都能烹饪：城镇炉火或自己放置的 {object:29784} 均可。泽风岛的瓦尔德伦会掉落 {item:2672}。",
	-- ["{spell:2538} is orange from 1 (yellow at 45, grey at 85): about 50 crafts to 50. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:2538}从1起为橙色（45变黄，85变灰）：约制作50次可到50。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:2538}: Auction House"] = "{spell:2538}：拍卖行",
	-- ["{spell:2538}: ingredients"] = "{spell:2538}：材料",
	-- ["{spell:2540} is orange from 1 (yellow at 45, green at 65, grey at 85): about 50 crafts to 50. Cook at any fire: a town hearth or your own {object:29784}."] = "{spell:2540} 从技能 1 起为橙色（45 变黄、65 变绿、85 变灰）：约制作 50 次可升到 50。在任意火源旁烹饪即可：城镇炉火或自己的 {object:29784}。",
	-- ["{spell:2540} is orange from 1 (yellow at 45, grey at 85): about 50 crafts to 50. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:2540}从1起为橙色（45变黄，85变灰）：约制作50次可到50。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:2540}: Auction House"] = "{spell:2540}：拍卖行",
	-- ["{spell:2540}: ingredients"] = "{spell:2540}：材料",
	-- ["{spell:2541} is orange from 50 (yellow at 90, green at 110, grey at 130): about 40 crafts to 90. Cook at any fire: a town hearth or your own {object:29784}. Any {skill:185} trainer teaches it from skill 50 for 1s. Coyotes roam the middle of {zone:1436}; {npc:235} on the farm north of {area:108} also gives {item:733} and {item:724} quests that use what you loot here."] = "{spell:2541}从技能50起为橙色（90变黄，110变绿，130变灰）：约制作40次可到90。可在任意火源旁烹饪：城镇炉火或自己的{object:29784}都行。任意{skill:185}训练师都可在技能50时以1银币教授。山狗在{zone:1436}中部游荡；{area:108}北面农场的{npc:235}还提供{item:733}和{item:724}任务，会用到这里拾取的材料。",
	-- ["{spell:2541}: Auction House"] = "{spell:2541}：拍卖行",
	-- ["{spell:2541}: ingredients"] = "{spell:2541}：材料",
	-- ["{spell:2544} is orange from 90 (yellow at 115, green at 135, grey at 155): about 44 crafts to 130. Cook at any fire: a town hearth or your own {object:29784}. Any {skill:185} trainer teaches it from skill 75 for 2s. Crawlers line the whole {zone:1436} coast. Cook it to 130, where {spell:3376} takes over."] = "{spell:2544}从技能90起为橙色（115变黄，135变绿，155变灰）：约制作44次可到130。可在任意火源旁烹饪：城镇炉火或自己的{object:29784}都行。任意{skill:185}训练师都可在技能75时以2银币教授。螃蟹分布在{zone:1436}整条海岸。做这个到130，再改做{spell:3376}。",
	-- ["{spell:2544} is orange from 90 (yellow at 115, green at 135, grey at 155): about 44 crafts to 130. Cook at any fire: a town hearth or your own {object:29784}. Any {skill:185} trainer teaches it from skill 75 for 2s. Crawlers line the whole {zone:1439} coast. Cook it to 130, where {spell:3376} takes over."] = "{spell:2544}从技能90起为橙色（115变黄，135变绿，155变灰）：约制作44次可到130。可在任意火源旁烹饪：城镇炉火或自己的{object:29784}都行。任意{skill:185}训练师都可在技能75时以2银币教授。螃蟹分布在{zone:1439}整条海岸。做这个到130，再改做{spell:3376}。",
	-- ["{spell:2544}: Auction House"] = "{spell:2544}：拍卖行",
	-- ["{spell:2544}: ingredients"] = "{spell:2544}：材料",
	-- ["{spell:2544}: shopping"] = "{spell:2544}：购物",
	-- ["{spell:2546} is orange from 80 (yellow at 120, green at 140, grey at 160): about 52 crafts to 130. Cook at any fire: a town hearth or your own {object:29784}. Any {skill:185} trainer teaches it from skill 80 for 1s 50c. Mountain boars roam all of {zone:1432}. Cook it to 130, where {spell:3376} takes over."] = "{spell:2546} 从技能 80 起为橙色（120 变黄、140 变绿、160 变灰）：约制作 52 次可升到 130。在任意火源旁烹饪即可：城镇炉火或自己的 {object:29784}。技能达到 80 后，任意 {skill:185} 训练师都可教授，费用为 1 银 50 铜。山猪遍布 {zone:1432}。制作到 130，再改用 {spell:3376}。",
	-- ["{spell:2546}: Auction House"] = "{spell:2546}：拍卖行",
	-- ["{spell:2546}: ingredients"] = "{spell:2546}：材料",
	-- ["{spell:2546}: shopping"] = "{spell:2546}：购物",
	-- ["{spell:3370} is orange from 100 (yellow at 120, grey at 160): about 26 crafts to 125. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:3370}从100起为橙色（120变黄，160变灰）：约制作26次可到125。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:3370} is yellow from 125 (yellow at 120, grey at 160): about 7 crafts to 130. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:3370}从125起为黄色（120变黄，160变灰）：约制作7次可到130。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:3370}: ingredients"] = "{spell:3370}：材料",
	-- ["{spell:3370}: shopping"] = "{spell:3370}：购物",
	-- ["{spell:3376} is orange from 130 (yellow at 170, green at 190, grey at 210): about 46 crafts to 175. Cook at any fire: a town hearth or your own {object:29784}. {item:3682} costs 16s at its vendor; the arrow picks the nearest one of your faction. The raptors of the {zone:1437} drop a {item:3685} about two kills in three. {npc:340} in {zone:1453} sells the recipe."] = "{spell:3376} 从技能130起为橙色（170变黄，190变绿，210变灰）：大约制作46次升到175。可在任意火源旁烹饪：城镇炉火或自己的 {object:29784} 都行。{item:3682} 在商人处售价16银币；箭头会选择本阵营最近的商人。{zone:1437} 的迅猛龙掉落 {item:3685} 的概率约为三分之二。{zone:1453} 的 {npc:340} 出售配方。",
	-- ["{spell:3376} is orange from 130 (yellow at 170, grey at 210): about 46 crafts to 175. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:3376}从130起为橙色（170变黄，210变灰）：约制作46次可到175。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:3376} is orange from 150 (yellow at 170, grey at 210): about 26 crafts to 175. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:3376}从150起为橙色（170变黄，210变灰）：约制作26次可到175。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:3376}: Auction House"] = "{spell:3376}：拍卖行",
	-- ["{spell:3376}: ingredients"] = "{spell:3376}：材料",
	-- ["{spell:3376}: shopping"] = "{spell:3376}：购物",
	-- ["{spell:3398} is orange from 130 (yellow at 175, green at 195, grey at 215): about 45 crafts to 175. Cook at any fire: a town hearth or your own {object:29784}. {item:3735} costs 18s at its vendor; the arrow picks the nearest one of your faction. The Feral and Hulking Mountain Lions of Hillsbrad Foothills drop {item:3731} more often than the Starving ones."] = "{spell:3398} 从技能130起为橙色（175变黄，195变绿，215变灰）：大约制作45次升到175。可在任意火源旁烹饪：城镇炉火或自己的 {object:29784} 都行。{item:3735} 在商人处售价18银币；箭头会选择本阵营最近的商人。希尔斯布莱德丘陵的野生山地狮和巨型山地狮掉落 {item:3731} 的概率高于饥饿的山地狮。",
	-- ["{spell:3398} is orange from 140 (yellow at 175, grey at 215): about 35 crafts to 175. Cook at any fire: {object:29784} comes with {skill:185}."] = "{spell:3398}从140起为橙色（175变黄，215变灰）：约制作35次可到175。任何火堆都能烹饪：学会{skill:185}即获得{object:29784}。",
	-- ["{spell:3398}: Auction House"] = "{spell:3398}：拍卖行",
	-- ["{spell:3398}: ingredients"] = "{spell:3398}：材料",
	-- ["{spell:3398}: shopping"] = "{spell:3398}：购物",
}
