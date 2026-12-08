-- Turkish (trTR): the guide forever/professions/herbalism-alchemy (forever/professions/herbalism-alchemy.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Alchemy
	-- {skill:171} Alchemy
	["Learn {skill:171}"] = "{skill:171} öğren",
	["No character level needed."] = "Karakter seviyesi gerekmez.",

	-- Step 2: Learn Herbalism
	-- {skill:182} Herbalism
	["Learn {skill:182}"] = "{skill:182} öğren",

	-- Step 3: Buy 54 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 54 Empty Vials"] = "54 Empty Vial satın al",
	["For the crafts to 55."] = "55'e kadarki üretimler için.",

	-- Step 4: Gather 9 Silverleaf
	-- {item:765} Silverleaf
	["Gather 9 {item:765}"] = "9 {item:765} topla",
	["For 9 Elixirs of Minor Force."] = "9 Elixir of Minor Force için.",

	-- Step 5: Craft 9 Elixirs of Minor Force until 10
	["Craft 9 Elixirs of Minor Force until 10"] = "10'a kadar 9 Elixir of Minor Force üret",

	-- Step 6: Buy 45 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 45 Empty Vials"] = "",
	["For 45 Elixirs of Minor Defense."] = "45 Elixir of Minor Defense için.",

	-- Step 7: Gather Peacebloom and Silverleaf until Herbalism 15
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {skill:182} Herbalism
	["Gather {item:2447} and {item:765} until {skill:182} 15"] = "{skill:182} 15 olana kadar {item:2447} ve {item:765} topla",
	["Part of what the next crafts need; the rest after."] = "Sıradaki üretimlerin ihtiyacının bir kısmı; kalanı sonra.",

	-- Step 8: Gather Peacebloom, Silverleaf and Earthroot until Herbalism 50
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {skill:182} Herbalism
	["Gather {item:2447}, {item:765} and {item:2449} until {skill:182} 50"] = "{skill:182} 50 olana kadar {item:2447}, {item:765} ve {item:2449} topla",

	-- Step 9: Gather 45 Silverleaf
	-- {item:765} Silverleaf
	["Gather 45 {item:765}"] = "45 {item:765} topla",

	-- Step 10: Gather 45 Peacebloom
	-- {item:2447} Peacebloom
	["Gather 45 {item:2447}"] = "45 {item:2447} topla",

	-- Step 11: Craft 45 Elixirs of Minor Defense until 55
	["Craft 45 Elixirs of Minor Defense until 55"] = "55'e kadar 45 Elixir of Minor Defense üret",

	-- Step 12: Buy 98 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 98 Empty Vials"] = "98 Empty Vial satın al",
	["For the crafts to 150."] = "150'ye kadarki üretimler için.",

	-- Step 13: Gather 10 Mageroyal
	-- {item:785} Mageroyal
	["Gather 10 {item:785}"] = "10 {item:785} topla",
	-- plural, as words: Minor Mana Potions = {spell:2331} Minor Mana Potion
	["For 10 Minor Mana Potions."] = "10 Minor Mana Potion için.",

	-- Step 14: Gather 10 Peacebloom
	-- {item:2447} Peacebloom
	["Gather 10 {item:2447}"] = "10 {item:2447} topla",

	-- Step 15: Train Journeyman Alchemy
	-- {skill:171} Alchemy
	["Train Journeyman {skill:171}"] = "Journeyman {skill:171} öğren",

	-- Step 16: Train Journeyman Herbalism
	-- {skill:182} Herbalism
	["Train Journeyman {skill:182}"] = "Journeyman {skill:182} eğitimini al",

	-- Step 17: Learn Minor Mana Potion
	-- {spell:2331} Minor Mana Potion
	["Learn {spell:2331}"] = "{spell:2331} öğren",

	-- Step 18: Learn Elixir of Minor Fortitude
	-- {spell:2334} Elixir of Minor Fortitude
	["Learn {spell:2334}"] = "{spell:2334} öğren",
	["For 65-90: taught now, saving a trip."] = "65-90 için: şimdi öğren, bir yolculuktan kurtulursun.",

	-- Step 19: Craft 10 Minor Mana Potions until 65
	-- plural, as words: Minor Mana Potions = {spell:2331} Minor Mana Potion
	["Craft 10 Minor Mana Potions until 65"] = "65'e kadar 10 Minor Mana Potion üret",

	-- Step 20: Buy 28 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 28 Empty Vials"] = "",
	["For 28 Elixirs of Minor Fortitude."] = "28 Elixir of Minor Fortitude için.",

	-- Step 21: Gather Peacebloom, Silverleaf, Earthroot and Mageroyal until Herbalism 70
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {skill:182} Herbalism
	["Gather {item:2447}, {item:765}, {item:2449} and {item:785} until {skill:182} 70"] = "{skill:182} 70 olana kadar {item:2447}, {item:765}, {item:2449} ve {item:785} topla",

	-- Step 22: Gather 28 Peacebloom
	-- {item:2447} Peacebloom
	["Gather 28 {item:2447}"] = "28 {item:2447} topla",

	-- Step 23: Gather 56 Earthroot
	-- {item:2449} Earthroot
	["Gather 56 {item:2449}"] = "56 {item:2449} topla",

	-- Step 24: Learn Elixir of Minor Fortitude
	["Taught at 55, earlier in the guide."] = "Rehberin önceki kısmında, 55'te öğrenildi.",

	-- Step 25: Craft 28 Elixirs of Minor Fortitude until 90
	["Craft 28 Elixirs of Minor Fortitude until 90"] = "90'a kadar 28 Elixir of Minor Fortitude üret",
	["No points past 75 until Journeyman is trained."] = "Journeyman öğrenilene kadar 75'ten sonra puan gelmez.",

	-- Step 26: Buy 30 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 30 Empty Vials"] = "",
	["For 30 Elixirs of Wisdom."] = "30 Elixir of Wisdom için.",

	-- Step 27: Gather Peacebloom, Silverleaf, Earthroot and Mageroyal until Herbalism 100
	-- {item:2447} Peacebloom · {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {skill:182} Herbalism
	["Gather {item:2447}, {item:765}, {item:2449} and {item:785} until {skill:182} 100"] = "{skill:182} 100 olana kadar {item:2447}, {item:765}, {item:2449} ve {item:785} topla",

	-- Step 28: Gather Silverleaf, Earthroot, Mageroyal, Briarthorn, Stranglekelp and Bruiseweed until Herbalism 115
	-- {item:765} Silverleaf · {item:2449} Earthroot · {item:785} Mageroyal · {item:2450} Briarthorn · {item:2453} Bruiseweed · {skill:182} Herbalism
	["Gather {item:765}, {item:2449}, {item:785}, {item:2450}, Stranglekelp and {item:2453} until {skill:182} 115"] = "{skill:182} 115 olana kadar {item:765}, {item:2449}, {item:785}, {item:2450}, Stranglekelp ve {item:2453} topla",

	-- Step 29: Gather 30 Mageroyal
	-- {item:785} Mageroyal
	["Gather 30 {item:785}"] = "30 {item:785} topla",

	-- Step 30: Gather Mageroyal, Briarthorn, Stranglekelp, Bruiseweed and Wild Steelbloom until Herbalism 125
	-- {item:785} Mageroyal · {item:2450} Briarthorn · {object:2045} Stranglekelp · {item:2453} Bruiseweed · {skill:182} Herbalism
	["Gather {item:785}, {item:2450}, {object:2045}, {item:2453} and Wild Steelbloom until {skill:182} 125"] = "{skill:182} 125 olana kadar {item:785}, {item:2450}, {object:2045}, {item:2453} ve Wild Steelbloom topla",

	-- Step 31: Gather Mageroyal, Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom and Kingsblood until Herbalism 150
	-- {item:785} Mageroyal · {item:2450} Briarthorn · {object:2045} Stranglekelp · {item:2453} Bruiseweed · {item:3356} Kingsblood · {skill:182} Herbalism
	["Gather {item:785}, {item:2450}, {object:2045}, {item:2453}, Wild Steelbloom and {item:3356} until {skill:182} 150"] = "{skill:182} 150 olana kadar {item:785}, {item:2450}, {object:2045}, {item:2453}, Wild Steelbloom ve {item:3356} topla",

	-- Step 32: Train Expert Herbalism
	-- {skill:182} Herbalism
	["Train Expert {skill:182}"] = "Expert {skill:182} eğitimini al",

	-- Step 33: Gather Briarthorn, Bruiseweed, Wild Steelbloom, Kingsblood and Liferoot until Herbalism 160
	-- {item:2450} Briarthorn · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {skill:182} Herbalism
	["Gather {item:2450}, {item:2453}, {object:1623}, {item:3356} and {item:3357} until {skill:182} 160"] = "{skill:182} 160 olana kadar {item:2450}, {item:2453}, {object:1623}, {item:3356} ve {item:3357} topla",

	-- Step 34: Gather Briarthorn, Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot and Fadeleaf until Herbalism 170
	-- {item:2450} Briarthorn · {object:2045} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {skill:182} Herbalism
	["Gather {item:2450}, {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357} and {item:3818} until {skill:182} 170"] = "{skill:182} 170 olana kadar {item:2450}, {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357} ve {item:3818} topla",

	-- Step 35: Gather 60 Briarthorn
	-- {item:2450} Briarthorn
	["Gather 60 {item:2450}"] = "60 {item:2450} topla",

	-- Step 36: Learn Elixir of Wisdom
	-- {spell:3171} Elixir of Wisdom
	["Learn {spell:3171}"] = "{spell:3171} öğren",

	-- Step 37: Craft 30 Elixirs of Wisdom until 120
	["Craft 30 Elixirs of Wisdom until 120"] = "120'ye kadar 30 Elixir of Wisdom üret",

	-- Step 38: Buy 10 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 10 Empty Vials"] = "",
	-- plural, as words: Lesser Mana Potions = {spell:3173} Lesser Mana Potion
	["For 10 Lesser Mana Potions."] = "10 Lesser Mana Potion için.",

	-- Step 40: Gather 10 Stranglekelp
	-- {object:2045} Stranglekelp
	["Gather 10 {object:2045}"] = "10 {object:2045} topla",

	-- Step 41: Learn Lesser Mana Potion
	-- {spell:3173} Lesser Mana Potion
	["Learn {spell:3173}"] = "{spell:3173} öğren",

	-- Step 42: Craft 10 Lesser Mana Potions until 130
	-- plural, as words: Lesser Mana Potions = {spell:3173} Lesser Mana Potion
	["Craft 10 Lesser Mana Potions until 130"] = "130'a kadar 10 Lesser Mana Potion üret",

	-- Step 43: Buy 20 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 20 Empty Vials"] = "",
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["For 20 Fire Oils."] = "20 Fire Oil için.",

	-- Step 44: Get 40 Firefin Snapper
	-- {item:6359} Firefin Snapper
	["Get 40 {item:6359}"] = "40 {item:6359} edin",

	-- Step 45: Learn Fire Oil
	-- {spell:7837} Fire Oil
	["Learn {spell:7837}"] = "{spell:7837} öğren",

	-- Step 46: Craft 20 Fire Oils · keep 30 for the Elixirs of Fire Power
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["Craft 20 Fire Oils · keep 30 for the Elixirs of Fire Power"] = "20 Fire Oil üret · 30 tanesini Elixir of Fire Power'lar için sakla",
	["Each craft makes 2 oils."] = "Her üretim 2 yağ verir.",

	-- Step 47: Buy 87 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 87 Leaded Vials"] = "87 Leaded Vial satın al",
	["For the crafts to 225."] = "225'e kadarki üretimler için.",

	-- Step 48: Gather 15 Kingsblood
	-- {item:3356} Kingsblood
	["Gather 15 {item:3356}"] = "15 {item:3356} topla",
	["For 15 Elixirs of Fire Power."] = "15 Elixir of Fire Power için.",

	-- Step 49: Train Expert Alchemy
	-- {skill:171} Alchemy
	["Train Expert {skill:171}"] = "Expert {skill:171} öğren",

	-- Step 50: Learn Elixir of Fire Power
	-- {spell:7845} Elixir of Fire Power
	["Learn {spell:7845}"] = "{spell:7845} öğren",

	-- Step 51: Get 30 Firefin Snapper
	-- {item:6359} Firefin Snapper
	["Get 30 {item:6359}"] = "",
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["For 15 Fire Oils, if yours are gone."] = "",

	-- Step 52: Buy 15 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 15 Empty Vials"] = "",

	-- Step 53: Learn Fire Oil
	["Taught at 130, earlier in the guide."] = "",

	-- Step 54: Craft 15 Fire Oils
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["Craft 15 Fire Oils"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 55: Craft 15 Elixirs of Fire Power until 165
	["Craft 15 Elixirs of Fire Power until 165"] = "165'e kadar 15 Elixir of Fire Power üret",

	-- Step 56: Buy 36 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 36 Leaded Vials"] = "",
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["For 36 Mana Potions."] = "36 Mana Potion için.",

	-- Step 57: Gather 36 Kingsblood
	-- {item:3356} Kingsblood
	["Gather 36 {item:3356}"] = "36 {item:3356} topla",
	-- {skill:182} Herbalism
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["For 36 Mana Potions. {skill:182} 170 to 176 on the way."] = "36 Mana Potion için. Yolda {skill:182} 170'ten 176'ya çıkar.",

	-- Step 58: Gather 36 Stranglekelp
	-- {object:2045} Stranglekelp
	["Gather 36 {object:2045}"] = "36 {object:2045} topla",

	-- Step 59: Learn Mana Potion
	-- {spell:3452} Mana Potion
	["Learn {spell:3452}"] = "{spell:3452} öğren",

	-- Step 60: Craft 36 Mana Potions until 195
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["Craft 36 Mana Potions until 195"] = "195'e kadar 36 Mana Potion üret",

	-- Step 61: Buy 36 Leaded Vials
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["For 36 Nature Protection Potions."] = "36 Nature Protection Potion için.",

	-- Step 62: Gather Stranglekelp, Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf and Goldthorn until Herbalism 185
	-- {object:2045} Stranglekelp · {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {skill:182} Herbalism
	["Gather {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818} and {item:3821} until {skill:182} 185"] = "{skill:182} 185 olana kadar {object:2045}, {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818} ve {item:3821} topla",

	-- Step 63: Gather Bruiseweed, Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn and Khadgar's Whisker until Herbalism 200
	-- {item:2453} Bruiseweed · {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {skill:182} Herbalism
	["Gather {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} and Khadgar's Whisker until {skill:182} 200"] = "{skill:182} 200 olana kadar {item:2453}, {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} ve Khadgar's Whisker topla",

	-- Step 64: Gather 36 Liferoot
	-- {item:3357} Liferoot
	["Gather 36 {item:3357}"] = "36 {item:3357} topla",

	-- Step 66: Buy Recipe: Nature Protection Potion · Alchemist Pestlezugg, Glyx Brewright or Logannas
	-- {item:6057} Recipe: Nature Protection Potion · {npc:5594} Alchemist Pestlezugg · {npc:2848} Glyx Brewright · {npc:8157} Logannas
	["Buy {item:6057} · {npc:5594}, {npc:2848} or {npc:8157}"] = "{item:6057} satın al · {npc:5594}, {npc:2848} ya da {npc:8157}",
	["It binds when picked up."] = "Alındığında bağlanır.",

	-- Step 67: Buy Recipe: Nature Protection Potion · Alchemist Pestlezugg, Glyx Brewright or Bronk
	-- {item:6057} Recipe: Nature Protection Potion · {npc:5594} Alchemist Pestlezugg · {npc:2848} Glyx Brewright · {npc:8158} Bronk
	["Buy {item:6057} · {npc:5594}, {npc:2848} or {npc:8158}"] = "{item:6057} satın al · {npc:5594}, {npc:2848} ya da {npc:8158}",

	-- Step 68: Use Recipe: Nature Protection Potion
	-- {item:6057} Recipe: Nature Protection Potion
	["Use {item:6057}"] = "{item:6057} kullan",
	-- {item:6052} Nature Protection Potion
	["It teaches {item:6052}."] = "{item:6052} yapımını öğretir.",

	-- Step 69: Train Artisan Herbalism
	-- {skill:182} Herbalism
	["Train Artisan {skill:182}"] = "Artisan {skill:182} eğitimini al",

	-- Step 70: Craft 36 Nature Protection Potions until 225
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["Craft 36 Nature Protection Potions until 225"] = "225'e kadar 36 Nature Protection Potion üret",

	-- Step 71: Buy 73 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 73 Leaded Vials"] = "73 Leaded Vial satın al",
	["For the crafts to 300."] = "300'e kadarki üretimler için.",

	-- Step 72: Buy 69 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 69 Crystal Vials"] = "69 Crystal Vial satın al",

	-- Step 73: Gather Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn and Khadgar's Whisker until Herbalism 210
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {skill:182} Herbalism
	["Gather {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} and Khadgar's Whisker until {skill:182} 210"] = "{skill:182} 210 olana kadar {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821} ve Khadgar's Whisker topla",

	-- Step 74: Gather Wild Steelbloom, Kingsblood, Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker and Purple Lotus until Herbalism 230
	-- {object:1623} Wild Steelbloom · {item:3356} Kingsblood · {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {item:8831} Purple Lotus · {skill:182} Herbalism
	["Gather {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821}, Khadgar's Whisker and {item:8831} until {skill:182} 230"] = "{skill:182} 230 olana kadar {object:1623}, {item:3356}, {item:3357}, {item:3818}, {item:3821}, Khadgar's Whisker ve {item:8831} topla",

	-- Step 75: Gather 26 Liferoot
	-- {item:3357} Liferoot
	["Gather 26 {item:3357}"] = "26 {item:3357} topla",
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["For 26 Nature Protection Potions."] = "26 Nature Protection Potion için.",

	-- Step 76: Gather 26 Stranglekelp
	-- {object:2045} Stranglekelp
	["Gather 26 {object:2045}"] = "26 {object:2045} topla",

	-- Step 77: Train Artisan Alchemy
	-- {skill:171} Alchemy
	["Train Artisan {skill:171}"] = "Artisan {skill:171} öğren",

	-- Step 80: Use Recipe: Nature Protection Potion
	["Taught at 195, earlier in the guide."] = "Rehberin önceki kısmında, 195'te öğrenildi.",

	-- Step 81: Craft 26 Nature Protection Potions until 235
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["Craft 26 Nature Protection Potions until 235"] = "235'e kadar 26 Nature Protection Potion üret",
	["Green for the last 5 points: a few extra may be needed."] = "Son 5 puan için yeşil: birkaç tane fazladan gerekebilir.",

	-- Step 82: Buy 15 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 15 Crystal Vials"] = "",
	["For 15 Elixirs of Greater Intellect."] = "15 Elixir of Greater Intellect için.",

	-- Step 83: Gather 15 Khadgar's Whisker
	-- {object:2043} Khadgar's Whisker
	["Gather 15 {object:2043}"] = "15 {object:2043} topla",

	-- Step 84: Gather Liferoot, Fadeleaf, Goldthorn, Khadgar's Whisker, Purple Lotus and Sungrass until Herbalism 260
	-- {item:3357} Liferoot · {item:3818} Fadeleaf · {item:3821} Goldthorn · {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {skill:182} Herbalism
	["Gather {item:3357}, {item:3818}, {item:3821}, {object:2043}, {item:8831} and {item:8838} until {skill:182} 260"] = "{skill:182} 260 olana kadar {item:3357}, {item:3818}, {item:3821}, {object:2043}, {item:8831} ve {item:8838} topla",
	-- {skill:182} Herbalism
	["The next crafts need {skill:182} 260."] = "Sıradaki üretimler {skill:182} 260 ister.",

	-- Step 85: Gather Goldthorn, Khadgar's Whisker, Purple Lotus, Sungrass and Golden Sansam until Herbalism 270
	-- {item:3821} Goldthorn · {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:13464} Golden Sansam · {skill:182} Herbalism
	["Gather {item:3821}, {object:2043}, {item:8831}, {item:8838} and {item:13464} until {skill:182} 270"] = "{skill:182} 270 olana kadar {item:3821}, {object:2043}, {item:8831}, {item:8838} ve {item:13464} topla",

	-- Step 86: Gather Khadgar's Whisker, Purple Lotus, Sungrass, Golden Sansam and Dreamfoil until Herbalism 280
	-- {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {skill:182} Herbalism
	["Gather {object:2043}, {item:8831}, {item:8838}, {item:13464} and {item:13463} until {skill:182} 280"] = "{skill:182} 280 olana kadar {object:2043}, {item:8831}, {item:8838}, {item:13464} ve {item:13463} topla",

	-- Step 87: Gather Khadgar's Whisker, Purple Lotus, Sungrass, Golden Sansam, Dreamfoil and Mountain Silversage until Herbalism 285
	-- {object:2043} Khadgar's Whisker · {item:8831} Purple Lotus · {item:8838} Sungrass · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {skill:182} Herbalism
	["Gather {object:2043}, {item:8831}, {item:8838}, {item:13464}, {item:13463} and {item:13465} until {skill:182} 285"] = "{skill:182} 285 olana kadar {object:2043}, {item:8831}, {item:8838}, {item:13464}, {item:13463} ve {item:13465} topla",

	-- Step 88: Gather 15 Blindweed
	-- {item:8839} Blindweed
	["Gather 15 {item:8839}"] = "15 {item:8839} topla",

	-- Step 89: Learn Elixir of Greater Intellect
	-- {spell:11465} Elixir of Greater Intellect
	["Learn {spell:11465}"] = "{spell:11465} öğren",

	-- Step 90: Craft 15 Elixirs of Greater Intellect until 250
	["Craft 15 Elixirs of Greater Intellect until 250"] = "250'ye kadar 15 Elixir of Greater Intellect üret",

	-- Step 91: Buy 47 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 47 Leaded Vials"] = "",
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["For 47 Stonescale Oils."] = "47 Stonescale Oil için.",

	-- Step 92: Get 47 Stonescale Eel
	-- {item:13422} Stonescale Eel
	["Get 47 {item:13422}"] = "47 {item:13422} edin",

	-- Step 93: Learn Stonescale Oil
	-- {spell:17551} Stonescale Oil
	["Learn {spell:17551}"] = "{spell:17551} öğren",

	-- Step 94: Craft 47 Stonescale Oils · keep them all for the elixirs at 265
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["Craft 47 Stonescale Oils · keep them all for the elixirs at 265"] = "47 Stonescale Oil üret · hepsini 265'teki iksirler için sakla",

	-- Step 95: Buy 10 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 10 Crystal Vials"] = "",
	["For 10 Elixirs of Greater Intellect."] = "10 Elixir of Greater Intellect için.",

	-- Step 96: Gather 10 Khadgar's Whisker
	-- {object:2043} Khadgar's Whisker
	["Gather 10 {object:2043}"] = "10 {object:2043} topla",

	-- Step 97: Gather 10 Blindweed
	-- {item:8839} Blindweed
	["Gather 10 {item:8839}"] = "10 {item:8839} topla",

	-- Step 98: Learn Elixir of Greater Intellect
	["Taught at 235, earlier in the guide."] = "Rehberin önceki kısmında, 235'te öğrenildi.",

	-- Step 99: Craft 10 Elixirs of Greater Intellect until 265
	["Craft 10 Elixirs of Greater Intellect until 265"] = "265'e kadar 10 Elixir of Greater Intellect üret",

	-- Step 100: Buy 44 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 44 Crystal Vials"] = "",
	["For 44 Elixirs of Greater Defense."] = "44 Elixir of Greater Defense için.",

	-- Step 101: Gather 44 Sungrass
	-- {item:8838} Sungrass
	["Gather 44 {item:8838}"] = "44 {item:8838} topla",

	-- Step 102: Get 44 Stonescale Eel
	-- {item:13422} Stonescale Eel
	["Get 44 {item:13422}"] = "",
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["For 44 Stonescale Oils, if yours are gone."] = "",

	-- Step 103: Buy 44 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 44 Leaded Vials"] = "",

	-- Step 104: Learn Stonescale Oil
	["Taught at 250, earlier in the guide."] = "Bunu rehberde daha önce, 250'de öğrendin.",

	-- Step 105: Craft 44 Stonescale Oils
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["Craft 44 Stonescale Oils"] = "",

	-- Step 106: Buy Recipe: Elixir of Superior Defense · Soolie Berryfizz
	-- {item:13478} Recipe: Elixir of Superior Defense · {npc:5178} Soolie Berryfizz
	["Buy {item:13478} · {npc:5178}"] = "{item:13478} satın al · {npc:5178}",
	["Despite its name, it teaches Greater Defense."] = "Adına rağmen Greater Defense öğretir.",

	-- Step 107: Buy Recipe: Elixir of Superior Defense · Kor'geld
	-- {item:13478} Recipe: Elixir of Superior Defense · {npc:3348} Kor'geld
	["Buy {item:13478} · {npc:3348}"] = "{item:13478} satın al · {npc:3348}",

	-- Step 108: Use Recipe: Elixir of Superior Defense
	-- {item:13478} Recipe: Elixir of Superior Defense
	["Use {item:13478}"] = "{item:13478} kullan",
	-- {item:13445} Elixir of Greater Defense
	["It teaches {item:13445}."] = "{item:13445} yapımını öğretir.",

	-- Step 109: Gather Purple Lotus, Sungrass, Gromsblood, Golden Sansam, Dreamfoil, Mountain Silversage and Plaguebloom until Herbalism 300
	-- {item:8831} Purple Lotus · {item:8838} Sungrass · {item:8846} Gromsblood · {item:13464} Golden Sansam · {item:13463} Dreamfoil · {item:13465} Mountain Silversage · {item:13466} Plaguebloom · {skill:182} Herbalism
	["Gather {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463}, {item:13465} and {item:13466} until {skill:182} 300"] = "{skill:182} 300 olana kadar {item:8831}, {item:8838}, {item:8846}, {item:13464}, {item:13463}, {item:13465} ve {item:13466} topla",
	-- {skill:182} Herbalism · {skill:171} Alchemy
	["{skill:182} 300 first: the guide ends with {skill:171}."] = "Önce {skill:182} 300 olsun: rehber {skill:171} ile biter.",

	-- Step 110: Craft 44 Elixirs of Greater Defense until 300
	["Craft 44 Elixirs of Greater Defense until 300"] = "300'e kadar 44 Elixir of Greater Defense üret",
	["Yellow from 280: short of 300? A few more do it."] = "280'den itibaren sarı: 300'e ulaşamadın mı? Birkaç tane daha yeter.",
}
