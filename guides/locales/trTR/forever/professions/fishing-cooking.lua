-- Turkish (trTR): the guide forever/professions/fishing-cooking (forever/professions/fishing-cooking.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "{skill:185} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "{skill:356} öğren",

	-- Step 3: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "Bir {item:6256} satın al",
	["A tool: you fish with it in your hands."] = "Bir alet: balığı bu elindeyken tutarsın.",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "{item:6256}'u kuşan",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "{skill:356} için olta elinde olmalı.",

	-- Step 5: Buy 1 Shiny Bauble
	-- {item:6529} Shiny Bauble
	["Buy 1 {item:6529}"] = "1 {item:6529} satın al",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 25."] = "Buradaki bazı sularda {skill:356} 25'in altındaysa balık kaçar.",

	-- Step 6: Fish 50 Raw Brilliant Smallfish · Fishing: Professions tab (K by default)
	-- {item:6291} Raw Brilliant Smallfish · {skill:356} Fishing
	["Fish 50 {item:6291} · {skill:356}: Professions tab (K by default)"] = "50 {item:6291} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {item:6290} Brilliant Smallfish · {skill:356} Fishing
	["For 50 {item:6290}. {skill:356} 1 to 75 on the way."] = "50 {item:6290} için. Yolda {skill:356} 1'den 75'e çıkar.",

	-- Step 7: Buy Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Buy {item:6325}"] = "{item:6325} satın al",
	-- {skill:185} Cooking
	["The next {skill:185} recipe."] = "Sıradaki {skill:185} tarifi.",

	-- Step 8: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "{item:6325} kullan",
	["Using it teaches the recipe."] = "Kullanınca tarifi öğretir.",

	-- Step 9: Go to a cooking fire
	["Go to a cooking fire"] = "Bir pişirme ateşine git",
	-- {skill:185} Cooking · {item:279981} Basic Campfire Kit
	["{skill:185} needs a fire or a {item:279981}."] = "{skill:185} için bir ateş ya da {item:279981} gerekir.",

	-- Step 10: Cook 50 Brilliant Smallfish until Cooking 50
	-- {item:6290} Brilliant Smallfish · {skill:185} Cooking
	["Cook 50 {item:6290} until {skill:185} 50"] = "{skill:185} 50 olana kadar 50 {item:6290} pişir",

	-- Step 11: Fish until Fishing 50 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 50 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 50 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs {skill:356} 50."] = "Journeyman {skill:356} için {skill:356} 50 gerekir.",

	-- Step 12: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "Journeyman {skill:356} eğitimini al",
	["Needs level 10."] = "10. seviye gerekir.",

	-- Step 14: Fish 50 Raw Slitherskin Mackerel · Fishing: Professions tab (K by default)
	-- {item:6303} Raw Slitherskin Mackerel · {skill:356} Fishing
	["Fish 50 {item:6303} · {skill:356}: Professions tab (K by default)"] = "50 {item:6303} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {item:787} Slitherskin Mackerel
	["For 50 {item:787}."] = "50 {item:787} için.",

	-- Step 15: Buy Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Buy {item:6326}"] = "{item:6326} satın al",

	-- Step 16: Use Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Use {item:6326}"] = "{item:6326} kullan",

	-- Step 18: Cook 50 Slitherskin Mackerel until Cooking 50
	-- {item:787} Slitherskin Mackerel · {skill:185} Cooking
	["Cook 50 {item:787} until {skill:185} 50"] = "{skill:185} 50 olana kadar 50 {item:787} pişir",

	-- Step 19: Fish until Fishing 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 75 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 75 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	["{skill:356} 75 first: the next waters need it."] = "Önce {skill:356} 75 olsun: sıradaki sular bunu ister.",

	-- Step 21: Fish 25 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 25 {item:6289} · {skill:356}: Professions tab (K by default)"] = "25 {item:6289} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {item:4592} Longjaw Mud Snapper
	["For 25 {item:4592}."] = "25 {item:4592} için.",

	-- Step 22: Buy Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Buy {item:6328}"] = "{item:6328} satın al",

	-- Step 23: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "{item:6328} kullan",

	-- Step 25: Cook 25 Longjaw Mud Snapper until Cooking 75
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 25 {item:4592} until {skill:185} 75"] = "{skill:185} 75 olana kadar 25 {item:4592} pişir",
	["Orange: a point every craft."] = "Turuncu: her üretim bir puan verir.",

	-- Step 26: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "Journeyman {skill:185} eğitimini al",

	-- Step 27: Fish until Fishing 130 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 130 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 130 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	["{skill:356} 130 first: the next waters need it."] = "Önce {skill:356} 130 olsun: sıradaki sular bunu ister.",

	-- Step 28: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	["Read {item:16083}"] = "{item:16083} oku",
	-- {npc:2626} Old Man Heming
	["{npc:2626} sells it; it needs level 20."] = "{npc:2626} satar; 20. seviye gerekir.",
	-- {item:16083} Expert Fishing - The Bass and You · {skill:356} Fishing
	["Buy and read {item:16083} (Expert {skill:356})"] = "{item:16083} kitabını satın al ve oku (Expert {skill:356})",

	-- Step 29: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "2 Shiny Bauble satın al",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 150."] = "Buradaki bazı sularda {skill:356} 150'nin altındaysa balık kaçar.",

	-- Step 30: Fish 28 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 28 {item:6289} · {skill:356}: Professions tab (K by default)"] = "28 {item:6289} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {item:4592} Longjaw Mud Snapper
	["For 28 {item:4592}."] = "28 {item:4592} için.",

	-- Step 33: Cook 27 Longjaw Mud Snapper until Cooking 100
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 27 {item:4592} until {skill:185} 100"] = "{skill:185} 100 olana kadar 27 {item:4592} pişir",

	-- Step 34: Fish 53 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 53 {item:6308} · {skill:356}: Professions tab (K by default)"] = "53 {item:6308} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "53 {item:4593} için.",

	-- Step 35: Buy Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Buy {item:6330}"] = "{item:6330} satın al",

	-- Step 36: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "{item:6330} kullan",

	-- Step 38: Cook 52 Bristle Whisker Catfish until Cooking 150
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 52 {item:4593} until {skill:185} 150"] = "{skill:185} 150 olana kadar 52 {item:4593} pişir",

	-- Step 39: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "{item:16072} oku",
	-- {npc:3955} Shandrina · {npc:12033} Wulan
	["{npc:3955} and {npc:12033} sell it."] = "{npc:3955} ve {npc:12033} satar.",
	-- {item:16072} Expert Cookbook · {skill:185} Cooking
	["Buy and read {item:16072} (Expert {skill:185})"] = "{item:16072} satın al ve oku (Expert {skill:185})",

	-- Step 40: Fish until Fishing 205 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 205 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 205 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	["{skill:356} 205 first: the next waters need it."] = "Önce {skill:356} 205 olsun: sıradaki sular bunu ister.",

	-- Step 41: Fish 86 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 86 {item:6308} · {skill:356}: Professions tab (K by default)"] = "86 {item:6308} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {item:4593} Bristle Whisker Catfish
	["For 86 {item:4593}."] = "86 {item:4593} için.",

	-- Step 44: Cook 69 Bristle Whisker Catfish until Cooking 175
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 69 {item:4593} until {skill:185} 175"] = "{skill:185} 175 olana kadar 69 {item:4593} pişir",

	-- Step 45: Buy 4 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 4 Shiny Baubles"] = "4 Shiny Bauble satın al",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 225."] = "Buradaki bazı sularda {skill:356} 225'in altındaysa balık kaçar.",

	-- Step 46: Fish 53 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 53 {item:8365} · {skill:356}: Professions tab (K by default)"] = "53 {item:8365} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {spell:20916} Mithril Headed Trout
	["For 53 {spell:20916}."] = "53 kez {spell:20916} için.",

	-- Step 47: Buy Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Buy {item:17062}"] = "{item:17062} satın al",

	-- Step 48: Use Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Use {item:17062}"] = "{item:17062} kullan",

	-- Step 50: Cook 52 Mithril Headed Trout until Cooking 225
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 52 {spell:20916} until {skill:185} 225"] = "{skill:185} 225 olana kadar 52 {spell:20916} pişir",

	-- Step 51: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "12 Giant Egg edin",
	-- {npc:2929} Savage Owlbeast · {zone:1425} The Hinterlands
	["{npc:2929} (54%) in {zone:1425} drop them."] = "{zone:1425} bölgesindeki {npc:2929} (%54) bunları düşürür.",

	-- Step 52: Buy 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Buy 20 {item:8932}"] = "20 {item:8932} satın al",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "Sana Artisan {skill:185} öğreten {quest:6610} görevi için.",

	-- Step 53: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "10 {item:7974} edin",
	-- plural, as words: Big-mouth Clams = {item:7973} Big-mouth Clam
	["Big-mouth Clams from Muckshell crabs by Theramore."] = "Big-mouth Clam, Theramore yakınlarındaki Muckshell yengeçlerinden çıkar.",

	-- Step 54: Fish until Fishing 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 225 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 225 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	["Artisan {skill:356} needs {skill:356} 225."] = "Artisan {skill:356} için {skill:356} 225 gerekir.",

	-- Step 55: Reach level 35
	["Reach level 35"] = "35. seviyeye ulaş",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "{npc:12919}'ın görevi 35. seviye ister.",

	-- Step 56: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "{quest:6607} görevini al · {npc:12919}, {zone:1445}",
	["His island lies off the coast south of Theramore."] = "Adası Theramore'un güneyinde, kıyı açığındadır.",

	-- Step 57: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16968} tut · {zone:1443} · {skill:356}: Professions sekmesi (varsayılan K)",
	["It bites only here, about one catch in five."] = "Yalnızca burada oltaya gelir, yaklaşık beş avda bir.",

	-- Step 58: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "2 {item:6532} satın al",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "{zone:1444}'ta becerin 300'ün altındaysa balıklar kaçar.",

	-- Step 59: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16967} tut · {zone:1444} · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 60: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16969} tut · {zone:1434} · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 61: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "Bir {item:16970} tut · {zone:1435} · {skill:356}: Professions sekmesi (varsayılan K)",

	-- Step 62: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "{quest:6607} görevini teslim et · {npc:12919}, {zone:1445}",

	-- Step 63: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "Artisan {skill:356} eğitimini al",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "{npc:12919} bunu görevinden sonra öğretir.",

	-- Step 64: Fish until Fishing 255 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 255 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 255 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	["{skill:356} 255 first: the next waters need it."] = "Önce {skill:356} 255 olsun: sıradaki sular bunu ister.",

	-- Step 65: Fish 86 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 86 {item:8365} · {skill:356}: Professions tab (K by default)"] = "86 {item:8365} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {spell:20916} Mithril Headed Trout
	["For 86 {spell:20916}."] = "86 kez {spell:20916} için.",

	-- Step 66: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "{quest:6610} görevini al",
	-- {skill:185} Cooking
	["Needs {skill:185} skill 225 and level 35."] = "{skill:185} becerisi 225 ve 35. seviye gerekir.",

	-- Step 67: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "{quest:6610} görevini teslim et",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "Artisan {skill:185} öğretir.",
	-- {skill:185} Cooking
	["Artisan {skill:185}"] = "Artisan {skill:185}",

	-- Step 70: Cook 69 Mithril Headed Trout until Cooking 250
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 69 {spell:20916} until {skill:185} 250"] = "{skill:185} 250 olana kadar 69 {spell:20916} pişir",

	-- Step 71: Buy 11 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 11 {item:6530}"] = "11 {item:6530} satın al",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 300."] = "Buradaki bazı sularda {skill:356} 300'ün altındaysa balık kaçar.",

	-- Step 72: Fish 47 Raw Redgill · Fishing: Professions tab (K by default)
	-- {item:13758} Raw Redgill · {skill:356} Fishing
	["Fish 47 {item:13758} · {skill:356}: Professions tab (K by default)"] = "47 {item:13758} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	["For 47 Filets of Redgill."] = "47 Filet of Redgill için.",

	-- Step 73: Buy Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Buy {item:13941}"] = "{item:13941} satın al",

	-- Step 74: Use Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Use {item:13941}"] = "{item:13941} kullan",

	-- Step 76: Cook 43 Filets of Redgill until Cooking 285
	-- {skill:185} Cooking
	["Cook 43 Filets of Redgill until {skill:185} 285"] = "{skill:185} 285 olana kadar 43 Filet of Redgill pişir",

	-- Step 77: Fish 18 Raw Nightfin Snapper · Fishing: Professions tab (K by default)
	-- {item:13759} Raw Nightfin Snapper · {skill:356} Fishing
	["Fish 18 {item:13759} · {skill:356}: Professions tab (K by default)"] = "18 {item:13759} tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups. {skill:356} 264 to 272 on the way."] = "18 Nightfin Soup için. Yolda {skill:356} 264'ten 272'ye çıkar.",

	-- Step 78: Fish until Fishing 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 300 · {skill:356}: Professions tab (K by default)"] = "{skill:356} 300 olana kadar balık tut · {skill:356}: Professions sekmesi (varsayılan K)",
	-- {skill:356} Fishing · {skill:185} Cooking
	["{skill:356} 300 first: the guide ends with {skill:185}."] = "Önce {skill:356} 300 olsun: rehber {skill:185} ile biter.",

	-- Step 79: Buy Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Buy {item:13945}"] = "{item:13945} satın al",

	-- Step 80: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "{item:13945} kullan",

	-- Step 81: Buy 17 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 17 {item:159}"] = "17 {item:159} satın al",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 17 Nightfin Soups."] = "17 Nightfin Soup için.",

	-- Step 83: Cook 17 Nightfin Soups until Cooking 300
	-- {skill:185} Cooking
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 17 Nightfin Soups until {skill:185} 300"] = "{skill:185} 300 olana kadar 17 Nightfin Soup pişir",
}
