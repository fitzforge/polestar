-- Spanish (Latin America) (esMX): the guide forever/professions/mining-blacksmithing (forever/professions/mining-blacksmithing.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Blacksmithing
	-- {skill:164} Blacksmithing
	["Learn {skill:164}"] = "",
	["No character level needed."] = "",

	-- Step 2: Buy a Blacksmith Hammer
	-- {item:5956} Blacksmith Hammer
	["Buy a {item:5956}"] = "",
	["A tool: it stays in your bags; most recipes need it."] = "",

	-- Step 3: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "",

	-- Step 4: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "",
	["A tool: it stays in your bags, and mining needs it."] = "",

	-- Step 5: Mine Chunk of Amber and Copper until Mining 50
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 50"] = "",
	["Part of what the next crafts need; the rest after."] = "",

	-- Step 6: Mine Chunk of Amber and Copper until Mining 65
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 65"] = "",

	-- Step 7: Mine 198 Rough Stone
	-- {item:2835} Rough Stone
	["Mine 198 {item:2835}"] = "",
	["For the crafts to 75."] = "",

	-- Step 8: Craft 30 Rough Sharpening Stones until 25
	-- plural, as words: Rough Sharpening Stones = {spell:2660} Rough Sharpening Stone
	["Craft 30 Rough Sharpening Stones until 25"] = "",

	-- Step 9: Learn Rough Grinding Stone
	-- {spell:3320} Rough Grinding Stone
	["Learn {spell:3320}"] = "",

	-- Step 10: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "",

	-- Step 11: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "",

	-- Step 12: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "",

	-- Step 13: Craft 84 Rough Grinding Stones until 75
	-- plural, as words: Rough Grinding Stones = {spell:3320} Rough Grinding Stone
	["Craft 84 Rough Grinding Stones until 75"] = "",

	-- Step 14: Mine Copper and Tin until Mining 125
	-- {skill:186} Mining
	["Mine Copper and Tin until {skill:186} 125"] = "",

	-- Step 15: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "",

	-- Step 16: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "",

	-- Step 17: Mine Tin, Silver and Iron until Mining 155
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 155"] = "",

	-- Step 18: Mine 120 Coarse Stone
	-- {item:2836} Coarse Stone
	["Mine 120 {item:2836}"] = "",
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["For 60 Coarse Grinding Stones."] = "",

	-- Step 19: Train Journeyman Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Journeyman {skill:164}"] = "",
	["Needs level 10."] = "",

	-- Step 20: Learn Smelt Gold
	-- {spell:3308} Smelt Gold
	["Learn {spell:3308}"] = "",

	-- Step 21: Learn Coarse Grinding Stone
	-- {spell:3326} Coarse Grinding Stone
	["Learn {spell:3326}"] = "",

	-- Step 22: Craft 60 Coarse Grinding Stones · keep them for the bracers and gauntlets
	-- plural, as words: Coarse Grinding Stones = {spell:3326} Coarse Grinding Stone
	["Craft 60 Coarse Grinding Stones · keep them for the bracers and gauntlets"] = "",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 84."] = "",

	-- Step 23: Mine 46 Copper Ore and 46 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 46 {item:2770} and 46 {item:2771}"] = "",
	["For the crafts to 100."] = "",

	-- Step 24: Learn Smelt Tin
	-- {skill:186} Mining
	["Taught at {skill:186} 65, earlier in the guide."] = "",

	-- Step 26: Go to a forge
	["Go to a forge"] = "",
	["Smelting needs a forge."] = "",
	["Forge"] = "",

	-- Step 27: Smelt 46 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 46 Copper Bars · Professions tab (K by default)"] = "",

	-- Step 28: Smelt 46 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 46 Tin Bars · Professions tab (K by default)"] = "",

	-- Step 29: Smelt 46 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 46 Bronze Bars · Professions tab (K by default)"] = "",

	-- Step 30: Learn Rough Bronze Leggings
	-- {spell:2668} Rough Bronze Leggings
	["Learn {spell:2668}"] = "",

	-- Step 31: Go to an anvil
	["Go to an anvil"] = "",
	["Anvil"] = "",

	-- Step 32: Craft 11 Rough Bronze Leggings until 95
	-- {spell:2668} Rough Bronze Leggings
	["Craft 11 {spell:2668} until 95"] = "",
	["These carry on from wherever the stones left you."] = "",

	-- Step 33: Learn Patterned Bronze Bracers
	-- {spell:2672} Patterned Bronze Bracers
	["Learn {spell:2672}"] = "",

	-- Step 35: Craft 5 Patterned Bronze Bracers until 100
	-- {spell:2672} Patterned Bronze Bracers
	["Craft 5 {spell:2672} until 100"] = "",

	-- Step 36: Mine Tin, Silver and Iron until Mining 175
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 175"] = "",

	-- Step 37: Mine 90 Heavy Stone
	-- {item:2838} Heavy Stone
	["Mine 90 {item:2838}"] = "",
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["For 30 Heavy Grinding Stones."] = "",

	-- Step 38: Learn Heavy Grinding Stone
	-- {spell:3337} Heavy Grinding Stone
	["Learn {spell:3337}"] = "",

	-- Step 39: Craft 30 Heavy Grinding Stones · keep them for the bracers at 185
	-- plural, as words: Heavy Grinding Stones = {spell:3337} Heavy Grinding Stone
	["Craft 30 Heavy Grinding Stones · keep them for the bracers at 185"] = "",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 115."] = "",

	-- Step 40: Mine 25 Copper Ore and 25 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 25 {item:2770} and 25 {item:2771}"] = "",
	-- {spell:2672} Patterned Bronze Bracers
	["For 10 {spell:2672}."] = "",

	-- Step 44: Smelt 25 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 25 Copper Bars · Professions tab (K by default)"] = "",

	-- Step 45: Smelt 25 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 25 Tin Bars · Professions tab (K by default)"] = "",

	-- Step 46: Smelt 25 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 25 Bronze Bars · Professions tab (K by default)"] = "",

	-- Step 47: Learn Patterned Bronze Bracers
	["Taught at 95, earlier in the guide."] = "",

	-- Step 49: Craft 10 Patterned Bronze Bracers until 125
	-- {spell:2672} Patterned Bronze Bracers
	["Craft 10 {spell:2672} until 125"] = "",

	-- Step 50: Mine 60 Copper Ore and 60 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 60 {item:2770} and 60 {item:2771}"] = "",
	-- {spell:3333} Silvered Bronze Gauntlets
	["For 15 {spell:3333}."] = "",

	-- Step 54: Smelt 60 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 60 Copper Bars · Professions tab (K by default)"] = "",

	-- Step 55: Smelt 60 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 60 Tin Bars · Professions tab (K by default)"] = "",

	-- Step 56: Smelt 60 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 60 Bronze Bars · Professions tab (K by default)"] = "",

	-- Step 57: Get 15 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 15 Silver Bars"] = "",

	-- Step 58: Learn Silvered Bronze Gauntlets
	-- {spell:3333} Silvered Bronze Gauntlets
	["Learn {spell:3333}"] = "",

	-- Step 60: Craft 15 Silvered Bronze Gauntlets until 140
	-- {spell:3333} Silvered Bronze Gauntlets
	["Craft 15 {spell:3333} until 140"] = "",
	-- {item:2842} Silver Bar
	-- plural, as words: Bronze Warhammers = {item:7956} Bronze Warhammer
	["{item:2842} dear? 15 Bronze Warhammers reach 140 too."] = "",

	-- Step 61: Buy 40 Green Dye
	-- {item:2605} Green Dye
	["Buy 40 {item:2605}"] = "",
	-- {spell:3501} Green Iron Bracers
	["For 40 {spell:3501}."] = "",

	-- Step 62: Mine 240 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 240 {item:2772}"] = "",

	-- Step 63: Learn Smelt Iron
	-- {skill:186} Mining
	["Taught at {skill:186} 125, earlier in the guide."] = "",

	-- Step 65: Smelt 240 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 240 Iron Bars · Professions tab (K by default)"] = "",

	-- Step 66: Train Expert Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Expert {skill:164}"] = "",
	["Needs level 20."] = "",

	-- Step 67: Learn Green Iron Bracers
	-- {spell:3501} Green Iron Bracers
	["Learn {spell:3501}"] = "",

	-- Step 69: Craft 40 Green Iron Bracers until 175
	-- {spell:3501} Green Iron Bracers
	["Craft 40 {spell:3501} until 175"] = "",

	-- Step 70: Mine Iron, Gold and Mithril until Mining 200
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 200"] = "",

	-- Step 71: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "",

	-- Step 72: Mine 60 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 60 {item:7912}"] = "",
	-- {skill:186} Mining
	["For the crafts to 185. {skill:186} 200 to 222 on the way."] = "",

	-- Step 73: Learn Solid Grinding Stone
	-- {spell:9920} Solid Grinding Stone
	["Learn {spell:9920}"] = "",

	-- Step 74: Learn Solid Sharpening Stone
	-- {spell:9918} Solid Sharpening Stone
	["Learn {spell:9918}"] = "",
	["For 180-185: taught now, saving a trip."] = "",

	-- Step 75: Learn Golden Scale Bracers
	-- {spell:7223} Golden Scale Bracers
	["Learn {spell:7223}"] = "",
	["For 185-195: taught now, saving a trip."] = "",

	-- Step 76: Craft 8 Solid Grinding Stones · keep them for 210
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 8 Solid Grinding Stones · keep them for 210"] = "",
	-- {skill:164} Blacksmithing
	["They take {skill:164} to about 180."] = "",

	-- Step 77: Craft 28 Solid Sharpening Stones until 185
	-- plural, as words: Solid Sharpening Stones = {item:7964} Solid Sharpening Stone
	["Craft 28 Solid Sharpening Stones until 185"] = "",
	["Green from 180: short of 185? A few more do it."] = "",

	-- Step 78: Buy 75 Coal
	["Buy 75 Coal"] = "",
	-- {item:3859} Steel Bar
	["Smelting {item:3859} takes 1 Coal a bar."] = "",

	-- Step 79: Learn Smelt Steel
	-- {spell:3569} Smelt Steel
	["Learn {spell:3569}"] = "",
	["The bars next are smelted from what you mine."] = "",

	-- Step 80: Mine 75 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 75 {item:2772}"] = "",
	-- {item:6040} Golden Scale Bracers
	["For 15 {item:6040}."] = "",

	-- Step 82: Learn Smelt Steel
	-- {skill:186} Mining
	["Taught at {skill:186} 165, earlier in the guide."] = "",

	-- Step 84: Smelt 75 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 75 Iron Bars · Professions tab (K by default)"] = "",

	-- Step 85: Smelt 75 Steel Bars · Professions tab (K by default)
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Smelt 75 Steel Bars · Professions tab (K by default)"] = "",

	-- Step 86: Learn Golden Scale Bracers
	["Taught at 175, earlier in the guide."] = "",

	-- Step 88: Craft 15 Golden Scale Bracers until 195
	-- {item:6040} Golden Scale Bracers
	["Craft 15 {item:6040} until 195"] = "",
	["The Alliance Armorsmithing quest asks for 6 of these."] = "",

	-- Step 89: Learn Smelt Mithril
	-- {spell:10097} Smelt Mithril
	["Learn {spell:10097}"] = "",

	-- Step 90: Mine Iron, Gold and Mithril until Mining 230
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 230"] = "",

	-- Step 91: Mine Gold, Mithril, Dark Iron and Truesilver until Mining 245
	-- {skill:186} Mining
	["Mine Gold, Mithril, Dark Iron and Truesilver until {skill:186} 245"] = "",

	-- Step 92: Mine Mithril, Dark Iron, Truesilver and Small Thorium until Mining 275
	-- {object:147516} Dark Iron (no name in this language: may be words) · {skill:186} Mining
	["Mine Mithril, {object:147516}, Truesilver and Small Thorium until {skill:186} 275"] = "",

	-- Step 93: Mine 204 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 204 {item:3858}"] = "",
	-- {item:7920} Mithril Plate Pants
	["For 17 {item:7920}."] = "",

	-- Step 94: Learn Smelt Mithril
	-- {skill:186} Mining
	["Taught at {skill:186} 175, earlier in the guide."] = "",

	-- Step 96: Smelt 204 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 204 Mithril Bars · Professions tab (K by default)"] = "",

	-- Step 97: Learn Mithril Plate Pants
	-- {spell:9931} Mithril Plate Pants
	["Learn {spell:9931}"] = "",

	-- Step 99: Craft 17 Mithril Plate Pants until 210
	-- {item:7920} Mithril Plate Pants
	["Craft 17 {item:7920} until 210"] = "",
	["Armorsmith or Weaponsmith opens at 200 and level 40."] = "",

	-- Step 100: Train Artisan Blacksmithing
	-- {skill:164} Blacksmithing
	["Train Artisan {skill:164}"] = "",
	["Needs level 35."] = "",

	-- Step 101: Buy Plans: Mithril Spurs at the Auction House
	-- {item:7989} Plans: Mithril Spurs
	["Buy {item:7989} at the Auction House"] = "",
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Saves about 130 Thorium and 150 Mithril Bars."] = "",
	["None listed, or too dear"] = "",

	-- Step 102: Use Plans: Mithril Spurs
	-- {item:7989} Plans: Mithril Spurs
	["Use {item:7989}"] = "",
	-- {item:7969} Mithril Spurs
	["It teaches {item:7969}."] = "",

	-- Step 103: Mine 148 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 148 {item:7912}"] = "",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 37 Solid Grinding Stones."] = "",

	-- Step 104: Mine 60 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 60 {item:3858}"] = "",
	-- {item:7969} Mithril Spurs
	["For 15 {item:7969}."] = "",

	-- Step 107: Smelt 60 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 60 Mithril Bars · Professions tab (K by default)"] = "",

	-- Step 109: Craft 37 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 37 Solid Grinding Stones"] = "",
	["Parts for the spurs; no skill points from these."] = "",

	-- Step 111: Craft 15 Mithril Spurs until 225
	-- {item:7969} Mithril Spurs
	["Craft 15 {item:7969} until 225"] = "",

	-- Step 112: Mine 16 Dense Stone
	-- {item:12365} Dense Stone
	["Mine 16 {item:12365}"] = "",
	-- plural, as words: Dense Sharpening Stones = {item:12404} Dense Sharpening Stone
	["For 16 Dense Sharpening Stones."] = "",

	-- Step 113: Learn Dense Sharpening Stone
	-- {spell:16641} Dense Sharpening Stone
	["Learn {spell:16641}"] = "",

	-- Step 114: Craft 16 Dense Sharpening Stones until 235
	-- plural, as words: Dense Sharpening Stones = {item:12404} Dense Sharpening Stone
	["Craft 16 Dense Sharpening Stones until 235"] = "",

	-- Step 115: Mine 336 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 336 {item:7912}"] = "",
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["For 84 Solid Grinding Stones."] = "",

	-- Step 116: Mine 112 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 112 {item:3858}"] = "",
	-- {item:7969} Mithril Spurs
	["For 28 {item:7969}."] = "",

	-- Step 119: Smelt 112 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 112 Mithril Bars · Professions tab (K by default)"] = "",

	-- Step 121: Craft 84 Solid Grinding Stones
	-- plural, as words: Solid Grinding Stones = {item:7966} Solid Grinding Stone
	["Craft 84 Solid Grinding Stones"] = "",

	-- Step 123: Craft 28 Mithril Spurs until 245
	-- {item:7969} Mithril Spurs
	["Craft 28 {item:7969} until 245"] = "",

	-- Step 124: Mine 72 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 72 {item:3858}"] = "",
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["For 6 Heavy Mithril Axes."] = "",

	-- Step 127: Smelt 72 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 72 Mithril Bars · Professions tab (K by default)"] = "",

	-- Step 128: Get 12 Citrine
	-- {item:3864} Citrine
	["Get 12 {item:3864}"] = "",

	-- Step 129: Get 24 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 24 {item:4234}"] = "",

	-- Step 130: Learn Heavy Mithril Axe
	-- {spell:9993} Heavy Mithril Axe
	["Learn {spell:9993}"] = "",

	-- Step 132: Craft 6 Heavy Mithril Axes until 215
	-- plural, as words: Heavy Mithril Axes = {item:7941} Heavy Mithril Axe
	["Craft 6 Heavy Mithril Axes until 215"] = "",
	["The Weaponsmithing quest asks for 2 of these."] = "",

	-- Step 133: Mine 100 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 100 {item:3858}"] = "",
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["For 10 Mithril Coifs."] = "",

	-- Step 136: Smelt 100 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 100 Mithril Bars · Professions tab (K by default)"] = "",

	-- Step 137: Get 60 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 60 {item:4338}"] = "",

	-- Step 138: Learn Mithril Coif
	-- {spell:9961} Mithril Coif
	["Learn {spell:9961}"] = "",

	-- Step 140: Craft 10 Mithril Coifs until 225
	-- plural, as words: Mithril Coifs = {item:7931} Mithril Coif
	["Craft 10 Mithril Coifs until 225"] = "",
	["The Armorsmithing quest asks for 2 of these."] = "",

	-- Step 144: Mine 154 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 154 {item:3858}"] = "",
	-- {item:7933} Heavy Mithril Boots
	["For 11 {item:7933}."] = "",

	-- Step 147: Smelt 154 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 154 Mithril Bars · Professions tab (K by default)"] = "",

	-- Step 148: Get 44 Thick Leather
	-- {item:4304} Thick Leather
	["Get 44 {item:4304}"] = "",

	-- Step 149: Learn Heavy Mithril Boots
	-- {spell:9968} Heavy Mithril Boots
	["Learn {spell:9968}"] = "",

	-- Step 151: Craft 11 Heavy Mithril Boots until 240
	-- {item:7933} Heavy Mithril Boots
	["Craft 11 {item:7933} until 240"] = "",

	-- Step 152: Get 5 Aquamarine
	-- {item:7909} Aquamarine
	["Get 5 {item:7909}"] = "",
	-- plural, as words: Imperial Plate Belts = {quest:7653} Imperial Plate Belt
	["For 5 Imperial Plate Belts."] = "",

	-- Step 153: Get 30 Rugged Leather
	-- {item:8170} Rugged Leather
	["Get 30 {item:8170}"] = "",

	-- Step 154: Learn Smelt Thorium
	-- {spell:16153} Smelt Thorium
	["Learn {spell:16153}"] = "",

	-- Step 155: Mine Truesilver, Small Thorium and Rich Thorium until Mining 300
	-- {skill:186} Mining
	["Mine Truesilver, Small Thorium and Rich Thorium until {skill:186} 300"] = "",

	-- Step 156: Mine 150 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 150 {item:10620}"] = "",
	-- plural, as words: Imperial Plate Belts = {quest:7653} Imperial Plate Belt
	["For 5 Imperial Plate Belts and the plans."] = "",

	-- Step 157: Learn Smelt Thorium
	-- {skill:186} Mining
	["Taught at {skill:186} 250, earlier in the guide."] = "",

	-- Step 159: Smelt 150 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 150 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 160: Reach level 50
	["Reach level 50"] = "",
	-- {quest:7652} A Blue Light Bargain
	["{quest:7652} asks for level 50."] = "",

	-- Step 161: Hand in A Blue Light Bargain
	-- {quest:7652} A Blue Light Bargain
	["Hand in {quest:7652}"] = "",

	-- Step 162: Hand in Imperial Plate Belt
	-- {quest:7653} Imperial Plate Belt
	["Hand in {quest:7653}"] = "",

	-- Step 163: Hand in Imperial Plate Bracer
	-- {quest:7655} Imperial Plate Bracer
	["Hand in {quest:7655}"] = "",

	-- Step 164: Use Plans: Imperial Plate Belt
	-- {item:12688} Plans: Imperial Plate Belt
	["Use {item:12688}"] = "",
	-- {quest:7653} Imperial Plate Belt
	["It teaches {quest:7653}."] = "",

	-- Step 166: Craft 5 Imperial Plate Belts until 245
	-- plural, as words: Imperial Plate Belts = {item:12424} Imperial Plate Belt
	["Craft 5 Imperial Plate Belts until 245"] = "",

	-- Step 167: Get 27 Star Ruby
	-- {item:7910} Star Ruby
	["Get 27 {item:7910}"] = "",
	-- {item:12425} Imperial Plate Bracers
	["For 27 {item:12425}."] = "",

	-- Step 170: Mine 560 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 560 {item:10620}"] = "",
	-- {item:12425} Imperial Plate Bracers
	["For 27 {item:12425} and the plans."] = "",

	-- Step 173: Smelt 560 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 560 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 177: Use Plans: Imperial Plate Bracers
	-- {item:12690} Plans: Imperial Plate Bracers
	["Use {item:12690}"] = "",
	-- {item:12425} Imperial Plate Bracers
	["It teaches {item:12425}."] = "",

	-- Step 179: Craft 27 Imperial Plate Bracers until 270
	-- {item:12425} Imperial Plate Bracers
	["Craft 27 {item:12425} until 270"] = "",

	-- Step 180: Buy Plans: Radiant Boots at the Auction House
	-- {item:12697} Plans: Radiant Boots
	["Buy {item:12697} at the Auction House"] = "",
	["The cheapest way to 300 when both plans are listed."] = "",

	-- Step 181: Buy Plans: Radiant Leggings at the Auction House
	-- {item:12713} Plans: Radiant Leggings
	["Buy {item:12713} at the Auction House"] = "",

	-- Step 182: Buy Plans: Thorium Leggings at the Auction House
	-- {item:12704} Plans: Thorium Leggings
	["Buy {item:12704} at the Auction House"] = "",
	["Next cheapest; the plans are learned at 275."] = "",

	-- Step 183: Use Plans: Radiant Boots
	-- {item:12697} Plans: Radiant Boots
	["Use {item:12697}"] = "",
	-- {item:12419} Radiant Boots
	["It teaches {item:12419}."] = "",

	-- Step 184: Get 88 Hearts of Fire
	["Get 88 Hearts of Fire"] = "",
	-- {item:12419} Radiant Boots
	["For 22 {item:12419}."] = "",

	-- Step 185: Mine 308 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 308 {item:10620}"] = "",

	-- Step 188: Smelt 308 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 308 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 190: Craft 22 Radiant Boots until 290
	-- {item:12419} Radiant Boots
	["Craft 22 {item:12419} until 290"] = "",

	-- Step 191: Get 40 Hearts of Fire
	["Get 40 Hearts of Fire"] = "",
	-- {item:12420} Radiant Leggings
	["For 10 {item:12420}."] = "",

	-- Step 192: Mine 200 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 200 {item:10620}"] = "",

	-- Step 195: Smelt 200 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 200 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 196: Use Plans: Radiant Leggings
	-- {item:12713} Plans: Radiant Leggings
	["Use {item:12713}"] = "",
	-- {item:12420} Radiant Leggings
	["It teaches {item:12420}."] = "",

	-- Step 198: Craft 10 Radiant Leggings until 300
	-- {item:12420} Radiant Leggings
	["Craft 10 {item:12420} until 300"] = "",

	-- Step 206: Get 20 Star Ruby
	-- {item:7910} Star Ruby
	["Get 20 {item:7910}"] = "",
	-- {quest:7658} Imperial Plate Leggings
	["For 10 {quest:7658}."] = "",

	-- Step 207: Mine 500 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 500 {item:10620}"] = "",
	-- {quest:7658} Imperial Plate Leggings
	["For 10 {quest:7658} and the plans."] = "",

	-- Step 210: Smelt 500 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 500 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 211: Hand in Imperial Plate Leggings
	-- {quest:7658} Imperial Plate Leggings
	["Hand in {quest:7658}"] = "",

	-- Step 212: Use Plans: Imperial Plate Leggings
	-- {item:12715} Plans: Imperial Plate Leggings
	["Use {item:12715}"] = "",
	-- {quest:7658} Imperial Plate Leggings
	["It teaches {quest:7658}."] = "",

	-- Step 214: Craft 10 Imperial Plate Leggings until 300
	-- {item:12429} Imperial Plate Leggings
	["Craft 10 {item:12429} until 300"] = "",

	-- Step 215: Get 11 Star Ruby
	-- {item:7910} Star Ruby
	["Get 11 {item:7910}"] = "",
	-- {item:12425} Imperial Plate Bracers
	["For 11 {item:12425}."] = "",

	-- Step 216: Mine 220 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 220 {item:10620}"] = "",

	-- Step 219: Smelt 220 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 220 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 220: Use Plans: Imperial Plate Bracers
	["Taught at 245, earlier in the guide."] = "",

	-- Step 222: Craft 11 Imperial Plate Bracers until 275
	-- {item:12425} Imperial Plate Bracers
	["Craft 11 {item:12425} until 275"] = "",

	-- Step 223: Get 108 Red Power Crystals
	-- plural, as words: Red Power Crystals = {item:11186} Red Power Crystal
	["Get 108 Red Power Crystals"] = "",
	-- {item:12414} Thorium Leggings
	["For 27 {item:12414}."] = "",

	-- Step 224: Mine 702 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 702 {item:10620}"] = "",

	-- Step 227: Smelt 702 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 702 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 228: Use Plans: Thorium Leggings
	-- {item:12704} Plans: Thorium Leggings
	["Use {item:12704}"] = "",
	-- {item:12414} Thorium Leggings
	["It teaches {item:12414}."] = "",

	-- Step 230: Craft 27 Thorium Leggings until 300
	-- {item:12414} Thorium Leggings
	["Craft 27 {item:12414} until 300"] = "",

	-- Step 231: Get 20 Aquamarine
	-- {item:7909} Aquamarine
	["Get 20 {item:7909}"] = "",
	-- {quest:7654} Imperial Plate Boots
	["For 20 {quest:7654}."] = "",

	-- Step 233: Mine 720 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 720 {item:10620}"] = "",
	-- {quest:7654} Imperial Plate Boots
	["For 20 {quest:7654} and the plans."] = "",

	-- Step 236: Smelt 720 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 720 Thorium Bars · Professions tab (K by default)"] = "",

	-- Step 237: Hand in Imperial Plate Boots
	-- {quest:7654} Imperial Plate Boots
	["Hand in {quest:7654}"] = "",

	-- Step 238: Use Plans: Imperial Plate Boots
	-- {item:12700} Plans: Imperial Plate Boots
	["Use {item:12700}"] = "",
	-- {quest:7654} Imperial Plate Boots
	["It teaches {quest:7654}."] = "",

	-- Step 240: Craft 20 Imperial Plate Boots until 290
	-- {item:12426} Imperial Plate Boots
	["Craft 20 {item:12426} until 290"] = "",
}
