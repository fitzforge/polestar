-- Turkish (trTR): the guide forever/professions/mining (forever/professions/mining.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "{skill:186} öğren",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "Seviye gerekmez; {zone:2521}'deki bir kitap da bunu öğretir.",

	-- Step 2: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Bir {item:2901} satın al",
	["A tool: it stays in your bags, and every vein needs it."] = "Bir alet: çantanda kalır ve her maden damarı bunu ister.",

	-- Step 3: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "{spell:2580} izlemesini aç · Professions sekmesi (varsayılan K)",
	["Veins show on the minimap; dying turns it off."] = "Damarlar mini haritada görünür; ölünce kapanır.",

	-- Step 4: Mine 140 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 140 {item:2770}"] = "140 {item:2770} kaz",
	-- {skill:186} Mining
	["{skill:186} it raises your skill; smelting takes you to 65."] = "Cevheri kazmak {skill:186} becerini artırır; eritmek seni 65'e çıkarır.",

	-- Step 5: Go to a forge
	["Go to a forge"] = "Bir demirci ocağına git",
	["Forge"] = "Demirci ocağı",

	-- Step 6: Smelt 140 Copper Bars · keep 70 for Bronze · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 140 Copper Bars · keep 70 for Bronze · Professions tab (K by default)"] = "140 Copper Bar erit · 70 tanesini Bronze için sakla · Professions sekmesi (varsayılan K)",
	-- {item:2840} Copper Bar
	["A point a bar to 25; Bronze takes a {item:2840} each."] = "25'e kadar her külçe bir puan; her Bronze bir {item:2840} ister.",

	-- Step 7: Mine Chunk of Amber and Copper until 65
	["Mine Chunk of Amber and Copper until 65"] = "65'e kadar Chunk of Amber ve Copper kaz",
	["Only if the smelting left you short of 65."] = "Yalnızca eritme seni 65'e çıkarmadıysa.",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Journeyman {skill:186} eğitimini al",
	["Needs skill 50; starting-area trainers stop at 75."] = "Beceri 50 gerekir; başlangıç bölgesi eğitmenleri 75'te durur.",

	-- Step 9: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "{spell:3304} öğren",

	-- Step 10: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "{spell:2659} öğren",

	-- Step 11: Mine 70 Tin Ore
	-- {item:2771} Tin Ore
	["Mine 70 {item:2771}"] = "70 {item:2771} kaz",
	-- {skill:186} Mining
	-- plural, as words: Tin Veins = {object:1732} Tin Vein
	["Tin Veins need {skill:186} skill 65."] = "Tin Vein'ler {skill:186} becerisi 65 ister.",

	-- Step 13: Smelt 70 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 70 Tin Bars · Professions tab (K by default)"] = "70 Tin Bar erit · Professions sekmesi (varsayılan K)",
	["Tin stops giving points at 75; Bronze needs all 70."] = "Tin 75'te puan vermeyi keser; Bronze için 70 tanenin hepsi lazım.",

	-- Step 14: Smelt 70 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 70 Bronze Bars · Professions tab (K by default)"] = "70 Bronze Bar erit · Professions sekmesi (varsayılan K)",
	-- {item:2840} Copper Bar · {item:3576} Tin Bar
	["A {item:2840} and a {item:3576} each. You end up near 105."] = "Her biri bir {item:2840} ve bir {item:3576} ister. Sonunda 105 civarına gelirsin.",

	-- Step 15: Mine Copper and Tin until 125
	["Mine Copper and Tin until 125"] = "125'e kadar Copper ve Tin kaz",
	["Cave mobs respawn fast: best well above their level."] = "Mağara yaratıkları çabuk yeniden doğar: seviyelerinin epey üstündeyken gitmek en iyisi.",

	-- Step 16: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Expert {skill:186} eğitimini al",
	-- {skill:186} Mining
	["Needs {skill:186} skill 125."] = "{skill:186} becerisi 125 gerekir.",

	-- Step 17: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "{spell:3307} öğren",

	-- Step 18: Mine 20 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 20 {item:2772}"] = "20 {item:2772} kaz",
	-- {skill:186} Mining
	-- plural, as words: Iron Deposits = {object:1735} Iron Deposit
	["Iron Deposits need {skill:186} skill 125."] = "Iron Deposit'ler {skill:186} becerisi 125 ister.",

	-- Step 20: Smelt 20 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 20 Iron Bars · Professions tab (K by default)"] = "20 Iron Bar erit · Professions sekmesi (varsayılan K)",
	["A point every time up to 130; you end near 138."] = "130'a kadar her seferinde bir puan; sonunda 138 civarına gelirsin.",

	-- Step 21: Mine Tin, Silver and Iron until 155
	["Mine Tin, Silver and Iron until 155"] = "155'e kadar Tin, Silver ve Iron kaz",
	["No smelt gives points from 140 to 155."] = "140'tan 155'e kadar hiçbir eritme puan vermez.",

	-- Step 22: Mine Tin, Silver and Iron until 175
	["Mine Tin, Silver and Iron until 175"] = "175'e kadar Tin, Silver ve Iron kaz",
	["Iron still gives points all the way to 175."] = "Iron 175'e kadar puan vermeye devam eder.",

	-- Step 23: Mine Iron, Gold and Mithril until 200
	["Mine Iron, Gold and Mithril until 200"] = "200'e kadar Iron, Gold ve Mithril kaz",
	-- {skill:186} Mining
	-- plural, as words: Mithril Deposits = {object:2040} Mithril Deposit
	["Mithril Deposits need {skill:186} skill 175."] = "Mithril Deposit'ler {skill:186} becerisi 175 ister.",

	-- Step 24: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Artisan {skill:186} eğitimini al",
	["Needs skill 200; no points past 225 without it."] = "Beceri 200 gerekir; bu olmadan 225'ten sonra puan gelmez.",

	-- Step 25: Mine Iron, Gold and Mithril until 230
	["Mine Iron, Gold and Mithril until 230"] = "230'a kadar Iron, Gold ve Mithril kaz",

	-- Step 26: Mine Gold, Mithril and Truesilver until 245
	["Mine Gold, Mithril and Truesilver until 245"] = "245'e kadar Gold, Mithril ve Truesilver kaz",
	-- {skill:186} Mining
	-- plural, as words: Truesilver Deposits = {object:2047} Truesilver Deposit
	["Truesilver Deposits need {skill:186} skill 230."] = "Truesilver Deposit'ler {skill:186} becerisi 230 ister.",

	-- Step 27: Mine Mithril, Truesilver and Small Thorium until 275
	["Mine Mithril, Truesilver and Small Thorium until 275"] = "275'e kadar Mithril, Truesilver ve Small Thorium kaz",
	-- {skill:186} Mining
	-- plural, as words: Small Thorium Veins = {object:324} Small Thorium Vein
	["Small Thorium Veins need {skill:186} skill 245."] = "Small Thorium Vein'ler {skill:186} becerisi 245 ister.",

	-- Step 28: Mine Dark Iron, Truesilver, Small Thorium and Rich Thorium until 300
	-- {object:147516} Dark Iron
	["Mine {object:147516}, Truesilver, Small Thorium and Rich Thorium until 300"] = "300'e kadar {object:147516}, Truesilver, Small Thorium ve Rich Thorium kaz",
	-- {skill:186} Mining
	-- plural, as words: Rich Thorium Veins = {object:175404} Rich Thorium Vein
	["Rich Thorium Veins need {skill:186} skill 275."] = "Rich Thorium Vein'ler {skill:186} becerisi 275 ister.",
}
