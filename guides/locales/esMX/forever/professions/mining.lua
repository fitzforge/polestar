-- Spanish (Latin America) (esMX): the guide forever/professions/mining (forever/professions/mining.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "Aprende {skill:186}",
	-- {zone:2521} Zephras Isle
	["No level needed; a {zone:2521} book teaches it too."] = "No hace falta nivel; un libro de {zone:2521} también la enseña.",

	-- Step 2: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "Compra un {item:2901}",
	["A tool: it stays in your bags, and every vein needs it."] = "Una herramienta: queda en tus bolsas, y todos los filones la necesitan.",

	-- Step 3: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "Activa {spell:2580} · pestaña de Profesiones (K por defecto)",
	["Veins show on the minimap; dying turns it off."] = "Los filones aparecen en el minimapa; morir lo desactiva.",

	-- Step 4: Mine 140 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 140 {item:2770}"] = "Extrae 140 {item:2770}",
	-- {skill:186} Mining
	["{skill:186} it raises your skill; smelting takes you to 65."] = "{skill:186} sube tu habilidad; fundir te lleva a 65.",

	-- Step 5: Go to a forge
	["Go to a forge"] = "Ve a una forja",
	["Forge"] = "Forja",

	-- Step 6: Smelt 140 Copper Bars · keep 70 for Bronze · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 140 Copper Bars · keep 70 for Bronze · Professions tab (K by default)"] = "Funde 140 barras de cobre · guarda 70 para el bronce · pestaña de Profesiones (K por defecto)",
	-- {item:2840} Copper Bar
	["A point a bar to 25; Bronze takes a {item:2840} each."] = "Un punto por barra hasta 25; el bronce lleva un {item:2840} cada una.",

	-- Step 7: Mine Chunk of Amber and Copper until 65
	["Mine Chunk of Amber and Copper until 65"] = "Extrae trozos de ámbar y cobre hasta 65",
	["Only if the smelting left you short of 65."] = "Solo si la fundición te dejó por debajo de 65.",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "Entrena {skill:186} de oficial",
	["Needs skill 50; starting-area trainers stop at 75."] = "Requiere habilidad 50; los instructores de las zonas de inicio no pasan de 75.",

	-- Step 9: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "Aprende {spell:3304}",

	-- Step 10: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "Aprende {spell:2659}",

	-- Step 11: Mine 70 Tin Ore
	-- {item:2771} Tin Ore
	["Mine 70 {item:2771}"] = "Extrae 70 {item:2771}",
	-- {skill:186} Mining
	-- plural, as words: Tin Veins = {object:1732} Tin Vein
	["Tin Veins need {skill:186} skill 65."] = "Los filones de estaño requieren {skill:186} 65.",

	-- Step 13: Smelt 70 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 70 Tin Bars · Professions tab (K by default)"] = "Funde 70 barras de estaño · pestaña de Profesiones (K por defecto)",
	["Tin stops giving points at 75; Bronze needs all 70."] = "El estaño deja de dar puntos a 75; el bronce necesita las 70.",

	-- Step 14: Smelt 70 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 70 Bronze Bars · Professions tab (K by default)"] = "Funde 70 barras de bronce · pestaña de Profesiones (K por defecto)",
	-- {item:2840} Copper Bar · {item:3576} Tin Bar
	["A {item:2840} and a {item:3576} each. You end up near 105."] = "Un {item:2840} y un {item:3576} cada una. Terminas cerca de 105.",

	-- Step 15: Mine Copper and Tin until 125
	["Mine Copper and Tin until 125"] = "Extrae cobre y estaño hasta 125",
	["Cave mobs respawn fast: best well above their level."] = "Los enemigos de las cuevas reaparecen rápido: mejor muy por encima de su nivel.",

	-- Step 16: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "Entrena {skill:186} de experto",
	-- {skill:186} Mining
	["Needs {skill:186} skill 125."] = "Requiere {skill:186} 125.",

	-- Step 17: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "Aprende {spell:3307}",

	-- Step 18: Mine 20 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 20 {item:2772}"] = "Extrae 20 {item:2772}",
	-- {skill:186} Mining
	-- plural, as words: Iron Deposits = {object:1735} Iron Deposit
	["Iron Deposits need {skill:186} skill 125."] = "Los depósitos de hierro requieren {skill:186} 125.",

	-- Step 20: Smelt 20 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 20 Iron Bars · Professions tab (K by default)"] = "Funde 20 barras de hierro · pestaña de Profesiones (K por defecto)",
	["A point every time up to 130; you end near 138."] = "Un punto cada vez hasta 130; terminas cerca de 138.",

	-- Step 21: Mine Tin, Silver and Iron until 155
	["Mine Tin, Silver and Iron until 155"] = "Extrae estaño, plata y hierro hasta 155",
	["No smelt gives points from 140 to 155."] = "Ninguna fundición da puntos de 140 a 155.",

	-- Step 22: Mine Tin, Silver and Iron until 175
	["Mine Tin, Silver and Iron until 175"] = "Extrae estaño, plata y hierro hasta 175",
	["Iron still gives points all the way to 175."] = "El hierro sigue dando puntos hasta 175.",

	-- Step 23: Mine Iron, Gold and Mithril until 200
	["Mine Iron, Gold and Mithril until 200"] = "Extrae hierro, oro y mitril hasta 200",
	-- {skill:186} Mining
	-- plural, as words: Mithril Deposits = {object:2040} Mithril Deposit
	["Mithril Deposits need {skill:186} skill 175."] = "Los depósitos de mitril requieren {skill:186} 175.",

	-- Step 24: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "Entrena {skill:186} de artesano",
	["Needs skill 200; no points past 225 without it."] = "Requiere habilidad 200; sin ella no subes de 225.",

	-- Step 25: Mine Iron, Gold and Mithril until 230
	["Mine Iron, Gold and Mithril until 230"] = "Extrae hierro, oro y mitril hasta 230",

	-- Step 26: Mine Gold, Mithril and Truesilver until 245
	["Mine Gold, Mithril and Truesilver until 245"] = "Extrae oro, mitril y veraplata hasta 245",
	-- {skill:186} Mining
	-- plural, as words: Truesilver Deposits = {object:2047} Truesilver Deposit
	["Truesilver Deposits need {skill:186} skill 230."] = "Los depósitos de veraplata requieren {skill:186} 230.",

	-- Step 27: Mine Mithril, Truesilver and Small Thorium until 275
	["Mine Mithril, Truesilver and Small Thorium until 275"] = "Extrae mitril, veraplata y torio pequeño hasta 275",
	-- {skill:186} Mining
	-- plural, as words: Small Thorium Veins = {object:324} Small Thorium Vein
	["Small Thorium Veins need {skill:186} skill 245."] = "Los filones pequeños de torio requieren {skill:186} 245.",

	-- Step 28: Mine Dark Iron, Truesilver, Small Thorium and Rich Thorium until 300
	-- {object:147516} Dark Iron (no name in this language: may be words)
	["Mine {object:147516}, Truesilver, Small Thorium and Rich Thorium until 300"] = "Extrae Hierro Negro, veraplata, torio pequeño y torio enriquecido hasta 300",
	-- {skill:186} Mining
	-- plural, as words: Rich Thorium Veins = {object:175404} Rich Thorium Vein
	["Rich Thorium Veins need {skill:186} skill 275."] = "Los filones de torio enriquecido requieren {skill:186} 275.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any {skill:186} trainer of your faction teaches Apprentice {skill:186} (character level 5); the arrow picks the nearest. Buy a {item:2901} from a trade goods or general vendor: keep it in your bags, you cannot mine without it."] = "Cualquier instructor de {skill:186} de tu facción enseña Aprendiz de {skill:186} (nivel de personaje 5); la flecha elige el más cercano. Compra una {item:2901} a un mercader de suministros comerciales o general: guárdala en tus bolsas, no puedes extraer sin ella.",
	-- ["Any {skill:186} trainer of your faction teaches Apprentice {skill:186} at any level (10c), and so does the Junior Mining Trainer in each starting area; the arrow picks the nearest. Buy a {item:2901} from a trade goods or general vendor: keep it in your bags, you cannot mine without it. Turn on {spell:2580} (spellbook, General tab) so veins show on the minimap. Forever's starting areas also have Poor Copper Veins ({item:2770} and {item:2835}, from skill 1). The first-hour quest of each starting area (Rascally Rodents, Coldridge Valley Mail Delivery, The Woodland Protector, Galgar's {item:11584}, A Humble Task, Marla's Last Wish) offers {item:247840} as a reward: reading it gives 2 skill, up to 15. Trade goods vendors and the junior trainers sell the {item:277115}, a four-slot bag for ore and stone (25c). If you sat at your starting area's campfire for The Great Outdoors, the camping guide there also offers Camping 101: {skill:186}: hand it in to the mining trainer it names once you reach skill 20, for the {spell:1230161} recipe."] = "Cualquier instructor de {skill:186} de tu facción enseña Aprendiz de {skill:186} a cualquier nivel (10c), y también el instructor novato de minería de cada zona inicial; la flecha elige el más cercano. Compra un {item:2901} a un mercader de artículos de comercio o general: guárdalo en tus bolsas, no puedes minar sin él. Activa {spell:2580} (libro de hechizos, pestaña General) para que las vetas se vean en el minimapa. Las zonas iniciales de Forever también tienen vetas de cobre pobre ({item:2770} y {item:2835}, desde habilidad 1). La misión de la primera hora de cada zona inicial (Roedores bribones, Entrega de correo del valle de Crestanevada, El protector del bosque, {item:11584} de Galgar, Una tarea humilde, El último deseo de Marla) ofrece {item:247840} como recompensa: leerlo da 2 puntos de habilidad, hasta 15. Los mercaderes de artículos de comercio y los instructores novatos venden {item:277115}, una bolsa de cuatro casillas para mineral y piedra (25c). Si te sentaste junto a la hoguera de tu zona inicial para “Bendita naturaleza”, el guía de campamento de allí también ofrece “Campamento básico: {skill:186}”: entrégala al instructor de minería que te indica cuando llegues a habilidad 20, a cambio de la receta {spell:1230161}.",
	-- ["Artisan {skill:186}"] = "Artesano de {skill:186}",
	-- ["Artisan {skill:186} raises the cap to 300; it needs skill 200 and character level 35. The arrow picks the nearest {skill:186} trainer of your faction."] = "Artesano de {skill:186} sube el límite a 300; requiere habilidad 200 y nivel de personaje 35. La flecha elige el instructor de {skill:186} más cercano de tu facción.",
	-- ["Artisan {skill:186} raises the cap to 300; it needs skill 200 and no character level, and costs 5g: train it as soon as you reach 200. The arrow picks the nearest {skill:186} trainer of your faction."] = "Artesano de {skill:186} sube el límite a 300; requiere habilidad 200 y ningún nivel de personaje, y cuesta 5g: apréndelo en cuanto llegues a 200. La flecha elige el instructor de {skill:186} más cercano de tu facción.",
	-- ["At 65 a {skill:186} trainer teaches {spell:2659} (2s; grey at 115) and {spell:3304} (50c; grey at 75): smelting at a forge raises {skill:186} too, so smelt what you mine."] = "A 65 un instructor de {skill:186} enseña {spell:2659} (2s; gris a 115) y {spell:3304} (50c; gris a 75): fundir en una forja también sube {skill:186}, así que funde lo que extraigas.",
	-- ["Copper"] = "Cobre",
	-- ["Copper & Poor Copper: {zone:1411} (1-50)"] = "Cobre y Cobre pobre: {zone:1411} (1-50)",
	-- ["Copper & Poor Copper: {zone:1411} (50-65) cont."] = "Cobre y Cobre pobre: {zone:1411} (50-65) (cont.)",
	-- ["Copper & Poor Copper: {zone:1420} (1-50)"] = "Cobre y Cobre pobre: {zone:1420} (1-50)",
	-- ["Copper & Poor Copper: {zone:1420} (50-65) cont."] = "Cobre y Cobre pobre: {zone:1420} (50-65) (cont.)",
	-- ["Copper & Poor Copper: {zone:1426} (1-50)"] = "Cobre y Cobre pobre: {zone:1426} (1-50)",
	-- ["Copper & Poor Copper: {zone:1426} (50-65) cont."] = "Cobre y Cobre pobre: {zone:1426} (50-65) (cont.)",
	-- ["Copper & Tin: {zone:1413} (65-125)"] = "Cobre y Estaño: {zone:1413} (65-125)",
	-- ["Copper, Poor Copper"] = "Cobre, Cobre pobre",
	-- ["Copper, Silver"] = "Cobre, Plata",
	-- ["Copper, Tin"] = "Cobre, Estaño",
	-- ["Copper: {zone:1411} (1-50)"] = "Cobre: {zone:1411} (1-50)",
	-- ["Copper: {zone:1411} (50-65) cont."] = "Cobre: {zone:1411} (50-65) cont.",
	-- ["Copper: {zone:1412} (1-50)"] = "Cobre: {zone:1412} (1-50)",
	-- ["Copper: {zone:1412} (50-65) cont."] = "Cobre: {zone:1412} (50-65) cont.",
	-- ["Copper: {zone:1420} (1-50)"] = "Cobre: {zone:1420} (1-50)",
	-- ["Copper: {zone:1420} (50-65) cont."] = "Cobre: {zone:1420} (50-65) cont.",
	-- ["Copper: {zone:1426} (1-50)"] = "Cobre: {zone:1426} (1-50)",
	-- ["Copper: {zone:1426} (50-65) cont."] = "Cobre: {zone:1426} (50-65) cont.",
	-- ["Copper: {zone:1429} (1-50)"] = "Cobre: {zone:1429} (1-50)",
	-- ["Copper: {zone:1429} (50-65) cont."] = "Cobre: {zone:1429} (50-65) cont.",
	-- ["Copper: {zone:1439} (1-50)"] = "Cobre: {zone:1439} (1-50)",
	-- ["Copper: {zone:1439} (50-65) cont."] = "Cobre: {zone:1439} (50-65) cont.",
	-- ["Copper: {zone:2521} (1-50)"] = "Cobre: {zone:2521} (1-50)",
	-- ["Copper: {zone:2521} (50-65) cont."] = "Cobre: {zone:2521} (50-65) (cont.)",
	-- ["Expert {skill:186}"] = "Experto de {skill:186}",
	-- ["Expert {skill:186} raises the cap to 225; it needs skill 125 and character level 20. The arrow picks the nearest {skill:186} trainer of your faction."] = "Experto de {skill:186} sube el límite a 225; requiere habilidad 125 y nivel de personaje 20. La flecha elige el instructor de {skill:186} más cercano de tu facción.",
	-- ["Expert {skill:186} raises the cap to 225; it needs skill 125 and no character level, and costs 50s: train it as soon as you reach 125. The arrow picks the nearest {skill:186} trainer of your faction. Learn {spell:3307} (5s; orange to 130, grey at 140) on the same visit: smelting at a forge raises {skill:186} too, so smelt what you mine."] = "Experto de {skill:186} sube el límite a 225; requiere habilidad 125 y ningún nivel de personaje, y cuesta 50s: apréndelo en cuanto llegues a 125. La flecha elige el instructor de {skill:186} más cercano de tu facción. Aprende {spell:3307} (5s; naranja hasta 130, gris a 140) en la misma visita: fundir en una forja también sube {skill:186}, así que funde lo que extraigas.",
	-- ["Gold"] = "Oro",
	-- ["Gold & Mithril: {zone:1435} (175-200)"] = "Oro y Mitril: {zone:1435} (175-200)",
	-- ["Gold & Mithril: {zone:1435} (200-230) cont."] = "Oro y Mitril: {zone:1435} (200-230) cont.",
	-- ["Gold, Iron"] = "Oro, Hierro",
	-- ["Gold, Mithril"] = "Oro, Mitril",
	-- ["Gold: {zone:1435} (155-175)"] = "Oro: {zone:1435} (155-175)",
	-- ["Incendicite & Tin: {zone:1437} (65-125)"] = "Incendicita y Estaño: {zone:1437} (65-125)",
	-- ["Incendicite, Tin"] = "Incendicita, Estaño",
	-- ["Iron, Mithril"] = "Hierro, Mitril",
	-- ["Iron, Silver"] = "Hierro, Plata",
	-- ["Iron, Tin"] = "Hierro, Estaño",
	-- ["Iron: {zone:1416} (125-155)"] = "Hierro: {zone:1416} (125-155)",
	-- ["Iron: {zone:1417} (125-155)"] = "Hierro: {zone:1417} (125-155)",
	-- ["Iron: {zone:1417} (155-175)"] = "Hierro: {zone:1417} (155-175)",
	-- ["Iron: {zone:1431} (125-155)"] = "Hierro: {zone:1431} (125-155)",
	-- ["Journeyman {skill:186}"] = "{skill:186} de oficial",
	-- ["Journeyman {skill:186} raises the cap to 150; it needs skill 50 and character level 10. The arrow picks the nearest {skill:186} trainer of your faction."] = "Oficial de {skill:186} sube el límite a 150; requiere habilidad 50 y nivel de personaje 10. La flecha elige el instructor de {skill:186} más cercano de tu facción.",
	-- ["Journeyman {skill:186} raises the cap to 150; it needs skill 50 and no character level, and costs 5s: train it as soon as you reach 50. The arrow picks the nearest {skill:186} trainer of your faction. {spell:1230161}, Forever's camping item for {skill:186}, is taught from skill 20 (1s, or free from Camping 101: {skill:186}): a {item:2835} and a {item:2840} each, it gives points until 25; placed beside a campfire it gives everyone at the camp a buff for an hour."] = "Oficial de {skill:186} sube el límite a 150; requiere habilidad 50 y ningún nivel de personaje, y cuesta 5s: apréndelo en cuanto llegues a 50. La flecha elige el instructor de {skill:186} más cercano de tu facción. {spell:1230161}, el objeto de campamento de Forever para {skill:186}, se enseña desde habilidad 20 (1s, o gratis con “Campamento básico: {skill:186}”): lleva un {item:2835} y un {item:2840} cada uno, da puntos hasta 25; colocado junto a una hoguera, da a todos en el campamento un beneficio durante una hora.",
	-- ["Lesser Bloodstone"] = "Sangrita inferior",
	-- ["Lesser Bloodstone, Iron"] = "Sangrita inferior, Hierro",
	-- ["Mine every Copper (1, green), Incendicite (65, orange), Tin (65, orange), Silver (from 75, rare) node you pass and circle the waypoints until {skill:186} 125. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70), {spell:3304} (grey at 75), {spell:2659} (grey at 115) give points too. {spell:2659} takes a {item:2840} and a {item:3576} each: keep bars from the smelts before it. Zone level 20-30. Expect about 130 nodes for these 60 points. {spell:2658} (2s; orange to 100, grey at 125) is taught from 75: learn it if you pass a {skill:186} trainer, it is not worth a trip of its own."] = "Extrae cada nodo de Cobre (1, verde), Incendicita (65, naranja), Estaño (65, naranja), Plata (desde 75, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70), {spell:3304} (gris a 75) y {spell:2659} (gris a 115) también dan puntos. {spell:2659} lleva una {item:2840} y una {item:3576} cada vez: guarda barras de las fundiciones anteriores. Nivel de la zona: 20-30. Cuenta con unos 130 nodos para estos 60 puntos. {spell:2658} (2s; naranja hasta 100, gris a 125) se enseña desde 75: apréndelo si pasas por un instructor de {skill:186}, no vale la pena un viaje solo por eso.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-20."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 10-20.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-25."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 10-25.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 15-25."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 15-25.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 20-30."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 20-30.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75, rare) node you pass and circle the waypoints until {skill:186} 125. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70), {spell:3304} (grey at 75), {spell:2659} (grey at 115) give points too. {spell:2659} takes a {item:2840} and a {item:3576} each: keep bars from the smelts before it. Zone level 10-25. Expect about 280 nodes for these 60 points. {spell:2658} (2s; orange to 100, grey at 125) is taught from 75: learn it if you pass a {skill:186} trainer, it is not worth a trip of its own."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70), {spell:3304} (gris a 75) y {spell:2659} (gris a 115) también dan puntos. {spell:2659} lleva una {item:2840} y una {item:3576} cada vez: guarda barras de las fundiciones anteriores. Nivel de la zona: 10-25. Cuenta con unos 280 nodos para estos 60 puntos. {spell:2658} (2s; naranja hasta 100, gris a 125) se enseña desde 75: apréndelo si pasas por un instructor de {skill:186}, no vale la pena un viaje solo por eso.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75, rare) node you pass and circle the waypoints until {skill:186} 125. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70), {spell:3304} (grey at 75), {spell:2659} (grey at 115) give points too. {spell:2659} takes a {item:2840} and a {item:3576} each: keep bars from the smelts before it. Zone level 18-30. Expect about 130 nodes for these 60 points. {spell:2658} (2s; orange to 100, grey at 125) is taught from 75: learn it if you pass a {skill:186} trainer, it is not worth a trip of its own."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70), {spell:3304} (gris a 75) y {spell:2659} (gris a 115) también dan puntos. {spell:2659} lleva una {item:2840} y una {item:3576} cada vez: guarda barras de las fundiciones anteriores. Nivel de la zona: 18-30. Cuenta con unos 130 nodos para estos 60 puntos. {spell:2658} (2s; naranja hasta 100, gris a 125) se enseña desde 75: apréndelo si pasas por un instructor de {skill:186}, no vale la pena un viaje solo por eso.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75, rare) node you pass and circle the waypoints until {skill:186} 125. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70), {spell:3304} (grey at 75), {spell:2659} (grey at 115) give points too. {spell:2659} takes a {item:2840} and a {item:3576} each: keep bars from the smelts before it. Zone level 20-30. Expect about 140 nodes for these 60 points. {spell:2658} (2s; orange to 100, grey at 125) is taught from 75: learn it if you pass a {skill:186} trainer, it is not worth a trip of its own."] = "Extrae cada nodo de Cobre (1, verde), Estaño (65, naranja), Plata (desde 75, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 125. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70), {spell:3304} (gris a 75) y {spell:2659} (gris a 115) también dan puntos. {spell:2659} lleva una {item:2840} y una {item:3576} cada vez: guarda barras de las fundiciones anteriores. Nivel de la zona: 20-30. Cuenta con unos 140 nodos para estos 60 puntos. {spell:2658} (2s; naranja hasta 100, gris a 125) se enseña desde 75: apréndelo si pasas por un instructor de {skill:186}, no vale la pena un viaje solo por eso.",
	-- ["Mine every Copper (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-15. Expect about 60 nodes for these 49 points."] = "Extrae cada nodo de Cobre (1, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 50. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de la zona: 1-15. Cuenta con unos 60 nodos para estos 49 puntos.",
	-- ["Mine every Copper (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 1-10."] = "Extrae cada nodo de Cobre (1, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 50. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 1-10.",
	-- ["Mine every Copper (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-20."] = "Extrae cada nodo de Cobre (1, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 50. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 10-20.",
	-- ["Mine every Copper (1, orange), Poor Copper (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 60 nodes for these 49 points."] = "Extrae cada nodo de Cobre (1, naranja), Cobre pobre (1, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 50. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de zona 1-10. Cuenta con unos 60 nodos para estos 49 puntos.",
	-- ["Mine every Copper (1, orange), Poor Copper (1, orange, rare) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 60 nodes for these 49 points."] = "Extrae cada nodo de Cobre (1, naranja) y Poor Copper (1, naranja, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 50. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de la zona: 1-10. Cuenta con unos 60 nodos para estos 49 puntos.",
	-- ["Mine every Copper (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-15. Expect about 80 nodes for these 15 points."] = "Extrae cada nodo de Cobre (1, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 65. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de la zona: 1-15. Cuenta con unos 80 nodos para estos 15 puntos.",
	-- ["Mine every Copper (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 1-10."] = "Extrae cada nodo de Cobre (1, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 65. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 1-10.",
	-- ["Mine every Copper (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-20."] = "Extrae cada nodo de Cobre (1, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 65. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 10-20.",
	-- ["Mine every Copper (1, yellow), Poor Copper (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 80 nodes for these 15 points."] = "Extrae cada nodo de Cobre (1, amarillo), Cobre pobre (1, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 65. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de zona 1-10. Cuenta con unos 80 nodos para estos 15 puntos.",
	-- ["Mine every Copper (1, yellow), Poor Copper (1, yellow, rare) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 80 nodes for these 15 points."] = "Extrae cada nodo de Cobre (1, amarillo) y Poor Copper (1, amarillo, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 65. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de la zona: 1-10. Cuenta con unos 80 nodos para estos 15 puntos.",
	-- ["Mine every Gold (155, green), Mithril (175, green), Truesilver (230, orange), Small Thorium (245, orange) node you pass and circle the waypoints until {skill:186} 275. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 45-55."] = "Extrae cada nodo de Oro (155, verde), Mitril (175, verde), Veraplata (230, naranja), Torio pequeño (245, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 275. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 45-55.",
	-- ["Mine every Gold (155, green), Mithril (175, green), {object:147516} (230, orange), Truesilver (230, orange) node you pass and circle the waypoints until {skill:186} 245. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 43-50."] = "Extrae cada nodo de Oro (155, verde), Mitril (175, verde), {object:147516} (230, naranja), Veraplata (230, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 245. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 43-50.",
	-- ["Mine every Gold (155, green), Mithril (175, green), {object:147516} (230, orange), Truesilver (230, orange) node you pass and circle the waypoints until {skill:186} 245. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. {item:11099} smelts only at the {object:174824} in {area:1584} (8 ore a bar). Zone level 43-50. Expect about 40 nodes for these 15 points."] = "Extrae cada nodo de Oro (155, verde), Mitril (175, verde), {object:147516} (230, naranja), Veraplata (230, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 245. Desde aquí fundir no da puntos (las fundiciones superiores son grises en cuanto las aprendes): funde para fabricar o vender, o vende el mineral. {item:11099} solo se funde en {object:174824} de {area:1584} (8 minerales por barra). Nivel de la zona: 43-50. Cuenta con unos 40 nodos para estos 15 puntos.",
	-- ["Mine every Gold (155, green, rare), Mithril (175, green), Truesilver (230, orange), Small Thorium (245, orange) node you pass and circle the waypoints until {skill:186} 275. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. Quests here that need {skill:186}: Salve via {skill:186} (level 55, {npc:9528}; Alliance), Salve via {skill:186} (level 55, {npc:9529}; Horde). Zone level 48-55. Expect about 50 nodes for these 30 points."] = "Extrae cada nodo de Oro (155, verde, raro), Mitril (175, verde), Veraplata (230, naranja), Torio pequeño (245, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 275. Desde aquí fundir no da puntos (las fundiciones superiores son grises en cuanto las aprendes): funde para fabricar o vender, o vende el mineral. Misiones de aquí que requieren {skill:186}: Bálsamo mediante {skill:186} (nivel 55, {npc:9528}; Alianza), Bálsamo mediante {skill:186} (nivel 55, {npc:9529}; Horda). Nivel de la zona: 48-55. Cuenta con unos 50 nodos para estos 30 puntos.",
	-- ["Mine every Gold (155, green, rare), Mithril (175, green), {object:147516} (230, orange), Truesilver (230, orange) node you pass and circle the waypoints until {skill:186} 245. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. {item:11099} smelts only at the {object:174824} in {area:1584} (8 ore a bar). Zone level 43-50. Expect about 40 nodes for these 15 points."] = "Mina cada filón de oro (155, verde, raro), mitril (175, verde), {object:147516} (230, naranja) y veraplata (230, naranja) que pases y recorre los puntos de ruta hasta {skill:186} 245. Fundir ya no da puntos desde aquí (las fundiciones superiores son grises al aprenderlas): funde para fabricar o vender, o vende la mena. {item:11099} solo se funde en {object:174824} de {area:1584} (8 minerales por barra). Zona de nivel 43-50. Cuenta con unos 40 filones para estos 15 puntos.",
	-- ["Mine every Iron (125, green), Gold (155, orange), Mithril (175, orange) node you pass and circle the waypoints until {skill:186} 200. Smelt at a forge when your bags fill: {spell:3308} (orange to 170, grey at 185) gives points too. Zone level 35-45. Expect about 40 nodes for these 25 points."] = "Extrae cada nodo de Hierro (125, verde), Oro (155, naranja), Mitril (175, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 200. Funde en una forja cuando se llenen tus bolsas: {spell:3308} (naranja hasta 170, gris a 185) también da puntos. Nivel de la zona: 35-45. Cuenta con unos 40 nodos para estos 25 puntos.",
	-- ["Mine every Iron (125, green), Gold (155, orange), Mithril (175, orange) node you pass and circle the waypoints until {skill:186} 200. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 35-45."] = "Extrae cada nodo de Hierro (125, verde), Oro (155, naranja), Mitril (175, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 200. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 35-45.",
	-- ["Mine every Iron (125, green), Gold (155, yellow), Mithril (175, yellow) node you pass and circle the waypoints until {skill:186} 230. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 35-45."] = "Extrae cada nodo de Hierro (125, verde), Oro (155, amarillo), Mitril (175, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 230. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 35-45.",
	-- ["Mine every Iron (125, green), Gold (155, yellow), Mithril (175, yellow) node you pass and circle the waypoints until {skill:186} 230. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. Zone level 35-45. Expect about 90 nodes for these 30 points."] = "Extrae cada nodo de Hierro (125, verde), Oro (155, amarillo), Mitril (175, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 230. Desde aquí fundir no da puntos (las fundiciones superiores son grises en cuanto las aprendes): funde para fabricar o vender, o vende el mineral. Nivel de la zona: 35-45. Cuenta con unos 90 nodos para estos 30 puntos.",
	-- ["Mine every Silver (75, green), Iron (125, yellow), Gold (155, orange) node you pass and circle the waypoints until {skill:186} 175. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 35-45."] = "Extrae cada nodo de Plata (75, verde), Hierro (125, amarillo), Oro (155, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 175. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 35-45.",
	-- ["Mine every Tin (65, green), Lesser Bloodstone (75, green), Silver (75, green, rare), Iron (125, orange) node you pass and circle the waypoints until {skill:186} 155. Smelt at a forge when your bags fill: {spell:3307} (orange to 130, grey at 140) gives points too. Zone level 30-40. Expect about 50 nodes for these 30 points."] = "Extrae cada nodo de Estaño (65, verde), Sangrita inferior (75, verde), Plata (75, verde, raro), Hierro (125, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 155. Funde en una forja cuando se llenen tus bolsas: {spell:3307} (naranja hasta 130, gris a 140) también da puntos. Nivel de la zona: 30-40. Cuenta con unos 50 nodos para estos 30 puntos.",
	-- ["Mine every Tin (65, green), Lesser Bloodstone (75, green), Silver (75, green, rare), Iron (125, yellow), Gold (155, orange, rare) node you pass and circle the waypoints until {skill:186} 175. Smelt at a forge when your bags fill: {spell:3308} (orange to 170, grey at 185) gives points too. Zone level 30-40. Expect about 40 nodes for these 20 points. {spell:3308} (25s; orange to 170, grey at 185) is taught from 155: learn it if you pass a {skill:186} trainer, it is not worth a trip of its own."] = "Extrae cada nodo de Estaño (65, verde), Sangrita inferior (75, verde), Plata (75, verde, raro), Hierro (125, amarillo), Oro (155, naranja, raro) que encuentres y recorre los puntos de ruta hasta {skill:186} 175. Funde en una forja cuando se llenen tus bolsas: {spell:3308} (naranja hasta 170, gris a 185) también da puntos. Nivel de la zona: 30-40. Cuenta con unos 40 nodos para estos 20 puntos. {spell:3308} (25s; naranja hasta 170, gris a 185) se enseña desde 155: apréndelo si pasas por un instructor de {skill:186}, no vale la pena un viaje solo por eso.",
	-- ["Mine every Tin (65, green), Silver (75, green), Iron (125, orange) node you pass and circle the waypoints until {skill:186} 155. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 18-30."] = "Extrae cada nodo de Estaño (65, verde), Plata (75, verde), Hierro (125, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 155. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 18-30.",
	-- ["Mine every Tin (65, green), Silver (75, green), Iron (125, orange) node you pass and circle the waypoints until {skill:186} 155. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 30-40."] = "Extrae cada nodo de Estaño (65, verde), Plata (75, verde), Hierro (125, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 155. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 30-40.",
	-- ["Mine every Truesilver (230, yellow), Small Thorium (245, yellow), Rich Thorium (275, orange) node you pass and circle the waypoints until {skill:186} 300. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. Zone level 53-60. Expect about 30 nodes for these 25 points."] = "Mina cada filón de veraplata (230, amarillo), torio pequeño (245, amarillo) y torio enriquecido (275, naranja) que pases y recorre los puntos de ruta hasta {skill:186} 300. Fundir ya no da puntos desde aquí (las fundiciones superiores son grises al aprenderlas): funde para fabricar o vender, o vende la mena. Zona de nivel 53-60. Cuenta con unos 30 filones para estos 25 puntos.",
	-- ["Mine every Truesilver (230, yellow), Small Thorium (245, yellow), Rich Thorium (275, orange) node you pass and circle the waypoints until {skill:186} 300. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. Zone level 55-60. Expect about 40 nodes for these 25 points."] = "Extrae cada nodo de Veraplata (230, amarillo), Torio pequeño (245, amarillo), Torio enriquecido (275, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 300. Desde aquí fundir no da puntos (las fundiciones superiores son grises en cuanto las aprendes): funde para fabricar o vender, o vende el mineral. Nivel de la zona: 55-60. Cuenta con unos 40 nodos para estos 25 puntos.",
	-- ["Mine every {object:147516} (230, yellow), Truesilver (230, yellow), Small Thorium (245, yellow), Rich Thorium (275, orange) node you pass and circle the waypoints until {skill:186} 300. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 50-58."] = "Extrae cada nodo de {object:147516} (230, amarillo), Veraplata (230, amarillo), Torio pequeño (245, amarillo), Torio enriquecido (275, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 300. Funde el mineral en una forja cuando se llenen tus bolsas: fundir también sube {skill:186}. Nivel de la zona: 50-58.",
	-- ["Mine every {object:656332} (1, orange), {object:656333} (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 60 nodes for these 49 points."] = "Extrae cada nodo de {object:656332} (1, naranja) y {object:656333} (1, naranja) que encuentres y recorre los puntos de ruta hasta {skill:186} 50. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de la zona: 1-10. Cuenta con unos 60 nodos para estos 49 puntos.",
	-- ["Mine every {object:656332} (1, yellow), {object:656333} (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 80 nodes for these 15 points."] = "Extrae cada nodo de {object:656332} (1, amarillo) y {object:656333} (1, amarillo) que encuentres y recorre los puntos de ruta hasta {skill:186} 65. Funde en una forja cuando se llenen tus bolsas: {spell:2657} (naranja hasta 25, gris a 70) también da puntos. Nivel de la zona: 1-10. Cuenta con unos 80 nodos para estos 15 puntos.",
	-- ["Mithril & {object:147516}: {zone:1427} (230-245)"] = "Mitril y {object:147516}: {zone:1427} (230-245)",
	-- ["Mithril, Iron"] = "Mitril, Hierro",
	-- ["Mithril, Small Thorium"] = "Mitril, Torio pequeño",
	-- ["Mithril, {object:147516}"] = "Mitril, {object:147516}",
	-- ["Mithril: {zone:1418} (175-200)"] = "Mitril: {zone:1418} (175-200)",
	-- ["Mithril: {zone:1418} (200-230) cont."] = "Mitril: {zone:1418} (200-230) (cont.)",
	-- ["Poor Copper"] = "Cobre pobre",
	-- ["Poor Copper, Copper"] = "Cobre pobre, Cobre",
	-- ["Rich Thorium"] = "Torio enriquecido",
	-- ["Rich Thorium, Small Thorium"] = "Torio enriquecido, Torio pequeño",
	-- ["Rich Thorium, Truesilver"] = "Torio enriquecido, Veraplata",
	-- ["Rich Thorium: {zone:1428} (275-300)"] = "Torio enriquecido: {zone:1428} (275-300)",
	-- ["Silver, Tin"] = "Plata, Estaño",
	-- ["Small Thorium & Rich Thorium: {zone:1423} (275-300)"] = "Torio pequeño y torio enriquecido: {zone:1423} (275-300)",
	-- ["Small Thorium & Rich Thorium: {zone:1452} (275-300)"] = "Torio pequeño y Torio enriquecido: {zone:1452} (275-300)",
	-- ["Small Thorium, Rich Thorium"] = "Torio pequeño, Torio enriquecido",
	-- ["Small Thorium, Truesilver"] = "Torio pequeño, Veraplata",
	-- ["Small Thorium: {zone:1448} (245-275)"] = "Torio pequeño: {zone:1448} (245-275)",
	-- ["Tin"] = "Estaño",
	-- ["Tin & Silver: {zone:1413} (65-125)"] = "Estaño y Plata: {zone:1413} (65-125)",
	-- ["Tin & Silver: {zone:1424} (65-125)"] = "Estaño y Plata: {zone:1424} (65-125)",
	-- ["Tin & Silver: {zone:1433} (65-125)"] = "Estaño y Plata: {zone:1433} (65-125)",
	-- ["Tin & Silver: {zone:1439} (65-125)"] = "Estaño y Plata: {zone:1439} (65-125)",
	-- ["Tin, Copper"] = "Estaño, Cobre",
	-- ["Tin, Silver"] = "Estaño, Plata",
	-- ["Tin: {zone:1424} (65-125)"] = "Estaño: {zone:1424} (65-125)",
	-- ["Tin: {zone:1440} (65-125)"] = "Estaño: {zone:1440} (65-125)",
	-- ["Truesilver & Small Thorium: {zone:1419} (245-275)"] = "Veraplata y Torio pequeño: {zone:1419} (245-275)",
	-- ["Truesilver, {object:147516}"] = "Veraplata, {object:147516}",
	-- ["{object:147516} & Truesilver: {zone:1427} (230-245)"] = "{object:147516} y Veraplata: {zone:1427} (230-245)",
	-- ["{object:147516}, Gold"] = "{object:147516}, Oro",
	-- ["{object:147516}, Rich Thorium"] = "{object:147516}, Torio enriquecido",
	-- ["{object:656332} & {object:656333}: {zone:1438} (50-65) cont."] = "{object:656332} y {object:656333}: {zone:1438} (50-65) cont.",
}
