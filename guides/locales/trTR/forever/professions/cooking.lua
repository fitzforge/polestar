-- Turkish (trTR): the guide forever/professions/cooking (forever/professions/cooking.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Choose how you get your ingredients
	["Choose how you get your ingredients"] = "Malzemelerini nasıl edineceğini seç",
	["Meat from the beasts on your route"] = "Rotandaki hayvanlardan et",
	["Cook what you kill while leveling"] = "Seviye atlarken öldürdüklerini pişir",
	["Fish you catch or buy"] = "Tuttuğun ya da satın aldığın balık",
	["Fish / Auction House"] = "Balık / Auction House",
	["You can switch later, on this step."] = "Daha sonra bu adımda değiştirebilirsin.",

	-- Step 2: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "{skill:185} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 3: Buy 55 Mild Spices
	-- {item:2678} Mild Spices
	["Buy 55 {item:2678}"] = "55 {item:2678} satın al",
	-- plural, as words: Herb Baked Eggs = {item:6888} Herb Baked Egg
	["For 55 Herb Baked Eggs."] = "55 Herb Baked Egg için.",

	-- Step 4: Get 55 Chunks of Boar Meat
	["Get 55 Chunks of Boar Meat"] = "55 Chunk of Boar Meat edin",
	-- plural, as words: Roasted Boar Meats = {spell:2540} Roasted Boar Meat
	["For 55 Roasted Boar Meats."] = "55 Roasted Boar Meat için.",

	-- Step 5: Go to a cooking fire
	["Go to a cooking fire"] = "Bir pişirme ateşine git",
	-- {item:279981} Basic Campfire Kit
	["A {item:279981} placed from your bags counts too."] = "Çantandan kurduğun bir {item:279981} de sayılır.",

	-- Step 6: Cook 55 Roasted Boar Meats until 50
	-- plural, as words: Roasted Boar Meats = {spell:2540} Roasted Boar Meat
	["Cook 55 Roasted Boar Meats until 50"] = "50'ye kadar 55 Roasted Boar Meat pişir",
	["Boars near your starting town drop the meat."] = "Başlangıç kasabanın yakınındaki yaban domuzları eti düşürür.",

	-- Step 7: Get 55 Stringy Wolf Meat
	-- {item:2672} Stringy Wolf Meat
	["Get 55 {item:2672}"] = "55 {item:2672} edin",
	-- plural, as words: Charred Wolf Meats = {spell:2538} Charred Wolf Meat
	["For 55 Charred Wolf Meats."] = "55 Charred Wolf Meat için.",

	-- Step 9: Cook 55 Charred Wolf Meats until 50
	-- plural, as words: Charred Wolf Meats = {spell:2538} Charred Wolf Meat
	["Cook 55 Charred Wolf Meats until 50"] = "50'ye kadar 55 Charred Wolf Meat pişir",
	["Tirisfal's darkhounds drop the meat."] = "Tirisfal'ın darkhound'ları eti düşürür.",

	-- Step 11: Get 55 Small Eggs
	-- plural, as words: Small Eggs = {item:6889} Small Egg
	["Get 55 Small Eggs"] = "55 Small Egg edin",

	-- Step 13: Cook 55 Herb Baked Eggs until 50
	-- plural, as words: Herb Baked Eggs = {item:6888} Herb Baked Egg
	["Cook 55 Herb Baked Eggs until 50"] = "50'ye kadar 55 Herb Baked Egg pişir",
	-- {zone:1438} Teldrassil
	["{zone:1438}'s owls drop the eggs."] = "{zone:1438}'in baykuşları yumurtaları düşürür.",

	-- Step 14: Get 55 Raw Brilliant Smallfish
	-- {item:6291} Raw Brilliant Smallfish
	["Get 55 {item:6291}"] = "55 {item:6291} edin",
	-- {item:6290} Brilliant Smallfish
	["For 55 {item:6290}."] = "55 {item:6290} için.",

	-- Step 15: Buy Recipe: Brilliant Smallfish · Tharynn Bouden, Catherine Leland, Nyoma, Gretta Ganter or Khara Deepwater
	-- {item:6325} Recipe: Brilliant Smallfish · {npc:66} Tharynn Bouden · {npc:5494} Catherine Leland · {npc:4265} Nyoma · {npc:8508} Gretta Ganter · {npc:1684} Khara Deepwater
	["Buy {item:6325} · {npc:66}, {npc:5494}, {npc:4265}, {npc:8508} or {npc:1684}"] = "{item:6325} satın al · {npc:66}, {npc:5494}, {npc:4265}, {npc:8508} veya {npc:1684}",

	-- Step 16: Buy Recipe: Brilliant Smallfish · Sewa Mistrunner, Lizbeth Cromwell, Harn Longcast or Martine Tramblay
	-- {item:6325} Recipe: Brilliant Smallfish · {npc:3029} Sewa Mistrunner · {npc:4574} Lizbeth Cromwell · {npc:5940} Harn Longcast · {npc:3550} Martine Tramblay
	["Buy {item:6325} · {npc:3029}, {npc:4574}, {npc:5940} or {npc:3550}"] = "{item:6325} satın al · {npc:3029}, {npc:4574}, {npc:5940} veya {npc:3550}",

	-- Step 17: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "{item:6325} kullan",
	-- {item:6290} Brilliant Smallfish
	["It teaches {item:6290}."] = "{item:6290} tarifini öğretir.",

	-- Step 19: Cook 55 Brilliant Smallfish until 50
	-- {item:6290} Brilliant Smallfish
	["Cook 55 {item:6290} until 50"] = "50'ye kadar 55 {item:6290} pişir",

	-- Step 20: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "Journeyman {skill:185} eğitimini al",

	-- Step 21: Buy 37 Mild Spices
	-- {item:2678} Mild Spices
	["Buy 37 {item:2678}"] = "37 {item:2678} satın al",
	-- plural, as words: Crab Cakes = {spell:2544} Crab Cake
	["For 37 Crab Cakes."] = "37 Crab Cake için.",

	-- Step 22: Buy 20 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 20 {item:2692}"] = "20 {item:2692} satın al",
	-- plural, as words: Big Bear Steaks = {spell:3397} Big Bear Steak
	["For 20 Big Bear Steaks."] = "20 Big Bear Steak için.",

	-- Step 23: Buy 55 Shiny Red Apples
	-- plural, as words: Shiny Red Apples = {item:4536} Shiny Red Apple
	["Buy 55 Shiny Red Apples"] = "55 Shiny Red Apple satın al",
	-- plural, as words: Strider Stews = {item:5477} Strider Stew
	["For 55 Strider Stews."] = "55 Strider Stew için.",

	-- Step 24: Buy 55 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 55 {item:2692}"] = "55 {item:2692} satın al",
	-- plural, as words: Crispy Lizard Tails = {item:5479} Crispy Lizard Tail
	["For 55 Crispy Lizard Tails."] = "55 Crispy Lizard Tail için.",

	-- Step 25: Get 55 Coyote Meat
	-- {item:2673} Coyote Meat
	["Get 55 {item:2673}"] = "55 {item:2673} edin",
	-- plural, as words: Coyote Steaks = {spell:2541} Coyote Steak
	["For 55 Coyote Steaks."] = "55 Coyote Steak için.",

	-- Step 26: Learn Coyote Steak
	-- {spell:2541} Coyote Steak
	["Learn {spell:2541}"] = "{spell:2541} öğren",

	-- Step 28: Cook 55 Coyote Steaks until 100
	-- plural, as words: Coyote Steaks = {spell:2541} Coyote Steak
	["Cook 55 Coyote Steaks until 100"] = "100'e kadar 55 Coyote Steak pişir",
	-- {zone:1436} Westfall
	["{zone:1436}'s coyotes drop the meat."] = "{zone:1436}'ın çakalları eti düşürür.",

	-- Step 30: Get 37 Crawler Meat
	-- {item:2674} Crawler Meat
	["Get 37 {item:2674}"] = "37 {item:2674} edin",

	-- Step 31: Learn Crab Cake
	-- {spell:2544} Crab Cake
	["Learn {spell:2544}"] = "{spell:2544} öğren",

	-- Step 33: Cook 37 Crab Cakes until 130
	-- plural, as words: Crab Cakes = {spell:2544} Crab Cake
	["Cook 37 Crab Cakes until 130"] = "130'a kadar 37 Crab Cake pişir",
	-- {zone:1436} Westfall · {zone:1439} Darkshore
	["Crawlers of the {zone:1436} and {zone:1439} coasts."] = "{zone:1436} ve {zone:1439} kıyılarındaki crawler'lar.",

	-- Step 35: Get 20 Big Bear Meat
	-- {item:3730} Big Bear Meat
	["Get 20 {item:3730}"] = "20 {item:3730} edin",

	-- Step 36: Buy Recipe: Big Bear Steak · Ulthaan or Super-Seller 680
	-- {item:3734} Recipe: Big Bear Steak · {npc:3960} Ulthaan · {npc:12246} Super-Seller 680
	["Buy {item:3734} · {npc:3960} or {npc:12246}"] = "{item:3734} satın al · {npc:3960} veya {npc:12246}",

	-- Step 37: Use Recipe: Big Bear Steak
	-- {item:3734} Recipe: Big Bear Steak
	["Use {item:3734}"] = "{item:3734} kullan",
	-- {spell:3397} Big Bear Steak
	["It teaches {spell:3397}."] = "{spell:3397} tarifini öğretir.",

	-- Step 39: Cook 20 Big Bear Steaks until 150
	-- plural, as words: Big Bear Steaks = {spell:3397} Big Bear Steak
	["Cook 20 Big Bear Steaks until 150"] = "150'ye kadar 20 Big Bear Steak pişir",
	-- {zone:1440} Ashenvale
	["{zone:1440}'s bears drop the meat."] = "{zone:1440}'in ayıları eti düşürür.",

	-- Step 41: Get 55 Strider Meat
	-- {item:5469} Strider Meat
	["Get 55 {item:5469}"] = "55 {item:5469} edin",

	-- Step 42: Buy Recipe: Strider Stew · Tari'qa
	-- {item:5486} Recipe: Strider Stew · {npc:3482} Tari'qa
	["Buy {item:5486} · {npc:3482}"] = "{item:5486} satın al · {npc:3482}",

	-- Step 43: Use Recipe: Strider Stew
	-- {item:5486} Recipe: Strider Stew
	["Use {item:5486}"] = "{item:5486} kullan",
	-- {item:5477} Strider Stew
	["It teaches {item:5477}."] = "{item:5477} tarifini öğretir.",

	-- Step 45: Cook 55 Strider Stews until 100
	-- plural, as words: Strider Stews = {item:5477} Strider Stew
	["Cook 55 Strider Stews until 100"] = "100'e kadar 55 Strider Stew pişir",
	-- {zone:1413} The Barrens
	["{zone:1413}' plainstriders drop the meat."] = "{zone:1413}'ın plainstrider'ları eti düşürür.",

	-- Step 47: Get 55 Thunder Lizard Tails
	-- plural, as words: Thunder Lizard Tails = {item:5470} Thunder Lizard Tail
	["Get 55 Thunder Lizard Tails"] = "55 Thunder Lizard Tail edin",

	-- Step 48: Buy Recipe: Crispy Lizard Tail · Tari'qa
	-- {item:5488} Recipe: Crispy Lizard Tail · {npc:3482} Tari'qa
	["Buy {item:5488} · {npc:3482}"] = "{item:5488} satın al · {npc:3482}",

	-- Step 49: Use Recipe: Crispy Lizard Tail
	-- {item:5488} Recipe: Crispy Lizard Tail
	["Use {item:5488}"] = "{item:5488} kullan",
	-- {item:5479} Crispy Lizard Tail
	["It teaches {item:5479}."] = "{item:5479} tarifini öğretir.",

	-- Step 51: Cook 55 Crispy Lizard Tails until 150
	-- plural, as words: Crispy Lizard Tails = {item:5479} Crispy Lizard Tail
	["Cook 55 Crispy Lizard Tails until 150"] = "150'ye kadar 55 Crispy Lizard Tail pişir",
	-- {zone:1413} The Barrens
	["{zone:1413}' thunder lizards drop the tails."] = "{zone:1413}'ın thunder lizard'ları kuyrukları düşürür.",

	-- Step 52: Get 55 Raw Longjaw Mud Snapper
	-- {item:6289} Raw Longjaw Mud Snapper
	["Get 55 {item:6289}"] = "55 {item:6289} edin",
	-- {item:4592} Longjaw Mud Snapper
	["For 55 {item:4592}."] = "55 {item:4592} için.",

	-- Step 53: Buy Recipe: Longjaw Mud Snapper · Tharynn Bouden, Tansy Puddlefizz, Khara Deepwater, Nyoma or Nyalah Brightfire
	-- {item:6328} Recipe: Longjaw Mud Snapper · {npc:66} Tharynn Bouden · {npc:5162} Tansy Puddlefizz · {npc:1684} Khara Deepwater · {npc:4265} Nyoma · {npc:257006} Nyalah Brightfire
	["Buy {item:6328} · {npc:66}, {npc:5162}, {npc:1684}, {npc:4265} or {npc:257006}"] = "{item:6328} satın al · {npc:66}, {npc:5162}, {npc:1684}, {npc:4265} veya {npc:257006}",

	-- Step 54: Buy Recipe: Longjaw Mud Snapper · Naal Mistrunner, Lizbeth Cromwell, Harn Longcast, Killian Sanatha or Nyalah Brightfire
	-- {item:6328} Recipe: Longjaw Mud Snapper · {npc:3027} Naal Mistrunner · {npc:4574} Lizbeth Cromwell · {npc:5940} Harn Longcast · {npc:5748} Killian Sanatha · {npc:257006} Nyalah Brightfire
	["Buy {item:6328} · {npc:3027}, {npc:4574}, {npc:5940}, {npc:5748} or {npc:257006}"] = "{item:6328} satın al · {npc:3027}, {npc:4574}, {npc:5940}, {npc:5748} veya {npc:257006}",

	-- Step 55: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "{item:6328} kullan",
	-- {item:4592} Longjaw Mud Snapper
	["It teaches {item:4592}."] = "{item:4592} tarifini öğretir.",

	-- Step 57: Cook 55 Longjaw Mud Snapper until 100
	-- {item:4592} Longjaw Mud Snapper
	["Cook 55 {item:4592} until 100"] = "100'e kadar 55 {item:4592} pişir",

	-- Step 58: Get 53 Raw Bristle Whisker Catfish
	-- {item:6308} Raw Bristle Whisker Catfish
	["Get 53 {item:6308}"] = "53 {item:6308} edin",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "53 {item:4593} için.",

	-- Step 59: Buy Recipe: Bristle Whisker Catfish · Catherine Leland, Lindea Rabonne, Kilxx or Gritta Chumwater
	-- {item:6330} Recipe: Bristle Whisker Catfish · {npc:5494} Catherine Leland · {npc:2383} Lindea Rabonne · {npc:3497} Kilxx · {npc:260487} Gritta Chumwater
	["Buy {item:6330} · {npc:5494}, {npc:2383}, {npc:3497} or {npc:260487}"] = "{item:6330} satın al · {npc:5494}, {npc:2383}, {npc:3497} veya {npc:260487}",

	-- Step 60: Buy Recipe: Bristle Whisker Catfish · Naal Mistrunner, Ronald Burch, Derak Nightfall, Sewa Mistrunner, Kilxx or Gritta Chumwater
	-- {item:6330} Recipe: Bristle Whisker Catfish · {npc:3027} Naal Mistrunner · {npc:4553} Ronald Burch · {npc:2397} Derak Nightfall · {npc:3029} Sewa Mistrunner · {npc:3497} Kilxx · {npc:260487} Gritta Chumwater
	["Buy {item:6330} · {npc:3027}, {npc:4553}, {npc:2397}, {npc:3029}, {npc:3497} or {npc:260487}"] = "{item:6330} satın al · {npc:3027}, {npc:4553}, {npc:2397}, {npc:3029}, {npc:3497} veya {npc:260487}",

	-- Step 61: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "{item:6330} kullan",
	-- {item:4593} Bristle Whisker Catfish
	["It teaches {item:4593}."] = "{item:4593} tarifini öğretir.",

	-- Step 63: Cook 53 Bristle Whisker Catfish until 150
	-- {item:4593} Bristle Whisker Catfish
	["Cook 53 {item:4593} until 150"] = "150'ye kadar 53 {item:4593} pişir",

	-- Step 64: Buy Expert Cookbook · Shandrina
	-- {item:16072} Expert Cookbook · {npc:3955} Shandrina
	["Buy {item:16072} · {npc:3955}"] = "{item:16072} satın al · {npc:3955}",

	-- Step 65: Buy Expert Cookbook · Wulan
	-- {item:16072} Expert Cookbook · {npc:12033} Wulan
	["Buy {item:16072} · {npc:12033}"] = "{item:16072} satın al · {npc:12033}",

	-- Step 66: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "{item:16072} oku",
	-- {skill:185} Cooking
	["It teaches Expert {skill:185} from your bags."] = "Çantandan okununca Expert {skill:185} öğretir.",

	-- Step 67: Buy 83 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 83 {item:2692}"] = "83 {item:2692} satın al",
	-- plural, as words: Curiously Tasty Omelets = {spell:3376} Curiously Tasty Omelet · Roast Raptors = {item:12210} Roast Raptor
	["For 28 Curiously Tasty Omelets and 55 Roast Raptors."] = "28 Curiously Tasty Omelet ve 55 Roast Raptor için.",

	-- Step 68: Buy 83 Hot Spices
	-- {spell:3398} Hot Lion Chops
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 28 {spell:3398} and 55 Roast Raptors."] = "28 {spell:3398} ve 55 Roast Raptor için.",

	-- Step 69: Get 28 Raptor Eggs
	-- plural, as words: Raptor Eggs = {item:3685} Raptor Egg
	["Get 28 Raptor Eggs"] = "28 Raptor Egg edin",
	-- plural, as words: Curiously Tasty Omelets = {spell:3376} Curiously Tasty Omelet
	["For 28 Curiously Tasty Omelets."] = "28 Curiously Tasty Omelet için.",

	-- Step 70: Buy Recipe: Curiously Tasty Omelet · Kendor Kabonka
	-- {item:3682} Recipe: Curiously Tasty Omelet · {npc:340} Kendor Kabonka
	["Buy {item:3682} · {npc:340}"] = "{item:3682} satın al · {npc:340}",

	-- Step 71: Use Recipe: Curiously Tasty Omelet
	-- {item:3682} Recipe: Curiously Tasty Omelet
	["Use {item:3682}"] = "{item:3682} kullan",
	-- {spell:3376} Curiously Tasty Omelet
	["It teaches {spell:3376}."] = "{spell:3376} tarifini öğretir.",

	-- Step 73: Cook 28 Curiously Tasty Omelets until 175
	-- plural, as words: Curiously Tasty Omelets = {spell:3376} Curiously Tasty Omelet
	["Cook 28 Curiously Tasty Omelets until 175"] = "175'e kadar 28 Curiously Tasty Omelet pişir",
	-- {zone:1437} Wetlands
	["The {zone:1437} raptors drop the eggs."] = "{zone:1437} bölgesindeki raptorlar yumurtaları düşürür.",

	-- Step 74: Buy 28 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 28 {item:2692}"] = "",
	-- {spell:3398} Hot Lion Chops
	["For 28 {spell:3398}."] = "28 {spell:3398} için.",

	-- Step 75: Get 28 Lion Meat
	-- {item:3731} Lion Meat
	["Get 28 {item:3731}"] = "28 {item:3731} edin",

	-- Step 76: Buy Recipe: Hot Lion Chops · Zargh or Vendor-Tron 1000
	-- {item:3735} Recipe: Hot Lion Chops · {npc:3489} Zargh · {npc:12245} Vendor-Tron 1000
	["Buy {item:3735} · {npc:3489} or {npc:12245}"] = "{item:3735} satın al · {npc:3489} veya {npc:12245}",

	-- Step 77: Use Recipe: Hot Lion Chops
	-- {item:3735} Recipe: Hot Lion Chops
	["Use {item:3735}"] = "{item:3735} kullan",
	-- {spell:3398} Hot Lion Chops
	["It teaches {spell:3398}."] = "{spell:3398} tarifini öğretir.",

	-- Step 79: Cook 28 Hot Lion Chops until 175
	-- {spell:3398} Hot Lion Chops
	["Cook 28 {spell:3398} until 175"] = "175'e kadar 28 {spell:3398} pişir",
	-- {area:287} Hillsbrad
	["{area:287}'s mountain lions drop the meat."] = "{area:287}'in dağ aslanları eti düşürür.",

	-- Step 80: Buy 55 Hot Spices
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 55 Roast Raptors."] = "55 Roast Raptor için.",

	-- Step 81: Get 55 Raptor Fleshes
	["Get 55 Raptor Fleshes"] = "55 Raptor Flesh edin",

	-- Step 82: Buy Recipe: Roast Raptor · Hammon Karwn, Helenia Olden, Corporal Bluth or Vendor-Tron 1000
	-- {item:12228} Recipe: Roast Raptor · {npc:2810} Hammon Karwn · {npc:4897} Helenia Olden · {npc:734} Corporal Bluth · {npc:12245} Vendor-Tron 1000
	["Buy {item:12228} · {npc:2810}, {npc:4897}, {npc:734} or {npc:12245}"] = "{item:12228} satın al · {npc:2810}, {npc:4897}, {npc:734} veya {npc:12245}",

	-- Step 83: Buy Recipe: Roast Raptor · Keena, Ogg'marr, Nerrist or Vendor-Tron 1000
	-- {item:12228} Recipe: Roast Raptor · {npc:2821} Keena · {npc:4879} Ogg'marr · {npc:1148} Nerrist · {npc:12245} Vendor-Tron 1000
	["Buy {item:12228} · {npc:2821}, {npc:4879}, {npc:1148} or {npc:12245}"] = "{item:12228} satın al · {npc:2821}, {npc:4879}, {npc:1148} veya {npc:12245}",

	-- Step 84: Use Recipe: Roast Raptor
	-- {item:12228} Recipe: Roast Raptor
	["Use {item:12228}"] = "{item:12228} kullan",
	-- {item:12210} Roast Raptor
	["It teaches {item:12210}."] = "{item:12210} tarifini öğretir.",

	-- Step 86: Cook 55 Roast Raptors until 225
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["Cook 55 Roast Raptors until 225"] = "225'e kadar 55 Roast Raptor pişir",
	["Stranglethorn and Arathi raptors drop the flesh."] = "Stranglethorn ve Arathi raptorları eti düşürür.",

	-- Step 87: Buy 83 Hot Spices
	-- {item:5527} Goblin Deviled Clams
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 28 {item:5527} and 55 Roast Raptors."] = "28 {item:5527} ve 55 Roast Raptor için.",

	-- Step 88: Get 28 Tangy Clam Meat
	-- {item:5504} Tangy Clam Meat
	["Get 28 {item:5504}"] = "28 {item:5504} edin",
	-- {item:5527} Goblin Deviled Clams
	["For 28 {item:5527}."] = "28 {item:5527} için.",

	-- Step 89: Learn Goblin Deviled Clams
	-- {spell:6500} Goblin Deviled Clams
	["Learn {spell:6500}"] = "{spell:6500} öğren",

	-- Step 91: Cook 28 Goblin Deviled Clams until 175
	-- {item:5527} Goblin Deviled Clams
	["Cook 28 {item:5527} until 175"] = "175'e kadar 28 {item:5527} pişir",

	-- Step 99: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "12 Giant Egg edin",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "Sana Artisan {skill:185} öğreten {quest:6610} görevi için.",

	-- Step 100: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "10 {item:7974} edin",

	-- Step 101: Get 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Get 20 {item:8932}"] = "20 {item:8932} edin",

	-- Step 102: Reach level 35
	["Reach level 35"] = "35. seviyeye ulaş",
	-- {quest:6610} Clamlette Surprise
	["{quest:6610} asks for level 35."] = "{quest:6610} görevi 35. seviye ister.",

	-- Step 103: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "{quest:6610} görevini al",

	-- Step 104: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "{quest:6610} görevini teslim et",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "Artisan {skill:185} öğretir.",

	-- Step 105: Buy 227 Soothing Spices
	-- {item:3713} Soothing Spices
	["Buy 227 {item:3713}"] = "227 {item:3713} satın al",
	-- plural, as words: Tender Wolf Steaks = {item:18045} Tender Wolf Steak · Monster Omelets = {item:12218} Monster Omelet
	["For 55 Tender Wolf Steaks and 86 Monster Omelets."] = "55 Tender Wolf Steak ve 86 Monster Omelet için.",

	-- Step 106: Get 55 Tender Wolf Meat
	-- {item:12208} Tender Wolf Meat
	["Get 55 {item:12208}"] = "55 {item:12208} edin",
	-- plural, as words: Tender Wolf Steaks = {item:18045} Tender Wolf Steak
	["For 55 Tender Wolf Steaks."] = "55 Tender Wolf Steak için.",

	-- Step 107: Buy Recipe: Tender Wolf Steak · Truk Wildbeard, Innkeeper Fizzgrimble, Dirge Quikcleave or Innkeeper Zizplink
	-- {item:18046} Recipe: Tender Wolf Steak · {npc:4782} Truk Wildbeard · {npc:7733} Innkeeper Fizzgrimble · {npc:8125} Dirge Quikcleave · {npc:255894} Innkeeper Zizplink
	["Buy {item:18046} · {npc:4782}, {npc:7733}, {npc:8125} or {npc:255894}"] = "{item:18046} satın al · {npc:4782}, {npc:7733}, {npc:8125} veya {npc:255894}",

	-- Step 108: Buy Recipe: Tender Wolf Steak · Innkeeper Fizzgrimble, Dirge Quikcleave or Innkeeper Zizplink
	-- {item:18046} Recipe: Tender Wolf Steak · {npc:7733} Innkeeper Fizzgrimble · {npc:8125} Dirge Quikcleave · {npc:255894} Innkeeper Zizplink
	["Buy {item:18046} · {npc:7733}, {npc:8125} or {npc:255894}"] = "{item:18046} satın al · {npc:7733}, {npc:8125} veya {npc:255894}",

	-- Step 109: Use Recipe: Tender Wolf Steak
	-- {item:18046} Recipe: Tender Wolf Steak
	["Use {item:18046}"] = "{item:18046} kullan",
	-- {item:18045} Tender Wolf Steak
	["It teaches {item:18045}."] = "{item:18045} tarifini öğretir.",

	-- Step 111: Cook 55 Tender Wolf Steaks until 275
	-- plural, as words: Tender Wolf Steaks = {item:18045} Tender Wolf Steak
	["Cook 55 Tender Wolf Steaks until 275"] = "275'e kadar 55 Tender Wolf Steak pişir",
	-- {zone:1444} Feralas · {zone:1425} Hinterlands
	["{zone:1444} and {zone:1425} wolves drop the meat."] = "{zone:1444} ve {zone:1425} bölgelerindeki kurtlar eti düşürür.",

	-- Step 112: Buy 172 Soothing Spices
	-- {item:3713} Soothing Spices
	["Buy 172 {item:3713}"] = "",
	-- plural, as words: Monster Omelets = {item:12218} Monster Omelet
	["For 86 Monster Omelets."] = "86 Monster Omelet için.",

	-- Step 113: Get 86 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 86 Giant Eggs"] = "86 Giant Egg edin",

	-- Step 114: Buy Recipe: Monster Omelet · Malygen or Himmik
	-- {item:16110} Recipe: Monster Omelet · {npc:2803} Malygen · {npc:11187} Himmik
	["Buy {item:16110} · {npc:2803} or {npc:11187}"] = "{item:16110} satın al · {npc:2803} veya {npc:11187}",

	-- Step 115: Buy Recipe: Monster Omelet · Bale or Himmik
	-- {item:16110} Recipe: Monster Omelet · {npc:2806} Bale · {npc:11187} Himmik
	["Buy {item:16110} · {npc:2806} or {npc:11187}"] = "{item:16110} satın al · {npc:2806} veya {npc:11187}",

	-- Step 116: Use Recipe: Monster Omelet
	-- {item:16110} Recipe: Monster Omelet
	["Use {item:16110}"] = "{item:16110} kullan",
	-- {item:12218} Monster Omelet
	["It teaches {item:12218}."] = "{item:12218} tarifini öğretir.",

	-- Step 118: Cook 86 Monster Omelets until 300
	-- plural, as words: Monster Omelets = {item:12218} Monster Omelet
	["Cook 86 Monster Omelets until 300"] = "300'e kadar 86 Monster Omelet pişir",
	-- {zone:1425} Hinterlands
	["{zone:1425} owlbeasts and rocs drop the eggs."] = "{zone:1425} bölgesindeki owlbeast'ler ve roc'lar yumurtaları düşürür.",

	-- Step 119: Buy 18 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 18 {item:159}"] = "18 {item:159} satın al",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups."] = "18 Nightfin Soup için.",

	-- Step 120: Get 72 Raw Spotted Yellowtail
	-- {item:4603} Raw Spotted Yellowtail
	["Get 72 {item:4603}"] = "72 {item:4603} edin",
	-- {item:6887} Spotted Yellowtail
	["For 72 {item:6887}."] = "72 {item:6887} için.",

	-- Step 121: Buy Recipe: Spotted Yellowtail · Gikkix
	-- {item:13939} Recipe: Spotted Yellowtail · {npc:8137} Gikkix
	["Buy {item:13939} · {npc:8137}"] = "{item:13939} satın al · {npc:8137}",

	-- Step 122: Use Recipe: Spotted Yellowtail
	-- {item:13939} Recipe: Spotted Yellowtail
	["Use {item:13939}"] = "{item:13939} kullan",
	-- {item:6887} Spotted Yellowtail
	["It teaches {item:6887}."] = "{item:6887} tarifini öğretir.",

	-- Step 124: Cook 72 Spotted Yellowtail until 285
	-- {item:6887} Spotted Yellowtail
	["Cook 72 {item:6887} until 285"] = "285'e kadar 72 {item:6887} pişir",

	-- Step 126: Get 18 Raw Nightfin Snapper
	-- {item:13759} Raw Nightfin Snapper
	["Get 18 {item:13759}"] = "18 {item:13759} edin",

	-- Step 127: Buy Recipe: Nightfin Soup · Gikkix
	-- {item:13945} Recipe: Nightfin Soup · {npc:8137} Gikkix
	["Buy {item:13945} · {npc:8137}"] = "{item:13945} satın al · {npc:8137}",

	-- Step 128: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "{item:13945} kullan",
	-- {item:13931} Nightfin Soup
	["It teaches {item:13931}."] = "{item:13931} tarifini öğretir.",

	-- Step 130: Cook 18 Nightfin Soups until 300
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 18 Nightfin Soups until 300"] = "300'e kadar 18 Nightfin Soup pişir",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The trainers teach it, not the book's seller."] = "Bunu kitabın satıcısı değil, eğitmenler öğretir.",
}
