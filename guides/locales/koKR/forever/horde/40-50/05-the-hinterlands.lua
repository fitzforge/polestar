-- Korean (koKR): the guide forever/horde/40-50/05-the-hinterlands (forever/horde/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {zone:1425} The Hinterlands · {zone:1434} Stranglethorn Vale
	["{area:16727} and {zone:1427} first, then the {zone:1425} and {zone:1434}."] = "",

	-- Step 1: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "배를 타고 {area:16727}(으)로",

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
	["The pirates' second wave"] = "해적의 두 번째 무리",
	-- {npc:259758} Gul'gash
	["North along the coast from the port: the Eastsea raiders (44-45) and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 5: Powderfuse Port: Admiral Lamora
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Back to {npc:259961} on the north pier."] = "",

	-- Step 6: The pirates' ships
	["The pirates' ships"] = "해적선",
	-- {quest:95124} Admiral Lamora
	["Three ships lie moored below the pirates' camp, south to north. {quest:95124} (45) walks the middle ship's top deck; her loot chest is below deck."] = "",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the southern ship"] = "남쪽 배에 {item:268505} 설치",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the middle ship"] = "가운데 배에 {item:268505} 설치",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the northern ship"] = "북쪽 배에 {item:268505} 설치",

	-- Step 8: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "{zone:1427}(으)로",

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
	["Ride north-west across the gorge; {area:1446} is the scaffolded camp in the north-west."] = "북서쪽으로 협곡을 가로지르세요. {area:1446}은(는) 북서쪽의 비계를 두른 야영지입니다.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "{object:179827} 게시판",

	-- Step 13: The Cauldron's slavers
	-- {area:246} The Cauldron
	["{area:246}'s slavers"] = "",
	-- {area:1446} Thorium Point · {npc:228721} Lieutenant Skarresh
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Ride south from {area:1446} into the Cauldron: stay south of {area:1446}'s ramp to keep clear of {npc:228721} (58-60). The Dark Iron Taskmasters and Slavers drive the slaves on the southern paths."] = "",

	-- Step 14: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "{npc:8479}은(는) {area:1446} 남쪽, 용광로 가장자리에 홀로 서 있습니다. 그의 이야기를 들으세요.",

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
	-- was: ["{area:1440}: kill these as you meet them"] = "{area:1440}: 만나는 대로 처치하세요"
	["{zone:1427}: kill these as you meet them"] = "",
	-- {item:11818} Grimesilt Outhouse Key · {area:1443} Slag Pit
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster · Searing Lava Spiders = {npc:5858} Searing Lava Spider · Incendosaurs = {npc:9318} Incendosaur · Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	-- was: ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "육중한 전투골렘은 {npc:8479} 아래 용광로를 순찰하며 기름을 떨어뜨리고, 그 사이를 떠도는 용암 정령과 이글거리는 정령은 심장을 떨어뜨립니다. 검은무쇠단 감독관과 노예상인이 길에서 노예를 부립니다. 노예상인이 {item:11818}을(를) 떨어뜨릴 수 있으니 보관하세요.\n거대한 용암거미는 협곡 남서쪽의 고원과 용암 웅덩이를 돌아다닙니다.\n{area:1443}은(는) 용광로 북쪽에 있습니다. 인센도사우루스가 용암 웅덩이에서 헤엄치니 가장자리로 끌어내세요. 비밀 설계도는 구덩이 위쪽 바위턱에 있습니다.\n주의: 검은무쇠단 노예상인(45-46레벨)은 공격받으면 15미터 내 동료를 부르고, 15미터 거리에서 그물을 던지며, 근접전에서 찢어발기기를 씁니다. 가장 큰 인센도사우루스와 용암거미는 49레벨이니 하나씩 끌어오세요."
	["The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "",
	-- {item:11818} Grimesilt Outhouse Key
	["{item:11818}, a rare drop"] = "드물게 떨어지는 {item:11818}",
	["Below ground"] = "지하",
	-- {area:1443} Slag Pit
	["Below ground: the plans, on the {area:1443}'s upper ledge"] = "지하: {area:1443} 위쪽 바위턱의 설계도",

	-- Step 21: Thorium Point
	-- {area:1446} Thorium Point · {npc:8479} Velarok Windblade
	["Ride back north to {area:1446}, just past {npc:8479}."] = "{npc:8479}을(를) 막 지나 북쪽의 {area:1446}(으)로 돌아가세요.",

	-- Step 22: The Steamsmiths' furnaces
	["The Steamsmiths' furnaces"] = "증기기술자의 용광로",
	-- {area:1446} Thorium Point · {item:10551} Thorium Plated Dagger · {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith
	["The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron, well south of {area:1446}'s ramp; half of them carry a {item:10551}, one in ten the {item:18959}. Slaves, Slavers and Taskmasters carry daggers too."] = "",

	-- Step 23: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {quest:3452} The Flame's Casing
	["{npc:8479}: {quest:3452}, for your next crossing of the gorge at about 52-54"] = "",
	-- {item:10552} Symbol of Ragnaros
	["His next request needs the {item:10552} from elite cultists: leave it."] = "그의 다음 요청에는 정예 이교도가 지닌 {item:10552}이(가) 필요합니다. 받지 마세요.",

	-- Step 24: Dark Iron Lookouts
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["Dark Iron Lookouts"] = "검은무쇠단 망꾼",
	-- {item:18960} Lookout's Spyglass
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the {item:18960}."] = "검은무쇠단 망꾼은 용광로 남쪽 감시탑 주변 능선에 서 있습니다. 열 명 중 한 명 정도가 {item:18960}을(를) 지니고 있습니다.",

	-- Step 25: The Key to Freedom
	-- {item:11818} Grimesilt Outhouse Key · {object:173265} Wooden Outhouse
	["Only with the {item:11818}: back east to the {object:173265} at the dig site."] = "{item:11818}이(가) 있을 때만: 동쪽 발굴지의 {object:173265}(으)로 돌아가세요.",

	-- Step 27: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "{area:272}(으)로 날아가기",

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
	["{npc:7801}'s camp"] = "{npc:7801}의 야영지",

	-- Step 32: Gilveradin Sunchaser's camp
	-- {area:272} Tarren Mill · {zone:1425} The Hinterlands · {npc:7801} Gilveradin Sunchaser · {area:350} Quel'Danil Lodge
	["Ride north-east from {area:272} into the {zone:1425} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "{area:272}에서 북동쪽 {zone:1425}로 들어가 길을 따라 동쪽으로 가세요. {npc:7801}은(는) 엘프의 {area:350} 남쪽 언덕에 야영하고 있습니다.",

	-- Step 33: Highvale records
	["Highvale records"] = "",
	-- {area:350} Quel'Danil Lodge
	["Burn the report, the notes and the records in the Highvale camps around {area:350}."] = "",

	-- Step 34: Highvale
	["Highvale"] = "깊은골짜기",
	-- {npc:7780} Rin'ji · {area:350} Quel'Danil Lodge
	["{npc:7780} is held inside {area:350}: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "",

	-- Step 35: Violet Tragan
	["East of the village, the violet flower grows in the hills."] = "마을 동쪽 언덕에 보라색 꽃이 자랍니다.",
	["Underwater"] = "물속",

	-- Step 36: Revantusk Village
	-- {zone:1425} The Hinterlands
	["Follow the roads east across the {zone:1425} to the troll village on the eastern coast."] = "길을 따라 동쪽으로 {zone:1425}을(를) 가로질러 동쪽 해안의 트롤 마을로 가세요.",
	-- {npc:270780} Qujo · {quest:98203} Witch Doctor Ti'ik · {area:1885} Hiri'watha
	["{npc:270780}: {quest:98203}, in the cave south of {area:1885}"] = "",

	-- Step 38: Revantusk Village
	-- {quest:7849} Separation Anxiety · {quest:7845} Kidnapped Elder Torntusk! · {quest:7850} Dark Vessels · {area:354} Jintha'Alor · {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{quest:7849}, {quest:7845} and {quest:7850} are group quests: they send you into {area:354}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back.\n{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "",

	-- Step 39: The Overlook Cliffs: kill these as you meet them
	-- {area:307} The Overlook Cliffs
	["{area:307}: kill these as you meet them"] = "{area:307}: 만나는 대로 처치하세요",
	-- {npc:2491} Whiskey Slim · {area:307} The Overlook Cliffs
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["{npc:2491}'s bottles of port lie on the beaches north of the village, up to the {area:307}: pick them up as you go, and leave the Saltwater Snapjaws (49-50) until after your first Revantusk hand-ins."] = "",
	-- {object:2068} Pupellyverbos Port
	["{object:2068}, on the beaches"] = "",
	-- {item:8704} OOX-09/HL Distress Beacon
	["{item:8704}, a rare drop"] = "드물게 떨어지는 {item:8704}",

	-- Step 40: The Overlook Cliffs: kill these as you meet them
	-- {npc:7977} Gammerita · {area:307} The Overlook Cliffs
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "이들은 정예 몹입니다. 파티를 권장하니 함께할 사람을 찾아보세요. {npc:7977}은(는) 48레벨 정예입니다. 50레벨이면 대부분의 직업이 혼자 처치할 수 있지만 도움이 필요할 수도 있습니다. 혼자라면 건너뛰세요. 경로에서 경험치를 사냥으로 다시 채웁니다.\n{npc:7977}은(는) {area:307} 아래 해안을 걸어 다니며, 화살표에서 남쪽으로 약 75,66, 북쪽으로 약 82,52까지 이동합니다. 화살표 위치에 없다면 해안을 따라가세요.",

	-- Step 41: Rin'ji's Secret
	-- {area:307} The Overlook Cliffs
	["The secret lies on the {area:307}, above the beach."] = "비밀은 해변 위쪽 {area:307}에 있습니다.",
	-- {npc:7825} Oran Snakewrithe · {zone:1458} Undercity
	["for {npc:7825} in the {zone:1458}, around level 50"] = "50레벨쯤 {zone:1458}의 {npc:7825}에게",

	-- Step 43: Shaol'watha: kill these as you meet them
	-- {area:1917} Shaol'watha
	["{area:1917}: kill these as you meet them"] = "{area:1917}: 만나는 대로 처치하세요",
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
	["The crates of {item:8684} lie around the abandoned Horde camp at {area:351}, among the oozes."] = "{item:8684} 상자는 {area:351}의 버려진 호드 야영지 주변, 수액괴물 사이에 있습니다.",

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
	-- was: ["Silvermane Howlers"] = "긴울음 은빛갈기늑대"
	["Silvermane Howlers"] = "",
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	-- was: ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "남서쪽, 마른나무껍질부족 마을 동쪽 언덕에 긴울음 은빛갈기늑대가 돌아다닙니다."
	["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "",

	-- Step 49: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} The Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with {npc:7406} in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 50: Gilveradin Sunchaser's camp
	-- {npc:6986} Dran Droffers · {zone:1454} Orgrimmar
	["for {npc:6986} in {zone:1454}, around level 50"] = "50레벨쯤 {zone:1454}의 {npc:6986}에게",

	-- Step 51: Highvale
	-- {area:350} Quel'Danil Lodge
	["Back west to {area:350}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it."] = "서쪽의 {area:350}(으)로 돌아가세요. 순찰대와 명사수는 산장 근처에, 정찰대와 길잡이는 그 남쪽 비탈에 있습니다.",

	-- Step 52: Jintha'Alor
	-- {area:354} Jintha'Alor · {npc:14757} Elder Torntusk
	["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of Tainted Blood sit on the lower terraces, and {npc:14757} is held at the top. The trolls inside are elite: stay with your group and keep to the paths."] = "사냥꾼 마코르의 해골은 썩은가지부족 폐허 아래 더미에, 뼈는 {area:354} 기슭의 더미에 있습니다. 오염된 피가 담긴 용기는 아래쪽 계단식 단에 있고, {npc:14757}은(는) 꼭대기에 갇혀 있습니다. 안쪽의 트롤은 정예입니다. 파티와 함께 다니며 길에서 벗어나지 마세요.",
	-- {npc:14757} Elder Torntusk · {area:354} Jintha'Alor
	["{npc:14757}, at the top of {area:354}"] = "{area:354} 꼭대기의 {npc:14757}",
	-- {area:355} Altar of Zul
	["His next request, going on to the {area:355}, is for a group."] = "그의 다음 요청인 {area:355} 진입은 파티용입니다.",

	-- Step 54: Saltwater Snapjaws and Lard's lunch
	-- {npc:14731} Lard
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Saltwater Snapjaws and {npc:14731}'s lunch"] = "",
	-- {area:3317} Revantusk Village · {npc:14731} Lard · {npc:14748} Vilebranch Kidnapper
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Now at about 49, clear the Saltwater Snapjaws (49-50) along the shore north of {area:3317}, then swim out to the small island off the northern coast for {npc:14731}'s picnic basket (guarded by a level 49 {npc:14748})."] = "",
	-- {npc:14731} Lard
	["{npc:14731}, inside"] = "{npc:14731}, 내부",

	-- Step 55: Revantusk Village
	-- {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "",

	-- Step 57: The Atal'ai Exile
	-- {area:353} Shadra'Alor
	["South-west again, the exile hides by the ruins of {area:353}."] = "다시 남서쪽으로 가면 추방자가 {area:353} 폐허 옆에 숨어 있습니다.",
	-- {npc:1443} Fel'zerul · {area:75} Stonard
	["for {npc:1443} in {area:75}, on the 50-60 Eastern Kingdoms sweep"] = "",

	-- Step 58: Grim Message
	-- {item:15002} Nimboya's Pike
	["South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use {item:15002} to make the Laden Pike, then plant it inside the village."] = "산장 남쪽에서 마른나무껍질부족 트롤이 마을을 차지하고 있습니다. 모두 해골을 지니고 있습니다. 스무 개를 모아 {item:15002}을(를) 사용해 님보야의 무거운 창을 만든 뒤 마을 안에 꽂으세요.",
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
	["{area:348} well"] = "{area:348} 우물",

	-- Step 63: Fly to Tarren Mill
	-- {area:3317} Revantusk Village
	["{area:3317} flight master"] = "{area:3317} 비행 조련사",

	-- Step 64: Apothecary Lydon
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1458} Undercity · {object:3202} Grom'gol · {item:9322} Undamaged Venom Sac
	["Hand the {object:142702} to {npc:2216} in {area:272}, then fly to {zone:1458} for the {object:3202} zeppelin. Leave his timed follow-up ({item:9322}) alone."] = "",

	-- Step 65: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "{area:1497}(으)로 날아가기",
	-- {area:272} Tarren Mill
	["{area:272} flight master"] = "{area:272} 비행 조련사",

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
	["Zeppelin to {object:3202}"] = "{object:3202}행 비행선",

	-- Step 70: Grom'gol Base Camp
	-- {area:117} Grom'gol Base Camp · {npc:2497} Nimboya · {object:2076} Bubbling Cauldron
	["The zeppelin lands at {area:117}; {npc:2497} stands by the {object:2076}."] = "",

	-- Step 71: Speaking with Gan'zulah
	-- {object:2076} Bubbling Cauldron · {quest:586} Speaking with Gan'zulah · {npc:1059} Ana'thek the Cruel
	["the {object:2076}: {quest:586} ({npc:1059} 45)"] = "",

	-- Step 72: Zul'Mamwe
	["Zul'Mamwe"] = "줄맘웨",
	-- {npc:1059} Ana'thek the Cruel · {npc:1060} Mogh the Undying
	["Ride east to the Skullsplitter ruins east of the Venture Co. mine. {npc:1059} (45) walks the south-western ruins with two guards; pull the guards first. Watch for {npc:1060} (elite, 44) around 47.7,44.3."] = "",

	-- Step 73: Grom'gol Base Camp: Speaking with Gan'zulah
	-- {object:3202} Grom'gol
	["Back west to {object:3202}."] = "서쪽의 {object:3202}(으)로 돌아가세요.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "{object:2076}",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}: Yenniku's fate"] = "",
	-- {npc:2519} Kin'weelay · {area:35} Booty Bay
	["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: 바실리스크는 {area:35}(으)로 가는 남쪽 길가에서 햇볕을 쬐고 있습니다",

	-- Step 74: Ironjaw Basilisks
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ironjaw Basilisks"] = "무쇠턱 바실리스크",
	-- {area:35} Booty Bay
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ride south along the road towards {area:35}; the Ironjaw Basilisks bask on the rocks east of it in the middle of the jungle."] = "",

	-- Step 75: Booty Bay
	-- {area:35} Booty Bay · {npc:7406} Oglethorpe Obnoticus · {npc:2491} Whiskey Slim · {npc:2498} Crank Fizzlebub
	["Continue south into {area:35}. {npc:7406} has his workshop on the upper ring of the bay; {npc:2491} and {npc:2498} sit in the inn."] = "",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}, inside"] = "{npc:7406}, 내부",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}: OOX-09/HL"] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley, on the top floor: Stoley's shipment from {zone:1446}"] = "꼭대기 층의 \"바다늑대\" 매킨리: {zone:1446}에서 온 스톨리의 화물",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, on the balcony of the same building"] = "{npc:2487}, 같은 건물 발코니에 있습니다.",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "{npc:2491}, 여관 안",

	-- Step 76: Booty Bay: carried errands
	-- {area:35} Booty Bay
	["{area:35}: carried errands"] = "",
	-- {npc:2498} Crank Fizzlebub · {quest:1118} Back to Booty Bay
	["{npc:2498}, inside the inn: {quest:1118}"] = "",

	-- Step 77: The Bloodsail ships
	["The Bloodsail ships"] = "붉은해적단 배",
	-- {area:43} Wild Shore · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon
	["South of Booty Bay, three Bloodsail ships lie off the {area:43}: {npc:2550}, {npc:2548} and {npc:2546} each stand on a deck with their crews. Swim out and work from ship to ship."] = "무법항 남쪽, {area:43} 앞바다에 블러드세일 선박 세 척이 있습니다. {npc:2550}, {npc:2548}, {npc:2546}이(가) 각각 선원들과 함께 갑판에 서 있습니다. 헤엄쳐 나가 배에서 배로 옮겨 다니세요.",

	-- Step 79: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone."] = "",

	-- Step 84: King Mukla
	-- {npc:1559} King Mukla · {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {item:4103} Shackle Key
	["{npc:1559} (level 51, elite) sits on {area:297} a short walk south-east of {npc:2634}, with his gorillas around him: grouping up is advised. Clear the gorillas first, then pull him: he carries the {item:4103}."] = "",

	-- Step 85: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}(으)로 날아가기",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} 비행 조련사",

	-- Step 87: Back to Grom'gol
	-- {object:3202} Grom'gol
	["Back to {object:3202}"] = "{object:3202}(으)로 돌아가기",

	-- Step 88: The Mind's Eye
	-- {npc:818} Mai'Zoth
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:818} (level 47 elite) needs a group of 2. Skip it if you are alone.\nCareful: Two elite caster guards, around level 45, stand with {npc:818} and join the fight together with him."] = "",

	-- Step 90: Saving Yenniku
	["while he is alive: the gem fills; don't kill him"] = "그가 살아 있는 동안: 보석이 찹니다. 죽이지 마십시오",
	-- {item:3912} Soul Gem
	["Use the {item:3912} on Yenniku"] = "옌니쿠에게 {item:3912} 사용",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south."] = "길 동쪽 비탈에서는 잿빛갈기멧돼지와 꿀꿀이가 붉은바위 바실리스크 옆에서 땅을 뒤집니다. 더 남쪽의 52레벨 지옥멧돼지는 피하세요.",
	-- ["Fly to the {area:1497}"] = "{area:1497}(으)로 날아가기",
	-- ["Fly to {area:75}"] = "{area:75}(으)로 날아가기",
	-- ["Follow the roads east across the {area:47} to the troll village on the eastern coast."] = "길을 따라 동쪽으로 {area:47}을(를) 가로질러 동쪽 해안의 트롤 마을로 가세요.",
	-- ["Grind to 48"] = "48레벨까지 사냥",
	-- ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "육중한 전투골렘은 {npc:8479} 아래 용광로를 순찰하며 기름을 떨어뜨리고, 그 사이를 떠도는 용암 정령과 이글거리는 정령은 심장을 떨어뜨립니다. 검은무쇠단 감독관과 노예상인이 길에서 노예를 부립니다. 노예상인이 {item:11818}을(를) 떨어뜨릴 수 있으니 보관하세요.\n거대한 용암거미는 협곡 남서쪽의 고원과 용암 웅덩이를 돌아다닙니다.\n{area:1443}은(는) 용광로 북쪽에 있습니다. 인센도사우루스가 용암 웅덩이에서 헤엄치니 가장자리로 끌어내세요. 비밀 설계도는 구덩이 위쪽 바위턱에 있습니다.\n주의: 검은무쇠단 노예상인(45-46레벨)은 공격받으면 15미터 내 동료를 부르고, 15미터 거리에서 그물을 던지며, 근접전에서 찢어발기기를 씁니다. 가장 큰 인센도사우루스와 용암거미는 49레벨이니 하나씩 끌어오세요.",
	-- ["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of {spell:19478} sit on the lower terraces, and {npc:14757} is held at the top. Keep to the paths: the trolls inside are elite."] = "사냥꾼 마코르의 해골은 썩은가지부족 폐허 아래 더미에, 뼈는 {area:354} 기슭의 더미에 있습니다. {spell:19478}이(가) 담긴 용기는 아래쪽 계단식 단에 있고, {npc:14757}은(는) 꼭대기에 갇혀 있습니다. 길에서 벗어나지 마세요. 안쪽의 트롤은 정예입니다.",
	-- ["No flight path to {area:75} yet: the arrow takes the quickest way there (by the {object:3202} flight and the road through {zone:1431} and {zone:1430}). Learn {area:75}'s flight path when you arrive."] = "아직 {area:75} 비행 경로가 없다면: 화살표가 가장 빠른 길로 안내합니다({object:3202} 비행편과 {zone:1431}, {zone:1430}을(를) 지나는 길). 도착하면 {area:75}의 비행 경로를 익히십시오.",
	-- ["North along the coast, {npc:14731}'s picnic basket is on the small island; a {npc:14748} guards it."] = "해안을 따라 북쪽으로 가면 작은 섬에 {npc:14731}의 소풍 바구니가 있습니다. {npc:14748}이(가) 지키고 있습니다.",
	-- ["On the top floor"] = "최상층에",
	-- ["Only if you are not level 48 yet."] = "아직 48레벨이 아닐 때만",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}."] = "조난 탐지기가 있을 때만: 로봇은 {area:351} 서쪽 강의 상류에 있습니다. 동쪽으로 {area:307} 너머 해안까지 호위하세요. 보상은 {area:35}의 오글소프에게서 받습니다.",
	-- ["Ride all the way west to the Wildhammer town of {area:348} and place the message by the well in its centre. The town is full of Alliance guards: get in, place it and get out."] = "서쪽 끝까지 가서 와일드해머 마을 {area:348}에 들어가 중앙 우물 옆에 전갈을 놓으세요. 마을에는 얼라이언스 경비병이 가득합니다. 들어가서 놓고 바로 나오세요.",
	-- ["Ride back north to the bloodmages."] = "북쪽의 피의 마법사에게 돌아가세요.",
	-- ["Ride north back to {area:75} and fly to the {area:1497}."] = "북쪽의 {area:75}(으)로 돌아가 {area:1497}(으)로 날아가세요.",
	-- ["Ride north-east from {area:272} into the {area:47} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "{area:272}에서 북동쪽 {area:47}로 들어가 길을 따라 동쪽으로 가세요. {npc:7801}은(는) 엘프의 {area:350} 남쪽 언덕에 야영하고 있습니다.",
	-- ["Ride west out of {area:75} and south through the canyon into the {zone:1419}; the two bloodmages stand by the road just inside."] = "{area:75}에서 서쪽으로 나가 협곡을 지나 남쪽 {zone:1419}(으)로 가세요. 피의 마법사 둘은 들어가자마자 길가에 서 있습니다.",
	-- ["Saltwater Snapjaws"] = "무쇠턱바다거북",
	-- ["Silvermane Howlers"] = "긴울음 은빛갈기늑대",
	-- ["South-west of the lake, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps.\nSouth-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "호수 남서쪽, 중앙 언덕 남쪽의 트롤 사원인 {area:355}을(를) 썩은가지부족 예언자가 차지하고 있습니다. 퀴아가와 {npc:8636}(정예, 50)은(는) 꼭대기에 있습니다. 아래 계단의 예언자를 상대하세요.\n남서쪽에서는 은빛갈기 울음늑대가 마른나무껍질 마을 동쪽 언덕을 돌아다닙니다.",
	-- ["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "남서쪽, 마른나무껍질부족 마을 동쪽 언덕에 긴울음 은빛갈기늑대가 돌아다닙니다.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "깊은골짜기 엘프는 {area:350} 주변에 야영하고 있습니다. 그들의 야영지에서 보고서, 쪽지, 기록을 불태우세요. {npc:7780}은(는) 산장 안에 갇혀 있습니다. 밖으로 데리고 나오며 도중의 매복을 물리치세요.\n주의: 엘프 셋 정도가 무리 지어 호위를 습격하며, 대개 두 번입니다.",
	-- ["The Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. Use the {item:9618} on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for {npc:14738}'s second message."] = "긴발톱 은빛갈기늑대, 포악한 올빼미야수, 우두머리 뾰족부리그리핀이 사원과 {area:351} 사이 언덕에 함께 있습니다. 처치한 올빼미야수에 {item:9618}을(를) 사용하세요. 우두머리 뾰족부리그리핀은 길고 고운 깃털도 떨어뜨립니다. {npc:14738}의 두 번째 전갈을 위해 열 개를 보관하세요.",
	-- ["The Vilebranch temples"] = "썩은가지부족 사원",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it."] = "큰 거북은 마을 북쪽 해변을 기어다니며, {npc:2491}의 포트와인 병도 같은 해변, 마을에서 {area:307}까지 있습니다. 지나가며 주우세요. 무쇠턱바다거북이 드물게 OOX-09/HL 조난 탐지기를 떨어뜨릴 수 있습니다. 보관하세요.",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it.\nCareful: the biggest Saltwater Snapjaws are 50: pull them one at a time."] = "큰 거북은 마을 북쪽 해변을 기어다니며, {npc:2491}의 포트와인 병도 같은 해변, 마을에서 {area:307}까지 있습니다. 지나가며 주우세요. 무쇠턱바다거북이 드물게 OOX-09/HL 조난 탐지기를 떨어뜨릴 수 있습니다. 보관하세요.\n주의: 가장 큰 무쇠턱바다거북은 50레벨이니 하나씩 끌어오세요.",
	-- ["The bloodmages"] = "피의 마법사",
	-- ["The central hills"] = "중앙 언덕",
	-- ["The eastern slopes"] = "동쪽 비탈",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers (50-51) use {spell:5416}; {npc:8301} adds Knockdown. Pull the Stingers one at a time."] = "퀘스트 다섯 개가 같은 재료를 요구합니다. 한 번에 모두 모으세요. 길 서쪽 언덕에는 {npc:5982}, 굶주린 칼송곳니하이에나, 스콜포크 독침전갈, 죽음의 눈 바실리스크가 함께 있습니다.\n길 동쪽에서는 잿빛갈기 멧돼지와 잿빛갈기 꿀꿀이가 붉은돌 바실리스크 옆 비탈에서 땅을 파헤칩니다. 더 남쪽의 52레벨 지옥멧돼지는 피하세요.\n주의: 스콜포크 독침전갈(50-51)은 {spell:5416}을(를) 사용하고, {npc:8301}은(는) 넘어뜨리기도 사용합니다. 독침전갈은 하나씩 끌어오세요.",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers use {spell:5416}; {npc:8301} adds Knockdown."] = "퀘스트 다섯 개가 같은 재료를 요구합니다. 한 번에 모두 모으세요. 길 서쪽 언덕에는 {npc:5982}, 굶주린 칼송곳니하이에나, 스콜포크 독침전갈, 죽음의 눈 바실리스크가 함께 있습니다.\n길 동쪽에서는 잿빛갈기 멧돼지와 잿빛갈기 꿀꿀이가 붉은돌 바실리스크 옆 비탈에서 땅을 파헤칩니다. 더 남쪽의 52레벨 지옥멧돼지는 피하세요.\n주의: 스콜포크 독침전갈은 {spell:5416}을(를) 사용하고, {npc:8301}은(는) 넘어뜨리기도 사용합니다.",
	-- ["The next guide starts here, at {area:3317}."] = "다음 가이드는 여기 {area:3317}에서 시작합니다.",
	-- ["The northern beasts"] = "북쪽의 짐승들",
	-- ["Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them."] = "후속 퀘스트는 강화 아이템을 위해 같은 재료를 다시 요구하며 경험치를 주지 않습니다. 받지 마세요.",
	-- ["To {area:75}"] = "{area:75}(으)로",
	-- ["Vilebranch soothsayers"] = "썩은가지부족 예언자",
	-- ["Vulture hills"] = "대머리수리 언덕",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples."] = "섬 서쪽에서 썩은가지부족 무두장이가 {area:1884}와(과) {area:1917}의 사원을 차지하고 있습니다. 슬래그트리의 도구는 사원 중 한 곳에 있습니다.",
	-- ["grind on {npc:2505}"] = "{npc:2505} 사냥",
	-- ["grind on {npc:5982} at the northern hills, {zone:1419}"] = "{zone:1419} 북쪽 언덕에서 {npc:5982} 사냥",
	-- ["{area:1440}: kill these as you meet them"] = "{area:1440}: 만나는 대로 처치하세요",
	-- ["{area:1446} flight master"] = "{area:1446}의 비행 조련사",
	-- ["{area:355}: kill these as you meet them"] = "{area:355}: 만나는 대로 처치하세요",
	-- ["{npc:14731}'s lunch"] = "{npc:14731}의 점심",
	-- ["{npc:6741}: for {zone:1456}, around level 50"] = "{npc:6741}: 50레벨쯤 {zone:1456}에서",
	-- ["{npc:7825}, the {object:36126}"] = "{object:36126}의 {npc:7825}",
	-- ["{zone:1425} first, then {area:75} and the {zone:1419}."] = "먼저 {zone:1425}, 그다음 {area:75}, {zone:1419}.",
}
