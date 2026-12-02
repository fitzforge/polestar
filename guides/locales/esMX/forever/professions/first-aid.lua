-- Spanish (Latin America) (esMX): the guide forever/professions/first-aid (forever/professions/first-aid.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn First Aid
	-- {skill:129} First Aid
	["Learn {skill:129}"] = "Aprende {skill:129}",
	["No character level needed."] = "No hace falta nivel de personaje.",

	-- Step 2: Get 144 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 144 {item:2589}"] = "Consigue 144 {item:2589}",
	-- plural, as words: Linen Bandages = {item:1251} Linen Bandage · Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["For 50 Linen Bandages and 47 Heavy Linen Bandages."] = "Para 50 vendas de lino y 47 vendas de lino gruesas.",

	-- Step 3: Craft 50 Linen Bandages until 40
	-- plural, as words: Linen Bandages = {item:1251} Linen Bandage
	["Craft 50 Linen Bandages until 40"] = "Fabrica 50 vendas de lino hasta 40",

	-- Step 4: Learn Heavy Linen Bandage
	-- {spell:3276} Heavy Linen Bandage
	["Learn {spell:3276}"] = "Aprende {spell:3276}",

	-- Step 5: Craft 47 Heavy Linen Bandages until 75
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["Craft 47 Heavy Linen Bandages until 75"] = "Fabrica 47 vendas de lino gruesas hasta 75",

	-- Step 6: Get 26 Linen Cloth
	-- {item:2589} Linen Cloth
	["Get 26 {item:2589}"] = "Consigue 26 {item:2589}",
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["For 13 Heavy Linen Bandages."] = "Para 13 vendas de lino gruesas.",

	-- Step 7: Train Journeyman First Aid
	-- {skill:129} First Aid
	-- was: ["Journeyman {skill:129}"] = "Oficial de {skill:129}"
	["Train Journeyman {skill:129}"] = "Entrena {skill:129} de oficial",

	-- Step 8: Learn Heavy Linen Bandage
	["Taught at 40, earlier in the guide."] = "Se aprende a 40, antes en esta guía.",

	-- Step 9: Craft 13 Heavy Linen Bandages until 80
	-- plural, as words: Heavy Linen Bandages = {item:2581} Heavy Linen Bandage
	["Craft 13 Heavy Linen Bandages until 80"] = "Fabrica 13 vendas de lino gruesas hasta 80",

	-- Step 10: Get 154 Wool Cloth
	-- {item:2592} Wool Cloth
	["Get 154 {item:2592}"] = "Consigue 154 {item:2592}",
	-- plural, as words: Wool Bandages = {spell:3277} Wool Bandage · Heavy Wool Bandages = {spell:3278} Heavy Wool Bandage
	["For 52 Wool Bandages and 51 Heavy Wool Bandages."] = "Para 52 vendas de lana y 51 vendas de lana gruesas.",

	-- Step 11: Learn Wool Bandage
	-- {spell:3277} Wool Bandage
	["Learn {spell:3277}"] = "Aprende {spell:3277}",

	-- Step 12: Craft 52 Wool Bandages until 115
	-- plural, as words: Wool Bandages = {spell:3277} Wool Bandage
	["Craft 52 Wool Bandages until 115"] = "Fabrica 52 vendas de lana hasta 115",

	-- Step 13: Learn Heavy Wool Bandage
	-- {spell:3278} Heavy Wool Bandage
	["Learn {spell:3278}"] = "Aprende {spell:3278}",

	-- Step 14: Craft 51 Heavy Wool Bandages until 150
	-- plural, as words: Heavy Wool Bandages = {spell:3278} Heavy Wool Bandage
	["Craft 51 Heavy Wool Bandages until 150"] = "Fabrica 51 vendas de lana gruesas hasta 150",

	-- Step 15: Get 132 Silk Cloth
	-- {item:4306} Silk Cloth
	["Get 132 {item:4306}"] = "Consigue 132 {item:4306}",
	-- plural, as words: Silk Bandages = {item:6450} Silk Bandage · Heavy Silk Bandages = {item:6451} Heavy Silk Bandage
	["For 44 Silk Bandages and 44 Heavy Silk Bandages."] = "Para 44 vendas de seda y 44 vendas de seda gruesas.",

	-- Step 16: Learn Silk Bandage
	-- {spell:7928} Silk Bandage
	["Learn {spell:7928}"] = "Aprende {spell:7928}",
	["The trainers teach it, not the book's seller."] = "Lo enseñan los instructores, no el vendedor del libro.",

	-- Step 17: Buy Expert First Aid - Under Wraps · Deneb Walker
	-- {item:16084} Expert First Aid - Under Wraps · {npc:2805} Deneb Walker
	["Buy {item:16084} · {npc:2805}"] = "Compra {item:16084} · {npc:2805}",

	-- Step 18: Buy Expert First Aid - Under Wraps · Balai Lok'Wein
	-- {item:16084} Expert First Aid - Under Wraps · {npc:13476} Balai Lok'Wein
	["Buy {item:16084} · {npc:13476}"] = "Compra {item:16084} · {npc:13476}",

	-- Step 19: Read Expert First Aid - Under Wraps
	-- {item:16084} Expert First Aid - Under Wraps
	["Read {item:16084}"] = "Lee {item:16084}",
	-- {skill:129} First Aid
	["It teaches Expert {skill:129} from your bags."] = "Enseña {skill:129} de experto desde tus bolsas.",

	-- Step 20: Buy Manual: Heavy Silk Bandage · Deneb Walker
	-- {item:16112} Manual: Heavy Silk Bandage · {npc:2805} Deneb Walker
	["Buy {item:16112} · {npc:2805}"] = "Compra {item:16112} · {npc:2805}",

	-- Step 21: Buy Manual: Heavy Silk Bandage · Balai Lok'Wein
	-- {item:16112} Manual: Heavy Silk Bandage · {npc:13476} Balai Lok'Wein
	["Buy {item:16112} · {npc:13476}"] = "Compra {item:16112} · {npc:13476}",

	-- Step 22: Buy Manual: Mageweave Bandage · Deneb Walker
	-- {item:16113} Manual: Mageweave Bandage · {npc:2805} Deneb Walker
	["Buy {item:16113} · {npc:2805}"] = "Compra {item:16113} · {npc:2805}",

	-- Step 23: Buy Manual: Mageweave Bandage · Balai Lok'Wein
	-- {item:16113} Manual: Mageweave Bandage · {npc:13476} Balai Lok'Wein
	["Buy {item:16113} · {npc:13476}"] = "Compra {item:16113} · {npc:13476}",

	-- Step 24: Craft 44 Silk Bandages until 180
	-- plural, as words: Silk Bandages = {item:6450} Silk Bandage
	["Craft 44 Silk Bandages until 180"] = "Fabrica 44 vendas de seda hasta 180",

	-- Step 25: Use Manual: Heavy Silk Bandage
	-- {item:16112} Manual: Heavy Silk Bandage
	["Use {item:16112}"] = "Usa {item:16112}",
	-- {item:6451} Heavy Silk Bandage
	["It teaches {item:6451}."] = "Enseña {item:6451}.",

	-- Step 26: Craft 44 Heavy Silk Bandages until 210
	-- plural, as words: Heavy Silk Bandages = {item:6451} Heavy Silk Bandage
	["Craft 44 Heavy Silk Bandages until 210"] = "Fabrica 44 vendas de seda gruesas hasta 210",

	-- Step 27: Get 19 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 19 {item:4338}"] = "Consigue 19 {item:4338}",
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["For 19 Mageweave Bandages."] = "Para 19 vendas de tejido mágico.",

	-- Step 28: Use Manual: Mageweave Bandage
	-- {item:16113} Manual: Mageweave Bandage
	["Use {item:16113}"] = "Usa {item:16113}",
	-- {item:8544} Mageweave Bandage
	["It teaches {item:8544}."] = "Enseña {item:8544}.",

	-- Step 29: Craft 19 Mageweave Bandages until 225
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["Craft 19 Mageweave Bandages until 225"] = "Fabrica 19 vendas de tejido mágico hasta 225",

	-- Step 30: Get 86 Mageweave Cloth
	-- {item:4338} Mageweave Cloth
	["Get 86 {item:4338}"] = "Consigue 86 {item:4338}",
	["For the crafts to 260."] = "Para las fabricaciones hasta 260.",

	-- Step 31: Reach level 35
	["Reach level 35"] = "Llega a nivel 35",
	-- {quest:6622} Triage
	["{quest:6622} asks for level 35."] = "{quest:6622} pide nivel 35.",

	-- Step 32: Accept Triage
	-- {quest:6624} Triage
	["Accept {quest:6624}"] = "Acepta {quest:6624}",

	-- Step 33: Complete Triage
	-- {quest:6624} Triage
	["Complete {quest:6624}"] = "Completa {quest:6624}",
	["His bandages, not yours: 15 saved wins, 6 deaths fail."] = "Sus vendas, no las tuyas: 15 salvados gana, 6 muertes falla.",

	-- Step 34: Hand in Triage
	-- {quest:6624} Triage
	["Hand in {quest:6624}"] = "Entrega {quest:6624}",
	-- {skill:129} First Aid
	["It teaches Artisan {skill:129}."] = "Enseña {skill:129} de artesano.",

	-- Step 35: Accept Triage
	-- {quest:6622} Triage
	["Accept {quest:6622}"] = "Acepta {quest:6622}",

	-- Step 36: Complete Triage
	-- {quest:6622} Triage
	["Complete {quest:6622}"] = "Completa {quest:6622}",

	-- Step 37: Hand in Triage
	-- {quest:6622} Triage
	["Hand in {quest:6622}"] = "Entrega {quest:6622}",

	-- Step 38: Use Manual: Mageweave Bandage
	["Taught at 210, earlier in the guide."] = "Se aprende a 210, antes en esta guía.",

	-- Step 39: Craft 26 Mageweave Bandages until 240
	-- plural, as words: Mageweave Bandages = {item:8544} Mageweave Bandage
	["Craft 26 Mageweave Bandages until 240"] = "Fabrica 26 vendas de tejido mágico hasta 240",
	["The doctor teaches the next ones at 240, 260 and 290."] = "El doctor enseña las siguientes a 240, 260 y 290.",

	-- Step 40: Learn Heavy Mageweave Bandage
	-- {spell:10841} Heavy Mageweave Bandage
	["Learn {spell:10841}"] = "Aprende {spell:10841}",

	-- Step 41: Craft 30 Heavy Mageweave Bandages until 260
	-- plural, as words: Heavy Mageweave Bandages = {item:8545} Heavy Mageweave Bandage
	["Craft 30 Heavy Mageweave Bandages until 260"] = "Fabrica 30 vendas de tejido mágico gruesas hasta 260",

	-- Step 42: Get 71 Runecloths
	-- plural, as words: Runecloths = {item:14047} Runecloth
	["Get 71 Runecloths"] = "Consigue 71 paños rúnicos",
	["For the crafts to 300."] = "Para las fabricaciones hasta 300.",

	-- Step 43: Learn Runecloth Bandage
	-- {spell:18629} Runecloth Bandage
	["Learn {spell:18629}"] = "Aprende {spell:18629}",

	-- Step 44: Craft 47 Runecloth Bandages until 290
	-- plural, as words: Runecloth Bandages = {item:14529} Runecloth Bandage
	["Craft 47 Runecloth Bandages until 290"] = "Fabrica 47 vendas de paño rúnico hasta 290",

	-- Step 45: Learn Heavy Runecloth Bandage
	-- {spell:18630} Heavy Runecloth Bandage
	["Learn {spell:18630}"] = "Aprende {spell:18630}",

	-- Step 46: Craft 12 Heavy Runecloth Bandages until 300
	-- plural, as words: Heavy Runecloth Bandages = {item:14530} Heavy Runecloth Bandage
	["Craft 12 Heavy Runecloth Bandages until 300"] = "Fabrica 12 vendas de paño rúnico gruesas hasta 300",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any {skill:129} trainer of your faction teaches Apprentice {skill:129} (any character level, 1s); the arrow picks the nearest. Forever teaches {item:118} with it: {item:2447}, {item:2678} and an {item:3371}, orange to 55. With {skill:182} it can replace the Linen Bandages below."] = "Cualquier instructor de {skill:129} de tu facción enseña Aprendiz de {skill:129} (cualquier nivel de personaje, 1s); la flecha elige el más cercano. En Forever enseña además {item:118}: {item:2447}, {item:2678} y un {item:3371}, naranja hasta 55. Con {skill:182} puede reemplazar a las Vendas de lino de abajo.",
	-- ["Any {skill:129} trainer of your faction teaches Apprentice {skill:129} (character level 5); the arrow picks the nearest."] = "Cualquier instructor de {skill:129} de tu facción enseña Aprendiz de {skill:129} (nivel de personaje 5); la flecha elige el más cercano.",
	-- ["Artisan {skill:129}"] = "Artesano de {skill:129}",
	-- ["Artisan {skill:129} comes from the {quest:6622} quest. It needs skill 225 and level 35; the {skill:129} trainer in {zone:1454} sends you to the doctor in {area:321}. Bring the Mageweave (about 74) and {item:14047} (about 65) for 225-300 now: bandages need no fire, so you craft 225-300 beside the doctor, who teaches the Artisan bandages."] = "Artesano de {skill:129} viene de la misión {quest:6622}. Requiere habilidad 225 y nivel 35; el instructor de {skill:129} de {zone:1454} te envía con el doctor de {area:321}. Lleva ahora el paño de tejido mágico (unos 74) y {item:14047} (unos 65) para 225-300: las vendas no necesitan fuego, así que fabricas 225-300 junto al doctor, que enseña las vendas de Artesano.",
	-- ["Artisan {skill:129} comes from the {quest:6622} quest. It needs skill 225 and level 40; the {skill:129} trainer in {zone:1454} sends you to the doctor in {area:321}."] = "Artesano de {skill:129} se obtiene con la misión {quest:6622}. Requiere habilidad 225 y nivel 40; el instructor de {skill:129} de {zone:1454} te envía con el médico de {area:321}.",
	-- ["Artisan {skill:129} comes from the {quest:6624} quest. It needs skill 225 and level 35; the {skill:129} trainer in {zone:1455} sends you to the doctor in Theramore. Bring the Mageweave (about 74) and {item:14047} (about 65) for 225-300 now: bandages need no fire, so you craft 225-300 beside the doctor, who teaches the Artisan bandages."] = "Artesano de {skill:129} viene de la misión {quest:6624}. Requiere habilidad 225 y nivel 35; el instructor de {skill:129} de {zone:1455} te envía con el doctor de Theramore. Lleva ahora el paño de tejido mágico (unos 74) y {item:14047} (unos 65) para 225-300: las vendas no necesitan fuego, así que fabricas 225-300 junto al doctor, que enseña las vendas de Artesano.",
	-- ["Artisan {skill:129} comes from the {quest:6624} quest. It needs skill 225 and level 40; the {skill:129} trainer in {zone:1455} sends you to the doctor in Theramore."] = "Artesano de {skill:129} se obtiene con la misión {quest:6624}. Requiere habilidad 225 y nivel 40; el instructor de {skill:129} de {zone:1455} te envía con el médico de Isla Theramore.",
	-- ["Buy and read {item:16084} (Expert {skill:129})"] = "Compra y lee {item:16084} (Experto de {skill:129})",
	-- ["Expert {skill:129}"] = "Experto de {skill:129}",
	-- ["Expert {skill:129} raises the cap to 225; it needs skill 125 and character level 20: it is a book, {item:16084} (1g); the arrow picks its nearest seller for your faction. Buy it and read it. The same vendor sells the Heavy Silk and {item:8544} manuals (22s and 50s): buy both now, you read them at 180 and 210."] = "Experto de {skill:129} sube el límite a 225; requiere habilidad 125 y nivel de personaje 20: es un libro, {item:16084} (1g); la flecha elige su vendedor más cercano de tu facción. Cómpralo y léelo. El mismo mercader vende los manuales de Venda de seda gruesa y de {item:8544} (22s y 50s): compra los dos ahora, los lees a 180 y 210.",
	-- ["Expert {skill:129} raises the cap to 225; it needs skill 125 and character level 20: it is a book, {item:16084}; the arrow picks its nearest seller for your faction. Buy it and read it. The same vendor sells the Heavy Silk and {item:8544} manuals: buy both now, you read them at 180 and 210."] = "Experto de {skill:129} sube el límite a 225; requiere habilidad 125 y nivel de personaje 20: es un libro, {item:16084}; la flecha elige su vendedor más cercano de tu facción. Cómpralo y léelo. El mismo mercader vende los manuales de Venda de seda gruesa y de {item:8544}: compra ambos ahora, los lees a 180 y 210.",
	-- ["Journeyman {skill:129}"] = "Oficial de {skill:129}",
	-- ["Journeyman {skill:129} raises the cap to 150; it needs skill 50 and character level 10: the arrow picks the nearest {skill:129} trainer of your faction. Learn {spell:3276} on the same visit."] = "Oficial de {skill:129} sube el límite a 150; requiere habilidad 50 y nivel de personaje 10: la flecha elige el instructor de {skill:129} más cercano de tu facción. Aprende {spell:3276} en la misma visita.",
	-- ["Journeyman {skill:129} raises the cap to 150; it needs skill 50 and no character level: the arrow picks the nearest {skill:129} trainer of your faction; training costs 5s."] = "Oficial de {skill:129} sube el límite a 150; requiere habilidad 50 y ningún nivel de personaje: la flecha elige el instructor de {skill:129} más cercano de tu facción; el entrenamiento cuesta 5s.",
	-- ["Trauma"] = "Traumatismo",
	-- ["What {item:1251} takes that the Auction House sells: 41 {item:2589}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:1251}: 41 {item:2589}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:14529} takes that the Auction House sells: 65 {item:14047}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:14529}: 65 {item:14047}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:2581} takes that the Auction House sells: 20 {item:2589}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:2581}: 20 {item:2589}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:2581} takes that the Auction House sells: 92 {item:2589}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:2581}: 92 {item:2589}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:6450} takes that the Auction House sells: 42 {item:4306}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:6450}: 42 {item:4306}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:6451} takes that the Auction House sells: 84 {item:4306}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:6451}: 84 {item:4306}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:8544} takes that the Auction House sells: 18 {item:4338}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:8544}: 18 {item:4338}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:8544} takes that the Auction House sells: 24 {item:4338}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:8544}: 24 {item:4338}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {item:8545} takes that the Auction House sells: 50 {item:4338}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {item:8545}: 50 {item:4338}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {spell:3277} takes that the Auction House sells: 49 {item:2592}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {spell:3277}: 49 {item:2592}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {spell:3278} takes that the Auction House sells: 22 {item:2592}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {spell:3278}: 22 {item:2592}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["What {spell:3278} takes that the Auction House sells: 76 {item:2592}. The counts drop by what your bags, bank and mail hold."] = "Lo que vende la casa de subastas para {spell:3278}: 76 {item:2592}. Las cantidades bajan según lo que tengas en tus bolsas, banco y correo.",
	-- ["humanoids of level 15-30 drop {item:2592} (or buy it at the Auction House)."] = "los humanoides de nivel 15-30 sueltan {item:2592} (o cómpralo en la casa de subastas).",
	-- ["humanoids of level 25-45 drop {item:4306} (or buy it at the Auction House)."] = "los humanoides de nivel 25-45 sueltan {item:4306} (o cómpralo en la casa de subastas).",
	-- ["humanoids of level 35-50 drop {item:4338} (or buy it at the Auction House)."] = "los humanoides de nivel 35-50 sueltan {item:4338} (o cómpralo en la casa de subastas).",
	-- ["humanoids of level 45-60 drop {item:14047} (or buy it at the Auction House)."] = "los humanoides de nivel 45-60 sueltan {item:14047} (o cómpralo en la casa de subastas).",
	-- ["humanoids of level 5-20 drop {item:2589} (or buy it at the Auction House)."] = "los humanoides de nivel 5-20 sueltan {item:2589} (o cómpralo en la casa de subastas).",
	-- ["{item:1251} is orange from 1 (yellow at 30, green at 45, grey at 60): about 41 crafts to 40. Bandages need no fire: craft them anywhere. At 20 the trainer also teaches {item:279968} (1s; the Camping 101: {skill:129} quest at your starting area's camp teaches it free), Forever's camping item for {skill:129}: three Linen Bandages and a {item:159}; it gives a few points until 25."] = "{item:1251} es naranja desde 1 (amarillo a 30, verde a 45, gris a 60): unas 41 fabricaciones hasta 40. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. A 20 el instructor también enseña {item:279968} (1s; la misión “Campamento básico: {skill:129}” del campamento de tu zona inicial lo enseña gratis), el objeto de campamento de Forever para {skill:129}: tres vendas de lino y un {item:159}; da algunos puntos hasta 25.",
	-- ["{item:1251} is orange from 1 (yellow at 30, grey at 60): about 61 crafts to 50. Bandages need no fire: craft them anywhere."] = "{item:1251} es naranja desde 1 (amarillo en 30, gris en 60): unas 61 creaciones hasta 50. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{item:1251}: Auction House"] = "{item:1251}: casa de subastas",
	-- ["{item:1251}: cloth"] = "{item:1251}: paño",
	-- ["{item:14047} drops from humanoids of level 45-60: keep what you loot as you level, or take it from your bank."] = "Los humanoides de nivel 45-60 sueltan {item:14047}: guarda lo que saquees mientras subes de nivel o sácalo de tu banco.",
	-- ["{item:14529} is yellow from 260 (yellow at 260, green at 290, grey at 320): about 65 crafts to 300. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321}). {item:14529} turns green at 290, yet to 300 it takes about the same {item:14047} as switching to {item:14530} (the doctor teaches it at 290): one recipe is enough."] = "{item:14529} es amarillo desde 260 (amarillo en 260, verde en 290, gris en 320): unas 65 fabricaciones hasta 300. Las vendas no necesitan fuego: fabrícalas en cualquier sitio. Si llegaste aquí sin aprenderla, apréndela ahora: solo la enseña el médico de {quest:6622} ({npc:12939} en Theramore, {npc:12920} en {area:321}). {item:14529} se vuelve verde en 290, pero hasta 300 cuesta más o menos el mismo {item:14047} que pasar a {item:14530} (el médico la enseña en 290): con una receta basta.",
	-- ["{item:14529} is yellow from 260 (yellow at 260, green at 290, grey at 320): about 65 crafts to 300. Bandages need no fire: craft them anywhere. {item:14529} turns green at 290, yet to 300 it takes about the same {item:14047} as switching to {item:14530} (the doctor teaches it at 290): one recipe is enough."] = "{item:14529} es amarillo desde 260 (amarillo a 260, verde a 290, gris a 320): unas 65 fabricaciones hasta 300. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. {item:14529} se vuelve verde a 290, pero hasta 300 gasta más o menos el mismo {item:14047} que pasar a {item:14530} (el doctor la enseña a 290): con una receta basta.",
	-- ["{item:14529} is yellow from 260 (yellow at 260, grey at 320): about 65 crafts to 300. Bandages need no fire: craft them anywhere. {item:14529} stays yellow to 320, so it carries you to 300 without a trip for Heavy Runecloth."] = "{item:14529} es amarilla desde 260 (amarilla en 260, gris en 320): unas 65 creaciones hasta 300. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. {item:14529} sigue amarilla hasta 320, así que te lleva a 300 sin ir a aprender la Venda de paño rúnico gruesa.",
	-- ["{item:14529}: Auction House"] = "{item:14529}: casa de subastas",
	-- ["{item:14529}: cloth"] = "{item:14529}: paño",
	-- ["{item:2581} is orange from 40 (yellow at 50, green at 75, grey at 100): about 10 crafts to 50. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 40 for 1s; the arrow picks the nearest."] = "{item:2581} es naranja desde 40 (amarillo a 50, verde a 75, gris a 100): unas 10 fabricaciones hasta 50. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Cualquier instructor de {skill:129} de tu facción lo enseña desde habilidad 40 por 1s; la flecha elige el más cercano.",
	-- ["{item:2581} is yellow from 50 (yellow at 50, green at 75, grey at 100): about 46 crafts to 80. Bandages need no fire: craft them anywhere. Herbalists: {item:858} (from 55, 1s 50c; {item:2450}, two {item:2678} and an {item:3371}) is orange to 85."] = "{item:2581} es amarillo desde 50 (amarillo a 50, verde a 75, gris a 100): unas 46 fabricaciones hasta 80. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Herboristas: {item:858} (desde 55, 1s 50c; {item:2450}, dos {item:2678} y un {item:3371}) es naranja hasta 85.",
	-- ["{item:2581} is yellow from 50 (yellow at 50, green at 75, grey at 100): about 46 crafts to 80. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: any {skill:129} trainer of your faction teaches it for 1s; the arrow picks the nearest. Herbalists: {item:858} (from 55, 1s 50c; {item:2450}, two {item:2678} and an {item:3371}) is orange to 85."] = "{item:2581} es amarillo desde 50 (amarillo en 50, verde en 75, gris en 100): unas 46 fabricaciones hasta 80. Las vendas no necesitan fuego: fabrícalas en cualquier sitio. Si llegaste aquí sin aprenderla, apréndela ahora: cualquier instructor de {skill:129} de tu facción la enseña por 1 p; la flecha elige el más cercano. Herboristas: {item:858} (desde 55, 1 p 50 c; {item:2450}, dos {item:2678} y un {item:3371}) es naranja hasta 85.",
	-- ["{item:2581} is yellow from 50 (yellow at 50, grey at 100): about 46 crafts to 80. Bandages need no fire: craft them anywhere."] = "{item:2581} es amarillo desde 50 (amarillo en 50, gris en 100): unas 46 creaciones hasta 80. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{item:2581}: Auction House"] = "{item:2581}: casa de subastas",
	-- ["{item:2581}: cloth"] = "{item:2581}: paño",
	-- ["{item:2589} drops from humanoids of level 5-20: keep what you loot as you level, or take it from your bank."] = "Los humanoides de nivel 5-20 sueltan {item:2589}: guarda lo que saquees mientras subes de nivel o sácalo de tu banco.",
	-- ["{item:2592} drops from humanoids of level 15-30: keep what you loot as you level, or take it from your bank."] = "Los humanoides de nivel 15-30 sueltan {item:2592}: guarda lo que saquees mientras subes de nivel o sácalo de tu banco.",
	-- ["{item:4306} drops from humanoids of level 25-45: keep what you loot as you level, or take it from your bank."] = "Los humanoides de nivel 25-45 sueltan {item:4306}: guarda lo que saquees mientras subes de nivel o sácalo de tu banco.",
	-- ["{item:4338} drops from humanoids of level 35-50: keep what you loot as you level, or take it from your bank."] = "Los humanoides de nivel 35-50 sueltan {item:4338}: guarda lo que saquees mientras subes de nivel o sácalo de tu banco.",
	-- ["{item:6450} is yellow from 150 (yellow at 150, green at 180, grey at 210): about 42 crafts to 180. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 150 for 50s; the arrow picks the nearest."] = "{item:6450} es amarillo desde 150 (amarillo a 150, verde a 180, gris a 210): unas 42 fabricaciones hasta 180. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Cualquier instructor de {skill:129} de tu facción lo enseña desde habilidad 150 por 50s; la flecha elige el más cercano.",
	-- ["{item:6450} is yellow from 150 (yellow at 150, grey at 210): about 42 crafts to 180. Bandages need no fire: craft them anywhere."] = "{item:6450} es amarillo desde 150 (amarillo en 150, gris en 210): unas 42 creaciones hasta 180. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{item:6450}: Auction House"] = "{item:6450}: casa de subastas",
	-- ["{item:6450}: cloth"] = "{item:6450}: paño",
	-- ["{item:6451} is yellow from 180 (yellow at 180, green at 210, grey at 240): about 42 crafts to 210. Bandages need no fire: craft them anywhere."] = "{item:6451} es amarillo desde 180 (amarillo a 180, verde a 210, gris a 240): unas 42 fabricaciones hasta 210. Las vendas no necesitan fuego: fabrícalas en cualquier lugar.",
	-- ["{item:6451} is yellow from 180 (yellow at 180, green at 210, grey at 240): about 42 crafts to 210. Bandages need no fire: craft them anywhere. Read the {item:16112} you bought with Expert {skill:129} to learn it; without one, the vendor who sold you the book sells it too."] = "{item:6451} es amarillo desde 180 (amarillo a 180, verde a 210, gris a 240): unas 42 fabricaciones hasta 210. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Lee el {item:16112} que compraste con {skill:129} experto para aprenderlo; si no lo tienes, el mercader que te vendió el libro también lo vende.",
	-- ["{item:6451} is yellow from 180 (yellow at 180, grey at 240): about 42 crafts to 210. Bandages need no fire: craft them anywhere."] = "{item:6451} es amarillo desde 180 (amarillo en 180, gris en 240): unas 42 creaciones hasta 210. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{item:6451}: Auction House"] = "{item:6451}: casa de subastas",
	-- ["{item:6451}: cloth"] = "{item:6451}: paño",
	-- ["{item:8544} is yellow from 210 (yellow at 210, green at 240, grey at 270): about 18 crafts to 225. Bandages need no fire: craft them anywhere."] = "{item:8544} es amarillo desde 210 (amarillo a 210, verde a 240, gris a 270): unas 18 fabricaciones hasta 225. Las vendas no necesitan fuego: fabrícalas en cualquier lugar.",
	-- ["{item:8544} is yellow from 210 (yellow at 210, green at 240, grey at 270): about 18 crafts to 225. Bandages need no fire: craft them anywhere. Read the {item:16113} you bought with Expert {skill:129} to learn it; without one, the vendor who sold you the book sells it too."] = "{item:8544} es amarillo desde 210 (amarillo a 210, verde a 240, gris a 270): unas 18 fabricaciones hasta 225. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Lee el {item:16113} que compraste con {skill:129} experto para aprenderlo; si no lo tienes, el mercader que te vendió el libro también lo vende.",
	-- ["{item:8544} is yellow from 210 (yellow at 210, grey at 270): about 18 crafts to 225. Bandages need no fire: craft them anywhere."] = "{item:8544} es amarillo desde 210 (amarillo en 210, gris en 270): unas 18 creaciones hasta 225. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{item:8544} is yellow from 225 (yellow at 210, green at 240, grey at 270): about 24 crafts to 240. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: read the {item:16113} (the vendor who sold you the Expert {skill:129} book sells it). {item:8544} turns green at 240: switch to Heavy Mageweave there, which costs less cloth than green Mageweave Bandages to 260."] = "{item:8544} es amarillo desde 225 (amarillo en 210, verde en 240, gris en 270): unas 24 fabricaciones hasta 240. Las vendas no necesitan fuego: fabrícalas en cualquier sitio. Si llegaste aquí sin aprenderla, apréndela ahora: lee {item:16113} (lo vende el mercader que te vendió el libro de {skill:129} experto). {item:8544} se vuelve verde en 240: pasa ahí a la Venda de tejido mágico gruesa, que cuesta menos tela hasta 260 que las vendas de tejido mágico verdes.",
	-- ["{item:8544} is yellow from 225 (yellow at 210, green at 240, grey at 270): about 24 crafts to 240. Bandages need no fire: craft them anywhere. {item:8544} turns green at 240: switch to Heavy Mageweave there, which costs less cloth than green Mageweave Bandages to 260."] = "{item:8544} es amarillo desde 225 (amarillo a 210, verde a 240, gris a 270): unas 24 fabricaciones hasta 240. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. {item:8544} se vuelve verde a 240: pasa ahí a la de tejido mágico gruesa, que gasta menos paño que las vendas de tejido mágico verdes hasta 260.",
	-- ["{item:8544} is yellow from 225 (yellow at 210, grey at 270): about 88 crafts to 260. Bandages need no fire: craft them anywhere. {item:8544} stays yellow to 270; one recipe to 260 saves two trips to the doctor."] = "{item:8544} es amarillo desde 225 (amarillo en 210, gris en 270): unas 88 creaciones hasta 260. Las vendas no necesitan fuego: créalas en cualquier lugar. {item:8544} sigue amarillo hasta 270; una sola receta hasta 260 te ahorra dos viajes al médico.",
	-- ["{item:8544}: Auction House"] = "{item:8544}: casa de subastas",
	-- ["{item:8544}: cloth"] = "{item:8544}: paño",
	-- ["{item:8545} is yellow from 240 (yellow at 240, green at 270, grey at 300): about 25 crafts to 260. Bandages need no fire: craft them anywhere."] = "{item:8545} es amarillo desde 240 (amarillo a 240, verde a 270, gris a 300): unas 25 fabricaciones hasta 260. Las vendas no necesitan fuego: fabrícalas en cualquier lugar.",
	-- ["{item:8545} is yellow from 240 (yellow at 240, green at 270, grey at 300): about 25 crafts to 260. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321})."] = "{item:8545} es amarillo desde 240 (amarillo en 240, verde en 270, gris en 300): unas 25 fabricaciones hasta 260. Las vendas no necesitan fuego: fabrícalas en cualquier sitio. Si llegaste aquí sin aprenderla, apréndela ahora: solo la enseña el médico de {quest:6622} ({npc:12939} en Theramore, {npc:12920} en {area:321}).",
	-- ["{item:8545}: Auction House"] = "{item:8545}: casa de subastas",
	-- ["{item:8545}: cloth"] = "{item:8545}: paño",
	-- ["{quest:6622}: the doctor hands you Triage Bandages; use those, not your own. Fifteen wounded soldiers lie on the floor inside: bandage the critically injured first, then the badly injured, then the injured, before any die (show the health bars with Ctrl+V). Turn the quest in the moment fifteen are saved: the others keep dying, and too many deaths fail it even after it reads complete. If it fails, abandon it and take it again."] = "{quest:6622}: el doctor te da vendas de triaje; usa esas, no las tuyas. Quince soldados heridos yacen en el suelo, dentro: venda primero a los heridos críticos, luego a los heridos graves, luego a los heridos, antes de que muera alguno (muestra las barras de salud con Ctrl+V). Entrega la misión en cuanto salves a quince: los demás siguen muriendo, y demasiadas muertes la hacen fracasar aunque ya figure como completada. Si fracasa, abandónala y vuelve a tomarla.",
	-- ["{quest:6622}: treat the wounded soldiers in the doctor's tent with the bandages the doctor gives you, the most critical first, before any of them die."] = "{quest:6622}: atiende a los soldados heridos en la tienda del médico con las vendas que te da, primero a los más graves, antes de que muera alguno.",
	-- ["{quest:6624}: the doctor hands you Triage Bandages; use those, not your own. Fifteen wounded soldiers lie inside: bandage the critically injured first, then the badly injured, then the injured, before any die (show the health bars with Ctrl+V). Turn the quest in the moment fifteen are saved: the others keep dying, and too many deaths fail it even after it reads complete. If it fails, abandon it and take it again."] = "{quest:6624}: el doctor te da vendas de triaje; usa esas, no las tuyas. Quince soldados heridos yacen dentro: venda primero a los heridos críticos, luego a los heridos graves, luego a los heridos, antes de que muera alguno (muestra las barras de salud con Ctrl+V). Entrega la misión en cuanto salves a quince: los demás siguen muriendo, y demasiadas muertes la hacen fracasar aunque ya figure como completada. Si fracasa, abandónala y vuelve a tomarla.",
	-- ["{quest:6624}: treat the wounded soldiers in the doctor's tent with the bandages the doctor gives you, the most critical first, before any of them die."] = "{quest:6624}: atiende a los soldados heridos en la tienda del médico con las vendas que te da, primero a los más graves, antes de que muera alguno.",
	-- ["{spell:10841} (skill 240) is an Artisan recipe: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321})."] = "{spell:10841} (habilidad 240) es una receta de Artesano: solo la enseña el doctor de {quest:6622} ({npc:12939} en Theramore, {npc:12920} en {area:321}).",
	-- ["{spell:18629} (skill 260) is an Artisan recipe: only the {quest:6622} doctor teaches it ({npc:12939} in Theramore, {npc:12920} in {area:321})."] = "{spell:18629} (habilidad 260) es una receta de Artesano: solo la enseña el médico de {quest:6622} ({npc:12939} en Isla Theramore, {npc:12920} en {area:321}).",
	-- ["{spell:3277} is yellow from 80 (yellow at 80, green at 115, grey at 150): about 49 crafts to 115. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 80 for 2s 50c; the arrow picks the nearest. {item:6452} ({item:1475}, from spiders) is taught at 80 too: Rogues need it for {spell:9810}, and it sells."] = "{spell:3277} es amarillo desde 80 (amarillo a 80, verde a 115, gris a 150): unas 49 fabricaciones hasta 115. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Cualquier instructor de {skill:129} de tu facción lo enseña desde habilidad 80 por 2s 50c; la flecha elige el más cercano. {item:6452} ({item:1475}, de las arañas) también se enseña a 80: los pícaros la necesitan para {spell:9810}, y se vende.",
	-- ["{spell:3277} is yellow from 80 (yellow at 80, grey at 150): about 49 crafts to 115. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it; the arrow picks the nearest."] = "{spell:3277} es amarillo desde 80 (amarillo en 80, gris en 150): unas 49 creaciones hasta 115. Las vendas no necesitan fuego: créalas en cualquier lugar. Cualquier instructor de {skill:129} de tu facción la enseña; la flecha elige el más cercano.",
	-- ["{spell:3277}: Auction House"] = "{spell:3277}: casa de subastas",
	-- ["{spell:3277}: cloth"] = "{spell:3277}: paño",
	-- ["{spell:3278} is yellow from 115 (yellow at 115, green at 150, grey at 185): about 11 crafts to 125. Bandages need no fire: craft them anywhere. Any {skill:129} trainer of your faction teaches it from skill 115 for 10s; the arrow picks the nearest. Herbalists: {item:929} (from 110, 8s; {item:2453}, {item:2692} and a {item:3372}) is orange to 135."] = "{spell:3278} es amarillo desde 115 (amarillo a 115, verde a 150, gris a 185): unas 11 fabricaciones hasta 125. Las vendas no necesitan fuego: fabrícalas en cualquier lugar. Cualquier instructor de {skill:129} de tu facción lo enseña desde habilidad 115 por 10s; la flecha elige el más cercano. Herboristas: {item:929} (desde 110, 8s; {item:2453}, {item:2692} y un {item:3372}) es naranja hasta 135.",
	-- ["{spell:3278} is yellow from 115 (yellow at 115, grey at 185): about 11 crafts to 125. Bandages need no fire: craft them anywhere."] = "{spell:3278} es amarillo desde 115 (amarillo en 115, gris en 185): unas 11 creaciones hasta 125. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{spell:3278} is yellow from 125 (yellow at 115, green at 150, grey at 185): about 38 crafts to 150. Bandages need no fire: craft them anywhere."] = "{spell:3278} es amarillo desde 125 (amarillo a 115, verde a 150, gris a 185): unas 38 fabricaciones hasta 150. Las vendas no necesitan fuego: fabrícalas en cualquier lugar.",
	-- ["{spell:3278} is yellow from 125 (yellow at 115, green at 150, grey at 185): about 38 crafts to 150. Bandages need no fire: craft them anywhere. If you got here without learning it, learn it now: any {skill:129} trainer of your faction teaches it for 10s; the arrow picks the nearest."] = "{spell:3278} es amarillo desde 125 (amarillo en 115, verde en 150, gris en 185): unas 38 fabricaciones hasta 150. Las vendas no necesitan fuego: fabrícalas en cualquier sitio. Si llegaste aquí sin aprenderla, apréndela ahora: cualquier instructor de {skill:129} de tu facción la enseña por 10 p; la flecha elige el más cercano.",
	-- ["{spell:3278} is yellow from 125 (yellow at 115, grey at 185): about 38 crafts to 150. Bandages need no fire: craft them anywhere."] = "{spell:3278} es amarillo desde 125 (amarillo en 115, gris en 185): unas 38 creaciones hasta 150. Las vendas no necesitan fuego: créalas en cualquier lugar.",
	-- ["{spell:3278}: Auction House"] = "{spell:3278}: casa de subastas",
	-- ["{spell:3278}: cloth"] = "{spell:3278}: paño",
}
