-- German (deDE): the guide forever/professions/first-aid (forever/professions/first-aid.guide).
-- Written by `forge i18n guides sync deDE`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in German (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in German words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn First Aid
	-- {skill:129} First Aid
	["Learn {skill:129}"] = "Lerne {skill:129}",
	["No character level needed."] = "Es ist keine Charakterstufe erforderlich.",

	-- Step 2: Get 144 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 144 {item:2589}"] = "Besorge 144 {item:2589}",
	-- plural, as words: Linen Bandages = {item:1251} Linen Bandage · Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["For 50 Linen Bandages and 47 Heavy Linen Bandages."] = "Für 50 Leinenverbände und 47 schwere Leinenverbände.",

	-- Step 3: Craft 50 Linen Bandages until 40
	-- plural, as words: Linen Bandages = {item:1251} Linen Bandage
	["Craft 50 Linen Bandages until 40"] = "Stelle 50 Leinenverbände her, bis 40",

	-- Step 4: Learn Heavy Linen Bandage
	-- {spell:3276} Heavy Linen Bandage
	["Learn {spell:3276}"] = "Lerne {spell:3276}",

	-- Step 5: Craft 47 Heavy Linen Bandages until 75
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["Craft 47 Heavy Linen Bandages until 75"] = "Stelle 47 schwere Leinenverbände her, bis 75",

	-- Step 6: Get 26 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 26 {item:2589}"] = "Besorge 26 {item:2589}",
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["For 13 Heavy Linen Bandages."] = "Für 13 schwere Leinenverbände.",

	-- Step 7: Train Journeyman First Aid
	-- {skill:129} First Aid
	-- was: ["Journeyman {skill:129}"] = "{skill:129} (Geselle)"
	["Train Journeyman {skill:129}"] = "Ausbildung zum Gesellen: {skill:129}",

	-- Step 8: Learn Heavy Linen Bandage
	["Taught at 40, earlier in the guide."] = "Du lernst das schon früher im Guide bei 40.",

	-- Step 9: Craft 13 Heavy Linen Bandages until 80
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["Craft 13 Heavy Linen Bandages until 80"] = "Stelle 13 schwere Leinenverbände her, bis 80",

	-- Step 10: Get 154 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 154 {item:2592}"] = "Besorge 154 {item:2592}",
	-- plural, as words: Wool Bandages = {spell:3277} Wool Bandage · Heavy Wool Bandages = {spell:3278} Heavy Wool Bandage
	["For 52 Wool Bandages and 51 Heavy Wool Bandages."] = "Für 52 Wollverbände und 51 schwere Wollverbände.",

	-- Step 11: Learn Wool Bandage
	-- {spell:3277} Wool Bandage
	["Learn {spell:3277}"] = "Lerne {spell:3277}",

	-- Step 12: Craft 52 Wool Bandages until 115
	-- plural, as words: Wool Bandages = {spell:3277} Wool Bandage
	["Craft 52 Wool Bandages until 115"] = "Stelle 52 Wollverbände her, bis 115",

	-- Step 13: Learn Heavy Wool Bandage
	-- {spell:3278} Heavy Wool Bandage
	["Learn {spell:3278}"] = "Lerne {spell:3278}",

	-- Step 14: Craft 51 Heavy Wool Bandages until 150
	-- plural, as words: Heavy Wool Bandages = {spell:3278} Heavy Wool Bandage
	["Craft 51 Heavy Wool Bandages until 150"] = "Stelle 51 schwere Wollverbände her, bis 150",

	-- Step 15: Get 132 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 132 {item:4306}"] = "Besorge 132 {item:4306}",
	-- plural, as words: Silk Bandages = {item:6450} Silk Bandage · Heavy Silk Bandages = {item:6451} Heavy Silk Bandage
	["For 44 Silk Bandages and 44 Heavy Silk Bandages."] = "Für 44 Seidenverbände und 44 schwere Seidenverbände.",

	-- Step 16: Learn Silk Bandage
	-- {spell:7928} Silk Bandage
	["Learn {spell:7928}"] = "Lerne {spell:7928}",
	["The trainers teach it, not the book's seller."] = "Das bringen die Lehrer bei, nicht der Verkäufer des Buchs.",

	-- Step 17: Buy Expert First Aid - Under Wraps · Deneb Walker
	-- {item:16084} Expert First Aid - Under Wraps · {npc:2805} Deneb Walker
	["Buy {item:16084} · {npc:2805}"] = "Kaufe {item:16084} · {npc:2805}",

	-- Step 18: Buy Expert First Aid - Under Wraps · Balai Lok'Wein
	-- {item:16084} Expert First Aid - Under Wraps · {npc:13476} Balai Lok'Wein
	["Buy {item:16084} · {npc:13476}"] = "Kaufe {item:16084} · {npc:13476}",

	-- Step 19: Read Expert First Aid - Under Wraps
	-- {item:16084} Expert First Aid - Under Wraps
	["Read {item:16084}"] = "Lies {item:16084}",
	-- {skill:129} First Aid
	["It teaches Expert {skill:129} from your bags."] = "Lehrt {skill:129} (Experte), direkt aus deinen Taschen.",

	-- Step 20: Buy Manual: Heavy Silk Bandage · Deneb Walker
	-- {item:16112} Manual: Heavy Silk Bandage · {npc:2805} Deneb Walker
	["Buy {item:16112} · {npc:2805}"] = "Kaufe {item:16112} · {npc:2805}",

	-- Step 21: Buy Manual: Heavy Silk Bandage · Balai Lok'Wein
	-- {item:16112} Manual: Heavy Silk Bandage · {npc:13476} Balai Lok'Wein
	["Buy {item:16112} · {npc:13476}"] = "Kaufe {item:16112} · {npc:13476}",

	-- Step 22: Buy Manual: Mageweave Bandage · Deneb Walker
	-- {item:16113} Manual: Mageweave Bandage · {npc:2805} Deneb Walker
	["Buy {item:16113} · {npc:2805}"] = "Kaufe {item:16113} · {npc:2805}",

	-- Step 23: Buy Manual: Mageweave Bandage · Balai Lok'Wein
	-- {item:16113} Manual: Mageweave Bandage · {npc:13476} Balai Lok'Wein
	["Buy {item:16113} · {npc:13476}"] = "Kaufe {item:16113} · {npc:13476}",

	-- Step 24: Craft 44 Silk Bandages until 180
	-- plural, as words: Silk Bandages = {item:6450} Silk Bandage
	["Craft 44 Silk Bandages until 180"] = "Stelle 44 Seidenverbände her, bis 180",

	-- Step 25: Use Manual: Heavy Silk Bandage
	-- {item:16112} Manual: Heavy Silk Bandage
	["Use {item:16112}"] = "Benutze {item:16112}",
	-- {item:6451} Heavy Silk Bandage
	["It teaches {item:6451}."] = "Lehrt {item:6451}.",

	-- Step 26: Craft 44 Heavy Silk Bandages until 210
	-- plural, as words: Heavy Silk Bandages = {item:6451} Heavy Silk Bandage
	["Craft 44 Heavy Silk Bandages until 210"] = "Stelle 44 schwere Seidenverbände her, bis 210",

	-- Step 27: Get 19 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 19 {item:4338}"] = "Besorge 19 {item:4338}",
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["For 19 Mageweave Bandages."] = "Für 19 Magiestoffverbände.",

	-- Step 28: Use Manual: Mageweave Bandage
	-- {item:16113} Manual: Mageweave Bandage
	["Use {item:16113}"] = "Benutze {item:16113}",
	-- {item:8544} Mageweave Bandage
	["It teaches {item:8544}."] = "Lehrt {item:8544}.",

	-- Step 29: Craft 19 Mageweave Bandages until 225
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["Craft 19 Mageweave Bandages until 225"] = "Stelle 19 Magiestoffverbände her, bis 225",

	-- Step 30: Get 86 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 86 {item:4338}"] = "Besorge 86 {item:4338}",
	["For the crafts to 260."] = "Für die Herstellungen bis 260.",

	-- Step 31: Reach level 35
	["Reach level 35"] = "Erreiche Stufe 35",
	-- {quest:6622} Triage
	["{quest:6622} asks for level 35."] = "{quest:6622} verlangt Stufe 35.",

	-- Step 32: Accept Triage
	-- {quest:6624} Triage
	["Accept {quest:6624}"] = "Nimm {quest:6624} an",

	-- Step 33: Complete Triage
	-- {quest:6624} Triage
	["Complete {quest:6624}"] = "Schließe {quest:6624} ab",
	["His bandages, not yours: 15 saved wins, 6 deaths fail."] = "Seine Verbände, nicht deine: 15 Rettungen gewinnen, 6 Tode verlieren.",

	-- Step 34: Hand in Triage
	-- {quest:6624} Triage
	["Hand in {quest:6624}"] = "Gib {quest:6624} ab",
	-- {skill:129} First Aid
	["It teaches Artisan {skill:129}."] = "Lehrt {skill:129} (Fachmann).",

	-- Step 35: Accept Triage
	-- {quest:6622} Triage
	["Accept {quest:6622}"] = "Nimm {quest:6622} an",

	-- Step 36: Complete Triage
	-- {quest:6622} Triage
	["Complete {quest:6622}"] = "Schließe {quest:6622} ab",

	-- Step 37: Hand in Triage
	-- {quest:6622} Triage
	["Hand in {quest:6622}"] = "Gib {quest:6622} ab",

	-- Step 38: Use Manual: Mageweave Bandage
	["Taught at 210, earlier in the guide."] = "Bei 210 früher im Guide gelernt.",

	-- Step 39: Craft 26 Mageweave Bandages until 240
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["Craft 26 Mageweave Bandages until 240"] = "Stelle 26 Magiestoffverbände her, bis 240",
	["The doctor teaches the next ones at 240, 260 and 290."] = "Der Arzt bringt dir die nächsten bei 240, 260 und 290 bei.",

	-- Step 40: Learn Heavy Mageweave Bandage
	-- {spell:10841} Heavy Mageweave Bandage
	["Learn {spell:10841}"] = "Lerne {spell:10841}",

	-- Step 41: Craft 30 Heavy Mageweave Bandages until 260
	-- plural, as words: Heavy Mageweave Bandages = {item:8545} Heavy Mageweave Bandage
	["Craft 30 Heavy Mageweave Bandages until 260"] = "Stelle 30 schwere Magiestoffverbände her, bis 260",

	-- Step 42: Get 71 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 71 Runecloths"] = "Besorge 71 Runenstoffe",
	["For the crafts to 300."] = "Für die Herstellungen bis 300.",

	-- Step 43: Learn Runecloth Bandage
	-- {spell:18629} Runecloth Bandage
	["Learn {spell:18629}"] = "Lerne {spell:18629}",

	-- Step 44: Craft 47 Runecloth Bandages until 290
	-- plural, as words: Runecloth Bandages = {item:14529} Runecloth Bandage
	["Craft 47 Runecloth Bandages until 290"] = "Stelle 47 Runenstoffverbände her, bis 290",

	-- Step 45: Learn Heavy Runecloth Bandage
	-- {spell:18630} Heavy Runecloth Bandage
	["Learn {spell:18630}"] = "Lerne {spell:18630}",

	-- Step 46: Craft 12 Heavy Runecloth Bandages until 300
	-- plural, as words: Heavy Runecloth Bandages = {item:14530} Heavy Runecloth Bandage
	["Craft 12 Heavy Runecloth Bandages until 300"] = "Stelle 12 schwere Runenstoffverbände her, bis 300",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any {skill:129} trainer of your faction teaches Apprentice {skill:129} (any character level, 1s); the arrow picks the nearest. Forever teaches {item:118} with it: {item:2447}, {item:2678} and an {item:3371}, orange to 55. With {skill:182} it can replace the Linen Bandages below."] = "Jeder {skill:129}-Lehrer deiner Fraktion lehrt Lehrling in {skill:129} (jede Charakterstufe, 1s); der Pfeil wählt den nächsten. Forever lehrt dazu {item:118}: {item:2447}, {item:2678} und {item:3371}, orange bis 55. Mit {skill:182} kann es die Leinenverbände unten ersetzen.",
	-- ["Any {skill:129} trainer of your faction teaches Apprentice {skill:129} (character level 5); the arrow picks the nearest."] = "Jeder Lehrer für {skill:129} deiner Fraktion lehrt {skill:129} (Lehrling) (Charakterstufe 5); der Pfeil wählt den nächsten.",
	-- ["Any {skill:129} trainer of your faction teaches Apprentice {skill:129} (character level 5, 1s); the arrow picks the nearest. Forever teaches {item:118} with it: {item:2447}, {item:2678} and an {item:3371}, orange to 55. With {skill:182} it can replace the Linen Bandages below."] = "Jeder {skill:129}-Lehrer deiner Fraktion lehrt Lehrling in {skill:129} (Charakterstufe 5, 1s); der Pfeil wählt den nächsten. Forever lehrt dazu {item:118}: {item:2447}, {item:2678} und {item:3371}, orange bis 55. Mit {skill:182} kann es die Leinenverbände unten ersetzen.",
	-- ["Artisan {skill:129}"] = "{skill:129} (Fachmann)",
	-- ["Artisan {skill:129} comes from the {quest:6622} quest. It needs skill 225 and level 35; the {skill:129} trainer in {zone:1454} sends you to the doctor in {area:321}. Bring the Mageweave (about 74) and {item:14047} (about 65) for 225-300 now: bandages need no fire, so you craft 225-300 beside the doctor, who teaches the Artisan bandages."] = "Meister in {skill:129} gibt es durch die Quest {quest:6622}. Sie braucht Fertigkeit 225 und Stufe 35; der {skill:129}-Lehrer in {zone:1454} schickt dich zum Arzt in {area:321}. Bring jetzt den Magiestoff (etwa 74) und {item:14047} (etwa 65) für 225-300 mit: Verbände brauchen kein Feuer, also stellst du 225-300 neben dem Arzt her, der die Verbände des Meisters lehrt.",
	-- ["Artisan {skill:129} comes from the {quest:6622} quest. It needs skill 225 and level 40; the {skill:129} trainer in {zone:1454} sends you to the doctor in {area:321}."] = "{skill:129} (Fachmann) gibt es über die Quest {quest:6622}. Sie braucht Fertigkeit 225 und Stufe 40; der Lehrer für {skill:129} in {zone:1454} schickt dich zum Arzt in {area:321}.",
	-- ["Artisan {skill:129} comes from the {quest:6624} quest. It needs skill 225 and level 35; the {skill:129} trainer in {zone:1455} sends you to the doctor in Theramore. Bring the Mageweave (about 74) and {item:14047} (about 65) for 225-300 now: bandages need no fire, so you craft 225-300 beside the doctor, who teaches the Artisan bandages."] = "Meister in {skill:129} gibt es durch die Quest {quest:6624}. Sie braucht Fertigkeit 225 und Stufe 35; der {skill:129}-Lehrer in {zone:1455} schickt dich zum Arzt in Theramore. Bring jetzt den Magiestoff (etwa 74) und {item:14047} (etwa 65) für 225-300 mit: Verbände brauchen kein Feuer, also stellst du 225-300 neben dem Arzt her, der die Verbände des Meisters lehrt.",
	-- ["Artisan {skill:129} comes from the {quest:6624} quest. It needs skill 225 and level 40; the {skill:129} trainer in {zone:1455} sends you to the doctor in Theramore."] = "{skill:129} (Fachmann) gibt es über die Quest {quest:6624}. Sie braucht Fertigkeit 225 und Stufe 40; der Lehrer für {skill:129} in {zone:1455} schickt dich zum Arzt in Theramore.",
	-- ["Buy and read {item:16084} (Expert {skill:129})"] = "Kauf und lies {item:16084} ({skill:129} (Experte))",
	-- ["Expert {skill:129}"] = "{skill:129} (Experte)",
	-- ["Expert {skill:129} raises the cap to 225; it needs skill 125 and character level 20: it is a book, {item:16084} (1g); the arrow picks its nearest seller for your faction. Buy it and read it. The same vendor sells the Heavy Silk and {item:8544} manuals (22s and 50s): buy both now, you read them at 180 and 210."] = "Experte in {skill:129} hebt die Obergrenze auf 225 an; er braucht Fertigkeit 125 und Charakterstufe 20: Es ist ein Buch, {item:16084} (1g); der Pfeil wählt den nächsten Verkäufer für deine Fraktion. Kauf es und lies es. Derselbe Händler verkauft die Handbücher für Schwere Seidenverbände und {item:8544} (22s und 50s): Kauf beide jetzt, du liest sie bei 180 und 210.",
	-- ["Expert {skill:129} raises the cap to 225; it needs skill 125 and character level 20: it is a book, {item:16084}; the arrow picks its nearest seller for your faction. Buy it and read it. The same vendor sells the Heavy Silk and {item:8544} manuals: buy both now, you read them at 180 and 210."] = "{skill:129} (Experte) hebt die Obergrenze auf 225; dafür brauchst du Fertigkeit 125 und Charakterstufe 20: Es ist ein Buch, {item:16084}; der Pfeil wählt den nächsten Verkäufer für deine Fraktion. Kauf es und lies es. Derselbe Händler verkauft die Handbücher für Schwerer Seidenverband und {item:8544}: Kauf beide jetzt, du liest sie bei 180 und 210.",
	-- ["Journeyman {skill:129}"] = "{skill:129} (Geselle)",
	-- ["Journeyman {skill:129} raises the cap to 150; it needs skill 50 and character level 10: the arrow picks the nearest {skill:129} trainer of your faction. Learn {spell:3276} on the same visit."] = "{skill:129} (Geselle) hebt die Obergrenze auf 150; dafür brauchst du Fertigkeit 50 und Charakterstufe 10: Der Pfeil wählt den nächsten Lehrer für {skill:129} deiner Fraktion. Lerne beim selben Besuch {spell:3276}.",
	-- ["Journeyman {skill:129} raises the cap to 150; it needs skill 50 and character level 10: the arrow picks the nearest {skill:129} trainer of your faction; training costs 5s."] = "Geselle in {skill:129} hebt die Obergrenze auf 150 an; er braucht Fertigkeit 50 und Charakterstufe 10: Der Pfeil wählt den nächsten {skill:129}-Lehrer deiner Fraktion; die Ausbildung kostet 5s.",
	-- ["Journeyman {skill:129} raises the cap to 150; it needs skill 50 and no character level: the arrow picks the nearest {skill:129} trainer of your faction; training costs 5s."] = "Geselle in {skill:129} hebt die Obergrenze auf 150 an; er braucht Fertigkeit 50 und keine Charakterstufe: Der Pfeil wählt den nächsten {skill:129}-Lehrer deiner Fraktion; die Ausbildung kostet 5s.",
	-- ["Trauma"] = "Trauma",
	-- ["What {item:1251} takes that the Auction House sells: 41 {item:2589}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:1251} brauchst und das Auktionshaus verkauft: 41 {item:2589}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:14529} takes that the Auction House sells: 65 {item:14047}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:14529} brauchst und das Auktionshaus verkauft: 65 {item:14047}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:2581} takes that the Auction House sells: 20 {item:2589}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:2581} brauchst und das Auktionshaus verkauft: 20 {item:2589}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:2581} takes that the Auction House sells: 92 {item:2589}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:2581} brauchst und das Auktionshaus verkauft: 92 {item:2589}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:6450} takes that the Auction House sells: 42 {item:4306}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:6450} brauchst und das Auktionshaus verkauft: 42 {item:4306}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:6451} takes that the Auction House sells: 84 {item:4306}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:6451} brauchst und das Auktionshaus verkauft: 84 {item:4306}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:8544} takes that the Auction House sells: 18 {item:4338}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:8544} brauchst und das Auktionshaus verkauft: 18 {item:4338}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:8544} takes that the Auction House sells: 24 {item:4338}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:8544} brauchst und das Auktionshaus verkauft: 24 {item:4338}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {item:8545} takes that the Auction House sells: 50 {item:4338}. The counts drop by what your bags, bank and mail hold."] = "Was du für {item:8545} brauchst und das Auktionshaus verkauft: 50 {item:4338}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {spell:3277} takes that the Auction House sells: 49 {item:2592}. The counts drop by what your bags, bank and mail hold."] = "Was du für {spell:3277} brauchst und das Auktionshaus verkauft: 49 {item:2592}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {spell:3278} takes that the Auction House sells: 22 {item:2592}. The counts drop by what your bags, bank and mail hold."] = "Was du für {spell:3278} brauchst und das Auktionshaus verkauft: 22 {item:2592}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["What {spell:3278} takes that the Auction House sells: 76 {item:2592}. The counts drop by what your bags, bank and mail hold."] = "Was du für {spell:3278} brauchst und das Auktionshaus verkauft: 76 {item:2592}. Die Zahlen sinken um das, was du schon in Taschen, Bank und Post hast.",
	-- ["humanoids of level 15-30 drop {item:2592} (or buy it at the Auction House)."] = "Humanoide der Stufe 15-30 lassen {item:2592} fallen (oder kauf ihn im Auktionshaus).",
	-- ["humanoids of level 25-45 drop {item:4306} (or buy it at the Auction House)."] = "Humanoide der Stufe 25-45 lassen {item:4306} fallen (oder kauf ihn im Auktionshaus).",
	-- ["humanoids of level 35-50 drop {item:4338} (or buy it at the Auction House)."] = "Humanoide der Stufe 35-50 lassen {item:4338} fallen (oder kauf ihn im Auktionshaus).",
	-- ["humanoids of level 45-60 drop {item:14047} (or buy it at the Auction House)."] = "Humanoide der Stufe 45-60 lassen {item:14047} fallen (oder kauf ihn im Auktionshaus).",
	-- ["humanoids of level 5-20 drop {item:2589} (or buy it at the Auction House)."] = "Humanoide der Stufe 5-20 lassen {item:2589} fallen (oder kauf ihn im Auktionshaus).",
	-- ["{item:1251} is orange from 1 (yellow at 30, green at 45, grey at 60): about 41 crafts to 40. Bandages need no fire: craft them anywhere. At 20 the trainer also teaches {item:279968} (1s; the Camping 101: {skill:129} quest at your starting area's camp teaches it free), Forever's camping item for {skill:129}: three Linen Bandages and a {item:159}; it gives a few points until 25."] = "{item:1251} ist ab 1 orange (gelb bei 30, grün bei 45, grau bei 60): etwa 41 Herstellungen bis 40. Verbände brauchen kein Feuer: Stelle sie überall her. Bei 20 lehrt der Lehrer auch {item:279968} (1s; die Quest Camping 101: {skill:129} im Camp deines Startgebiets lehrt es kostenlos), Forevers Camping-Gegenstand für {skill:129}: drei Leinenverbände und {item:159}; er bringt bis 25 ein paar Punkte.",
	-- ["{item:1251} is orange from 1 (yellow at 30, grey at 60): about 61 crafts to 50. Bandages need no fire: craft them anywhere."] = "{item:1251} ist ab 1 orange (gelb ab 30, grau ab 60): etwa 61 Herstellungen bis 50. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:1251}: Auction House"] = "{item:1251}: Auktionshaus",
	-- ["{item:1251}: cloth"] = "{item:1251}: Stoff",
	-- ["{item:14047} drops from humanoids of level 45-60: keep what you loot as you level, or take it from your bank."] = "{item:14047} ist Beute von Humanoiden der Stufen 45-60: Behalte, was du beim Leveln erbeutest oder hol es aus deiner Bank.",
	-- ["{item:14529} is yellow from 260 (yellow at 260, green at 290, grey at 320): about 65 crafts to 300. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321}). {item:14529} turns green at 290, yet to 300 it takes about the same {item:14047} as switching to {item:14530} (the doctor teaches it at 290): one recipe is enough."] = "{item:14529} ist von 260 gelb (gelb bei 260, grün bei 290, grau bei 320): ungefähr 65 Handwerke bis 300. Verbande brauchen kein Feuer: bastle sie überall. Falls du das noch nicht gelernt hast: nur der Arzt von {quest:6622} teacht es ({npc:12939} in Theramore, {npc:12920} in {area:321}). {item:14529} wird bei 290 grün, bis 300 benötigt es ungefähr das gleiche {item:14047} wie zum Wechseln zu {item:14530} (der Arzt teacht es bei 290): ein Rezept reicht.",
	-- ["{item:14529} is yellow from 260 (yellow at 260, green at 290, grey at 320): about 65 crafts to 300. Bandages need no fire: craft them anywhere. {item:14529} turns green at 290, yet to 300 it takes about the same {item:14047} as switching to {item:14530} (the doctor teaches it at 290): one recipe is enough."] = "{item:14529} ist ab 260 gelb (gelb bei 260, grün bei 290, grau bei 320): etwa 65 Herstellungen bis 300. Verbände brauchen kein Feuer: Stelle sie überall her. {item:14529} wird bei 290 grün, braucht aber bis 300 etwa genauso viel {item:14047} wie der Wechsel zu {item:14530} (der Arzt lehrt es bei 290): Ein Rezept genügt.",
	-- ["{item:14529} is yellow from 260 (yellow at 260, grey at 320): about 65 crafts to 300. Bandages need no fire: craft them anywhere. {item:14529} stays yellow to 320, so it carries you to 300 without a trip for Heavy Runecloth."] = "{item:14529} ist ab 260 gelb (gelb ab 260, grau ab 320): etwa 65 Herstellungen bis 300. Verbände brauchen kein Feuer: Stell sie überall her. {item:14529} bleibt bis 320 gelb und bringt dich so ohne einen Weg für den Schweren Runenstoffverband bis 300.",
	-- ["{item:14529}: Auction House"] = "{item:14529}: Auktionshaus",
	-- ["{item:14529}: cloth"] = "{item:14529}: Stoff",
	-- ["{item:2581} is orange from 40 (yellow at 50, green at 75, grey at 100): about 10 crafts to 50. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 40 for 1s; the arrow picks the nearest."] = "{item:2581} ist ab 40 orange (gelb bei 50, grün bei 75, grau bei 100): etwa 10 Herstellungen bis 50. Verbände brauchen kein Feuer: Stelle sie überall her. Jeder {skill:129}-Lehrer deiner Fraktion lehrt es ab Fertigkeit 40 für 1s; der Pfeil wählt den nächsten.",
	-- ["{item:2581} is yellow from 50 (yellow at 50, green at 75, grey at 100): about 46 crafts to 80. Bandages need no fire: craft them anywhere. Herbalists: {item:858} (from 55, 1s 50c; {item:2450}, two {item:2678} and an {item:3371}) is orange to 85."] = "{item:2581} ist ab 50 gelb (gelb bei 50, grün bei 75, grau bei 100): etwa 46 Herstellungen bis 80. Verbände brauchen kein Feuer: Stelle sie überall her. Kräuterkundler: {item:858} (ab 55, 1s 50c; {item:2450}, zwei {item:2678} und {item:3371}) ist bis 85 orange.",
	-- ["{item:2581} is yellow from 50 (yellow at 50, green at 75, grey at 100): about 46 crafts to 80. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: any {skill:129} trainer of your faction teaches it for 1s; the arrow picks the nearest. Herbalists: {item:858} (from 55, 1s 50c; {item:2450}, two {item:2678} and an {item:3371}) is orange to 85."] = "{item:2581} ist von 50 gelb (gelb bei 50, grün bei 75, grau bei 100): ungefähr 46 Handwerke bis 80. Verbande brauchen kein Feuer: bastle sie überall. Falls du das noch nicht gelernt hast: jede {skill:129}-Ausbilderin deiner Fraktion teacht es für 1s; der Pfeil whipst den Nächsten. Pflanzenschmießer: {item:858} (von 55, 1s 50 Cent; {item:2450}, zwei {item:2678} und ein {item:3371}) ist bis 85 orange.",
	-- ["{item:2581} is yellow from 50 (yellow at 50, grey at 100): about 46 crafts to 80. Bandages need no fire: craft them anywhere."] = "{item:2581} ist ab 50 gelb (gelb ab 50, grau ab 100): etwa 46 Herstellungen bis 80. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:2581}: Auction House"] = "{item:2581}: Auktionshaus",
	-- ["{item:2581}: cloth"] = "{item:2581}: Stoff",
	-- ["{item:2589} drops from humanoids of level 5-20: keep what you loot as you level, or take it from your bank."] = "{item:2589} ist Beute von Humanoiden der Stufen 5-20: Behalte, was du beim Leveln erbeutest oder hol es aus deiner Bank.",
	-- ["{item:2592} drops from humanoids of level 15-30: keep what you loot as you level, or take it from your bank."] = "{item:2592} ist Beute von Humanoiden der Stufen 15-30: Behalte, was du beim Leveln erbeutest oder hol es aus deiner Bank.",
	-- ["{item:4306} drops from humanoids of level 25-45: keep what you loot as you level, or take it from your bank."] = "{item:4306} ist Beute von Humanoiden der Stufen 25-45: Behalte, was du beim Leveln erbeutest oder hol es aus deiner Bank.",
	-- ["{item:4338} drops from humanoids of level 35-50: keep what you loot as you level, or take it from your bank."] = "{item:4338} ist Beute von Humanoiden der Stufen 35-50: Behalte, was du beim Leveln erbeutest oder hol es aus deiner Bank.",
	-- ["{item:6450} is yellow from 150 (yellow at 150, green at 180, grey at 210): about 42 crafts to 180. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 150 for 50s; the arrow picks the nearest."] = "{item:6450} ist ab 150 gelb (gelb bei 150, grün bei 180, grau bei 210): etwa 42 Herstellungen bis 180. Verbände brauchen kein Feuer: Stelle sie überall her. Jeder {skill:129}-Lehrer deiner Fraktion lehrt es ab Fertigkeit 150 für 50s; der Pfeil wählt den nächsten.",
	-- ["{item:6450} is yellow from 150 (yellow at 150, grey at 210): about 42 crafts to 180. Bandages need no fire: craft them anywhere."] = "{item:6450} ist ab 150 gelb (gelb ab 150, grau ab 210): etwa 42 Herstellungen bis 180. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:6450}: Auction House"] = "{item:6450}: Auktionshaus",
	-- ["{item:6450}: cloth"] = "{item:6450}: Stoff",
	-- ["{item:6451} is yellow from 180 (yellow at 180, green at 210, grey at 240): about 42 crafts to 210. Bandages need no fire: craft them anywhere."] = "{item:6451} ist ab 180 gelb (gelb bei 180, grün bei 210, grau bei 240): etwa 42 Herstellungen bis 210. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:6451} is yellow from 180 (yellow at 180, green at 210, grey at 240): about 42 crafts to 210. Bandages need no fire: craft them anywhere. Read the {item:16112} you bought with Expert {skill:129} to learn it; without one, the vendor who sold you the book sells it too."] = "{item:6451} ist gelb ab 180 (gelb bei 180, grün bei 210, grau bei 240): etwa 42 Herstellungen bis 210. Verbände brauchen kein Feuer: Stell sie überall her. Lies {item:16112}, das du mit {skill:129} (Experte) gekauft hast, um es zu lernen; ohne es verkauft es der Händler, der dir das Buch verkauft hat, ebenfalls.",
	-- ["{item:6451} is yellow from 180 (yellow at 180, grey at 240): about 42 crafts to 210. Bandages need no fire: craft them anywhere."] = "{item:6451} ist ab 180 gelb (gelb ab 180, grau ab 240): etwa 42 Herstellungen bis 210. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:6451}: Auction House"] = "{item:6451}: Auktionshaus",
	-- ["{item:6451}: cloth"] = "{item:6451}: Stoff",
	-- ["{item:8544} is yellow from 210 (yellow at 210, green at 240, grey at 270): about 18 crafts to 225. Bandages need no fire: craft them anywhere."] = "{item:8544} ist ab 210 gelb (gelb bei 210, grün bei 240, grau bei 270): etwa 18 Herstellungen bis 225. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:8544} is yellow from 210 (yellow at 210, green at 240, grey at 270): about 18 crafts to 225. Bandages need no fire: craft them anywhere. Read the {item:16113} you bought with Expert {skill:129} to learn it; without one, the vendor who sold you the book sells it too."] = "{item:8544} ist gelb ab 210 (gelb bei 210, grün bei 240, grau bei 270): etwa 18 Herstellungen bis 225. Verbände brauchen kein Feuer: Stell sie überall her. Lies {item:16113}, das du mit {skill:129} (Experte) gekauft hast, um es zu lernen; ohne es verkauft es der Händler, der dir das Buch verkauft hat, ebenfalls.",
	-- ["{item:8544} is yellow from 210 (yellow at 210, grey at 270): about 18 crafts to 225. Bandages need no fire: craft them anywhere."] = "{item:8544} ist ab 210 gelb (gelb ab 210, grau ab 270): etwa 18 Herstellungen bis 225. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:8544} is yellow from 225 (yellow at 210, green at 240, grey at 270): about 24 crafts to 240. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: read the {item:16113} (the vendor who sold you the Expert {skill:129} book sells it). {item:8544} turns green at 240: switch to Heavy Mageweave there, which costs less cloth than green Mageweave Bandages to 260."] = "{item:8544} ist von 225 gelb (gelb bei 210, grün bei 240, grau bei 270): ungefähr 24 Handwerke bis 240. Verbande brauchen kein Feuer: bastle sie überall. Falls du das noch nicht gelernt hast: lies die {item:16113} (der Händler, der dir das Experten-{skill:129}-Buch verkauft, verkauft es). {item:8544} wird bei 240 grün: wechsle dort zu Schwer-Magewebe, das weniger Stoff kostet als grünes Magewebe-Verbande bis 260.",
	-- ["{item:8544} is yellow from 225 (yellow at 210, green at 240, grey at 270): about 24 crafts to 240. Bandages need no fire: craft them anywhere. {item:8544} turns green at 240: switch to Heavy Mageweave there, which costs less cloth than green Mageweave Bandages to 260."] = "{item:8544} ist ab 225 gelb (gelb bei 210, grün bei 240, grau bei 270): etwa 24 Herstellungen bis 240. Verbände brauchen kein Feuer: Stelle sie überall her. {item:8544} wird bei 240 grün: Wechsle dort zum Schweren Magiestoffverband, der bis 260 weniger Stoff kostet als grüne Magiestoffverbände.",
	-- ["{item:8544} is yellow from 225 (yellow at 210, grey at 270): about 88 crafts to 260. Bandages need no fire: craft them anywhere. {item:8544} stays yellow to 270; one recipe to 260 saves two trips to the doctor."] = "{item:8544} ist ab 225 gelb (gelb ab 210, grau ab 270): etwa 88 Herstellungen bis 260. Verbände brauchen kein Feuer: Stelle sie überall her. {item:8544} bleibt bis 270 gelb; ein Rezept bis 260 spart zwei Wege zum Arzt.",
	-- ["{item:8544}: Auction House"] = "{item:8544}: Auktionshaus",
	-- ["{item:8544}: cloth"] = "{item:8544}: Stoff",
	-- ["{item:8545} is yellow from 240 (yellow at 240, green at 270, grey at 300): about 25 crafts to 260. Bandages need no fire: craft them anywhere."] = "{item:8545} ist ab 240 gelb (gelb bei 240, grün bei 270, grau bei 300): etwa 25 Herstellungen bis 260. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{item:8545} is yellow from 240 (yellow at 240, green at 270, grey at 300): about 25 crafts to 260. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321})."] = "{item:8545} ist von 240 gelb (gelb bei 240, grün bei 270, grau bei 300): ungefähr 25 Handwerke bis 260. Verbande brauchen kein Feuer: bastle sie überall. Falls du das noch nicht gelernt hast: nur der Arzt von {quest:6622} teacht es ({npc:12939} in Theramore, {npc:12920} in {area:321}).",
	-- ["{item:8545}: Auction House"] = "{item:8545}: Auktionshaus",
	-- ["{item:8545}: cloth"] = "{item:8545}: Stoff",
	-- ["{quest:6622}: the doctor hands you Triage Bandages; use those, not your own. Fifteen wounded soldiers lie on the floor inside: bandage the critically injured first, then the badly injured, then the injured, before any die (show the health bars with Ctrl+V). Turn the quest in the moment fifteen are saved: the others keep dying, and too many deaths fail it even after it reads complete. If it fails, abandon it and take it again."] = "{quest:6622}: Der Arzt gibt dir Triage Bandages; benutze diese, nicht deine eigenen. Drinnen liegen fünfzehn verwundete Soldaten auf dem Boden: Verbinde zuerst die kritisch Verletzten, dann die schwer Verletzten, dann die Verletzten, bevor welche sterben (Lebensbalken anzeigen mit Strg+V). Gib die Quest ab, sobald fünfzehn gerettet sind: Die anderen sterben weiter, und zu viele Tote lassen sie scheitern, selbst wenn sie als abgeschlossen angezeigt wird. Scheitert sie, brich sie ab und nimm sie erneut an.",
	-- ["{quest:6622}: treat the wounded soldiers in the doctor's tent with the bandages the doctor gives you, the most critical first, before any of them die."] = "{quest:6622}: Versorge die verwundeten Soldaten im Zelt des Arztes mit den Verbänden, die er dir gibt, die kritischsten zuerst, bevor einer von ihnen stirbt.",
	-- ["{quest:6624}: the doctor hands you Triage Bandages; use those, not your own. Fifteen wounded soldiers lie inside: bandage the critically injured first, then the badly injured, then the injured, before any die (show the health bars with Ctrl+V). Turn the quest in the moment fifteen are saved: the others keep dying, and too many deaths fail it even after it reads complete. If it fails, abandon it and take it again."] = "{quest:6624}: Der Arzt gibt dir Triage Bandages; benutze diese, nicht deine eigenen. Drinnen liegen fünfzehn verwundete Soldaten: Verbinde zuerst die kritisch Verletzten, dann die schwer Verletzten, dann die Verletzten, bevor welche sterben (Lebensbalken anzeigen mit Strg+V). Gib die Quest ab, sobald fünfzehn gerettet sind: Die anderen sterben weiter, und zu viele Tote lassen sie scheitern, selbst wenn sie als abgeschlossen angezeigt wird. Scheitert sie, brich sie ab und nimm sie erneut an.",
	-- ["{quest:6624}: treat the wounded soldiers in the doctor's tent with the bandages the doctor gives you, the most critical first, before any of them die."] = "{quest:6624}: Versorge die verwundeten Soldaten im Zelt des Arztes mit den Verbänden, die er dir gibt, die kritischsten zuerst, bevor einer von ihnen stirbt.",
	-- ["{spell:10841} (skill 240) is an Artisan recipe: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321})."] = "{spell:10841} (Fertigkeit 240) ist ein Rezept für Fachmänner: Nur der Arzt aus {quest:6622} lehrt es ({npc:12939} in Theramore, {npc:12920} in {area:321}).",
	-- ["{spell:18629} (skill 260) is an Artisan recipe: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321})."] = "{spell:18629} (Fertigkeit 260) ist ein Fachmannrezept: Nur der Arzt der Quest {quest:6622} lehrt es ({npc:12939} in Theramore, {npc:12920} in {area:321}).",
	-- ["{spell:3277} is yellow from 80 (yellow at 80, green at 115, grey at 150): about 49 crafts to 115. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 80 for 2s 50c; the arrow picks the nearest. {item:6452} ({item:1475}, from spiders) is taught at 80 too: Rogues need it for Touch of Zanzil, and it sells."] = "{spell:3277} ist ab 80 gelb (gelb bei 80, grün bei 115, grau bei 150): etwa 49 Herstellungen bis 115. Verbände brauchen kein Feuer: Stelle sie überall her. Jeder {skill:129}-Lehrer deiner Fraktion lehrt es ab Fertigkeit 80 für 2s 50c; der Pfeil wählt den nächsten. {item:6452} ({item:1475}, von Spinnen) wird ebenfalls bei 80 gelehrt: Schurken brauchen es für die Berührung von Zanzil, und es lässt sich verkaufen.",
	-- ["{spell:3277} is yellow from 80 (yellow at 80, green at 115, grey at 150): about 49 crafts to 115. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 80 for 2s 50c; the arrow picks the nearest. {item:6452} ({item:1475}, from spiders) is taught at 80 too: Rogues need it for {spell:9810}, and it sells."] = "{spell:3277} ist ab 80 gelb (gelb bei 80, grün bei 115, grau bei 150): etwa 49 Herstellungen bis 115. Verbände brauchen kein Feuer: Stelle sie überall her. Jeder {skill:129}-Lehrer deiner Fraktion lehrt es ab Fertigkeit 80 für 2s 50c; der Pfeil wählt den nächsten. {item:6452} ({item:1475}, von Spinnen) wird ebenfalls bei 80 gelehrt: Schurken brauchen es für {spell:9810}, und es lässt sich verkaufen.",
	-- ["{spell:3277} is yellow from 80 (yellow at 80, grey at 150): about 49 crafts to 115. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it; the arrow picks the nearest."] = "{spell:3277} ist ab 80 gelb (gelb ab 80, grau ab 150): etwa 49 Herstellungen bis 115. Verbände brauchen kein Feuer: Stelle sie überall her. Jeder Lehrer für {skill:129} deiner Fraktion lehrt es; der Pfeil wählt den nächsten.",
	-- ["{spell:3277}: Auction House"] = "{spell:3277}: Auktionshaus",
	-- ["{spell:3277}: cloth"] = "{spell:3277}: Stoff",
	-- ["{spell:3278} is yellow from 115 (yellow at 115, green at 150, grey at 185): about 11 crafts to 125. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 115 for 10s; the arrow picks the nearest. Herbalists: {item:929} (from 110, 8s; {item:2453}, {item:2692} and a {item:3372}) is orange to 135."] = "{spell:3278} ist ab 115 gelb (gelb bei 115, grün bei 150, grau bei 185): etwa 11 Herstellungen bis 125. Verbände brauchen kein Feuer: Stelle sie überall her. Jeder {skill:129}-Lehrer deiner Fraktion lehrt es ab Fertigkeit 115 für 10s; der Pfeil wählt den nächsten. Kräuterkundler: {item:929} (ab 110, 8s; {item:2453}, {item:2692} und {item:3372}) ist bis 135 orange.",
	-- ["{spell:3278} is yellow from 115 (yellow at 115, grey at 185): about 11 crafts to 125. Bandages need no fire: craft them anywhere."] = "{spell:3278} ist ab 115 gelb (gelb ab 115, grau ab 185): etwa 11 Herstellungen bis 125. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{spell:3278} is yellow from 125 (yellow at 115, green at 150, grey at 185): about 38 crafts to 150. Bandages need no fire: craft them anywhere."] = "{spell:3278} ist ab 125 gelb (gelb bei 115, grün bei 150, grau bei 185): etwa 38 Herstellungen bis 150. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{spell:3278} is yellow from 125 (yellow at 115, green at 150, grey at 185): about 38 crafts to 150. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: any {skill:129} trainer of your faction teaches it for 10s; the arrow picks the nearest."] = "{spell:3278} ist von 125 gelb (gelb bei 115, grün bei 150, grau bei 185): ungefähr 38 Handwerke bis 150. Verbande brauchen kein Feuer: bastle sie überall. Falls du das noch nicht gelernt hast: jede {skill:129}-Ausbilderin deiner Fraktion teacht es für 10s; der Pfeil whipst den Nächsten.",
	-- ["{spell:3278} is yellow from 125 (yellow at 115, grey at 185): about 38 crafts to 150. Bandages need no fire: craft them anywhere."] = "{spell:3278} ist ab 125 gelb (gelb ab 115, grau ab 185): etwa 38 Herstellungen bis 150. Verbände brauchen kein Feuer: Stelle sie überall her.",
	-- ["{spell:3278}: Auction House"] = "{spell:3278}: Auktionshaus",
	-- ["{spell:3278}: cloth"] = "{spell:3278}: Stoff",
}
