-- Turkish (trTR): the guide forever/professions/cooking (forever/professions/cooking.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "{skill:185} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Get 55 Raw Brilliant Smallfish
	-- {item:6291} Raw Brilliant Smallfish
	["Get 55 {item:6291}"] = "55 {item:6291} edin",
	-- {item:6290} Brilliant Smallfish
	["For 55 {item:6290}."] = "55 {item:6290} için.",

	-- Step 3: Buy Recipe: Brilliant Smallfish · Tharynn Bouden, Catherine Leland, Nyoma, Gretta Ganter or Khara Deepwater
	-- {item:6325} Recipe: Brilliant Smallfish · {npc:66} Tharynn Bouden · {npc:5494} Catherine Leland · {npc:4265} Nyoma · {npc:8508} Gretta Ganter · {npc:1684} Khara Deepwater
	["Buy {item:6325} · {npc:66}, {npc:5494}, {npc:4265}, {npc:8508} or {npc:1684}"] = "{item:6325} satın al · {npc:66}, {npc:5494}, {npc:4265}, {npc:8508} veya {npc:1684}",

	-- Step 4: Buy Recipe: Brilliant Smallfish · Sewa Mistrunner, Lizbeth Cromwell, Harn Longcast or Martine Tramblay
	-- {item:6325} Recipe: Brilliant Smallfish · {npc:3029} Sewa Mistrunner · {npc:4574} Lizbeth Cromwell · {npc:5940} Harn Longcast · {npc:3550} Martine Tramblay
	["Buy {item:6325} · {npc:3029}, {npc:4574}, {npc:5940} or {npc:3550}"] = "{item:6325} satın al · {npc:3029}, {npc:4574}, {npc:5940} veya {npc:3550}",

	-- Step 5: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "{item:6325} kullan",
	-- {item:6290} Brilliant Smallfish
	["It teaches {item:6290}."] = "{item:6290} tarifini öğretir.",

	-- Step 6: Go to a cooking fire
	["Go to a cooking fire"] = "Bir pişirme ateşine git",
	-- {item:279981} Basic Campfire Kit
	["A {item:279981} placed from your bags counts too."] = "Çantandan kurduğun bir {item:279981} de sayılır.",

	-- Step 7: Cook 55 Brilliant Smallfish until 50
	-- {item:6290} Brilliant Smallfish
	["Cook 55 {item:6290} until 50"] = "50'ye kadar 55 {item:6290} pişir",

	-- Step 8: Get 55 Raw Longjaw Mud Snapper
	-- {item:6289} Raw Longjaw Mud Snapper
	["Get 55 {item:6289}"] = "55 {item:6289} edin",
	-- {item:4592} Longjaw Mud Snapper
	["For 55 {item:4592}."] = "55 {item:4592} için.",

	-- Step 9: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "Journeyman {skill:185} eğitimini al",

	-- Step 10: Buy Recipe: Longjaw Mud Snapper · Tharynn Bouden, Tansy Puddlefizz, Khara Deepwater, Nyoma or Nyalah Brightfire
	-- {item:6328} Recipe: Longjaw Mud Snapper · {npc:66} Tharynn Bouden · {npc:5162} Tansy Puddlefizz · {npc:1684} Khara Deepwater · {npc:4265} Nyoma · {npc:257006} Nyalah Brightfire
	["Buy {item:6328} · {npc:66}, {npc:5162}, {npc:1684}, {npc:4265} or {npc:257006}"] = "{item:6328} satın al · {npc:66}, {npc:5162}, {npc:1684}, {npc:4265} veya {npc:257006}",

	-- Step 11: Buy Recipe: Longjaw Mud Snapper · Naal Mistrunner, Lizbeth Cromwell, Harn Longcast, Killian Sanatha or Nyalah Brightfire
	-- {item:6328} Recipe: Longjaw Mud Snapper · {npc:3027} Naal Mistrunner · {npc:4574} Lizbeth Cromwell · {npc:5940} Harn Longcast · {npc:5748} Killian Sanatha · {npc:257006} Nyalah Brightfire
	["Buy {item:6328} · {npc:3027}, {npc:4574}, {npc:5940}, {npc:5748} or {npc:257006}"] = "{item:6328} satın al · {npc:3027}, {npc:4574}, {npc:5940}, {npc:5748} veya {npc:257006}",

	-- Step 12: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "{item:6328} kullan",
	-- {item:4592} Longjaw Mud Snapper
	["It teaches {item:4592}."] = "{item:4592} tarifini öğretir.",

	-- Step 14: Cook 55 Longjaw Mud Snapper until 100
	-- {item:4592} Longjaw Mud Snapper
	["Cook 55 {item:4592} until 100"] = "100'e kadar 55 {item:4592} pişir",

	-- Step 15: Get 53 Raw Bristle Whisker Catfish
	-- {item:6308} Raw Bristle Whisker Catfish
	["Get 53 {item:6308}"] = "53 {item:6308} edin",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "53 {item:4593} için.",

	-- Step 16: Buy Recipe: Bristle Whisker Catfish · Catherine Leland, Lindea Rabonne, Kilxx or Gritta Chumwater
	-- {item:6330} Recipe: Bristle Whisker Catfish · {npc:5494} Catherine Leland · {npc:2383} Lindea Rabonne · {npc:3497} Kilxx · {npc:260487} Gritta Chumwater
	["Buy {item:6330} · {npc:5494}, {npc:2383}, {npc:3497} or {npc:260487}"] = "{item:6330} satın al · {npc:5494}, {npc:2383}, {npc:3497} veya {npc:260487}",

	-- Step 17: Buy Recipe: Bristle Whisker Catfish · Naal Mistrunner, Ronald Burch, Derak Nightfall, Sewa Mistrunner, Kilxx or Gritta Chumwater
	-- {item:6330} Recipe: Bristle Whisker Catfish · {npc:3027} Naal Mistrunner · {npc:4553} Ronald Burch · {npc:2397} Derak Nightfall · {npc:3029} Sewa Mistrunner · {npc:3497} Kilxx · {npc:260487} Gritta Chumwater
	["Buy {item:6330} · {npc:3027}, {npc:4553}, {npc:2397}, {npc:3029}, {npc:3497} or {npc:260487}"] = "{item:6330} satın al · {npc:3027}, {npc:4553}, {npc:2397}, {npc:3029}, {npc:3497} veya {npc:260487}",

	-- Step 18: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "{item:6330} kullan",
	-- {item:4593} Bristle Whisker Catfish
	["It teaches {item:4593}."] = "{item:4593} tarifini öğretir.",

	-- Step 20: Cook 53 Bristle Whisker Catfish until 150
	-- {item:4593} Bristle Whisker Catfish
	["Cook 53 {item:4593} until 150"] = "150'ye kadar 53 {item:4593} pişir",

	-- Step 21: Buy 83 Hot Spices
	-- {item:2692} Hot Spices
	["Buy 83 {item:2692}"] = "83 {item:2692} satın al",
	-- {item:5527} Goblin Deviled Clams
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 28 {item:5527} and 55 Roast Raptors."] = "28 {item:5527} ve 55 Roast Raptor için.",

	-- Step 22: Get 28 Tangy Clam Meat
	-- {item:5504} Tangy Clam Meat
	["Get 28 {item:5504}"] = "28 {item:5504} edin",
	-- {item:5527} Goblin Deviled Clams
	["For 28 {item:5527}."] = "28 {item:5527} için.",

	-- Step 23: Learn Goblin Deviled Clams
	-- {spell:6500} Goblin Deviled Clams
	["Learn {spell:6500}"] = "{spell:6500} öğren",
	["The trainers teach it, not the book's seller."] = "Bunu kitabın satıcısı değil, eğitmenler öğretir.",

	-- Step 24: Buy Expert Cookbook · Shandrina
	-- {item:16072} Expert Cookbook · {npc:3955} Shandrina
	["Buy {item:16072} · {npc:3955}"] = "{item:16072} satın al · {npc:3955}",

	-- Step 25: Buy Expert Cookbook · Wulan
	-- {item:16072} Expert Cookbook · {npc:12033} Wulan
	["Buy {item:16072} · {npc:12033}"] = "{item:16072} satın al · {npc:12033}",

	-- Step 26: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "{item:16072} oku",
	-- {skill:185} Cooking
	["It teaches Expert {skill:185} from your bags."] = "Çantandan okununca Expert {skill:185} öğretir.",

	-- Step 28: Cook 28 Goblin Deviled Clams until 175
	-- {item:5527} Goblin Deviled Clams
	["Cook 28 {item:5527} until 175"] = "175'e kadar 28 {item:5527} pişir",

	-- Step 29: Get 55 Raptor Fleshes
	["Get 55 Raptor Fleshes"] = "55 Raptor Flesh edin",
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["For 55 Roast Raptors."] = "55 Roast Raptor için.",

	-- Step 30: Buy Recipe: Roast Raptor · Hammon Karwn, Helenia Olden, Corporal Bluth or Vendor-Tron 1000
	-- {item:12228} Recipe: Roast Raptor · {npc:2810} Hammon Karwn · {npc:4897} Helenia Olden · {npc:734} Corporal Bluth · {npc:12245} Vendor-Tron 1000
	["Buy {item:12228} · {npc:2810}, {npc:4897}, {npc:734} or {npc:12245}"] = "{item:12228} satın al · {npc:2810}, {npc:4897}, {npc:734} veya {npc:12245}",

	-- Step 31: Buy Recipe: Roast Raptor · Keena, Ogg'marr, Nerrist or Vendor-Tron 1000
	-- {item:12228} Recipe: Roast Raptor · {npc:2821} Keena · {npc:4879} Ogg'marr · {npc:1148} Nerrist · {npc:12245} Vendor-Tron 1000
	["Buy {item:12228} · {npc:2821}, {npc:4879}, {npc:1148} or {npc:12245}"] = "{item:12228} satın al · {npc:2821}, {npc:4879}, {npc:1148} veya {npc:12245}",

	-- Step 32: Use Recipe: Roast Raptor
	-- {item:12228} Recipe: Roast Raptor
	["Use {item:12228}"] = "{item:12228} kullan",
	-- {item:12210} Roast Raptor
	["It teaches {item:12210}."] = "{item:12210} tarifini öğretir.",

	-- Step 34: Cook 55 Roast Raptors until 225
	-- plural, as words: Roast Raptors = {item:12210} Roast Raptor
	["Cook 55 Roast Raptors until 225"] = "225'e kadar 55 Roast Raptor pişir",

	-- Step 35: Buy 18 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 18 {item:159}"] = "18 {item:159} satın al",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups."] = "18 Nightfin Soup için.",

	-- Step 36: Get 72 Raw Spotted Yellowtail
	-- {item:4603} Raw Spotted Yellowtail
	["Get 72 {item:4603}"] = "72 {item:4603} edin",
	-- {item:6887} Spotted Yellowtail
	["For 72 {item:6887}."] = "72 {item:6887} için.",

	-- Step 37: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "12 Giant Egg edin",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "Sana Artisan {skill:185} öğreten {quest:6610} görevi için.",

	-- Step 38: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "10 {item:7974} edin",

	-- Step 39: Get 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Get 20 {item:8932}"] = "20 {item:8932} edin",

	-- Step 40: Reach level 35
	["Reach level 35"] = "35. seviyeye ulaş",
	-- {quest:6610} Clamlette Surprise
	["{quest:6610} asks for level 35."] = "{quest:6610} görevi 35. seviye ister.",

	-- Step 41: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "{quest:6610} görevini al",

	-- Step 42: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "{quest:6610} görevini teslim et",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "Artisan {skill:185} öğretir.",

	-- Step 43: Buy Recipe: Spotted Yellowtail · Gikkix
	-- {item:13939} Recipe: Spotted Yellowtail · {npc:8137} Gikkix
	["Buy {item:13939} · {npc:8137}"] = "{item:13939} satın al · {npc:8137}",

	-- Step 44: Use Recipe: Spotted Yellowtail
	-- {item:13939} Recipe: Spotted Yellowtail
	["Use {item:13939}"] = "{item:13939} kullan",
	-- {item:6887} Spotted Yellowtail
	["It teaches {item:6887}."] = "{item:6887} tarifini öğretir.",

	-- Step 46: Cook 72 Spotted Yellowtail until 285
	-- {item:6887} Spotted Yellowtail
	["Cook 72 {item:6887} until 285"] = "285'e kadar 72 {item:6887} pişir",

	-- Step 47: Get 18 Raw Nightfin Snapper
	-- {item:13759} Raw Nightfin Snapper
	["Get 18 {item:13759}"] = "18 {item:13759} edin",

	-- Step 48: Buy Recipe: Nightfin Soup · Gikkix
	-- {item:13945} Recipe: Nightfin Soup · {npc:8137} Gikkix
	["Buy {item:13945} · {npc:8137}"] = "{item:13945} satın al · {npc:8137}",

	-- Step 49: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "{item:13945} kullan",
	-- {item:13931} Nightfin Soup
	["It teaches {item:13931}."] = "{item:13931} tarifini öğretir.",

	-- Step 51: Cook 18 Nightfin Soups until 300
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 18 Nightfin Soups until 300"] = "300'e kadar 18 Nightfin Soup pişir",
}
