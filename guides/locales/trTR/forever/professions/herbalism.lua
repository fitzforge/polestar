-- Turkish (trTR): the guide forever/professions/herbalism (forever/professions/herbalism.guide).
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

	-- Step 2: Turn on Find Herbs · Professions tab (K by default)
	-- {spell:2383} Find Herbs
	["Turn on {spell:2383} · Professions tab (K by default)"] = "{spell:2383} izlemesini aç · Professions sekmesi (varsayılan K)",
	["Herbs show on the minimap; dying turns it off."] = "Otlar mini haritada görünür; ölünce kapanır.",

	-- Step 3: Gather Peacebloom and Silverleaf until 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf
	["Gather {item:2447} and {item:765} until 15"] = "15'e kadar {item:2447} ve {item:765} topla",
	["Starting-area herbs are everywhere and come back fast."] = "Başlangıç bölgesindeki otlar her yerdedir ve çabuk yeniden çıkar.",

	-- Step 4: Gather Peacebloom, Silverleaf and Earthroot until 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot
	["Gather {item:2447}, {item:765} and {item:2449} until 50"] = "50'ye kadar {item:2447}, {item:765} ve {item:2449} topla",
	["Herbs come back fast here."] = "Burada otlar çabuk yeniden çıkar.",

	-- Step 5: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Journeyman {skill:182} eğitimini al",
	["Needs skill 50; starting-area trainers stop at 75."] = "Beceri 50 gerekir; başlangıç bölgesi eğitmenleri 75'te durur.",

	-- Step 6: Gather Peacebloom, Silverleaf, Earthroot and Mageroyal until 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal
	["Gather {item:2447}, {item:765}, {item:2449} and {item:785} until 70"] = "70'e kadar {item:2447}, {item:765}, {item:2449} ve {item:785} topla",

	-- Step 7: Gather Peacebloom, Silverleaf, Earthroot and Mageroyal until 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal
	["Gather {item:2447}, {item:765}, {item:2449} and {item:785} until 100"] = "100'e kadar {item:2447}, {item:765}, {item:2449} ve {item:785} topla",
	["The areas get busier with herbs as the skill rises."] = "Beceri arttıkça gittiğin alanlarda otlar sıklaşır.",

	-- Step 8: Gather Silverleaf, Earthroot, Mageroyal, Briarthorn, Stranglekelp and Bruiseweed until 115
	-- {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {item:2450} Briarthorn · {item:3820} Stranglekelp · {item:2453} Bruiseweed
	["Gather {item:765}, {item:2449}, {item:785}, {item:2450}, {item:3820} and {item:2453} until 115"] = "115'e kadar {item:765}, {item:2449}, {item:785}, {item:2450}, {item:3820} ve {item:2453} topla",
	-- {item:3820} Stranglekelp
	["{item:3820} grows underwater along the shore."] = "{item:3820} kıyı boyunca su altında yetişir.",

	-- Step 9: Gather Mageroyal, Briarthorn, Stranglekelp, Bruiseweed and Wild Steelbloom until 125
	-- {item:785} Mageroyal · {item:2450} Briarthorn · {item:3820} Stranglekelp · {item:2453} Bruiseweed
	["Gather {item:785}, {item:2450}, {item:3820}, {item:2453} and Wild Steelbloom until 125"] = "125'e kadar {item:785}, {item:2450}, {item:3820}, {item:2453} ve Wild Steelbloom topla",

	-- Step 10: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Expert {skill:182} eğitimini al",
	["Needs skill 125; no points past 150 without it."] = "Beceri 125 gerekir; bu olmadan 150'den sonra puan gelmez.",

	-- Step 11: Gather Mageroyal, Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom and Kingsblood until 150
	-- {item:785} Mageroyal · {item:2450} Briarthorn · {item:3820} Stranglekelp · {item:2453} Bruiseweed · {item:3356} Kingsblood
	["Gather {item:785}, {item:2450}, {item:3820}, {item:2453}, Wild Steelbloom and {item:3356} until 150"] = "150'ye kadar {item:785}, {item:2450}, {item:3820}, {item:2453}, Wild Steelbloom ve {item:3356} topla",

	-- Step 12: Gather Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood and Liferoot until 160
	-- {item:2450} Briarthorn · {item:3820} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot
	["Gather {item:2450}, {item:3820}, {item:2453}, {object:1623}, {item:3356} and {item:3357} until 160"] = "160'a kadar {item:2450}, {item:3820}, {item:2453}, {object:1623}, {item:3356} ve {item:3357} topla",

	-- Step 13: Gather Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot and Fadeleaf until 170
	-- {item:2450} Briarthorn · {item:3820} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf
	["Gather {item:2450}, {item:3820}, {item:2453}, {object:1623}, {item:3356}, {item:3357} and {item:3818} until 170"] = "170'e kadar {item:2450}, {item:3820}, {item:2453}, {object:1623}, {item:3356}, {item:3357} ve {item:3818} topla",

	-- Step 14: Gather Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf and Goldthorn until 185
	-- {item:3820} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:3820}, {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818} and {item:3821} until 185"] = "185'e kadar {item:3820}, {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818} ve {item:3821} topla",

	-- Step 15: Gather Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn and Khadgar's Whisker until 200
	-- {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} and Khadgar's Whisker until 200"] = "200'e kadar {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} ve Khadgar's Whisker topla",

	-- Step 16: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Artisan {skill:182} eğitimini al",
	-- {zone:1446} Tanaris · {zone:1427} Searing Gorge
	["Needs 200; {zone:1446} and {zone:1427} have no trainer."] = "200 gerekir; {zone:1446} ve {zone:1427} bölgelerinde eğitmen yok.",

	-- Step 17: Gather Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn and Khadgar's Whisker until 210
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn
	["Gather {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} and Khadgar's Whisker until 210"] = "210'a kadar {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} ve Khadgar's Whisker topla",
	-- {zone:1446} Tanaris
	["{zone:1446} comes at 210, once its areas suit your level."] = "{zone:1446} sırası 210'da, oradaki alanlar seviyene uygun olunca gelir.",

	-- Step 18: Gather Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker and Purple Lotus until 230
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {item:8831} Purple Lotus
	["Gather {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821}, Khadgar's Whisker and {item:8831} until 230"] = "230'a kadar {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821}, Khadgar's Whisker ve {item:8831} topla",

	-- Step 19: Gather Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker, Purple Lotus and Sungrass until 260
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass
	["Gather {item:3357}, {item:3818}, {item:3821}, {object:2043}, {item:8831} and {item:8838} until 260"] = "260'a kadar {item:3357}, {item:3818}, {item:3821}, {object:2043}, {item:8831} ve {item:8838} topla",
	["Many herbs here grow in caves."] = "Buradaki otların çoğu mağaralarda yetişir.",

	-- Step 20: Gather Khadgar's Whisker, Purple Lotus, Sungrass, Gromsblood, Golden Sansam, Dreamfoil and Mountain Silversage until 285
	-- {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {item:13465} Mountain Silversage
	["Gather {object:2043}, {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463} and {item:13465} until 285"] = "285'e kadar {object:2043}, {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463} ve {item:13465} topla",

	-- Step 21: Gather Purple Lotus, Sungrass, Gromsblood, Golden Sansam, Dreamfoil, Mountain Silversage and Plaguebloom until 300
	-- {item:8831} Purple Lotus · {item:8838} Sungrass · {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom
	["Gather {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463}, {item:13465} and {item:13466} until 300"] = "300'e kadar {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463}, {item:13465} ve {item:13466} topla",
}
