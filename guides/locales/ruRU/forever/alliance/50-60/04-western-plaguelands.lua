-- Russian (ruRU): the guide forever/alliance/50-60/04-western-plaguelands (forever/alliance/50-60/04-western-plaguelands.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1452} Winterspring · {zone:1448} Felwood
	["Western & {zone:1423}, {zone:1452} & {zone:1448}"] = "",
	-- {zone:1452} Winterspring · {zone:1448} Felwood · {zone:2482} Mount Hyjal
	["Both Plaguelands in one Eastern Kingdoms sweep, then {zone:1452} and {zone:1448} before {zone:2482}."] = "",

	-- Step 1: Ironforge
	-- {npc:14724} Bubulo Acerbus · {npc:14723} Mistina Steelshield · {item:14047} Runecloth
	["{npc:14724} and {npc:14723} each take sixty Wool, sixty Silk and sixty Mageweave, then sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "",
	-- {npc:15187} Cenarion Emissary Jademoon · {npc:15191} Windcaller Proudhorn · {zone:1451} Silithus
	["{npc:15187}, by the flight master where you land: for {npc:15191} in {zone:1451}, on the last guide; keep it"] = "",
	-- {npc:13843} Lieutenant Rotimer · {npc:13841} Lieutenant Haggerdin · {area:3197} Chillwind Camp
	["{npc:13843}: for {npc:13841}, on the way to {area:3197}"] = "",
	-- {item:2592} Wool Cloth
	["{item:2592}, from your bags"] = "{item:2592}, из ваших сумок",
	-- {item:4306} Silk Cloth
	["{item:4306}, from your bags"] = "{item:4306}, из ваших сумок",
	-- {item:4338} Mageweave Cloth
	["{item:4338}, from your bags"] = "{item:4338}, из ваших сумок",
	-- {item:14047} Runecloth
	["{item:14047}, from your bags"] = "{item:14047}, из ваших сумок",

	-- Step 2: Laris Geardawdle
	-- {npc:9616} Laris Geardawdle · {object:32356} Hall of Explorers
	["{npc:9616}, {object:32356}: fallback if not turned in on 01-burning-steppes"] = "",
	-- {npc:9616} Laris Geardawdle
	["{npc:9616}' next task fills his jars in Un'Goro: skip it."] = "",

	-- Step 3: Tymor
	-- {npc:8507} Tymor · {object:32362} Mystic Ward
	["{npc:8507}, {object:32362}: fallback if not turned in on 01-burning-steppes"] = "",

	-- Step 4: Courier Hammerfall
	-- {npc:10877} Courier Hammerfall · {zone:1455} Ironforge · {npc:10838} Commander Ashlam Valorfist · {area:3197} Chillwind Camp
	["{npc:10877} walks the ring of {zone:1455} and sends you to {npc:10838} at {area:3197}."] = "",

	-- Step 5: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "Летите сюда: {area:271}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "Распорядитель полетов ({zone:1455})",

	-- Step 6: Orphan Matron Aria
	-- {area:271} Southshore · {area:279} Dalaran · {npc:34365} Orphan Matron Aria
	["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them."] = "",

	-- Step 7: Arille Azuregaze: A Taste of Home
	-- {item:274966} Silvermoon Shimmerwine · {npc:29049} Arille Azuregaze · {area:279} Dalaran · {area:3197} Chillwind Camp
	["Hand the {item:274966} to {npc:29049} beside the walls of {area:279} before riding north to {area:3197}."] = "",

	-- Step 8: Lieutenant Haggerdin
	-- {npc:13841} Lieutenant Haggerdin · {area:3197} Chillwind Camp
	["{npc:13841} camps beside the road north to {area:3197}."] = "",

	-- Step 9: Chillwind Camp: Clear the Way
	-- {npc:10838} Commander Ashlam Valorfist · {quest:5092} Clear the Way
	["{npc:10838} stands in the middle of the camp. His {quest:5092} opens the camp's chain."] = "",

	-- Step 10: Sorrow Hill: Clear the Way
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul
	["Skeletal Flayers and Slavering Ghouls (50) roam the fields just north of the camp.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled."] = "",

	-- Step 11: Chillwind Camp: the cauldrons
	-- {area:3197} Chillwind Camp
	["{area:3197}: the cauldrons"] = "",
	-- {npc:11053} High Priestess MacDonnell
	["Back to the camp: Valorfist, then {npc:11053} beside him."] = "",
	-- {area:199} Felstone Field
	["{area:199}'s cauldron, next on this loop"] = "",

	-- Step 12: Chillwind Camp
	["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "Чистое Сердце, Дума, Доблестный Кулак и Макдоннел стоят в центре лагеря, у распорядителя полетов.",
	-- {npc:11616} Nathaniel Dumah · {area:2277} Plaguewood
	-- was: ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: термиты будут позже, здесь: {area:2627}"
	["{npc:11616}: the termites come later, in the {area:2277}"] = "",
	-- {npc:10838} Commander Ashlam Valorfist · {area:199} Felstone Field
	["{npc:10838}: the watchtowers stand around Andorhal, on the way to {area:199}"] = "",

	-- Step 13: Argent Officer Pureheart
	-- {quest:5401} Argent Dawn Commission
	["No {quest:5401} yet? Pureheart gives you one here. Wear it in a trinket slot: the Scourge drop Scourgestones only while it is worn."] = "",

	-- Step 14: The Andorhal watchtowers
	["The Andorhal watchtowers"] = "Сторожевые башни Андорала",
	-- {item:12815} Beacon Torch · {area:199} Felstone Field · {npc:7572} Fallen Hero of the Horde
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "Используйте {item:12815} у подножия каждой из четырех сторожевых башен по краю Андорала, к северу от лагеря.\nОсторожно: скелеты-вожди и мясные големы (57, элита) ходят по улицам Андорала, а {npc:7572} (59, элита) бродит между Андоралом и Северным Кряжем: держитесь башен на краю города и пропускайте их."
	["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp, on the way to {area:199}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "Отметьте предметом {item:12815}: {npc:10902}",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "Отметьте предметом {item:12815}: {npc:10903}",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "Отметьте предметом {item:12815}: {npc:10904}",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "Отметьте предметом {item:12815}: {npc:10905}",

	-- Step 15: Felstone Field cauldron
	-- {area:199} Felstone Field
	["{area:199} cauldron"] = "Котел: {area:199}",
	-- {area:199} Felstone Field · {npc:11075} Cauldron Lord Bilemaw · {npc:10778} Janice Felstone · {zone:1453} Stormwind
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["West of Andorhal to {area:199}: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54).\n{npc:10778}'s ghost wanders by the farmhouse at the field's edge, upstairs; her parcel lies inside the house: take it for {zone:1453}, at the end of this guide."] = "",
	-- {npc:10778} Janice Felstone
	["{npc:10778}, upstairs in the farmhouse"] = "",
	-- {object:175894} Janice's Parcel
	["{object:175894}, inside"] = "{object:175894}, внутри",
	-- {zone:1453} Stormwind
	["For {zone:1453}: keep it"] = "Для города {zone:1453}: сохраните задание",

	-- Step 16: Chillwind Camp
	-- {area:3197} Chillwind Camp
	["Back to {area:3197}."] = "",
	-- {area:200} Dalson's Tears
	["The cauldron is at {area:200}"] = "",

	-- Step 17: Commander Ashlam Valorfist: Alas, Andorhal
	-- {quest:211} Alas, Andorhal · {npc:1852} Araj the Summoner
	-- plural, as words: Spectral Attendants = {npc:11873} Spectral Attendant
	["{quest:211} is a group quest: {npc:1852} is a level 61 elite surrounded by level 60 Spectral Attendants in the center of Andorhal. Skip it if you are alone."] = "",

	-- Step 18: Sorrow Hill: kill these as you meet them
	-- {area:197} Sorrow Hill
	["{area:197}: kill these as you meet them"] = "{area:197}: убивайте их по пути",
	-- {item:12846} Argent Dawn Commission · {npc:10411} Eye of Naxxramas
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {item:12846} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Скелеты-живодеры и слюнявые вурдалаки бродят по полям к северу от лагеря; вся Плеть здесь роняет камни Плети, пока на вас {item:12846} (сначала наденьте его как аксессуар).\nОсторожно: эта нежить замечает вас издалека, а другая нежить рядом вступает в бой, когда вы атакуете одного.\nОсторожно: {npc:10411} (3 места появления, возрождение 15 мин) невидимо вне боя и призывает горгулий Крыла Скалы, как только начинается бой.",
	["Scourgestones drop only while you wear it"] = "",
	-- {item:12840} Minion's Scourgestone · {object:92525} Argent Dawn
	["{item:12840} (optional {object:92525} rep while wearing the Commission)"] = "",

	-- Step 19: Marlene Redpath
	-- {area:3197} Chillwind Camp · {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {quest:5142} Little Pamela · {area:2262} Darrowshire
	["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the ghost in {area:2262}, the next stop."] = "",
	-- {npc:10927} Marlene Redpath · {area:2262} Darrowshire
	["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: сохраните для места {area:2262}",

	-- Step 20: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "В зону {zone:1423}",
	-- {zone:1422} Western Plaguelands
	["Follow the southern road east out of the {zone:1422}."] = "",

	-- Step 21: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2262} Darrowshire
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt
	["Stop at {npc:1855}'s hut just north of the river crossing and take his three hunts: clear his Plaguehound Runts along the southern road on the way to {area:2262}."] = "",

	-- Step 22: Western Eastern Plaguelands: Plaguehound Runts
	-- {zone:1423} Eastern Plaguelands
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt
	["Western {zone:1423}: Plaguehound Runts"] = "",
	-- {area:2262} Darrowshire
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt
	["Kill the Plaguehound Runts (53-54) along the southern road as you ride east to {area:2262}."] = "",

	-- Step 23: Pamela Redpath
	-- {npc:10926} Pamela Redpath · {area:2262} Darrowshire
	["{npc:10926}'s ghost plays by the ruined house at the south end of {area:2262}."] = "",

	-- Step 24: Pamela Redpath's doll
	-- {npc:10926} Pamela Redpath
	["{npc:10926}'s doll"] = "Кукла {npc:10926}",
	-- {area:2262} Darrowshire
	["The three doll pieces are in the ruined houses of {area:2262}. Picking one up can call out ghosts."] = "",
	-- {item:12886} Pamela's Doll's Head
	["{item:12886}; inside"] = "",
	-- {item:12888} Pamela's Doll's Right Side
	["{item:12888}; inside"] = "",

	-- Step 25: Pamela Redpath
	-- {quest:5152} Auntie Marlene · {zone:1422} Western Plaguelands
	["{quest:5152}, back in the {zone:1422}: keep it"] = "",
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["{npc:11063} at {area:2268}, on this guide's second ride east: keep it"] = "",

	-- Step 26: Marlene Redpath
	-- {npc:10927} Marlene Redpath · {npc:10936} Joseph Redpath
	["Ride back west along the road to {npc:10927}'s farmhouse; {npc:10936}'s monument is just north of it."] = "",
	["Upstairs"] = "Наверху",
	-- {npc:10667} Chromie
	["{npc:10667} in Andorhal, later on this loop: keep it"] = "",
	-- {item:12894} Joseph's Wedding Ring
	["{item:12894}, at the monument"] = "{item:12894} – у памятника",

	-- Step 27: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt · {npc:10927} Marlene Redpath
	["{npc:10739} stands by the farm at the {area:202}, north of {npc:10927}."] = "",
	["Inside"] = "Внутри",

	-- Step 28: Writhing Haunt: kill these as you meet them
	-- {area:202} Writhing Haunt
	["{area:202}: kill these as you meet them"] = "{area:202}: убивайте их по пути",
	-- {item:12841} Invader's Scourgestone · {item:12846} Argent Dawn Commission
	-- was: ["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}: убивайте, надев {item:12846}"
	["{item:12841}: wear the {item:12846} while you kill (optional)"] = "",

	-- Step 30: Diseased Grizzlies
	["Diseased Grizzlies"] = "Болезненные гризли",
	-- {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["The Diseased Grizzlies (55-56) roam the woods around the {area:202}, east and north of {npc:10739}."] = "",

	-- Step 31: Mulgris Deepriver
	-- {quest:4986} Glyphed Oaken Branch · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus
	["{quest:4986}: for {npc:4217} on this guide's {zone:1457} stop: keep it"] = "",

	-- Step 32: Kirsta Deepshadow
	-- {area:200} Dalson's Tears · {npc:11610} Kirsta Deepshadow
	["Ride north past {area:200} to Northridge Lumber Mill: {npc:11610} hides at the southern edge of the camp."] = "",

	-- Step 33: The Scarlet Crusade
	["The Scarlet Crusade"] = "Алый орден",
	-- {npc:11610} Kirsta Deepshadow · {npc:10996} Fallen Hero
	-- plural, as words: Scarlet Medics = {npc:10605} Scarlet Medic · Scarlet Avengers = {npc:4493} Scarlet Avenger
	["Work the southern camp and road south of {npc:11610} for Scarlet Medics (52-54), Hunters (52-53), Knights (54-55) and Mages (55-56); watch for Scarlet Avengers (56-57) and the {npc:10996} (58-60, elite) patrolling the western road."] = "",

	-- Step 34: Kirsta Deepshadow
	-- {quest:6004} Unfinished Business · {zone:1423} Eastern Plaguelands
	["Hold {quest:6004} part 2 (Radley and Durgen, level 56-57) until after the {zone:1423}, when you return to Northridge at 56+."] = "",
	-- {zone:1423} Eastern Plaguelands
	["Worked after {zone:1423} at 56+: keep it"] = "",

	-- Step 35: Chromie
	-- {area:200} Dalson's Tears · {item:12894} Joseph's Wedding Ring · {npc:10667} Chromie · {quest:5154} The Annals of Darrowshire
	["Ride south-west past {area:200} to the west side of Andorhal, upstairs in the ruined inn, to hand {item:12894} to {npc:10667} and take {quest:5154}."] = "",

	-- Step 36: Andorhal
	["Andorhal"] = "Андорал",
	-- {quest:5154} The Annals of Darrowshire · {npc:10996} Fallen Hero · {npc:1852} Araj the Summoner
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	["{quest:5154} is one of the musty tomes in the town hall: enter from the south side to avoid the {npc:10996} (58-60, elite) patrolling outside the northern door.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets, and {npc:1852} (61, elite) stands in the middle of town: stay to the western side and let them pass."] = "",

	-- Step 37: Chromie: The Annals of Darrowshire
	-- {npc:10667} Chromie · {area:200} Dalson's Tears
	["Return to {npc:10667} upstairs in the ruined inn, then ride north-east to {area:200} at 55+."] = "",
	-- {quest:5210} Brother Carlin · {area:2268} Light's Hope Chapel
	["{quest:5210}, at {area:2268}: keep it"] = "{quest:5210} ({area:2268}): сохраните задание",

	-- Step 38: Dalson's Tears
	-- {area:200} Dalson's Tears · {object:177289} Scourge Cauldron · {quest:5058} Mrs. Dalson's Diary · {npc:10836} Farmer Dalson
	["Ride north-east to {area:200}: clear the {object:177289} south-west of the farmhouse first; {quest:5058} lies in the barn, a wandering skeleton carries the outhouse key, and {npc:10836} (56) waits in the outhouse with the cabinet key."] = "",
	-- {object:175924} Locked Cabinet
	["{object:175924}, in the farmhouse; inside"] = "{object:175924} – в доме; внутри",

	-- Step 39: Argent Officer Pureheart
	-- {area:3197} Chillwind Camp
	["Ride back south to {area:3197}."] = "",

	-- Step 41: Chillwind Camp
	-- {area:3197} Chillwind Camp · {area:202} Writhing Haunt · {npc:11056} Alchemist Arbington · {quest:5537} Skeletal Fragments
	["Ride south to {area:3197}: pick up the {area:202} cauldron and {npc:11056}'s {quest:5537} before clearing Andorhal and the {area:202} in one pass."] = "",
	-- {npc:10838} Commander Ashlam Valorfist
	["{npc:10838} (from level 55)"] = "",
	["The skeletons at the south edge of Andorhal on your way north"] = "",

	-- Step 42: Andorhal: Skeletal Fragments
	-- {quest:5537} Skeletal Fragments
	["Andorhal: {quest:5537}"] = "",
	-- {npc:1852} Araj the Summoner · {quest:5537} Skeletal Fragments
	["Work the southern outer edge of Andorhal along this loop (well south of {npc:1852} and the town-center elites): every skeleton here drops {quest:5537}."] = "",
	-- {quest:5537} Skeletal Fragments · {npc:1852} Araj the Summoner
	["{quest:5537}, southern outer edge away from {npc:1852}"] = "",

	-- Step 43: Chromie: Counting Out Time
	-- {quest:4972} Counting Out Time
	["West side of Andorhal, upstairs in the ruined inn: take {quest:4972} for the grain silos on the north side of town."] = "",
	-- {quest:4972} Counting Out Time
	["{quest:4972}: grain silos on the north side of Andorhal"] = "",

	-- Step 44: Araj the Summoner
	-- {npc:1852} Araj the Summoner
	-- plural, as words: Spectral Attendants = {npc:11873} Spectral Attendant
	["{npc:1852} is a level 61 elite with level 60 Spectral Attendants in the center of Andorhal: fight him with a group and loot his phylactery."] = "",

	-- Step 45: Andorhal's grain silos
	["Andorhal's grain silos"] = "Зернохранилища Андорала",
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "Используйте {item:12627} у каждого зернохранилища в северной части города, чтобы выманить временных паразитов ({npc:10717}), одно хранилище за другим.\nОсторожно: временные паразиты 55-57 уровня: выманивайте их по одному хранилищу, подальше от скелетов-полководцев ({npc:1788}) и плотоглотов ({npc:1805}) (57, элита) на улицах."
	["Stand by each grain silo on the north side of town to draw out Temporal Parasites (55-57), one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "",

	-- Step 46: Chromie: Attuned Dampener watches
	-- {npc:10667} Chromie · {item:12650} Attuned Dampener
	["{npc:10667}: {item:12650} watches"] = "",

	-- Step 47: Andorhal: Attuned Dampener watches
	-- {item:12650} Attuned Dampener
	["Andorhal: {item:12650} watches"] = "",
	["Small lockboxes lie in the rubble all over Andorhal; each holds a watch.\nCareful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth."] = "",

	-- Step 48: Chromie: Counting Out Time hand-in
	-- {npc:10667} Chromie · {quest:4972} Counting Out Time
	["{npc:10667}: {quest:4972} hand-in"] = "",

	-- Step 49: Writhing Haunt cauldron
	-- {area:202} Writhing Haunt
	["{area:202} cauldron"] = "Котел: {area:202}",
	-- {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Ride south-east to the {area:202} cauldron beside {npc:10739}' farm for {npc:11076} (56)."] = "",

	-- Step 50: Chillwind Camp: Writhing Haunt hand-in
	-- {area:3197} Chillwind Camp · {area:202} Writhing Haunt
	["{area:3197}: {area:202} hand-in"] = "",
	-- {area:3197} Chillwind Camp · {area:202} Writhing Haunt · {quest:5537} Skeletal Fragments · {zone:1423} Eastern Plaguelands · {area:201} Gahrron's Withering · {npc:11078} Cauldron Lord Soulwrath
	["Quick stop back at {area:3197} to hand in {area:202} and {quest:5537} before heading east into the {zone:1423}. {area:201} ({npc:11078}, level 58) is optional."] = "",
	-- {npc:11078} Cauldron Lord Soulwrath
	["Optional: {npc:11078} is level 58"] = "",
	-- {quest:5538} Mold Rhymes With... · {npc:5411} Krinkle Goodsteel · {area:976} Gadgetzan
	["{quest:5538}: for {npc:5411} in {area:976} on this guide's Kalimdor sweep"] = "",

	-- Step 51: Commander Ashlam Valorfist: Alas, Andorhal hand-in
	-- {npc:10838} Commander Ashlam Valorfist · {quest:211} Alas, Andorhal
	["{npc:10838}: {quest:211} hand-in"] = "",

	-- Step 52: Eastern Plaguelands: Plaguebats
	-- {zone:1423} Eastern Plaguelands
	-- plural, as words: Plaguebats = {npc:8600} Plaguebat
	["{zone:1423}: Plaguebats"] = "",
	-- {zone:1423} Eastern Plaguelands · {area:2268} Light's Hope Chapel
	-- plural, as words: Plaguebats = {npc:8600} Plaguebat · Gargantuan Plaguebats = {npc:272342} Gargantuan Plaguebat
	["Ride east along the southern road across the {zone:1423} to {area:2268}: Plaguebats fly beside the road.\nCareful: Gargantuan Plaguebats (60) fly among the smaller bats near the western border: take the Plaguebats of your level."] = "",

	-- Step 53: Light's Hope Chapel
	-- {npc:11063} Carlin Redpath · {quest:5211} Defenders of Darrowshire · {area:2623} Infectis Scar · {area:2624} Blackwood Lake
	["{npc:11063}: {quest:5211}, free 15 spirits from ghouls around {area:2623} and {area:2624}"] = "",
	-- {npc:11038} Caretaker Alen · {quest:6021} Zaeldarr the Outcast · {area:2261} Undercroft · {area:2262} Darrowshire
	["{npc:11038}: {quest:6021} (54-55), in the {area:2261} south-west of {area:2262}"] = "",

	-- Step 54: Carlin Redpath: Heroes of Darrowshire
	-- {area:190} Hearthglen · {item:12955} Redpath's Shield · {area:201} Gahrron's Withering
	-- plural, as words: Haunting Visions = {npc:4472} Haunting Vision
	["The libram is inside {area:190} among elite Scarlet guards, and {item:12955} among Haunting Visions at {area:201}: a group quest."] = "",

	-- Step 55: Villains and Defenders of Darrowshire
	-- {quest:5211} Defenders of Darrowshire
	["Villains and {quest:5211}"] = "",
	-- {area:2623} Infectis Scar · {area:2624} Blackwood Lake · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Darrowshire Spirits = {npc:11064} Darrowshire Spirit · Cannibal Ghouls = {npc:8530} Cannibal Ghoul · Gibbering Ghouls = {npc:8531} Gibbering Ghoul · Diseased Flayers = {npc:8532} Diseased Flayer
	["West into the middle of the zone: Marduk's sword lies in the {area:2623} and Horgus' skull at {area:2624}, north of it, each where ghosts fight; grown Plaguehounds hunt the plains between. Talk to the Darrowshire Spirits that rise when you slay Cannibal Ghouls, Gibbering Ghouls and Diseased Flayers around the Scar and {area:2624} (stay clear of {area:2264}'s higher-level Scourge)."] = "",
	-- {item:12956} Skull of Horgus
	["{item:12956}; underwater"] = "",

	-- Step 56: Zaeldarr the Outcast
	-- {area:2261} Undercroft · {area:2262} Darrowshire · {quest:6021} Zaeldarr the Outcast
	["Ride south-west to the {area:2261}, south-west of {area:2262}: {quest:6021} (54-55) waits inside the crypt."] = "",
	-- {item:15785} Zaeldarr's Head
	["{item:15785}; below ground"] = "{item:15785}; под землей",

	-- Step 57: Light's Hope Chapel
	-- {npc:11063} Carlin Redpath · {npc:11038} Caretaker Alen
	["Back east to {npc:11063} and {npc:11038} at the chapel."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}, by the graves south of the chapel: {npc:11140} is in {area:2627}, ahead on this ride"] = "",

	-- Step 58: Aurora Skycaller
	-- {area:2276} Quel'Lithien Lodge · {area:2277} Plaguewood
	["Ride north-west to {area:2276}, at the edge of the {area:2277}."] = "Езжайте на северо-запад: {area:2276}, на краю зоны {area:2277}.",

	-- Step 59: Plaguewood: Termites and Carrion Worms
	-- {area:2277} Plaguewood
	["{area:2277}: Termites and Carrion Worms"] = "",
	-- {area:2277} Plaguewood · {object:177491} Termite Barrel
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound
	["Ride west into the {area:2277} for Dumah's termite mounds and any last Carrion Worm meat; save the level 57-58 Frenzied Plaguehounds until right after your {object:177491} hand-ins at 56+."] = "",

	-- Step 60: Egan
	-- {area:2627} Terrordale · {npc:11038} Caretaker Alen · {npc:11140} Egan · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	["Continue west into {area:2627} to hand {npc:11038}'s note to {npc:11140}.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "",
	-- {npc:11140} Egan · {area:2627} Terrordale · {npc:16117} Plagued Swine
	["Augustus's errand beside {npc:11140} sends you into {area:2627}'s ruined inn among level 60 {npc:16117} for little experience: skip it."] = "",

	-- Step 61: Tirion Fordring: Bats and Carrion Worms
	-- {npc:1855} Tirion Fordring
	["{npc:1855}: Bats and Carrion Worms"] = "",
	-- {area:2627} Terrordale · {area:2626} Terrorweb Tunnel · {npc:16184} Nerubian Overseer · {npc:1855} Tirion Fordring · {quest:5543} Blood Tinged Skies · {quest:5544} Carrion Grubbage · {object:177491} Termite Barrel
	["Cross south-west from {area:2627} past the {area:2626} — watch for the level 60 elite {npc:16184} patrolling the {area:2626} mouth — to {npc:1855}'s hut to turn in {quest:5543} and {quest:5544} before clearing Dumah's {object:177491} at Chillwind and Northridge."] = "",

	-- Step 62: Chillwind Camp: Termite Barrel
	-- {zone:1422} Western Plaguelands · {area:3197} Chillwind Camp · {object:177491} Termite Barrel
	["Cross back into {zone:1422} to {area:3197} to pick up Dumah's {object:177491} for Northridge Lumber Mill."] = "",
	-- {quest:5903} A Plague Upon Thee
	["{quest:5903}: place the termite barrel at Northridge Lumber Mill"] = "",

	-- Step 63: Northridge Lumber Mill: Termite Barrel
	-- {area:3422} Lumber Mill · {object:177491} Termite Barrel
	["Northridge {area:3422}: {object:177491}"] = "",
	["Ride north to the center of Northridge Lumber Mill and set Dumah's termite barrel down."] = "",

	-- Step 64: Chillwind Camp: A Plague Upon Thee
	-- {area:3197} Chillwind Camp · {npc:11611} Cavalier Durgen
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound
	["Hand Dumah's last turn-in back at {area:3197} (pushing you past 56 before the Frenzied Plaguehounds, Mercutio and {npc:11611})."] = "",

	-- Step 65: Plaguewood: Frenzied Plaguehounds
	-- {area:2277} Plaguewood
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound
	["{area:2277}: Frenzied Plaguehounds"] = "",
	-- {zone:1423} Eastern Plaguelands · {area:2277} Plaguewood · {npc:1855} Tirion Fordring
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound
	["Cross east into the {zone:1423} and up to the {area:2277} (now at 56+) for {npc:1855}'s five Frenzied Plaguehounds.\nCareful: The Frenzied Plaguehounds are level 57-58, so pulling more than one is dangerous."] = "",

	-- Step 66: Tirion Fordring
	-- {npc:1855} Tirion Fordring
	["Ride south-west to {npc:1855}'s hut."] = "",

	-- Step 68: Tirion Fordring
	["Listen to his story"] = "Выслушайте его историю",
	-- {quest:5781} Of Forgotten Memories · {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft
	["{quest:5781}: {npc:11886} (57) in the {area:2261}"] = "",

	-- Step 69: Undercroft
	-- {area:2261} Undercroft · {npc:11886} Mercutio Filthgorger
	["Cross the river south-east to the {area:2261}, the crypt in the south-west of the zone. Click the loose dirt mound to summon {npc:11886} (57) and his four non-elite adds.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot: clear the ghouls nearby first and pull carefully."] = "",
	-- {item:14613} Taelan's Hammer · {npc:11886} Mercutio Filthgorger
	["{item:14613}, from {npc:11886}"] = "",

	-- Step 70: Tirion Fordring
	-- {quest:5845} Of Lost Honor · {area:2277} Plaguewood
	["{quest:5845}: the symbol lies underwater in the lake south of the {area:2277}"] = "",

	-- Step 71: Eastern Plaguelands
	-- {area:2277} Plaguewood · {area:2268} Light's Hope Chapel
	["Ride to the lake south of the {area:2277}, north-west of {area:2268}."] = "",
	-- {quest:5845} Of Lost Honor
	["The lake for {quest:5845}"] = "Озеро для {quest:5845}",

	-- Step 72: Of Lost Honor
	["Underwater"] = "Под водой",

	-- Step 73: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {zone:1422} Western Plaguelands
	["West across the zone to {npc:1855}'s hut on the way back to the {zone:1422}."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow · {area:3197} Chillwind Camp
	["{quest:5846}: {npc:11936} stands at {area:2298}, south of Andorhal on the way back to {area:3197}"] = "",

	-- Step 74: Radley and Durgen
	["Radley and Durgen"] = "Рэдли и Дурген",
	-- {zone:1422} Western Plaguelands · {npc:11613} Huntsman Radley · {npc:11610} Kirsta Deepshadow · {npc:11611} Cavalier Durgen · {area:190} Hearthglen
	["Cross back into the {zone:1422} and ride north-west to Northridge Lumber Mill (now at 56+): {npc:11613} (56) walks the camp east of {npc:11610} and {npc:11611} (57) guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "",

	-- Step 75: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow
	["{npc:11610} hides at the lumber camp's edge."] = "{npc:11610} прячется на краю лесопилки.",

	-- Step 76: Hearthglen overlook
	-- {area:190} Hearthglen
	["{area:190} overlook"] = "Обзорная точка: {area:190}",
	-- {area:190} Hearthglen
	["Climb the hill west of {area:190} to look down on the town.\nCareful: Sentinels posted at the gate can detect stealthed players. Additional sentinels are found within the town, and an elite walks a patrol route nearby."] = "Поднимитесь на холм западнее {area:190}, чтобы посмотреть на город сверху.\nОсторожно: часовые у ворот могут обнаруживать игроков в скрытности. Внутри города есть дополнительные часовые, а рядом по маршруту патрулирует элитный.",

	-- Step 78: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {npc:11078} Cauldron Lord Soulwrath · {area:2298} Caer Darrow
	["Optional: {area:201} lies south-east of Northridge. {npc:11078} is level 58 and hits hard solo at 56 — clear him if you are 57+ or with a partner, or skip straight to {area:2298}."] = "",
	-- {npc:11053} High Priestess MacDonnell · {area:3197} Chillwind Camp
	["For {npc:11053} at {area:3197}, next"] = "",

	-- Step 79: Davil's Libram
	-- {item:12954} Davil's Libram · {area:190} Hearthglen · {npc:1839} Scarlet High Clerist
	-- plural, as words: Scarlet Paladins = {npc:1834} Scarlet Paladin
	["Careful: Scarlet Paladins (55-56) and priests guard {item:12954} inside {area:190}'s town hall. They are elite, and a {npc:1839} (63, elite) stands near the book. Go in with your group; stay out of the Clerist's reach."] = "Осторожно: паладины (55-56) и жрецы Алого ордена охраняют {item:12954} внутри ратуши {area:190}. Они элитные, а рядом с книгой стоит {npc:1839} (63, элитный). Идите с группой; держитесь вне досягаемости Клерикиста.",
	-- {item:12954} Davil's Libram
	["{item:12954}; inside"] = "{item:12954}; внутри",

	-- Step 80: Redpath's Shield
	-- {area:201} Gahrron's Withering
	["The shield lies east of the barn at {area:201}. Take your group around the barn to reach it."] = "",

	-- Step 81: Carlin Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["Back to {npc:11063} at {area:2268} with your group."] = "",

	-- Step 82: Artist Renfray
	-- {area:2298} Caer Darrow · {area:2297} Darrowmere Lake · {npc:11936} Artist Renfray
	["Ride south to {area:2298}, the island in {area:2297}: {npc:11936} stands outside the ruins."] = "",

	-- Step 83: Western Plaguelands
	-- {area:2298} Caer Darrow · {area:3197} Chillwind Camp
	["Ride west from {area:2298} to {area:3197}."] = "",

	-- Step 84: Chillwind Camp: Gahrron's Withering hand-in
	-- {area:3197} Chillwind Camp · {area:201} Gahrron's Withering
	["{area:3197}: {area:201} hand-in"] = "",

	-- Step 85: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "",
	-- {area:3197} Chillwind Camp
	["{area:3197} flight master"] = "Распорядитель полетов: {area:3197}",

	-- Step 86: Stormwind
	-- {npc:10778} Janice Felstone · {npc:10782} Royal Factor Bathrilor · {object:2096} Trade District · {npc:3520} Ol' Emma · {npc:14722} Clavicus Knavingham · {item:14047} Runecloth
	["{npc:10778}'s parcel goes to {npc:10782} in the {object:2096}, then {npc:3520} takes her own errand on the canals. {npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "",
	-- {npc:3520} Ol' Emma
	["{npc:3520}, who walks the canals"] = "{npc:3520} – ходит вдоль каналов",
	-- {npc:10778} Janice Felstone · {zone:1422} Western Plaguelands
	["Emma's charm goes back to {npc:10778} in the {zone:1422}, behind you now: skip it."] = "",
	-- {npc:14722} Clavicus Knavingham · {object:2096} Trade District
	["{npc:14722}, in the {object:2096}"] = "{npc:14722} – здесь: {object:2096}",

	-- Step 87: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "Летите сюда: {area:150}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Распорядитель полетов: {zone:1453}",

	-- Step 88: Boat to Theramore
	-- {zone:1452} Winterspring · {zone:1448} Felwood · {zone:2482} Mount Hyjal
	["Take the boat to Theramore to finish your level 55-57 Un'Goro, {zone:1452} and {zone:1448} quests before {zone:2482}."] = "",

	-- Step 89: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Летите сюда: {area:976}",
	-- {area:976} Gadgetzan · {quest:4005} Aquementas
	["Fly south from Theramore to {area:976} for {quest:4005} and Un'Goro's level 55-56 finishes."] = "",

	-- Step 90: Gadgetzan: Pawn Captures Queen
	-- {area:976} Gadgetzan · {quest:4507} Pawn Captures Queen · {npc:5594} Alchemist Pestlezugg · {npc:10041} Gorishi Hive Queen · {npc:5411} Krinkle Goodsteel
	["Before riding out from {area:976}, grab {quest:4507} from {npc:5594} inside town for the {npc:10041} (level 56) in southern Un'Goro, and hand Arbington's note to {npc:5411}."] = "",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, внутри",

	-- Step 91: Krinkle Goodsteel: Mold Rhymes With...
	-- {npc:5411} Krinkle Goodsteel · {area:976} Gadgetzan
	["{npc:5411}, in {area:976}"] = "",

	-- Step 92: Aquementas
	-- {area:976} Gadgetzan · {quest:4005} Aquementas
	["Ride south-east from {area:976} to the stone circle in the desert to summon {quest:4005} (54)."] = "",

	-- Step 93: The Bait for Lar'korwi
	-- {zone:1446} Tanaris · {zone:1449} Un'Goro Crater · {npc:9684} Lar'korwi
	["Ride west from {zone:1446} down the ramp into {zone:1449} and north to {npc:9684}'s lair (56) in the eastern jungle to draw him out and claim his head."] = "",

	-- Step 94: The Mighty U'cha
	-- {area:1943} Ironstone Plateau · {npc:9622} U'cha · {npc:9619} Torwa Pathfinder
	["Ride north-west to {area:1943}'s deepest cave for {npc:9622} (55), then hand his pelt to {npc:9619} by the ramp."] = "",
	["Below ground"] = "Под землей",

	-- Step 96: Slithering Scar: Pawn Captures Queen
	-- {area:540} Slithering Scar · {npc:10041} Gorishi Hive Queen
	["Ride south-west into the {area:540} hive to the crystal chamber: triggering the lure beside the crystal calls out waves of Gorishi guards before the {npc:10041} (56) appears."] = "",
	-- {item:11833} Gorishi Queen Lure
	["{item:11833}, at the crystal"] = "",

	-- Step 97: Marshal's Refuge: Linken's Adventure
	-- {area:541} Marshal's Refuge · {quest:4005} Aquementas · {npc:9117} J.D. Collie · {npc:8737} Linken
	["Ride north-west to {area:541} and hand in {quest:4005} to {npc:9117} in the cave behind {npc:8737}."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, под землей",

	-- Step 99: Fly to Gadgetzan: Pawn Captures Queen
	-- {area:976} Gadgetzan · {quest:4507} Pawn Captures Queen
	["Fly to {area:976}: {quest:4507}"] = "",
	-- {area:976} Gadgetzan · {item:11835} Gorishi Queen Brain · {area:2255} Everlook
	["Hop east to {area:976} to turn in the {item:11835} before flying north to {area:2255}."] = "",

	-- Step 100: Gadgetzan: Calm Before the Storm
	-- {quest:4508} Calm Before the Storm · {npc:7740} Gracina Spiritmight · {zone:1457} Darnassus
	["{quest:4508}: for {npc:7740} in {zone:1457} on 06-silithus, keep it"] = "",

	-- Step 101: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Летите сюда: {area:2255}",
	-- {area:2255} Everlook · {zone:1452} Winterspring · {zone:1448} Felwood · {zone:2482} Mount Hyjal
	["Fly north to {area:2255} in {zone:1452} for the level 55-57 {zone:1452} and {zone:1448} quests before entering {zone:2482} at 57+."] = "",

	-- Step 102: Felnok Steelspring
	-- {quest:4808} Felnok Steelspring · {quest:4809} Chillwind Horns · {area:2255} Everlook
	-- plural, as words: Chillwind Chimaeras = {npc:7448} Chillwind Chimaera
	["Hand Tinkee's letter to {quest:4808} and pick up {quest:4809} — the Chillwind Chimaeras around {area:2255} carry them."] = "",

	-- Step 104: Everlook: Shroud of the Winter Wilds
	-- {npc:11118} Innkeeper Vizzie · {area:2255} Everlook · {zone:2482} Mount Hyjal · {quest:92859} Shroud of the Winter Wilds · {npc:11188} Evie Whirlbrew
	["Bind your Hearthstone at {npc:11118} for the {area:2255} and {zone:2482} sweeps ahead, and take {quest:92859} from {npc:11188} before heading east and south."] = "",

	-- Step 105: Chillwind Horns and Chimaera Fur
	-- {quest:4809} Chillwind Horns
	["{quest:4809} and Chimaera Fur"] = "",
	-- {area:2255} Everlook · {npc:10468} Felnok Steelspring · {npc:11188} Evie Whirlbrew · {item:281241} Chillwind Chimaera Fur
	-- plural, as words: Chillwind Chimaeras = {npc:7448} Chillwind Chimaera · Uncracked Chillwind Horns = {item:12444} Uncracked Chillwind Horn
	["Kill Chillwind Chimaeras around {area:2255} for {npc:10468}'s eight Uncracked Chillwind Horns and {npc:11188}'s five {item:281241}."] = "",

	-- Step 106: Pristine Yeti Horns
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Pristine Yeti Horns"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn · Ice Thistle Matriarchs = {npc:7459} Ice Thistle Matriarch
	["Loot two Pristine Yeti Horns from the Ice Thistle Matriarchs and Patriarchs in the hills east of {area:2255}."] = "",
	-- {item:12367} Pristine Yeti Horn
	-- plural, as words: Ice Thistle Matriarchs = {npc:7459} Ice Thistle Matriarch
	["{item:12367}, from Ice Thistle Matriarchs and Patriarchs"] = "",

	-- Step 107: Winterfall Village
	-- {area:2244} Winterfall Village · {npc:11556} Salfa · {npc:10738} High Chief Winterfall
	["Clear {area:2244} just east of the yetis for {npc:11556} (55-58), working the western entrance along this loop away from {npc:10738}."] = "",
	-- {npc:7439} Winterfall Shaman · {npc:10738} High Chief Winterfall
	["{npc:7439}, western entrance away from {npc:10738}"] = "",

	-- Step 108: Jaron's Wagon: Enraged Wildkin
	-- {area:2244} Winterfall Village · {object:175586} Jaron's Wagon · {area:2245} Mazthoril · {quest:4863} Enraged Wildkin · {item:12525} Jaron's Supplies
	["Ride south-east from {area:2244} to {object:175586} at {area:2245} to start {quest:4863} and loot {item:12525} right beside it."] = "",

	-- Step 109: Mazthoril Owlbeasts: Blue-feathered Amulet
	-- {item:12524} Blue-feathered Amulet
	["Mazthoril Owlbeasts: {item:12524}"] = "",
	-- {area:2245} Mazthoril
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["Kill Crazed and Moontouched Owlbeasts (56-58) strictly west of {area:2245} along this loop, clear of Hailspite patrolling east of the ruins."] = "",

	-- Step 110: Ranshalla
	-- {area:2244} Winterfall Village · {area:2245} Mazthoril · {npc:10300} Ranshalla · {quest:4901} Guardians of the Altar · {area:2250} Owl Wing Thicket
	["Ride south-east from {area:2244} to {area:2245} and find {npc:10300} by the campfire. Her follow-up, {quest:4901}, is an optional cave escort into {area:2250}."] = "",
	-- {quest:4901} Guardians of the Altar
	["{quest:4901} (optional cave escort)"] = "",

	-- Step 112: Escort Ranshalla
	-- {npc:10300} Ranshalla
	["Escort {npc:10300}"] = "",
	-- {npc:10300} Ranshalla · {area:2250} Owl Wing Thicket · {object:177404} Altar of Elune (no name in this language: may be words)
	["Escort {npc:10300} into {area:2250} to light the five braziers at the {object:177404}."] = "",
	-- {npc:10300} Ranshalla · {object:177404} Altar of Elune (no name in this language: may be words)
	["Escort {npc:10300} to the {object:177404}"] = "",

	-- Step 113: Winterspring Owls
	-- plural, as words: Winterspring Owls = {npc:7455} Winterspring Owl
	["Winterspring Owls"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Winterspring Owls = {npc:7455} Winterspring Owl · Winterspring Owl Feathers = {item:281242} Winterspring Owl Feather
	["On the ride back north toward {area:2255}, kill Winterspring Owls west of town for five Winterspring Owl Feathers."] = "",

	-- Step 114: Everlook hand-ins
	-- {area:2255} Everlook
	["{area:2255} hand-ins"] = "",

	-- Step 115: Felnok Steelspring: Chillwind Horns hand-in
	-- {npc:10468} Felnok Steelspring · {quest:4809} Chillwind Horns
	["{npc:10468}: {quest:4809} hand-in"] = "",

	-- Step 116: Umi Rumplesnicker
	-- {npc:10305} Umi Rumplesnicker · {npc:10978} Legacki · {area:2255} Everlook
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Hand the Pristine Yeti Horns to {npc:10305} and take her final errand; {npc:10978} stands just south-east of Umi inside {area:2255}."] = "",
	-- {quest:977} Are We There, Yeti? · {npc:10978} Legacki · {npc:7583} Sprinkle · {area:976} Gadgetzan · {npc:10977} Quixxil · {area:541} Marshal's Refuge
	["{quest:977}: {npc:10978} here, {npc:7583} in {area:976}, {npc:10977} in {area:541} on 06-silithus"] = "",
	-- {npc:10978} Legacki · {area:2255} Everlook
	["{npc:10978}, in {area:2255}"] = "",

	-- Step 117: Umi Rumplesnicker: Are We There, Yeti?
	-- {npc:10305} Umi Rumplesnicker
	["{npc:10305}: catch-up if 977 was handed in before this guide"] = "",

	-- Step 118: Starfall Village: Enraged Wildkin
	-- {area:2253} Starfall Village · {npc:9298} Donova Snowden · {quest:4864} Enraged Wildkin
	["Ride west to {area:2253} on the way to {npc:9298} to hand in {quest:4864}."] = "",

	-- Step 119: Road west: Moontouched Feathers
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather
	["Road west: Moontouched Feathers"] = "",
	-- {npc:9298} Donova Snowden · {quest:978} Moontouched Wildkin
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather
	["Pick up ten Moontouched Feathers lying along the road west toward {npc:9298} if you took {quest:978} at 52+."] = "",

	-- Step 120: Frostfire Hot Springs: Threat of the Winterfall
	-- {area:2246} Frostfire Hot Springs · {npc:9298} Donova Snowden · {item:12771} Empty Firewater Flask · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	-- plural, as words: Winterfall Ritual Totems = {quest:8471} Winterfall Ritual Totem
	["Clear the Winterfall camp at {area:2246} north of {npc:9298}: any furbolg here can drop an {item:12771} for {npc:9298}, and Winterfall Ritual Totems for {npc:11558} inside {area:1769} if you are Neutral."] = "",
	-- {item:12771} Empty Firewater Flask · {area:2246} Frostfire Hot Springs
	["{item:12771}, from the Winterfall furbolgs at {area:2246}"] = "",

	-- Step 121: Winterfall Ritual Totem
	-- {npc:11558} Kernda
	["{npc:11558} takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["For {npc:11558} in {area:1769} on the way into {zone:1448}"] = "",

	-- Step 122: Donova Snowden: Threat of the Winterfall
	-- {quest:5084} Falling to Corruption · {object:176091} Deadwood Cauldron · {zone:1448} Felwood
	["{quest:5084}: {object:176091} just outside the {zone:1448} end of the tunnel"] = "",

	-- Step 123: Salfa
	-- {npc:11556} Salfa · {area:1769} Timbermaw Hold
	["Ride north to {npc:11556} outside {area:1769}'s tunnel."] = "",

	-- Step 124: Salfa: Beads
	-- {npc:11556} Salfa
	["{npc:11556}: Beads"] = "",

	-- Step 125: Kernda: Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: Winterfall totem"] = "",
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["Hand the {quest:8471} to {npc:11558} inside {area:1769} on your way into {zone:1448}."] = "",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: ходит здесь: ищите внутри круга на карте",

	-- Step 126: Gorn One Eye: Timbermaw Reinforcements
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring · {npc:11555} Gorn One Eye · {quest:87346} Chieftain Bloodmaw · {area:1762} Felpaw Village · {zone:1448} Felwood
	["Step into {area:1769} from {zone:1452}: hand Rageroar's letter to {npc:11555} and pick up {quest:87346} for {area:1762} just outside the {zone:1448} mouth."] = "",
	-- {quest:87346} Chieftain Bloodmaw · {area:1762} Felpaw Village
	["{quest:87346}, in {area:1762} just outside the tunnel"] = "",

	-- Step 127: Gorn One Eye: Chieftain Bloodmaw
	-- {npc:11555} Gorn One Eye
	["{npc:11555}: catch-up if 86798 was handed in before this guide"] = "",

	-- Step 128: Deadwood Cauldron and Chieftain Bloodmaw
	-- {object:176091} Deadwood Cauldron · {npc:9462} Chieftain Bloodmaw
	["{object:176091} and {npc:9462}"] = "",
	-- {area:1762} Felpaw Village · {object:176091} Deadwood Cauldron · {quest:5085} Mystery Goo · {npc:9462} Chieftain Bloodmaw · {npc:11555} Gorn One Eye
	["Step out into {area:1762}: touch the {object:176091} for {quest:5085} and slay {npc:9462} (55-56) at the north end of the village, then hand his basher back to {npc:11555}."] = "",
	-- {quest:5085} Mystery Goo · {npc:9298} Donova Snowden
	["{quest:5085}: right back through the tunnel to {npc:9298}"] = "",
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["{npc:11555}, inside {area:1769}"] = "",

	-- Step 129: Donova Snowden: Mystery Goo
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {quest:5085} Mystery Goo · {quest:5086} Toxic Horrors
	["Step back through the tunnel to {npc:9298}'s camp beside {area:2246} to hand in {quest:5085} and pick up {quest:5086}."] = "",
	-- {quest:5086} Toxic Horrors · {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{quest:5086}: just south of {area:1769}'s {zone:1448} mouth"] = "",

	-- Step 131: Toxic Horrors
	-- {area:1769} Timbermaw Hold · {area:1767} Irontree Woods · {quest:5086} Toxic Horrors
	-- plural, as words: Toxic Horror Droplets = {item:12822} Toxic Horror Droplet · Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Head south from {area:1769} to the north-eastern edge of {area:1767} for three Toxic Horror Droplets.\nCareful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors along the north-eastern edge (50.4,22.0 to 50.6,22.4), one at a time, and look for a walker before each pull."] = "",

	-- Step 132: Donova Snowden: Winterfall Runners
	-- {npc:9298} Donova Snowden · {quest:5087} Winterfall Runners
	["Step back through the tunnel to {npc:9298}: kill {quest:5087} along the road outside her camp and hand the crate straight back.\nCareful: Turning in {quest:5087} spawns three or four level 56-57 Winterfall ambushers: mount up or slip aside as they spawn."] = "",

	-- Step 133: Shadow Hold: Rakaiah
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood · {area:1770} Shadow Hold · {npc:9518} Rakaiah
	["Ride back through {area:1769} into {zone:1448} and south into {area:1770}: kill {npc:9518} (56) beside Trey Lightforge's remains before continuing into the deepest chamber. Clear nearby cultists first."] = "",
	-- {npc:9518} Rakaiah
	["{npc:9518}, below ground"] = "{npc:9518}, под землей",
	-- {npc:11020} Remains of Trey Lightforge
	["{npc:11020}, below ground"] = "{npc:11020}, под землей",

	-- Step 135: Shadow Hold: A Final Blow
	-- {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan
	["Continue into {area:1770}'s deepest chamber for {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57). Clear nearby cultists first."] = "",
	-- {npc:9861} Moora
	["{npc:9861}, below ground"] = "{npc:9861}, под землей",
	-- {npc:9860} Salia
	["{npc:9860}, below ground"] = "{npc:9860}, под землей",
	-- {npc:9517} Shadow Lord Fel'dan
	["{npc:9517}; below ground"] = "{npc:9517}; под землёй",

	-- Step 136: The Emerald Sanctuary: Greta Mosshoof
	-- {area:2479} Emerald Sanctuary · {npc:10922} Greta Mosshoof
	["The {area:2479}: {npc:10922}"] = "",
	-- {quest:5242} A Final Blow · {area:2618} Jadefire Run
	["Hand in {quest:5242} before clearing {area:2618}."] = "",

	-- Step 137: The Emerald Sanctuary: Jessir Moonbow
	-- {area:2479} Emerald Sanctuary · {npc:11019} Jessir Moonbow
	["The {area:2479}: {npc:11019}"] = "",

	-- Step 138: Jadefire Run
	-- {area:2479} Emerald Sanctuary · {area:2618} Jadefire Run · {npc:10648} Xavaric · {quest:939} Flute of Xavaric · {item:11674} Jadefire Felbind
	["Ride north-west from the {area:2479} to {area:2618} for {npc:10648} (55) and any remaining satyrs; loot the {quest:939} from {npc:10648} and take his quest while clearing satyrs for {item:11674}."] = "",

	-- Step 139: The Emerald Sanctuary: Further Corruption
	-- {area:2479} Emerald Sanctuary · {quest:4906} Further Corruption
	["The {area:2479}: {quest:4906}"] = "",
	-- {npc:9116} Eridan Bluewind · {area:2479} Emerald Sanctuary · {quest:4441} Felbound Ancients · {zone:1457} Darnassus
	["Back to {npc:9116} at the {area:2479}. Take {quest:4441} — you are flying straight to {zone:1457}'s Temple of the Moon next."] = "",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, внутри",
	-- {quest:4441} Felbound Ancients · {zone:1457} Darnassus
	["{quest:4441}: fill the vial at the Temple of the Moon in {zone:1457}"] = "",

	-- Step 140: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "Летите сюда: {area:702}",
	-- {area:415} Astranaar · {area:1998} Talonbranch Glade · {area:702} Rut'theran Village · {zone:1457} Darnassus · {npc:7916} Erelas Ambersky · {npc:7907} Daryn Lightwind · {item:9328} Super Snapper FX · {quest:4441} Felbound Ancients · {area:2255} Everlook · {zone:2482} Mount Hyjal
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather
	["Ride south to {area:415} (or north to {area:1998}) and fly to {area:702} for your {zone:1457} turn-ins (and {npc:7916} / {npc:7907} if you carry Moontouched Feathers or a completed {item:9328}), before flying back to {area:415} for {quest:4441} (if you carry it) and returning to {area:2255} for {zone:2482}."] = "",

	-- Step 141: Fly to Rut'theran Village: The Super Snapper FX
	-- {area:702} Rut'theran Village · {quest:2944} The Super Snapper FX
	["Fly to {area:702}: {quest:2944}"] = "",
	-- {area:415} Astranaar · {area:1998} Talonbranch Glade · {area:702} Rut'theran Village · {npc:7907} Daryn Lightwind · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["Ride south to {area:415} (or north to {area:1998}) and fly to {area:702} to hand your Gammerita snapshot to {npc:7907} before returning to {area:2255} for {zone:2482}."] = "",

	-- Step 142: Erelas Ambersky: Moontouched Wildkin
	-- {quest:978} Moontouched Wildkin · {npc:7916} Erelas Ambersky · {quest:979} Find Ranshalla · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["If you picked up {quest:978} late, hand the feathers to {npc:7916} beside the flight master and take {quest:979} for {area:2255}'s stop before {zone:2482}."] = "",

	-- Step 143: Erelas Ambersky: Find Ranshalla (late catch-up)
	-- {npc:7916} Erelas Ambersky · {quest:979} Find Ranshalla
	["{npc:7916}: {quest:979} (late catch-up)"] = "",
	-- {quest:978} Moontouched Wildkin · {quest:979} Find Ranshalla · {npc:7916} Erelas Ambersky
	["{quest:978} is already handed in: take {quest:979} from {npc:7916} beside the flight master."] = "",

	-- Step 144: Daryn Lightwind: The Super Snapper FX
	-- {npc:7907} Daryn Lightwind · {npc:7916} Erelas Ambersky · {zone:1428} Burning Steppes · {area:1116} Feathermoon Stronghold · {zone:1444} Feralas
	["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart. If you photographed Gammerita on the {zone:1428} catch-up, hand it in here (his follow-up, Return to Troyas, goes back to {area:1116} in {zone:1444}: skip it)."] = "",
	-- {npc:7907} Daryn Lightwind
	["{npc:7907}, upstairs"] = "",

	-- Step 146: Gracina Spiritmight: Calm Before the Storm
	-- {npc:7740} Gracina Spiritmight · {npc:9116} Eridan Bluewind · {npc:4155} Idriana · {zone:1457} Darnassus
	["{npc:7740} stands in the Temple of the Moon; dip {npc:9116}'s vial in the moonwell beside her, then take {npc:4155}'s hand-in at the {zone:1457} bank just north of the temple."] = "",
	-- {item:5646} Vial of Blessed Water
	["{item:5646}, Temple of the Moon moonwell"] = "",
	-- {npc:4155} Idriana · {zone:1457} Darnassus
	["{npc:4155}, {zone:1457} bank"] = "",

	-- Step 148: Mathrengyl Bearwalker
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}, наверху",

	-- Step 149: Fly to Astranaar: Felbound Ancients
	-- {area:415} Astranaar · {quest:4441} Felbound Ancients
	["Fly to {area:415}: {quest:4441}"] = "",
	-- {area:702} Rut'theran Village · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {quest:4441} Felbound Ancients · {quest:4442} Purified! · {area:2255} Everlook
	["Step back through the portal to {area:702}, fly to {area:415} and ride north to the {area:2479} to hand in {quest:4441} and {quest:4442} before hearthing to {area:2255}."] = "",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "Распорядитель полетов: {area:702}",

	-- Step 150: Eridan Bluewind: Purified!
	-- {npc:9116} Eridan Bluewind · {quest:4261} Ancient Spirit · {zone:1448} Felwood · {npc:3848} Kayneth Stillwind · {zone:1440} Ashenvale
	["{npc:9116}'s next task, {quest:4261}, escorts Arei across {zone:1448} and turns in to {npc:3848} in {zone:1440}: skip it."] = "",

	-- Step 151: Return to Everlook
	-- {area:2255} Everlook
	["Return to {area:2255}"] = "",
	-- {area:2255} Everlook · {area:702} Rut'theran Village · {zone:2482} Mount Hyjal
	["Hearth back to {area:2255} (or fly from {area:702}) to enter {zone:2482} at 57.3+."] = "",

	-- Step 152: Ranshalla (late catch-up)
	-- {npc:10300} Ranshalla
	["{npc:10300} (late catch-up)"] = "",
	-- {quest:978} Moontouched Wildkin · {npc:7916} Erelas Ambersky · {area:702} Rut'theran Village · {npc:10300} Ranshalla · {area:2245} Mazthoril · {zone:2482} Mount Hyjal · {quest:4901} Guardians of the Altar · {area:2250} Owl Wing Thicket
	["If you just handed {quest:978} to {npc:7916} at {area:702}, ride south to {npc:10300}'s campfire at {area:2245} before {zone:2482}. Her follow-up, {quest:4901}, is an optional cave escort into {area:2250}."] = "",

	-- Step 153: Escort Ranshalla (late catch-up)
	-- {npc:10300} Ranshalla
	["Escort {npc:10300} (late catch-up)"] = "",
	-- {npc:10300} Ranshalla · {area:2250} Owl Wing Thicket · {object:177404} Altar of Elune (no name in this language: may be words) · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["Escort {npc:10300} into {area:2250} to light the five braziers at the {object:177404}, then return north to {area:2255} for {zone:2482}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["After the farm's keys: the {object:177289} stands just south-west of the farmhouse, and its Cauldron Lord beside it carries the key."] = "После ключей фермы: {object:177289} стоит чуть к юго-западу от фермерского дома, а ключ у его повелителя котла рядом.",
	-- ["Andorhal Watches"] = "Часы из Андорала",
	-- ["Back north to the {area:202}: the cauldron offers its own task now. The ghouls nearby drop Somatic Intensifiers."] = "Назад на север: {area:202} – теперь котел предлагает свое задание. С ближайших вурдалаков падают соматические усилители.",
	-- ["Back to {npc:7775}'s camp, just south-east of {npc:7765}: the {item:11242} buys three Videre Elixirs. Keep them: {npc:9298} takes one, and {npc:9299} in {area:976} shows himself only to someone who has drunk one."] = "Назад в лагерь {npc:7775}, чуть к юго-востоку от {npc:7765}: за {item:11242} вы получите три эликсира Видере. Сохраните их: {npc:9298} берет один, а {npc:9299} ({area:976}) показывается только тому, кто выпил эликсир.",
	-- ["Below ground"] = "Под землей",
	-- ["Boat to {area:1108}"] = "Корабль: {area:1108}",
	-- ["Boat to {area:150}"] = "Корабль: {area:150}",
	-- ["Bones and equipment"] = "Кости и оборудование",
	-- ["Buy one {item:13320} from {npc:11056} for Felstone's cauldron, right before you go: the quickeners vanish after 30 minutes."] = "Купите {item:13320} (1 шт.) для котла Фелстоуна прямо перед выходом; продает {npc:11056}. Ускорители исчезают через 30 минут.",
	-- ["Buy two more Arcane Quickeners for the {area:202}'s and Dalson's cauldrons, and ride straight there: they vanish after 30 minutes."] = "Купите еще два чародейских ускорителя для котлов ({area:202} и Далсона) и сразу езжайте туда: они исчезают через 30 минут.",
	-- ["Careful: the Frenzied Plaguehounds are 57-58: pull them one at a time."] = "Осторожно: бесноватые чумные псы 57–58-го уровня, выманивайте их по одному.",
	-- ["Climb the hill west of {area:190} to look down on the town."] = "Поднимитесь на холм к западу (ориентир: {area:190}), чтобы осмотреть город сверху.",
	-- ["Cross the river east to the {area:2261}, the crypt in the south-west of the zone. The {object:177667} lies inside: its key is on {npc:12248} in the far north-east, done in the next guide.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "Перейдите реку на восток к {area:2261} – склепу на юго-западе зоны. {object:177667} лежит внутри: ключ от него у персонажа {npc:12248} на дальнем северо-востоке, это будет в следующем гайде.\nОсторожно: вместе с Меркуцио появляются около четырех неэлитных помощников. Они идут к могиле, а не появляются на месте.",
	-- ["Cross the river west to {npc:1855}'s hut."] = "Перейдите реку на запад к хижине {npc:1855}.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "Пересеките юг кратера и вернитесь к {npc:9619} у спуска.",
	-- ["Diseased Wolves"] = "Больные волки",
	-- ["Dredge Crushers dig further west; Stonelash Pincers, Flayers and Rock Stalkers hunt the same sands."] = "Дальше на западе роются земляные сокрушители; в тех же песках охотятся камнехвостые клешневики, камнехвостые живодеры и скальные пауки-скакуны.",
	-- ["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around."] = "Землечерпы роются в дюнах к северо-западу от крепости; повсюду бродят камнехвостые скорпиды и песчаные пауки-быстроноги.",
	-- ["Eastern Pylon and the crate"] = "Восточный пилон и ящик",
	-- ["Ends with {npc:9298} in {area:618}: keep it"] = "Завершается у NPC {npc:9298} (зона {area:618}): сохраните",
	-- ["Ends with {npc:9298} in {zone:1452}: keep it"] = "Завершается у NPC {npc:9298} (зона {zone:1452}): сохраните",
	-- ["Escort {npc:9999}"] = "Сопроводите NPC {npc:9999}",
	-- ["Fly from {area:976} to {area:541}. {npc:8737} stands at the back of the refuge; {npc:9117} is in the cave behind him.\n{npc:9997}'s friend {npc:9999} has gone missing."] = "Летите из места {area:976} сюда: {area:541}. {npc:8737} стоит в глубине убежища; {npc:9117} – в пещере за ним.\nДруг {npc:9997}, {npc:9999}, пропал.",
	-- ["Fly to Theramore"] = "Лететь на остров Терамор",
	-- ["Fly to {area:1537}"] = "Лететь в {area:1537}",
	-- ["Fly to {area:2255}"] = "Летите сюда: {area:2255}",
	-- ["Fly to {area:2268}"] = "Летите сюда: {area:2268}",
	-- ["Fly to {area:3197}"] = "Летите сюда: {area:3197}",
	-- ["Fly to {area:392}"] = "Летите сюда: {area:392}",
	-- ["Fly to {area:392}."] = "Летите сюда: {area:392}.",
	-- ["Fly to {area:442}"] = "Летите сюда: {area:442}",
	-- ["Fly to {area:541}"] = "Летите сюда: {area:541}",
	-- ["Fly to {area:976}"] = "Летите сюда: {area:976}",
	-- ["For the druids of {zone:1457}: keep it"] = "Для друидов ({zone:1457}): сохраните задание",
	-- ["For {area:1377}: keep it"] = "Для зоны {area:1377}: сохраните задание",
	-- ["For {area:3197}: keep it"] = "Для места {area:3197}: сохраните задание",
	-- ["For {npc:11053} at {area:3197}, at the end of this guide"] = "Для персонажа {npc:11053} ({area:3197}), в конце этого гайда",
	-- ["For {zone:1448}: keep it"] = "Для зоны {zone:1448}: сохраните задание",
	-- ["For {zone:1451}: keep it"] = "Для зоны {zone:1451}: сохраните задание",
	-- ["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "Из Терамора езжайте на запад ({zone:1413}) и на север вдоль побережья сюда: {area:392}.",
	-- ["From {area:392}, fly to {area:2255} and ride south to {area:2250}."] = "Летите: {area:392} → {area:2255}, затем езжайте на юг: {area:2250}.",
	-- ["From {area:702}, fly to {area:1116}."] = "Летите: {area:702} → {area:1116}.",
	-- ["Hearth to {area:392} (bound there earlier on this guide), then fly on to {area:976}."] = "Используйте камень возвращения ({area:392}, вы привязались там ранее в этом гайде), затем летите дальше: {area:976}.",
	-- ["Horgus' skull lies at {area:2624} and Marduk's sword in the {area:2623}, each where ghosts fight; grown Plaguehounds hunt the plains between."] = "Череп Хоргуса лежит здесь: {area:2624}, а меч Мардука – здесь: {area:2623}; оба там, где сражаются призраки. На равнинах между ними охотятся взрослые чумные псы.",
	-- ["Into {zone:1451}"] = "В зону {zone:1451}",
	-- ["MacDonnell's next task, {area:201}'s cauldron, waits for the {zone:1451} guide's Plaguelands leg: take it then."] = "Следующее задание Макдонелл, котел ({area:201}), ждет части гайда {zone:1451} в Чумных землях: возьмите его тогда.",
	-- ["More watches"] = "Еще часы",
	-- ["North to the refuge, for the quests the first Un'Goro visit left: {npc:9618} stands just outside and {npc:9117} in the cave at the back; the expedition's other three wait for your next stop here."] = "На север к убежищу – за заданиями, оставшимися с первого визита в Ун'Горо: {npc:9618} стоит прямо у входа, а {npc:9117} – в пещере в глубине; трое других членов экспедиции подождут вашей следующей остановки здесь.",
	-- ["Northern Pylon"] = "Северный пилон",
	-- ["On {npc:7583}"] = "У персонажа {npc:7583}",
	-- ["Portal to {zone:1438}"] = "Портал: {zone:1438}",
	-- ["Ranshalla in {zone:1452}: keep it"] = "Раншалла ({zone:1452}): сохраните задание",
	-- ["Ride back south to the camp."] = "Езжайте назад на юг к лагерю.",
	-- ["Ride back south-west to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "Езжайте обратно на юго-запад к башне ({area:2742}, {area:2738}); поднимитесь на нее и убейте засаду, которая появляется ради покрытого коркой предмета.",
	-- ["Ride back to {area:3197} and fly to {area:150}, take the boat to {area:442} and fly to {area:702}; the portal leads up to {zone:1457}."] = "Езжайте назад: {area:3197}, летите сюда: {area:150}, плывите на корабле сюда: {area:442} и летите сюда: {area:702}; портал ведет наверх ({zone:1457}).",
	-- ["Ride back to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Езжайте обратно сюда: {area:3425}. {npc:15189} стоит наверху в своем здании: поднимитесь внутри, стрелка не различает этажи.",
	-- ["Ride down the ramp into the crater: {npc:9619} camps at its foot."] = "Езжайте по спуску вниз в кратер: {npc:9619} стоит лагерем у его подножия.",
	-- ["Ride east to the border river: {npc:1855} lives in a small hut on the bank."] = "Езжайте на восток к пограничной реке: {npc:1855} живет в маленькой хижине на берегу.",
	-- ["Ride east to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "Езжайте на восток к башне ({area:2742}, {area:2738}); поднимитесь на нее и убейте засаду, которая появляется ради покрытого коркой предмета.",
	-- ["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "Езжайте на восток: {area:1943}, где робот стоит среди горилл. Не заходите там в глубокую пещеру.",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "Езжайте на восток к вулкану ({area:537}), поднимитесь на него и используйте {npc:10541} у лавовых отдушин у вершины.",
	-- ["Ride east to {npc:13220}."] = "Езжайте на восток: {npc:13220}.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "Езжайте на север по восточной стороне к плато горилл. {npc:9622}, горилла 55-го уровня, сидит в самой глубокой пещере: сначала перебейте горилл у входа.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "Скачите на север сюда: {area:2627}. {npc:12384} живет в разрушенной хижине, а его книга расписок лежит в разрушенной таверне поблизости.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby.\nCareful: the Frenzied Plaguehounds north-east of the hut are 57-58, a level or two over you: pull them one at a time."] = "Скачите на север сюда: {area:2627}. {npc:12384} живет в разрушенной хижине, а его книга расписок лежит в разрушенной таверне поблизости.\nОсторожно: бесноватые чумные псы к северо-востоку от хижины 57-58-го уровня, на уровень-два выше вас: атакуйте их по одному.",
	-- ["Ride north up the road to the Northridge lumber mill; {npc:11610} hides at the camp's edge."] = "Езжайте по дороге на север к Лесопилке Северного Кряжа; {npc:11610} прячется на краю лагеря.",
	-- ["Ride north-west to the Dalson farm. The diary lies in the barn; a wandering skeleton carries the outhouse key, and {npc:10836} waits in the outhouse with the cabinet key."] = "Езжайте на северо-запад к ферме Далсона. Дневник лежит в амбаре; ключ от нужника носит бродячий скелет, а {npc:10836} ждет в нужнике с ключом от шкафчика.",
	-- ["Ride on west to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Езжайте дальше на запад: {area:3425}. {npc:15189} стоит наверху в своем здании: поднимитесь внутри, стрелка не различает этажи.",
	-- ["Ride south to {area:201}, where {npc:11078} guards the cauldron."] = "Езжайте на юг: {area:201}; там котел охраняет {npc:11078}.",
	-- ["Ride south-west to the camp."] = "Езжайте на юго-запад к лагерю.",
	-- ["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "Езжайте на юго-запад к лагерю ({npc:7771}): {area:1938}.",
	-- ["Ride west along the road to the hot springs."] = "Езжайте по дороге на запад к горячим источникам.",
	-- ["Ride west into the Ravenwind Ruins: {npc:7774} hides in the small round building at the back. Open the chest beside her for {item:9189}: it lasts 15 minutes, like the quest."] = "Езжайте на запад в Руины Воронова Ветра: {npc:7774} прячется в маленьком круглом здании в глубине. Откройте сундук рядом с ней ради предмета {item:9189}: он действует 15 минут, как и задание.",
	-- ["Ride west past {area:541} and south down the western side to {area:543}: {npc:10302} the goblin sits by the water."] = "Езжайте на запад мимо места {area:541} и на юг по западной стороне: {area:543}. {npc:10302}, гоблин, сидит у воды.",
	-- ["Ride west to {area:2627}. Plaguehound Runts, Plaguebats and Carrion Grubs roam its woods; fill the {item:15042} at the big termite mounds and kill the Frenzied Plaguehounds further north."] = "Езжайте на запад: {area:2627}. По лесам бродят карликовые чумные псы, чумные нетопыри и личинки-падальщики; наполните предмет {item:15042} у больших термитников и убейте бесноватых чумных псов дальше к северу.",
	-- ["Scare {npc:7583} with {item:12928}"] = "Напугайте {npc:7583} с помощью предмета {item:12928}",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {quest:5401} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Скелеты-живодеры и слюнявые вурдалаки бродят по полям к северу от лагеря; вся Плеть здесь роняет камни Плети, пока на вас {quest:5401} (сначала наденьте его как аксессуар).\nОсторожно: эта нежить замечает вас издалека, а другая нежить рядом вступает в бой, когда вы атакуете одного.\nОсторожно: {npc:10411} (3 места появления, возрождение 15 мин) невидимо вне боя и призывает горгулий Крыла Скалы, как только начинается бой.",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones."] = "Скелеты-живодеры и слюнявые вурдалаки бродят по полям к северу от лагеря; со всей Плети здесь падают камни Плети.",
	-- ["Small lockboxes lie in the rubble all over Andorhal; each holds a watch."] = "Маленькие сундучки лежат в развалинах по всему Андоралу; в каждом – часы.",
	-- ["Stormwind City"] = "Штормград",
	-- ["Take the boat to the mainland and ride north-east past the {area:1119} to {npc:7775}'s camp. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "Плывите на корабле на материк и езжайте на северо-восток мимо места {area:1119} к лагерю {npc:7775}. Он варит {item:11243} из предмета {item:11242}: возьмите его поручение ради него.",
	-- ["Take the boat to the mainland and ride north-east to {npc:14637}'s camp by the {area:1119}."] = "Плывите на корабле на материк и езжайте на северо-восток к лагерю {npc:14637} (ориентир: {area:1119}).",
	-- ["Temple of the Moon"] = "Храм Луны",
	-- ["Ten {item:11040} from the {item:11020}"] = "Десять шт. {item:11040} из предмета {item:11020}",
	-- ["The Gorishi hive"] = "Улей Гориши",
	-- ["The Scarlet Medics, Hunters, Knights and Mages patrol the lumber camp and the road toward {area:190}."] = "Медики, охотники, рыцари и маги из Алого ордена патрулируют лесопилку и дорогу к месту {area:190}.",
	-- ["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "Смоляные чудища и смоляные повелители барахтаются здесь: {area:538} – к югу от убежища, по пути вниз в кратер.",
	-- ["The cauldron now offers its own task; the skeletons around it drop Osseous Agitators."] = "Теперь котел предлагает свое задание; с окрестных скелетов падают костяные катализаторы.",
	-- ["The cauldron sits at the {area:202}, by {npc:10739}' farm."] = "Котел стоит у фермы {npc:10739}: {area:202}.",
	-- ["The crater"] = "Кратер",
	-- ["The fields"] = "Поля",
	-- ["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "Полет заканчивается здесь: {area:702}. {npc:7916} стоит недалеко к северо-западу от распорядителя полетов.",
	-- ["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Гориллы живут здесь: {area:1943}, чуть к востоку от пилона. Соберите шкуры для {npc:9619} сейчас, пока вы наверху. Не заходите в самую глубокую пещеру: {npc:9622} – 55-го уровня.\nОсторожно: гориллы Ун'Горо (50–51-го уровня), потеряв 75% здоровья, зовут на помощь союзников в радиусе 20 ярдов. В этой местности есть пещера, полная обезьян, и бой там привлечет много противников.",
	-- ["The next guide starts here in {area:392} and flies on to {area:976}."] = "Следующий гайд начинается здесь ({area:392}) и продолжается полетом сюда: {area:976}.",
	-- ["The pelts come from the gorillas on {area:1943}"] = "Шкуры – с горилл на плато: {area:1943}",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "Пилон стоит на восточных утесах над логовом зверя {npc:9684}; {item:11113} экспедиции – в заброшенном лагере в восточных джунглях.",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}."] = "Пилон стоит на склоне к востоку от убежища. По склонам вокруг него кружат жутедактили ({npc:9166}): они засчитываются для {npc:9997}.",
	-- ["The pylon stands on the western cliffs."] = "Пилон стоит на западных утесах.",
	-- ["The shrunken giants roam the {area:1119}; the sea elementals wade along the coast to the west."] = "Уменьшенные великаны бродят здесь: {area:1119}; морские элементали – вдоль побережья к западу.",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "Три части куклы лежат в разрушенных домах ({area:2262}); если подобрать одну, могут появиться призраки. Соедините их в куклу.",
	-- ["The tortured druids and sentinels haunt the ruined village south-west of {npc:13220}."] = "Истерзанные друиды и часовые бродят по разрушенной деревне к юго-западу от {npc:13220}.",
	-- ["The wooden sign beside {npc:9997}"] = "Деревянная табличка рядом с NPC {npc:9997}",
	-- ["The {area:2742} tower"] = "Башня: {area:2742}",
	-- ["The {item:11242} grows inside a ruined building north of {npc:7765}: climb in through the break in its wall from the ledge beside it."] = "{item:11242} растет внутри разрушенного здания к северу от {npc:7765}: заберитесь внутрь через пролом в стене с уступа рядом.",
	-- ["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417} – недалеко к западу от лагеря {npc:9619}.",
	-- ["The {zone:1457}, {zone:1450} and {zone:1455} stops are for players coming from the previous guides with their quests; opened with none of those quests in the log, the guide starts at {area:3197}."] = "Остановки {zone:1457}, {zone:1450} и {zone:1455} – для игроков, пришедших из предыдущих гайдов со своими заданиями; если открыть гайд без этих заданий в журнале, он начинается в месте {area:3197}.",
	-- ["Umber in {area:493}: keep it"] = "Умбер ({area:493}): сохраните задание",
	-- ["Umber in {zone:1450}: keep it"] = "Умбер ({zone:1450}): сохраните задание",
	-- ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "Используйте {item:12627} у каждого зернохранилища в северной части города, чтобы выманить временных паразитов ({npc:10717}), одно хранилище за другим.\nОсторожно: временные паразиты 55-57 уровня: выманивайте их по одному хранилищу, подальше от скелетов-полководцев ({npc:1788}) и плотоглотов ({npc:1805}) (57, элита) на улицах.",
	-- ["Use the {item:12627} by the grain silos to draw out Temporal Parasites. {quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}."] = "Используйте {item:12627} у зернохранилищ, чтобы выманить временных паразитов. {quest:5154} – один из пыльных томов в ратуше. С каждого скелета в городе падает {quest:5537}.",
	-- ["Use the {item:12627} by the grain silos to draw out Temporal Parasites. {quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: the Temporal Parasites are 55-57, and Skeletal Warlords and Flesh Golems (57, elites) walk the streets: draw the parasites out by the silos, one at a time, and let the elites pass."] = "Используйте {item:12627} у зернохранилищ, чтобы выманить временных паразитов. {quest:5154} – один из пыльных томов в ратуше. С каждого скелета в городе падает {quest:5537}.\nОсторожно: временные паразиты 55-57-го уровня, а по улицам ходят скелеты-вожди и мясные големы (57, элита): выманивайте паразитов у зернохранилищ по одному и пропускайте элиту.",
	-- ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp."] = "Используйте {item:12815} у подножия каждой из четырех сторожевых башен по краям Андорала, к северу от лагеря.",
	-- ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "Используйте {item:12815} у подножия каждой из четырех сторожевых башен по краю Андорала, к северу от лагеря.\nОсторожно: скелеты-вожди и мясные големы (57, элита) ходят по улицам Андорала, а {npc:7572} (59, элита) бродит между Андоралом и Северным Кряжем: держитесь башен на краю города и пропускайте их.",
	-- ["Walk into {area:1769} and take the {area:493} branch of the tunnel to {area:2361}."] = "Войдите сюда: {area:1769} – и идите по ответвлению туннеля в зону {area:493}, до места {area:2361}.",
	-- ["Walk into {area:1769} and take the {zone:1450} branch of the tunnel to {area:2361}."] = "Войдите сюда: {area:1769} – и идите по ответвлению туннеля в зону {zone:1450}, до места {area:2361}.",
	-- ["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle."] = "На запад через южную часть кратера: кости динозавров лежат на земле на юго-западе, среди стегодонов. Они элитные: подбирайте кости вокруг них, а остальные добудьте с диметродонов. {item:11112} экспедиции лежит в юго-западных джунглях.",
	-- ["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "На запад вдоль южной части кратера: ее занимает улей силитидов Гориши. Используйте пузырек для соскоба в инкубаторе – камере со свисающими личинками.",
	-- ["Western & {zone:1423}"] = "Западные Чумные земли & {zone:1423}",
	-- ["Western Pylon"] = "Западный пилон",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Вы пропустили это при прошлом посещении этих мест по маршруту: теперь это идёт первым. Это быстро и открывает следующие задания.",
	-- ["Zapped giants and sea elementals"] = "Уменьшенные великаны и морские элементали",
	-- ["grind on {npc:11740}"] = "убивайте: {npc:11740}",
	-- ["grind on {npc:1796} at the {area:202}, {zone:1422}"] = "убивайте мобов ({npc:1796}): {area:202}, {zone:1422}",
	-- ["their trainers are in {zone:1457} too"] = "их учителя тоже в городе {zone:1457}",
	-- ["{area:150} flight master"] = "Распорядитель полетов: {area:150}",
	-- ["{area:1942}: kill these as you meet them"] = "{area:1942}: убивайте их по пути",
	-- ["{area:1943}: kill these as you meet them"] = "{area:1943}: убивайте их по пути",
	-- ["{area:200} cauldron"] = "Котел: {area:200}",
	-- ["{area:201} cauldron"] = "Котел: {area:201}",
	-- ["{area:2277}: kill these as you meet them"] = "{area:2277}: убивайте их по пути",
	-- ["{area:348} flight master"] = "Распорядитель полетов: {area:348}",
	-- ["{area:392} flight master"] = "Распорядитель полетов: {area:392}",
	-- ["{area:442} flight master"] = "Распорядитель полетов: {area:442}",
	-- ["{area:489} flight master"] = "Распорядитель полетов: {area:489}",
	-- ["{area:538}: kill these as you meet them"] = "{area:538}: убивайте их по пути",
	-- ["{area:976} flight master"] = "Распорядитель полетов: {area:976}",
	-- ["{item:11478}; below ground"] = "{item:11478}; под землей",
	-- ["{item:11479}; below ground"] = "{item:11479}; под землей",
	-- ["{item:11480}; below ground"] = "{item:11480}; под землей",
	-- ["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}: убивайте, надев {item:12846}",
	-- ["{item:12841}: wear the {quest:5401} while you kill"] = "{item:12841}: убивайте, надев {quest:5401}",
	-- ["{item:12954} lies in the town hall of {area:190}, west of {npc:1855}: the Scarlet guards stand close together."] = "{item:12954} лежит в ратуше ({area:190}) к западу от {npc:1855}: стражи Алого ордена стоят плотно.",
	-- ["{item:12955} lies east of the barn at {area:201}."] = "{item:12955} лежит к востоку от амбара ({area:201}).",
	-- ["{item:13320}, from {npc:11056}"] = "{item:13320}: продает {npc:11056}",
	-- ["{item:14613}, from {npc:11886} (57, elite): grouping up is advised"] = "{item:14613}, с NPC {npc:11886} (57, элитный): лучше собрать группу",
	-- ["{npc:10300}: her escort comes later on the route"] = "{npc:10300}: ее сопровождение будет позже по маршруту",
	-- ["{npc:10667} waits in the ruined inn on the west side of Andorhal."] = "{npc:10667} ждет в разрушенной таверне в западной части Андорала.",
	-- ["{npc:10739} stands by the farm at the {area:202}, north-east of the fields."] = "{npc:10739} стоит у фермы к северо-востоку от полей: {area:202}.",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "Призрак {npc:10778} бродит у дома ({area:199}) к западу от места {area:200}; ее посылка лежит внутри.",
	-- ["{npc:10878} and {npc:7740} stand by the Temple of the Moon; fill {item:11682} at the moonwell inside."] = "{npc:10878} и {npc:7740} стоят у Храма Луны; наполните {item:11682} у лунного колодца внутри.",
	-- ["{npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path now; the {zone:2482} guide flies to {area:493}, and the {zone:1451} guide comes back here."] = "{npc:10897}, распорядитель полетов зоны {area:493}, стоит к югу от озера, за пределами места {area:2361}. Откройте маршрут полета сейчас: гайд по зоне {zone:2482} летит сюда ({area:493}), а гайд по зоне {zone:1451} возвращается сюда.",
	-- ["{npc:10927}'s farmhouse stands on the hill east of the camp; {npc:10936}'s monument is just north of it."] = "Дом {npc:10927} стоит на холме к востоку от лагеря; памятник ({npc:10936}) – чуть севернее.",
	-- ["{npc:11038}, by the graves south of the chapel"] = "{npc:11038} – у могил к югу от часовни",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "Следующее задание NPC {npc:11063} ({area:2264}) — среди Плети 57-60-го уровня: пропустите его.",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075} охраняет котел ({area:199}) к западу от Андорала.",
	-- ["{npc:11140} stands by Augustus' hut in {area:2627}."] = "{npc:11140} стоит у хижины Августа ({area:2627}).",
	-- ["{npc:11610}'s next task, {npc:11613} and {npc:11611}, waits for the {zone:1451} guide's Plaguelands leg: take it then."] = "Следующее задание NPC {npc:11610}, {npc:11613} и {npc:11611}, ждет части гайда {zone:1451} в Чумных землях: возьмите его тогда.",
	-- ["{npc:11613} walks the Northridge camp east of {npc:11610}; {npc:11611} guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} ходит по лагерю Северного Кряжа к востоку от {npc:11610}; {npc:11611} охраняет башню на южных подступах (ориентир: {area:190}).\nОсторожно: у подножия башни стоят стражи, и еще один патрулирует вокруг нее. Перебейте их, прежде чем нападать на Дургена, чтобы они не вмешались в бой.",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: термиты будут позже, здесь: {area:2627}",
	-- ["{npc:11886} is elite: grouping up is advised"] = "{npc:11886} – элитный противник: лучше собрать группу",
	-- ["{npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "{npc:14722} берёт шестьдесят шёлка, шестьдесят магической ткани и шестьдесят {item:14047}: сдавайте то, что несёте (или купите на аукционе), остальное пропустите.",
	-- ["{npc:15189}'s and {npc:15191}'s next tasks (the Stonelash scorpids and the Dredge Crushers) wait for the {zone:1451} guide's {area:3425} stop: take them then."] = "Следующие поручения {npc:15189} и {npc:15191} (скорпиды Каменного Хлыста и земляные сокрушители) ждут остановки в месте {area:3425} в гайде по зоне {zone:1451}: возьмите их тогда.",
	-- ["{npc:16256}: the last guide binds here, so this usually ticks at once"] = "{npc:16256}: предыдущий гайд привязывает вас здесь, так что это обычно отмечается сразу",
	-- ["{npc:17082}, at the Alliance tents"] = "{npc:17082} – у палаток Альянса",
	-- ["{npc:1852} is a level 61 elite"] = "{npc:1852} – элитный противник 61-го уровня",
	-- ["{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{npc:1852} – элитный противник: лучше собрать группу. Он охраняет свою филактерию в центре Андорала.",
	-- ["{npc:332}, in SI:7"] = "{npc:332} – в здании ШРУ",
	-- ["{npc:5411} in {area:976}: keep it"] = "{npc:5411} ({area:976}): сохраните задание",
	-- ["{npc:5594}, inside"] = "{npc:5594}, внутри",
	-- ["{npc:5901}, on the coast north of town"] = "{npc:5901} – на побережье к северу от города",
	-- ["{npc:7740}: keep it for {area:976}"] = "{npc:7740}: сохраните задание для места {area:976}",
	-- ["{npc:7775}'s camp lies north of the {area:1119}. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "Лагерь {npc:7775} – к северу (ориентир: {area:1119}). Он варит {item:11243} из предмета {item:11242}: возьмите его поручение ради него.",
	-- ["{npc:7775}'s camp lies north of the {area:1119}. He sells the {item:11243} once he has his bait."] = "Лагерь {npc:7775} – к северу (ориентир: {area:1119}). Он продает {item:11243}, когда получит свою наживку.",
	-- ["{npc:7900}: keep it for {area:440}"] = "{npc:7900}: сохраните задание для зоны {area:440}",
	-- ["{npc:7900}: keep it for {zone:1446}"] = "{npc:7900}: сохраните задание для зоны {zone:1446}",
	-- ["{npc:8496}: keep it for Un'Goro; inside"] = "{npc:8496}: сохраните задание для Кратера Ун'Горо; внутри",
	-- ["{npc:8598}, 170 yd north-east"] = "{npc:8598} – 170 ярдов к северо-востоку",
	-- ["{npc:9047}, in the {area:1658}"] = "{npc:9047} – здесь: {area:1658}",
	-- ["{npc:9117}, below ground"] = "{npc:9117}, под землей",
	-- ["{npc:9299} in {area:976}: keep it"] = "{npc:9299} ({area:976}): сохраните задание",
	-- ["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299} – призрак на кладбище чуть к востоку от городка: выпейте там {item:11243} (он вас убьет), освободите дух и поговорите с ним в облике призрака. Затем бегите обратно к телу, чтобы ожить: надгробие стоит неподалеку.",
	-- ["{npc:9299} waits at the graveyard just east of town; the gravestone stands nearby."] = "{npc:9299} ждет на кладбище чуть восточнее города; надгробие стоит рядом.",
	-- ["{npc:9684}'s lair lies in the jungle north of {npc:9619}, below the eastern cliffs: use {item:11568} there. {npc:9684} is level 56: start at full health."] = "Логово зверя {npc:9684} – в джунглях к северу от {npc:9619}, под восточными утесами: используйте там {item:11568}. {npc:9684} – 56-го уровня: начинайте бой с полным здоровьем.",
	-- ["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999} сидит на юго-восточном склоне вулкана ({area:537}) в середине кратера.",
	-- ["{object:179565}; inside"] = "{object:179565}; внутри",
	-- ["{quest:3444} is in {area:392}"] = "{quest:3444} – здесь: {area:392}",
	-- ["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, если оно еще осталось с первого визита",
	-- ["{quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets: let them pass.\n{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{quest:5154} – один из заплесневелых томов в ратуше. Каждый скелет в городе роняет {quest:5537}.\nОсторожно: скелеты-полководцы ({npc:1788}) и плотоглоты ({npc:1805}) (57, элита) ходят по улицам: пропускайте их.\n{npc:1852} – элита: советуем группу. Он охраняет свою филактерию в центре Андорала.",
	-- ["{quest:6762} in {area:493}: keep it"] = "{quest:6762} ({area:493}): сохраните задание",
	-- ["{quest:6762} in {zone:1450}: keep it"] = "{quest:6762} ({zone:1450}): сохраните задание",
	-- ["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, если с первого визита с равазавра выпала чешуя",
	-- ["{zone:1423}: kill these as you meet them"] = "{zone:1423}: убивайте их по пути",
	-- ["{zone:1449}: kill these as you meet them"] = "{zone:1449}: убивайте их по пути",
	-- ["{zone:1451}: kill these as you meet them"] = "{zone:1451}: убивайте их по пути",
	-- ["{zone:1455} has no druid trainer"] = "В городе {zone:1455} нет учителя друидов",
	-- ["{zone:1455}, where the next guide trains, has no druid trainer"] = "{zone:1455}, где следующий гайд посещает учителей, не имеет учителя друидов",
}
