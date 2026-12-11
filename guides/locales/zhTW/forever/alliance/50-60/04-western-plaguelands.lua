-- Chinese (traditional) (zhTW): the guide forever/alliance/50-60/04-western-plaguelands (forever/alliance/50-60/04-western-plaguelands.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands
	["Western & {zone:1423}"] = "西瘟疫之地 & {zone:1423}",

	-- Step 1: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "飛往{area:702}",
	-- {zone:1457} Darnassus · {zone:1450} Moonglade · {zone:1455} Ironforge · {area:3197} Chillwind Camp
	["The {zone:1457}, {zone:1450} and {zone:1455} stops are for players coming from the previous guides with their quests; opened with none of those quests in the log, the guide starts at {area:3197}."] = "{zone:1457}、{zone:1450}和{zone:1455}這幾站是給帶著任務從之前指南過來的玩家的；如果任務日誌中沒有這些任務就開啟指南，指南從{area:3197}開始。",

	-- Step 2: Rut'theran Village
	-- {area:702} Rut'theran Village · {npc:7916} Erelas Ambersky
	["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "航班降落在{area:702}。{npc:7916}站在飛行管理員西北不遠處。",
	-- {quest:979} Find Ranshalla · {area:2255} Everlook · {zone:1451} Silithus
	["{quest:979}: worked from {area:2255} on the {zone:1451} guide at 59+: keep it"] = "",

	-- Step 5: Herald Moonstalker
	-- {npc:10878} Herald Moonstalker
	["{npc:10878} stands by the Temple of the Moon."] = "",

	-- Step 6: Jenal: Un'Goro Soil
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047} waits in the {area:1658}, west of the druids' building."] = "",
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil
	-- was: ["{npc:9047}, in the {area:1658}"] = "{npc:9047}，在{area:1658}"
	["{npc:9047}, in the {area:1658}: {quest:3764}"] = "",

	-- Step 8: Arch Druid Fandral Staghelm
	-- {area:1658} Cenarion Enclave · {npc:4217} Mathrengyl Bearwalker
	["Fandral stands at the top of the druids' building of the {area:1658}; {npc:4217}, next, is lower down inside it."] = "",
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "",

	-- Step 9: Fandral: Morrowgrain Research
	-- {quest:3781} Morrowgrain Research
	["Fandral: {quest:3781}"] = "",

	-- Step 11: Mathrengyl Bearwalker
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}，在樓上",
	-- {quest:6762} Rabine Saturna · {zone:1450} Moonglade · {zone:2482} Mount Hyjal
	["{quest:6762} in {zone:1450}: {zone:2482}'s {zone:1450} errand takes you to her, in the next guide; keep it"] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} has no druid trainer"] = "{zone:1455}沒有德魯伊訓練師",

	-- Step 13: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "前往{zone:1455}",
	-- {zone:1455} Ironforge · {zone:1457} Darnassus · {area:442} Auberdine
	["Your Hearthstone is bound at {zone:1455}: hearth straight back to the inn from {zone:1457} instead of flying back to {area:442} and taking the boat."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "{zone:1455}旅店",

	-- Step 14: Laris Geardawdle
	-- {npc:9616} Laris Geardawdle
	["{npc:9616}' next task fills his jars in Un'Goro, behind the route now: skip it."] = "",

	-- Step 15: Tymor
	-- {npc:8507} Tymor · {object:32362} Mystic Ward
	["{npc:8507}, {object:32362}: fallback if not turned in on 01-burning-steppes"] = "",

	-- Step 16: Ironforge
	-- {npc:14724} Bubulo Acerbus · {npc:14723} Mistina Steelshield · {item:14047} Runecloth
	["{npc:14724} and {npc:14723} each take sixty Wool, sixty Silk and sixty Mageweave, then sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "",
	-- {npc:15187} Cenarion Emissary Jademoon · {npc:15191} Windcaller Proudhorn · {zone:1451} Silithus
	["{npc:15187}, by the flight master where you land: for {npc:15191} in {zone:1451}, on the last guide; keep it"] = "",
	-- {npc:13843} Lieutenant Rotimer · {npc:13841} Lieutenant Haggerdin · {area:3197} Chillwind Camp
	["{npc:13843}: for {npc:13841}, on the way to {area:3197}"] = "",
	-- {item:2592} Wool Cloth
	["{item:2592}, from your bags"] = "{item:2592}，從揹包裡拿",
	-- {item:4306} Silk Cloth
	["{item:4306}, from your bags"] = "{item:4306}，從揹包裡拿",
	-- {item:4338} Mageweave Cloth
	["{item:4338}, from your bags"] = "{item:4338}，從揹包裡拿",
	-- {item:14047} Runecloth
	["{item:14047}, from your bags"] = "{item:14047}，從揹包裡拿",

	-- Step 17: Courier Hammerfall
	-- {npc:10877} Courier Hammerfall · {zone:1455} Ironforge · {npc:10838} Commander Ashlam Valorfist · {area:3197} Chillwind Camp
	["{npc:10877} walks the ring of {zone:1455} and sends you to {npc:10838} at {area:3197}."] = "",

	-- Step 18: Fly to Southshore
	-- {area:271} Southshore
	["Fly to {area:271}"] = "飛往{area:271}",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455}飛行管理員",

	-- Step 19: Orphan Matron Aria
	-- {area:271} Southshore · {area:279} Dalaran · {npc:34365} Orphan Matron Aria
	["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them."] = "",

	-- Step 20: Lieutenant Haggerdin
	-- {npc:13841} Lieutenant Haggerdin · {area:3197} Chillwind Camp
	["{npc:13841} camps beside the road north to {area:3197}."] = "",

	-- Step 21: Chillwind Camp: Clear the Way
	-- {npc:10838} Commander Ashlam Valorfist · {quest:5092} Clear the Way
	["{npc:10838} stands in the middle of the camp. His {quest:5092} opens the camp's chain."] = "",

	-- Step 22: Sorrow Hill: Clear the Way
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul
	["Skeletal Flayers and Slavering Ghouls (50) roam the fields just north of the camp.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled."] = "",

	-- Step 23: Chillwind Camp: the cauldrons
	-- {area:3197} Chillwind Camp
	["{area:3197}: the cauldrons"] = "",
	-- {npc:11053} High Priestess MacDonnell
	["Back to the camp: Valorfist, then {npc:11053} beside him."] = "",
	-- {area:199} Felstone Field
	["{area:199}'s cauldron, next on this loop"] = "",

	-- Step 24: Chillwind Camp
	["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "純心、杜瑪、瓦洛菲斯特和麥克唐奈站在營地中央附近，飛行管理員旁邊。",
	-- {npc:11616} Nathaniel Dumah · {area:2277} Plaguewood
	-- was: ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}：白蟻稍後在{area:2627}處理"
	["{npc:11616}: the termites come later, in the {area:2277}"] = "",
	-- {npc:10838} Commander Ashlam Valorfist · {area:199} Felstone Field
	["{npc:10838}: the watchtowers stand around Andorhal, on the way to {area:199}"] = "",

	-- Step 25: Argent Officer Pureheart
	-- {quest:5401} Argent Dawn Commission
	["No {quest:5401} yet? Pureheart gives you one here. Wear it in a trinket slot: the Scourge drop Scourgestones only while it is worn."] = "",

	-- Step 26: The Andorhal watchtowers
	["The Andorhal watchtowers"] = "安多哈爾哨塔",
	-- {item:12815} Beacon Torch · {area:199} Felstone Field · {npc:7572} Fallen Hero of the Horde
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "在營地北邊、安多哈爾外圍的四座瞭望塔底下各使用一次{item:12815}。\n小心：骷髏督軍和血肉魔像（57，精英）在安多哈爾街上巡邏，{npc:7572}（59，精英）在安多哈爾和北谷之間遊蕩：待在鎮邊的塔旁，讓它們走過去。"
	["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp, on the way to {area:199}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "用{item:12815}標記{npc:10902}",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "用{item:12815}標記{npc:10903}",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "用{item:12815}標記{npc:10904}",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "用{item:12815}標記{npc:10905}",

	-- Step 27: Felstone Field cauldron
	-- {area:199} Felstone Field
	["{area:199} cauldron"] = "{area:199}的瘟疫之鍋",
	-- {area:199} Felstone Field · {npc:11075} Cauldron Lord Bilemaw · {npc:10778} Janice Felstone · {zone:1453} Stormwind
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["West of Andorhal to {area:199}: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54).\n{npc:10778}'s ghost wanders by the farmhouse at the field's edge, upstairs; her parcel lies inside the house: take it for {zone:1453}, at the end of this guide."] = "",
	-- {npc:10778} Janice Felstone
	["{npc:10778}, upstairs in the farmhouse"] = "",
	-- {object:175894} Janice's Parcel
	["{object:175894}, inside"] = "{object:175894}，室內",
	-- {zone:1453} Stormwind
	["For {zone:1453}: keep it"] = "給{zone:1453}：保留此任務",

	-- Step 28: Chillwind Camp
	-- {area:3197} Chillwind Camp
	["Back to {area:3197}."] = "",
	-- {area:200} Dalson's Tears
	["The cauldron is at {area:200}"] = "",

	-- Step 29: Commander Ashlam Valorfist: Alas, Andorhal
	-- {quest:211} Alas, Andorhal · {npc:1852} Araj the Summoner
	-- plural, as words: Spectral Attendants = {npc:11873} Spectral Attendant
	["{quest:211} is a group quest: {npc:1852} is a level 61 elite surrounded by level 60 Spectral Attendants in the center of Andorhal. Skip it if you are alone."] = "",

	-- Step 30: Sorrow Hill: kill these as you meet them
	-- {area:197} Sorrow Hill
	["{area:197}: kill these as you meet them"] = "{area:197}：遇到就殺",
	-- {item:12846} Argent Dawn Commission · {npc:10411} Eye of Naxxramas
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {item:12846} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "骷髏撕掠者和被奴役的食屍鬼在營地北邊的田野遊蕩；裝備{item:12846}時，這裡所有天譴軍都會掉落天譴石（先把它裝備在飾品欄）。\n小心：這些不死生物很遠就會發現你，拉到一隻時附近其他不死生物也會加入戰鬥。\n小心：{npc:10411}（3個重生點，15分鐘重生）脫戰時會隱形，戰鬥開始後會召喚石翼石像鬼。",
	["Scourgestones drop only while you wear it"] = "",

	-- Step 31: Marlene Redpath
	-- {area:3197} Chillwind Camp · {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {quest:5142} Little Pamela · {area:2262} Darrowshire
	["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the ghost in {area:2262}, the next stop."] = "",
	-- {npc:10927} Marlene Redpath · {area:2262} Darrowshire
	["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}：保留給{area:2262}",

	-- Step 32: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "進入{zone:1423}",
	-- {zone:1422} Western Plaguelands
	["Follow the southern road east out of the {zone:1422}."] = "",

	-- Step 33: Pamela Redpath
	-- {area:2262} Darrowshire · {npc:10926} Pamela Redpath
	["The ruins of {area:2262} lie south of the road. {npc:10926}'s ghost plays by the ruined house at the south end."] = "",

	-- Step 34: Pamela Redpath's doll
	-- {npc:10926} Pamela Redpath
	["{npc:10926}'s doll"] = "{npc:10926}的洋娃娃",
	-- {area:2262} Darrowshire
	["The three doll pieces are in the ruined houses of {area:2262}. Picking one up can call out ghosts."] = "",
	-- {item:12886} Pamela's Doll's Head
	["{item:12886}; inside"] = "{item:12886}；室內",
	-- {item:12888} Pamela's Doll's Right Side
	["{item:12888}; inside"] = "{item:12888}；室內",

	-- Step 35: Pamela Redpath
	-- {quest:5152} Auntie Marlene · {zone:1422} Western Plaguelands
	["{quest:5152}, back in the {zone:1422}: keep it"] = "",
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["{npc:11063} at {area:2268}, on this guide's second ride east: keep it"] = "",

	-- Step 36: Marlene Redpath
	-- {npc:10927} Marlene Redpath · {npc:10936} Joseph Redpath
	["Ride back west along the road to {npc:10927}'s farmhouse; {npc:10936}'s monument is just north of it."] = "",
	["Upstairs"] = "樓上",
	-- {npc:10667} Chromie
	["{npc:10667} in Andorhal, later on this loop: keep it"] = "",
	-- {item:12894} Joseph's Wedding Ring
	["{item:12894}, at the monument"] = "{item:12894}，在紀念碑旁",

	-- Step 37: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt · {npc:10927} Marlene Redpath
	["{npc:10739} stands by the farm at the {area:202}, north of {npc:10927}."] = "",
	["Inside"] = "在裡面",

	-- Step 38: Writhing Haunt: kill these as you meet them
	-- {area:202} Writhing Haunt
	["{area:202}: kill these as you meet them"] = "{area:202}：遇到就殺",
	-- {item:12841} Invader's Scourgestone · {item:12846} Argent Dawn Commission
	["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}：擊殺時要裝備{item:12846}",

	-- Step 40: Diseased Grizzlies
	["Diseased Grizzlies"] = "生病的灰熊",
	-- {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["The Diseased Grizzlies (55-56) roam the woods around the {area:202}, east and north of {npc:10739}."] = "",

	-- Step 41: Mulgris Deepriver
	-- {quest:4986} Glyphed Oaken Branch · {npc:4217} Mathrengyl Bearwalker · {zone:1451} Silithus · {zone:1457} Darnassus
	["{quest:4986}: for {npc:4217} on the {zone:1451} guide's {zone:1457} finish: keep it"] = "",

	-- Step 42: Dalson's Tears cauldron
	-- {area:200} Dalson's Tears
	["{area:200} cauldron"] = "{area:200}的瘟疫之鍋",
	-- {area:200} Dalson's Tears · {object:177289} Scourge Cauldron
	["Ride north-west to {area:200}: the {object:177289} stands just south-west of the farmhouse, and its Cauldron Lord beside it carries the key. Save the farmhouse's diary and outhouse keys for the pass back north at 55+."] = "",

	-- Step 43: Argent Officer Pureheart
	-- {area:3197} Chillwind Camp
	["Ride back south to {area:3197}."] = "",

	-- Step 45: Chillwind Camp
	-- {area:200} Dalson's Tears
	["Ride back south from {area:200} to the camp."] = "",

	-- Step 46: Chromie
	-- {npc:10667} Chromie
	["North to {npc:10667} in the ruined inn on the west side of Andorhal."] = "",
	-- {zone:1423} Eastern Plaguelands
	["Grain silos cleared on the return pass through Andorhal after {zone:1423} at 55.3+"] = "",

	-- Step 47: Andorhal
	["Andorhal"] = "安多哈爾",
	-- {quest:5154} The Annals of Darrowshire · {npc:10996} Fallen Hero · {npc:1852} Araj the Summoner
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	["{quest:5154} is one of the musty tomes in the town hall: enter from the south side to avoid the {npc:10996} (58-60, elite) patrolling outside the northern door.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets, and {npc:1852} (61, elite) stands in the middle of town: stay to the western side and let them pass."] = "",

	-- Step 48: Araj the Summoner
	-- {npc:1852} Araj the Summoner
	-- plural, as words: Spectral Attendants = {npc:11873} Spectral Attendant
	["{npc:1852} is a level 61 elite with level 60 Spectral Attendants in the center of Andorhal: fight him with a group and loot his phylactery."] = "",

	-- Step 49: Chromie
	-- {quest:5210} Brother Carlin · {area:2268} Light's Hope Chapel
	["{quest:5210}, at {area:2268}: keep it"] = "{quest:5210}，在{area:2268}：保留此任務",

	-- Step 50: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2268} Light's Hope Chapel
	["Ride east across the river border to {npc:1855}'s hut on the bank: take his hunts before riding on to {area:2268}."] = "",

	-- Step 51: Eastern Plaguelands: kill these as you meet them
	-- {zone:1423} Eastern Plaguelands
	["{zone:1423}: kill these as you meet them"] = "{zone:1423}：沿途擊殺以下目標",
	-- {zone:1423} Eastern Plaguelands · {area:2268} Light's Hope Chapel
	-- plural, as words: Plaguehound Runts = {npc:8596} Plaguehound Runt · Plaguebats = {npc:8600} Plaguebat · Gargantuan Plaguebats = {npc:272342} Gargantuan Plaguebat
	["Ride east along the southern road across the {zone:1423} to {area:2268}: Plaguehound Runts and Plaguebats roam beside it.\nCareful: Gargantuan Plaguebats (60) fly among the smaller bats near the western border: take the Plaguebats of your level."] = "",

	-- Step 52: Light's Hope Chapel
	-- {npc:11063} Carlin Redpath · {quest:5211} Defenders of Darrowshire · {area:2623} Infectis Scar · {area:2624} Blackwood Lake
	["{npc:11063}: {quest:5211}, free 15 spirits from ghouls around {area:2623} and {area:2624}"] = "",
	-- {npc:11038} Caretaker Alen · {quest:6021} Zaeldarr the Outcast · {area:2261} Undercroft · {area:2262} Darrowshire
	["{npc:11038}: {quest:6021} (54-55), in the {area:2261} south-west of {area:2262}"] = "",

	-- Step 53: Carlin Redpath: Heroes of Darrowshire
	-- {area:190} Hearthglen · {item:12955} Redpath's Shield · {area:201} Gahrron's Withering
	-- plural, as words: Haunting Visions = {npc:4472} Haunting Vision
	["The libram is inside {area:190} among elite Scarlet guards, and {item:12955} among Haunting Visions at {area:201}: a group quest."] = "",

	-- Step 54: Villains and Defenders of Darrowshire
	-- {quest:5211} Defenders of Darrowshire
	["Villains and {quest:5211}"] = "",
	-- {area:2623} Infectis Scar · {area:2624} Blackwood Lake · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Darrowshire Spirits = {npc:11064} Darrowshire Spirit · Cannibal Ghouls = {npc:8530} Cannibal Ghoul · Gibbering Ghouls = {npc:8531} Gibbering Ghoul · Diseased Flayers = {npc:8532} Diseased Flayer
	["West into the middle of the zone: Marduk's sword lies in the {area:2623} and Horgus' skull at {area:2624}, north of it, each where ghosts fight; grown Plaguehounds hunt the plains between. Talk to the Darrowshire Spirits that rise when you slay Cannibal Ghouls, Gibbering Ghouls and Diseased Flayers around the Scar and {area:2624} (stay clear of {area:2264}'s higher-level Scourge)."] = "",
	-- {item:12956} Skull of Horgus
	["{item:12956}; underwater"] = "{item:12956}；水下",

	-- Step 55: Zaeldarr the Outcast
	-- {area:2261} Undercroft · {area:2262} Darrowshire · {quest:6021} Zaeldarr the Outcast
	["Ride south-west to the {area:2261}, south-west of {area:2262}: {quest:6021} (54-55) waits inside the crypt."] = "",
	-- {item:15785} Zaeldarr's Head
	["{item:15785}; below ground"] = "{item:15785}；地下",

	-- Step 56: Light's Hope Chapel
	-- {npc:11063} Carlin Redpath · {npc:11038} Caretaker Alen
	["Back east to {npc:11063} and {npc:11038} at the chapel."] = "",
	-- {npc:11038} Caretaker Alen · {npc:11140} Egan · {area:2627} Terrordale
	["{npc:11038}, by the graves south of the chapel: {npc:11140} is in {area:2627}, ahead on this ride"] = "",

	-- Step 57: Aurora Skycaller
	-- {area:2276} Quel'Lithien Lodge · {area:2277} Plaguewood
	["Ride north-west to {area:2276}, at the edge of the {area:2277}."] = "向西北騎往{area:2277}邊緣的{area:2276}。",

	-- Step 58: Augustus the Touched
	-- {area:2627} Terrordale · {npc:12384} Augustus the Touched · {npc:11140} Egan · {npc:16184} Nerubian Overseer · {area:2626} Terrorweb Tunnel
	["Ride west into {area:2627}: {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby. {npc:11140} stands by {npc:12384}' hut.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "",

	-- Step 60: Plaguewood: kill these as you meet them
	-- {area:2277} Plaguewood
	["{area:2277}: kill these as you meet them"] = "{area:2277}：遇到就殺",
	-- {area:2277} Plaguewood
	-- plural, as words: Frenzied Plaguehounds = {npc:8598} Frenzied Plaguehound
	["Ride east into the {area:2277} for Dumah's termite mounds, the Frenzied Plaguehounds and any last Carrion Worm meat.\nCareful: The Frenzied Plaguehounds are level 57-58, so pulling more than one is dangerous."] = "",

	-- Step 61: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {area:2627} Terrordale · {area:2626} Terrorweb Tunnel
	-- plural, as words: Crypt Fiends = {npc:8555} Crypt Fiend
	["Cross the river west to {npc:1855}'s hut.\nCareful: the short way from {area:2627} to {npc:1855} is the {area:2626}, whose south mouth opens by his hut: Crypt Fiends, Walkers, Horrors and Slayers (53-58) stand close together inside. Pull them one at a time, or ride round by the road outside it."] = "",

	-- Step 63: Tirion Fordring
	["Listen to his story"] = "聆聽他的故事",
	-- {quest:5781} Of Forgotten Memories · {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft
	["{quest:5781}: {npc:11886} (57) in the {area:2261}"] = "",

	-- Step 64: Undercroft
	-- {area:2261} Undercroft · {npc:11886} Mercutio Filthgorger
	["Cross the river south-east to the {area:2261}, the crypt in the south-west of the zone. Click the loose dirt mound to summon {npc:11886} (57) and his four non-elite adds.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot: clear the ghouls nearby first and pull carefully."] = "",
	-- {item:14613} Taelan's Hammer · {npc:11886} Mercutio Filthgorger
	["{item:14613}, from {npc:11886}"] = "",

	-- Step 65: Tirion Fordring
	-- {quest:5845} Of Lost Honor · {area:2277} Plaguewood
	["{quest:5845}: the symbol lies underwater in the lake south of the {area:2277}"] = "",

	-- Step 66: Eastern Plaguelands
	-- {area:2277} Plaguewood · {area:2268} Light's Hope Chapel
	["Ride to the lake south of the {area:2277}, north-west of {area:2268}."] = "",
	-- {quest:5845} Of Lost Honor
	["The lake for {quest:5845}"] = "{quest:5845}要去的湖",

	-- Step 67: Of Lost Honor
	["Underwater"] = "在水下",

	-- Step 68: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {zone:1422} Western Plaguelands
	["West across the zone to {npc:1855}'s hut on the way back to the {zone:1422}."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow · {area:3197} Chillwind Camp
	["{quest:5846}: {npc:11936} stands at {area:2298}, south of Andorhal on the way back to {area:3197}"] = "",

	-- Step 69: Writhing Haunt cauldron
	-- {area:202} Writhing Haunt
	["{area:202} cauldron"] = "{area:202}的瘟疫之鍋",
	-- {zone:1422} Western Plaguelands · {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver · {npc:11076} Cauldron Lord Razarch
	["Cross back west into the {zone:1422} to the {area:202} cauldron beside {npc:10739}' farm (now at 55.4+ for {npc:11076})."] = "",

	-- Step 70: Artist Renfray
	-- {area:2298} Caer Darrow · {area:2297} Darrowmere Lake · {npc:11936} Artist Renfray
	["Ride south-west to {area:2298}, the island in {area:2297}: {npc:11936} stands outside the ruins."] = "",

	-- Step 71: Western Plaguelands
	-- {area:2298} Caer Darrow · {area:3197} Chillwind Camp
	["Ride west from {area:2298} to {area:3197}."] = "",

	-- Step 72: Chillwind Camp
	-- {area:201} Gahrron's Withering
	["{area:201}'s cauldron, on the single northern sweep ahead"] = "",
	-- {quest:5903} A Plague Upon Thee
	["{quest:5903}: place the termite barrel at Northridge Lumber Mill"] = "",
	-- {npc:10838} Commander Ashlam Valorfist
	["{npc:10838} (from level 55)"] = "",
	["The skeletons at the south edge of Andorhal on your way north"] = "",

	-- Step 73: Commander Ashlam Valorfist: Alas, Andorhal hand-in
	-- {npc:10838} Commander Ashlam Valorfist · {quest:211} Alas, Andorhal
	["{npc:10838}: {quest:211} hand-in"] = "",

	-- Step 74: Andorhal: Skeletal Fragments
	-- {quest:5537} Skeletal Fragments
	["Andorhal: {quest:5537}"] = "",
	-- {area:200} Dalson's Tears · {quest:5537} Skeletal Fragments
	["Ride north past the southern edge of Andorhal on your way to {area:200} and Northridge: every skeleton here drops {quest:5537}. Stay clear of the elites in the center of town."] = "",

	-- Step 75: Andorhal's grain silos
	["Andorhal's grain silos"] = "安多哈爾的穀倉",
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "在城鎮北側的每個穀倉旁使用{item:12627}，引出時間寄生蟲（{npc:10717}），一個穀倉接一個穀倉。\n小心：時間寄生蟲是55-57級：一次引一個穀倉，遠離街上的骷髏督軍（{npc:1788}）和血肉魔像（{npc:1805}）（57，精英）。"
	["Stand by each grain silo on the north side of town to draw out Temporal Parasites (55-57), one silo after another, now at 55.3+.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "",

	-- Step 77: Andorhal: Attuned Dampener watches
	-- {item:12650} Attuned Dampener
	["Andorhal: {item:12650} watches"] = "",
	-- was: ["{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal.\nSmall lockboxes lie in the rubble all over Andorhal; each holds a watch.\nCareful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth."] = "{npc:1852}是精英：建議組隊。他在安多哈爾中部守護著自己的命匣。\n安多哈爾各處的瓦礫中散落著小鎖箱；每個裡面都有一隻懷錶。\n注意：食屍鬼和骷髏通常站在箱子旁，你一靠近就會攻擊。灼熱食屍鬼還會傷害附近的人，並會打破潛行。"
	["Small lockboxes lie in the rubble all over Andorhal; each holds a watch.\nCareful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth."] = "",

	-- Step 78: Chromie: Counting Out Time hand-in
	-- {npc:10667} Chromie · {quest:4972} Counting Out Time
	["{npc:10667}: {quest:4972} hand-in"] = "",

	-- Step 79: Dalson's Tears
	-- {area:200} Dalson's Tears · {npc:10836} Farmer Dalson
	["Continue north past Andorhal to {area:200} (now at 55.6+ for {npc:10836}): the diary lies in the barn; a wandering skeleton carries the outhouse key, and {npc:10836} (56) waits in the outhouse with the cabinet key."] = "",
	-- {object:175924} Locked Cabinet
	["{object:175924}, in the farmhouse; inside"] = "{object:175924}，在農舍裡；在裡面",

	-- Step 80: Northridge Lumber Mill: Termite Barrel
	-- {area:3422} Lumber Mill · {object:177491} Termite Barrel
	["Northridge {area:3422}: {object:177491}"] = "",
	-- {area:200} Dalson's Tears
	["Ride north from {area:200} to the center of Northridge Lumber Mill and set Dumah's termite barrel down."] = "",

	-- Step 81: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow
	["{npc:11610} hides at the southern edge of Northridge Lumber Mill."] = "",

	-- Step 82: The Scarlet Crusade
	["The Scarlet Crusade"] = "血色十字軍",
	-- {area:190} Hearthglen
	-- plural, as words: Scarlet Medics = {npc:10605} Scarlet Medic
	["The Scarlet Medics, Hunters, Knights and Mages patrol the lumber camp and the road toward {area:190}."] = "血色醫護員、血色獵人、血色騎士和血色法師在伐木場和通往{area:190}的道路上巡邏。",

	-- Step 84: Radley and Durgen
	["Radley and Durgen"] = "萊德雷與杜爾根",
	-- {npc:11613} Huntsman Radley · {npc:11610} Kirsta Deepshadow · {npc:11611} Cavalier Durgen · {area:190} Hearthglen
	-- was: ["{npc:11613} walks the Northridge camp east of {npc:11610}; {npc:11611} guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613}在{npc:11610}東邊的北山營地走動；{npc:11611}守衛著{area:190}南側通道的塔樓。\n小心：塔樓底部站著守衛，另有一名在周圍巡邏。和杜爾根開打前先清掉他們，以免他們加入戰鬥。"
	["{npc:11613} (56) walks the Northridge camp east of {npc:11610}; {npc:11611} (57) guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "",

	-- Step 85: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow
	["{npc:11610} hides at the lumber camp's edge."] = "{npc:11610}躲在伐木場的邊緣。",

	-- Step 86: Hearthglen overlook
	-- {area:190} Hearthglen
	["{area:190} overlook"] = "{area:190}瞭望點",
	-- {area:190} Hearthglen
	["Climb the hill west of {area:190} to look down on the town.\nCareful: Sentinels posted at the gate can detect stealthed players. Additional sentinels are found within the town, and an elite walks a patrol route nearby."] = "爬上{area:190}西側山丘，俯瞰城鎮。\n注意：大門處的哨兵能夠偵測潛行玩家，鎮內也有更多哨兵，附近還有一名精英巡邏。",

	-- Step 88: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {npc:11078} Cauldron Lord Soulwrath
	["Ride south-east from Northridge to {area:201}. {npc:11078} (58) guards the cauldron.\nCareful: Soulwrath is level 58: clear the ghouls around the cauldron first and pull him alone."] = "",
	-- {npc:11053} High Priestess MacDonnell · {area:3197} Chillwind Camp
	["For {npc:11053} at {area:3197}, next"] = "",

	-- Step 89: Davil's Libram
	-- {item:12954} Davil's Libram · {area:190} Hearthglen · {npc:1839} Scarlet High Clerist
	-- plural, as words: Scarlet Paladins = {npc:1834} Scarlet Paladin
	["Careful: Scarlet Paladins (55-56) and priests guard {item:12954} inside {area:190}'s town hall. They are elite, and a {npc:1839} (63, elite) stands near the book. Go in with your group; stay out of the Clerist's reach."] = "",
	-- {item:12954} Davil's Libram
	["{item:12954}; inside"] = "{item:12954}；室內",

	-- Step 90: Redpath's Shield
	-- {area:201} Gahrron's Withering
	["The shield lies east of the barn at {area:201}. Take your group around the barn to reach it."] = "",

	-- Step 91: Carlin Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["Back to {npc:11063} at {area:2268} with your group."] = "",

	-- Step 92: Chillwind Camp: Final hand-ins
	-- {area:3197} Chillwind Camp
	["{area:3197}: Final hand-ins"] = "",
	-- {area:201} Gahrron's Withering · {area:3197} Chillwind Camp · {zone:1453} Stormwind
	["Ride south-west from {area:201} back to {area:3197} for your last turn-ins before {zone:1453}."] = "",
	-- {area:976} Gadgetzan
	["Arbington's next task goes to {area:976}, behind the route now: skip it."] = "",

	-- Step 93: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "飛往{zone:1453}",
	-- {area:3197} Chillwind Camp
	["{area:3197} flight master"] = "{area:3197}飛行管理員",

	-- Step 94: Stormwind
	-- {npc:10778} Janice Felstone · {npc:10782} Royal Factor Bathrilor · {object:2096} Trade District · {npc:3520} Ol' Emma · {npc:14722} Clavicus Knavingham · {item:14047} Runecloth
	["{npc:10778}'s parcel goes to {npc:10782} in the {object:2096}, then {npc:3520} takes her own errand on the canals. {npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "",
	-- {npc:3520} Ol' Emma
	["{npc:3520}, who walks the canals"] = "{npc:3520}，在運河邊走動",
	-- {npc:10778} Janice Felstone · {zone:1422} Western Plaguelands
	["Emma's charm goes back to {npc:10778} in the {zone:1422}, behind you now: skip it."] = "",
	-- {npc:14722} Clavicus Knavingham · {object:2096} Trade District
	["{npc:14722}, in the {object:2096}"] = "{npc:14722}，在{object:2096}",

	-- Step 95: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "飛往{area:150}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453}飛行管理員",

	-- Step 96: Boat to Theramore
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook
	["Take the boat to Theramore: {zone:2482}, the next guide, starts with the flight to {area:2255}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["After the farm's keys: the {object:177289} stands just south-west of the farmhouse, and its Cauldron Lord beside it carries the key."] = "拿到農場的鑰匙之後：{object:177289}就在農舍西南邊不遠處，旁邊的護鍋者身上帶著鑰匙。",
	-- ["Andorhal Watches"] = "安多哈爾懷錶",
	-- ["Back north to the {area:202}: the cauldron offers its own task now. The ghouls nearby drop Somatic Intensifiers."] = "向北回到{area:202}：瘟疫之鍋現在會提供自己的任務。附近的食屍鬼會掉落細胞增強劑。",
	-- ["Back to {npc:7775}'s camp, just south-east of {npc:7765}: the {item:11242} buys three Videre Elixirs. Keep them: {npc:9298} takes one, and {npc:9299} in {area:976} shows himself only to someone who has drunk one."] = "回到{npc:7765}東南邊不遠的{npc:7775}營地：{item:11242}可換三瓶維迪爾藥劑。留著它們：{npc:9298}要一瓶，而{area:976}的{npc:9299}只會現身給喝過藥劑的人看。",
	-- ["Below ground"] = "地下",
	-- ["Boat to {area:1108}"] = "坐船到{area:1108}",
	-- ["Boat to {area:150}"] = "搭船前往{area:150}",
	-- ["Bones and equipment"] = "骨頭與裝備",
	-- ["Buy one {item:13320} from {npc:11056} for Felstone's cauldron, right before you go: the quickeners vanish after 30 minutes."] = "出發前才向{npc:11056}購買一個{item:13320}，用於費爾斯通的瘟疫之鍋：催化劑30分鐘後就會消失。",
	-- ["Buy two more Arcane Quickeners for the {area:202}'s and Dalson's cauldrons, and ride straight there: they vanish after 30 minutes."] = "為{area:202}和達爾松的瘟疫之鍋再購買兩個{item:13320}，然後直接騎過去：它們30分鐘後就會消失。",
	-- ["Careful: the Frenzied Plaguehounds are 57-58: pull them one at a time."] = "小心：狂怒的瘟疫犬是57-58級：一次只拉一隻。",
	-- ["Climb the hill west of {area:190} to look down on the town."] = "爬上{area:190}西邊的山丘俯瞰城鎮。",
	-- ["Coming in from {zone:1451}, {area:543} is just inside the crater: {npc:10302} the goblin sits by the water."] = "從{zone:1451}進來，{area:543}就在環形山裡側：哥布林{npc:10302}坐在水邊。",
	-- ["Cross the river east to the {area:2261}, the crypt in the south-west of the zone. The {object:177667} lies inside: its key is on {npc:12248} in the far north-east, done in the next guide.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "向東渡河前往{area:2261}，也就是本區西南部的地穴。{object:177667}就在裡面：它的鑰匙在遠處東北方的{npc:12248}身上，在下一份指南完成。\n小心：米庫提奧會帶來大約四隻非精英的幫手。牠們是走到墳墓那裡，而不是當場出現。",
	-- ["Cross the river west to {npc:1855}'s hut."] = "向西渡河前往{npc:1855}的小屋。",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "穿越環形山南部，前往坡道旁的{npc:9619}。",
	-- ["Diseased Wolves"] = "生病的狼",
	-- ["Dredge Crushers dig further west; Stonelash Pincers, Flayers and Rock Stalkers hunt the same sands."] = "掘泥摧毀者在更西邊挖掘；石鞭巨鉗蠍、石鞭掠奪者和石行蜘蛛在同一片沙地上狩獵。",
	-- ["Dredge Strikers dig in the dunes north-west of the hold; Stonelash Scorpids and Sand Skitterers roam all around."] = "掘泥打擊者在要塞西北方的沙丘中挖掘；石鞭蠍和掠沙蜘蛛在四周遊蕩。",
	-- ["Eastern Pylon and the crate"] = "東部水晶塔與箱子",
	-- ["Ends with {npc:9298} in {area:618}: keep it"] = "在{area:618}的{npc:9298}處完成：保留此任務",
	-- ["Ends with {npc:9298} in {zone:1452}: keep it"] = "在{zone:1452}的{npc:9298}處完成：保留此任務",
	-- ["Escort {npc:9999}"] = "護送{npc:9999}",
	-- ["Fly from {area:976} to {area:541}. {npc:8737} stands at the back of the refuge; {npc:9117} is in the cave behind him.\n{npc:9997}'s friend {npc:9999} has gone missing."] = "從{area:976}飛往{area:541}。{npc:8737}站在避難所後方；{npc:9117}在他身後的洞穴裡。\n{npc:9997}的朋友{npc:9999}失蹤了。",
	-- ["Fly to Theramore"] = "飛往塞拉摩",
	-- ["Fly to {area:1537}"] = "飛往{area:1537}",
	-- ["Fly to {area:2255}"] = "飛往{area:2255}",
	-- ["Fly to {area:2268}"] = "飛往{area:2268}",
	-- ["Fly to {area:3197}"] = "飛往{area:3197}",
	-- ["Fly to {area:392}"] = "飛往{area:392}",
	-- ["Fly to {area:392}."] = "飛往{area:392}。",
	-- ["Fly to {area:442}"] = "飛往{area:442}",
	-- ["Fly to {area:541}"] = "飛往{area:541}",
	-- ["Fly to {area:976}"] = "飛往{area:976}",
	-- ["For the druids of {zone:1457}: keep it"] = "給{zone:1457}的德魯伊：保留此任務",
	-- ["For {area:1377}: keep it"] = "給{area:1377}：保留此任務",
	-- ["For {area:3197}: keep it"] = "交給{area:3197}：保留此任務",
	-- ["For {npc:11053} at {area:3197}, at the end of this guide"] = "交給{area:3197}的{npc:11053}，在本指南結尾",
	-- ["For {zone:1448}: keep it"] = "給{zone:1448}：保留此任務",
	-- ["For {zone:1451}: keep it"] = "給{zone:1451}：保留此任務",
	-- ["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "從塞拉摩出發，向西騎入{zone:1413}，再沿海岸向北到{area:392}。",
	-- ["From {area:392}, fly to {area:2255} and ride south to {area:2250}."] = "從{area:392}飛往{area:2255}，再向南騎往{area:2250}。",
	-- ["From {area:702}, fly to {area:1116}."] = "從{area:702}飛往{area:1116}。",
	-- ["Hearth to {area:392} (bound there earlier on this guide), then fly on to {area:976}."] = "使用爐石回到{area:392}（本指南稍早已在那裡綁定），再飛往{area:976}。",
	-- ["Horgus' skull lies at {area:2624} and Marduk's sword in the {area:2623}, each where ghosts fight; grown Plaguehounds hunt the plains between."] = "霍古斯的顱骨在{area:2624}，馬杜克的劍在{area:2623}，各自位於鬼魂交戰之處；成年的瘟疫犬在兩地之間的平原上獵食。",
	-- ["If you skipped The {item:9328}, grind here to level 56.89 to stay on the route's plan."] = "如果跳過了{item:9328}相關任務，就在這裡刷怪到56.89級，跟上路線的等級規劃。",
	-- ["Into {zone:1451}"] = "進入{zone:1451}",
	-- ["Lead {npc:7774} back to {npc:7765} at walking pace: she wanders off, so ring the bell to call her back (not in combat), and clear the harpies on the way before she reaches them."] = "以步行速度把{npc:7774}帶回{npc:7765}那裡：她會走開，所以搖鈴把她叫回來（戰鬥時不行），並在她走到之前先清掉路上的鷹身人。",
	-- ["Lead {npc:9999} north to {area:541}. When he faints, use {item:11804} on him to wake him."] = "把{npc:9999}向北帶到{area:541}。他昏倒時，對他使用{item:11804}喚醒他。",
	-- ["Level 56.89"] = "56.89級",
	-- ["MacDonnell's next task, {area:201}'s cauldron, waits for the {zone:1451} guide's Plaguelands leg: take it then."] = "瑪多妮爾的下一個任務，{area:201}的大鍋，留到{zone:1451}指南的瘟疫之地行程：到時再接。",
	-- ["More watches"] = "更多懷錶",
	-- ["No {quest:5401} yet ({spell:437801} gives it on the {zone:1452} guide's way through)? Pureheart gives you one here: the scourgestone quests need it."] = "還沒有{quest:5401}？（{zone:1452}那篇指南路過時{spell:437801}會給）純淨之心會在這裡給你一個：天災石任務需要它。",
	-- ["North to the refuge, for the quests the first Un'Goro visit left: {npc:9618} stands just outside and {npc:9117} in the cave at the back; the expedition's other three wait for your next stop here."] = "向北前往避難所，處理第一次來安戈洛時留下的任務：{npc:9618}站在外面不遠處，{npc:9117}在後方的洞穴裡；探險隊的另外三人等你下次來這裡時再找。",
	-- ["Northern Pylon"] = "北部水晶塔",
	-- ["On {npc:7583}"] = "關於{npc:7583}",
	-- ["Portal to {zone:1438}"] = "傳送門前往{zone:1438}",
	-- ["Ranshalla in {zone:1452}: keep it"] = "{zone:1452}的蘭莎爾拉：保留此任務",
	-- ["Ride back south to the camp."] = "向南騎回營地。",
	-- ["Ride back south-west to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "向西南騎回{area:2738}的{area:2742}高塔；爬上去，擊殺為了異種蠍粘液包裹的物體而出現的伏擊者。",
	-- ["Ride back to {area:3197} and fly to {area:150}, take the boat to {area:442} and fly to {area:702}; the portal leads up to {zone:1457}."] = "騎回{area:3197}並飛往{area:150}，搭船前往{area:442}，再飛往{area:702}；傳送門通往上方的{zone:1457}。",
	-- ["Ride back to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "騎回{area:3425}。{npc:15189}在他那棟樓的樓上：從裡面上樓，箭頭分不清樓層。",
	-- ["Ride down the ramp into the crater: {npc:9619} camps at its foot."] = "沿坡道騎下環形山：{npc:9619}在坡道底部紮營。",
	-- ["Ride east to the border river: {npc:1855} lives in a small hut on the bank."] = "向東騎往邊界河：{npc:1855}住在河岸的小屋裡。",
	-- ["Ride east to the {area:2742} tower in {area:2738}; climb it and kill the ambushers that rise for the encrusted object."] = "向東騎往{area:2738}的{area:2742}高塔；爬上去，擊殺為了異種蠍粘液包裹的物體而出現的亞什伏擊者。",
	-- ["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "向東騎往{area:1943}，機器人站在猩猩群中。不要進入那裡的深洞。",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "向東騎往{area:537}，爬上去，在山頂附近的熔岩噴口使用{npc:10541}。",
	-- ["Ride east to {npc:13220}."] = "向東騎往{npc:13220}。",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "沿東側向北騎往猩猩高地。55級的猩猩{npc:9622}在最深的洞穴裡：先清掉洞口的猩猩。",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "向北騎往{area:2627}。{npc:12384}住在廢棄的小屋裡，他的收據冊在附近的旅店廢墟中。",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby.\nCareful: the Frenzied Plaguehounds north-east of the hut are 57-58, a level or two over you: pull them one at a time."] = "向北騎往{area:2627}。{npc:12384}住在廢棄的小屋裡，他的收據冊在附近的旅店廢墟中。\n小心：小屋東北方的狂怒的瘟疫犬是57-58級，比你高一兩級：一次拉一隻。",
	-- ["Ride north up the road to the Northridge lumber mill; {npc:11610} hides at the camp's edge."] = "沿著道路向北騎往北山伐木場；{npc:11610}躲在營地邊緣。",
	-- ["Ride north-west to the Dalson farm. The diary lies in the barn; a wandering skeleton carries the outhouse key, and {npc:10836} waits in the outhouse with the cabinet key."] = "向西北騎往達爾松的農場。日記在穀倉裡；一具遊蕩的骷髏帶著廁所的鑰匙，{npc:10836}在廁所裡等著，身上有櫃子的鑰匙。",
	-- ["Ride on west to {area:3425}. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "繼續向西騎到{area:3425}。{npc:15189}在他那棟樓的樓上：從裡面上樓，箭頭分不清樓層。",
	-- ["Ride out of the crater's north-western pass into {zone:1451}: {npc:13220} stands at {area:3077}, where the pass comes out."] = "從環形山西北的山口騎出去到{zone:1451}：{npc:13220}站在山口出來的地方、{area:3077}。",
	-- ["Ride south to {area:201}, where {npc:11078} guards the cauldron."] = "向南騎往{area:201}，{npc:11078}在那裡守護著瘟疫之鍋。",
	-- ["Ride south-west to the camp."] = "向西南騎回營地。",
	-- ["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "向西南騎往{area:1938}的{npc:7771}營地。",
	-- ["Ride west along the road to the hot springs."] = "沿著道路向西騎往溫泉。",
	-- ["Ride west into the Ravenwind Ruins: {npc:7774} hides in the small round building at the back. Open the chest beside her for {item:9189}: it lasts 15 minutes, like the quest."] = "向西騎進鴉風廢墟：{npc:7774}躲在後方的小圓形建築裡。打開她旁邊的箱子取得{item:9189}：效果持續15分鐘，和任務時限一樣。",
	-- ["Ride west past {area:541} and south down the western side to {area:543}: {npc:10302} the goblin sits by the water."] = "向西經過{area:541}，再沿西側向南前往{area:543}：哥布林{npc:10302}坐在水邊。",
	-- ["Ride west to {area:2627}. Plaguehound Runts, Plaguebats and Carrion Grubs roam its woods; fill the {item:15042} at the big termite mounds and kill the Frenzied Plaguehounds further north."] = "向西騎往{area:2627}。瘟疫幼犬、瘟疫蝙蝠和腐肉蟲在樹林中遊蕩；在大白蟻丘裝滿{item:15042}，並擊殺更北邊的狂怒的瘟疫犬。",
	-- ["Scare {npc:7583} with {item:12928}"] = "用{item:12928}嚇唬{npc:7583}",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {quest:5401} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "骷髏撕掠者和被奴役的食屍鬼在營地北邊的田野遊蕩；裝備{quest:5401}時，這裡所有天譴軍都會掉落天譴石（先把它裝備在飾品欄）。\n小心：這些不死生物很遠就會發現你，拉到一隻時附近其他不死生物也會加入戰鬥。\n小心：{npc:10411}（3個重生點，15分鐘重生）脫戰時會隱形，戰鬥開始後會召喚石翼石像鬼。",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones."] = "骷髏剝皮者和被奴役的食屍鬼在營地北邊的田野中遊蕩；這裡所有的天譴軍都會掉落天譴石。",
	-- ["Small lockboxes lie in the rubble all over Andorhal; each holds a watch."] = "安多哈爾各處的瓦礫堆中散落著小型保險箱；每個裡面都有一只懷錶。",
	-- ["Stormwind City"] = "暴風城",
	-- ["Take the boat to the mainland and ride north-east past the {area:1119} to {npc:7775}'s camp. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "搭船回到大陸，向東北騎過{area:1119}，前往{npc:7775}的營地。他用{item:11242}釀製{item:11243}：接下他的差事來換一瓶。",
	-- ["Take the boat to the mainland and ride north-east to {npc:14637}'s camp by the {area:1119}."] = "搭船前往大陸，向東北騎往{area:1119}旁{npc:14637}的營地。",
	-- ["Tar Beasts wallow in the {area:538}; the fire elementals of {area:537} in the middle carry the ash; the Gorishi wasps of the {area:540} in the south carry the gland. Every creature in the crater can drop {item:11018}.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "焦油獸在{area:538}裡打滾；中部{area:537}的火元素攜帶著灰燼；南部{area:540}的格里什黃蜂攜帶著腺體。環形山裡的每種生物都可能掉落{item:11018}。\n注意：生命值降到45%以下的格里什工蜂有50%機率呼叫25碼內的同伴支援。",
	-- ["Temple of the Moon"] = "月神殿",
	-- ["Ten {item:11040} from the {item:11020}"] = "從{item:11020}取得十個{item:11040}",
	-- ["The Gorishi hive"] = "格里什蟲巢",
	-- ["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "焦油怪和焦油領主在{area:538}裡打滾，位於避難所南邊、往下進入環形山的路上。",
	-- ["The cauldron now offers its own task; the skeletons around it drop Osseous Agitators."] = "瘟疫之鍋現在會提供自己的任務；周圍的骷髏會掉落骨質分離素。",
	-- ["The cauldron sits at the {area:202}, by {npc:10739}' farm."] = "瘟疫之鍋位於{area:202}，在{npc:10739}的農場旁。",
	-- ["The crater"] = "環形山",
	-- ["The fields"] = "田野",
	-- ["The giant {npc:7765} sits just north-west of {npc:7775}'s camp."] = "巨人{npc:7765}就坐在{npc:7775}營地的西北邊。",
	-- ["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "大猩猩生活在{area:541}東邊的{area:1943}。把它們的毛皮留給{npc:9619}。別進最深的洞穴：{npc:9622}是55級。\n注意：安戈洛大猩猩（50-51級）生命值降到25%後會呼叫20碼內的同伴支援。該區域有一個滿是猩猩的洞穴，在那裡戰鬥會引來大量增援。",
	-- ["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "猩猩住在水晶塔東邊不遠的{area:1943}：趁你在上面時，現在就替{npc:9619}收集毛皮。別進最深的洞穴：{npc:9622}是55級。\n小心：安戈洛猩猩（50-51級）血量降到25%時會向20碼內的同伴求援。這一帶有個滿是猩猩的洞穴，在那裡戰鬥會引來大量怪物。",
	-- ["The next guide starts here in {area:392} and flies on to {area:976}."] = "下一份指南從{area:392}這裡開始，然後飛往{area:976}。",
	-- ["The pelts come from the gorillas on {area:1943}"] = "毛皮來自{area:1943}的猩猩",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "水晶塔位於{npc:9684}巢穴上方的東面懸崖上；探險隊的{item:11113}在東部叢林的廢棄營地裡。",
	-- ["The pylon stands on the slope east of the refuge. {npc:9166} circle the slopes around it: they count for {npc:9997}."] = "水晶塔位於避難所東邊的山坡上。{npc:9166}在周圍的山坡上盤旋：牠們算在{npc:9997}的任務裡。",
	-- ["The pylon stands on the western cliffs."] = "水晶塔位於西面懸崖上。",
	-- ["The shrunken giants roam the {area:1119}; the sea elementals wade along the coast to the west."] = "被縮小的巨人在{area:1119}遊蕩；海元素沿著西邊的海岸涉水而行。",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "洋娃娃的三個部分在{area:2262}的廢屋裡；撿起其中一個可能會引出鬼魂。把它們組合成洋娃娃。",
	-- ["The tortured druids and sentinels haunt the ruined village south-west of {npc:13220}."] = "被折磨的德魯伊和被折磨的哨兵在{npc:13220}西南方的廢墟村莊出沒。",
	-- ["The wooden sign beside {npc:9997}"] = "{npc:9997}旁邊的木牌",
	-- ["The {area:2742} tower"] = "{area:2742}高塔",
	-- ["The {item:11242} grows inside a ruined building north of {npc:7765}: climb in through the break in its wall from the ledge beside it."] = "{item:11242}生長在{npc:7765}北邊一棟廢墟建築裡：從旁邊的岩架穿過牆上的破口爬進去。",
	-- ["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417}在{npc:9619}營地西邊，騎一小段路就到。",
	-- ["Umber in {area:493}: keep it"] = "{area:493}的阿姆伯爾：保留此任務",
	-- ["Umber in {zone:1450}: keep it"] = "{zone:1450}的阿姆伯爾：保留此任務",
	-- ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "在城鎮北側的每個穀倉旁使用{item:12627}，引出時間寄生蟲（{npc:10717}），一個穀倉接一個穀倉。\n小心：時間寄生蟲是55-57級：一次引一個穀倉，遠離街上的骷髏督軍（{npc:1788}）和血肉魔像（{npc:1805}）（57，精英）。",
	-- ["Use the {item:12627} by the grain silos to draw out Temporal Parasites. {quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}."] = "在穀倉旁使用{item:12627}引出時光寄生蟲。{quest:5154}是市政廳裡發霉的書籍之一。城裡的每具骷髏都會掉落{quest:5537}。",
	-- ["Use the {item:12627} by the grain silos to draw out Temporal Parasites. {quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: the Temporal Parasites are 55-57, and Skeletal Warlords and Flesh Golems (57, elites) walk the streets: draw the parasites out by the silos, one at a time, and let the elites pass."] = "在穀倉旁使用{item:12627}引出時光寄生蟲。{quest:5154}是市政廳裡發霉的書籍之一。城裡的每具骷髏都會掉落{quest:5537}。\n小心：時光寄生蟲是55-57級，骷髏督軍和血肉魔像（57，精英）在街上巡邏：在穀倉旁一次引一隻寄生蟲，讓精英走過去。",
	-- ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp."] = "在營地北邊、安多哈爾周圍四座哨塔的塔底各使用一次{item:12815}。",
	-- ["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "在營地北邊、安多哈爾外圍的四座瞭望塔底下各使用一次{item:12815}。\n小心：骷髏督軍和血肉魔像（57，精英）在安多哈爾街上巡邏，{npc:7572}（59，精英）在安多哈爾和北谷之間遊蕩：待在鎮邊的塔旁，讓它們走過去。",
	-- ["Walk into {area:1769} and take the {area:493} branch of the tunnel to {area:2361}."] = "走進{area:1769}，沿著隧道的{area:493}岔路前往{area:2361}。",
	-- ["Walk into {area:1769} and take the {zone:1450} branch of the tunnel to {area:2361}."] = "走進{area:1769}，沿著隧道的{zone:1450}岔路前往{area:2361}。",
	-- ["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle."] = "向西穿過環形山南側：恐龍骨頭散落在西南方的地上，周圍有劍龍：牠們是精英，避開牠們撿骨頭，其餘的從異齒龍身上取得。探險隊的{item:11112}在西南方的叢林裡。",
	-- ["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "沿著環形山南側向西走：這裡滿是格瑞希蟲巢。在孵化室（掛著幼蟲的房間）使用刮取瓶。",
	-- ["Western Pylon"] = "西部水晶塔",
	-- ["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "你在路線之前來這裡時錯過了這一步：現在先做它。它很快，還會開啟後面的任務。",
	-- ["Zapped giants and sea elementals"] = "被縮小的巨人與海元素",
	-- ["grind on {npc:11740}"] = "刷{npc:11740}",
	-- ["grind on {npc:1796} at the {area:202}, {zone:1422}"] = "在{zone:1422}的{area:202}擊殺{npc:1796}練等",
	-- ["their trainers are in {zone:1457} too"] = "他們的訓練師也在{zone:1457}",
	-- ["{area:150} flight master"] = "{area:150}飛行管理員",
	-- ["{area:1942}: kill these as you meet them"] = "{area:1942}：遇到就殺",
	-- ["{area:1943}: kill these as you meet them"] = "{area:1943}：遇到時順手擊殺",
	-- ["{area:200} cauldron"] = "{area:200}的瘟疫之鍋",
	-- ["{area:201} cauldron"] = "{area:201}的瘟疫之鍋",
	-- ["{area:348} flight master"] = "{area:348}飛行管理員",
	-- ["{area:392} flight master"] = "{area:392}飛行管理員",
	-- ["{area:442} flight master"] = "{area:442}飛行管理員",
	-- ["{area:489} flight master"] = "{area:489}飛行管理員",
	-- ["{area:538}: kill these as you meet them"] = "{area:538}：遇到就殺",
	-- ["{area:702} flight master"] = "{area:702}飛行管理員",
	-- ["{area:976} flight master"] = "{area:976}飛行管理員",
	-- ["{item:11478}; below ground"] = "{item:11478}；地下",
	-- ["{item:11479}; below ground"] = "{item:11479}；地下",
	-- ["{item:11480}; below ground"] = "{item:11480}；地下",
	-- ["{item:12841}: wear the {quest:5401} while you kill"] = "{item:12841}：擊殺時要裝備{quest:5401}",
	-- ["{item:12954} lies in the town hall of {area:190}, west of {npc:1855}: the Scarlet guards stand close together."] = "{item:12954}在{npc:1855}西邊{area:190}的市政廳裡：血色衛兵站得很密集。",
	-- ["{item:12955} lies east of the barn at {area:201}."] = "{item:12955}在{area:201}穀倉的東邊。",
	-- ["{item:13320}, from {npc:11056}"] = "{item:13320}，來自{npc:11056}",
	-- ["{item:14613}, from {npc:11886} (57, elite): grouping up is advised"] = "{item:14613}，來自{npc:11886}（57級，精英）：建議組隊",
	-- ["{npc:10300}: her escort comes later on the route"] = "{npc:10300}：她的護送任務在路線稍後",
	-- ["{npc:10667} waits in the ruined inn on the west side of Andorhal."] = "{npc:10667}在安多哈爾西側的旅店廢墟裡等候。",
	-- ["{npc:10739} stands by the farm at the {area:202}, north-east of the fields."] = "{npc:10739}站在田野東北方{area:202}的農場旁。",
	-- ["{npc:10778}'s ghost wanders by the farmhouse of {area:199}, west of {area:200}; her parcel lies inside."] = "{npc:10778}的鬼魂在{area:200}西邊{area:199}的農舍旁徘徊；她的包裹就在屋裡。",
	-- ["{npc:10878} and {npc:7740} stand by the Temple of the Moon; fill {item:11682} at the moonwell inside."] = "{npc:10878}和{npc:7740}站在月神殿旁；在殿內的月井裝滿{item:11682}。",
	-- ["{npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path now; the {zone:2482} guide flies to {area:493}, and the {zone:1451} guide comes back here."] = "{area:493}的飛行管理員{npc:10897}站在湖的南邊，{area:2361}外面：現在就學會這條飛行路線；{zone:2482}指南會飛往{area:493}，{zone:1451}指南則會再回到這裡。",
	-- ["{npc:10927}'s farmhouse stands on the hill east of the camp; {npc:10936}'s monument is just north of it."] = "{npc:10927}的農舍在營地東邊的山丘上；{npc:10936}的紀念碑就在它北邊。",
	-- ["{npc:11038}, by the graves south of the chapel"] = "{npc:11038}，在禮拜堂南邊的墳墓旁",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "{npc:11063}的下一個任務在{area:2264}，那裡都是57-60級的天譴軍：跳過。",
	-- ["{npc:11075} guards the cauldron in {area:199}, west of Andorhal."] = "{npc:11075}守護著安多哈爾西邊{area:199}的瘟疫之鍋。",
	-- ["{npc:11140} stands by Augustus' hut in {area:2627}."] = "{npc:11140}站在{area:2627}奧古斯圖斯的小屋旁。",
	-- ["{npc:11610}'s next task, {npc:11613} and {npc:11611}, waits for the {zone:1451} guide's Plaguelands leg: take it then."] = "{npc:11610}的下一個任務，{npc:11613}和{npc:11611}，留到{zone:1451}指南的瘟疫之地行程：到時再接。",
	-- ["{npc:11613} walks the Northridge camp east of {npc:11610}; {npc:11611} guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613}在{npc:11610}東邊的北山營地走動；{npc:11611}守衛著{area:190}南側通道的塔樓。\n小心：塔樓底部站著守衛，另有一名在周圍巡邏。和杜爾根開打前先清掉他們，以免他們加入戰鬥。",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}：白蟻稍後在{area:2627}處理",
	-- ["{npc:11886} is elite: grouping up is advised"] = "{npc:11886}是精英：建議組隊",
	-- ["{npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "{npc:14722}收六十個絲綢、六十個魔紋布和六十個{item:14047}：交掉身上帶的（或在拍賣行買），其餘跳過。",
	-- ["{npc:15189}'s and {npc:15191}'s next tasks (the Stonelash scorpids and the Dredge Crushers) wait for the {zone:1451} guide's {area:3425} stop: take them then."] = "{npc:15189}和{npc:15191}的下一個任務（石鞭蠍和掘泥摧毀者）留到{zone:1451}指南的{area:3425}站再接。",
	-- ["{npc:16256}: the last guide binds here, so this usually ticks at once"] = "{npc:16256}：上一份指南在這裡綁定爐石，所以這一步通常會立即完成",
	-- ["{npc:17082}, at the Alliance tents"] = "{npc:17082}，在聯盟帳篷旁",
	-- ["{npc:1852} is a level 61 elite"] = "{npc:1852}是61級精英",
	-- ["{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{npc:1852}是精英：建議組隊。他在安多哈爾中央守著他的護符匣。",
	-- ["{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal.\nSmall lockboxes lie in the rubble all over Andorhal; each holds a watch.\nCareful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth."] = "{npc:1852}是精英：建議組隊。他在安多哈爾中部守護著自己的命匣。\n安多哈爾各處的瓦礫中散落著小鎖箱；每個裡面都有一隻懷錶。\n注意：食屍鬼和骷髏通常站在箱子旁，你一靠近就會攻擊。灼熱食屍鬼還會傷害附近的人，並會打破潛行。",
	-- ["{npc:332}, in SI:7"] = "{npc:332}，在軍情七處",
	-- ["{npc:5411} in {area:976}: keep it"] = "{area:976}的{npc:5411}：保留此任務",
	-- ["{npc:5594}, inside"] = "{npc:5594}，室內",
	-- ["{npc:5901}, on the coast north of town"] = "{npc:5901}，在城鎮北邊的海岸",
	-- ["{npc:7740}: keep it for {area:976}"] = "{npc:7740}：保留給{area:976}",
	-- ["{npc:7775}'s camp lies north of the {area:1119}. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "{npc:7775}的營地在{area:1119}北邊。他用{item:11242}釀製{item:11243}：接下他的差事來換一瓶。",
	-- ["{npc:7775}'s camp lies north of the {area:1119}. He sells the {item:11243} once he has his bait."] = "{npc:7775}的營地在{area:1119}北邊。他拿到誘餌後就會販售{item:11243}。",
	-- ["{npc:7876}, north side of town: the tar is in Un'Goro, keep it"] = "{npc:7876}，在城鎮北邊：焦油在安戈洛，留著",
	-- ["{npc:7900}: keep it for {area:440}"] = "{npc:7900}：保留給{area:440}",
	-- ["{npc:7900}: keep it for {zone:1446}"] = "{npc:7900}：保留給{zone:1446}",
	-- ["{npc:8496}: keep it for Un'Goro; inside"] = "{npc:8496}：保留給安戈洛；在裡面",
	-- ["{npc:8598}, 170 yd north-east"] = "{npc:8598}，東北方170碼",
	-- ["{npc:9047}, in the {area:1658}"] = "{npc:9047}，在{area:1658}",
	-- ["{npc:9117}, below ground"] = "{npc:9117}，地下",
	-- ["{npc:9299} in {area:976}: keep it"] = "{area:976}的{npc:9299}：保留此任務",
	-- ["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299}是鎮東邊不遠墓地裡的鬼魂：在那裡喝下{item:11243}，你會死亡，釋放靈魂後以鬼魂狀態和他交談。然後跑回屍體復活：墓碑就在附近。",
	-- ["{npc:9299} waits at the graveyard just east of town; the gravestone stands nearby."] = "{npc:9299}在城鎮東邊的墓地等候；墓碑就在附近。",
	-- ["{npc:9619} camps at the foot of the ramp into the crater."] = "{npc:9619}在進入環形山的坡道腳下紮營。",
	-- ["{npc:9684}'s lair lies in the jungle north of {npc:9619}, below the eastern cliffs: use {item:11568} there. {npc:9684} is level 56: start at full health."] = "{npc:9684}的巢穴位於{npc:9619}北邊的叢林，在東面懸崖下方：在那裡使用{item:11568}。{npc:9684}是56級：滿血再開打。",
	-- ["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999}坐在環形山中央{area:537}的東南坡上。",
	-- ["{object:177667}, below ground"] = "{object:177667}，地下",
	-- ["{object:179565}; inside"] = "{object:179565}；室內",
	-- ["{quest:3444} is in {area:392}"] = "{quest:3444}在{area:392}",
	-- ["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}，如果你身上還帶著第一次來時的任務",
	-- ["{quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets: let them pass.\n{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{quest:5154}是市政廳裡那些發霉的書卷之一。鎮上的每個骷髏都會掉落{quest:5537}。\n小心：骷髏督軍（{npc:1788}）和血肉魔像（{npc:1805}）（57，精英）在街上巡邏：讓牠們過去。\n{npc:1852}是精英：建議組小隊。他在安多哈爾中央守護著他的護命匣。",
	-- ["{quest:6762} in {area:493}: keep it"] = "{area:493}的{quest:6762}：保留此任務",
	-- ["{quest:6762} in {zone:1450}: keep it"] = "{zone:1450}的{quest:6762}：保留此任務",
	-- ["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}，如果第一次來之後有暴掠龍掉落了鱗片",
	-- ["{zone:1449}: kill these as you meet them"] = "{zone:1449}：沿途擊殺以下目標",
	-- ["{zone:1451}: kill these as you meet them"] = "{zone:1451}：沿途擊殺以下目標",
	-- ["{zone:1455}, where the next guide trains, has no druid trainer"] = "下一份指南學習技能的{zone:1455}沒有德魯伊訓練師",
}
