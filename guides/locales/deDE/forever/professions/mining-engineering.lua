-- German (deDE): the guide forever/professions/mining-engineering (forever/professions/mining-engineering.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Engineering
	-- {skill:202} Engineering
	["Learn {skill:202}"] = "{skill:202} lernen",
	["No character level needed."] = "Kein Charaktereptitel nötig.",

	-- Step 2: Buy a Blacksmith Hammer
	-- {item:5956} Blacksmith Hammer
	["Buy a {item:5956}"] = "Kauf ein {item:5956}.",
	["A tool: it stays in your bags; most recipes need it."] = "Ein Werkzeug: es bleibt in deinen Taschen; die meisten Rezepte brauchen es.",

	-- Step 3: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "{skill:186} erlernen",

	-- Step 4: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Kauf ein {item:2901}.",
	["A tool: it stays in your bags, and mining needs it."] = "Ein Werkzeug: es bleibt in deinen Taschen, und Bergbau braucht es.",

	-- Step 5: Mine Chunk of Amber and Copper until Mining 50
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 50"] = "Amber- und Kupfer-Chunks abbauen bis {skill:186} 50.",
	["Part of what the next crafts need; the rest after."] = "Eine Voraussetzung für die nachsten Künste; der Rest folgt danach.",

	-- Step 6: Mine 56 Rough Stone
	-- {item:2835} Rough Stone
	["Mine 56 {item:2835}"] = "56 {item:2835} abbauen.",
	-- {spell:3918} Rough Blasting Powder
	["For 56 {spell:3918}."] = "Für 56 {spell:3918}.",

	-- Step 7: Craft 56 Rough Blasting Powder · keep them for the bombs at 56
	-- {spell:3918} Rough Blasting Powder
	["Craft 56 {spell:3918} · keep them for the bombs at 56"] = "56 {spell:3918} herstellen, für die Bomben bei 56.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 35."] = "Das belegt {skill:202} bis etwa 35.",

	-- Step 8: Mine 34 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 34 {item:2770}"] = "34 {item:2770} abbauen.",
	-- {item:6219} Arclight Spanner
	["For 28 Handfuls of Copper Bolts and 1 {item:6219}."] = "Für 28 Handvoll Kupfer-Bolzen und 1 {item:6219}.",

	-- Step 9: Go to a forge
	["Go to a forge"] = "Gehe zum Schmiedehammer.",
	["Smelting needs a forge."] = "Schmelzen benötigt einen Schmiedehammer.",
	["Forge"] = "Schmiedehammer",

	-- Step 10: Smelt 34 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 34 Copper Bars · Professions tab (K by default)"] = "34 Kupferbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 11: Learn Handful of Copper Bolts
	-- {spell:3922} Handful of Copper Bolts
	["Learn {spell:3922}"] = "{spell:3922} lernen.",

	-- Step 12: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "{skill:186} als Geselle ausbilden.",

	-- Step 13: Go to an anvil
	["Go to an anvil"] = "Gehe zum Amboss.",
	["Anvil"] = "Amboss",

	-- Step 14: Craft 28 Handfuls of Copper Bolts · keep them for the bombs at 56
	["Craft 28 Handfuls of Copper Bolts · keep them for the bombs at 56"] = "28 Handvoll Kupfer-Bolzen herstellen, für die Bomben bei 56.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 55."] = "Das belegt {skill:202} bis etwa 55.",

	-- Step 15: Learn Arclight Spanner
	-- {spell:7430} Arclight Spanner
	["Learn {spell:7430}"] = "{spell:7430} lernen.",

	-- Step 17: Craft 1 Arclight Spanner
	-- {item:6219} Arclight Spanner
	["Craft 1 {item:6219}"] = "1 {item:6219} herstellen.",
	["A tool: it stays in your bags; many recipes need it."] = "Ein Werkzeug: es bleibt in deinen Taschen; viele Rezepte brauchen es.",

	-- Step 18: Buy 25 Weak Flux
	-- {item:2880} Weak Flux
	["Buy 25 {item:2880}"] = "25 {item:2880} kaufen.",
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["For 25 Bronze Tubes."] = "Für 25 Bronzegestänge.",

	-- Step 19: Get 28 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 28 {item:2589}"] = "28 {item:2589} besorgen.",
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["For 28 Rough Copper Bombs."] = "Für 28 Rohkupfer-Bomben.",

	-- Step 20: Mine 28 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 28 {item:2770}"] = "28 {item:2770} abbauen.",

	-- Step 22: Smelt 28 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 28 Copper Bars · Professions tab (K by default)"] = "28 Kupferbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 23: Train Journeyman Engineering
	-- {skill:202} Engineering
	["Train Journeyman {skill:202}"] = "{skill:202} als Geselle ausbilden.",

	-- Step 24: Learn Rough Copper Bomb
	-- {spell:3923} Rough Copper Bomb
	["Learn {spell:3923}"] = "{spell:3923} lernen.",

	-- Step 26: Craft 28 Rough Copper Bombs until 75
	-- plural, as words: Rough Copper Bombs = {spell:3923} Rough Copper Bomb
	["Craft 28 Rough Copper Bombs until 75"] = "28 Rohkupfer-Bomben herstellen, bis 75.",

	-- Step 27: Mine Chunk of Amber and Copper until Mining 65
	-- {skill:186} Mining
	["Mine Chunk of Amber and Copper until {skill:186} 65"] = "Amber- und Kupfer-Chunks abbauen bis {skill:186} 65.",
	-- {skill:186} Mining
	["The next crafts need {skill:186} 65."] = "Die nachsten Künste brauchen {skill:186} 65.",

	-- Step 28: Mine Copper and Tin until Mining 125
	-- {skill:186} Mining
	["Mine Copper and Tin until {skill:186} 125"] = "Kupfer und Zinn abbauen bis {skill:186} 125.",

	-- Step 29: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "{spell:2659} lernen.",

	-- Step 30: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "{spell:3304} lernen.",

	-- Step 31: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "{skill:186} als Meister ausbilden.",

	-- Step 32: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "{spell:3307} lernen.",

	-- Step 33: Mine 51 Coarse Stone
	-- {item:2836} Coarse Stone
	["Mine 51 {item:2836}"] = "51 {item:2836} abbauen.",
	-- {spell:3929} Coarse Blasting Powder
	["For 51 {spell:3929}."] = "Für 51 {spell:3929}.",

	-- Step 34: Learn Coarse Blasting Powder
	-- {spell:3929} Coarse Blasting Powder
	["Learn {spell:3929}"] = "{spell:3929} lernen.",

	-- Step 35: Learn Coarse Dynamite
	-- {spell:3931} Coarse Dynamite
	["Learn {spell:3931}"] = "{spell:3931} lernen.",
	["For 90-100: taught now, saving a trip."] = "Für 90-100: jetzt gelehrt, ein Trip wird gespart.",

	-- Step 36: Craft 51 Coarse Blasting Powder · keep them for the dynamite at 90
	-- {spell:3929} Coarse Blasting Powder
	["Craft 51 {spell:3929} · keep them for the dynamite at 90"] = "51 {spell:3929} herstellen, für die Dynamite bei 90.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 90."] = "Das belegt {skill:202} bis etwa 90.",

	-- Step 37: Get 17 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 17 {item:2589}"] = "17 {item:2589} besorgen.",
	-- plural, as words: Coarse Dynamites = {spell:3931} Coarse Dynamite
	["For 17 Coarse Dynamites."] = "Für 17 grobe Dynamitexte.",

	-- Step 38: Learn Coarse Dynamite
	["Taught at 75, earlier in the guide."] = "Beim 75 im vorherigen Guide gelehrt.",

	-- Step 39: Craft 17 Coarse Dynamites until 100
	-- plural, as words: Coarse Dynamites = {spell:3931} Coarse Dynamite
	["Craft 17 Coarse Dynamites until 100"] = "17 grobe Dynamitexte herstellen, bis 100.",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Green from 97; the Silver Contacts next carry on."] = "Frisch von 97; die Silber-Kontakte folgen als Nächstes.",

	-- Step 40: Get 5 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 5 Silver Bars"] = "5 Silberbarren besorgen.",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["For 5 Silver Contacts."] = "Für 5 Silberkontakte.",

	-- Step 41: Learn Silver Contact
	-- {spell:3973} Silver Contact
	["Learn {spell:3973}"] = "{spell:3973} lernen.",

	-- Step 42: Craft 5 Silver Contacts until 105
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Craft 5 Silver Contacts until 105"] = "5 Silberkontakte herstellen, bis 105.",

	-- Step 43: Mine 25 Copper Ore and 25 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 25 {item:2770} and 25 {item:2771}"] = "25 {item:2770} und 25 {item:2771} abbauen.",

	-- Step 44: Learn Smelt Tin
	-- {skill:186} Mining
	["Taught at {skill:186} 65, earlier in the guide."] = "Beim {skill:186} 65 im vorherigen Guide gelehrt.",

	-- Step 47: Smelt 25 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 25 Copper Bars · Professions tab (K by default)"] = "25 Kupferbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 48: Smelt 25 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 25 Tin Bars · Professions tab (K by default)"] = "25 Zinnbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 49: Smelt 25 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 25 Bronze Bars · Professions tab (K by default)"] = "25 Bronzebarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 50: Learn Bronze Tube
	-- {spell:3938} Bronze Tube
	["Learn {spell:3938}"] = "{spell:3938} lernen.",

	-- Step 52: Craft 25 Bronze Tubes · keep 10 for the scopes at 125
	-- plural, as words: Bronze Tubes = {spell:3938} Bronze Tube
	["Craft 25 Bronze Tubes · keep 10 for the scopes at 125"] = "25 Bronzegestänge herstellen, behalte 10 für die Lupen bei 125.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 125."] = "Das belegt {skill:202} bis etwa 125.",

	-- Step 53: Get 10 Moss Agate
	-- {item:1206} Moss Agate
	["Get 10 {item:1206}"] = "10 {item:1206} besorgen.",
	-- plural, as words: Standard Scopes = {spell:3978} Standard Scope
	["For 10 Standard Scopes."] = "Für 10 Standard-Lupen.",

	-- Step 54: Learn Standard Scope
	-- {spell:3978} Standard Scope
	["Learn {spell:3978}"] = "{spell:3978} lernen.",

	-- Step 55: Learn Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Learn {spell:3945}"] = "{spell:3945} lernen.",
	["For parts later: taught now, saving a trip."] = "Für Teile später: jetzt gelehrt, ein Trip wird gespart.",

	-- Step 56: Learn Whirring Bronze Gizmo
	-- {spell:3942} Whirring Bronze Gizmo
	["Learn {spell:3942}"] = "{spell:3942} lernen.",
	["For 135-150: taught now, saving a trip."] = "Für 135-150: jetzt gelehrt, ein Trip wird gespart.",

	-- Step 57: Craft 10 Standard Scopes until 135
	-- plural, as words: Standard Scopes = {spell:3978} Standard Scope
	["Craft 10 Standard Scopes until 135"] = "10 Standard-Lupen herstellen, bis 135.",

	-- Step 58: Mine Tin, Silver and Iron until Mining 155
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 155"] = "Zinn, Silber und Eisen abbauen bis {skill:186} 155.",

	-- Step 59: Mine 40 Heavy Stone
	-- {item:2838} Heavy Stone
	["Mine 40 {item:2838}"] = "40 {item:2838} abbauen.",
	-- {spell:3945} Heavy Blasting Powder
	["For 40 {spell:3945}."] = "Für 40 {spell:3945}.",

	-- Step 60: Get 15 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 15 {item:2592}"] = "15 {item:2592} besorgen.",
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["For 15 Whirring Bronze Gizmos."] = "Für 15 wirkende Bronze-Geheimtipps.",

	-- Step 61: Mine 15 Copper Ore and 15 Tin Ore
	-- {item:2770} Copper Ore · {item:2771} Tin Ore
	["Mine 15 {item:2770} and 15 {item:2771}"] = "15 {item:2770} und 15 {item:2771} abbauen.",

	-- Step 65: Smelt 15 Copper Bars · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 15 Copper Bars · Professions tab (K by default)"] = "15 Kupferbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 66: Smelt 15 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 15 Tin Bars · Professions tab (K by default)"] = "15 Zinnbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 67: Smelt 15 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 15 Bronze Bars · Professions tab (K by default)"] = "15 Bronzebarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 68: Learn Heavy Blasting Powder
	["Taught at 125, earlier in the guide."] = "Beim 125 im vorherigen Guide gelehrt.",

	-- Step 69: Learn Smelt Gold
	-- {spell:3308} Smelt Gold
	["Learn {spell:3308}"] = "{spell:3308} lernen.",

	-- Step 70: Craft 40 Heavy Blasting Powder · keep them for the sheep and grenades
	-- {spell:3945} Heavy Blasting Powder
	["Craft 40 {spell:3945} · keep them for the sheep and grenades"] = "40 {spell:3945} herstellen, für die Hirten und die Granaten.",
	["These give points too."] = "Diese bringen Punkte auch.",

	-- Step 73: Craft 15 Whirring Bronze Gizmos · keep them for the sheep at 160
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 15 Whirring Bronze Gizmos · keep them for the sheep at 160"] = "15 wirkende Bronze-Geheimtipps herstellen, für die Hirten bei 160.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 150."] = "Das belegt {skill:202} bis etwa 150.",

	-- Step 74: Get 15 Medium Leather
	-- {item:2319} Medium Leather
	["Get 15 {item:2319}"] = "15 {item:2319} besorgen.",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 15 Bronze Frameworks."] = "Für 15 Bronzerahmungen.",

	-- Step 83: Train Expert Engineering
	-- {skill:202} Engineering
	["Train Expert {skill:202}"] = "{skill:202} als Meister ausbilden.",

	-- Step 84: Learn Bronze Framework
	-- {spell:3953} Bronze Framework
	["Learn {spell:3953}"] = "{spell:3953} lernen.",

	-- Step 85: Learn Explosive Sheep
	-- {spell:3955} Explosive Sheep
	["Learn {spell:3955}"] = "{spell:3955} lernen.",
	["For 160-175: taught now, saving a trip."] = "Für 160-175: jetzt gelehrt, ein Trip wird gespart.",

	-- Step 86: Craft 15 Bronze Frameworks · keep them for the sheep next
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 15 Bronze Frameworks · keep them for the sheep next"] = "15 Bronzerahmungen herstellen, für die nächsten Hirten.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 160."] = "Das belegt {skill:202} bis etwa 160.",

	-- Step 87: Get 30 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 30 {item:2592}"] = "30 {item:2592} besorgen.",
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["For 15 Explosive Sheeps."] = "Für 15 Sprengschafe.",

	-- Step 88: Learn Explosive Sheep
	["Taught at 150, earlier in the guide."] = "Beim 150 im vorherigen Guide gelehrt.",

	-- Step 90: Craft 15 Explosive Sheeps until 175
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["Craft 15 Explosive Sheeps until 175"] = "15 Sprengschafe herstellen, bis 175.",
	-- {quest:3526} Goblin Engineering
	["{quest:3526} at 200 asks for 5 of these."] = "{quest:3526} in 200 verlangt 5 von diesen.",

	-- Step 91: Mine Tin, Silver and Iron until Mining 175
	-- {skill:186} Mining
	["Mine Tin, Silver and Iron until {skill:186} 175"] = "Zinn, Silber und Eisen abbauen bis {skill:186} 175.",
	-- {skill:186} Mining
	["The next crafts need {skill:186} 175."] = "Die nachsten Künste brauchen {skill:186} 175.",

	-- Step 92: Mine Iron, Gold and Mithril until Mining 200
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 200"] = "Eisen, Gold und Mithril abbauen bis {skill:186} 200.",

	-- Step 93: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "{skill:186} als Handwerker ausbilden.",

	-- Step 94: Mine Iron, Gold and Mithril until Mining 230
	-- {skill:186} Mining
	["Mine Iron, Gold and Mithril until {skill:186} 230"] = "Eisen, Gold und Mithril abbauen bis {skill:186} 230.",

	-- Step 95: Mine 122 Solid Stone
	-- {item:7912} Solid Stone
	["Mine 122 {item:7912}"] = "122 {item:7912} abbauen.",
	-- {item:10505} Solid Blasting Powder
	["For 61 {item:10505}."] = "Für 61 {item:10505}.",

	-- Step 96: Learn Solid Blasting Powder
	-- {spell:12585} Solid Blasting Powder
	["Learn {spell:12585}"] = "{spell:12585} lernen.",

	-- Step 97: Learn Gyromatic Micro-Adjustor
	-- {spell:12590} Gyromatic Micro-Adjustor
	["Learn {spell:12590}"] = "{spell:12590} lernen.",
	["For 193-194: taught now, saving a trip."] = "Für 193-194: jetzt gelehrt, ein Trip wird gespart.",

	-- Step 98: Learn Iron Grenade
	-- {spell:3962} Iron Grenade
	["Learn {spell:3962}"] = "{spell:3962} lernen.",
	["For 194-195: taught now, saving a trip."] = "Für 194-195: jetzt gelehrt, ein Trip wird gespart.",

	-- Step 99: Craft 61 Solid Blasting Powder · keep them for the triggers and bombs
	-- {item:10505} Solid Blasting Powder
	["Craft 61 {item:10505} · keep them for the triggers and bombs"] = "61 {item:10505} herstellen, für die Auslöser und Bomben.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 193."] = "Das belegt {skill:202} bis etwa 193.",

	-- Step 100: Buy 4 Coal
	["Buy 4 Coal"] = "4 Kohle kaufen.",
	-- {item:3859} Steel Bar
	["Smelting {item:3859} takes 1 Coal a bar."] = "Schmelzen von {item:3859} verbraucht 1 Kohle pro Barren.",

	-- Step 101: Learn Smelt Steel
	-- {spell:3569} Smelt Steel
	["Learn {spell:3569}"] = "{spell:3569} lernen.",
	["The bars next are smelted from what you mine."] = "Die Barren werden als Nächstes aus deinem Abbau geschmolzen.",

	-- Step 102: Mine 4 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 4 {item:2772}"] = "4 {item:2772} abbauen.",
	-- {item:10498} Gyromatic Micro-Adjustor
	["For 1 {item:10498}."] = "Für 1 {item:10498}.",

	-- Step 103: Learn Smelt Iron
	-- {skill:186} Mining
	["Taught at {skill:186} 125, earlier in the guide."] = "Beim {skill:186} 125 im vorherigen Guide gelehrt.",

	-- Step 104: Learn Smelt Steel
	-- {skill:186} Mining
	["Taught at {skill:186} 165, earlier in the guide."] = "Beim {skill:186} 165 im vorherigen Guide gelehrt.",

	-- Step 106: Smelt 4 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 4 Iron Bars · Professions tab (K by default)"] = "4 Eisenbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 107: Smelt 4 Steel Bars · Professions tab (K by default)
	-- plural, as words: Steel Bars = {item:3859} Steel Bar
	["Smelt 4 Steel Bars · Professions tab (K by default)"] = "4 Stahlbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 108: Learn Gyromatic Micro-Adjustor
	["Taught at 175, earlier in the guide."] = "Beim 175 im vorherigen Guide gelehrt.",

	-- Step 110: Craft 1 Gyromatic Micro-Adjustor until 194
	-- {item:10498} Gyromatic Micro-Adjustor
	["Craft 1 {item:10498} until 194"] = "1 {item:10498} herstellen, bis 194.",
	-- {skill:202} Engineering
	["A tool: some {skill:202} recipes need it in your bags."] = "Ein Werkzeug: Einige {skill:202}-Rezepte brauchen es in deinen Taschen.",

	-- Step 111: Mine 3 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 3 {item:2772}"] = "3 {item:2772} abbauen.",
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["For 3 Iron Grenades."] = "Für 3 Eisergrenaten.",

	-- Step 114: Smelt 3 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 3 Iron Bars · Professions tab (K by default)"] = "3 Eisenbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 115: Get 3 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 3 {item:4306}"] = "3 {item:4306} besorgen.",

	-- Step 118: Craft 3 Iron Grenades until 195
	-- plural, as words: Iron Grenades = {spell:3962} Iron Grenade
	["Craft 3 Iron Grenades until 195"] = "3 Eisergrenaten herstellen, bis 195.",

	-- Step 119: Learn Smelt Mithril
	-- {spell:10097} Smelt Mithril
	["Learn {spell:10097}"] = "{spell:10097} lernen.",

	-- Step 120: Mine 18 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 18 {item:3858}"] = "18 {item:3858} abbauen.",
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["For 6 Mithril Tubes."] = "Für 6 Mithrilröhren.",

	-- Step 121: Learn Smelt Mithril
	-- {skill:186} Mining
	["Taught at {skill:186} 175, earlier in the guide."] = "Beim {skill:186} 175 im vorherigen Guide gelehrt.",

	-- Step 123: Smelt 18 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 18 Mithril Bars · Professions tab (K by default)"] = "18 Mithrilbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 124: Learn Mithril Tube
	-- {spell:12589} Mithril Tube
	["Learn {spell:12589}"] = "{spell:12589} lernen.",

	-- Step 126: Craft 6 Mithril Tubes until 200
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["Craft 6 Mithril Tubes until 200"] = "6 Mithrilröhren herstellen, bis 200.",
	-- {spell:20220} Gnomish Engineering
	["{spell:20220} at 200 asks for 6 of these."] = "{spell:20220} in 200 verlangt 6 von diesen.",

	-- Step 127: Choose your specialisation
	["Choose your specialisation"] = "Wähle deine Spezialisierung",
	-- {area:976} Gadgetzan
	["Gadgets, {area:976} teleporter"] = "Geräte, {area:976} Teleporter",
	-- {area:2255} Everlook
	["Bombs, {area:2255} teleporter"] = "Bomben, {area:2255} Teleporter",
	["Not now"] = "Nicht jetzt",
	-- {skill:202} Engineering
	["Final once you finish its quest. Unlearning {skill:202} resets it."] = "Endgültig, sobald du ihre Quest abschließt. {skill:202} zu verlernen setzt es zurück.",

	-- Step 128: Reach level 30
	["Reach level 30"] = "Level 30 erreichen.",
	["The quests ask for level 30."] = "Die Quests verlangen Level 30.",

	-- Step 129: Accept Gnome Engineering
	-- {quest:3632} Gnome Engineering
	["Accept {quest:3632}"] = "{quest:3632} annehmen.",

	-- Step 130: Hand in Gnome Engineering
	-- {quest:3632} Gnome Engineering
	["Hand in {quest:3632}"] = "{quest:3632} abgeben.",

	-- Step 131: Accept The Pledge of Secrecy
	-- {quest:3640} The Pledge of Secrecy
	["Accept {quest:3640}"] = "{quest:3640} annehmen.",

	-- Step 132: Use Overspark's Pledge of Secrecy
	-- {item:10793} Overspark's Pledge of Secrecy
	["Use {item:10793}"] = "{item:10793} verwenden.",

	-- Step 133: Hand in The Pledge of Secrecy
	-- {quest:3640} The Pledge of Secrecy
	["Hand in {quest:3640}"] = "{quest:3640} abgeben.",

	-- Step 134: Accept Show Your Work
	-- {quest:3641} Show Your Work
	["Accept {quest:3641}"] = "{quest:3641} annehmen.",

	-- Step 135: Accept Gnome Engineering
	-- {quest:3637} Gnome Engineering
	["Accept {quest:3637}"] = "{quest:3637} annehmen.",

	-- Step 136: Hand in Gnome Engineering
	-- {quest:3637} Gnome Engineering
	["Hand in {quest:3637}"] = "{quest:3637} abgeben.",

	-- Step 137: Accept The Pledge of Secrecy
	-- {quest:3642} The Pledge of Secrecy
	["Accept {quest:3642}"] = "{quest:3642} annehmen.",

	-- Step 138: Use Oglethorpe's Pledge of Secrecy
	-- {item:10794} Oglethorpe's Pledge of Secrecy
	["Use {item:10794}"] = "{item:10794} verwenden.",

	-- Step 139: Hand in The Pledge of Secrecy
	-- {quest:3642} The Pledge of Secrecy
	["Hand in {quest:3642}"] = "{quest:3642} abgeben.",

	-- Step 140: Accept Show Your Work
	-- {quest:3643} Show Your Work
	["Accept {quest:3643}"] = "{quest:3643} annehmen.",

	-- Step 141: Get 18 Mithril Bars
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Get 18 Mithril Bars"] = "18 Mithrilbarren besorgen.",

	-- Step 144: Craft 6 Mithril Tubes
	-- plural, as words: Mithril Tubes = {item:10559} Mithril Tube
	["Craft 6 Mithril Tubes"] = "6 Mithrilröhren herstellen.",

	-- Step 145: Get 6 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 6 Bronze Bars"] = "6 Bronzebarren besorgen.",
	-- {spell:3938} Bronze Tube
	["For 1 {spell:3938}."] = "Für 1 {spell:3938}.",

	-- Step 146: Get 1 Weak Flux
	-- {item:2880} Weak Flux
	["Get 1 {item:2880}"] = "1 {item:2880} besorgen.",

	-- Step 147: Get 1 Jade
	-- {item:1529} Jade
	["Get 1 {item:1529}"] = "1 {item:1529} besorgen.",
	-- {spell:3979} Accurate Scope
	["For 1 {spell:3979}."] = "Für 1 {spell:3979}.",

	-- Step 148: Get 1 Citrine
	-- {item:3864} Citrine
	["Get 1 {item:3864}"] = "1 {item:3864} besorgen.",

	-- Step 149: Get 6 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 6 Iron Bars"] = "6 Eisenbarren besorgen.",
	-- plural, as words: Iron Struts = {spell:3958} Iron Strut
	["For 2 Iron Struts."] = "Für 2 Eisenstützen.",

	-- Step 150: Get 1 Gold Bar
	-- {item:3577} Gold Bar
	["Get 1 {item:3577}"] = "1 {item:3577} besorgen.",
	-- {item:10558} Gold Power Core
	["For 1 {item:10558}."] = "Für 1 {item:10558}.",

	-- Step 151: Get 2 Medium Leather
	-- {item:2319} Medium Leather
	["Get 2 {item:2319}"] = "2 {item:2319} besorgen.",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 2 Bronze Frameworks."] = "Für 2 Bronzerahmungen.",

	-- Step 152: Get 2 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 2 {item:2592}"] = "2 {item:2592} besorgen.",

	-- Step 153: Get 8 Heavy Leather
	-- {item:4234} Heavy Leather
	["Get 8 {item:4234}"] = "8 {item:4234} besorgen.",
	["For 2 Advanced Target Dummies."] = "Für 2 erweiterte Zielmänner.",

	-- Step 156: Craft 1 Bronze Tube
	-- {spell:3938} Bronze Tube
	["Craft 1 {spell:3938}"] = "1 {spell:3938} herstellen.",

	-- Step 157: Buy Schematic: Accurate Scope · Mazk Snipeshot
	-- {item:13310} Schematic: Accurate Scope · {npc:2685} Mazk Snipeshot
	["Buy {item:13310} · {npc:2685}"] = "{item:13310} kaufen · {npc:2685}",

	-- Step 158: Use Schematic: Accurate Scope
	-- {item:13310} Schematic: Accurate Scope
	["Use {item:13310}"] = "{item:13310} verwenden.",

	-- Step 159: Craft 1 Accurate Scope
	-- {spell:3979} Accurate Scope
	["Craft 1 {spell:3979}"] = "1 {spell:3979} herstellen.",

	-- Step 160: Learn Iron Strut
	-- {spell:3958} Iron Strut
	["Learn {spell:3958}"] = "{spell:3958} lernen.",

	-- Step 162: Craft 2 Iron Struts
	-- plural, as words: Iron Struts = {spell:3958} Iron Strut
	["Craft 2 Iron Struts"] = "2 Eisenstützen herstellen.",

	-- Step 164: Craft 2 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 2 Bronze Frameworks"] = "2 Bronzerahmungen herstellen.",

	-- Step 165: Learn Gold Power Core
	-- {spell:12584} Gold Power Core
	["Learn {spell:12584}"] = "{spell:12584} lernen.",

	-- Step 167: Craft 1 Gold Power Core
	-- {item:10558} Gold Power Core
	["Craft 1 {item:10558}"] = "1 {item:10558} herstellen.",

	-- Step 168: Learn Gyrochronatom
	-- {spell:3961} Gyrochronatom
	["Learn {spell:3961}"] = "{spell:3961} lernen.",

	-- Step 170: Craft 2 Gyrochronatoms
	-- plural, as words: Gyrochronatoms = {spell:3961} Gyrochronatom
	["Craft 2 Gyrochronatoms"] = "2 Gyrochronatome herstellen.",

	-- Step 171: Learn Advanced Target Dummy
	-- {spell:3965} Advanced Target Dummy
	["Learn {spell:3965}"] = "{spell:3965} lernen.",

	-- Step 173: Craft 2 Advanced Target Dummies
	["Craft 2 Advanced Target Dummies"] = "2 erweiterte Zielmänner herstellen.",

	-- Step 174: Hand in Show Your Work
	-- {quest:3641} Show Your Work
	["Hand in {quest:3641}"] = "{quest:3641} abgeben.",

	-- Step 175: Hand in Show Your Work
	-- {quest:3643} Show Your Work
	["Hand in {quest:3643}"] = "{quest:3643} abgeben.",

	-- Step 177: Accept Goblin Engineering
	-- {quest:4181} Goblin Engineering
	["Accept {quest:4181}"] = "{quest:4181} annehmen.",

	-- Step 178: Accept Goblin Engineering
	-- {quest:3633} Goblin Engineering
	["Accept {quest:3633}"] = "{quest:3633} annehmen.",

	-- Step 179: Hand in Goblin Engineering
	-- {quest:4181} Goblin Engineering
	["Hand in {quest:4181}"] = "{quest:4181} abgeben.",

	-- Step 180: Hand in Goblin Engineering
	-- {quest:3633} Goblin Engineering
	["Hand in {quest:3633}"] = "{quest:3633} abgeben.",

	-- Step 181: Accept The Pledge of Secrecy
	-- {quest:3638} The Pledge of Secrecy
	["Accept {quest:3638}"] = "{quest:3638} annehmen.",

	-- Step 182: Use Nixx's Pledge of Secrecy
	-- {item:10792} Nixx's Pledge of Secrecy
	["Use {item:10792}"] = "{item:10792} verwenden.",

	-- Step 183: Hand in The Pledge of Secrecy
	-- {quest:3638} The Pledge of Secrecy
	["Hand in {quest:3638}"] = "{quest:3638} abgeben.",

	-- Step 184: Accept Show Your Work
	-- {quest:3639} Show Your Work
	["Accept {quest:3639}"] = "{quest:3639} annehmen.",

	-- Step 185: Get 30 Iron Bars
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Get 30 Iron Bars"] = "30 Eisenbarren besorgen.",
	-- plural, as words: Big Iron Bombs = {spell:3967} Big Iron Bomb
	["For 10 Big Iron Bombs."] = "Für 10 große Eisenchendel.",

	-- Step 186: Get 30 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 30 {item:2838}"] = "30 {item:2838} besorgen.",
	-- {spell:3945} Heavy Blasting Powder
	["For 30 {spell:3945}."] = "Für 30 {spell:3945}.",

	-- Step 187: Get 2 Silver Bars
	-- plural, as words: Silver Bars = {item:2842} Silver Bar
	["Get 2 Silver Bars"] = "2 Silberbarren besorgen.",
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["For 2 Silver Contacts."] = "Für 2 Silberkontakte.",

	-- Step 188: Get 20 Solid Stone
	-- {item:7912} Solid Stone
	["Get 20 {item:7912}"] = "20 {item:7912} besorgen.",
	-- {item:10505} Solid Blasting Powder
	["For 10 {item:10505}."] = "Für 10 {item:10505}.",

	-- Step 189: Get 10 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 10 {item:4306}"] = "10 {item:4306} besorgen.",
	-- plural, as words: Solid Dynamites = {item:10507} Solid Dynamite
	["For 10 Solid Dynamites."] = "Für 10 feste Dynamitexte.",

	-- Step 191: Craft 30 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 30 {spell:3945}"] = "30 {spell:3945} herstellen.",

	-- Step 193: Craft 2 Silver Contacts
	-- plural, as words: Silver Contacts = {spell:3973} Silver Contact
	["Craft 2 Silver Contacts"] = "2 Silberkontakte herstellen.",

	-- Step 194: Learn Big Iron Bomb
	-- {spell:3967} Big Iron Bomb
	["Learn {spell:3967}"] = "{spell:3967} lernen.",

	-- Step 196: Craft 10 Big Iron Bombs
	-- plural, as words: Big Iron Bombs = {spell:3967} Big Iron Bomb
	["Craft 10 Big Iron Bombs"] = "10 große Eisenchendel herstellen.",

	-- Step 198: Craft 10 Solid Blasting Powder
	-- {item:10505} Solid Blasting Powder
	["Craft 10 {item:10505}"] = "10 {item:10505} herstellen.",

	-- Step 199: Learn Solid Dynamite
	-- {spell:12586} Solid Dynamite
	["Learn {spell:12586}"] = "{spell:12586} lernen.",

	-- Step 200: Craft 10 Solid Dynamites
	-- plural, as words: Solid Dynamites = {item:10507} Solid Dynamite
	["Craft 10 Solid Dynamites"] = "10 feste Dynamitexte herstellen.",

	-- Step 201: Get 10 Heavy Stone
	-- {item:2838} Heavy Stone
	["Get 10 {item:2838}"] = "10 {item:2838} besorgen.",
	-- {spell:3945} Heavy Blasting Powder
	["For 10 {spell:3945}."] = "Für 10 {spell:3945}.",

	-- Step 202: Get 20 Bronze Bars
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Get 20 Bronze Bars"] = "20 Bronzebarren besorgen.",
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["For 5 Bronze Frameworks."] = "Für 5 Bronzerahmungen.",

	-- Step 203: Get 5 Medium Leather
	-- {item:2319} Medium Leather
	["Get 5 {item:2319}"] = "5 {item:2319} besorgen.",

	-- Step 204: Get 20 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 20 {item:2592}"] = "20 {item:2592} besorgen.",

	-- Step 206: Craft 10 Heavy Blasting Powder
	-- {spell:3945} Heavy Blasting Powder
	["Craft 10 {spell:3945}"] = "10 {spell:3945} herstellen.",

	-- Step 208: Craft 5 Bronze Frameworks
	-- plural, as words: Bronze Frameworks = {spell:3953} Bronze Framework
	["Craft 5 Bronze Frameworks"] = "5 Bronzerahmungen herstellen.",

	-- Step 211: Craft 5 Whirring Bronze Gizmos
	-- plural, as words: Whirring Bronze Gizmos = {spell:3942} Whirring Bronze Gizmo
	["Craft 5 Whirring Bronze Gizmos"] = "5 wirkende Bronze-Geheimtipps herstellen.",

	-- Step 214: Craft 5 Explosive Sheeps
	-- plural, as words: Explosive Sheeps = {spell:3955} Explosive Sheep
	["Craft 5 Explosive Sheeps"] = "5 Sprengschafe herstellen.",

	-- Step 215: Hand in Show Your Work
	-- {quest:3639} Show Your Work
	["Hand in {quest:3639}"] = "{quest:3639} abgeben.",

	-- Step 216: Mine 39 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 39 {item:3858}"] = "39 {item:3858} abbauen.",
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["For 21 Unstable Triggers."] = "Für 21 instabile Auslöser.",

	-- Step 219: Smelt 21 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 21 Mithril Bars · Professions tab (K by default)"] = "21 Mithrilbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 220: Get 21 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 21 {item:4338}"] = "21 {item:4338} besorgen.",

	-- Step 221: Train Artisan Engineering
	-- {skill:202} Engineering
	["Train Artisan {skill:202}"] = "{skill:202} als Handwerker ausbilden.",

	-- Step 222: Learn Unstable Trigger
	-- {spell:12591} Unstable Trigger
	["Learn {spell:12591}"] = "{spell:12591} lernen.",

	-- Step 224: Craft 21 Unstable Triggers · keep 20 for the bombs at 238
	-- plural, as words: Unstable Triggers = {item:10560} Unstable Trigger
	["Craft 21 Unstable Triggers · keep 20 for the bombs at 238"] = "21 instabile Auslöser herstellen, behalte 20 für die Bomben bei 238.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 215."] = "Das belegt {skill:202} bis etwa 215.",

	-- Step 225: Mine Gold, Mithril and Truesilver until Mining 245
	-- {skill:186} Mining
	["Mine Gold, Mithril and Truesilver until {skill:186} 245"] = "Gold, Mithril und Truesilber abbauen bis {skill:186} 245.",

	-- Step 226: Mine 120 Mithril Ore
	-- {item:3858} Mithril Ore
	["Mine 120 {item:3858}"] = "120 {item:3858} abbauen.",
	-- {skill:186} Mining
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["For 40 Mithril Casings. {skill:186} 245 to 274 on the way."] = "Für 40 Mithrilhüllen. {skill:186} 245 bis 274 auf dem Weg.",

	-- Step 229: Smelt 120 Mithril Bars · Professions tab (K by default)
	-- plural, as words: Mithril Bars = {item:3860} Mithril Bar
	["Smelt 120 Mithril Bars · Professions tab (K by default)"] = "120 Mithrilbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 230: Learn Mithril Casing
	-- {spell:12599} Mithril Casing
	["Learn {spell:12599}"] = "{spell:12599} lernen.",

	-- Step 232: Craft 40 Mithril Casings · keep them for the bombs at 238
	-- plural, as words: Mithril Casings = {item:10561} Mithril Casing
	["Craft 40 Mithril Casings · keep them for the bombs at 238"] = "40 Mithrilhüllen herstellen, für die Bomben bei 238.",
	-- {skill:202} Engineering
	["They take {skill:202} to about 238."] = "Das belegt {skill:202} bis etwa 238.",

	-- Step 233: Learn Hi-Explosive Bomb
	-- {spell:12619} Hi-Explosive Bomb
	["Learn {spell:12619}"] = "{spell:12619} lernen.",

	-- Step 235: Craft 20 Hi-Explosive Bombs until 250
	-- plural, as words: Hi-Explosive Bombs = {item:10562} Hi-Explosive Bomb
	["Craft 20 Hi-Explosive Bombs until 250"] = "20 Hohendynamiten herstellen, bis 250.",

	-- Step 236: Mine Mithril, Truesilver and Small Thorium until Mining 275
	-- {skill:186} Mining
	["Mine Mithril, Truesilver and Small Thorium until {skill:186} 275"] = "Mithril, Truesilber und Kleinthorium abbauen bis {skill:186} 275.",

	-- Step 237: Mine Truesilver, Small Thorium and Rich Thorium until Mining 300
	-- {skill:186} Mining
	["Mine Truesilver, Small Thorium and Rich Thorium until {skill:186} 300"] = "Truesilber, Kleinthorium und Reichthorium abbauen bis {skill:186} 300.",

	-- Step 238: Mine 88 Dense Stone
	-- {item:12365} Dense Stone
	["Mine 88 {item:12365}"] = "88 {item:12365} abbauen.",
	-- {item:15992} Dense Blasting Powder
	["For 44 {item:15992}."] = "Für 44 {item:15992}.",

	-- Step 239: Learn Dense Blasting Powder
	-- {spell:19788} Dense Blasting Powder
	["Learn {spell:19788}"] = "{spell:19788} lernen.",

	-- Step 240: Craft 44 Dense Blasting Powder until 260
	-- {item:15992} Dense Blasting Powder
	["Craft 44 {item:15992} until 260"] = "44 {item:15992} herstellen, bis 260.",
	-- {item:15997} Thorium Shells
	["The {item:15997} at 286 use 14, with those plans."] = "Das {item:15997} in 286 verbraucht 14, mit diesen Plänen.",

	-- Step 241: Learn Smelt Thorium
	-- {spell:16153} Smelt Thorium
	["Learn {spell:16153}"] = "{spell:16153} lernen.",

	-- Step 242: Mine 84 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 84 {item:10620}"] = "84 {item:10620} abbauen.",
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["For 28 Thorium Widgets."] = "Für 28 Thorium-Gadgets.",

	-- Step 243: Learn Smelt Thorium
	-- {skill:186} Mining
	["Taught at {skill:186} 250, earlier in the guide."] = "Beim {skill:186} 250 im vorherigen Guide gelehrt.",

	-- Step 245: Smelt 84 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 84 Thorium Bars · Professions tab (K by default)"] = "84 Thoriumbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 246: Get 28 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 28 Runecloths"] = "28 Runenwaden besorgen.",

	-- Step 247: Buy Schematic: Thorium Widget · Gearcutter Cogspinner
	-- {item:16042} Schematic: Thorium Widget · {npc:5175} Gearcutter Cogspinner
	["Buy {item:16042} · {npc:5175}"] = "{item:16042} kaufen · {npc:5175}",

	-- Step 248: Buy Schematic: Thorium Widget · Sovik
	-- {item:16042} Schematic: Thorium Widget · {npc:3413} Sovik
	["Buy {item:16042} · {npc:3413}"] = "{item:16042} kaufen · {npc:3413}",

	-- Step 249: Use Schematic: Thorium Widget
	-- {item:16042} Schematic: Thorium Widget
	["Use {item:16042}"] = "{item:16042} verwenden.",
	-- {item:15994} Thorium Widget
	["It teaches {item:15994}."] = "Es lehrt {item:15994}.",

	-- Step 251: Craft 28 Thorium Widgets until 286
	-- plural, as words: Thorium Widgets = {item:15994} Thorium Widget
	["Craft 28 Thorium Widgets until 286"] = "28 Thorium-Gadgets herstellen, bis 286.",

	-- Step 252: Buy Schematic: Thorium Shells at the Auction House
	-- {item:16051} Schematic: Thorium Shells
	["Buy {item:16051} at the Auction House"] = "{item:16051} auf dem Auktionhaus kaufen.",
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Saves 62 Thorium Bars; each craft makes 200 shells."] = "Spart 62 Thoriumbarren; jede Herstellung macht 200 Schalen.",
	["None listed, or too dear"] = "Nicht verzeichnet, oder zu teuer.",

	-- Step 253: Use Schematic: Thorium Shells
	-- {item:16051} Schematic: Thorium Shells
	["Use {item:16051}"] = "{item:16051} verwenden.",
	-- {item:15997} Thorium Shells
	["It teaches {item:15997}."] = "Es lehrt {item:15997}.",

	-- Step 254: Mine 28 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 28 {item:10620}"] = "28 {item:10620} abbauen.",
	-- {item:15997} Thorium Shells
	["For 14 {item:15997}."] = "Für 14 {item:15997}.",

	-- Step 257: Smelt 28 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 28 Thorium Bars · Professions tab (K by default)"] = "28 Thoriumbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 259: Craft 14 Thorium Shells until 300
	-- {item:15997} Thorium Shells
	["Craft 14 {item:15997} until 300"] = "14 {item:15997} herstellen, bis 300.",

	-- Step 260: Mine 90 Thorium Ore
	-- {item:10620} Thorium Ore
	["Mine 90 {item:10620}"] = "90 {item:10620} abbauen.",
	-- plural, as words: Thorium Tubes = {item:16000} Thorium Tube
	["For 15 Thorium Tubes."] = "Für 15 Thoriumröhren.",

	-- Step 263: Smelt 90 Thorium Bars · Professions tab (K by default)
	-- plural, as words: Thorium Bars = {item:12359} Thorium Bar
	["Smelt 90 Thorium Bars · Professions tab (K by default)"] = "90 Thoriumbarren schmelzen · Handwerks-Fenster (Standard-Tastenbelegung K)",

	-- Step 264: Buy Schematic: Thorium Tube · Xizzer Fizzbolt or Kor'gar
	-- {item:16047} Schematic: Thorium Tube · {npc:11185} Xizzer Fizzbolt · {npc:260565} Kor'gar
	["Buy {item:16047} · {npc:11185} or {npc:260565}"] = "{item:16047} kaufen · {npc:11185} oder {npc:260565}",

	-- Step 265: Buy Schematic: Thorium Tube · Xizzer Fizzbolt
	-- {item:16047} Schematic: Thorium Tube · {npc:11185} Xizzer Fizzbolt
	["Buy {item:16047} · {npc:11185}"] = "{item:16047} kaufen · {npc:11185}",

	-- Step 266: Use Schematic: Thorium Tube
	-- {item:16047} Schematic: Thorium Tube
	["Use {item:16047}"] = "{item:16047} verwenden.",
	-- {item:16000} Thorium Tube
	["It teaches {item:16000}."] = "Es lehrt {item:16000}.",

	-- Step 268: Craft 15 Thorium Tubes until 300
	-- plural, as words: Thorium Tubes = {item:16000} Thorium Tube
	["Craft 15 Thorium Tubes until 300"] = "15 Thoriumröhren herstellen, bis 300.",
	["Yellow from 295: short of 300? A few more do it."] = "Gelb von 295: unter 300? Ein paar mehr schaffen das.",
}
