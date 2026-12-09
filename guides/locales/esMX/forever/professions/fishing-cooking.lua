-- Spanish (Latin America) (esMX): the guide forever/professions/fishing-cooking (forever/professions/fishing-cooking.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "Aprende {skill:185}",
	["No character level needed."] = "No hace falta nivel de personaje.",

	-- Step 2: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "Aprende {skill:356}",

	-- Step 3: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "Compra un {item:6256}",
	["A tool: you fish with it in your hands."] = "Una herramienta: pescas con ella en las manos.",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "Equípate {item:6256}",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "{skill:356} necesita la caña en tus manos.",

	-- Step 5: Buy 1 Shiny Bauble
	-- {item:6529} Shiny Bauble
	["Buy 1 {item:6529}"] = "Compra 1 {item:6529}",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 25."] = "En algunas aguas de aquí los peces se escapan por debajo de {skill:356} 25.",

	-- Step 6: Fish 50 Raw Brilliant Smallfish · Fishing: Professions tab (K by default)
	-- {item:6291} Raw Brilliant Smallfish · {skill:356} Fishing
	["Fish 50 {item:6291} · {skill:356}: Professions tab (K by default)"] = "Pesca 50 {item:6291} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {item:6290} Brilliant Smallfish · {skill:356} Fishing
	["For 50 {item:6290}. {skill:356} 1 to 75 on the way."] = "Para 50 {item:6290}. {skill:356} de 1 a 75 de camino.",

	-- Step 7: Buy Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Buy {item:6325}"] = "Compra {item:6325}",
	-- {skill:185} Cooking
	["The next {skill:185} recipe."] = "La siguiente receta de {skill:185}.",

	-- Step 8: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "Usa {item:6325}",
	["Using it teaches the recipe."] = "Usarlo enseña la receta.",

	-- Step 9: Go to a cooking fire
	["Go to a cooking fire"] = "Ve a un fuego de cocina",
	-- {skill:185} Cooking · {item:279981} Basic Campfire Kit
	["{skill:185} needs a fire or a {item:279981}."] = "{skill:185} necesita un fuego o un {item:279981}.",

	-- Step 10: Cook 50 Brilliant Smallfish until Cooking 50
	-- {item:6290} Brilliant Smallfish · {skill:185} Cooking
	["Cook 50 {item:6290} until {skill:185} 50"] = "Cocina 50 {item:6290} hasta {skill:185} 50",

	-- Step 11: Fish until Fishing 50 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 50 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 50 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs {skill:356} 50."] = "{skill:356} de oficial requiere {skill:356} 50.",

	-- Step 12: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "Entrena {skill:356} de oficial",
	["Needs level 10."] = "Requiere nivel 10.",

	-- Step 14: Fish 50 Raw Slitherskin Mackerel · Fishing: Professions tab (K by default)
	-- {item:6303} Raw Slitherskin Mackerel · {skill:356} Fishing
	["Fish 50 {item:6303} · {skill:356}: Professions tab (K by default)"] = "Pesca 50 {item:6303} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {item:787} Slitherskin Mackerel
	["For 50 {item:787}."] = "Para 50 {item:787}.",

	-- Step 15: Buy Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Buy {item:6326}"] = "Compra {item:6326}",

	-- Step 16: Use Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Use {item:6326}"] = "Usa {item:6326}",

	-- Step 18: Cook 50 Slitherskin Mackerel until Cooking 50
	-- {item:787} Slitherskin Mackerel · {skill:185} Cooking
	["Cook 50 {item:787} until {skill:185} 50"] = "Cocina 50 {item:787} hasta {skill:185} 50",

	-- Step 19: Fish until Fishing 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 75 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 75 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	["{skill:356} 75 first: the next waters need it."] = "Primero {skill:356} 75: las siguientes aguas lo necesitan.",

	-- Step 21: Fish 25 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 25 {item:6289} · {skill:356}: Professions tab (K by default)"] = "Pesca 25 {item:6289} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {item:4592} Longjaw Mud Snapper
	["For 25 {item:4592}."] = "Para 25 {item:4592}.",

	-- Step 22: Buy Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Buy {item:6328}"] = "Compra {item:6328}",

	-- Step 23: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "Usa {item:6328}",

	-- Step 25: Cook 25 Longjaw Mud Snapper until Cooking 75
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 25 {item:4592} until {skill:185} 75"] = "Cocina 25 {item:4592} hasta {skill:185} 75",
	["Orange: a point every craft."] = "Naranja: un punto en cada fabricación.",

	-- Step 26: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "Entrena {skill:185} de oficial",

	-- Step 27: Fish until Fishing 130 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 130 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 130 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	["{skill:356} 130 first: the next waters need it."] = "Primero {skill:356} 130: las siguientes aguas lo necesitan.",

	-- Step 28: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	["Read {item:16083}"] = "Lee {item:16083}",
	-- {npc:2626} Old Man Heming
	["{npc:2626} sells it; it needs level 20."] = "Lo vende {npc:2626}; requiere nivel 20.",
	-- {item:16083} Expert Fishing - The Bass and You · {skill:356} Fishing
	["Buy and read {item:16083} (Expert {skill:356})"] = "Compra y lee {item:16083} (Experto de {skill:356})",

	-- Step 29: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "Compra 2 adornos lustrosos",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 150."] = "En algunas aguas de aquí los peces se escapan por debajo de {skill:356} 150.",

	-- Step 30: Fish 28 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 28 {item:6289} · {skill:356}: Professions tab (K by default)"] = "Pesca 28 {item:6289} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {item:4592} Longjaw Mud Snapper
	["For 28 {item:4592}."] = "Para 28 {item:4592}.",

	-- Step 33: Cook 27 Longjaw Mud Snapper until Cooking 100
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 27 {item:4592} until {skill:185} 100"] = "Cocina 27 {item:4592} hasta {skill:185} 100",

	-- Step 34: Fish 53 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 53 {item:6308} · {skill:356}: Professions tab (K by default)"] = "Pesca 53 {item:6308} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "Para 53 {item:4593}.",

	-- Step 35: Buy Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Buy {item:6330}"] = "Compra {item:6330}",

	-- Step 36: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "Usa {item:6330}",

	-- Step 38: Cook 52 Bristle Whisker Catfish until Cooking 150
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 52 {item:4593} until {skill:185} 150"] = "Cocina 52 {item:4593} hasta {skill:185} 150",

	-- Step 39: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "Lee {item:16072}",
	-- {npc:3955} Shandrina · {npc:12033} Wulan
	["{npc:3955} and {npc:12033} sell it."] = "Lo venden {npc:3955} y {npc:12033}.",
	-- {item:16072} Expert Cookbook · {skill:185} Cooking
	["Buy and read {item:16072} (Expert {skill:185})"] = "Compra y lee {item:16072} (Experto de {skill:185})",

	-- Step 40: Fish until Fishing 205 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 205 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 205 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	["{skill:356} 205 first: the next waters need it."] = "Primero {skill:356} 205: las siguientes aguas lo necesitan.",

	-- Step 41: Fish 86 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 86 {item:6308} · {skill:356}: Professions tab (K by default)"] = "Pesca 86 {item:6308} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {item:4593} Bristle Whisker Catfish
	["For 86 {item:4593}."] = "Para 86 {item:4593}.",

	-- Step 44: Cook 69 Bristle Whisker Catfish until Cooking 175
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 69 {item:4593} until {skill:185} 175"] = "Cocina 69 {item:4593} hasta {skill:185} 175",

	-- Step 45: Buy 4 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 4 Shiny Baubles"] = "Compra 4 adornos lustrosos",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 225."] = "En algunas aguas de aquí los peces se escapan por debajo de {skill:356} 225.",

	-- Step 46: Fish 53 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 53 {item:8365} · {skill:356}: Professions tab (K by default)"] = "Pesca 53 {item:8365} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {spell:20916} Mithril Headed Trout
	["For 53 {spell:20916}."] = "Para 53 {spell:20916}.",

	-- Step 47: Buy Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Buy {item:17062}"] = "Compra {item:17062}",

	-- Step 48: Use Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Use {item:17062}"] = "Usa {item:17062}",

	-- Step 50: Cook 52 Mithril Headed Trout until Cooking 225
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 52 {spell:20916} until {skill:185} 225"] = "Cocina 52 {spell:20916} hasta {skill:185} 225",

	-- Step 51: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "Consigue 12 huevos gigantes",
	-- {npc:2929} Savage Owlbeast · {zone:1425} The Hinterlands
	["{npc:2929} (54%) in {zone:1425} drop them."] = "Los {npc:2929} (54%) de {zone:1425} los sueltan.",

	-- Step 52: Buy 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Buy 20 {item:8932}"] = "Compra 20 {item:8932}",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "Para {quest:6610}, que enseña {skill:185} de artesano.",

	-- Step 53: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "Consigue 10 {item:7974}",
	-- plural, as words: Big-mouth Clams = {item:7973} Big-mouth Clam
	["Big-mouth Clams from Muckshell crabs by Theramore."] = "Almejas de boca grande de los cangrejos Muckshell junto a Theramore.",

	-- Step 54: Fish until Fishing 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 225 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 225 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	["Artisan {skill:356} needs {skill:356} 225."] = "{skill:356} de artesano requiere {skill:356} 225.",

	-- Step 55: Reach level 35
	["Reach level 35"] = "Llega a nivel 35",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "La misión de {npc:12919} requiere nivel 35.",

	-- Step 56: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "Acepta {quest:6607} · {npc:12919}, {zone:1445}",
	["His island lies off the coast south of Theramore."] = "Su isla está frente a la costa, al sur de Theramore.",

	-- Step 57: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "Pesca un {item:16968} · {zone:1443} · {skill:356}: pestaña de Profesiones (K por defecto)",
	["It bites only here, about one catch in five."] = "Solo pica aquí, más o menos una captura de cada cinco.",

	-- Step 58: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "Compra 2 {item:6532}",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "En {zone:1444} los peces se escapan por debajo de 300.",

	-- Step 59: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "Pesca un {item:16967} · {zone:1444} · {skill:356}: pestaña de Profesiones (K por defecto)",

	-- Step 60: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "Pesca un {item:16969} · {zone:1434} · {skill:356}: pestaña de Profesiones (K por defecto)",

	-- Step 61: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "Pesca un {item:16970} · {zone:1435} · {skill:356}: pestaña de Profesiones (K por defecto)",

	-- Step 62: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "Entrega {quest:6607} · {npc:12919}, {zone:1445}",

	-- Step 63: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "Entrena {skill:356} de artesano",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "{npc:12919} la enseña después de su misión.",

	-- Step 64: Fish until Fishing 255 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 255 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 255 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	["{skill:356} 255 first: the next waters need it."] = "Primero {skill:356} 255: las siguientes aguas lo necesitan.",

	-- Step 65: Fish 86 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 86 {item:8365} · {skill:356}: Professions tab (K by default)"] = "Pesca 86 {item:8365} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {spell:20916} Mithril Headed Trout
	["For 86 {spell:20916}."] = "Para 86 {spell:20916}.",

	-- Step 66: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "Acepta {quest:6610}",
	-- {skill:185} Cooking
	["Needs {skill:185} skill 225 and level 35."] = "Requiere {skill:185} 225 y nivel 35.",

	-- Step 67: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "Entrega {quest:6610}",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "Enseña {skill:185} de artesano.",
	-- {skill:185} Cooking
	["Artisan {skill:185}"] = "Artesano de {skill:185}",

	-- Step 70: Cook 69 Mithril Headed Trout until Cooking 250
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 69 {spell:20916} until {skill:185} 250"] = "Cocina 69 {spell:20916} hasta {skill:185} 250",

	-- Step 71: Buy 11 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 11 {item:6530}"] = "Compra 11 {item:6530}",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 300."] = "En algunas aguas de aquí los peces se escapan por debajo de {skill:356} 300.",

	-- Step 72: Fish 47 Raw Redgill · Fishing: Professions tab (K by default)
	-- {item:13758} Raw Redgill · {skill:356} Fishing
	["Fish 47 {item:13758} · {skill:356}: Professions tab (K by default)"] = "Pesca 47 {item:13758} · {skill:356}: pestaña de Profesiones (K por defecto)",
	["For 47 Filets of Redgill."] = "Para 47 filetes de branquirrojo.",

	-- Step 73: Buy Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Buy {item:13941}"] = "Compra {item:13941}",

	-- Step 74: Use Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Use {item:13941}"] = "Usa {item:13941}",

	-- Step 76: Cook 43 Filets of Redgill until Cooking 285
	-- {skill:185} Cooking
	["Cook 43 Filets of Redgill until {skill:185} 285"] = "Cocina 43 filetes de branquirrojo hasta {skill:185} 285",

	-- Step 77: Fish 18 Raw Nightfin Snapper · Fishing: Professions tab (K by default)
	-- {item:13759} Raw Nightfin Snapper · {skill:356} Fishing
	["Fish 18 {item:13759} · {skill:356}: Professions tab (K by default)"] = "Pesca 18 {item:13759} · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups. {skill:356} 264 to 272 on the way."] = "Para 18 sopas de pargo nocturno. {skill:356} de 264 a 272 de camino.",

	-- Step 78: Fish until Fishing 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 300 · {skill:356}: Professions tab (K by default)"] = "Pesca hasta {skill:356} 300 · {skill:356}: pestaña de Profesiones (K por defecto)",
	-- {skill:356} Fishing · {skill:185} Cooking
	["{skill:356} 300 first: the guide ends with {skill:185}."] = "Primero {skill:356} 300: la guía termina con {skill:185}.",

	-- Step 79: Buy Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Buy {item:13945}"] = "Compra {item:13945}",

	-- Step 80: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "Usa {item:13945}",

	-- Step 81: Buy 17 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 17 {item:159}"] = "Compra 17 {item:159}",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 17 Nightfin Soups."] = "Para 17 sopas de pargo nocturno.",

	-- Step 83: Cook 17 Nightfin Soups until Cooking 300
	-- {skill:185} Cooking
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 17 Nightfin Soups until {skill:185} 300"] = "Cocina 17 sopas de pargo nocturno hasta {skill:185} 300",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1454} sends you; it needs skill 225 and level 35."] = "Artesano de {skill:185} se obtiene de {npc:8125} en {area:976} ({zone:1446}). El instructor de cocina de {zone:1454} te envía; requiere habilidad 225 y nivel 35.",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1455} sends you; it needs skill 225 and level 35."] = "Artesano de {skill:185} se obtiene de {npc:8125} en {area:976} ({zone:1446}). El instructor de cocina de {zone:1455} te envía; requiere habilidad 225 y nivel 35.",
	-- ["Artisan {skill:356}"] = "Artesano de {skill:356}",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1454} sends you to him; the quest needs skill 225 and level 35."] = "Artesano de {skill:356} (límite 300) lo da {npc:12919} en {zone:1445}. El instructor de pesca de {zone:1454} te envía con él; la misión requiere habilidad 225 y nivel 35.",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1455} sends you to him; the quest needs skill 225 and level 35."] = "Artesano de {skill:356} (límite 300) lo da {npc:12919} en {zone:1445}. El instructor de pesca de {zone:1455} te envía con él; la misión requiere habilidad 225 y nivel 35.",
	-- ["Expert {skill:185}"] = "Experto de {skill:185}",
	-- ["Expert {skill:356}"] = "Experto de {skill:356}",
	-- ["Fish along the coast of {zone:1443} ({area:598} in the north-west, or the shore west of {area:2408}) until you catch a {item:16968}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Pesca a lo largo de la costa de {zone:1443} ({area:598} en el noroeste, o la orilla al oeste de {area:2408}) hasta sacar {item:16968}: más o menos una de cada cinco capturas allí lo trae, y no pica en ningún otro lugar. Con habilidad 225 aquí no se escapa nada.",
	-- ["Fish along the {area:2521} in {zone:1444} (south-east of {area:2577}) until you catch a {item:16967}: about one catch in five there brings it up, and it bites nowhere else. This water loses fish below skill 300: at 225 most get away, so put {item:6532} (+75) on the pole first."] = "Pesca a lo largo de {area:2521} en {zone:1444} (al sureste de {area:2577}) hasta sacar {item:16967}: más o menos una de cada cinco capturas allí lo trae, y no pica en ningún otro lugar. En esta agua se escapan peces por debajo de habilidad 300: a 225 se escapan la mayoría, así que pon primero {item:6532} (+75) en la caña.",
	-- ["Fish along the {area:300} (the east shore of {zone:1435}) until you catch a {item:16970}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Pesca a lo largo de {area:300} (la orilla este de {zone:1435}) hasta sacar {item:16970}: más o menos una de cada cinco capturas allí lo trae, y no pica en ningún otro lugar. Con habilidad 225 aquí no se escapa nada.",
	-- ["Fish along {zone:1434}'s {area:301} (the west shore) until you catch a {item:16969}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Pesca a lo largo de {area:301} de {zone:1434} (la orilla oeste) hasta sacar {item:16969}: más o menos una de cada cinco capturas allí lo trae, y no pica en ningún otro lugar. Con habilidad 225 aquí no se escapa nada.",
	-- ["Giant Eggs"] = "Huevos gigantes",
	-- ["Innkeepers and food vendors sell {item:8932}; the arrow picks the nearest."] = "Los posaderos y mercaderes de comida venden {item:8932}; la flecha elige el más cercano.",
	-- ["Journeyman {skill:185}"] = "Oficial de {skill:185}",
	-- ["Journeyman {skill:356}"] = "{skill:356} de oficial",
	-- ["{item:7974} comes from Big-mouth Clams: open each one, every clam holds one. The Muckshell crabs on the {zone:1445} coast south-west of Theramore drop a clam about seven kills in ten, so ten clams take about fifteen kills, on your way to {zone:1446}. The Steeljaw Snappers on {zone:1446}'s east coast drop them about one kill in three."] = "{item:7974} sale de las almejas bocazas: abre cada una, todas tienen una. Los cangrejos Caparazón de lodo de la costa de {zone:1445}, al suroeste de Theramore, sueltan una almeja más o menos siete de cada diez muertes, así que diez almejas son unas quince muertes, de camino a {zone:1446}. Las tortugas mordedoras Quijacero de la costa este de {zone:1446} las sueltan más o menos una de cada tres muertes.",
	-- ["{npc:12919} fishes from the shore of a small island off the east coast, south of Theramore; swim over from the coast."] = "{npc:12919} pesca desde la orilla de una islita frente a la costa este, al sur de Theramore; cruza nadando desde la costa.",
}
