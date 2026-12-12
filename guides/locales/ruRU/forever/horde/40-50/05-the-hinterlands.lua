-- Russian (ruRU): the guide forever/horde/40-50/05-the-hinterlands (forever/horde/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {zone:1425} The Hinterlands · {zone:1434} Stranglethorn Vale
	["{area:16727} and {zone:1427} first, then the {zone:1425} and {zone:1434}."] = "",

	-- Step 1: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Корабль: {area:16727}",

	-- Step 2: Powderfuse Port: Overseas Delivery
	-- {npc:255897} Friz Frazzlespark · {quest:95144} Overseas Delivery · {npc:7733} Innkeeper Fizzgrimble · {area:976} Gadgetzan
	["{npc:255897}: {quest:95144}, from {npc:7733} in {area:976}"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95327} All's Well That Ends Well · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95327}, from {npc:3945} in {area:35}"] = "",

	-- Step 3: Powderfuse Port: Eastsea pirates
	-- {area:16727} Powderfuse Port
	["{area:16727}: Eastsea pirates"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz · {npc:257915} Eastsea Raider · {quest:95124} Admiral Lamora
	["{npc:259961} on the north pier has the level 44-45 {npc:257915} and {quest:95124} finale ready now that you are on-level."] = "",

	-- Step 4: The pirates' second wave
	["The pirates' second wave"] = "Вторая волна пиратов",
	-- {npc:259758} Gul'gash
	["North along the coast from the port: the Eastsea raiders (44-45) and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 5: Powderfuse Port: Admiral Lamora
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Back to {npc:259961} on the north pier."] = "",

	-- Step 6: The pirates' ships
	["The pirates' ships"] = "Корабли пиратов",
	-- {quest:95124} Admiral Lamora
	["Three ships lie moored below the pirates' camp, south to north. {quest:95124} (45) walks the middle ship's top deck; her loot chest is below deck."] = "",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the southern ship"] = "Установите {item:268505} на южном корабле",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the middle ship"] = "Установите {item:268505} на среднем корабле",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the northern ship"] = "Установите {item:268505} на северном корабле",

	-- Step 8: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "В зону {zone:1427}",

	-- Step 9: Searing Gorge
	-- {area:247} Grimesilt Dig Site
	["The {area:247}"] = "{area:247}",

	-- Step 10: The Grimesilt Dig Site
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {object:173265} Wooden Outhouse · {item:4306} Silk Cloth · {area:976} Gadgetzan
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:16727}, ride into the {zone:1427} by its eastern pass, then west to the dig site. The {object:173265} stands at its southern end; the Dark Iron Geologists dig just north of it. Bring the 15 {item:4306} from {area:976}'s Auction House: the Geologists drop it only now and then."] = "",
	-- {object:173265} Wooden Outhouse
	["the {object:173265}"] = "{object:173265}",

	-- Step 12: Thorium Point
	-- {area:1446} Thorium Point
	["Ride north-west across the gorge; {area:1446} is the scaffolded camp in the north-west."] = "Езжайте на северо-запад через ущелье; {area:1446} – лагерь в лесах на северо-западе.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "Доска: {object:179827}",

	-- Step 13: The Cauldron's slavers
	-- {area:246} The Cauldron
	["{area:246}'s slavers"] = "",
	-- {area:1446} Thorium Point · {npc:228721} Lieutenant Skarresh
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Ride south from {area:1446} into the Cauldron: stay south of {area:1446}'s ramp to keep clear of {npc:228721} (58-60). The Dark Iron Taskmasters and Slavers drive the slaves on the southern paths."] = "",

	-- Step 14: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "{npc:8479} стоит один к югу от места {area:1446}, на краю Котлована. Выслушайте его историю.",

	-- Step 17: Searing Gorge: Heavy War Golems (Cauldron rim)
	-- {zone:1427} Searing Gorge
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["{zone:1427}: Heavy War Golems (Cauldron rim)"] = "",
	-- {npc:8479} Velarok Windblade · {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart · {npc:14621} Overseer Maltorius
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the upper Cauldron rim below {npc:8479} along this four-point loop and drop {item:10511} too — pull the level 49 golems one at a time and watch for {npc:8283} (rare, 50) patrolling the rim. If the rim is contested, you can optionally ride down the Cauldron ramp for extra golems on the floor, staying clear of {npc:14621}, Dark Iron Sentries, and Scald (rare, 49)."] = "",

	-- Step 18: Searing Gorge: Hearts of Flame
	-- {zone:1427} Searing Gorge
	["{zone:1427}: Hearts of Flame"] = "",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals roam the open lava floor east of the Cauldron along this loop and drop Hearts of Flame, staying away from the {area:1443} elites and patrolling Infernus Siege Giants."] = "",

	-- Step 19: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427}: убивайте их по пути",
	-- {item:11818} Grimesilt Outhouse Key · {area:1443} Slag Pit
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster · Searing Lava Spiders = {npc:5858} Searing Lava Spider · Incendosaurs = {npc:9318} Incendosaur · Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	-- was: ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Тяжелые боевые големы патрулируют Котлован ниже места, где стоит {npc:8479}, с них падает масло; с бродящих среди них магмовых и пылающих элементалей падают сердца. Надсмотрщики и поработители из клана Черного Железа гоняют рабов по тропам; с поработителя может упасть {item:11818}: сохраните его.\nБольшие лавовые пауки бродят по плато и лавовым озерам на юго-западе ущелья.\n{area:1443} – на севере Котлована. Пламезавры плавают в его лавовых озерах: выманивайте их к краю. Секретные чертежи лежат на верхнем уступе ямы.\nОсторожно: поработители из клана Черного Железа (45-46-го уровня) зовут на помощь союзников в радиусе 15 м, бросают сеть с 15 м и применяют Кровопускание в ближнем бою. Самые крупные пламезавры и лавовые пауки 49-го уровня: привлекайте их по одному."
	["The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "",
	-- {item:11818} Grimesilt Outhouse Key
	["{item:11818}, a rare drop"] = "{item:11818}, редкая добыча",
	["Below ground"] = "Под землей",
	-- {area:1443} Slag Pit
	["Below ground: the plans, on the {area:1443}'s upper ledge"] = "Под землей: чертежи, на верхнем уступе ({area:1443})",

	-- Step 21: Thorium Point
	-- {area:1446} Thorium Point · {npc:8479} Velarok Windblade
	["Ride back north to {area:1446}, just past {npc:8479}."] = "Возвращайтесь на север к месту {area:1446}, сразу за NPC {npc:8479}.",

	-- Step 22: The Steamsmiths' furnaces
	["The Steamsmiths' furnaces"] = "Горны кузнецов",
	-- {area:1446} Thorium Point · {item:10551} Thorium Plated Dagger · {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith
	["The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron, well south of {area:1446}'s ramp; half of them carry a {item:10551}, one in ten the {item:18959}. Slaves, Slavers and Taskmasters carry daggers too."] = "",

	-- Step 23: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {quest:3452} The Flame's Casing
	["{npc:8479}: {quest:3452}, for your next crossing of the gorge at about 52-54"] = "",
	-- {item:10552} Symbol of Ragnaros
	["His next request needs the {item:10552} from elite cultists: leave it."] = "Для следующей просьбы нужен предмет {item:10552} с элитных культистов: не берите ее.",

	-- Step 24: Dark Iron Lookouts
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["Dark Iron Lookouts"] = "Наблюдатели из клана Черного Железа",
	-- {item:18960} Lookout's Spyglass
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the {item:18960}."] = "Наблюдатели из клана Черного Железа стоят на хребтах у сторожевых башен к югу от Котлована; {item:18960} – примерно у каждого десятого.",

	-- Step 25: The Key to Freedom
	-- {item:11818} Grimesilt Outhouse Key · {object:173265} Wooden Outhouse
	["Only with the {item:11818}: back east to the {object:173265} at the dig site."] = "Только с предметом {item:11818}: назад на восток к раскопкам ({object:173265}).",

	-- Step 27: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "Летите сюда: {area:272}",

	-- Step 28: Tarren Mill: Alterac errands
	-- {area:272} Tarren Mill
	["{area:272}: Alterac errands"] = "",
	-- {zone:1425} The Hinterlands · {npc:2306} Baron Vardus · {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {zone:1416} Alterac Mountains
	["Before riding east into the {zone:1425}, pick up {npc:2306} from the WANTED poster and {npc:2229}'s follow-up for {quest:507} in northern {zone:1416}."] = "",
	-- {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {quest:506} Blackmoore's Legacy
	["{npc:2229}: {quest:507} (when {quest:506} is done)"] = "",

	-- Step 29: Northern Alterac Mountains
	-- {zone:1416} Alterac Mountains
	["Northern {zone:1416}"] = "",
	-- {area:281} Ruins of Alterac · {area:280} Strahnbrad · {quest:507} Lord Aliden Perenolde · {npc:2317} Elysa · {npc:2306} Baron Vardus · {area:272} Tarren Mill
	["Ride north past the {area:281} to the small Syndicate camp at {area:280}'s north-western ridge: kill {quest:507} (41), then talk to {npc:2317} beside him before hunting {npc:2306} (40) across the Syndicate camps to the east on your way back to {area:272}."] = "",
	-- {quest:508} Taretha's Gift · {npc:2229} Krusk · {area:272} Tarren Mill
	["{quest:508}, back to {npc:2229} in {area:272}"] = "",

	-- Step 30: Tarren Mill: hand-ins
	-- {area:272} Tarren Mill
	["{area:272}: hand-ins"] = "",

	-- Step 31: The Hinterlands
	-- {npc:7801} Gilveradin Sunchaser
	["{npc:7801}'s camp"] = "Лагерь {npc:7801}",

	-- Step 32: Gilveradin Sunchaser's camp
	-- {area:272} Tarren Mill · {zone:1425} The Hinterlands · {npc:7801} Gilveradin Sunchaser · {area:350} Quel'Danil Lodge
	["Ride north-east from {area:272} into the {zone:1425} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "Езжайте на северо-восток от места {area:272} во {zone:1425} и на восток по дороге; {npc:7801} стоит лагерем на холме к югу от эльфийского поселения ({area:350}).",

	-- Step 33: Highvale records
	["Highvale records"] = "",
	-- {area:350} Quel'Danil Lodge
	["Burn the report, the notes and the records in the Highvale camps around {area:350}."] = "",

	-- Step 34: Highvale
	["Highvale"] = "Высокодолье",
	-- {npc:7780} Rin'ji · {area:350} Quel'Danil Lodge
	["{npc:7780} is held inside {area:350}: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "",

	-- Step 35: Violet Tragan
	["East of the village, the violet flower grows in the hills."] = "К востоку от деревни на холмах растет фиолетовый цветок.",
	["Underwater"] = "Под водой",

	-- Step 36: Revantusk Village
	-- {zone:1425} The Hinterlands
	["Follow the roads east across the {zone:1425} to the troll village on the eastern coast."] = "Следуйте по дорогам на восток через {zone:1425} к деревне троллей на восточном побережье.",
	-- {npc:270780} Qujo · {quest:98203} Witch Doctor Ti'ik · {area:1885} Hiri'watha
	["{npc:270780}: {quest:98203}, in the cave south of {area:1885}"] = "",

	-- Step 38: Revantusk Village
	-- {quest:7849} Separation Anxiety · {quest:7845} Kidnapped Elder Torntusk! · {quest:7850} Dark Vessels · {area:354} Jintha'Alor · {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{quest:7849}, {quest:7845} and {quest:7850} are group quests: they send you into {area:354}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back.\n{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "",

	-- Step 39: The Overlook Cliffs: kill these as you meet them
	-- {area:307} The Overlook Cliffs
	["{area:307}: kill these as you meet them"] = "{area:307}: убивайте их по пути",
	-- {npc:2491} Whiskey Slim · {area:307} The Overlook Cliffs
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["{npc:2491}'s bottles of port lie on the beaches north of the village, up to the {area:307}: pick them up as you go, and leave the Saltwater Snapjaws (49-50) until after your first Revantusk hand-ins."] = "",
	-- {object:2068} Pupellyverbos Port
	["{object:2068}, on the beaches"] = "",
	-- {item:8704} OOX-09/HL Distress Beacon
	["{item:8704}, a rare drop"] = "{item:8704}, редкая добыча",

	-- Step 40: The Overlook Cliffs: kill these as you meet them
	-- {npc:7977} Gammerita · {area:307} The Overlook Cliffs
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Это элитные монстры: лучше собрать группу, поищите, с кем их пройти. {npc:7977} – элита 48-го уровня: большинство классов справляются с ней в одиночку на 50-м уровне, но вам может понадобиться помощь. Если вы один, пропустите ее: маршрут предусматривает, что вы доберете опыт на монстрах.\n{npc:7977} ходит вдоль берега под скалами ({area:307}): от Стрелки на юг примерно до 75,66 и на север примерно до 82,52. Если ее нет у Стрелки, идите вдоль берега.",

	-- Step 41: Rin'ji's Secret
	-- {area:307} The Overlook Cliffs
	["The secret lies on the {area:307}, above the beach."] = "Секрет лежит здесь: {area:307}, над пляжем.",
	-- {npc:7825} Oran Snakewrithe · {zone:1458} Undercity
	["for {npc:7825} in the {zone:1458}, around level 50"] = "для персонажа {npc:7825} ({zone:1458}), примерно на 50-м уровне",

	-- Step 43: Shaol'watha: kill these as you meet them
	-- {area:1917} Shaol'watha
	["{area:1917}: kill these as you meet them"] = "{area:1917}: убивайте их по пути",
	-- {area:1917} Shaol'watha · {area:351} Skulk Rock · {item:9618} Wildkin Muisek Vessel · {npc:14738} Otho Moji'ko · {spell:7367} Infected Bite · {npc:2925} Silvermane Howler
	-- plural, as words: Silvermane Stalkers = {npc:2926} Silvermane Stalker · Savage Owlbeasts = {npc:2929} Savage Owlbeast · Razorbeak Skylords = {npc:2659} Razorbeak Skylord
	["West of the island, the Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between {area:1917} and {area:351}. Slagtree's tools lie at the temple, the {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "",

	-- Step 44: Shaol'watha: Vilebranch trolls
	-- {area:1917} Shaol'watha
	["{area:1917}: Vilebranch trolls"] = "",
	-- {npc:14739} Mystic Yayo'jin · {area:1917} Shaol'watha · {area:351} Skulk Rock · {area:1884} Agol'watha
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["Clear roughly half of {npc:14739}'s Vilebranch Scalpers and Soothsayers at {area:1917} along this temple loop before riding west to {area:351} (you finish the rest at {area:1884})."] = "",

	-- Step 45: Skulk Rock
	-- {item:8684} Hinterlands Honey Ripple · {area:351} Skulk Rock
	["The crates of {item:8684} lie around the abandoned Horde camp at {area:351}, among the oozes."] = "Ящики ({item:8684}) лежат у заброшенного лагеря Орды ({area:351}), среди слизней.",

	-- Step 46: Wildkin Muisek
	-- {area:1883} Valorwind Lake
	["Careful: Stealthed wolves and griffons roam the {area:1883} area."] = "",

	-- Step 47: Agol'watha: finish Vilebranch trolls
	-- {area:1884} Agol'watha
	["{area:1884}: finish Vilebranch trolls"] = "",
	-- {area:351} Skulk Rock · {area:1884} Agol'watha · {area:355} Altar of Zul
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["West past {area:351} to {area:1884}: finish the remaining Vilebranch Scalpers and Soothsayers along this northern temple loop without heading down near the {area:355} elites."] = "",

	-- Step 48: Silvermane Howlers
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["Silvermane Howlers"] = "Среброгривые ревуны"
	["Silvermane Howlers"] = "",
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "К юго-западу среброгривые ревуны бродят по холмам к востоку от деревень Сухокожих."
	["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "",

	-- Step 49: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} The Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with {npc:7406} in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 50: Gilveradin Sunchaser's camp
	-- {npc:6986} Dran Droffers · {zone:1454} Orgrimmar
	["for {npc:6986} in {zone:1454}, around level 50"] = "для персонажа {npc:6986} ({zone:1454}), примерно на 50-м уровне",

	-- Step 51: Highvale
	-- {area:350} Quel'Danil Lodge
	["Back west to {area:350}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it."] = "Назад на запад сюда: {area:350}; следопыты и стрелки держатся у поселения, разведчики и гонцы – на склонах к югу.",

	-- Step 52: Jintha'Alor
	-- {area:354} Jintha'Alor · {npc:14757} Elder Torntusk
	["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of Tainted Blood sit on the lower terraces, and {npc:14757} is held at the top. The trolls inside are elite: stay with your group and keep to the paths."] = "Череп охотника Малкора лежит на груде под руинами Порочной Ветви, его кости – на груде у подножия места {area:354}. Сосуды с порченой кровью стоят на нижних террасах, а {npc:14757} в плену на вершине. Тролли внутри – элита: держитесь группы и троп.",
	-- {npc:14757} Elder Torntusk · {area:354} Jintha'Alor
	["{npc:14757}, at the top of {area:354}"] = "{npc:14757}, на вершине ({area:354})",
	-- {area:355} Altar of Zul
	["His next request, going on to the {area:355}, is for a group."] = "Его следующая просьба ({area:355}) – для группы.",

	-- Step 54: Saltwater Snapjaws and Lard's lunch
	-- {npc:14731} Lard
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Saltwater Snapjaws and {npc:14731}'s lunch"] = "",
	-- {area:3317} Revantusk Village · {npc:14731} Lard · {npc:14748} Vilebranch Kidnapper
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Now at about 49, clear the Saltwater Snapjaws (49-50) along the shore north of {area:3317}, then swim out to the small island off the northern coast for {npc:14731}'s picnic basket (guarded by a level 49 {npc:14748})."] = "",
	-- {npc:14731} Lard
	["{npc:14731}, inside"] = "{npc:14731}, внутри",

	-- Step 55: Revantusk Village
	-- {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{npc:14736} стоит на крыше таверны, над NPC {npc:14731}: поднимитесь наверх, Стрелка не различает высоту.",

	-- Step 57: The Atal'ai Exile
	-- {area:353} Shadra'Alor
	["South-west again, the exile hides by the ruins of {area:353}."] = "Снова к юго-западу: изгнанник прячется у руин ({area:353}).",
	-- {npc:1443} Fel'zerul · {area:75} Stonard
	["for {npc:1443} in {area:75}, on the 50-60 Eastern Kingdoms sweep"] = "",

	-- Step 58: Grim Message
	-- {item:15002} Nimboya's Pike
	["South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use {item:15002} to make the Laden Pike, then plant it inside the village."] = "К югу от поселения тролли племени Сухокожих занимают свои деревни. Череп есть у каждого: собрав двадцать, используйте предмет {item:15002}, чтобы сделать пику с тролльими черепами, затем установите ее в деревне.",
	-- {area:1885} Hiri'watha
	["inside {area:1885}: it can't be planted outside a village"] = "",

	-- Step 59: Venom Bottles
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1425} The Hinterlands
	["Pick up a {object:142702} from the tables in the western Witherbark village for {npc:2216} in {area:272} on your way out of the {zone:1425}."] = "",

	-- Step 60: Witch Doctor Ti'ik
	-- {quest:98203} Witch Doctor Ti'ik
	["South of Hiri'watha, {quest:98203} (49) holds a small cave west of the ruins; kill him for his head."] = "",

	-- Step 61: Aerie Peak
	-- {area:348} Aerie Peak
	["{area:348}, the Wildhammer town, is all the way west, and the message goes by the well in its centre. The town is full of Alliance guards."] = "",
	-- {area:348} Aerie Peak
	["{area:348} well"] = "Колодец: {area:348}",

	-- Step 63: Fly to Tarren Mill
	-- {area:3317} Revantusk Village
	["{area:3317} flight master"] = "Распорядитель полетов: {area:3317}",

	-- Step 64: Apothecary Lydon
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1458} Undercity · {object:3202} Grom'gol · {item:9322} Undamaged Venom Sac
	["Hand the {object:142702} to {npc:2216} in {area:272}, then fly to {zone:1458} for the {object:3202} zeppelin. Leave his timed follow-up ({item:9322}) alone."] = "",

	-- Step 65: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "Летите сюда: {area:1497}",
	-- {area:272} Tarren Mill
	["{area:272} flight master"] = "Распорядитель полетов: {area:272}",

	-- Step 67: Mirelle Tremayne
	-- {object:36070} War Quarter · {area:16723} Sunnyglade · {npc:5819} Mirelle Tremayne · {object:3202} Grom'gol
	["In the {object:36070}: turn in the blacksmithing book from {area:16723} to {npc:5819} before taking the {object:3202} zeppelin."] = "",

	-- Step 68: Chemist Fuely
	-- {npc:10136} Chemist Fuely · {zone:1449} Un'Goro Crater · {zone:1448} Felwood · {npc:8390} Chemist Cuely · {zone:1447} Azshara · {zone:1458} Undercity
	["In the Apothecarium: {npc:10136} wants slime samples from {zone:1449} and {zone:1448}, and {npc:8390} beside him wants tide-pool samples from {zone:1447} — all gathered on the Kalimdor loop before your next {zone:1458} stop."] = "",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze (Un'Goro)"] = "",
	-- {npc:8390} Chemist Cuely · {quest:3568} Seeping Corruption · {zone:1447} Azshara
	["{npc:8390}: {quest:3568} ({zone:1447} tide pools)"] = "",

	-- Step 69: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol
	["Zeppelin to {object:3202}"] = "Дирижабль: {object:3202}",

	-- Step 70: Grom'gol Base Camp
	-- {area:117} Grom'gol Base Camp · {npc:2497} Nimboya · {object:2076} Bubbling Cauldron
	["The zeppelin lands at {area:117}; {npc:2497} stands by the {object:2076}."] = "",

	-- Step 71: Speaking with Gan'zulah
	-- {object:2076} Bubbling Cauldron · {quest:586} Speaking with Gan'zulah · {npc:1059} Ana'thek the Cruel
	["the {object:2076}: {quest:586} ({npc:1059} 45)"] = "",

	-- Step 72: Zul'Mamwe
	["Zul'Mamwe"] = "Зул'Мамбве",
	-- {npc:1059} Ana'thek the Cruel · {npc:1060} Mogh the Undying
	["Ride east to the Skullsplitter ruins east of the Venture Co. mine. {npc:1059} (45) walks the south-western ruins with two guards; pull the guards first. Watch for {npc:1060} (elite, 44) around 47.7,44.3."] = "",

	-- Step 73: Grom'gol Base Camp: Speaking with Gan'zulah
	-- {object:3202} Grom'gol
	["Back west to {object:3202}."] = "Возвращайтесь на запад: {object:3202}.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "{object:2076}",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}: Yenniku's fate"] = "",
	-- {npc:2519} Kin'weelay · {area:35} Booty Bay
	["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: василиски греются у дороги на юг, по пути в {area:35}",

	-- Step 74: Ironjaw Basilisks
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ironjaw Basilisks"] = "Железозубые василиски",
	-- {area:35} Booty Bay
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ride south along the road towards {area:35}; the Ironjaw Basilisks bask on the rocks east of it in the middle of the jungle."] = "",

	-- Step 75: Booty Bay
	-- {area:35} Booty Bay · {npc:7406} Oglethorpe Obnoticus · {npc:2491} Whiskey Slim · {npc:2498} Crank Fizzlebub
	["Continue south into {area:35}. {npc:7406} has his workshop on the upper ring of the bay; {npc:2491} and {npc:2498} sit in the inn."] = "",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}, inside"] = "{npc:7406}, внутри",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}: OOX-09/HL"] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley, on the top floor: Stoley's shipment from {zone:1446}"] = "\"Морской Волк\" Маккинли, на верхнем этаже: груз Стоули из зоны {zone:1446}",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, on the balcony of the same building"] = "",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "{npc:2491}, в таверне",

	-- Step 76: Booty Bay: carried errands
	-- {area:35} Booty Bay
	["{area:35}: carried errands"] = "",
	-- {npc:2498} Crank Fizzlebub · {quest:1118} Back to Booty Bay
	["{npc:2498}, inside the inn: {quest:1118}"] = "",

	-- Step 77: The Bloodsail ships
	["The Bloodsail ships"] = "Корабли Кровавого Паруса",
	-- {area:43} Wild Shore · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon
	["South of Booty Bay, three Bloodsail ships lie off the {area:43}: {npc:2550}, {npc:2548} and {npc:2546} each stand on a deck with their crews. Swim out and work from ship to ship."] = "",

	-- Step 79: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone."] = "",

	-- Step 84: King Mukla
	-- {npc:1559} King Mukla · {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {item:4103} Shackle Key
	["{npc:1559} (level 51, elite) sits on {area:297} a short walk south-east of {npc:2634}, with his gorillas around him: grouping up is advised. Clear the gorillas first, then pull him: he carries the {item:4103}."] = "",

	-- Step 85: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Распорядитель полетов: {area:35}",

	-- Step 87: Back to Grom'gol
	-- {object:3202} Grom'gol
	["Back to {object:3202}"] = "Вернитесь: {object:3202}",

	-- Step 88: The Mind's Eye
	-- {npc:818} Mai'Zoth
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:818} (level 47 elite) needs a group of 2. Skip it if you are alone.\nCareful: Two elite caster guards, around level 45, stand with {npc:818} and join the fight together with him."] = "",

	-- Step 90: Saving Yenniku
	["while he is alive: the gem fills; don't kill him"] = "пока он жив: камень наполняется; не убивайте его",
	-- {item:3912} Soul Gem
	["Use the {item:3912} on Yenniku"] = "Используйте {item:3912} на Енику",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south."] = "К востоку от дороги на склонах пасутся пеплогривые кабаны и хрюггеры, рядом – краснокаменные василиски. Держитесь подальше от зловепрей 52-го уровня дальше к югу.",
	-- ["Fly to the {area:1497}"] = "Летите сюда: {area:1497}",
	-- ["Fly to {area:75}"] = "Летите сюда: {area:75}",
	-- ["Follow the roads east across the {area:47} to the troll village on the eastern coast."] = "Следуйте по дорогам на восток через {area:47} к деревне троллей на восточном побережье.",
	-- ["Follow the roads east across the {area:47} to the troll village on the eastern coast. {npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "Следуйте по дорогам на восток через {area:47} к деревне троллей на восточном побережье. {npc:14736} стоит на крыше таверны, над NPC {npc:14731}: поднимитесь наверх, Стрелка не различает высоту.",
	-- ["Grind to 48"] = "Набейте 48-й уровень",
	-- ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Тяжелые боевые големы патрулируют Котлован ниже места, где стоит {npc:8479}, с них падает масло; с бродящих среди них магмовых и пылающих элементалей падают сердца. Надсмотрщики и поработители из клана Черного Железа гоняют рабов по тропам; с поработителя может упасть {item:11818}: сохраните его.\nБольшие лавовые пауки бродят по плато и лавовым озерам на юго-западе ущелья.\n{area:1443} – на севере Котлована. Пламезавры плавают в его лавовых озерах: выманивайте их к краю. Секретные чертежи лежат на верхнем уступе ямы.\nОсторожно: поработители из клана Черного Железа (45-46-го уровня) зовут на помощь союзников в радиусе 15 м, бросают сеть с 15 м и применяют Кровопускание в ближнем бою. Самые крупные пламезавры и лавовые пауки 49-го уровня: привлекайте их по одному.",
	-- ["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of {spell:19478} sit on the lower terraces, and {npc:14757} is held at the top. Keep to the paths: the trolls inside are elite."] = "Череп охотника Малкора лежит на груде под руинами Порочной Ветви, его кости – на груде у подножия места {area:354}. Сосуды ({spell:19478}) стоят на нижних террасах, а {npc:14757} в плену на вершине. Держитесь троп: тролли внутри – элита.",
	-- ["No flight path to {area:75} yet: the arrow takes the quickest way there (by the {object:3202} flight and the road through {zone:1431} and {zone:1430}). Learn {area:75}'s flight path when you arrive."] = "Маршрута полета сюда ({area:75}) еще нет: стрелка ведет кратчайшим путем (полетом до места {object:3202} и по дороге через {zone:1431} и {zone:1430}). По прибытии откройте маршрут полета ({area:75}).",
	-- ["North along the coast, {npc:14731}'s picnic basket is on the small island; a {npc:14748} guards it."] = "К северу вдоль берега на маленьком острове – корзинка для пикника ({npc:14731}); ее охраняет {npc:14748}.",
	-- ["On the top floor"] = "На верхнем этаже",
	-- ["Only if you are not level 48 yet."] = "Только если у вас еще нет 48-го уровня.",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}."] = "Только с аварийным маяком: робот сидит у истока реки к западу от места {area:351}. Сопроводите его на восток к берегу за местом {area:307}; награда ждет у Карлса Пропеллерза ({area:35}).",
	-- ["Ride all the way west to the Wildhammer town of {area:348} and place the message by the well in its centre. The town is full of Alliance guards: get in, place it and get out."] = "Езжайте на запад до города дворфов Громового Молота ({area:348}) и оставьте послание у колодца в центре. В городе полно стражников Альянса: быстро зайдите, оставьте и уходите.",
	-- ["Ride back north to the bloodmages."] = "Возвращайтесь на север к волшебникам крови.",
	-- ["Ride north back to {area:75} and fly to the {area:1497}."] = "Возвращайтесь на север сюда: {area:75} и летите сюда: {area:1497}.",
	-- ["Ride north-east from {area:272} into the {area:47} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "Езжайте на северо-восток от места {area:272} во {area:47} и на восток по дороге; {npc:7801} стоит лагерем на холме к югу от эльфийского поселения ({area:350}).",
	-- ["Ride west out of {area:75} and south through the canyon into the {zone:1419}; the two bloodmages stand by the road just inside."] = "Езжайте на запад от места {area:75} и на юг через каньон в край {zone:1419}; два волшебника крови стоят у дороги сразу за входом.",
	-- ["Saltwater Snapjaws"] = "Морские хрустогрызы",
	-- ["Silvermane Howlers"] = "Среброгривые ревуны",
	-- ["South-west of the lake, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps.\nSouth-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "К юго-западу от озера ворожеи из племени Порочной Ветви занимают место {area:355} – храм троллей к югу от центральных холмов. Квиага и {npc:8636} (элита, 50) стоят на вершине: бейте ворожей на нижних ступенях.\nНа юго-западе по холмам к востоку от деревень Сухокожих бродят серебристогривые ревуны.",
	-- ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "К юго-западу среброгривые ревуны бродят по холмам к востоку от деревень Сухокожих.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "Эльфы Высокодолья стоят лагерем вокруг места {area:350}. Сожгите отчет, заметки и записи в их лагерях. {npc:7780} в плену внутри: выведите его и отбейте засаду по пути.\nОсторожно: группы примерно из трех эльфов нападают на сопровождение, обычно дважды.",
	-- ["The Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. Use the {item:9618} on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for {npc:14738}'s second message."] = "Среброгривые бродяги, дикие совухи и остроклювы-повелители небес живут на холмах между храмами и местом {area:351}. Применяйте предмет {item:9618} на убитых совухов. С остроклювов-повелителей небес также падают длинные элегантные перья: сохраните десять для второго послания {npc:14738}.",
	-- ["The Vilebranch temples"] = "Храмы Порочной Ветви",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it."] = "Большие черепахи ползают по пляжам к северу от деревни, а бутылки портвейна ({npc:2491}) лежат на тех же пляжах, от деревни до места {area:307}: подбирайте их по пути. С черепахи изредка падает аварийный маяк OOX-09/HL: сохраните его.",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it.\nCareful: the biggest Saltwater Snapjaws are 50: pull them one at a time."] = "Большие черепахи ползают по пляжам к северу от деревни, а бутылки портвейна ({npc:2491}) лежат на тех же пляжах, от деревни до места {area:307}: подбирайте их по пути. С черепахи изредка падает аварийный маяк OOX-09/HL: сохраните его.\nОсторожно: самые крупные морские хрустогрызы 50-го уровня: привлекайте их по одному.",
	-- ["The bloodmages"] = "Волшебники крови",
	-- ["The central hills"] = "Центральные холмы",
	-- ["The eastern slopes"] = "Восточные склоны",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers (50-51) use {spell:5416}; {npc:8301} adds Knockdown. Pull the Stingers one at a time."] = "Для пяти заданий нужны одни и те же части: соберите все за один проход. К западу от дороги на холмах живут грифы ({npc:5982}), голодные хохотуны, скорпоки-острожалы и василиски-смертеглазы.\nК востоку от дороги на склонах рядом с краснокаменными василисками роются кабаны Пепельной Гривы и хрюкуны. Держитесь подальше от адских вепрей 52-го уровня дальше к югу.\nОсторожно: скорпоки-острожалы (50-51) применяют {spell:5416}; {npc:8301} к тому же сбивает с ног. Привлекайте острожалов по одному.",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers use {spell:5416}; {npc:8301} adds Knockdown."] = "Для пяти заданий нужны одни и те же части: соберите все за один проход. К западу от дороги на холмах живут грифы ({npc:5982}), голодные хохотуны, скорпоки-острожалы и василиски-смертеглазы.\nК востоку от дороги на склонах рядом с краснокаменными василисками роются кабаны Пепельной Гривы и хрюкуны. Держитесь подальше от адских вепрей 52-го уровня дальше к югу.\nОсторожно: скорпоки-острожалы применяют {spell:5416}; {npc:8301} к тому же сбивает с ног.",
	-- ["The next guide starts here, at {area:3317}."] = "Следующее руководство начинается здесь: {area:3317}.",
	-- ["The northern beasts"] = "Северные звери",
	-- ["Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them."] = "Следующие задания снова требуют те же части ради предмета с усилением и не дают опыта: не берите их.",
	-- ["To {area:75}"] = "В место {area:75}",
	-- ["Vilebranch soothsayers"] = "Ворожеи Порочной Ветви",
	-- ["Vulture hills"] = "Холмы грифов",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples."] = "К западу от острова охотники за скальпами из племени Порочной Ветви занимают храмы {area:1884} и {area:1917}. Инструменты Углежога лежат у одного из храмов.",
	-- ["grind on {npc:2505}"] = "убивайте: {npc:2505}",
	-- ["grind on {npc:5982} at the northern hills, {zone:1419}"] = "бейте монстров {npc:5982} на северных холмах, {zone:1419}",
	-- ["{area:1440}: kill these as you meet them"] = "{area:1440}: убивайте их по пути",
	-- ["{area:1446} flight master"] = "Распорядитель полетов: {area:1446}",
	-- ["{area:355}: kill these as you meet them"] = "{area:355}: убивайте их по пути",
	-- ["{npc:14731}'s lunch"] = "Обед: {npc:14731}",
	-- ["{npc:2926} on the way"] = "{npc:2926} по пути",
	-- ["{npc:6741}: for {zone:1456}, around level 50"] = "{npc:6741}: для города {zone:1456}, примерно на 50-м уровне",
	-- ["{npc:7825}, the {object:36126}"] = "{npc:7825}, {object:36126}",
	-- ["{zone:1425} first, then {area:75} and the {zone:1419}."] = "Сначала {zone:1425}, затем {area:75} и {zone:1419}.",
}
