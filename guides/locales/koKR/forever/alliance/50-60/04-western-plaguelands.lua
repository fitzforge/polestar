-- Korean (koKR): the guide forever/alliance/50-60/04-western-plaguelands (forever/alliance/50-60/04-western-plaguelands.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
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
	["{item:2592}, from your bags"] = "{item:2592}, 가방에서",
	-- {item:4306} Silk Cloth
	["{item:4306}, from your bags"] = "{item:4306}, 가방에서",
	-- {item:4338} Mageweave Cloth
	["{item:4338}, from your bags"] = "{item:4338}, 가방에서",
	-- {item:14047} Runecloth
	["{item:14047}, from your bags"] = "{item:14047}, 가방에서",

	-- Step 2: Laris Geardawdle
	-- {npc:9616} Laris Geardawdle · {object:32356} Hall of Explorers (no name in this language: may be words)
	["{npc:9616}, {object:32356}: fallback if not turned in on 01-burning-steppes"] = "",
	-- {npc:9616} Laris Geardawdle
	["{npc:9616}' next task fills his jars in Un'Goro: skip it."] = "",

	-- Step 3: Tymor
	-- {npc:8507} Tymor · {object:32362} Mystic Ward (no name in this language: may be words)
	["{npc:8507}, {object:32362}: fallback if not turned in on 01-burning-steppes"] = "",

	-- Step 4: Courier Hammerfall
	-- {npc:10877} Courier Hammerfall · {zone:1455} Ironforge · {npc:10838} Commander Ashlam Valorfist · {area:3197} Chillwind Camp
	["{npc:10877} walks the ring of {zone:1455} and sends you to {npc:10838} at {area:3197}."] = "",

	-- Step 5: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "{area:271}(으)로 날아가세요",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455} 비행 조련사",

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
	["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "퓨어하트, 두마, 밸러피스트, 맥도넬은 야영지 한가운데, 비행 조련사 옆에 서 있습니다.",
	-- {npc:11616} Nathaniel Dumah · {area:2277} Plaguewood
	-- was: ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: 흰개미는 나중에 {area:2627}에서 모읍니다"
	["{npc:11616}: the termites come later, in the {area:2277}"] = "",
	-- {npc:10838} Commander Ashlam Valorfist · {area:199} Felstone Field
	["{npc:10838}: the watchtowers stand around Andorhal, on the way to {area:199}"] = "",

	-- Step 13: Argent Officer Pureheart
	-- {quest:5401} Argent Dawn Commission
	["No {quest:5401} yet? Pureheart gives you one here. Wear it in a trinket slot: the Scourge drop Scourgestones only while it is worn."] = "",

	-- Step 14: The Andorhal watchtowers
	["The Andorhal watchtowers"] = "안돌할 감시탑",
	-- {item:12815} Beacon Torch · {area:199} Felstone Field · {npc:7572} Fallen Hero of the Horde
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "야영지 북쪽, 안돌할 외곽의 감시탑 네 곳 아래에서 각각 {item:12815}을(를) 사용하세요.\n주의: 해골 사령관과 살덩어리 골렘(57, 정예)이 안돌할 거리를 돌아다니고, {npc:7572}(59, 정예)이(가) 안돌할과 북부능선 사이를 배회합니다. 마을 가장자리의 탑에만 머물며 그들이 지나가게 두세요."
	["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp, on the way to {area:199}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "{item:12815}(으)로 {npc:10902} 표시",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "{item:12815}(으)로 {npc:10903} 표시",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "{item:12815}(으)로 {npc:10904} 표시",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "{item:12815}(으)로 {npc:10905} 표시",

	-- Step 15: Felstone Field cauldron
	-- {area:199} Felstone Field
	["{area:199} cauldron"] = "{area:199} 가마솥",
	-- {area:199} Felstone Field · {npc:11075} Cauldron Lord Bilemaw · {npc:10778} Janice Felstone · {zone:1453} Stormwind
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["West of Andorhal to {area:199}: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54).\n{npc:10778}'s ghost wanders by the farmhouse at the field's edge, upstairs; her parcel lies inside the house: take it for {zone:1453}, at the end of this guide."] = "",
	-- {npc:10778} Janice Felstone
	["{npc:10778}, upstairs in the farmhouse"] = "",
	-- {object:175894} Janice's Parcel
	["{object:175894}, inside"] = "",
	-- {zone:1453} Stormwind
	["For {zone:1453}: keep it"] = "{zone:1453}용: 보관하세요",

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
	["{area:197}: kill these as you meet them"] = "{area:197}: 만나는 대로 처치하세요",
	-- {item:12846} Argent Dawn Commission · {npc:10411} Eye of Naxxramas
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {item:12846} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "해골 타작꾼과 걸신들린 구울이 야영지 북쪽 들판을 돌아다닙니다. {item:12846}을(를) 착용하고 있으면 이곳의 모든 스컬지가 스컬지석을 떨어뜨립니다(먼저 장신구로 착용하세요).\n주의: 이 언데드들은 멀리서도 알아차리며, 하나를 끌면 근처의 다른 언데드도 싸움에 합류합니다.\n주의: {npc:10411}(3곳 출현, 15분 재생성)은 전투 중이 아닐 때 투명해지며, 전투가 시작되면 바위날개 가고일을 부릅니다.",
	["Scourgestones drop only while you wear it"] = "",
	-- {item:12840} Minion's Scourgestone · {object:92525} Argent Dawn
	["{item:12840} (optional {object:92525} rep while wearing the Commission)"] = "",

	-- Step 19: Marlene Redpath
	-- {area:3197} Chillwind Camp · {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {quest:5142} Little Pamela · {area:2262} Darrowshire
	["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the ghost in {area:2262}, the next stop."] = "",
	-- {npc:10927} Marlene Redpath · {area:2262} Darrowshire
	["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: {area:2262}을(를) 위해 보관하세요",

	-- Step 20: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "{zone:1423}(으)로",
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
	["{npc:10926}'s doll"] = "{npc:10926}의 인형",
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
	["Upstairs"] = "위층",
	-- {npc:10667} Chromie
	["{npc:10667} in Andorhal, later on this loop: keep it"] = "",
	-- {item:12894} Joseph's Wedding Ring
	["{item:12894}, at the monument"] = "기념비의 {item:12894}",

	-- Step 27: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt · {npc:10927} Marlene Redpath
	["{npc:10739} stands by the farm at the {area:202}, north of {npc:10927}."] = "",
	["Inside"] = "내부",

	-- Step 28: Writhing Haunt: kill these as you meet them
	-- {area:202} Writhing Haunt
	["{area:202}: kill these as you meet them"] = "{area:202}: 만나는 대로 처치하세요",
	-- {item:12841} Invader's Scourgestone · {item:12846} Argent Dawn Commission
	-- was: ["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}: 처치할 때 {item:12846}을(를) 착용하세요"
	["{item:12841}: wear the {item:12846} while you kill (optional)"] = "",

	-- Step 30: Diseased Grizzlies
	["Diseased Grizzlies"] = "오염된 불곰",
	-- {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["The Diseased Grizzlies (55-56) roam the woods around the {area:202}, east and north of {npc:10739}."] = "",

	-- Step 31: Mulgris Deepriver
	-- {quest:4986} Glyphed Oaken Branch · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus
	["{quest:4986}: for {npc:4217} on this guide's {zone:1457} stop: keep it"] = "",

	-- Step 32: Kirsta Deepshadow
	-- {area:200} Dalson's Tears · {npc:11610} Kirsta Deepshadow
	["Ride north past {area:200} to Northridge Lumber Mill: {npc:11610} hides at the southern edge of the camp."] = "",

	-- Step 33: The Scarlet Crusade
	["The Scarlet Crusade"] = "붉은십자군",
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
	["Andorhal"] = "안돌할",
	-- {quest:5154} The Annals of Darrowshire · {npc:10996} Fallen Hero · {npc:1852} Araj the Summoner
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	["{quest:5154} is one of the musty tomes in the town hall: enter from the south side to avoid the {npc:10996} (58-60, elite) patrolling outside the northern door.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets, and {npc:1852} (61, elite) stands in the middle of town: stay to the western side and let them pass."] = "",

	-- Step 37: Chromie: The Annals of Darrowshire
	-- {npc:10667} Chromie · {area:200} Dalson's Tears
	["Return to {npc:10667} upstairs in the ruined inn, then ride north-east to {area:200} at 55+."] = "",
	-- {quest:5210} Brother Carlin · {area:2268} Light's Hope Chapel
	["{quest:5210}, at {area:2268}: keep it"] = "{area:2268}의 {quest:5210}: 보관하세요",

	-- Step 38: Dalson's Tears
	-- {area:200} Dalson's Tears · {object:177289} Scourge Cauldron · {quest:5058} Mrs. Dalson's Diary · {npc:10836} Farmer Dalson
	["Ride north-east to {area:200}: clear the {object:177289} south-west of the farmhouse first; {quest:5058} lies in the barn, a wandering skeleton carries the outhouse key, and {npc:10836} (56) waits in the outhouse with the cabinet key."] = "",
	-- {object:175924} Locked Cabinet
	["{object:175924}, in the farmhouse; inside"] = "농가 안의 {object:175924}, 안",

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
	["Andorhal's grain silos"] = "안돌할의 곡물 창고",
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "마을 북쪽의 곡물 창고마다 {item:12627}을(를) 사용해 시간의 기생충({npc:10717})을 하나씩 끌어내십시오.\n주의: 시간의 기생충은 55-57레벨입니다: 거리의 해골 전쟁군주({npc:1788})와 살점 골렘({npc:1805})(57, 정예)에게서 떨어져 창고 하나씩 끌어내십시오."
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
	["{area:202} cauldron"] = "{area:202} 가마솥",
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
	["{item:15785}; below ground"] = "",

	-- Step 57: Light's Hope Chapel
	-- {npc:11063} Carlin Redpath · {npc:11038} Caretaker Alen
	["Back east to {npc:11063} and {npc:11038} at the chapel."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}, by the graves south of the chapel: {npc:11140} is in {area:2627}, ahead on this ride"] = "",

	-- Step 58: Aurora Skycaller
	-- {area:2276} Quel'Lithien Lodge · {area:2277} Plaguewood
	["Ride north-west to {area:2276}, at the edge of the {area:2277}."] = "북서쪽 {area:2277} 가장자리의 {area:2276}(으)로 가세요.",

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
	["Listen to his story"] = "그의 이야기를 들으세요",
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
	["The lake for {quest:5845}"] = "{quest:5845}용 호수",

	-- Step 72: Of Lost Honor
	["Underwater"] = "물속",

	-- Step 73: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {zone:1422} Western Plaguelands
	["West across the zone to {npc:1855}'s hut on the way back to the {zone:1422}."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow · {area:3197} Chillwind Camp
	["{quest:5846}: {npc:11936} stands at {area:2298}, south of Andorhal on the way back to {area:3197}"] = "",

	-- Step 74: Radley and Durgen
	-- was: ["Radley and Durgen"] = "래들리와 드루겐"
	["Radley and Durgen"] = "",
	-- {zone:1422} Western Plaguelands · {npc:11613} Huntsman Radley · {npc:11610} Kirsta Deepshadow · {npc:11611} Cavalier Durgen · {area:190} Hearthglen
	["Cross back into the {zone:1422} and ride north-west to Northridge Lumber Mill (now at 56+): {npc:11613} (56) walks the camp east of {npc:11610} and {npc:11611} (57) guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "",

	-- Step 75: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow
	["{npc:11610} hides at the lumber camp's edge."] = "{npc:11610}은(는) 벌목지 가장자리에 숨어 있습니다.",

	-- Step 76: Hearthglen overlook
	-- {area:190} Hearthglen
	["{area:190} overlook"] = "{area:190} 전망 지점",
	-- {area:190} Hearthglen
	["Climb the hill west of {area:190} to look down on the town.\nCareful: Sentinels posted at the gate can detect stealthed players. Additional sentinels are found within the town, and an elite walks a patrol route nearby."] = "{area:190} 서쪽 언덕을 올라 마을을 내려다보세요.\n주의: 관문에 배치된 파수병은 은신한 플레이어를 발견할 수 있습니다. 마을 안에 파수병이 더 있고, 근처를 순찰하는 정예가 있습니다.",

	-- Step 78: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {npc:11078} Cauldron Lord Soulwrath · {area:2298} Caer Darrow
	["Optional: {area:201} lies south-east of Northridge. {npc:11078} is level 58 and hits hard solo at 56 — clear him if you are 57+ or with a partner, or skip straight to {area:2298}."] = "",
	-- {npc:11053} High Priestess MacDonnell · {area:3197} Chillwind Camp
	["For {npc:11053} at {area:3197}, next"] = "",

	-- Step 79: Davil's Libram
	-- {item:12954} Davil's Libram · {area:190} Hearthglen · {npc:1839} Scarlet High Clerist
	-- plural, as words: Scarlet Paladins = {npc:1834} Scarlet Paladin
	["Careful: Scarlet Paladins (55-56) and priests guard {item:12954} inside {area:190}'s town hall. They are elite, and a {npc:1839} (63, elite) stands near the book. Go in with your group; stay out of the Clerist's reach."] = "주의: 붉은십자군 성기사(55-56)와 사제가 {area:190} 마을회관 안의 {item:12954}을(를) 지킵니다. 그들은 정예이고, {npc:1839}(63, 정예)이(가) 책 근처에 서 있습니다. 파티와 함께 들어가고 클러리스트의 손이 닿지 않는 곳에 있으세요.",
	-- {item:12954} Davil's Libram
	["{item:12954}; inside"] = "{item:12954}; 안에",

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
	["{area:3197} flight master"] = "{area:3197} 비행 조련사",

	-- Step 86: Stormwind
	-- {npc:10778} Janice Felstone · {npc:10782} Royal Factor Bathrilor · {object:2096} Trade District · {npc:3520} Ol' Emma · {npc:14722} Clavicus Knavingham · {item:14047} Runecloth
	["{npc:10778}'s parcel goes to {npc:10782} in the {object:2096}, then {npc:3520} takes her own errand on the canals. {npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "",
	-- {npc:3520} Ol' Emma
	["{npc:3520}, who walks the canals"] = "{npc:3520}, 운하를 걸어다님",
	-- {npc:10778} Janice Felstone · {zone:1422} Western Plaguelands
	["Emma's charm goes back to {npc:10778} in the {zone:1422}, behind you now: skip it."] = "",
	-- {npc:14722} Clavicus Knavingham · {object:2096} Trade District
	["{npc:14722}, in the {object:2096}"] = "{npc:14722}, {object:2096} 안",

	-- Step 87: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}(으)로 비행",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} 비행 조련사",

	-- Step 88: Boat to Theramore
	-- {zone:1452} Winterspring · {zone:1448} Felwood · {zone:2482} Mount Hyjal
	["Take the boat to Theramore to finish your level 55-57 Un'Goro, {zone:1452} and {zone:1448} quests before {zone:2482}."] = "",

	-- Step 89: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	-- was: ["Fly to {area:976}"] = "{area:976}(으)로 날아가기"
	["Fly to {area:976}"] = "",
	-- {area:976} Gadgetzan · {quest:4005} Aquementas
	["Fly south from Theramore to {area:976} for {quest:4005} and Un'Goro's level 55-56 finishes."] = "",

	-- Step 90: Gadgetzan: Pawn Captures Queen
	-- {area:976} Gadgetzan · {quest:4507} Pawn Captures Queen · {npc:5594} Alchemist Pestlezugg · {npc:10041} Gorishi Hive Queen · {npc:5411} Krinkle Goodsteel
	["Before riding out from {area:976}, grab {quest:4507} from {npc:5594} inside town for the {npc:10041} (level 56) in southern Un'Goro, and hand Arbington's note to {npc:5411}."] = "",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, 내부",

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
	["Below ground"] = "지하",

	-- Step 96: Slithering Scar: Pawn Captures Queen
	-- {area:540} Slithering Scar · {npc:10041} Gorishi Hive Queen
	["Ride south-west into the {area:540} hive to the crystal chamber: triggering the lure beside the crystal calls out waves of Gorishi guards before the {npc:10041} (56) appears."] = "",
	-- {item:11833} Gorishi Queen Lure
	["{item:11833}, at the crystal"] = "",

	-- Step 97: Marshal's Refuge: Linken's Adventure
	-- {area:541} Marshal's Refuge · {quest:4005} Aquementas · {npc:9117} J.D. Collie · {npc:8737} Linken
	["Ride north-west to {area:541} and hand in {quest:4005} to {npc:9117} in the cave behind {npc:8737}."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, 지하",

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
	["Fly to {area:2255}"] = "{area:2255}(으)로 날아가기",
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
	["Pristine Yeti Horns"] = "온전한 설인 뿔",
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
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: 여기 돌아다닙니다: 지도에서 원 안을 보세요",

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
	["{npc:9518}, below ground"] = "{npc:9518}, 지하",
	-- {npc:11020} Remains of Trey Lightforge
	["{npc:11020}, below ground"] = "{npc:11020}, 지하",

	-- Step 135: Shadow Hold: A Final Blow
	-- {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan
	["Continue into {area:1770}'s deepest chamber for {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57). Clear nearby cultists first."] = "",
	-- {npc:9861} Moora
	["{npc:9861}, below ground"] = "{npc:9861}, 지하",
	-- {npc:9860} Salia
	["{npc:9860}, below ground"] = "{npc:9860}, 지하",
	-- {npc:9517} Shadow Lord Fel'dan
	["{npc:9517}; below ground"] = "{npc:9517}; 지하",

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
	["{npc:9116}, inside"] = "{npc:9116}, 내부",
	-- {quest:4441} Felbound Ancients · {zone:1457} Darnassus
	["{quest:4441}: fill the vial at the Temple of the Moon in {zone:1457}"] = "",

	-- Step 140: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "{area:702}(으)로 날아가기",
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
	["{npc:4217}, upstairs"] = "{npc:4217}, 위층",

	-- Step 149: Fly to Astranaar: Felbound Ancients
	-- {area:415} Astranaar · {quest:4441} Felbound Ancients
	["Fly to {area:415}: {quest:4441}"] = "",
	-- {area:702} Rut'theran Village · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {quest:4441} Felbound Ancients · {quest:4442} Purified! · {area:2255} Everlook
	["Step back through the portal to {area:702}, fly to {area:415} and ride north to the {area:2479} to hand in {quest:4441} and {quest:4442} before hearthing to {area:2255}."] = "",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "{area:702} 비행 조련사",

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
	-- ["After the farm's keys: the {object:177289} stands just south-west of the farmhouse, and its Cauldron Lord beside it carries the key."] = "농장 열쇠를 얻은 뒤: {object:177289}은(는) 농가 바로 남서쪽에 있고, 그 옆의 가마솥군주가 열쇠를 가지고 있습니다.",
	-- ["Andorhal Watches"] = "안돌할 시계",
	-- ["Back north to the {area:202}: the cauldron offers its own task now. The ghouls nearby drop Somatic Intensifiers."] = "북쪽 {area:202}(으)로 돌아가세요. 이제 가마솥이 직접 퀘스트를 줍니다. 근처 구울들이 체세포 강화물질을 떨어뜨립니다.",
	-- ["Back to {npc:7775}'s camp, just south-east of {npc:7765}: the {item:11242} buys three Videre Elixirs. Keep them: {npc:9298} takes one, and {npc:9299} in {area:976} shows himself only to someone who has drunk one."] = "{npc:7765} 바로 남동쪽의 {npc:7775} 야영지로 돌아가세요. {item:11242}(으)로 비데레 비약 세 개를 받습니다. 보관하세요. {npc:9298}이(가) 하나를 가져가며, {area:976}의 {npc:9299}은(는) 비약을 마신 사람에게만 모습을 드러냅니다.",
	-- ["Below ground"] = "지하",
	-- ["Boat to {area:1108}"] = "배를 타고 {area:1108}(으)로",
	-- ["Boat to {area:150}"] = "배를 타고 {area:150}(으)로",
	-- ["Bones and equipment"] = "뼈와 장비",
	-- ["Buy one {item:13320} from {npc:11056} for Felstone's cauldron, right before you go: the quickeners vanish after 30 minutes."] = "출발 직전에 펠스톤 가마솥에 쓸 {item:13320} 하나를 {npc:11056}에게서 구입하세요. 촉매제는 30분 후에 사라집니다.",
	-- ["Buy two more Arcane Quickeners for the {area:202}'s and Dalson's cauldrons, and ride straight there: they vanish after 30 minutes."] = "{area:202} 가마솥과 달슨 가마솥에 쓸 비전 촉매제를 두 개 더 구입하고 곧장 가세요. 촉매제는 30분 후에 사라집니다.",
	-- ["Careful: the Frenzied Plaguehounds are 57-58: pull them one at a time."] = "주의: 광포한 역병사냥개는 57-58레벨이니 하나씩 끌어서 잡으세요.",
	-- ["Climb the hill west of {area:190} to look down on the town."] = "{area:190} 서쪽 언덕에 올라 마을을 내려다보세요.",
	-- ["Cross the river east to the {area:2261}, the crypt in the south-west of the zone. The {object:177667} lies inside: its key is on {npc:12248} in the far north-east, done in the next guide.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "강을 건너 동쪽, 지역 남서쪽의 지하 묘지인 {area:2261}으로 가세요. {object:177667}은(는) 그 안에 있습니다. 열쇠는 북동쪽 끝의 {npc:12248}이(가) 가지고 있으며, 다음 가이드에서 처리합니다.\n주의: 머큐시오와 함께 정예가 아닌 몹 약 네 마리가 나옵니다. 그 자리에 나타나지 않고 무덤으로 걸어옵니다.",
	-- ["Cross the river west to {npc:1855}'s hut."] = "강을 건너 서쪽 {npc:1855}의 오두막으로 가세요.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "분화구 남쪽을 가로질러 비탈 옆의 {npc:9619}에게 가세요.",
	-- ["Diseased Wolves"] = "역병에 걸린 늑대",
	-- ["Dredge Crushers dig further west; Stonelash Pincers, Flayers and Rock Stalkers hunt the same sands."] = "{npc:11741}은(는) 더 서쪽을 파고, {npc:11736}, 돌꼬리채찍전갈, {npc:11739}이(가) 같은 모래밭에서 사냥합니다.",
	-- ["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around."] = "{npc:11740}은(는) 요새 북서쪽 모래언덕을 파고, {npc:11735}와(과) {npc:11738}은(는) 사방을 돌아다닙니다.",
	-- ["Eastern Pylon and the crate"] = "동쪽 수정탑과 상자",
	-- ["Ends with {npc:9298} in {area:618}: keep it"] = "{area:618}의 {npc:9298}에게서 끝납니다: 보관하세요",
	-- ["Ends with {npc:9298} in {zone:1452}: keep it"] = "{zone:1452}의 {npc:9298}에게서 끝납니다: 보관하세요",
	-- ["Escort {npc:9999}"] = "{npc:9999} 호위",
	-- ["Fly from {area:976} to {area:541}. {npc:8737} stands at the back of the refuge; {npc:9117} is in the cave behind him.\n{npc:9997}'s friend {npc:9999} has gone missing."] = "{area:976}에서 {area:541}(으)로 날아가세요. {npc:8737}은(는) 피난처 안쪽에 있고, {npc:9117}은(는) 그 뒤 동굴에 있습니다.\n{npc:9997}의 친구 {npc:9999}이(가) 실종되었습니다.",
	-- ["Fly to Theramore"] = "테라모어 섬으로 비행",
	-- ["Fly to {area:1537}"] = "{area:1537}(으)로 비행",
	-- ["Fly to {area:2255}"] = "{area:2255}(으)로 날아가기",
	-- ["Fly to {area:2268}"] = "{area:2268}(으)로 날아가기",
	-- ["Fly to {area:3197}"] = "{area:3197}(으)로 비행",
	-- ["Fly to {area:392}"] = "{area:392}(으)로 비행",
	-- ["Fly to {area:392}."] = "{area:392}(으)로 날아가세요.",
	-- ["Fly to {area:442}"] = "{area:442}(으)로 비행",
	-- ["Fly to {area:541}"] = "{area:541}(으)로 날아가기",
	-- ["Fly to {area:976}"] = "{area:976}(으)로 날아가기",
	-- ["For the druids of {zone:1457}: keep it"] = "{zone:1457}의 드루이드용: 보관하세요",
	-- ["For {area:1377}: keep it"] = "{area:1377}용: 보관하세요",
	-- ["For {area:3197}: keep it"] = "{area:3197}에 쓸 것: 보관하세요",
	-- ["For {npc:11053} at {area:3197}, at the end of this guide"] = "이 가이드 마지막에 {area:3197}의 {npc:11053}에게 가져갑니다",
	-- ["For {zone:1448}: keep it"] = "{zone:1448}용: 보관하세요",
	-- ["For {zone:1451}: keep it"] = "{zone:1451}용: 보관하세요",
	-- ["From {area:392}, fly to {area:2255} and ride south to {area:2250}."] = "{area:392}에서 {area:2255}(으)로 날아간 뒤 남쪽 {area:2250}(으)로 가세요.",
	-- ["From {area:702}, fly to {area:1116}."] = "{area:702}에서 {area:1116}(으)로 날아가세요.",
	-- ["Hearth to {area:392} (bound there earlier on this guide), then fly on to {area:976}."] = "귀환석으로 {area:392}에 가서(이 가이드 앞부분에서 귀환 장소로 설정함) {area:976}(으)로 날아가세요.",
	-- ["Horgus' skull lies at {area:2624} and Marduk's sword in the {area:2623}, each where ghosts fight; grown Plaguehounds hunt the plains between."] = "호르구스의 해골은 {area:2624}에, 마르두크의 검은 {area:2623}에 있으며, 둘 다 유령들이 싸우는 곳입니다. 다 자란 역병사냥개가 그 사이 평원을 사냥합니다.",
	-- ["Into {zone:1451}"] = "{zone:1451}(으)로",
	-- ["MacDonnell's next task, {area:201}'s cauldron, waits for the {zone:1451} guide's Plaguelands leg: take it then."] = "맥도널의 다음 임무인 {area:201}의 가마솥은 {zone:1451} 가이드의 역병지대 구간에서 하니 그때 수락하세요.",
	-- ["More watches"] = "추가 시계",
	-- ["North to the refuge, for the quests the first Un'Goro visit left: {npc:9618} stands just outside and {npc:9117} in the cave at the back; the expedition's other three wait for your next stop here."] = "북쪽 피난처로 가서 첫 운고로 방문 때 남은 퀘스트를 처리하세요. {npc:9618}은(는) 바로 바깥에, {npc:9117}은(는) 안쪽 동굴에 있습니다. 탐험대의 나머지 세 명은 다음 방문 때 처리합니다.",
	-- ["Northern Pylon"] = "북쪽 수정탑",
	-- ["On {npc:7583}"] = "{npc:7583}에게",
	-- ["Portal to {zone:1438}"] = "{zone:1438}행 차원문",
	-- ["Radley and Durgen"] = "래들리와 드루겐",
	-- ["Ranshalla in {zone:1452}: keep it"] = "{zone:1452}의 란샬라: 보관하세요",
	-- ["Ride back south to the camp."] = "남쪽 야영지로 돌아가세요.",
	-- ["Ride back south-west to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "남서쪽으로 돌아가 {area:2738}의 {area:2742} 탑으로 가세요. 탑에 올라 딱딱한 실리시드 조각을 노리고 나타나는 잠복꾼을 처치하세요.",
	-- ["Ride back to {area:3197} and fly to {area:150}, take the boat to {area:442} and fly to {area:702}; the portal leads up to {zone:1457}."] = "{area:3197}(으)로 돌아가 {area:150}(으)로 날아간 다음, 배를 타고 {area:442}(으)로 가서 {area:702}(으)로 날아가세요. 차원문을 타면 {zone:1457}(으)로 올라갑니다.",
	-- ["Ride down the ramp into the crater: {npc:9619} camps at its foot."] = "비탈을 내려가 분화구로 가세요. {npc:9619}은(는) 비탈 아래에 진을 치고 있습니다.",
	-- ["Ride east to the border river: {npc:1855} lives in a small hut on the bank."] = "동쪽 경계의 강으로 가세요. {npc:1855}은(는) 강둑의 작은 오두막에 삽니다.",
	-- ["Ride east to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "동쪽으로 {area:2738}의 {area:2742} 탑으로 가세요. 탑에 올라 딱딱한 실리시드 조각을 노리고 나타나는 잠복꾼을 처치하세요.",
	-- ["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "동쪽으로 {area:1943}까지 가세요. 로봇은 고릴라들 사이에 서 있습니다. 그곳의 깊은 동굴에는 들어가지 마세요.",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "동쪽으로 {area:537}까지 가서 올라간 뒤, 꼭대기 근처 용암 분출구에서 {npc:10541}을(를) 사용하세요.",
	-- ["Ride east to {npc:13220}."] = "동쪽으로 {npc:13220}에게 가세요.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "동쪽을 따라 북쪽의 고릴라 고원으로 가세요. 55레벨 고릴라 {npc:9622}은(는) 가장 깊은 동굴에 있습니다. 먼저 동굴 입구의 고릴라를 정리하세요.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "북쪽으로 {area:2627}까지 가세요. {npc:12384}은(는) 무너진 오두막에 살고, 그의 영수증 장부는 근처의 무너진 여관에 있습니다.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby.\nCareful: the Frenzied Plaguehounds north-east of the hut are 57-58, a level or two over you: pull them one at a time."] = "북쪽으로 {area:2627}까지 가세요. {npc:12384}은(는) 무너진 오두막에 살고, 그의 영수증 장부는 근처의 무너진 여관에 있습니다.\n주의: 오두막 북동쪽의 광포한 역병사냥개는 57-58레벨로 자신보다 한두 레벨 높으니 하나씩 끌어서 잡으세요.",
	-- ["Ride north up the road to the Northridge lumber mill; {npc:11610} hides at the camp's edge."] = "북쪽 길을 따라 북마루 벌목지로 가세요. {npc:11610}은(는) 벌목지 가장자리에 숨어 있습니다.",
	-- ["Ride north-west to the Dalson farm. The diary lies in the barn; a wandering skeleton carries the outhouse key, and {npc:10836} waits in the outhouse with the cabinet key."] = "북서쪽 달슨 농장으로 가세요. 일기는 헛간에 있고, 떠도는 해골이 옥외 화장실 열쇠를 가지고 있으며, {npc:10836}은(는) 옥외 화장실에서 진열장 열쇠를 가지고 기다립니다.",
	-- ["Ride south to {area:201}, where {npc:11078} guards the cauldron."] = "남쪽 {area:201}(으)로 가세요. {npc:11078}이(가) 가마솥을 지킵니다.",
	-- ["Ride south-west to the camp."] = "남서쪽 야영지로 가세요.",
	-- ["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "남서쪽으로 {area:1938}의 {npc:7771} 야영지로 가세요.",
	-- ["Ride west along the road to the hot springs."] = "길을 따라 서쪽 온천으로 가세요.",
	-- ["Ride west into the Ravenwind Ruins: {npc:7774} hides in the small round building at the back. Open the chest beside her for {item:9189}: it lasts 15 minutes, like the quest."] = "서쪽 레이븐윈드 폐허로 가세요. {npc:7774}은(는) 안쪽의 작고 둥근 건물에 숨어 있습니다. 그녀 옆의 상자를 열어 {item:9189}을(를) 얻으세요. 퀘스트처럼 15분간 지속됩니다.",
	-- ["Ride west past {area:541} and south down the western side to {area:543}: {npc:10302} the goblin sits by the water."] = "서쪽으로 {area:541}을(를) 지나 서쪽을 따라 남쪽의 {area:543}까지 가세요. 고블린 {npc:10302}이(가) 물가에 앉아 있습니다.",
	-- ["Ride west to {area:2627}. Plaguehound Runts, Plaguebats and Carrion Grubs roam its woods; fill the {item:15042} at the big termite mounds and kill the Frenzied Plaguehounds further north."] = "서쪽으로 {area:2627}까지 가세요. 숲에는 {npc:8596}, {npc:8600}, {npc:8603}이(가) 돌아다닙니다. 큰 흰개미 둔덕에서 {item:15042}을(를) 채우고, 더 북쪽에서 {npc:8598}을(를) 처치하세요.",
	-- ["Scare {npc:7583} with {item:12928}"] = "{item:12928}(으)로 {npc:7583} 겁주기",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {quest:5401} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "해골 타작꾼과 걸신들린 구울이 야영지 북쪽 들판을 돌아다닙니다. {quest:5401}을(를) 착용하고 있으면 이곳의 모든 스컬지가 스컬지석을 떨어뜨립니다(먼저 장신구로 착용하세요).\n주의: 이 언데드들은 멀리서도 알아차리며, 하나를 끌면 근처의 다른 언데드도 싸움에 합류합니다.\n주의: {npc:10411}(3곳 출현, 15분 재생성)은 전투 중이 아닐 때 투명해지며, 전투가 시작되면 바위날개 가고일을 부릅니다.",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones."] = "해골 타작꾼과 걸신들린 구울이 야영지 북쪽 들판을 배회합니다. 이곳의 스컬지는 모두 스컬지석을 떨어뜨립니다.",
	-- ["Small lockboxes lie in the rubble all over Andorhal; each holds a watch."] = "안돌할 곳곳의 잔해 속에 작은 금고가 있고, 각각 시계가 하나씩 들어 있습니다.",
	-- ["Take the boat to the mainland and ride north-east past the {area:1119} to {npc:7775}'s camp. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "배를 타고 본토로 건너가 {area:1119}을(를) 지나 북동쪽 {npc:7775}의 야영지로 가세요. 그는 {item:11242}(으)로 {item:11243}을(를) 만듭니다. 비약을 하나 얻으려면 그의 심부름을 수락하세요.",
	-- ["Take the boat to the mainland and ride north-east to {npc:14637}'s camp by the {area:1119}."] = "배를 타고 본토로 건너가 북동쪽 {area:1119} 옆에 있는 {npc:14637}의 야영지로 가세요.",
	-- ["Temple of the Moon"] = "달의 신전",
	-- ["Ten {item:11040} from the {item:11020}"] = "{item:11020}에서 {item:11040} 10개",
	-- ["The Gorishi hive"] = "고리쉬 벌집",
	-- ["The Scarlet Medics, Hunters, Knights and Mages patrol the lumber camp and the road toward {area:190}."] = "붉은십자군 의무병, 붉은십자군 사냥꾼, 붉은십자군 기사, 붉은십자군 마법사가 벌목지와 {area:190}(으)로 가는 길을 순찰합니다.",
	-- ["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "타르 야수와 타르 군주는 분화구로 내려가는 길에 있는 피난처 남쪽의 {area:538}에서 뒹굴고 있습니다.",
	-- ["The cauldron now offers its own task; the skeletons around it drop Osseous Agitators."] = "이제 가마솥이 직접 퀘스트를 줍니다. 주변 해골들이 골성 교반기를 떨어뜨립니다.",
	-- ["The cauldron sits at the {area:202}, by {npc:10739}' farm."] = "가마솥은 {npc:10739}의 농장 옆 {area:202}에 있습니다.",
	-- ["The crater"] = "분화구",
	-- ["The fields"] = "들판",
	-- ["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "비행은 {area:702}에 착지합니다. {npc:7916}은(는) 비행 마스터에서 북서쪽으로 조금 걸어간 곳에 서 있습니다.",
	-- ["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "고릴라는 수정탑 바로 동쪽의 {area:1943}에 삽니다. 여기 올라온 김에 지금 {npc:9619}에게 줄 가죽을 모으세요. 가장 깊은 동굴에는 들어가지 마세요. {npc:9622}은(는) 55레벨입니다.\n주의: 운고로 고릴라(50-51레벨)는 생명력이 25%로 떨어지면 20미터 안의 동료를 불러 도움을 요청합니다. 이 지역에는 고릴라로 가득한 동굴이 있어, 그곳에서 싸우면 많은 적이 몰려듭니다.",
	-- ["The next guide starts here in {area:392} and flies on to {area:976}."] = "다음 가이드는 여기 {area:392}에서 시작해 {area:976}(으)로 날아갑니다.",
	-- ["The pelts come from the gorillas on {area:1943}"] = "가죽은 {area:1943}의 고릴라에게서 모읍니다",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "수정탑은 {npc:9684}의 굴 위 동쪽 절벽에 있습니다. 탐험대의 {item:11113}은(는) 동쪽 밀림의 버려진 야영지에 있습니다.",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}."] = "수정탑은 피난처 동쪽 비탈에 있습니다. 주변 비탈을 맴도는 {npc:9166}은(는) {npc:9997}의 퀘스트에 포함됩니다.",
	-- ["The pylon stands on the western cliffs."] = "수정탑은 서쪽 절벽에 있습니다.",
	-- ["The shrunken giants roam the {area:1119}; the sea elementals wade along the coast to the west."] = "축소된 거인들은 {area:1119}을(를) 돌아다니고, 바다 정령들은 서쪽 해안을 따라 물속을 걷습니다.",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "인형 조각 세 개는 {area:2262}의 무너진 집들에 있습니다. 하나를 주울 때 유령이 나타날 수 있습니다. 조각을 합쳐 인형을 만드세요.",
	-- ["The tortured druids and sentinels haunt the ruined village south-west of {npc:13220}."] = "고통받는 드루이드와 고통받는 파수꾼이 {npc:13220} 남서쪽의 폐허가 된 마을을 떠돕니다.",
	-- ["The wooden sign beside {npc:9997}"] = "{npc:9997} 옆의 나무 표지판",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {area:2742} tower"] = "{area:2742} 탑",
	-- ["The {item:11242} grows inside a ruined building north of {npc:7765}: climb in through the break in its wall from the ledge beside it."] = "{item:11242}은(는) {npc:7765} 북쪽의 무너진 건물 안에서 자랍니다. 옆의 바위턱에서 벽의 갈라진 틈으로 들어가세요.",
	-- ["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417}은(는) {npc:9619}의 야영지에서 서쪽으로 조금만 가면 있습니다.",
	-- ["The {zone:1457}, {zone:1450} and {zone:1455} stops are for players coming from the previous guides with their quests; opened with none of those quests in the log, the guide starts at {area:3197}."] = "{zone:1457}, {zone:1450}, {zone:1455} 정거장은 이전 가이드에서 퀘스트를 가지고 온 플레이어를 위한 것입니다. 그 퀘스트 없이 가이드를 열면 {area:3197}에서 시작합니다.",
	-- ["Umber in {area:493}: keep it"] = "{area:493}의 움버: 보관하세요",
	-- ["Umber in {zone:1450}: keep it"] = "{zone:1450}의 움버: 보관하세요",
	-- ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "마을 북쪽의 곡물 창고마다 {item:12627}을(를) 사용해 시간의 기생충({npc:10717})을 하나씩 끌어내십시오.\n주의: 시간의 기생충은 55-57레벨입니다: 거리의 해골 전쟁군주({npc:1788})와 살점 골렘({npc:1805})(57, 정예)에게서 떨어져 창고 하나씩 끌어내십시오.",
	-- ["Use the {item:12627} by the grain silos to draw out Temporal Parasites. {quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}."] = "곡물 저장고 옆에서 {item:12627}을(를) 사용해 시간의 기생충을 끌어내세요. {quest:5154}은(는) 시청에 있는 낡은 책 중 하나입니다. 마을의 모든 해골이 {quest:5537}을(를) 떨어뜨립니다.",
	-- ["Use the {item:12627} by the grain silos to draw out Temporal Parasites. {quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: the Temporal Parasites are 55-57, and Skeletal Warlords and Flesh Golems (57, elites) walk the streets: draw the parasites out by the silos, one at a time, and let the elites pass."] = "곡물 저장고 옆에서 {item:12627}을(를) 사용해 시간의 기생충을 끌어내세요. {quest:5154}은(는) 시청에 있는 낡은 책 중 하나입니다. 마을의 모든 해골이 {quest:5537}을(를) 떨어뜨립니다.\n주의: 시간의 기생충은 55-57레벨이고, 해골 사령관과 살덩어리 골렘(57, 정예)이 거리를 돌아다닙니다. 저장고 옆에서 기생충을 하나씩 끌어내고, 정예는 지나가게 두세요.",
	-- ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp."] = "야영지 북쪽, 안돌할 가장자리에 있는 네 감시탑 아래에서 각각 {item:12815}을(를) 사용하세요.",
	-- ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "야영지 북쪽, 안돌할 외곽의 감시탑 네 곳 아래에서 각각 {item:12815}을(를) 사용하세요.\n주의: 해골 사령관과 살덩어리 골렘(57, 정예)이 안돌할 거리를 돌아다니고, {npc:7572}(59, 정예)이(가) 안돌할과 북부능선 사이를 배회합니다. 마을 가장자리의 탑에만 머물며 그들이 지나가게 두세요.",
	-- ["Walk into {area:1769} and take the {area:493} branch of the tunnel to {area:2361}."] = "{area:1769}에 들어가 터널의 {area:493} 갈림길을 따라 {area:2361}(으)로 가세요.",
	-- ["Walk into {area:1769} and take the {zone:1450} branch of the tunnel to {area:2361}."] = "{area:1769}에 들어가 터널의 {zone:1450} 갈림길을 따라 {area:2361}(으)로 가세요.",
	-- ["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle."] = "분화구 남쪽을 가로질러 서쪽으로 가세요. 남서쪽 스테고돈들 사이 땅에 공룡 뼈가 놓여 있습니다. 스테고돈은 정예이니 그 주변에서 뼈를 줍고, 나머지는 디메트라돈에게서 얻으세요. 탐험대의 {item:11112}은(는) 남서쪽 밀림에 있습니다.",
	-- ["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "분화구 남쪽을 따라 서쪽으로 가세요. 고리시 벌집이 그곳을 채우고 있습니다. 애벌레가 매달린 방인 부화장에 긁개 유리병을 사용하세요.",
	-- ["Western & {zone:1423}"] = "서부 역병지대 & {zone:1423}",
	-- ["Western Pylon"] = "서쪽 수정탑",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "경로의 이전 방문 때 이것을 놓쳤습니다. 지금 이것부터 합니다. 금방 끝나며 뒤에 이어지는 퀘스트를 열어 줍니다.",
	-- ["Zapped giants and sea elementals"] = "축소된 거인과 바다 정령",
	-- ["grind on {npc:11740}"] = "{npc:11740} 사냥",
	-- ["grind on {npc:1796} at the {area:202}, {zone:1422}"] = "{zone:1422} {area:202}에서 {npc:1796} 사냥",
	-- ["their trainers are in {zone:1457} too"] = "이들의 상급자도 {zone:1457}에 있습니다",
	-- ["{area:150} flight master"] = "{area:150} 비행 조련사",
	-- ["{area:1942}: kill these as you meet them"] = "{area:1942}: 만나는 대로 처치하세요",
	-- ["{area:1943}: kill these as you meet them"] = "{area:1943}: 만나는 대로 처치하세요",
	-- ["{area:200} cauldron"] = "{area:200} 가마솥",
	-- ["{area:201} cauldron"] = "{area:201} 가마솥",
	-- ["{area:2277}: kill these as you meet them"] = "{area:2277}: 만나는 대로 처치하세요",
	-- ["{area:348} flight master"] = "{area:348} 비행 조련사",
	-- ["{area:392} flight master"] = "{area:392} 비행 조련사",
	-- ["{area:442} flight master"] = "{area:442} 비행 조련사",
	-- ["{area:489} flight master"] = "{area:489} 비행 조련사",
	-- ["{area:538}: kill these as you meet them"] = "{area:538}: 만나는 대로 처치하세요",
	-- ["{area:976} flight master"] = "{area:976} 비행 조련사",
	-- ["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}: 처치할 때 {item:12846}을(를) 착용하세요",
	-- ["{item:12841}: wear the {quest:5401} while you kill"] = "{item:12841}: 처치할 때 {quest:5401}을(를) 착용하세요",
	-- ["{item:12954} lies in the town hall of {area:190}, west of {npc:1855}: the Scarlet guards stand close together."] = "{item:12954}은(는) {npc:1855} 서쪽 {area:190}의 시청에 있습니다. 붉은십자군 경비병들이 가까이 붙어 서 있습니다.",
	-- ["{item:12955} lies east of the barn at {area:201}."] = "{item:12955}은(는) {area:201}의 헛간 동쪽에 있습니다.",
	-- ["{item:13320}, from {npc:11056}"] = "{npc:11056}에게서 {item:13320}",
	-- ["{item:14613}, from {npc:11886} (57, elite): grouping up is advised"] = "{item:14613}: {npc:11886}(57, 정예)에게서. 파티를 권장합니다",
	-- ["{npc:10300}: her escort comes later on the route"] = "{npc:10300}: 호위 퀘스트는 경로 후반에 합니다",
	-- ["{npc:10667} waits in the ruined inn on the west side of Andorhal."] = "{npc:10667}은(는) 안돌할 서쪽의 무너진 여관에서 기다립니다.",
	-- ["{npc:10739} stands by the farm at the {area:202}, north-east of the fields."] = "{npc:10739}은(는) 들판 북동쪽, {area:202}의 농장 옆에 있습니다.",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "{npc:10778}의 유령은 {area:200} 서쪽, {area:199}의 농가 근처를 떠돕니다. 소포는 농가 안에 있습니다.",
	-- ["{npc:10878} and {npc:7740} stand by the Temple of the Moon; fill {item:11682} at the moonwell inside."] = "{npc:10878}와(과) {npc:7740}은(는) 달의 신전 옆에 있습니다. 안쪽 달샘에서 {item:11682}을(를) 채우세요.",
	-- ["{npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path now; the {zone:2482} guide flies to {area:493}, and the {zone:1451} guide comes back here."] = "{area:493}의 비행 조련사 {npc:10897}은(는) 호수 남쪽, {area:2361} 밖에 있습니다. 지금 비행 경로를 익혀 두세요. {zone:2482} 가이드에서 {area:493}(으)로 날아가고, {zone:1451} 가이드에서 이곳으로 돌아옵니다.",
	-- ["{npc:10927}'s farmhouse stands on the hill east of the camp; {npc:10936}'s monument is just north of it."] = "{npc:10927}의 농가는 야영지 동쪽 언덕 위에 있고, {npc:10936}의 기념비는 바로 그 북쪽에 있습니다.",
	-- ["{npc:11038}, by the graves south of the chapel"] = "예배당 남쪽 무덤 옆의 {npc:11038}",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "{npc:11063}의 다음 임무는 {area:2264}의 57-60레벨 스컬지 사이에서 해야 하니 건너뛰세요.",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075}이(가) 안돌할 서쪽 {area:199}의 가마솥을 지킵니다.",
	-- ["{npc:11140} stands by Augustus' hut in {area:2627}."] = "{npc:11140}은(는) {area:2627}의 아우구스투스 오두막 옆에 있습니다.",
	-- ["{npc:11610}'s next task, {npc:11613} and {npc:11611}, waits for the {zone:1451} guide's Plaguelands leg: take it then."] = "{npc:11610}의 다음 임무인 {npc:11613}와(과) {npc:11611}은(는) {zone:1451} 가이드의 역병지대 구간에서 하니 그때 수락하세요.",
	-- ["{npc:11613} walks the Northridge camp east of {npc:11610}; {npc:11611} guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613}은(는) {npc:11610} 동쪽의 북마루 벌목지를 돌아다니고, {npc:11611}은(는) {area:190} 남쪽 진입로의 탑을 지킵니다.\n주의: 탑 아래에 경비병이 서 있고, 하나가 더 탑 주위를 순찰합니다. 두르겐과 싸우기 전에 처치해 싸움에 끼어들지 않게 하세요.",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: 흰개미는 나중에 {area:2627}에서 모읍니다",
	-- ["{npc:11886} is elite: grouping up is advised"] = "{npc:11886}은(는) 정예이므로 파티를 권장합니다",
	-- ["{npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "{npc:14722}은(는) 실 예순, 마법물 예순, {item:14047} 예순을 받습니다: 가지고 있는 것을 제출하고(경매장에서 사도 됩니다) 나머지는 건너뛰세요.",
	-- ["{npc:15189}'s and {npc:15191}'s next tasks (the Stonelash scorpids and the Dredge Crushers) wait for the {zone:1451} guide's {area:3425} stop: take them then."] = "{npc:15189}와(과) {npc:15191}의 다음 퀘스트(채찍꼬리 전갈과 망치미늘벌레)는 {zone:1451} 가이드의 {area:3425} 방문 때 수락하세요.",
	-- ["{npc:16256}: the last guide binds here, so this usually ticks at once"] = "{npc:16256}: 이전 가이드에서 이곳에 귀환 지점을 정하므로 보통 바로 완료됩니다",
	-- ["{npc:17082}, at the Alliance tents"] = "{npc:17082}, 얼라이언스 천막",
	-- ["{npc:1852} is a level 61 elite"] = "{npc:1852}은(는) 61레벨 정예입니다",
	-- ["{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{npc:1852}은(는) 정예이므로 파티를 권장합니다. 안돌할 중앙에서 성물함을 지킵니다.",
	-- ["{npc:332}, in SI:7"] = "{npc:332}, SI:7 안",
	-- ["{npc:5411} in {area:976}: keep it"] = "{area:976}의 {npc:5411}: 보관하세요",
	-- ["{npc:5594}, inside"] = "{npc:5594}, 내부",
	-- ["{npc:5901}, on the coast north of town"] = "마을 북쪽 해안의 {npc:5901}",
	-- ["{npc:7740}: keep it for {area:976}"] = "{npc:7740}: {area:976}용으로 보관하세요",
	-- ["{npc:7775}'s camp lies north of the {area:1119}. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "{npc:7775}의 야영지는 {area:1119} 북쪽에 있습니다. 그는 {item:11242}(으)로 {item:11243}을(를) 만듭니다. 그 재료를 구해 오는 심부름을 받으세요.",
	-- ["{npc:7775}'s camp lies north of the {area:1119}. He sells the {item:11243} once he has his bait."] = "{npc:7775}의 야영지는 {area:1119} 북쪽에 있습니다. 미끼를 받으면 {item:11243}을(를) 팝니다.",
	-- ["{npc:7900}: keep it for {area:440}"] = "{npc:7900}: {area:440}용으로 보관하세요",
	-- ["{npc:7900}: keep it for {zone:1446}"] = "{npc:7900}: {zone:1446}용으로 보관하세요",
	-- ["{npc:8496}: keep it for Un'Goro; inside"] = "{npc:8496}: 운고로용으로 보관하세요. 안",
	-- ["{npc:9047}, in the {area:1658}"] = "{area:1658}의 {npc:9047}",
	-- ["{npc:9117}, below ground"] = "{npc:9117}, 지하",
	-- ["{npc:9299} in {area:976}: keep it"] = "{area:976}의 {npc:9299}: 보관하세요",
	-- ["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299}은(는) 마을 바로 동쪽 묘지에 있는 유령입니다. 그곳에서 {item:11243}을(를) 마시면 죽습니다. 영혼을 해방한 뒤 유령 상태로 그에게 말을 거세요. 그런 다음 시체로 달려가 되살아나세요. 묘비는 근처에 있습니다.",
	-- ["{npc:9299} waits at the graveyard just east of town; the gravestone stands nearby."] = "{npc:9299}은(는) 마을 바로 동쪽 묘지에서 기다리며, 묘비는 그 근처에 서 있습니다.",
	-- ["{npc:9684}'s lair lies in the jungle north of {npc:9619}, below the eastern cliffs: use {item:11568} there. {npc:9684} is level 56: start at full health."] = "{npc:9684}의 굴은 {npc:9619} 북쪽, 동쪽 절벽 아래 밀림에 있습니다. 그곳에서 {item:11568}을(를) 사용하세요. {npc:9684}은(는) 56레벨이니 생명력이 가득한 상태로 시작하세요.",
	-- ["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999}은(는) 분화구 한가운데 {area:537}의 남동쪽 비탈에 앉아 있습니다.",
	-- ["{object:179565}; inside"] = "{object:179565}; 안에",
	-- ["{quest:3444} is in {area:392}"] = "{quest:3444}은(는) {area:392}에 있습니다",
	-- ["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, 첫 방문 때부터 아직 가지고 있다면",
	-- ["{quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets: let them pass.\n{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{quest:5154}은(는) 시청의 곰팡내 나는 책 중 하나입니다. 마을의 모든 해골이 {quest:5537}을(를) 떨어뜨립니다.\n주의: 해골 전쟁군주({npc:1788})와 살점 골렘({npc:1805})(57, 정예)이 거리를 돌아다닙니다: 지나가게 두십시오.\n{npc:1852}은(는) 정예입니다: 파티를 권장합니다. 그는 안돌할 한가운데에서 성물함을 지킵니다.",
	-- ["{quest:6762} in {area:493}: keep it"] = "{area:493}의 {quest:6762}: 보관하세요",
	-- ["{quest:6762} in {zone:1450}: keep it"] = "{zone:1450}의 {quest:6762}: 보관하세요",
	-- ["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, 첫 방문 이후 라바사우루스가 비늘을 떨어뜨렸다면",
	-- ["{zone:1423}: kill these as you meet them"] = "{zone:1423}: 만나는 대로 처치하세요",
	-- ["{zone:1449}: kill these as you meet them"] = "{zone:1449}: 만나는 대로 처치하세요",
	-- ["{zone:1451}: kill these as you meet them"] = "{zone:1451}: 길에서 만나는 대로 잡으세요",
	-- ["{zone:1455} has no druid trainer"] = "{zone:1455}에는 드루이드 상급자가 없습니다",
	-- ["{zone:1455}, where the next guide trains, has no druid trainer"] = "다음 가이드에서 훈련하는 {zone:1455}에는 드루이드 상급자가 없습니다",
}
