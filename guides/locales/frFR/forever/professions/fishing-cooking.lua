-- French (frFR): the guide forever/professions/fishing-cooking (forever/professions/fishing-cooking.guide).
-- Written by `forge i18n guides sync frFR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in French (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in French words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "",
	["No character level needed."] = "",

	-- Step 2: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "",

	-- Step 3: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "",
	["A tool: you fish with it in your hands."] = "",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "",

	-- Step 5: Buy 1 Shiny Bauble
	-- {item:6529} Shiny Bauble
	["Buy 1 {item:6529}"] = "",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 25."] = "",

	-- Step 6: Put a Shiny Bauble on the pole
	-- {item:6529} Shiny Bauble
	["Put a {item:6529} on the pole"] = "",
	-- {skill:356} Fishing
	["+25 {skill:356} for ten minutes, so no fish get away."] = "",

	-- Step 7: Fish 50 Raw Brilliant Smallfish · Fishing: Professions tab (K by default)
	-- {item:6291} Raw Brilliant Smallfish · {skill:356} Fishing
	["Fish 50 {item:6291} · {skill:356}: Professions tab (K by default)"] = "",
	-- {item:6290} Brilliant Smallfish · {skill:356} Fishing
	["For 50 {item:6290}. {skill:356} 1 to 75 on the way."] = "",

	-- Step 8: Buy Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Buy {item:6325}"] = "",
	-- {skill:185} Cooking
	["The next {skill:185} recipe."] = "",

	-- Step 9: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "",
	["Using it teaches the recipe."] = "",

	-- Step 10: Go to a cooking fire
	["Go to a cooking fire"] = "",
	-- {skill:185} Cooking · {item:279981} Basic Campfire Kit
	["{skill:185} needs a fire or a {item:279981}."] = "",

	-- Step 11: Cook 50 Brilliant Smallfish until Cooking 50
	-- {item:6290} Brilliant Smallfish · {skill:185} Cooking
	["Cook 50 {item:6290} until {skill:185} 50"] = "",

	-- Step 13: Fish until Fishing 50 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 50 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs {skill:356} 50."] = "",

	-- Step 14: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "",
	["Needs level 10."] = "",

	-- Step 17: Fish 50 Raw Slitherskin Mackerel · Fishing: Professions tab (K by default)
	-- {item:6303} Raw Slitherskin Mackerel · {skill:356} Fishing
	["Fish 50 {item:6303} · {skill:356}: Professions tab (K by default)"] = "",
	-- {item:787} Slitherskin Mackerel
	["For 50 {item:787}."] = "",

	-- Step 18: Buy Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Buy {item:6326}"] = "",

	-- Step 19: Use Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Use {item:6326}"] = "",

	-- Step 21: Cook 50 Slitherskin Mackerel until Cooking 50
	-- {item:787} Slitherskin Mackerel · {skill:185} Cooking
	["Cook 50 {item:787} until {skill:185} 50"] = "",

	-- Step 23: Fish until Fishing 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 75 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	["{skill:356} 75 first: the next waters need it."] = "",

	-- Step 25: Fish 25 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 25 {item:6289} · {skill:356}: Professions tab (K by default)"] = "",
	-- {item:4592} Longjaw Mud Snapper
	["For 25 {item:4592}."] = "",

	-- Step 26: Buy Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Buy {item:6328}"] = "",

	-- Step 27: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "",

	-- Step 29: Cook 25 Longjaw Mud Snapper until Cooking 75
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 25 {item:4592} until {skill:185} 75"] = "",
	["Orange: a point every craft."] = "",

	-- Step 30: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "",

	-- Step 31: Fish until Fishing 130 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 130 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	["{skill:356} 130 first: the next waters need it."] = "",

	-- Step 32: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	["Read {item:16083}"] = "",
	-- {npc:2626} Old Man Heming
	["{npc:2626} sells it; it needs level 20."] = "",
	-- {item:16083} Expert Fishing - The Bass and You · {skill:356} Fishing
	["Buy and read {item:16083} (Expert {skill:356})"] = "Achetez et lisez {item:16083} ({skill:356} Expert)",

	-- Step 33: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 150."] = "",

	-- Step 35: Fish 28 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 28 {item:6289} · {skill:356}: Professions tab (K by default)"] = "",
	-- {item:4592} Longjaw Mud Snapper
	["For 28 {item:4592}."] = "",

	-- Step 38: Cook 27 Longjaw Mud Snapper until Cooking 100
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 27 {item:4592} until {skill:185} 100"] = "",

	-- Step 40: Fish 53 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 53 {item:6308} · {skill:356}: Professions tab (K by default)"] = "",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "",

	-- Step 41: Buy Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Buy {item:6330}"] = "",

	-- Step 42: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "",

	-- Step 44: Cook 52 Bristle Whisker Catfish until Cooking 150
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 52 {item:4593} until {skill:185} 150"] = "",

	-- Step 45: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "",
	-- {npc:3955} Shandrina · {npc:12033} Wulan
	["{npc:3955} and {npc:12033} sell it."] = "",
	-- {item:16072} Expert Cookbook · {skill:185} Cooking
	["Buy and read {item:16072} (Expert {skill:185})"] = "Achetez et lisez {item:16072} ({skill:185} Expert)",

	-- Step 47: Fish until Fishing 205 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 205 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	["{skill:356} 205 first: the next waters need it."] = "",

	-- Step 49: Fish 86 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 86 {item:6308} · {skill:356}: Professions tab (K by default)"] = "",
	-- {item:4593} Bristle Whisker Catfish
	["For 86 {item:4593}."] = "",

	-- Step 52: Cook 69 Bristle Whisker Catfish until Cooking 175
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 69 {item:4593} until {skill:185} 175"] = "",

	-- Step 53: Buy 4 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 4 Shiny Baubles"] = "",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 225."] = "",

	-- Step 55: Fish 53 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 53 {item:8365} · {skill:356}: Professions tab (K by default)"] = "",
	-- {spell:20916} Mithril Headed Trout
	["For 53 {spell:20916}."] = "",

	-- Step 56: Buy Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Buy {item:17062}"] = "",

	-- Step 57: Use Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Use {item:17062}"] = "",

	-- Step 59: Cook 52 Mithril Headed Trout until Cooking 225
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 52 {spell:20916} until {skill:185} 225"] = "",

	-- Step 60: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "",
	-- {npc:2929} Savage Owlbeast · {zone:1425} The Hinterlands
	["{npc:2929} (54%) in {zone:1425} drop them."] = "",

	-- Step 61: Buy 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Buy 20 {item:8932}"] = "",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "",

	-- Step 62: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "",
	-- plural, as words: Big-mouth Clams = {item:7973} Big-mouth Clam
	["Big-mouth Clams from Muckshell crabs by Theramore."] = "",

	-- Step 64: Fish until Fishing 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 225 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	["Artisan {skill:356} needs {skill:356} 225."] = "",

	-- Step 65: Reach level 35
	["Reach level 35"] = "",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "",

	-- Step 66: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "",
	["His island lies off the coast south of Theramore."] = "",

	-- Step 67: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "",
	["It bites only here, about one catch in five."] = "",

	-- Step 68: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "",

	-- Step 69: Put a Bright Bauble on the pole
	["Put a Bright Bauble on the pole"] = "",
	-- {skill:356} Fishing
	["+75 {skill:356} for ten minutes."] = "",

	-- Step 70: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "",

	-- Step 71: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "",

	-- Step 72: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "",

	-- Step 73: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "",

	-- Step 74: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "",

	-- Step 75: Fish until Fishing 255 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 255 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	["{skill:356} 255 first: the next waters need it."] = "",

	-- Step 76: Fish 86 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 86 {item:8365} · {skill:356}: Professions tab (K by default)"] = "",
	-- {spell:20916} Mithril Headed Trout
	["For 86 {spell:20916}."] = "",

	-- Step 77: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "",
	-- {skill:185} Cooking
	["Needs {skill:185} skill 225 and level 35."] = "",

	-- Step 78: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "",
	-- {skill:185} Cooking
	["Artisan {skill:185}"] = "{skill:185} (Artisan)",

	-- Step 81: Cook 69 Mithril Headed Trout until Cooking 250
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 69 {spell:20916} until {skill:185} 250"] = "",

	-- Step 82: Buy 11 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 11 {item:6530}"] = "",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 300."] = "",

	-- Step 83: Put Nightcrawlers on the pole
	-- {item:6530} Nightcrawlers
	["Put {item:6530} on the pole"] = "",
	-- {skill:356} Fishing
	["+50 {skill:356} for ten minutes, so no fish get away."] = "",

	-- Step 84: Fish 47 Raw Redgill · Fishing: Professions tab (K by default)
	-- {item:13758} Raw Redgill · {skill:356} Fishing
	["Fish 47 {item:13758} · {skill:356}: Professions tab (K by default)"] = "",
	["For 47 Filets of Redgill."] = "",

	-- Step 85: Buy Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Buy {item:13941}"] = "",

	-- Step 86: Use Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Use {item:13941}"] = "",

	-- Step 88: Cook 43 Filets of Redgill until Cooking 285
	-- {skill:185} Cooking
	["Cook 43 Filets of Redgill until {skill:185} 285"] = "",

	-- Step 90: Fish 18 Raw Nightfin Snapper · Fishing: Professions tab (K by default)
	-- {item:13759} Raw Nightfin Snapper · {skill:356} Fishing
	["Fish 18 {item:13759} · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups. {skill:356} 264 to 272 on the way."] = "",

	-- Step 92: Fish until Fishing 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 300 · {skill:356}: Professions tab (K by default)"] = "",
	-- {skill:356} Fishing · {skill:185} Cooking
	["{skill:356} 300 first: the guide ends with {skill:185}."] = "",

	-- Step 93: Buy Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Buy {item:13945}"] = "",

	-- Step 94: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "",

	-- Step 95: Buy 17 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 17 {item:159}"] = "",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 17 Nightfin Soups."] = "",

	-- Step 97: Cook 17 Nightfin Soups until Cooking 300
	-- {skill:185} Cooking
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 17 Nightfin Soups until {skill:185} 300"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1454} sends you; it needs skill 225 and level 35."] = "{skill:185} (Artisan) s'apprend auprès de {npc:8125} à {area:976} ({zone:1446}). Le maître cuisinier d'{zone:1454} vous y envoie ; requiert la compétence 225 et le niveau 35.",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1455} sends you; it needs skill 225 and level 35."] = "{skill:185} (Artisan) s'apprend auprès de {npc:8125} à {area:976} ({zone:1446}). Le maître cuisinier de {zone:1455} vous y envoie ; requiert la compétence 225 et le niveau 35.",
	-- ["Artisan {skill:356}"] = "{skill:356} (Artisan)",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1454} sends you to him; the quest needs skill 225 and level 35."] = "{skill:356} (Artisan) (plafond 300) s'obtient auprès de {npc:12919}, au {zone:1445}. Le maître de pêche d'{zone:1454} vous envoie à lui ; la quête demande la compétence 225 et le niveau 35.",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1455} sends you to him; the quest needs skill 225 and level 35."] = "{skill:356} (Artisan) (plafond 300) s'obtient auprès de {npc:12919}, au {zone:1445}. Le maître de pêche d'{zone:1455} vous envoie à lui ; la quête demande la compétence 225 et le niveau 35.",
	-- ["Expert {skill:185}"] = "{skill:185} (Expert)",
	-- ["Expert {skill:356}"] = "{skill:356} (Expert)",
	-- ["Fish along the coast of {zone:1443} ({area:598} in the north-west, or the shore west of {area:2408}) until you catch a {item:16968}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Pêchez le long de la côte de {zone:1443} ({area:598} au nord-ouest, ou le rivage à l'ouest de {area:2408}) jusqu'à prendre un {item:16968} : environ une prise sur cinq le remonte là-bas, et il ne mord nulle part ailleurs. À la compétence 225, rien ne s'échappe ici.",
	-- ["Fish along the {area:2521} in {zone:1444} (south-east of {area:2577}) until you catch a {item:16967}: about one catch in five there brings it up, and it bites nowhere else. This water loses fish below skill 300: at 225 most get away, so put {item:6532} (+75) on the pole first."] = "Pêchez le long de la {area:2521}, dans {zone:1444} (au sud-est de {area:2577}), jusqu'à prendre un {item:16967} : environ une prise sur cinq le remonte là-bas, et il ne mord nulle part ailleurs. Cette eau perd des poissons sous la compétence 300 : à 225, la plupart s'échappent, alors mettez d'abord une {item:6532} (+75) sur la canne.",
	-- ["Fish along the {area:300} (the east shore of {zone:1435}) until you catch a {item:16970}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Pêchez le long de {area:300} (le rivage est de {zone:1435}) jusqu'à prendre un {item:16970} : environ une prise sur cinq le remonte là-bas, et il ne mord nulle part ailleurs. À la compétence 225, rien ne s'échappe ici.",
	-- ["Fish along {zone:1434}'s {area:301} (the west shore) until you catch a {item:16969}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Pêchez le long de {area:301} de {zone:1434} (le rivage ouest) jusqu'à prendre un {item:16969} : environ une prise sur cinq le remonte là-bas, et il ne mord nulle part ailleurs. À la compétence 225, rien ne s'échappe ici.",
	-- ["Giant Eggs"] = "Oeufs géants",
	-- ["Innkeepers and food vendors sell {item:8932}; the arrow picks the nearest."] = "Les aubergistes et les marchands de nourriture vendent du {item:8932} ; la flèche indique le plus proche.",
	-- ["Journeyman {skill:185}"] = "{skill:185} (Compagnon)",
	-- ["Journeyman {skill:356}"] = "{skill:356} (Compagnon)",
	-- ["{item:7974} comes from Big-mouth Clams: open each one, every clam holds one. The Muckshell crabs on the {zone:1445} coast south-west of Theramore drop a clam about seven kills in ten, so ten clams take about fifteen kills, on your way to {zone:1446}. The Steeljaw Snappers on {zone:1446}'s east coast drop them about one kill in three."] = "La {item:7974} vient des Palourdes à large bouche : ouvrez-les une à une, chaque palourde en contient une. Les crabes Bourbecoque sur la côte du {zone:1445}, au sud-ouest de Theramore, laissent tomber une palourde environ sept fois sur dix, donc dix palourdes demandent une quinzaine de victimes, sur votre route vers {zone:1446}. Les Mordeuses mâchoire d'acier de la côte est de {zone:1446} en laissent tomber environ une fois sur trois.",
	-- ["{npc:12919} fishes from the shore of a small island off the east coast, south of Theramore; swim over from the coast."] = "{npc:12919} pêche depuis le rivage d'un îlot au large de la côte est, au sud de Theramore ; rejoignez-le à la nage depuis la côte.",
}
