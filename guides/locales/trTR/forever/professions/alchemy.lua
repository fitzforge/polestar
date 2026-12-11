-- Turkish (trTR): the guide forever/professions/alchemy (forever/professions/alchemy.guide).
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

	-- Step 2: Buy 54 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 54 Empty Vials"] = "54 Empty Vial satın al",
	["For the crafts to 55."] = "55'e kadarki üretimler için.",

	-- Step 3: Get 9 Silverleaf
	-- {item:765} Silverleaf
	["Get 9 {item:765}"] = "9 {item:765} edin",
	["For 9 Elixirs of Minor Force."] = "9 Elixir of Minor Force için.",

	-- Step 4: Craft 9 Elixirs of Minor Force until 10
	["Craft 9 Elixirs of Minor Force until 10"] = "10'a kadar 9 Elixir of Minor Force üret",

	-- Step 5: Buy 45 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 45 Empty Vials"] = "",
	["For 45 Elixirs of Minor Defense."] = "45 Elixir of Minor Defense için.",

	-- Step 6: Get 45 Silverleaf
	-- {item:765} Silverleaf
	["Get 45 {item:765}"] = "45 {item:765} edin",

	-- Step 7: Get 45 Peacebloom
	-- {item:2447} Peacebloom
	["Get 45 {item:2447}"] = "45 {item:2447} edin",

	-- Step 8: Craft 45 Elixirs of Minor Defense until 55
	["Craft 45 Elixirs of Minor Defense until 55"] = "55'e kadar 45 Elixir of Minor Defense üret",

	-- Step 9: Buy 98 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 98 Empty Vials"] = "98 Empty Vial satın al",
	["For the crafts to 150."] = "150'ye kadarki üretimler için.",

	-- Step 10: Get 10 Mageroyal
	-- {item:785} Mageroyal
	["Get 10 {item:785}"] = "10 {item:785} edin",
	-- plural, as words: Minor Mana Potions = {spell:2331} Minor Mana Potion
	["For 10 Minor Mana Potions."] = "10 Minor Mana Potion için.",

	-- Step 11: Get 10 Peacebloom
	-- {item:2447} Peacebloom
	["Get 10 {item:2447}"] = "10 {item:2447} edin",

	-- Step 12: Train Journeyman Alchemy
	-- {skill:171} Alchemy
	["Train Journeyman {skill:171}"] = "Journeyman {skill:171} öğren",

	-- Step 13: Learn Minor Mana Potion
	-- {spell:2331} Minor Mana Potion
	["Learn {spell:2331}"] = "{spell:2331} öğren",

	-- Step 14: Learn Elixir of Minor Fortitude
	-- {spell:2334} Elixir of Minor Fortitude
	["Learn {spell:2334}"] = "{spell:2334} öğren",
	["For 65-90: taught now, saving a trip."] = "65-90 için: şimdi öğren, bir yolculuktan kurtulursun.",

	-- Step 15: Craft 10 Minor Mana Potions until 65
	-- plural, as words: Minor Mana Potions = {spell:2331} Minor Mana Potion
	["Craft 10 Minor Mana Potions until 65"] = "65'e kadar 10 Minor Mana Potion üret",

	-- Step 16: Buy 28 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 28 Empty Vials"] = "",
	["For 28 Elixirs of Minor Fortitude."] = "28 Elixir of Minor Fortitude için.",

	-- Step 17: Get 28 Peacebloom
	-- {item:2447} Peacebloom
	["Get 28 {item:2447}"] = "28 {item:2447} edin",

	-- Step 18: Get 56 Earthroot
	-- {item:2449} Earthroot
	["Get 56 {item:2449}"] = "56 {item:2449} edin",

	-- Step 19: Learn Elixir of Minor Fortitude
	["Taught at 55, earlier in the guide."] = "Rehberin önceki kısmında, 55'te öğrenildi.",

	-- Step 20: Craft 28 Elixirs of Minor Fortitude until 90
	["Craft 28 Elixirs of Minor Fortitude until 90"] = "90'a kadar 28 Elixir of Minor Fortitude üret",
	["No points past 75 until Journeyman is trained."] = "Journeyman öğrenilene kadar 75'ten sonra puan gelmez.",

	-- Step 21: Buy 30 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 30 Empty Vials"] = "",
	["For 30 Elixirs of Wisdom."] = "30 Elixir of Wisdom için.",

	-- Step 22: Get 30 Mageroyal
	-- {item:785} Mageroyal
	["Get 30 {item:785}"] = "30 {item:785} edin",

	-- Step 23: Get 60 Briarthorn
	-- {item:2450} Briarthorn
	["Get 60 {item:2450}"] = "60 {item:2450} edin",

	-- Step 24: Learn Elixir of Wisdom
	-- {spell:3171} Elixir of Wisdom
	["Learn {spell:3171}"] = "{spell:3171} öğren",

	-- Step 25: Craft 30 Elixirs of Wisdom until 120
	["Craft 30 Elixirs of Wisdom until 120"] = "120'ye kadar 30 Elixir of Wisdom üret",

	-- Step 26: Buy 10 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 10 Empty Vials"] = "",
	-- plural, as words: Lesser Mana Potions = {spell:3173} Lesser Mana Potion
	["For 10 Lesser Mana Potions."] = "10 Lesser Mana Potion için.",

	-- Step 28: Get 10 Stranglekelp
	-- {object:2045} Stranglekelp
	["Get 10 {object:2045}"] = "10 {object:2045} edin",

	-- Step 29: Learn Lesser Mana Potion
	-- {spell:3173} Lesser Mana Potion
	["Learn {spell:3173}"] = "{spell:3173} öğren",

	-- Step 30: Craft 10 Lesser Mana Potions until 130
	-- plural, as words: Lesser Mana Potions = {spell:3173} Lesser Mana Potion
	["Craft 10 Lesser Mana Potions until 130"] = "130'a kadar 10 Lesser Mana Potion üret",

	-- Step 31: Buy 20 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 20 Empty Vials"] = "",
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["For 20 Fire Oils."] = "20 Fire Oil için.",

	-- Step 32: Get 40 Firefin Snapper
	-- {item:6359} Firefin Snapper
	["Get 40 {item:6359}"] = "40 {item:6359} edin",

	-- Step 33: Learn Fire Oil
	-- {spell:7837} Fire Oil
	["Learn {spell:7837}"] = "{spell:7837} öğren",

	-- Step 34: Craft 20 Fire Oils · keep 30 for the Elixirs of Fire Power
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["Craft 20 Fire Oils · keep 30 for the Elixirs of Fire Power"] = "20 Fire Oil üret · 30 tanesini Elixir of Fire Power'lar için sakla",
	["Each craft makes 2 oils."] = "Her üretim 2 yağ verir.",

	-- Step 35: Buy 87 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 87 Leaded Vials"] = "87 Leaded Vial satın al",
	["For the crafts to 225."] = "225'e kadarki üretimler için.",

	-- Step 36: Get 15 Kingsblood
	-- {item:3356} Kingsblood
	["Get 15 {item:3356}"] = "15 {item:3356} edin",
	["For 15 Elixirs of Fire Power."] = "15 Elixir of Fire Power için.",

	-- Step 37: Train Expert Alchemy
	-- {skill:171} Alchemy
	["Train Expert {skill:171}"] = "Expert {skill:171} öğren",

	-- Step 38: Learn Elixir of Fire Power
	-- {spell:7845} Elixir of Fire Power
	["Learn {spell:7845}"] = "{spell:7845} öğren",

	-- Step 39: Get 30 Firefin Snapper
	-- {item:6359} Firefin Snapper
	["Get 30 {item:6359}"] = "",
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["For 15 Fire Oils, if yours are gone."] = "",

	-- Step 40: Buy 15 Empty Vials
	-- plural, as words: Empty Vials = {item:3371} Empty Vial
	["Buy 15 Empty Vials"] = "",

	-- Step 41: Learn Fire Oil
	["Taught at 130, earlier in the guide."] = "",

	-- Step 42: Craft 15 Fire Oils
	-- plural, as words: Fire Oils = {item:6371} Fire Oil
	["Craft 15 Fire Oils"] = "",
	["Only if the ones made earlier are gone."] = "",

	-- Step 43: Craft 15 Elixirs of Fire Power until 165
	["Craft 15 Elixirs of Fire Power until 165"] = "165'e kadar 15 Elixir of Fire Power üret",

	-- Step 44: Buy 36 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 36 Leaded Vials"] = "",
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["For 36 Mana Potions."] = "36 Mana Potion için.",

	-- Step 45: Get 36 Kingsblood
	-- {item:3356} Kingsblood
	["Get 36 {item:3356}"] = "36 {item:3356} edin",

	-- Step 46: Get 36 Stranglekelp
	-- {object:2045} Stranglekelp
	["Get 36 {object:2045}"] = "36 {object:2045} edin",

	-- Step 47: Learn Mana Potion
	-- {spell:3452} Mana Potion
	["Learn {spell:3452}"] = "{spell:3452} öğren",

	-- Step 48: Craft 36 Mana Potions until 195
	-- plural, as words: Mana Potions = {spell:3452} Mana Potion
	["Craft 36 Mana Potions until 195"] = "195'e kadar 36 Mana Potion üret",

	-- Step 49: Buy 36 Leaded Vials
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["For 36 Nature Protection Potions."] = "36 Nature Protection Potion için.",

	-- Step 50: Get 36 Liferoot
	-- {item:3357} Liferoot
	["Get 36 {item:3357}"] = "36 {item:3357} edin",

	-- Step 52: Buy Recipe: Nature Protection Potion · Alchemist Pestlezugg, Glyx Brewright or Logannas
	-- {item:6057} Recipe: Nature Protection Potion · {npc:5594} Alchemist Pestlezugg · {npc:2848} Glyx Brewright · {npc:8157} Logannas
	["Buy {item:6057} · {npc:5594}, {npc:2848} or {npc:8157}"] = "{item:6057} satın al · {npc:5594}, {npc:2848} ya da {npc:8157}",
	["It binds when picked up."] = "Alındığında bağlanır.",

	-- Step 53: Buy Recipe: Nature Protection Potion · Alchemist Pestlezugg, Glyx Brewright or Bronk
	-- {item:6057} Recipe: Nature Protection Potion · {npc:5594} Alchemist Pestlezugg · {npc:2848} Glyx Brewright · {npc:8158} Bronk
	["Buy {item:6057} · {npc:5594}, {npc:2848} or {npc:8158}"] = "{item:6057} satın al · {npc:5594}, {npc:2848} ya da {npc:8158}",

	-- Step 54: Use Recipe: Nature Protection Potion
	-- {item:6057} Recipe: Nature Protection Potion
	["Use {item:6057}"] = "{item:6057} kullan",
	-- {item:6052} Nature Protection Potion
	["It teaches {item:6052}."] = "{item:6052} yapımını öğretir.",

	-- Step 55: Craft 36 Nature Protection Potions until 225
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["Craft 36 Nature Protection Potions until 225"] = "225'e kadar 36 Nature Protection Potion üret",

	-- Step 56: Buy 73 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 73 Leaded Vials"] = "73 Leaded Vial satın al",
	["For the crafts to 300."] = "300'e kadarki üretimler için.",

	-- Step 57: Buy 69 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 69 Crystal Vials"] = "69 Crystal Vial satın al",

	-- Step 58: Get 26 Liferoot
	-- {item:3357} Liferoot
	["Get 26 {item:3357}"] = "26 {item:3357} edin",
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["For 26 Nature Protection Potions."] = "26 Nature Protection Potion için.",

	-- Step 59: Get 26 Stranglekelp
	-- {object:2045} Stranglekelp
	["Get 26 {object:2045}"] = "26 {object:2045} edin",

	-- Step 60: Train Artisan Alchemy
	-- {skill:171} Alchemy
	["Train Artisan {skill:171}"] = "Artisan {skill:171} öğren",

	-- Step 63: Use Recipe: Nature Protection Potion
	["Taught at 195, earlier in the guide."] = "Rehberin önceki kısmında, 195'te öğrenildi.",

	-- Step 64: Craft 26 Nature Protection Potions until 235
	-- plural, as words: Nature Protection Potions = {item:6052} Nature Protection Potion
	["Craft 26 Nature Protection Potions until 235"] = "235'e kadar 26 Nature Protection Potion üret",
	["Green for the last 5 points: a few extra may be needed."] = "Son 5 puan için yeşil: birkaç tane fazladan gerekebilir.",

	-- Step 65: Buy 15 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 15 Crystal Vials"] = "",
	["For 15 Elixirs of Greater Intellect."] = "15 Elixir of Greater Intellect için.",

	-- Step 66: Get 15 Khadgar's Whisker
	-- {object:2043} Khadgar's Whisker
	["Get 15 {object:2043}"] = "15 {object:2043} edin",

	-- Step 67: Get 15 Blindweed
	-- {item:8839} Blindweed
	["Get 15 {item:8839}"] = "15 {item:8839} edin",

	-- Step 68: Learn Elixir of Greater Intellect
	-- {spell:11465} Elixir of Greater Intellect
	["Learn {spell:11465}"] = "{spell:11465} öğren",

	-- Step 69: Craft 15 Elixirs of Greater Intellect until 250
	["Craft 15 Elixirs of Greater Intellect until 250"] = "250'ye kadar 15 Elixir of Greater Intellect üret",

	-- Step 70: Buy 47 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 47 Leaded Vials"] = "",
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["For 47 Stonescale Oils."] = "47 Stonescale Oil için.",

	-- Step 71: Get 47 Stonescale Eel
	-- {item:13422} Stonescale Eel
	["Get 47 {item:13422}"] = "47 {item:13422} edin",

	-- Step 72: Learn Stonescale Oil
	-- {spell:17551} Stonescale Oil
	["Learn {spell:17551}"] = "{spell:17551} öğren",

	-- Step 73: Craft 47 Stonescale Oils · keep them all for the elixirs at 265
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["Craft 47 Stonescale Oils · keep them all for the elixirs at 265"] = "47 Stonescale Oil üret · hepsini 265'teki iksirler için sakla",

	-- Step 74: Buy 10 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 10 Crystal Vials"] = "",
	["For 10 Elixirs of Greater Intellect."] = "10 Elixir of Greater Intellect için.",

	-- Step 75: Get 10 Khadgar's Whisker
	-- {object:2043} Khadgar's Whisker
	["Get 10 {object:2043}"] = "10 {object:2043} edin",

	-- Step 76: Get 10 Blindweed
	-- {item:8839} Blindweed
	["Get 10 {item:8839}"] = "10 {item:8839} edin",

	-- Step 77: Learn Elixir of Greater Intellect
	["Taught at 235, earlier in the guide."] = "Rehberin önceki kısmında, 235'te öğrenildi.",

	-- Step 78: Craft 10 Elixirs of Greater Intellect until 265
	["Craft 10 Elixirs of Greater Intellect until 265"] = "265'e kadar 10 Elixir of Greater Intellect üret",

	-- Step 79: Buy 44 Crystal Vials
	-- plural, as words: Crystal Vials = {item:8925} Crystal Vial
	["Buy 44 Crystal Vials"] = "",
	["For 44 Elixirs of Greater Defense."] = "44 Elixir of Greater Defense için.",

	-- Step 80: Get 44 Sungrass
	-- {item:8838} Sungrass
	["Get 44 {item:8838}"] = "44 {item:8838} edin",

	-- Step 81: Get 44 Stonescale Eel
	-- {item:13422} Stonescale Eel
	["Get 44 {item:13422}"] = "",
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["For 44 Stonescale Oils, if yours are gone."] = "",

	-- Step 82: Buy 44 Leaded Vials
	-- plural, as words: Leaded Vials = {item:3372} Leaded Vial
	["Buy 44 Leaded Vials"] = "",

	-- Step 83: Learn Stonescale Oil
	["Taught at 250, earlier in the guide."] = "Bunu rehberde daha önce, 250'de öğrendin.",

	-- Step 84: Craft 44 Stonescale Oils
	-- plural, as words: Stonescale Oils = {item:13423} Stonescale Oil
	["Craft 44 Stonescale Oils"] = "",

	-- Step 85: Buy Recipe: Elixir of Superior Defense · Soolie Berryfizz
	-- {item:13478} Recipe: Elixir of Superior Defense · {npc:5178} Soolie Berryfizz
	["Buy {item:13478} · {npc:5178}"] = "{item:13478} satın al · {npc:5178}",
	["Despite its name, it teaches Greater Defense."] = "Adına rağmen Greater Defense öğretir.",

	-- Step 86: Buy Recipe: Elixir of Superior Defense · Kor'geld
	-- {item:13478} Recipe: Elixir of Superior Defense · {npc:3348} Kor'geld
	["Buy {item:13478} · {npc:3348}"] = "{item:13478} satın al · {npc:3348}",

	-- Step 87: Use Recipe: Elixir of Superior Defense
	-- {item:13478} Recipe: Elixir of Superior Defense
	["Use {item:13478}"] = "{item:13478} kullan",
	-- {item:13445} Elixir of Greater Defense
	["It teaches {item:13445}."] = "{item:13445} yapımını öğretir.",

	-- Step 88: Craft 44 Elixirs of Greater Defense until 300
	["Craft 44 Elixirs of Greater Defense until 300"] = "300'e kadar 44 Elixir of Greater Defense üret",
	["Yellow from 280: short of 300? A few more do it."] = "280'den itibaren sarı: 300'e ulaşamadın mı? Birkaç tane daha yeter.",
}
