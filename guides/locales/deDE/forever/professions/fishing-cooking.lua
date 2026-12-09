-- German (deDE): the guide forever/professions/fishing-cooking (forever/professions/fishing-cooking.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Cooking
	-- {skill:185} Cooking
	["Learn {skill:185}"] = "Lerne {skill:185}",
	["No character level needed."] = "Es ist keine Charakterstufe erforderlich.",

	-- Step 2: Learn Fishing
	-- {skill:356} Fishing
	["Learn {skill:356}"] = "{skill:356} erlernen",

	-- Step 3: Buy a Fishing Pole
	-- {item:6256} Fishing Pole
	["Buy a {item:6256}"] = "Kaufe eine {item:6256}",
	["A tool: you fish with it in your hands."] = "Ein Werkzeug: Du hältst es in den Händen und angelst damit.",

	-- Step 4: Equip the Fishing Pole
	-- {item:6256} Fishing Pole
	["Equip the {item:6256}"] = "Lege die {item:6256} an",
	-- {skill:356} Fishing
	["{skill:356} needs the pole in your hands."] = "{skill:356} braucht die Rute in deinen Händen.",

	-- Step 5: Buy 1 Shiny Bauble
	-- {item:6529} Shiny Bauble
	["Buy 1 {item:6529}"] = "Kaufe 1 {item:6529}",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 25."] = "Manche Gewässer hier verlieren Fische unter {skill:356} 25.",

	-- Step 6: Fish 50 Raw Brilliant Smallfish · Fishing: Professions tab (K by default)
	-- {item:6291} Raw Brilliant Smallfish · {skill:356} Fishing
	["Fish 50 {item:6291} · {skill:356}: Professions tab (K by default)"] = "Angle 50 {item:6291} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {item:6290} Brilliant Smallfish · {skill:356} Fishing
	["For 50 {item:6290}. {skill:356} 1 to 75 on the way."] = "Für 50 {item:6290}. {skill:356} steigt unterwegs von 1 auf 75.",

	-- Step 7: Buy Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Buy {item:6325}"] = "Kaufe {item:6325}",
	-- {skill:185} Cooking
	["The next {skill:185} recipe."] = "Das nächste Rezept für {skill:185}.",

	-- Step 8: Use Recipe: Brilliant Smallfish
	-- {item:6325} Recipe: Brilliant Smallfish
	["Use {item:6325}"] = "Benutze {item:6325}",
	["Using it teaches the recipe."] = "Wenn du es benutzt, lernst du das Rezept.",

	-- Step 9: Go to a cooking fire
	["Go to a cooking fire"] = "Gehe zu einem Kochfeuer",
	-- {skill:185} Cooking · {item:279981} Basic Campfire Kit
	["{skill:185} needs a fire or a {item:279981}."] = "Für {skill:185} brauchst du ein Feuer oder ein {item:279981}.",

	-- Step 10: Cook 50 Brilliant Smallfish until Cooking 50
	-- {item:6290} Brilliant Smallfish · {skill:185} Cooking
	["Cook 50 {item:6290} until {skill:185} 50"] = "Stelle 50 {item:6290} her, bis du {skill:185} 50 erreichst",

	-- Step 11: Fish until Fishing 50 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 50 · {skill:356}: Professions tab (K by default)"] = "Angle, bis du {skill:356} 50 erreichst · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	["Journeyman {skill:356} needs {skill:356} 50."] = "Für die Ausbildung zum Gesellen in {skill:356} brauchst du {skill:356} 50.",

	-- Step 12: Train Journeyman Fishing
	-- {skill:356} Fishing
	["Train Journeyman {skill:356}"] = "Ausbildung zum Gesellen: {skill:356}",
	["Needs level 10."] = "Du brauchst Stufe 10.",

	-- Step 14: Fish 50 Raw Slitherskin Mackerel · Fishing: Professions tab (K by default)
	-- {item:6303} Raw Slitherskin Mackerel · {skill:356} Fishing
	["Fish 50 {item:6303} · {skill:356}: Professions tab (K by default)"] = "Angle 50 {item:6303} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {item:787} Slitherskin Mackerel
	["For 50 {item:787}."] = "Für 50 {item:787}.",

	-- Step 15: Buy Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Buy {item:6326}"] = "Kaufe {item:6326}",

	-- Step 16: Use Recipe: Slitherskin Mackerel
	-- {item:6326} Recipe: Slitherskin Mackerel
	["Use {item:6326}"] = "Benutze {item:6326}",

	-- Step 18: Cook 50 Slitherskin Mackerel until Cooking 50
	-- {item:787} Slitherskin Mackerel · {skill:185} Cooking
	["Cook 50 {item:787} until {skill:185} 50"] = "Koche 50 {item:787}, bis du {skill:185} 50 erreichst",

	-- Step 19: Fish until Fishing 75 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 75 · {skill:356}: Professions tab (K by default)"] = "Angle bis {skill:356} 75 · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	["{skill:356} 75 first: the next waters need it."] = "Zuerst {skill:356} 75: Die nächsten Gewässer brauchen das.",

	-- Step 21: Fish 25 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 25 {item:6289} · {skill:356}: Professions tab (K by default)"] = "Angle 25 {item:6289} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {item:4592} Longjaw Mud Snapper
	["For 25 {item:4592}."] = "Für 25 {item:4592}.",

	-- Step 22: Buy Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Buy {item:6328}"] = "Kaufe {item:6328}",

	-- Step 23: Use Recipe: Longjaw Mud Snapper
	-- {item:6328} Recipe: Longjaw Mud Snapper
	["Use {item:6328}"] = "Benutze {item:6328}",

	-- Step 25: Cook 25 Longjaw Mud Snapper until Cooking 75
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 25 {item:4592} until {skill:185} 75"] = "Stelle 25 {item:4592} her, bis du {skill:185} 75 erreichst",
	["Orange: a point every craft."] = "Orange: ein Punkt pro Herstellung.",

	-- Step 26: Train Journeyman Cooking
	-- {skill:185} Cooking
	["Train Journeyman {skill:185}"] = "Ausbildung zum Gesellen: {skill:185}",

	-- Step 27: Fish until Fishing 130 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 130 · {skill:356}: Professions tab (K by default)"] = "Angle, bis du {skill:356} 130 erreichst · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	["{skill:356} 130 first: the next waters need it."] = "Zuerst {skill:356} auf 130 bringen: Die nächsten Gewässer erfordern es.",

	-- Step 28: Read Expert Fishing - The Bass and You
	-- {item:16083} Expert Fishing - The Bass and You
	["Read {item:16083}"] = "Lies {item:16083}",
	-- {npc:2626} Old Man Heming
	["{npc:2626} sells it; it needs level 20."] = "{npc:2626} verkauft es; dafür brauchst du Stufe 20.",
	-- {item:16083} Expert Fishing - The Bass and You · {skill:356} Fishing
	["Buy and read {item:16083} (Expert {skill:356})"] = "{item:16083} kaufen und lesen ({skill:356}, Experte)",

	-- Step 29: Buy 2 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 2 Shiny Baubles"] = "Kaufe 2 glänzende Köder",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 150."] = "In manchen Gewässern hier gibt es unter {skill:356} 150 weniger Fische.",

	-- Step 30: Fish 28 Raw Longjaw Mud Snapper · Fishing: Professions tab (K by default)
	-- {item:6289} Raw Longjaw Mud Snapper · {skill:356} Fishing
	["Fish 28 {item:6289} · {skill:356}: Professions tab (K by default)"] = "Angle 28 {item:6289} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {item:4592} Longjaw Mud Snapper
	["For 28 {item:4592}."] = "Für 28 {item:4592}.",

	-- Step 33: Cook 27 Longjaw Mud Snapper until Cooking 100
	-- {item:4592} Longjaw Mud Snapper · {skill:185} Cooking
	["Cook 27 {item:4592} until {skill:185} 100"] = "Koche 27 {item:4592}, bis du {skill:185} 100 erreichst",

	-- Step 34: Fish 53 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 53 {item:6308} · {skill:356}: Professions tab (K by default)"] = "Angle 53 {item:6308} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {item:4593} Bristle Whisker Catfish
	["For 53 {item:4593}."] = "Für 53 {item:4593}.",

	-- Step 35: Buy Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Buy {item:6330}"] = "Kaufe {item:6330}",

	-- Step 36: Use Recipe: Bristle Whisker Catfish
	-- {item:6330} Recipe: Bristle Whisker Catfish
	["Use {item:6330}"] = "Benutze {item:6330}",

	-- Step 38: Cook 52 Bristle Whisker Catfish until Cooking 150
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 52 {item:4593} until {skill:185} 150"] = "Stelle 52 {item:4593} her, bis du {skill:185} 150 erreichst",

	-- Step 39: Read Expert Cookbook
	-- {item:16072} Expert Cookbook
	["Read {item:16072}"] = "Lies {item:16072}",
	-- {npc:3955} Shandrina · {npc:12033} Wulan
	["{npc:3955} and {npc:12033} sell it."] = "{npc:3955} und {npc:12033} verkaufen es.",
	-- {item:16072} Expert Cookbook · {skill:185} Cooking
	["Buy and read {item:16072} (Expert {skill:185})"] = "Kaufe und lies {item:16072} ({skill:185}, Experte)",

	-- Step 40: Fish until Fishing 205 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 205 · {skill:356}: Professions tab (K by default)"] = "Angle, bis du {skill:356} 205 erreichst · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	["{skill:356} 205 first: the next waters need it."] = "Zuerst {skill:356} auf 205 bringen: Die nächsten Gewässer erfordern es.",

	-- Step 41: Fish 86 Raw Bristle Whisker Catfish · Fishing: Professions tab (K by default)
	-- {item:6308} Raw Bristle Whisker Catfish · {skill:356} Fishing
	["Fish 86 {item:6308} · {skill:356}: Professions tab (K by default)"] = "Angle 86 {item:6308} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {item:4593} Bristle Whisker Catfish
	["For 86 {item:4593}."] = "Für 86 {item:4593}.",

	-- Step 44: Cook 69 Bristle Whisker Catfish until Cooking 175
	-- {item:4593} Bristle Whisker Catfish · {skill:185} Cooking
	["Cook 69 {item:4593} until {skill:185} 175"] = "Koche 69 {item:4593}, bis du {skill:185} 175 erreichst",

	-- Step 45: Buy 4 Shiny Baubles
	-- plural, as words: Shiny Baubles = {item:6529} Shiny Bauble
	["Buy 4 Shiny Baubles"] = "Kaufe 4 glänzende Köder",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 225."] = "Manche Gewässer hier verlieren Fische unter {skill:356} 225.",

	-- Step 46: Fish 53 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 53 {item:8365} · {skill:356}: Professions tab (K by default)"] = "Angle 53 {item:8365} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {spell:20916} Mithril Headed Trout
	["For 53 {spell:20916}."] = "Für 53 {spell:20916}.",

	-- Step 47: Buy Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Buy {item:17062}"] = "Kaufe {item:17062}",

	-- Step 48: Use Recipe: Mithril Head Trout
	-- {item:17062} Recipe: Mithril Head Trout
	["Use {item:17062}"] = "Benutze {item:17062}",

	-- Step 50: Cook 52 Mithril Headed Trout until Cooking 225
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 52 {spell:20916} until {skill:185} 225"] = "Stelle 52 {spell:20916} her, bis du {skill:185} 225 erreichst",

	-- Step 51: Get 12 Giant Eggs
	-- plural, as words: Giant Eggs = {item:12207} Giant Egg
	["Get 12 Giant Eggs"] = "Besorge 12 Rieseneier",
	-- {npc:2929} Savage Owlbeast · {zone:1425} The Hinterlands
	["{npc:2929} (54%) in {zone:1425} drop them."] = "{npc:2929} (54%) in {zone:1425} lässt sie fallen.",

	-- Step 52: Buy 20 Alterac Swiss
	-- {item:8932} Alterac Swiss
	["Buy 20 {item:8932}"] = "Kaufe 20 {item:8932}",
	-- {quest:6610} Clamlette Surprise · {skill:185} Cooking
	["For {quest:6610}, which teaches Artisan {skill:185}."] = "Für {quest:6610}, das dich zum Fachmann in {skill:185} ausbildet.",

	-- Step 53: Get 10 Zesty Clam Meat
	-- {item:7974} Zesty Clam Meat
	["Get 10 {item:7974}"] = "Besorge 10 {item:7974}",
	-- plural, as words: Big-mouth Clams = {item:7973} Big-mouth Clam
	["Big-mouth Clams from Muckshell crabs by Theramore."] = "Großmaulmuscheln von den Muckshell-Krabben bei Theramore.",

	-- Step 54: Fish until Fishing 225 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 225 · {skill:356}: Professions tab (K by default)"] = "Angle, bis du {skill:356} 225 erreichst · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	["Artisan {skill:356} needs {skill:356} 225."] = "Für die Ausbildung zum Fachmann in {skill:356} brauchst du {skill:356} 225.",

	-- Step 55: Reach level 35
	["Reach level 35"] = "Erreiche Stufe 35",
	-- {npc:12919} Nat Pagle
	["{npc:12919}'s quest needs level 35."] = "Die Quest von {npc:12919} verlangt Stufe 35.",

	-- Step 56: Accept Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Accept {quest:6607} · {npc:12919}, {zone:1445}"] = "Nimm {quest:6607} an · {npc:12919}, {zone:1445}",
	["His island lies off the coast south of Theramore."] = "Seine Insel liegt vor der Küste südlich von Theramore.",

	-- Step 57: Fish a Sar'theris Striker · Desolace · Fishing: Professions tab (K by default)
	-- {item:16968} Sar'theris Striker · {zone:1443} Desolace · {skill:356} Fishing
	["Fish a {item:16968} · {zone:1443} · {skill:356}: Professions tab (K by default)"] = "Angle einen {item:16968} · {zone:1443} · {skill:356}: Berufe-Reiter (Standard: K)",
	["It bites only here, about one catch in five."] = "Er beißt nur hier, etwa bei jedem fünften Fang.",

	-- Step 58: Buy 2 Bright Baubles
	-- {item:6532} Bright Baubles
	["Buy 2 {item:6532}"] = "Kaufe 2 {item:6532}",
	-- {zone:1444} Feralas
	["Fish get away in {zone:1444} below 300."] = "Unter 300 entkommen dir in {zone:1444} die Fische.",

	-- Step 59: Fish a Feralas Ahi · Feralas · Fishing: Professions tab (K by default)
	-- {item:16967} Feralas Ahi · {zone:1444} Feralas · {skill:356} Fishing
	["Fish a {item:16967} · {zone:1444} · {skill:356}: Professions tab (K by default)"] = "Angle einen {item:16967} · {zone:1444} · {skill:356}: Berufe-Reiter (Standard: K)",

	-- Step 60: Fish a Savage Coast Blue Sailfin · Stranglethorn Vale · Fishing: Professions tab (K by default)
	-- {item:16969} Savage Coast Blue Sailfin · {zone:1434} Stranglethorn Vale · {skill:356} Fishing
	["Fish a {item:16969} · {zone:1434} · {skill:356}: Professions tab (K by default)"] = "Angle einen {item:16969} · {zone:1434} · {skill:356}: Berufe-Reiter (Standard: K)",

	-- Step 61: Fish a Misty Reed Mahi Mahi · Swamp of Sorrows · Fishing: Professions tab (K by default)
	-- {item:16970} Misty Reed Mahi Mahi · {zone:1435} Swamp of Sorrows · {skill:356} Fishing
	["Fish a {item:16970} · {zone:1435} · {skill:356}: Professions tab (K by default)"] = "Angle einen {item:16970} · {zone:1435} · {skill:356}: Berufe-Reiter (Standard: K)",

	-- Step 62: Hand in Nat Pagle, Angler Extreme · Nat Pagle, Dustwallow Marsh
	-- {quest:6607} Nat Pagle, Angler Extreme · {npc:12919} Nat Pagle · {zone:1445} Dustwallow Marsh
	["Hand in {quest:6607} · {npc:12919}, {zone:1445}"] = "Gib {quest:6607} ab · {npc:12919}, {zone:1445}",

	-- Step 63: Train Artisan Fishing
	-- {skill:356} Fishing
	["Train Artisan {skill:356}"] = "Ausbildung zum Fachmann: {skill:356}",
	-- {npc:12919} Nat Pagle
	["{npc:12919} teaches it after his quest."] = "{npc:12919} bringt es dir nach seiner Quest bei.",

	-- Step 64: Fish until Fishing 255 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 255 · {skill:356}: Professions tab (K by default)"] = "Angle, bis du {skill:356} 255 erreichst · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	["{skill:356} 255 first: the next waters need it."] = "Zuerst {skill:356} auf 255 bringen: Die nächsten Gewässer erfordern es.",

	-- Step 65: Fish 86 Raw Mithril Head Trout · Fishing: Professions tab (K by default)
	-- {item:8365} Raw Mithril Head Trout · {skill:356} Fishing
	["Fish 86 {item:8365} · {skill:356}: Professions tab (K by default)"] = "Angle 86 {item:8365} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {spell:20916} Mithril Headed Trout
	["For 86 {spell:20916}."] = "Für 86 {spell:20916}.",

	-- Step 66: Accept Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Accept {quest:6610}"] = "Nimm {quest:6610} an",
	-- {skill:185} Cooking
	["Needs {skill:185} skill 225 and level 35."] = "Du brauchst {skill:185} 225 und Stufe 35.",

	-- Step 67: Hand in Clamlette Surprise
	-- {quest:6610} Clamlette Surprise
	["Hand in {quest:6610}"] = "Gib {quest:6610} ab",
	-- {skill:185} Cooking
	["It teaches Artisan {skill:185}."] = "Es bringt dir die Ausbildung zum Fachmann in {skill:185} bei.",
	-- {skill:185} Cooking
	["Artisan {skill:185}"] = "Fachmann: {skill:185}",

	-- Step 70: Cook 69 Mithril Headed Trout until Cooking 250
	-- {spell:20916} Mithril Headed Trout · {skill:185} Cooking
	["Cook 69 {spell:20916} until {skill:185} 250"] = "Koche 69 {spell:20916}, bis du {skill:185} 250 erreichst",

	-- Step 71: Buy 11 Nightcrawlers
	-- {item:6530} Nightcrawlers
	["Buy 11 {item:6530}"] = "Kaufe 11 {item:6530}",
	-- {skill:356} Fishing
	["Some waters here lose fish below {skill:356} 300."] = "Manche Gewässer hier verlieren Fische unter {skill:356} 300.",

	-- Step 72: Fish 47 Raw Redgill · Fishing: Professions tab (K by default)
	-- {item:13758} Raw Redgill · {skill:356} Fishing
	["Fish 47 {item:13758} · {skill:356}: Professions tab (K by default)"] = "Angle 47 {item:13758} · {skill:356}: Berufe-Reiter (Standard: K)",
	["For 47 Filets of Redgill."] = "Für 47 Rotkiemenfilets.",

	-- Step 73: Buy Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Buy {item:13941}"] = "Kaufe {item:13941}",

	-- Step 74: Use Recipe: Filet of Redgill
	-- {item:13941} Recipe: Filet of Redgill
	["Use {item:13941}"] = "Benutze {item:13941}",

	-- Step 76: Cook 43 Filets of Redgill until Cooking 285
	-- {skill:185} Cooking
	["Cook 43 Filets of Redgill until {skill:185} 285"] = "Stelle 43 Rotkiemenfilets her, bis du {skill:185} 285 erreichst",

	-- Step 77: Fish 18 Raw Nightfin Snapper · Fishing: Professions tab (K by default)
	-- {item:13759} Raw Nightfin Snapper · {skill:356} Fishing
	["Fish 18 {item:13759} · {skill:356}: Professions tab (K by default)"] = "Angle 18 {item:13759} · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 18 Nightfin Soups. {skill:356} 264 to 272 on the way."] = "Für 18 Nachtflossensuppen. {skill:356} unterwegs von 264 auf 272.",

	-- Step 78: Fish until Fishing 300 · Fishing: Professions tab (K by default)
	-- {skill:356} Fishing
	["Fish until {skill:356} 300 · {skill:356}: Professions tab (K by default)"] = "Angle, bis du {skill:356} 300 erreichst · {skill:356}: Berufe-Reiter (Standard: K)",
	-- {skill:356} Fishing · {skill:185} Cooking
	["{skill:356} 300 first: the guide ends with {skill:185}."] = "Zuerst {skill:356} auf 300 bringen: Der Guide endet mit {skill:185}.",

	-- Step 79: Buy Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Buy {item:13945}"] = "Kaufe {item:13945}",

	-- Step 80: Use Recipe: Nightfin Soup
	-- {item:13945} Recipe: Nightfin Soup
	["Use {item:13945}"] = "Benutze {item:13945}",

	-- Step 81: Buy 17 Refreshing Spring Water
	-- {item:159} Refreshing Spring Water
	["Buy 17 {item:159}"] = "Kaufe 17 {item:159}",
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["For 17 Nightfin Soups."] = "Für 17 Nachtflossensuppen.",

	-- Step 83: Cook 17 Nightfin Soups until Cooking 300
	-- {skill:185} Cooking
	-- plural, as words: Nightfin Soups = {item:13931} Nightfin Soup
	["Cook 17 Nightfin Soups until {skill:185} 300"] = "Koche 17 Nachtflossensuppen, bis du {skill:185} 300 erreichst",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1454} sends you; it needs skill 225 and level 35."] = "{skill:185} (Fachmann) lernst du bei {npc:8125} in {area:976} ({zone:1446}). Der Kochkunstlehrer in {zone:1454} schickt dich hin; erfordert Fertigkeit 225 und Stufe 35.",
	-- ["Artisan {skill:185} comes from {npc:8125} in {area:976} ({zone:1446}). The cooking trainer in {zone:1455} sends you; it needs skill 225 and level 35."] = "{skill:185} (Fachmann) lernst du bei {npc:8125} in {area:976} ({zone:1446}). Der Kochkunstlehrer in {zone:1455} schickt dich hin; erfordert Fertigkeit 225 und Stufe 35.",
	-- ["Artisan {skill:356}"] = "{skill:356} (Fachmann)",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1454} sends you to him; the quest needs skill 225 and level 35."] = "{skill:356} (Fachmann) (Obergrenze 300) gibt es bei {npc:12919} in {zone:1445}. Der Angellehrer in {zone:1454} schickt dich zu ihm; die Quest braucht Fertigkeit 225 und Stufe 35.",
	-- ["Artisan {skill:356} (cap 300) comes from {npc:12919} in {zone:1445}. The fishing trainer in {zone:1455} sends you to him; the quest needs skill 225 and level 35."] = "{skill:356} (Fachmann) (Obergrenze 300) gibt es bei {npc:12919} in {zone:1445}. Der Angellehrer in {zone:1455} schickt dich zu ihm; die Quest braucht Fertigkeit 225 und Stufe 35.",
	-- ["Expert {skill:185}"] = "Experte: {skill:185}",
	-- ["Expert {skill:356}"] = "{skill:356} (Experte)",
	-- ["Fish along the coast of {zone:1443} ({area:598} in the north-west, or the shore west of {area:2408}) until you catch a {item:16968}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Angle entlang der Küste von {zone:1443} ({area:598} im Nordwesten oder das Ufer westlich von {area:2408}), bis du einen {item:16968} fängst: Etwa jeder fünfte Fang dort bringt ihn herauf, und er beißt nirgendwo sonst an. Bei Fertigkeit 225 entkommt hier nichts.",
	-- ["Fish along the {area:2521} in {zone:1444} (south-east of {area:2577}) until you catch a {item:16967}: about one catch in five there brings it up, and it bites nowhere else. This water loses fish below skill 300: at 225 most get away, so put {item:6532} (+75) on the pole first."] = "Angle entlang des {area:2521} in {zone:1444} (südöstlich von {area:2577}), bis du einen {item:16967} fängst: Etwa jeder fünfte Fang dort bringt ihn herauf, und er beißt nirgendwo sonst an. Dieses Wasser verliert Fische unter Fertigkeit 300: Bei 225 entkommen die meisten, also bring zuerst {item:6532} (+75) an der Angel an.",
	-- ["Fish along the {area:300} (the east shore of {zone:1435}) until you catch a {item:16970}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Angle entlang des {area:300} (das Ostufer von {zone:1435}), bis du einen {item:16970} fängst: Etwa jeder fünfte Fang dort bringt ihn herauf, und er beißt nirgendwo sonst an. Bei Fertigkeit 225 entkommt hier nichts.",
	-- ["Fish along {zone:1434}'s {area:301} (the west shore) until you catch a {item:16969}: about one catch in five there brings it up, and it bites nowhere else. At skill 225 nothing gets away here."] = "Angle entlang der {area:301} von {zone:1434} (das Westufer), bis du einen {item:16969} fängst: Etwa jeder fünfte Fang dort bringt ihn herauf, und er beißt nirgendwo sonst an. Bei Fertigkeit 225 entkommt hier nichts.",
	-- ["Giant Eggs"] = "Rieseneier",
	-- ["Innkeepers and food vendors sell {item:8932}; the arrow picks the nearest."] = "Gastwirte und Essenshändler verkaufen {item:8932}; der Pfeil wählt den nächsten.",
	-- ["Journeyman {skill:185}"] = "Geselle: {skill:185}",
	-- ["Journeyman {skill:356}"] = "{skill:356} (Geselle)",
	-- ["{item:7974} comes from Big-mouth Clams: open each one, every clam holds one. The Muckshell crabs on the {zone:1445} coast south-west of Theramore drop a clam about seven kills in ten, so ten clams take about fifteen kills, on your way to {zone:1446}. The Steeljaw Snappers on {zone:1446}'s east coast drop them about one kill in three."] = "{item:7974} stammt aus Big-mouth Clams: Öffne jede, jede Muschel enthält eine. Die Muckshell-Krabben an der Küste von {zone:1445} südwestlich von Theramore lassen etwa bei sieben von zehn Kills eine Muschel fallen, zehn Muscheln brauchen also etwa fünfzehn Kills, auf deinem Weg nach {zone:1446}. Die Steeljaw Snappers an der Ostküste von {zone:1446} lassen sie etwa bei jedem dritten Kill fallen.",
	-- ["{npc:12919} fishes from the shore of a small island off the east coast, south of Theramore; swim over from the coast."] = "{npc:12919} angelt am Ufer einer kleinen Insel vor der Ostküste, südlich von Theramore; schwimm von der Küste hinüber.",
}
