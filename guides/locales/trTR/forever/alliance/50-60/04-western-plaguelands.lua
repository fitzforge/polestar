-- Turkish (trTR): the guide forever/alliance/50-60/04-western-plaguelands (forever/alliance/50-60/04-western-plaguelands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1423} Eastern Plaguelands · {zone:1452} Winterspring · {zone:1448} Felwood
	["Western & {zone:1423}, {zone:1452} & {zone:1448}"] = "",
	-- {zone:1452} Winterspring · {zone:1448} Felwood · {zone:2482} Mount Hyjal
	["Both Plaguelands in one Eastern Kingdoms sweep, then {zone:1452} and {zone:1448} before {zone:2482}."] = "",

	-- Step 1: Ironforge
	-- {npc:14724} Bubulo Acerbus · {npc:14723} Mistina Steelshield · {item:14047} Runecloth
	["{npc:14724} and {npc:14723} each take sixty Wool, sixty Silk and sixty Mageweave, then sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "{npc:14724} ve {npc:14723} her biri 60 Wool, 60 Silk ve 60 Mageweave, ardından 60 {item:14047} alır: üzerinde olanı teslim et (ya da Auction House'tan satın al), gerisini atla.",
	-- {npc:15187} Cenarion Emissary Jademoon · {npc:15191} Windcaller Proudhorn · {zone:1451} Silithus
	["{npc:15187}, by the flight master where you land: for {npc:15191} in {zone:1451}, on the last guide; keep it"] = "{npc:15187}, indiğin yerdeki uçuş ustasının yanında: son rehberde {zone:1451} bölgesindeki {npc:15191} için; elinde tut",
	-- {npc:13843} Lieutenant Rotimer · {npc:13841} Lieutenant Haggerdin · {area:3197} Chillwind Camp
	["{npc:13843}: for {npc:13841}, on the way to {area:3197}"] = "{npc:13843}: {area:3197}'e giderken {npc:13841} için",
	-- {item:2592} Wool Cloth
	["{item:2592}, from your bags"] = "{item:2592}, çantandan",
	-- {item:4306} Silk Cloth
	["{item:4306}, from your bags"] = "{item:4306}, çantandan",
	-- {item:4338} Mageweave Cloth
	["{item:4338}, from your bags"] = "{item:4338}, çantandan",
	-- {item:14047} Runecloth
	["{item:14047}, from your bags"] = "{item:14047}, çantandan",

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
	["Fly to {area:271}"] = "{area:271}'a uç",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455} uçuş ustası",

	-- Step 6: Orphan Matron Aria
	-- {area:271} Southshore · {area:279} Dalaran · {npc:34365} Orphan Matron Aria
	["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them."] = "Binekle {area:271}'dan kuzeye, Alterac'a gir ve batıya, {area:279} surlarına git: {npc:34365} surların dışında durur.",

	-- Step 7: Arille Azuregaze: A Taste of Home
	-- {item:274966} Silvermoon Shimmerwine · {npc:29049} Arille Azuregaze · {area:279} Dalaran · {area:3197} Chillwind Camp
	["Hand the {item:274966} to {npc:29049} beside the walls of {area:279} before riding north to {area:3197}."] = "",

	-- Step 8: Lieutenant Haggerdin
	-- {npc:13841} Lieutenant Haggerdin · {area:3197} Chillwind Camp
	["{npc:13841} camps beside the road north to {area:3197}."] = "{npc:13841}, {area:3197}'e giden kuzey yolunun kenarında kamp kurmuş.",

	-- Step 9: Chillwind Camp: Clear the Way
	-- {npc:10838} Commander Ashlam Valorfist · {quest:5092} Clear the Way
	-- was: ["Without the {zone:1428} guide's {area:3197} quests: {npc:10838} stands in the middle of the camp. His {quest:5092} opens the camp's chain."] = "{zone:1428} rehberinin {area:3197} görevleri yoksa: {npc:10838} kampın ortasında durur. Verdiği {quest:5092} görevi kampın görev zincirini başlatır."
	["{npc:10838} stands in the middle of the camp. His {quest:5092} opens the camp's chain."] = "",

	-- Step 10: Sorrow Hill: Clear the Way
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul
	["Skeletal Flayers and Slavering Ghouls (50) roam the fields just north of the camp.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled."] = "Skeletal Flayers ve Slavering Ghouls (50), kampın hemen kuzeyindeki tarlalarda dolaşır.\nDikkat: Bu ölümsüzler seni çok uzaktan fark eder ve biri çekildiğinde yakındaki diğer ölümsüzler de savaşa katılır.",

	-- Step 11: Chillwind Camp: the cauldrons
	-- {area:3197} Chillwind Camp
	["{area:3197}: the cauldrons"] = "{area:3197}: kazanlar",
	-- {npc:11053} High Priestess MacDonnell
	["Back to the camp: Valorfist, then {npc:11053} beside him."] = "Kampa dön: önce Valorfist, ardından yanındaki {npc:11053}.",
	-- {area:199} Felstone Field
	["{area:199}'s cauldron, next on this loop"] = "",

	-- Step 12: Chillwind Camp
	["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "Pureheart, Dumah, Valorfist ve MacDonnell kampın ortasında, uçuş ustasının yanında durur.",
	-- {npc:11616} Nathaniel Dumah · {area:2277} Plaguewood
	["{npc:11616}: the termites come later, in the {area:2277}"] = "{npc:11616}: termitler daha sonra, {area:2277}'da gelir",
	-- {npc:10838} Commander Ashlam Valorfist · {area:199} Felstone Field
	["{npc:10838}: the watchtowers stand around Andorhal, on the way to {area:199}"] = "{npc:10838}: gözetleme kuleleri Andorhal'ın çevresinde, {area:199}'e giden yoldadır",

	-- Step 13: Argent Officer Pureheart
	-- {quest:5401} Argent Dawn Commission
	["No {quest:5401} yet? Pureheart gives you one here. Wear it in a trinket slot: the Scourge drop Scourgestones only while it is worn."] = "",

	-- Step 14: The Andorhal watchtowers
	["The Andorhal watchtowers"] = "Andorhal gözetleme kuleleri",
	-- {item:12815} Beacon Torch · {area:199} Felstone Field · {npc:7572} Fallen Hero of the Horde
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	["Use the {item:12815} at the foot of each of the four watchtowers around the edge of Andorhal, north of the camp, on the way to {area:199}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk Andorhal's streets, and the {npc:7572} (59, elite) wanders between Andorhal and Northridge: keep to the towers at the town's edge and let them pass."] = "Kampın kuzeyinde, {area:199} yolunda, Andorhal'ın kenarındaki dört gözetleme kulesinin her birinin dibinde {item:12815} kullan.\nDikkat: Skeletal Warlords ve Flesh Golems (57, elit) Andorhal sokaklarında dolaşır, {npc:7572} (59, elit) ise Andorhal ile Northridge arasında gezinir: kasabanın kenarındaki kulelerden ayrılma ve onların geçip gitmesini bekle.",
	-- {npc:10902} Andorhal Tower One · {item:12815} Beacon Torch
	["Mark {npc:10902} with the {item:12815}"] = "{item:12815} ile {npc:10902}'ı işaretle",
	-- {npc:10903} Andorhal Tower Two · {item:12815} Beacon Torch
	["Mark {npc:10903} with the {item:12815}"] = "{item:12815} ile {npc:10903}'yu işaretle",
	-- {npc:10904} Andorhal Tower Three · {item:12815} Beacon Torch
	["Mark {npc:10904} with the {item:12815}"] = "{item:12815} ile {npc:10904}'yi işaretle",
	-- {npc:10905} Andorhal Tower Four · {item:12815} Beacon Torch
	["Mark {npc:10905} with the {item:12815}"] = "{item:12815} ile {npc:10905}'u işaretle",

	-- Step 15: Felstone Field cauldron
	-- {area:199} Felstone Field
	["{area:199} cauldron"] = "{area:199} kazanı",
	-- {area:199} Felstone Field · {npc:11075} Cauldron Lord Bilemaw · {npc:10778} Janice Felstone · {zone:1453} Stormwind
	-- plural, as words: Jabbering Ghouls = {npc:10801} Jabbering Ghoul
	["West of Andorhal to {area:199}: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54).\n{npc:10778}'s ghost wanders by the farmhouse at the field's edge, upstairs; her parcel lies inside the house: take it for {zone:1453}, at the end of this guide."] = "Andorhal'ın batısına, {area:199}'e git: {npc:11075} (53), Jabbering Ghouls (54) arasında kazanı korur.\n{npc:10778}'un hayaleti tarlanın kenarındaki çiftlik evinin üst katında dolaşır; paketi evin içindedir: bu rehberin sonunda {zone:1453}'e götürmek için al.",
	-- {npc:10778} Janice Felstone
	["{npc:10778}, upstairs in the farmhouse"] = "{npc:10778}, çiftlik evinin üst katında",
	-- {object:175894} Janice's Parcel
	["{object:175894}, inside"] = "{object:175894}, içeride",
	-- {zone:1453} Stormwind
	["For {zone:1453}: keep it"] = "{zone:1453} için: elinde tut",

	-- Step 16: Chillwind Camp
	-- {area:3197} Chillwind Camp
	["Back to {area:3197}."] = "{area:3197}'e dön.",
	-- {area:200} Dalson's Tears
	["The cauldron is at {area:200}"] = "Kazan {area:200} alanındadır",

	-- Step 17: Commander Ashlam Valorfist: Alas, Andorhal
	-- {quest:211} Alas, Andorhal · {npc:1852} Araj the Summoner
	-- plural, as words: Spectral Attendants = {npc:11873} Spectral Attendant
	["{quest:211} is a group quest: {npc:1852} is a level 61 elite surrounded by level 60 Spectral Attendants in the center of Andorhal. Skip it if you are alone."] = "",

	-- Step 18: Sorrow Hill: kill these as you meet them
	-- {area:197} Sorrow Hill
	["{area:197}: kill these as you meet them"] = "{area:197}: bunları karşına çıktıkça öldür",
	-- {item:12846} Argent Dawn Commission · {npc:10411} Eye of Naxxramas
	-- plural, as words: Skeletal Flayers = {npc:1783} Skeletal Flayer · Slavering Ghouls = {npc:1791} Slavering Ghoul · Rockwing Gargoyles = {npc:10408} Rockwing Gargoyle
	["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {item:12846} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Skeletal Flayers ve Slavering Ghouls kampın kuzeyindeki tarlalarda dolaşır; {item:12846} takılıyken buradaki tüm Scourge yaratıkları Scourgestone düşürür (önce onu trinket olarak kuşan).\nDikkat: Bu ölümsüzler seni çok uzaktan fark eder ve biri çekildiğinde yakındaki diğer ölümsüzler de savaşa katılır.\nDikkat: {npc:10411} (3 doğma noktası, 15 dk'da yeniden doğar) savaş dışındayken görünmez olur ve savaş başlayınca Rockwing Gargoyles çağırır.",
	["Scourgestones drop only while you wear it"] = "",
	-- {item:12840} Minion's Scourgestone · {object:92525} Argent Dawn
	["{item:12840} (optional {object:92525} rep while wearing the Commission)"] = "",

	-- Step 19: Marlene Redpath
	-- {area:3197} Chillwind Camp · {npc:10927} Marlene Redpath · {area:197} Sorrow Hill · {quest:5142} Little Pamela · {area:2262} Darrowshire
	["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the ghost in {area:2262}, the next stop."] = "{area:3197}'ten doğuya giden yolda, {area:197} tepesinde {npc:10927} adlı kadının çiftlik evi durur: verdiği {quest:5142} görevi seni sıradaki durak olan {area:2262}'daki hayalete götürür.",
	-- {npc:10927} Marlene Redpath · {area:2262} Darrowshire
	["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: {area:2262} için elinde tut",

	-- Step 20: Into Eastern Plaguelands
	-- {zone:1423} Eastern Plaguelands
	["Into {zone:1423}"] = "{zone:1423} bölgesine",
	-- {zone:1422} Western Plaguelands
	["Follow the southern road east out of the {zone:1422}."] = "{zone:1422} bölgesinden doğuya çıkan güney yolunu takip et.",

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
	["{npc:10926}'s doll"] = "{npc:10926}'in bebeği",
	-- {area:2262} Darrowshire
	["The three doll pieces are in the ruined houses of {area:2262}. Picking one up can call out ghosts."] = "Bebeğin üç parçası {area:2262}'ın yıkık evlerindedir. Birini almak hayaletleri ortaya çıkarabilir.",
	-- {item:12886} Pamela's Doll's Head
	["{item:12886}; inside"] = "{item:12886}; içeride",
	-- {item:12888} Pamela's Doll's Right Side
	["{item:12888}; inside"] = "{item:12888}; içeride",

	-- Step 25: Pamela Redpath
	-- {quest:5152} Auntie Marlene · {zone:1422} Western Plaguelands
	["{quest:5152}, back in the {zone:1422}: keep it"] = "{quest:5152}, {zone:1422} bölgesine dönünce: elinde tut",
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["{npc:11063} at {area:2268}, on this guide's second ride east: keep it"] = "{area:2268}'daki {npc:11063}, bu rehberin doğuya ikinci yolculuğunda: elinde tut",

	-- Step 26: Marlene Redpath
	-- {npc:10927} Marlene Redpath · {npc:10936} Joseph Redpath
	["Ride back west along the road to {npc:10927}'s farmhouse; {npc:10936}'s monument is just north of it."] = "Binekle yol boyunca batıya, {npc:10927} adlı kadının çiftlik evine dön; {npc:10936}'in anıtı hemen kuzeyindedir.",
	["Upstairs"] = "Üst kat",
	-- {npc:10667} Chromie
	["{npc:10667} in Andorhal, later on this loop: keep it"] = "Andorhal'daki {npc:10667}, bu turda daha sonra: elinde tut",
	-- {item:12894} Joseph's Wedding Ring
	["{item:12894}, at the monument"] = "{item:12894}, anıtın yanında",

	-- Step 27: Mulgris Deepriver
	-- {npc:10739} Mulgris Deepriver · {area:202} Writhing Haunt · {npc:10927} Marlene Redpath
	["{npc:10739} stands by the farm at the {area:202}, north of {npc:10927}."] = "{npc:10739}, {npc:10927}'in kuzeyinde, {area:202}'taki çiftliğin yanında duruyor.",
	["Inside"] = "İçeride",

	-- Step 28: Writhing Haunt: kill these as you meet them
	-- {area:202} Writhing Haunt
	["{area:202}: kill these as you meet them"] = "{area:202}: karşına çıktıkça bunları öldür",
	-- {item:12841} Invader's Scourgestone · {item:12846} Argent Dawn Commission
	-- was: ["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}: öldürürken {item:12846} takılı olsun"
	["{item:12841}: wear the {item:12846} while you kill (optional)"] = "",

	-- Step 30: Diseased Grizzlies
	["Diseased Grizzlies"] = "Diseased Grizzlies",
	-- {area:202} Writhing Haunt · {npc:10739} Mulgris Deepriver
	["The Diseased Grizzlies (55-56) roam the woods around the {area:202}, east and north of {npc:10739}."] = "Diseased Grizzlies (55-56), {area:202} çevresindeki ormanlarda, {npc:10739}'ın doğusunda ve kuzeyinde dolaşır.",

	-- Step 31: Mulgris Deepriver
	-- {quest:4986} Glyphed Oaken Branch · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus
	["{quest:4986}: for {npc:4217} on this guide's {zone:1457} stop: keep it"] = "",

	-- Step 32: Kirsta Deepshadow
	-- {area:200} Dalson's Tears · {npc:11610} Kirsta Deepshadow
	["Ride north past {area:200} to Northridge Lumber Mill: {npc:11610} hides at the southern edge of the camp."] = "",

	-- Step 33: The Scarlet Crusade
	["The Scarlet Crusade"] = "The Scarlet Crusade",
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
	["Andorhal"] = "Andorhal",
	-- {quest:5154} The Annals of Darrowshire · {npc:10996} Fallen Hero · {npc:1852} Araj the Summoner
	-- plural, as words: Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	["{quest:5154} is one of the musty tomes in the town hall: enter from the south side to avoid the {npc:10996} (58-60, elite) patrolling outside the northern door.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets, and {npc:1852} (61, elite) stands in the middle of town: stay to the western side and let them pass."] = "",

	-- Step 37: Chromie: The Annals of Darrowshire
	-- {npc:10667} Chromie · {area:200} Dalson's Tears
	["Return to {npc:10667} upstairs in the ruined inn, then ride north-east to {area:200} at 55+."] = "",
	-- {quest:5210} Brother Carlin · {area:2268} Light's Hope Chapel
	["{quest:5210}, at {area:2268}: keep it"] = "{quest:5210}, {area:2268}'da: elinde tut",

	-- Step 38: Dalson's Tears
	-- {area:200} Dalson's Tears · {object:177289} Scourge Cauldron · {quest:5058} Mrs. Dalson's Diary · {npc:10836} Farmer Dalson
	["Ride north-east to {area:200}: clear the {object:177289} south-west of the farmhouse first; {quest:5058} lies in the barn, a wandering skeleton carries the outhouse key, and {npc:10836} (56) waits in the outhouse with the cabinet key."] = "",
	-- {object:175924} Locked Cabinet
	["{object:175924}, in the farmhouse; inside"] = "{object:175924}, çiftlik evinde; içeride",

	-- Step 39: Argent Officer Pureheart
	-- {area:3197} Chillwind Camp
	["Ride back south to {area:3197}."] = "Binekle güneye, {area:3197}'e dön.",

	-- Step 41: Chillwind Camp
	-- {area:3197} Chillwind Camp · {area:202} Writhing Haunt · {npc:11056} Alchemist Arbington · {quest:5537} Skeletal Fragments
	["Ride south to {area:3197}: pick up the {area:202} cauldron and {npc:11056}'s {quest:5537} before clearing Andorhal and the {area:202} in one pass."] = "",
	-- {npc:10838} Commander Ashlam Valorfist
	["{npc:10838} (from level 55)"] = "{npc:10838} (55. seviyeden itibaren)",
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
	["Andorhal's grain silos"] = "Andorhal'ın tahıl siloları",
	-- plural, as words: Temporal Parasites = {npc:10717} Temporal Parasite · Skeletal Warlords = {npc:1788} Skeletal Warlord · Flesh Golems = {npc:1805} Flesh Golem
	-- was: ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "Kasabanın kuzey tarafındaki her tahıl silosunun yanında {item:12627} kullanarak Temporal Parasites yaratıklarını silo silo, sırayla ortaya çıkar.\nDikkat: Temporal Parasites 55-57 seviyesindedir: onları her seferinde tek bir silodan, sokaklardaki Skeletal Warlords ve Flesh Golems (57, elit) yaratıklarından uzakta çıkar."
	["Stand by each grain silo on the north side of town to draw out Temporal Parasites (55-57), one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "",

	-- Step 46: Chromie: Attuned Dampener watches
	-- {npc:10667} Chromie · {item:12650} Attuned Dampener
	["{npc:10667}: {item:12650} watches"] = "",

	-- Step 47: Andorhal: Attuned Dampener watches
	-- {item:12650} Attuned Dampener
	["Andorhal: {item:12650} watches"] = "",
	["Small lockboxes lie in the rubble all over Andorhal; each holds a watch.\nCareful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth."] = "Andorhal'ın her yanındaki molozların arasında küçük kilitli kutular durur; her birinde bir saat vardır.\nDikkat: Ghoul'lar ve iskeletler genellikle kutuların yanında durur ve yaklaşınca saldırır. Searing ghoul'lar ayrıca yakındaki herkese hasar verir ve Stealth'i bozar.",

	-- Step 48: Chromie: Counting Out Time hand-in
	-- {npc:10667} Chromie · {quest:4972} Counting Out Time
	["{npc:10667}: {quest:4972} hand-in"] = "",

	-- Step 49: Writhing Haunt cauldron
	-- {area:202} Writhing Haunt
	["{area:202} cauldron"] = "{area:202} kazanı",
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
	-- was: ["Ride east along the southern road across the {zone:1423} to {area:2268}: Plaguehound Runts and Plaguebats roam beside it.\nCareful: Gargantuan Plaguebats (60) fly among the smaller bats near the western border: take the Plaguebats of your level."] = "Güney yolunu doğuya takip ederek {zone:1423} bölgesini geç ve {area:2268}'a git: yolun kenarında Plaguehound Runts ve Plaguebats dolaşır.\nDikkat: Batı sınırının yakınında küçük yarasaların arasında Gargantuan Plaguebats (60) uçar: kendi seviyendeki Plaguebats yaratıklarını avla."
	["Ride east along the southern road across the {zone:1423} to {area:2268}: Plaguebats fly beside the road.\nCareful: Gargantuan Plaguebats (60) fly among the smaller bats near the western border: take the Plaguebats of your level."] = "",

	-- Step 53: Light's Hope Chapel
	-- {npc:11063} Carlin Redpath · {quest:5211} Defenders of Darrowshire · {area:2623} Infectis Scar · {area:2624} Blackwood Lake
	["{npc:11063}: {quest:5211}, free 15 spirits from ghouls around {area:2623} and {area:2624}"] = "",
	-- {npc:11038} Caretaker Alen · {quest:6021} Zaeldarr the Outcast · {area:2261} Undercroft · {area:2262} Darrowshire
	["{npc:11038}: {quest:6021} (54-55), in the {area:2261} south-west of {area:2262}"] = "",

	-- Step 54: Carlin Redpath: Heroes of Darrowshire
	-- {area:190} Hearthglen · {item:12955} Redpath's Shield · {area:201} Gahrron's Withering
	-- plural, as words: Haunting Visions = {npc:4472} Haunting Vision
	["The libram is inside {area:190} among elite Scarlet guards, and {item:12955} among Haunting Visions at {area:201}: a group quest."] = "Libram, {area:190} içinde elit Scarlet muhafızlarının arasında, {item:12955} ise {area:201}'de Haunting Visions arasındadır: bir grup görevi.",

	-- Step 55: Villains and Defenders of Darrowshire
	-- {quest:5211} Defenders of Darrowshire
	["Villains and {quest:5211}"] = "",
	-- {area:2623} Infectis Scar · {area:2624} Blackwood Lake · {area:2264} Corin's Crossing
	-- plural, as words: Plaguehounds = {npc:8597} Plaguehound · Darrowshire Spirits = {npc:11064} Darrowshire Spirit · Cannibal Ghouls = {npc:8530} Cannibal Ghoul · Gibbering Ghouls = {npc:8531} Gibbering Ghoul · Diseased Flayers = {npc:8532} Diseased Flayer
	["West into the middle of the zone: Marduk's sword lies in the {area:2623} and Horgus' skull at {area:2624}, north of it, each where ghosts fight; grown Plaguehounds hunt the plains between. Talk to the Darrowshire Spirits that rise when you slay Cannibal Ghouls, Gibbering Ghouls and Diseased Flayers around the Scar and {area:2624} (stay clear of {area:2264}'s higher-level Scourge)."] = "",
	-- {item:12956} Skull of Horgus
	["{item:12956}; underwater"] = "{item:12956}; su altında",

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
	["Ride north-west to {area:2276}, at the edge of the {area:2277}."] = "Binekle kuzeybatıya, {area:2277}'un kenarındaki {area:2276}'a git.",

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
	["Listen to his story"] = "Hikâyesini dinle",
	-- {quest:5781} Of Forgotten Memories · {npc:11886} Mercutio Filthgorger · {area:2261} Undercroft
	["{quest:5781}: {npc:11886} (57) in the {area:2261}"] = "",

	-- Step 69: Undercroft
	-- {area:2261} Undercroft · {npc:11886} Mercutio Filthgorger
	["Cross the river south-east to the {area:2261}, the crypt in the south-west of the zone. Click the loose dirt mound to summon {npc:11886} (57) and his four non-elite adds.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot: clear the ghouls nearby first and pull carefully."] = "",
	-- {item:14613} Taelan's Hammer · {npc:11886} Mercutio Filthgorger
	-- was: ["{item:14613}, from {npc:11886} (57, elite)"] = "{item:14613}, {npc:11886}'dan (57, elit)"
	["{item:14613}, from {npc:11886}"] = "",

	-- Step 70: Tirion Fordring
	-- {quest:5845} Of Lost Honor · {area:2277} Plaguewood
	["{quest:5845}: the symbol lies underwater in the lake south of the {area:2277}"] = "",

	-- Step 71: Eastern Plaguelands
	-- {area:2277} Plaguewood · {area:2268} Light's Hope Chapel
	["Ride to the lake south of the {area:2277}, north-west of {area:2268}."] = "Binekle {area:2277}'un güneyindeki, {area:2268}'ın kuzeybatısındaki göle git.",
	-- {quest:5845} Of Lost Honor
	["The lake for {quest:5845}"] = "{quest:5845} için göl",

	-- Step 72: Of Lost Honor
	["Underwater"] = "Su altında",

	-- Step 73: Tirion Fordring
	-- {npc:1855} Tirion Fordring · {zone:1422} Western Plaguelands
	-- was: ["West across the zone to {npc:1855}'s hut on the way back to {area:3197}."] = "{area:3197}'e dönüş yolunda bölgeyi batıya geçip {npc:1855}'in kulübesine git."
	["West across the zone to {npc:1855}'s hut on the way back to the {zone:1422}."] = "",
	-- {quest:5846} Of Love and Family · {npc:11936} Artist Renfray · {area:2298} Caer Darrow · {area:3197} Chillwind Camp
	["{quest:5846}: {npc:11936} stands at {area:2298}, south of Andorhal on the way back to {area:3197}"] = "",

	-- Step 74: Radley and Durgen
	["Radley and Durgen"] = "Radley ve Durgen",
	-- {zone:1422} Western Plaguelands · {npc:11613} Huntsman Radley · {npc:11610} Kirsta Deepshadow · {npc:11611} Cavalier Durgen · {area:190} Hearthglen
	["Cross back into the {zone:1422} and ride north-west to Northridge Lumber Mill (now at 56+): {npc:11613} (56) walks the camp east of {npc:11610} and {npc:11611} (57) guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "",

	-- Step 75: Kirsta Deepshadow
	-- {npc:11610} Kirsta Deepshadow
	["{npc:11610} hides at the lumber camp's edge."] = "{npc:11610} kereste kampının kenarında saklanır.",

	-- Step 76: Hearthglen overlook
	-- {area:190} Hearthglen
	["{area:190} overlook"] = "{area:190} gözetleme noktası",
	-- {area:190} Hearthglen
	["Climb the hill west of {area:190} to look down on the town.\nCareful: Sentinels posted at the gate can detect stealthed players. Additional sentinels are found within the town, and an elite walks a patrol route nearby."] = "Kasabaya yukarıdan bakmak için {area:190}'in batısındaki tepeye tırman.\nDikkat: Kapıdaki nöbetçiler gizlenmiş oyuncuları fark edebilir. Kasabanın içinde başka nöbetçiler de vardır ve yakınlarda bir elit devriye gezer.",

	-- Step 78: Gahrron's Withering
	-- {area:201} Gahrron's Withering · {npc:11078} Cauldron Lord Soulwrath · {area:2298} Caer Darrow
	["Optional: {area:201} lies south-east of Northridge. {npc:11078} is level 58 and hits hard solo at 56 — clear him if you are 57+ or with a partner, or skip straight to {area:2298}."] = "",
	-- {npc:11053} High Priestess MacDonnell · {area:3197} Chillwind Camp
	["For {npc:11053} at {area:3197}, next"] = "",

	-- Step 79: Davil's Libram
	-- {item:12954} Davil's Libram · {area:190} Hearthglen · {npc:1839} Scarlet High Clerist
	-- plural, as words: Scarlet Paladins = {npc:1834} Scarlet Paladin
	["Careful: Scarlet Paladins (55-56) and priests guard {item:12954} inside {area:190}'s town hall. They are elite, and a {npc:1839} (63, elite) stands near the book. Go in with your group; stay out of the Clerist's reach."] = "Dikkat: Scarlet Paladins (55-56) ve rahipler, {area:190}'in belediye binasının içinde {item:12954} kitabını korur. Hepsi elittir ve kitabın yakınında bir {npc:1839} (63, elit) durur. Grubunla gir; Clerist'in menziline girme.",
	-- {item:12954} Davil's Libram
	["{item:12954}; inside"] = "{item:12954}; içeride",

	-- Step 80: Redpath's Shield
	-- {area:201} Gahrron's Withering
	["The shield lies east of the barn at {area:201}. Take your group around the barn to reach it."] = "Kalkan, {area:201}'deki ahırın doğusundadır. Ona ulaşmak için grubunla ahırın etrafından dolaş.",

	-- Step 81: Carlin Redpath
	-- {npc:11063} Carlin Redpath · {area:2268} Light's Hope Chapel
	["Back to {npc:11063} at {area:2268} with your group."] = "Grubunla {area:2268}'daki {npc:11063}'in yanına dön.",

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
	["Fly to {zone:1453}"] = "{zone:1453}'e uç",
	-- {area:3197} Chillwind Camp
	["{area:3197} flight master"] = "{area:3197} uçuş ustası",

	-- Step 86: Stormwind
	-- {npc:10778} Janice Felstone · {npc:10782} Royal Factor Bathrilor · {object:2096} Trade District · {npc:3520} Ol' Emma · {npc:14722} Clavicus Knavingham · {item:14047} Runecloth
	-- was: ["Without the flight to {zone:1453} at 56 earlier in this guide: {npc:10778}'s parcel goes to {npc:10782} in the {object:2096}, then {npc:3520} takes her own errand on the canals. {npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "Bu rehberde daha önce 56. seviyede {zone:1453}'e uçmadıysan: {npc:10778}'un paketi {object:2096}'teki {npc:10782}'a gider, ardından kanallardaki {npc:3520} kendi işini verir. {npc:14722} 60 Silk, 60 Mageweave ve 60 {item:14047} alır: üzerinde olanı teslim et (ya da Auction House'tan satın al), gerisini atla."
	["{npc:10778}'s parcel goes to {npc:10782} in the {object:2096}, then {npc:3520} takes her own errand on the canals. {npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "",
	-- {npc:3520} Ol' Emma
	["{npc:3520}, who walks the canals"] = "Kanallarda dolaşan {npc:3520}",
	-- {npc:10778} Janice Felstone · {zone:1422} Western Plaguelands
	["Emma's charm goes back to {npc:10778} in the {zone:1422}, behind you now: skip it."] = "Emma'nın tılsımı {zone:1422} bölgesindeki {npc:10778}'a geri gider; orası artık geride kaldı: atla.",
	-- {npc:14722} Clavicus Knavingham · {object:2096} Trade District
	["{npc:14722}, in the {object:2096}"] = "{npc:14722}, {object:2096}'te",

	-- Step 87: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 88: Boat to Theramore
	-- {zone:1452} Winterspring · {zone:1448} Felwood · {zone:2482} Mount Hyjal
	["Take the boat to Theramore to finish your level 55-57 Un'Goro, {zone:1452} and {zone:1448} quests before {zone:2482}."] = "",

	-- Step 89: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "{area:976}'a uç",
	-- {area:976} Gadgetzan · {quest:4005} Aquementas
	["Fly south from Theramore to {area:976} for {quest:4005} and Un'Goro's level 55-56 finishes."] = "",

	-- Step 90: Gadgetzan: Pawn Captures Queen
	-- {area:976} Gadgetzan · {quest:4507} Pawn Captures Queen · {npc:5594} Alchemist Pestlezugg · {npc:10041} Gorishi Hive Queen · {npc:5411} Krinkle Goodsteel
	["Before riding out from {area:976}, grab {quest:4507} from {npc:5594} inside town for the {npc:10041} (level 56) in southern Un'Goro, and hand Arbington's note to {npc:5411}."] = "",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, içeride",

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
	["Below ground"] = "Yer altında",

	-- Step 96: Slithering Scar: Pawn Captures Queen
	-- {area:540} Slithering Scar · {npc:10041} Gorishi Hive Queen
	["Ride south-west into the {area:540} hive to the crystal chamber: triggering the lure beside the crystal calls out waves of Gorishi guards before the {npc:10041} (56) appears."] = "",
	-- {item:11833} Gorishi Queen Lure
	["{item:11833}, at the crystal"] = "",

	-- Step 97: Marshal's Refuge: Linken's Adventure
	-- {area:541} Marshal's Refuge · {quest:4005} Aquementas · {npc:9117} J.D. Collie · {npc:8737} Linken
	["Ride north-west to {area:541} and hand in {quest:4005} to {npc:9117} in the cave behind {npc:8737}."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, yerin altında",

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
	["Fly to {area:2255}"] = "{area:2255}'a uç",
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
	["Pristine Yeti Horns"] = "Pristine Yeti Horns",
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
	-- {npc:10300} Ranshalla · {area:2250} Owl Wing Thicket · {object:177404} Altar of Elune
	["Escort {npc:10300} into {area:2250} to light the five braziers at the {object:177404}."] = "",
	-- {npc:10300} Ranshalla · {object:177404} Altar of Elune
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
	["{npc:11558} takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "{npc:11558} totemi yalnızca Timbermaw ile Neutral isen alır; değilsen bunu atla.",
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
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: burada dolaşıyor: haritadaki dairenin içine bak",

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
	["{npc:9518}, below ground"] = "{npc:9518}, yerin altında",
	-- {npc:11020} Remains of Trey Lightforge
	["{npc:11020}, below ground"] = "{npc:11020}, yerin altında",

	-- Step 135: Shadow Hold: A Final Blow
	-- {area:1770} Shadow Hold · {npc:9861} Moora · {npc:9860} Salia · {npc:9517} Shadow Lord Fel'dan
	["Continue into {area:1770}'s deepest chamber for {npc:9861} (52), {npc:9860} (54) and {npc:9517} (57). Clear nearby cultists first."] = "",
	-- {npc:9861} Moora
	["{npc:9861}, below ground"] = "{npc:9861}, yerin altında",
	-- {npc:9860} Salia
	["{npc:9860}, below ground"] = "{npc:9860}, yerin altında",
	-- {npc:9517} Shadow Lord Fel'dan
	["{npc:9517}; below ground"] = "{npc:9517}; yerin altında",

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
	["{npc:9116}, inside"] = "{npc:9116}, içeride",
	-- {quest:4441} Felbound Ancients · {zone:1457} Darnassus
	["{quest:4441}: fill the vial at the Temple of the Moon in {zone:1457}"] = "",

	-- Step 140: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "{area:702}'e uç",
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
	["{npc:4217}, upstairs"] = "{npc:4217}, üst katta",

	-- Step 149: Fly to Astranaar: Felbound Ancients
	-- {area:415} Astranaar · {quest:4441} Felbound Ancients
	["Fly to {area:415}: {quest:4441}"] = "",
	-- {area:702} Rut'theran Village · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {quest:4441} Felbound Ancients · {quest:4442} Purified! · {area:2255} Everlook
	["Step back through the portal to {area:702}, fly to {area:415} and ride north to the {area:2479} to hand in {quest:4441} and {quest:4442} before hearthing to {area:2255}."] = "",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "{area:702} uçuş ustası",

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
	-- {npc:10300} Ranshalla · {area:2250} Owl Wing Thicket · {object:177404} Altar of Elune · {area:2255} Everlook · {zone:2482} Mount Hyjal
	["Escort {npc:10300} into {area:2250} to light the five braziers at the {object:177404}, then return north to {area:2255} for {zone:2482}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Arbington's next task goes to {area:976}, behind the route now: skip it."] = "Arbington'ın sıradaki görevi seni {area:976}'a gönderir; bu artık rotanın gerisinde kaldı: atla.",
	-- ["Back east to {npc:11063} at the chapel."] = "Doğuya, şapeldeki {npc:11063}'in yanına dön.",
	-- ["Boat to {area:150}"] = "{area:150}'a giden gemi",
	-- ["Close enough to see the Blightcaller in front of the house"] = "Evin önündeki Blightcaller'ı görecek kadar yaklaş",
	-- ["Cross the river south-east to the {area:2261}, the crypt in the south-west of the zone.\nCareful: About four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot."] = "Nehri güneydoğuya geçip bölgenin güneybatısındaki mahzen olan {area:2261}'a git.\nDikkat: Mercutio ile birlikte elit olmayan yaklaşık dört ek yaratık gelir. Bunlar olduğu yerde belirmek yerine mezara doğru yürüyerek gelir.",
	-- ["Cross the river west to {npc:1855}'s hut.\nCareful: the short way from {area:2627} to {npc:1855} is the {area:2626}, whose south mouth opens by his hut: Crypt Fiends, Walkers, Horrors and Slayers (53-58) stand close together inside. Pull them one at a time, or ride round by the road outside it."] = "Nehri batıya geçip {npc:1855}'in kulübesine git.\nDikkat: {area:2627}'den {npc:1855}'e giden kısa yol, güney ağzı onun kulübesinin yanında açılan {area:2626}'dır: içeride Crypt Fiends, Walkers, Horrors ve Slayers (53-58) birbirine yakın durur. Onları teker teker çek ya da dışarıdaki yoldan dolaş.",
	-- ["Dumah's next task sets a barrel down at Northridge, behind you now: skip it."] = "Dumah sıradaki görevinde Northridge'e bir fıçı bırakmanı ister; orası artık geride kaldı: atla.",
	-- ["Emma's charm goes back to {npc:10778} in the {zone:1422}, out of the way now: skip it."] = "Emma'nın tılsımı {zone:1422} bölgesindeki {npc:10778}'a geri gider; artık yolun dışında kaldı: atla.",
	-- ["Fandral stands at the top of the druids' building of the {area:1658}; {npc:4217}, next, is lower down inside it."] = "Fandral, {area:1658} içindeki druid binasının en üst katında durur; sıradaki {npc:4217} ise aynı binanın içinde, daha aşağıdadır.",
	-- ["Fly to {area:1537}"] = "{area:1537}'a uç",
	-- ["Fly to {area:3197}"] = "{area:3197}'e uç",
	-- ["Fly to {area:442}"] = "{area:442}'e uç",
	-- ["Fly to {zone:1453} for Highlord Bolvar's errand for SI:7 and {npc:10778}'s parcel, then straight back."] = "Highlord Bolvar'ın SI:7 işi ve {npc:10778}'un paketi için {zone:1453}'e uç, sonra doğruca geri dön.",
	-- ["For {npc:11053} at {area:3197}, at the end of this guide"] = "Bu rehberin sonunda {area:3197}'teki {npc:11053} için",
	-- ["Highlord Bolvar in {zone:1453}, on the way out of this guide"] = "{zone:1453}'deki Highlord Bolvar, bu rehberden çıkarken",
	-- ["No {quest:5401} yet? Pureheart gives you one here: the scourgestone quests need it."] = "Henüz {quest:5401} yok mu? Pureheart burada sana bir tane verir: Scourgestone görevleri için gerekir.",
	-- ["North to {npc:10667} in the ruined inn on the west side of Andorhal."] = "Kuzeye, Andorhal'ın batı yakasındaki yıkık handa bulunan {npc:10667}'ye git.",
	-- ["Portal to {zone:1438}"] = "{zone:1438}'e portal",
	-- ["Ride back south from {area:200} to the camp."] = "Binekle {area:200} alanından güneye, kampa dön.",
	-- ["Ride east along the southern road across the {zone:1423} to {area:2268}: Plaguehound Runts and Plaguebats roam beside it.\nCareful: Gargantuan Plaguebats (60) fly among the smaller bats near the western border: take the Plaguebats of your level."] = "Güney yolunu doğuya takip ederek {zone:1423} bölgesini geç ve {area:2268}'a git: yolun kenarında Plaguehound Runts ve Plaguebats dolaşır.\nDikkat: Batı sınırının yakınında küçük yarasaların arasında Gargantuan Plaguebats (60) uçar: kendi seviyendeki Plaguebats yaratıklarını avla.",
	-- ["Ride east into the {zone:1423}: the {area:2260} is the farm north of the southern road, north-west of {area:2262}. The three agents' remains are bone outlines on the ground: one by the road south of the farm, one on the hill east of the house, one on the mound in front of it.\nCareful: {npc:11878} (level 62 elite) and his elite hounds stand in front of the house: take the remains on the mound from the side and do not pull him. You don't have to fight him."] = "Binekle doğuya, {zone:1423} bölgesine git: {area:2260}, güney yolunun kuzeyinde, {area:2262}'ın kuzeybatısındaki çiftliktir. Üç ajanın kalıntıları yerdeki kemik silüetleridir: biri çiftliğin güneyinde yolun kenarında, biri evin doğusundaki tepede, biri de evin önündeki höyükte.\nDikkat: {npc:11878} (62. seviye elit) ve elit tazıları evin önünde durur: höyükteki kalıntıları yandan al ve onu çekme. Onunla dövüşmek zorunda değilsin.",
	-- ["Ride east to the border river: {npc:1855} lives in a small hut on the bank. His hunts are in the {area:2277} and {area:2627}, at the end of this guide's ride east."] = "Binekle doğuya, sınır nehrine git: {npc:1855} kıyıdaki küçük bir kulübede yaşar. Av görevleri, bu rehberin doğu yolculuğunun sonunda, {area:2277} ve {area:2627} bölgelerindedir.",
	-- ["Ride north up the road to the Northridge lumber mill; {npc:11610} hides at the camp's edge."] = "Yoldan kuzeye, Northridge kereste fabrikasına git; {npc:11610} kampın kenarında saklanır.",
	-- ["Ride north-west to the Dalson farm. The diary lies in the barn; a wandering skeleton carries the outhouse key, and {npc:10836} waits in the outhouse with the cabinet key. {npc:11152} stands just south-west of the farmhouse, and its Cauldron Lord beside it carries the key."] = "Binekle kuzeybatıya, Dalson çiftliğine git. Günlük ahırdadır; dolaşan bir iskelet tuvalet kulübesinin anahtarını taşır, {npc:10836} ise dolap anahtarıyla tuvalet kulübesinde bekler. {npc:11152} çiftlik evinin hemen güneybatısında durur ve yanındaki Cauldron Lord anahtarı taşır.",
	-- ["Ride south from {npc:1855}'s hut to {area:201}. {npc:11078} (58) guards the cauldron.\nCareful: Soulwrath is level 58, a level over you here: clear the ghouls around the cauldron first and pull him alone."] = "{npc:1855}'in kulübesinden güneye, {area:201}'e git. {npc:11078} (58) kazanı korur.\nDikkat: Soulwrath 58. seviyededir, burada senden bir seviye yüksek: önce kazanın etrafındaki ghoul'ları temizle ve onu tek başına çek.",
	-- ["Ride south-west through the {zone:1422} to {area:3197}."] = "Binekle {zone:1422} boyunca güneybatıya, {area:3197}'e git.",
	-- ["Skeletal Flayers and Slavering Ghouls roam the fields north of the camp; all the Scourge here drop Scourgestones while you wear the {quest:5401} (equip it as a trinket first).\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Skeletal Flayers ve Slavering Ghouls kampın kuzeyindeki tarlalarda dolaşır; {quest:5401} takılıyken buradaki tüm Scourge yaratıkları Scourgestone düşürür (önce onu trinket olarak kuşan).\nDikkat: Bu ölümsüzler seni çok uzaktan fark eder ve biri çekildiğinde yakındaki diğer ölümsüzler de savaşa katılır.\nDikkat: {npc:10411} (3 doğma noktası, 15 dk'da yeniden doğar) savaş dışındayken görünmez olur ve savaş başlayınca Rockwing Gargoyles çağırır.",
	-- ["Stormwind City"] = "Stormwind City",
	-- ["Take the boat to Theramore: {zone:2482}, the next guide, starts with the flight to {area:2255}."] = "Theramore'a giden gemiye bin: sıradaki rehber {zone:2482}, {area:2255}'a uçuşla başlar.",
	-- ["The Frenzied Plaguehounds are level 57-58, so pulling more than one is dangerous."] = "Frenzied Plaguehound'lar 57-58. seviyedir; birden fazlasını çekmek tehlikelidir.",
	-- ["The Scarlet Medics, Hunters, Knights and Mages patrol the lumber camp and the road toward {area:190}."] = "Scarlet Medics, Hunters, Knights ve Mages kereste kampında ve {area:190}'e giden yolda devriye gezer.",
	-- ["The agents' remains lie at the {area:2260} in the {zone:1423}, on this guide's ride east"] = "Ajanların kalıntıları {zone:1423} bölgesindeki {area:2260}'de, bu rehberin doğu yolculuğunda",
	-- ["The cauldron sits at the {area:202}, by {npc:10739}' farm, east of Andorhal."] = "Kazan, Andorhal'ın doğusunda, {area:202}'ta, {npc:10739}'ın çiftliğinin yanındadır.",
	-- ["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "Uçuş {area:702} köyüne iner. {npc:7916}, uçuş ustasından kısa bir yürüme mesafesinde, kuzeybatıda durur.",
	-- ["The ruins of {area:2262} lie south of the road. {npc:10926}'s ghost plays by the ruined house at the south end."] = "{area:2262} kalıntıları yolun güneyindedir. {npc:10926} adlı kızın hayaleti güney uçtaki yıkık evin yanında oynar.",
	-- ["The skeletons of Andorhal, next on this guide"] = "Andorhal iskeletleri, bu rehberde sıradaki durak",
	-- ["The {area:2479}"] = "{area:2479}",
	-- ["The {zone:1457}, {zone:1450} and {zone:1455} stops are for players coming from the previous guides with their quests; opened with none of those quests in the log, the guide starts at {area:3197}."] = "{zone:1457}, {zone:1450} ve {zone:1455} durakları, önceki rehberlerden görevleriyle gelen oyuncular içindir; görev günlüğünde bu görevlerin hiçbiri yokken açılırsa rehber {area:3197}'te başlar.",
	-- ["Use the {item:12627} by each grain silo on the north side of town to draw out Temporal Parasites, one silo after another.\nCareful: the Temporal Parasites are 55-57: draw them out one silo at a time, away from the Skeletal Warlords and Flesh Golems (57, elites) in the streets."] = "Kasabanın kuzey tarafındaki her tahıl silosunun yanında {item:12627} kullanarak Temporal Parasites yaratıklarını silo silo, sırayla ortaya çıkar.\nDikkat: Temporal Parasites 55-57 seviyesindedir: onları her seferinde tek bir silodan, sokaklardaki Skeletal Warlords ve Flesh Golems (57, elit) yaratıklarından uzakta çıkar.",
	-- ["West across the zone to {npc:1855}'s hut on the way back to {area:3197}."] = "{area:3197}'e dönüş yolunda bölgeyi batıya geçip {npc:1855}'in kulübesine git.",
	-- ["West into the middle of the zone: Marduk's sword lies in the {area:2623} and Horgus' skull at {area:2624}, north of it, each where ghosts fight; grown Plaguehounds hunt the plains between."] = "Batıya, bölgenin ortasına git: Marduk'un kılıcı {area:2623}'da, Horgus'un kafatası ise onun kuzeyinde, {area:2624}'tedir; ikisi de hayaletlerin savaştığı yerde durur. Aradaki ovalarda yetişkin Plaguehounds avlanır.",
	-- ["Western & {zone:1423}"] = "Western & {zone:1423}",
	-- ["Without the flight to {zone:1453} at 56 earlier in this guide: {npc:10778}'s parcel goes to {npc:10782} in the {object:2096}, then {npc:3520} takes her own errand on the canals. {npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "Bu rehberde daha önce 56. seviyede {zone:1453}'e uçmadıysan: {npc:10778}'un paketi {object:2096}'teki {npc:10782}'a gider, ardından kanallardaki {npc:3520} kendi işini verir. {npc:14722} 60 Silk, 60 Mageweave ve 60 {item:14047} alır: üzerinde olanı teslim et (ya da Auction House'tan satın al), gerisini atla.",
	-- ["Without the {zone:1428} guide's {area:3197} quests: {npc:10838} stands in the middle of the camp. His {quest:5092} opens the camp's chain."] = "{zone:1428} rehberinin {area:3197} görevleri yoksa: {npc:10838} kampın ortasında durur. Verdiği {quest:5092} görevi kampın görev zincirini başlatır.",
	-- ["Without the {zone:1428} guide's {area:3197} quests: {npc:10877} walks the ring of {zone:1455} and sends you to {npc:10838}, whose camp this guide visits next. Chillwind's chain starts with it."] = "{zone:1428} rehberinin {area:3197} görevleri yoksa: {npc:10877}, {zone:1455}'un halka yolunda dolaşır ve seni {npc:10838}'e gönderir; onun kampı bu rehberin sıradaki durağı. Chillwind görev zinciri bununla başlar.",
	-- ["{area:150} flight master"] = "{area:150} uçuş ustası",
	-- ["{area:199}'s cauldron, later in this guide"] = "{area:199}'deki kazan, bu rehberde daha sonra",
	-- ["{area:201}'s cauldron, on this guide's ride north-east"] = "{area:201} kazanı, bu rehberin kuzeydoğu yolculuğunda",
	-- ["{area:2277}: kill these as you meet them"] = "{area:2277}: karşına çıktıkça bunları öldür",
	-- ["{item:12841}: wear the {item:12846} while you kill"] = "{item:12841}: öldürürken {item:12846} takılı olsun",
	-- ["{item:12841}: wear the {quest:5401} while you kill"] = "{item:12841}: öldürürken {quest:5401} takılı olsun",
	-- ["{item:14613}, from {npc:11886} (57, elite)"] = "{item:14613}, {npc:11886}'dan (57, elit)",
	-- ["{npc:10739}' next task goes to the druids of {zone:1457}, behind the route now: skip it."] = "{npc:10739} sıradaki görevinde seni {zone:1457} druidlerine gönderir; bu artık rotanın gerisinde kaldı: atla.",
	-- ["{npc:10878} stands by the Temple of the Moon."] = "{npc:10878}, Temple of the Moon'un yanında durur.",
	-- ["{npc:11038}'s {npc:12250} is a group quest in the {area:2261} (a level 54 elite)."] = "{npc:11038}'in verdiği {npc:12250} görevi, {area:2261}'ta bir grup görevidir (54. seviye elit).",
	-- ["{npc:11038}, by the graves south of the chapel: {npc:11140} is in {area:2627}, at the end of this ride: keep it"] = "{npc:11038}, şapelin güneyindeki mezarların yanında: {npc:11140} bu yolculuğun sonunda, {area:2627}'dedir: elinde tut",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "{npc:11063} sıradaki görevinde seni {area:2264}'e, 57-60 seviyelik Scourge arasına gönderir: atla.",
	-- ["{npc:11613} (56) walks the Northridge camp east of {npc:11610}; {npc:11611} (57) guards the tower at {area:190}'s southern approach.\nCareful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight."] = "{npc:11613} (56), Northridge kampında, {npc:11610}'nun doğusunda dolaşır; {npc:11611} (57) ise {area:190}'in güney girişindeki kuleyi korur.\nDikkat: Kulenin dibinde muhafızlar durur, bir tanesi de devriye gezerek kulenin etrafında döner. Savaşa katılmasınlar diye Durgen ile dövüşmeden önce onları temizle.",
	-- ["{npc:12384} lives in the ruined hut in {area:2627}, and his receipt book lies in the ruined inn nearby. {npc:11140} stands by {npc:12384}' hut.\nCareful: a {npc:16184} (60, elite) walks {area:2627} and the {area:2626} south-west of it. Look for him before you ride in, and wait for him to pass."] = "{npc:12384}, {area:2627}'deki yıkık kulübede yaşar; makbuz defteri de yakındaki yıkık handa durur. {npc:11140}, {npc:12384}'un kulübesinin yanında durur.\nDikkat: bir {npc:16184} (60, elit), {area:2627}'de ve onun güneybatısındaki {area:2626}'da dolaşır. İçeri girmeden önce nerede olduğuna bak ve geçip gitmesini bekle.",
	-- ["{npc:14722} takes sixty Silk, sixty Mageweave and sixty {item:14047}: hand in what you carry (or buy at the Auction House), skip the rest."] = "{npc:14722} 60 Silk, 60 Mageweave ve 60 {item:14047} alır: üzerinde olanı teslim et (ya da Auction House'tan satın al), gerisini atla.",
	-- ["{npc:1748}, in {object:2117}"] = "{npc:1748}, {object:2117}'te",
	-- ["{npc:1852} is a level 61 elite"] = "{npc:1852} 61. seviye bir elittir",
	-- ["{npc:332}, in SI:7"] = "{npc:332}, SI:7'de",
	-- ["{npc:3516}, upstairs"] = "{npc:3516}, üst katta",
	-- ["{npc:7916}' next task sends you back to Ranshalla in {zone:1452}, behind the route now: skip it."] = "{npc:7916} sıradaki görevinde seni {zone:1452} bölgesindeki Ranshalla'ya geri gönderir; bu artık rotanın gerisinde kaldı: atla.",
	-- ["{npc:9616}' next task fills his jars in Un'Goro, behind the route now: skip it."] = "{npc:9616} sıradaki görevinde Un'Goro'da kavanozlarını doldurmanı ister; bu artık rotanın gerisinde kaldı: atla.",
	-- ["{quest:5154} is one of the musty tomes in the town hall. Every skeleton in town drops {quest:5537}.\nCareful: Skeletal Warlords and Flesh Golems (57, elites) walk the streets: let them pass.\n{npc:1852} is elite: grouping up is advised. He guards his phylactery in the middle of Andorhal."] = "{quest:5154}, belediye binasındaki küflü kitaplardan biridir. Kasabadaki her iskelet {quest:5537} düşürür.\nDikkat: Skeletal Warlords ve Flesh Golems (57, elit) sokaklarda dolaşır: geçip gitmelerini bekle.\n{npc:1852} elittir: grup kurman önerilir. Andorhal'ın ortasında phylactery'sini korur.",
	-- ["{quest:5781} is a group quest: {npc:11886} (57, elite) and his adds in the {area:2261}."] = "{quest:5781} bir grup görevidir: {area:2261}'ta {npc:11886} (57, elit) ve yanındaki ek yaratıklar.",
	-- ["{quest:5845}'s symbol lies in the lake south of the {area:2277}: your group fetches it before the ride back to {area:3197}."] = "{quest:5845} görevinin sembolü {area:2277}'un güneyindeki göldedir: {area:3197}'e dönmeden önce grubunla onu al.",
	-- ["{quest:6184} at {area:3197}, on the flight back"] = "{quest:6184}, dönüş uçuşunda {area:3197}'te",
	-- ["{quest:6762} in {zone:1450}: {zone:2482}'s {zone:1450} errand takes you to her, in the next guide; keep it"] = "{zone:1450} bölgesindeki {quest:6762} görevi: {zone:2482} rehberinin {zone:1450} uğrağı seni sonraki rehberde ona götürür; elinde tut",
	-- ["{zone:1423}: kill these as you meet them"] = "{zone:1423}: karşına çıktıkça bunları öldür",
	-- ["{zone:1455} has no druid trainer"] = "{zone:1455}'da Druid eğitmeni yok",
}
