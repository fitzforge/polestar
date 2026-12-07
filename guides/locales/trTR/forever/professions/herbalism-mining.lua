-- Turkish (trTR): the guide forever/professions/herbalism-mining (forever/professions/herbalism-mining.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "{skill:182} öğren",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "Seviye gerekmez; {zone:2521}'deki bir kitap da bunu öğretir.",

	-- Step 2: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "{skill:186} öğren",

	-- Step 3: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Bir {item:2901} satın al",
	["A tool: it stays in your bags, and every vein needs it."] = "Bir alet: çantanda kalır ve her maden damarı bunu ister.",

	-- Step 4: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "{spell:2580} izlemesini aç · Professions sekmesi (varsayılan K)",
	["One kind at a time; the map marks both."] = "Aynı anda yalnızca bir tür açık kalır; harita ikisini de işaretler.",

	-- Step 5: Gather Peacebloom and Silverleaf and mine Copper until 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf
	["Gather {item:2447} and {item:765} and mine Copper until 15"] = "15'e kadar {item:2447} ve {item:765} topla, Copper kaz",
	["Starting-area herbs and veins come back fast."] = "Başlangıç bölgesindeki otlar ve damarlar çabuk yeniden çıkar.",

	-- Step 6: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 50"] = "50'ye kadar {item:2447}, {item:765} ve {item:2449} topla, Copper kaz",
	-- {item:2449} Earthroot
	["{item:2449} opens at 15, more points a sweep."] = "{item:2449} 15'te açılır, her turda daha çok puan getirir.",

	-- Step 7: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Journeyman {skill:182} eğitimini al",
	["Needs skill 50; starting-area trainers stop at 75."] = "Beceri 50 gerekir; başlangıç bölgesi eğitmenleri 75'te durur.",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Journeyman {skill:186} eğitimini al",
	-- {skill:182} Herbalism
	["Needs skill 50, as {skill:182} did."] = "{skill:182} gibi bu da beceri 50 ister.",

	-- Step 9: Gather Peacebloom, Silverleaf and Earthroot and mine Copper until 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} and mine Copper until 70"] = "70'e kadar {item:2447}, {item:765} ve {item:2449} topla, Copper kaz",
	["The next zones hold more herbs and veins."] = "Sıradaki bölgelerde daha çok ot ve damar var.",

	-- Step 10: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 85
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 85"] = "85'e kadar {item:2447}, {item:765} ve {item:2450} topla, Copper ve Tin kaz",
	-- {item:2450} Briarthorn
	["The next zones hold {item:2450} and Tin."] = "Sıradaki bölgelerde {item:2450} ve Tin var.",

	-- Step 11: Gather Peacebloom, Silverleaf and Briarthorn and mine Copper and Tin until 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2450} Briarthorn
	["Gather {item:2447}, {item:765} and {item:2450} and mine Copper and Tin until 100"] = "100'e kadar {item:2447}, {item:765} ve {item:2450} topla, Copper ve Tin kaz",
	["Herbs outnumber veins: the veins set the pace."] = "Otlar damarlardan çok: hızı damarlar belirler.",

	-- Step 12: Gather Briarthorn and Bruiseweed and mine Tin until 125
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed
	["Gather {item:2450} and {item:2453} and mine Tin until 125"] = "125'e kadar {item:2450} ve {item:2453} topla, Tin kaz",

	-- Step 13: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Expert {skill:182} eğitimini al",
	["Needs skill 125; no points past 150 without it."] = "Beceri 125 gerekir; bu olmadan 150'den sonra puan gelmez.",

	-- Step 14: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Expert {skill:186} eğitimini al",
	-- {skill:182} Herbalism
	["Needs skill 125, as {skill:182} did."] = "{skill:182} gibi bu da beceri 125 ister.",

	-- Step 15: Gather Wild Steelbloom and Kingsblood and mine Iron until 150
	-- {item:3356} Kingsblood
	["Gather Wild Steelbloom and {item:3356} and mine Iron until 150"] = "150'ye kadar Wild Steelbloom ve {item:3356} topla, Iron kaz",
	-- {item:3356} Kingsblood
	["{item:3356} and Iron open at 125."] = "{item:3356} ve Iron 125'te açılır.",

	-- Step 16: Gather Wild Steelbloom, Kingsblood and Liferoot and mine Iron until 175
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot
	["Gather {object:1623}, {item:3356} and {item:3357} and mine Iron until 175"] = "175'e kadar {object:1623}, {item:3356} ve {item:3357} topla, Iron kaz",
	["The areas get busier as both skills rise."] = "İki beceri yükseldikçe alanlarda ot ve damar sıklaşır.",

	-- Step 17: Gather Liferoot, Fadeleaf and Goldthorn and mine Mithril until 185
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3818} and {item:3821} and mine Mithril until 185"] = "185'e kadar {item:3357}, {item:3818} ve {item:3821} topla, Mithril kaz",
	["Mithril opens at 175."] = "Mithril 175'te açılır.",

	-- Step 18: Gather Liferoot, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 200
	-- {item:3357} Liferoot · {item:3821} Goldthorn
	["Gather {item:3357}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 200"] = "200'e kadar {item:3357}, {item:3821} ve Khadgar's Whisker topla, Iron ve Mithril kaz",

	-- Step 19: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Artisan {skill:182} eğitimini al",
	["Needs skill 200; no points past 225 without it."] = "Beceri 200 gerekir; bu olmadan 225'ten sonra puan gelmez.",

	-- Step 20: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Artisan {skill:186} eğitimini al",
	-- {skill:182} Herbalism
	["Needs skill 200, as {skill:182} did."] = "{skill:182} gibi bu da beceri 200 ister.",

	-- Step 21: Gather Fadeleaf, Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 210
	-- {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3818}, {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 210"] = "210'a kadar {item:3818}, {item:3821} ve Khadgar's Whisker topla, Iron ve Mithril kaz",
	["Higher zones: their creatures ask your level."] = "Daha yüksek bölgeler: oradaki yaratıklar seviyene göre zorlanır.",

	-- Step 22: Gather Goldthorn and Khadgar's Whisker and mine Iron and Mithril until 230
	-- {item:3821} Goldthorn
	["Gather {item:3821} and Khadgar's Whisker and mine Iron and Mithril until 230"] = "230'a kadar {item:3821} ve Khadgar's Whisker topla, Iron ve Mithril kaz",

	-- Step 23: Gather Sungrass and mine Mithril and Truesilver until 245
	-- {item:8838} Sungrass
	["Gather {item:8838} and mine Mithril and Truesilver until 245"] = "245'e kadar {item:8838} topla, Mithril ve Truesilver kaz",
	-- {item:8838} Sungrass
	["{item:8838} opens at 230."] = "{item:8838} 230'da açılır.",

	-- Step 24: Gather Purple Lotus and Sungrass and mine Mithril and Small Thorium until 260
	-- {item:8831} Purple Lotus · {item:8838} Sungrass
	["Gather {item:8831} and {item:8838} and mine Mithril and Small Thorium until 260"] = "260'a kadar {item:8831} ve {item:8838} topla, Mithril ve Small Thorium kaz",
	["Small Thorium opens at 245."] = "Small Thorium 245'te açılır.",

	-- Step 25: Gather Sungrass and Golden Sansam and mine Mithril and Small Thorium until 275
	-- {item:8838} Sungrass · {item:13464} Golden Sansam
	["Gather {item:8838} and {item:13464} and mine Mithril and Small Thorium until 275"] = "275'e kadar {item:8838} ve {item:13464} topla, Mithril ve Small Thorium kaz",

	-- Step 26: Gather Gromsblood, Golden Sansam and Dreamfoil and mine Small Thorium and Rich Thorium until 285
	-- {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil
	["Gather {item:8846}, {item:13464} and {item:13463} and mine Small Thorium and Rich Thorium until 285"] = "285'e kadar {item:8846}, {item:13464} ve {item:13463} topla, Small Thorium ve Rich Thorium kaz",
	["Rich Thorium opens at 275."] = "Rich Thorium 275'te açılır.",

	-- Step 27: Gather Dreamfoil, Mountain Silversage and Plaguebloom and mine Small Thorium and Rich Thorium until 300
	-- {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom
	["Gather {item:13463}, {item:13465} and {item:13466} and mine Small Thorium and Rich Thorium until 300"] = "300'e kadar {item:13463}, {item:13465} ve {item:13466} topla, Small Thorium ve Rich Thorium kaz",
}
