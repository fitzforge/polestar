-- Russian (ruRU): the guide forever/professions/mining (forever/professions/mining.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Learn Mining
	-- {skill:186} Mining
	["Learn {skill:186}"] = "Изучите: {skill:186}",
	-- {zone:2521} Zephras Isle · {item:247840} Mining for Dummies
	["No character level needed. On {zone:2521}, {item:247840} from Harvesting Windstones teaches it too."] = "",

	-- Step 2: Buy a Mining Pick
	-- {item:2901} Mining Pick
	["Buy a {item:2901}"] = "",
	["A tool: it stays in your bags, and every vein needs it."] = "",

	-- Step 3: Turn on Find Minerals · Professions tab (K by default)
	-- {spell:2580} Find Minerals
	["Turn on {spell:2580} · Professions tab (K by default)"] = "",
	["Veins show on the minimap. Dying turns it off, and only one kind of tracking is on at a time."] = "",

	-- Step 4: Mine 140 Copper Ore
	-- {item:2770} Copper Ore
	["Mine 140 {item:2770}"] = "",
	-- {skill:186} Mining
	["{skill:186} it raises your skill too; enough to smelt your way to 65."] = "",

	-- Step 5: Go to a forge
	["Go to a forge"] = "",
	["Forge"] = "",

	-- Step 6: Smelt 140 Copper Bars · keep 70 for Bronze · Professions tab (K by default)
	-- plural, as words: Copper Bars = {item:2840} Copper Bar
	["Smelt 140 Copper Bars · keep 70 for Bronze · Professions tab (K by default)"] = "",
	-- {spell:2659} Smelt Bronze · {item:2840} Copper Bar
	["Every bar gives a point up to 25; {spell:2659} takes a {item:2840} each."] = "",

	-- Step 7: Mine Chunk of Amber and Copper until 65
	["Mine Chunk of Amber and Copper until 65"] = "",
	["Only if the smelting left you short of 65."] = "",

	-- Step 8: Train Journeyman Mining
	-- {skill:186} Mining
	["Train Journeyman {skill:186}"] = "",
	-- {skill:186} Mining
	["Needs {skill:186} skill 50. The trainers in the starting areas teach only up to 75."] = "",

	-- Step 9: Learn Smelt Tin
	-- {spell:3304} Smelt Tin
	["Learn {spell:3304}"] = "",

	-- Step 10: Learn Smelt Bronze
	-- {spell:2659} Smelt Bronze
	["Learn {spell:2659}"] = "",

	-- Step 11: Mine 70 Tin Ore
	-- {item:2771} Tin Ore
	["Mine 70 {item:2771}"] = "",
	-- {skill:186} Mining
	-- plural, as words: Tin Veins = {object:1732} Tin Vein
	["Tin Veins need {skill:186} skill 65."] = "",

	-- Step 13: Smelt 70 Tin Bars · Professions tab (K by default)
	-- plural, as words: Tin Bars = {item:3576} Tin Bar
	["Smelt 70 Tin Bars · Professions tab (K by default)"] = "",
	["Tin stops giving points at 75, but Bronze needs all 70 bars."] = "",

	-- Step 14: Smelt 70 Bronze Bars · Professions tab (K by default)
	-- plural, as words: Bronze Bars = {item:2841} Bronze Bar
	["Smelt 70 Bronze Bars · Professions tab (K by default)"] = "",
	-- {item:2840} Copper Bar · {item:3576} Tin Bar
	["A {item:2840} and a {item:3576} each. You end up near 105."] = "",

	-- Step 15: Mine Copper and Tin until 125
	["Mine Copper and Tin until 125"] = "",
	["Cave mobs respawn fast: worth it only well above their level."] = "",

	-- Step 16: Train Expert Mining
	-- {skill:186} Mining
	["Train Expert {skill:186}"] = "",
	-- {skill:186} Mining
	["Needs {skill:186} skill 125."] = "",

	-- Step 17: Learn Smelt Iron
	-- {spell:3307} Smelt Iron
	["Learn {spell:3307}"] = "",

	-- Step 18: Mine 20 Iron Ore
	-- {item:2772} Iron Ore
	["Mine 20 {item:2772}"] = "",
	-- {skill:186} Mining
	-- plural, as words: Iron Deposits = {object:1735} Iron Deposit
	["Iron Deposits need {skill:186} skill 125."] = "",

	-- Step 20: Smelt 20 Iron Bars · Professions tab (K by default)
	-- plural, as words: Iron Bars = {item:3575} Iron Bar
	["Smelt 20 Iron Bars · Professions tab (K by default)"] = "",
	["Iron gives a point every time up to 130; you end up near 138."] = "",

	-- Step 21: Mine Tin, Silver and Iron until 155
	["Mine Tin, Silver and Iron until 155"] = "",
	["No smelt gives points from 140 to 155."] = "",

	-- Step 22: Mine Tin, Silver and Iron until 175
	["Mine Tin, Silver and Iron until 175"] = "",
	["Iron still gives points all the way to 175."] = "",

	-- Step 23: Mine Iron, Gold and Mithril until 200
	["Mine Iron, Gold and Mithril until 200"] = "",
	-- {skill:186} Mining
	-- plural, as words: Mithril Deposits = {object:2040} Mithril Deposit
	["Mithril Deposits need {skill:186} skill 175."] = "",

	-- Step 24: Train Artisan Mining
	-- {skill:186} Mining
	["Train Artisan {skill:186}"] = "",
	-- {skill:186} Mining
	["Needs {skill:186} skill 200; past 225 nothing gives points without it."] = "",

	-- Step 25: Mine Iron, Gold and Mithril until 230
	["Mine Iron, Gold and Mithril until 230"] = "",

	-- Step 26: Mine Gold, Mithril and Truesilver until 245
	["Mine Gold, Mithril and Truesilver until 245"] = "",
	-- {skill:186} Mining
	-- plural, as words: Truesilver Deposits = {object:2047} Truesilver Deposit
	["Truesilver Deposits need {skill:186} skill 230."] = "",

	-- Step 27: Mine Mithril and Small Thorium until 275
	["Mine Mithril and Small Thorium until 275"] = "",
	-- {skill:186} Mining
	-- plural, as words: Small Thorium Veins = {object:324} Small Thorium Vein
	["Small Thorium Veins need {skill:186} skill 245."] = "",

	-- Step 28: Mine Dark Iron, Truesilver, Small Thorium and Rich Thorium until 300
	-- {object:147516} Dark Iron
	["Mine {object:147516}, Truesilver, Small Thorium and Rich Thorium until 300"] = "",
	-- {skill:186} Mining
	-- plural, as words: Rich Thorium Veins = {object:175404} Rich Thorium Vein
	["Rich Thorium Veins need {skill:186} skill 275."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any {skill:186} trainer of your faction teaches Apprentice {skill:186} (character level 5); the arrow picks the nearest. Buy a {item:2901} from a trade goods or general vendor: keep it in your bags, you cannot mine without it."] = "Любой учитель вашей фракции ({skill:186}) обучает навыку {skill:186}, ранг «Ученик» (уровень персонажа 5); стрелка ведет к ближайшему. Купите у торговца товарами или припасами: {item:2901} – и держите в сумке, без нее добывать руду нельзя.",
	-- ["Artisan {skill:186}"] = "{skill:186}: Искусник",
	-- ["Artisan {skill:186} raises the cap to 300; it needs skill 200 and no character level, and costs 5g: train it as soon as you reach 200. The arrow picks the nearest {skill:186} trainer of your faction."] = "{skill:186}, ранг «Искусник»: предел 300; нужен навык 200, уровень персонажа не важен, стоит 5 з: обучитесь, как только достигнете 200. Стрелка ведет к ближайшему учителю вашей фракции ({skill:186}).",
	-- ["Copper"] = "Медная жила",
	-- ["Copper & Poor Copper: {zone:1411} (1-50)"] = "Медная и бедная медная жилы: {zone:1411} (1-50)",
	-- ["Copper & Poor Copper: {zone:1411} (50-65) cont."] = "Медная и бедная медная жилы: {zone:1411} (50-65), продолжение",
	-- ["Copper & Poor Copper: {zone:1420} (1-50)"] = "Медная и бедная медная жилы: {zone:1420} (1-50)",
	-- ["Copper & Poor Copper: {zone:1420} (50-65) cont."] = "Медная и бедная медная жилы: {zone:1420} (50-65), продолжение",
	-- ["Copper & Poor Copper: {zone:1426} (1-50)"] = "Медная и бедная медная жилы: {zone:1426} (1-50)",
	-- ["Copper & Poor Copper: {zone:1426} (50-65) cont."] = "Медная и бедная медная жилы: {zone:1426} (50-65), продолжение",
	-- ["Copper, Poor Copper"] = "Медь, бедная медь",
	-- ["Copper, Silver"] = "Медная жила, серебряная жила",
	-- ["Copper, Tin"] = "Медная жила, оловянная жила",
	-- ["Copper: {zone:1412} (1-50)"] = "Медная жила: {zone:1412} (1-50)",
	-- ["Copper: {zone:1412} (50-65) cont."] = "Медная жила: {zone:1412} (50-65), продолжение",
	-- ["Copper: {zone:1429} (1-50)"] = "Медная жила: {zone:1429} (1-50)",
	-- ["Copper: {zone:1429} (50-65) cont."] = "Медная жила: {zone:1429} (50-65), продолжение",
	-- ["Copper: {zone:1439} (1-50)"] = "Медная жила: {zone:1439} (1-50)",
	-- ["Copper: {zone:1439} (50-65) cont."] = "Медная жила: {zone:1439} (50-65), продолжение",
	-- ["Copper: {zone:2521} (1-50)"] = "Медная жила: {zone:2521} (1-50)",
	-- ["Copper: {zone:2521} (50-65) cont."] = "Медная жила: {zone:2521} (50-65), продолжение",
	-- ["Expert {skill:186}"] = "{skill:186}: Умелец",
	-- ["Expert {skill:186} raises the cap to 225; it needs skill 125 and character level 20. The arrow picks the nearest {skill:186} trainer of your faction."] = "{skill:186}, ранг «Умелец»: предел 225; нужен навык 125 и уровень персонажа 20. Стрелка ведет к ближайшему учителю вашей фракции ({skill:186}).",
	-- ["Expert {skill:186} raises the cap to 225; it needs skill 125 and no character level, and costs 50s: train it as soon as you reach 125. The arrow picks the nearest {skill:186} trainer of your faction. Learn {spell:3307} (5s; orange to 130, grey at 140) on the same visit: smelting at a forge raises {skill:186} too, so smelt what you mine."] = "Эксперт по {skill:186} поднимает предел до 225; требуется 125 навыка и любой уровень персонажа, стоит 50s: учите, как только достигнете 125. Стрелка укажет ближайшего наставника {skill:186} вашей фракции. На том же визите изучите {spell:3307} (5s; оранжевый до 130, серый с 140): плавка в кузнице тоже поднимает {skill:186}, так что плавите добытое.",
	-- ["Gold"] = "Золотая жила",
	-- ["Gold & Mithril: {zone:1435} (175-200)"] = "Золотая жила и мифриловые залежи: {zone:1435} (175-200)",
	-- ["Gold & Mithril: {zone:1435} (200-230) cont."] = "Золотая жила и мифриловые залежи: {zone:1435} (200-230), продолжение",
	-- ["Gold, Iron"] = "Золотая жила, залежи железа",
	-- ["Gold, Mithril"] = "Золотая жила, мифриловые залежи",
	-- ["Gold: {zone:1435} (155-175)"] = "Золотая жила: {zone:1435} (155-175)",
	-- ["Incendicite & Tin: {zone:1437} (65-125)"] = "Инсендицит и олово: {zone:1437} (65-125)",
	-- ["Incendicite, Tin"] = "Инсендицит, олово",
	-- ["Iron, Mithril"] = "Железо, мифрил",
	-- ["Iron, Silver"] = "Залежи железа, серебряная жила",
	-- ["Iron, Tin"] = "Железо, олово",
	-- ["Iron: {zone:1416} (125-155)"] = "Залежи железа: {zone:1416} (125-155)",
	-- ["Iron: {zone:1417} (125-155)"] = "Железо: {zone:1417} (125-155)",
	-- ["Iron: {zone:1417} (155-175)"] = "Железо: {zone:1417} (155-175)",
	-- ["Iron: {zone:1431} (125-155)"] = "Залежи железа: {zone:1431} (125-155)",
	-- ["Journeyman {skill:186}"] = "{skill:186}: Подмастерье",
	-- ["Journeyman {skill:186} raises the cap to 150; it needs skill 50 and character level 10. The arrow picks the nearest {skill:186} trainer of your faction."] = "{skill:186}, ранг «Подмастерье»: предел 150; нужен навык 50 и уровень персонажа 10. Стрелка ведет к ближайшему учителю вашей фракции ({skill:186}).",
	-- ["Journeyman {skill:186} raises the cap to 150; it needs skill 50 and no character level, and costs 5s: train it as soon as you reach 50. The arrow picks the nearest {skill:186} trainer of your faction. {spell:1230161}, Forever's camping item for {skill:186}, is taught from skill 20 (1s, or free from Camping 101: {skill:186}): a {item:2835} and a {item:2840} each, it gives points until 25; placed beside a campfire it gives everyone at the camp a buff for an hour."] = "Подмастерье {skill:186} поднимает предел до 150; требуется 50 навыка и любой уровень персонажа, стоит 5s: учите, как только достигнете 50. Стрелка укажет ближайшего наставника {skill:186} вашей фракции. {spell:1230161}, кемпинговый предмет Forever для {skill:186}, изучается с 20 навыка (1s, или бесплатно через Camping 101: {skill:186}): по одному {item:2835} и {item:2840}, даёт очки до 25; поставленный у костра, он даёт всем в лагере усиление на час.",
	-- ["Lesser Bloodstone"] = "Малое месторождение кровавого камня",
	-- ["Lesser Bloodstone, Iron"] = "Малое месторождение кровавого камня, залежи железа",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-20."] = "Добывайте по пути: Медная жила (1, зеленый), оловянная жила (65, оранжевый), серебряная жила (с 75) – и обходите точки маршрута, пока {skill:186} не достигнет 125. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 10-20.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-25."] = "Добывайте по пути: Медная жила (1, зеленый), оловянная жила (65, оранжевый), серебряная жила (с 75) – и обходите точки маршрута, пока {skill:186} не достигнет 125. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 10-25.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 15-25."] = "Добывайте по пути: Медная жила (1, зеленый), оловянная жила (65, оранжевый), серебряная жила (с 75) – и обходите точки маршрута, пока {skill:186} не достигнет 125. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 15-25.",
	-- ["Mine every Copper (1, green), Tin (65, orange), Silver (from 75) node you pass and circle the waypoints until {skill:186} 125. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 20-30."] = "Добывайте по пути: Медная жила (1, зеленый), оловянная жила (65, оранжевый), серебряная жила (с 75) – и обходите точки маршрута, пока {skill:186} не достигнет 125. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 20-30.",
	-- ["Mine every Copper (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-15. Expect about 60 nodes for these 49 points."] = "Добывайте по пути: Медная жила (1, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 50. Когда сумки заполнятся, переплавляйте в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-15. На эти 49 очков уйдет около 60 залежей.",
	-- ["Mine every Copper (1, orange), Poor Copper (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 60 nodes for these 49 points."] = "Добывайте по пути: Медная жила (1, оранжевый), бедная медная жила (1, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 50. Когда сумки заполнятся, переплавляйте в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-10. На эти 49 очков уйдет около 60 залежей.",
	-- ["Mine every Copper (1, orange), Poor Copper (1, orange, rare) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 60 nodes for these 49 points."] = "Добывайте по пути: Медная жила (1, оранжевый), Poor Copper (1, оранжевый, редкий) – и обходите точки маршрута, пока {skill:186} не достигнет 50. Когда сумки заполнятся, переплавьте руду в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-10. Рассчитывайте примерно на 60 месторождений для этих 49 очков.",
	-- ["Mine every Copper (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-15. Expect about 80 nodes for these 15 points."] = "Добывайте по пути: Медная жила (1, желтый) – и обходите точки маршрута, пока {skill:186} не достигнет 65. Когда сумки заполнятся, переплавляйте в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-15. На эти 15 очков уйдет около 80 залежей.",
	-- ["Mine every Copper (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 10-20."] = "Добывайте по пути: Медная жила (1, желтый) – и обходите точки маршрута, пока {skill:186} не достигнет 65. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 10-20.",
	-- ["Mine every Copper (1, yellow), Poor Copper (1, yellow, rare) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 80 nodes for these 15 points."] = "Добывайте по пути: Медная жила (1, желтый), Poor Copper (1, желтый, редкий) – и обходите точки маршрута, пока {skill:186} не достигнет 65. Когда сумки заполнятся, переплавьте руду в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-10. Рассчитывайте примерно на 80 месторождений для этих 15 очков.",
	-- ["Mine every Gold (155, green), Mithril (175, green), Truesilver (230, orange), Small Thorium (245, orange) node you pass and circle the waypoints until {skill:186} 275. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 45-55."] = "Добывайте по пути: Золотая жила (155, зеленый), мифриловые залежи (175, зеленый), залежи истинного серебра (230, оранжевый), малая ториевая жила (245, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 275. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 45-55.",
	-- ["Mine every Gold (155, green), Mithril (175, green), {object:147516} (230, orange), Truesilver (230, orange) node you pass and circle the waypoints until {skill:186} 245. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 43-50."] = "Добывайте по пути: Золотая жила (155, зеленый), мифриловые залежи (175, зеленый), {object:147516} (230, оранжевый), залежи истинного серебра (230, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 245. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 43-50.",
	-- ["Mine every Gold (155, green), Mithril (175, green), {object:147516} (230, orange), Truesilver (230, orange) node you pass and circle the waypoints until {skill:186} 245. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. {item:11099} smelts only at the {object:174824} in {area:1584} (8 ore a bar). Zone level 43-50. Expect about 40 nodes for these 15 points."] = "Промышляйте каждой жилой по пути (Золото (155, зеленый), Мифрил (175, зеленый), {object:147516} (230, оранжевый), Истинное серебро (230, оранжевый)) и обойдите точки до навыка {skill:186} 245. {item:11099} плавится только в {object:174824} в {area:1584} (8 руды на слиток). Уровень зоны 43-50. На эти 15 очков нужно около 40 жил.",
	-- ["Mine every Gold (155, green, rare), Mithril (175, green), Truesilver (230, orange), Small Thorium (245, orange) node you pass and circle the waypoints until {skill:186} 275. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. Quests here that need {skill:186}: Salve via {skill:186} (level 55, {npc:9528}; Alliance), Salve via {skill:186} (level 55, {npc:9529}; Horde). Zone level 48-55. Expect about 50 nodes for these 30 points."] = "Промышляйте каждой жилой по пути (Золото (155, зеленый, редкий), Мифрил (175, зеленый), Истинное серебро (230, оранжевый), Малая ториевая жила (245, оранжевый)) и обойдите точки до навыка {skill:186} 275. Задания здесь, для которых нужен {skill:186}: «Мазь через {skill:186}» (55 уровень, {npc:9528}; Альянс), «Мазь через {skill:186}» (55 уровень, {npc:9529}; Орда). Уровень зоны 48-55. На эти 30 очков нужно около 50 жил.",
	-- ["Mine every Gold (155, green, rare), Mithril (175, green), {object:147516} (230, orange), Truesilver (230, orange) node you pass and circle the waypoints until {skill:186} 245. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. {item:11099} smelts only at the {object:174824} in {area:1584} (8 ore a bar). Zone level 43-50. Expect about 40 nodes for these 15 points."] = "Добывайте каждую жилу по пути: золото (155, зеленая, редкая), мифрил (175, зеленая), {object:147516} (230, оранжевая), истинное серебро (230, оранжевая) – и обходите точки маршрута, пока {skill:186} не достигнет 245. Выплавка отсюда очков не дает (высокие рецепты выплавки сразу серые): выплавляйте для ремесла или продажи, или продавайте руду. {item:11099} выплавляется только у места {object:174824} ({area:1584}) (8 руды на слиток). Уровень зоны 43-50. Ожидайте около 40 жил на эти 15 очков.",
	-- ["Mine every Iron (125, green), Gold (155, orange), Mithril (175, orange) node you pass and circle the waypoints until {skill:186} 200. Smelt at a forge when your bags fill: {spell:3308} (orange to 170, grey at 185) gives points too. Zone level 35-45. Expect about 40 nodes for these 25 points."] = "Добывайте по пути: Залежи железа (125, зеленый), золотая жила (155, оранжевый), мифриловые залежи (175, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 200. Когда сумки заполнятся, переплавляйте в горне: {spell:3308} (оранжевый до 170, серый с 185) тоже дает очки. Уровень зоны: 35-45. На эти 25 очков уйдет около 40 залежей.",
	-- ["Mine every Iron (125, green), Gold (155, yellow), Mithril (175, yellow) node you pass and circle the waypoints until {skill:186} 230. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 35-45."] = "Добывайте по пути: Залежи железа (125, зеленый), золотая жила (155, желтый), мифриловые залежи (175, желтый) – и обходите точки маршрута, пока {skill:186} не достигнет 230. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 35-45.",
	-- ["Mine every Silver (75, green), Iron (125, yellow), Gold (155, orange) node you pass and circle the waypoints until {skill:186} 175. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 35-45."] = "Добывайте по пути: Серебряная жила (75, зеленый), залежи железа (125, желтый), золотая жила (155, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 175. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 35-45.",
	-- ["Mine every Tin (65, green), Lesser Bloodstone (75, green), Silver (75, green, rare), Iron (125, orange) node you pass and circle the waypoints until {skill:186} 155. Smelt at a forge when your bags fill: {spell:3307} (orange to 130, grey at 140) gives points too. Zone level 30-40. Expect about 50 nodes for these 30 points."] = "Добывайте по пути: Оловянная жила (65, зеленый), малый кровавый камень (75, зеленый), серебряная жила (75, зеленый, редкий), залежи железа (125, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 155. Когда сумки заполнятся, переплавляйте в горне: {spell:3307} (оранжевый до 130, серый с 140) тоже дает очки. Уровень зоны: 30-40. На эти 30 очков уйдет около 50 залежей.",
	-- ["Mine every Tin (65, green), Silver (75, green), Iron (125, orange) node you pass and circle the waypoints until {skill:186} 155. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 18-30."] = "Добывайте по пути: Оловянная жила (65, зеленый), серебряная жила (75, зеленый), залежи железа (125, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 155. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 18-30.",
	-- ["Mine every Truesilver (230, yellow), Small Thorium (245, yellow), Rich Thorium (275, orange) node you pass and circle the waypoints until {skill:186} 300. Smelting gives no points from here (the higher smelts are grey once learned): smelt to craft or sell, or sell the ore. Zone level 53-60. Expect about 30 nodes for these 25 points."] = "Добывайте каждую жилу по пути: истинное серебро (230, желтая), малая ториевая (245, желтая), богатая ториевая (275, оранжевая) – и обходите точки маршрута, пока {skill:186} не достигнет 300. Выплавка отсюда очков не дает (высокие рецепты выплавки сразу серые): выплавляйте для ремесла или продажи, или продавайте руду. Уровень зоны 53-60. Ожидайте около 30 жил на эти 25 очков.",
	-- ["Mine every {object:147516} (230, yellow), Truesilver (230, yellow), Small Thorium (245, yellow), Rich Thorium (275, orange) node you pass and circle the waypoints until {skill:186} 300. Smelt the ore at a forge when your bags fill: smelting also raises {skill:186}. Zone level 50-58."] = "Добывайте по пути: {object:147516} (230, желтый), залежи истинного серебра (230, желтый), малая ториевая жила (245, желтый), богатая ториевая жила (275, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 300. Когда сумки заполнятся, переплавьте руду в горне: выплавка тоже повышает {skill:186}. Уровень зоны: 50-58.",
	-- ["Mine every {object:656332} (1, orange), {object:656333} (1, orange) node you pass and circle the waypoints until {skill:186} 50. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 60 nodes for these 49 points."] = "Добывайте по пути: {object:656332} (1, оранжевый), {object:656333} (1, оранжевый) – и обходите точки маршрута, пока {skill:186} не достигнет 50. Когда сумки заполнятся, переплавьте руду в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-10. Рассчитывайте примерно на 60 месторождений для этих 49 очков.",
	-- ["Mine every {object:656332} (1, yellow), {object:656333} (1, yellow) node you pass and circle the waypoints until {skill:186} 65. Smelt at a forge when your bags fill: {spell:2657} (orange to 25, grey at 70) gives points too. Zone level 1-10. Expect about 80 nodes for these 15 points."] = "Добывайте по пути: {object:656332} (1, желтый), {object:656333} (1, желтый) – и обходите точки маршрута, пока {skill:186} не достигнет 65. Когда сумки заполнятся, переплавьте руду в горне: {spell:2657} (оранжевый до 25, серый с 70) тоже дает очки. Уровень зоны: 1-10. Рассчитывайте примерно на 80 месторождений для этих 15 очков.",
	-- ["Mithril & {object:147516}: {zone:1427} (230-245)"] = "Мифриловые залежи и {object:147516}: {zone:1427} (230-245)",
	-- ["Mithril, Iron"] = "Мифриловые залежи, залежи железа",
	-- ["Mithril, Small Thorium"] = "Мифрил, малая ториевая жила",
	-- ["Mithril, {object:147516}"] = "Мифрил, {object:147516}",
	-- ["Mithril: {zone:1418} (175-200)"] = "Мифрил: {zone:1418} (175-200)",
	-- ["Mithril: {zone:1418} (200-230) cont."] = "Мифрил: {zone:1418} (200-230), продолжение",
	-- ["Poor Copper"] = "Бедная медь",
	-- ["Poor Copper, Copper"] = "Бедная медь, медь",
	-- ["Rich Thorium"] = "Богатая ториевая жила",
	-- ["Rich Thorium, Small Thorium"] = "Богатая ториевая жила, малая ториевая жила",
	-- ["Rich Thorium, Truesilver"] = "Богатая ториевая жила, истинное серебро",
	-- ["Silver, Tin"] = "Серебряная жила, оловянная жила",
	-- ["Small Thorium & Rich Thorium: {zone:1423} (275-300)"] = "Малая и богатая ториевые жилы: {zone:1423} (275-300)",
	-- ["Small Thorium & Rich Thorium: {zone:1452} (275-300)"] = "Малая ториевая и богатая ториевая жилы: {zone:1452} (275-300)",
	-- ["Small Thorium, Rich Thorium"] = "Малая ториевая жила, богатая ториевая жила",
	-- ["Small Thorium, Truesilver"] = "Малая ториевая жила, истинное серебро",
	-- ["Small Thorium: {zone:1448} (245-275)"] = "Малая ториевая жила: {zone:1448} (245-275)",
	-- ["Tin"] = "Оловянная жила",
	-- ["Tin & Silver: {zone:1413} (65-125)"] = "Оловянная и серебряная жилы: {zone:1413} (65-125)",
	-- ["Tin & Silver: {zone:1433} (65-125)"] = "Оловянная и серебряная жилы: {zone:1433} (65-125)",
	-- ["Tin & Silver: {zone:1439} (65-125)"] = "Оловянная и серебряная жилы: {zone:1439} (65-125)",
	-- ["Tin, Copper"] = "Оловянная жила, медная жила",
	-- ["Tin, Silver"] = "Оловянная жила, серебряная жила",
	-- ["Tin: {zone:1424} (65-125)"] = "Оловянная жила: {zone:1424} (65-125)",
	-- ["Tin: {zone:1440} (65-125)"] = "Оловянная жила: {zone:1440} (65-125)",
	-- ["Truesilver & Small Thorium: {zone:1419} (245-275)"] = "Залежи истинного серебра и малая ториевая жила: {zone:1419} (245-275)",
	-- ["Truesilver, {object:147516}"] = "Залежи истинного серебра, {object:147516}",
	-- ["{object:147516}, Gold"] = "{object:147516}, золотая жила",
	-- ["{object:147516}, Rich Thorium"] = "{object:147516}, богатая ториевая жила",
	-- ["{object:656332} & {object:656333}: {zone:1438} (50-65) cont."] = "{object:656332} и {object:656333}: {zone:1438} (50-65), продолжение",
}
