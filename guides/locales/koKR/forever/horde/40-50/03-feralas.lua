-- Korean (koKR): the guide forever/horde/40-50/03-feralas (forever/horde/40-50/03-feralas.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1454} Orgrimmar · {area:1099} Camp Mojache · {area:511} Wyrmbog · {area:496} Brackenwall Village
	["{zone:1454}'s hand-ins, {area:1099}'s Muisek vessel, then Dustwallow's {area:511} and {area:496}."] = "{zone:1454}의 제출, {area:1099}의 무이섹 그릇, 그다음 먼지진흙 습지대의 {area:511}와(과) {area:496}.",
	["Takes you to level 47"] = "47레벨까지 진행",
	-- {zone:1446} Tanaris
	["Then on to {zone:1446}"] = "이어서 {zone:1446}(으)로",
	["Stays on the main route"] = "주요 경로에 머무름",
	-- {zone:2652} Shen'dralas · {zone:1446} Tanaris
	["Skips {zone:2652}: about a dozen fewer quests, a third of a level lower into {zone:1446}"] = "{zone:2652} 생략: 퀘스트가 열두 개 정도 적고, {zone:1446}에 1/3레벨 낮게 들어갑니다",

	-- Step 1: Orgrimmar
	-- {object:172960} Cleft of Shadow · {object:172958} Valley of Honor
	["From the flight master: the {object:172960}, then the Drag, then the {object:172958}."] = "비행 조련사에서: {object:172960}, 그다음 골목길, 그다음 {object:172958}.",
	-- {npc:6986} Dran Droffers
	["{npc:6986}, the Drag"] = "골목길의 {npc:6986}",
	-- {zone:1425} Hinterlands
	-- was: ["for the {zone:1425}, around level 50"] = "50레벨쯤 {zone:1425}에서"
	["for the {zone:1425}, around level 49"] = "",

	-- Step 2: Zilzibin Drumlore
	-- {npc:7010} Zilzibin Drumlore · {quest:7731} Stinglasher
	["{npc:7010}, the Drag (catch-up if you already finished {quest:7731})"] = "",

	-- Step 4: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "",
	-- {area:1638} Thunder Bluff · {area:1099} Camp Mojache
	["Your trainer is in {area:1638}, on the way to {area:1099}."] = "",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} 비행 조련사",

	-- Step 6: Fly to Brackenwall Village
	-- {area:496} Brackenwall Village
	["Fly to {area:496}"] = "{area:496}(으)로 날아가기",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} 비행 조련사",

	-- Step 8: Brackenwall Village
	-- {npc:4500} Overlord Mok'Morokk · {npc:4502} Tharg · {npc:4883} Krak · {npc:4501} Draz'Zilb · {area:511} Wyrmbog
	["{npc:4500}, {npc:4502}, {npc:4883} and {npc:4501} (below ground) are in the village; their quests are for the Bloodfen raptors and {area:511} on this trip."] = "",
	-- {npc:4883} Krak · {quest:98192} Skin Careful, Skin Sharp
	["{npc:4883}: {quest:98192}, Bloodfen raptors on the way south to Mudsprocket"] = "",
	-- {npc:4501} Draz'Zilb
	["{npc:4501}, below ground"] = "{npc:4501}, 지하",

	-- Step 9: Bloodfen raptors
	["Bloodfen raptors"] = "",
	-- {object:2555} Musty Scroll · {area:498} Bloodfen Burrow
	-- plural, as words: Bloodfen Razormaws = {npc:4356} Bloodfen Razormaw
	["Ride south-west toward the {object:2555} and Mudsprocket: Bloodfen Razormaws and Lashtails (39-40) roam the marsh around {area:498}."] = "",
	-- {item:279601} Intact Raptor Hide
	-- plural, as words: Bloodfen Razormaws = {npc:4356} Bloodfen Razormaw
	["{item:279601}, from Bloodfen Razormaws and Lashtails"] = "",

	-- Step 10: Dustwallow Marsh
	-- {object:2555} Musty Scroll
	["The {object:2555}"] = "{object:2555}",

	-- Step 11: The Musty Scroll
	-- {object:2555} Musty Scroll
	["Ride south-west to the {object:2555}."] = "",
	-- {object:2555} Musty Scroll
	["the {object:2555}"] = "{object:2555}",
	-- {area:498} Bloodfen Burrow
	["Inside {area:498}"] = "{area:498} 안",

	-- Step 12: The Musty Scroll
	-- {object:2555} Musty Scroll
	["The {object:2555} lies to the south-west."] = "{object:2555}은(는) 남서쪽에 있습니다.",

	-- Step 13: Mudsprocket
	["Mudsprocket"] = "진흙톱니",
	-- {object:2555} Musty Scroll · {area:511} Wyrmbog · {npc:270723} Drazzit Dripvalve · {npc:270727} Gizzix Grimegurgle · {item:280092} Wyrmtail
	["South-east from the {object:2555} to Mudsprocket, the goblin camp at the {area:511}'s western edge: {npc:270723} and {npc:270727} stand together in the camp. Their whelps, scales and {item:280092} come on the same {area:511} loop as Brackenwall's quests."] = "{object:2555}에서 남동쪽, {area:511} 서쪽 끝의 고블린 야영지 진흙톱니로 가십시오: {npc:270723}과(와) {npc:270727}이(가) 야영지에 함께 서 있습니다. 그들의 새끼 용, 비늘, {item:280092}은(는) 담쟁이 마을 퀘스트와 같은 {area:511} 순회에서 얻습니다.",

	-- Step 14: The Dragonmurk: kill these as you meet them
	-- {area:510} The Dragonmurk
	["{area:510}: kill these as you meet them"] = "{area:510}: 만나는 대로 처치하세요",
	-- {area:511} Wyrmbog · {item:280092} Wyrmtail
	["East through the {area:511}: the Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps. The {item:280092} grows in the bog just east of Mudsprocket."] = "{area:511}을(를) 지나 동쪽으로: 불갈기 정찰병과 잿빛꼬리가 그 북쪽 가장자리를 이글거리는 새끼용, 새끼 용과 함께 돌아다니고, 비늘칼날이 더 남동쪽의 용 동굴을 지킵니다. 모크모로크의 코담배, 그로그주, 금고는 용족 야영지에 있습니다. {item:280092}은(는) 진흙톱니 바로 동쪽 늪에서 자랍니다.",
	-- {npc:4329} Firemane Scout · {area:510} The Dragonmurk
	["{npc:4329} walks around {area:510}: look inside the circle on the map"] = "",
	["Below ground"] = "지하",

	-- Step 15: Mudsprocket
	["Back to Mudsprocket before you ride north."] = "북쪽으로 가기 전에 진흙톱니로 돌아가십시오.",

	-- Step 16: Brackenwall Village
	["Ride back north to Brackenwall."] = "북쪽의 담쟁이 마을로 돌아가세요.",

	-- Step 17: Onyxia's eggs
	["Onyxia's eggs"] = "오닉시아의 알",
	-- {area:511} Wyrmbog
	["The Eggs of Onyxia lie in the dragon caves in the {area:511}'s south-east, guarded by the scalebanes; smash five."] = "오닉시아의 알은 {area:511} 남동쪽의 용 동굴에 있으며, 맹독전사가 지키고 있습니다. 다섯 개를 깨부수세요.",

	-- Step 18: Muckshell crabs
	["Muckshell crabs"] = "",
	-- plural, as words: Muckshell Razorclaws = {npc:4405} Muckshell Razorclaw
	["On the way back north from the dragon caves, the Muckshell Razorclaws and Pincers (41-44) crowd the shallows just north of the caves; about one in twenty carries the Jeweled Pendant Marg Speaks asks for."] = "",

	-- Step 19: Gizmorium Shipping Crate
	-- {item:5862} Seaforium Booster · {object:20727} Gizmorium Shipping Crate · {area:2240} Mirage Raceway
	["Just north of the Muckshell shore, loot the {item:5862} from the {object:20727} for Razzeric at {area:2240} (handed in on the next guide)."] = "",

	-- Step 20: Deadmire
	-- {area:496} Brackenwall Village · {quest:1205} Deadmire · {npc:3441} Melor Stonehoof · {zone:1456} Thunder Bluff
	["On the ride back north-west to {area:496}, kill {quest:1205} (45) in the central marsh for {npc:3441} (handed in at {zone:1456} on 40-50/06)."] = "",

	-- Step 21: Brackenwall Village
	-- {npc:4791} Nazeer Bloodpike · {item:5942} Jeweled Pendant
	["{npc:4791}: the {item:5942}"] = "",
	-- {npc:4047} Zor Lonetree · {zone:1454} Orgrimmar · {zone:1447} Azshara
	["for {npc:4047} in {zone:1454}, on the {zone:1447} guide's {zone:1454} stop"] = "",
	-- {quest:3128} Natural Materials · {zone:1444} Feralas
	["Keep {quest:3128} and Improved Quality: {zone:1444}' sprites, hippogryphs, Zorbin's coast and the Rage Scar yetis come on your {zone:1444} loop at about 51, with the Muisek chain."] = "",

	-- Step 22: Challenge Overlord Mok'Morokk
	-- {quest:1173} Challenge Overlord Mok'Morokk · {npc:4500} Overlord Mok'Morokk · {npc:4501} Draz'Zilb
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:1173} needs a group of 3. Skip it if you are alone: the route has you grind the XP back.\n{npc:4500} is elite: grouping up is advised. Beat him down until he gives up, then report to {npc:4501}."] = "",

	-- Step 23: Camp Mojache
	-- {area:1099} Camp Mojache · {zone:1444} Feralas · {zone:1446} Tanaris · {area:496} Brackenwall Village · {npc:8115} Witch Doctor Uzer'i · {area:1101} The Writhing Deep · {area:976} Gadgetzan
	["Hearth back to {area:1099} (your Hearthstone is still bound there from the {zone:1444} & {zone:1446} guide), or fly from {area:496} if it is cooling down: {npc:8115} takes his delivery, then clear {area:1101} just south-east of camp before the {zone:1446} guide flies straight to {area:976}."] = "",
	-- {zone:1425} Hinterlands
	-- was: ["for the {zone:1425} owlbeasts, around level 48"] = "48레벨쯤 {zone:1425}의 올빼미야수를 위해"
	["for the {zone:1425} owlbeasts, around level 49"] = "",

	-- Step 24: The Writhing Deep
	-- {area:1099} Camp Mojache · {quest:7731} Stinglasher
	["The Zukk'ash hive burrows into the hills just south-east of {area:1099}; {quest:7731} (47) waits in its deepest chamber. Clear the hive around him and pull him alone at full health."] = "",

	-- Step 26: Hadoken Swiftstrider: Zukk'ash Report
	-- {npc:7875} Hadoken Swiftstrider · {npc:7010} Zilzibin Drumlore · {zone:1454} Orgrimmar
	["{npc:7875}: for {npc:7010} in {zone:1454} on 40-50/06"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back east past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}."] = "{area:75}을(를) 지나 동쪽으로 돌아가세요. 아탈라이 유물은 {quest:1424}의 물속과 기슭에 있습니다.",
	-- ["Back to {npc:14637} on the dock."] = "부두의 {npc:14637}에게 돌아가세요.",
	-- ["Dragon caves"] = "용 동굴",
	-- ["Fly to {area:1099}"] = "{area:1099}(으)로 날아가기",
	-- ["Fly to {area:75}"] = "{area:75}(으)로 날아가기",
	-- ["Fly to {object:3202}"] = "{object:3202}(으)로 날아가기",
	-- ["Forest walkers"] = "나무정령",
	-- ["Frayfeather hippogryphs"] = "공작날개 히포그리프",
	-- ["Hearth to {area:1099}: your hearthstone is still bound there from the {zone:1444} & {zone:1446} guide."] = "귀환석으로 {area:1099}에 가세요. {zone:1444} & {zone:1446} 가이드 이후 귀환석이 아직 그곳에 귀속되어 있습니다.",
	-- ["Level 45.37"] = "45.37레벨",
	-- ["Monstrous Crawlers"] = "괴물게",
	-- ["Murlocs of the Misty Reed"] = "안개갈대 멀록",
	-- ["No flight path to {area:75} yet (the {zone:2548} skip the {zone:1435}): ride north-east from {object:3202} through {zone:1431} and {zone:1430} into the swamp, then east along the road to {area:75}, and learn its flight path."] = "아직 {area:75} 비행 경로가 없다면({zone:2548}은(는) {zone:1435}을(를) 건너뜁니다): {object:3202}에서 북동쪽으로 {zone:1431}와(과) {zone:1430}을(를) 지나 늪으로 들어간 뒤, 길을 따라 동쪽 {area:75}까지 가서 비행 경로를 익히십시오.",
	-- ["Northspring harpies"] = "바람계곡일족 하피",
	-- ["On the way back south-east from the coast, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a {quest:7738}, which starts a quest of its own."] = "해안에서 남동쪽으로 돌아가는 길에, 길가 언덕의 동굴 주변에 분노한 무쇠설인이 삽니다. 누구나 {quest:7738}도 떨어뜨릴 수 있으며, 이것은 별도의 퀘스트를 시작합니다.",
	-- ["On the way back south-east from the harpies, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a {quest:7738}, which starts a quest of its own."] = "하피에게서 남동쪽으로 돌아가는 길에, 길가 언덕의 동굴 주변에 분노한 무쇠설인이 삽니다. 누구나 {quest:7738}도 떨어뜨릴 수 있으며, 이것은 별도의 퀘스트를 시작합니다.",
	-- ["Rage Scar yetis"] = "분노한 무쇠설인",
	-- ["Ride back east to the camp. Stay here: the next guide starts with the flight to {area:976}."] = "동쪽 야영지로 돌아가세요. 여기 머무르세요. 다음 가이드는 {area:976}행 비행으로 시작합니다.",
	-- ["Ride north-west to the {area:1108}; {npc:14637} waits on the dock."] = "북서쪽의 {area:1108}(으)로 가세요. {npc:14637}이(가) 부두에서 기다립니다.",
	-- ["Ride south-west to the {object:2555}, then east through the {area:511}. The Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps."] = "남서쪽의 {object:2555}(으)로 간 뒤, 동쪽으로 {area:511}을(를) 지나가세요. 화염갈기혈족 정찰병과 불꽃술사가 갓 부화한 화염 새끼용, 화염 새끼용과 함께 북쪽 가장자리를 돌아다니고, 맹독전사는 더 남동쪽의 용 동굴을 지킵니다. 모크모로크의 코담배, 그로그주, 금고는 용족 야영지에 있습니다.",
	-- ["Ride west along the road; the scroll lies at the water's edge in the swamp's far west."] = "길을 따라 서쪽으로 가세요. 두루마리는 늪 맨 서쪽의 물가에 있습니다.",
	-- ["Riding at 40"] = "40레벨 탈것 타기",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (20 gold each) beside her. Ride back to the towers for the {object:3202} zeppelin."] = "탈것 타기는 40레벨이 필요하며 100골드가 듭니다. 배우면 탈것도 하나 받습니다. 각 종족은 자기 종족의 상급자에게서 배웁니다. 당신의 상급자는 비행선 탑에서 북쪽으로 조금 가면 나오는 {area:159}의 {npc:4773}이며, 그 옆에 {npc:4731}의 해골마(각 20골드)가 있습니다. {object:3202}행 비행선을 타려면 탑으로 돌아가십시오.",
	-- ["Rogue Vale opens just north of {npc:14637}'s dock. Kill a {npc:5308}, use {item:10699} on its body before you loot it, then talk to the spirit that rises: it is friendly. Three spirits in all."] = "도적의 골짜기는 {npc:14637}의 부두 바로 북쪽에서 시작됩니다. {npc:5308}을(를) 처치하고, 전리품을 챙기기 전에 시체에 {item:10699}을(를) 사용한 뒤, 나타나는 혼령에게 말을 거세요. 혼령은 우호적입니다. 모두 세 마리입니다.",
	-- ["Rogue Vale screechers"] = "도적의 골짜기 날카로운비명",
	-- ["Sawtooth crocolisks"] = "톱니악어",
	-- ["Sea elementals and sea sprays wash along the shore around the dock. Zap the giants with {item:18904} first: shrunken, they lose their elite strength. Shore striders wade in the water; the land walkers and cliff giants roam the hills further north."] = "부두 주변 해안에는 바다 정령과 바다 물보라 정령이 밀려다닙니다. 거인에게는 먼저 {item:18904}을(를) 쏘세요. 작아지면 정예의 힘을 잃습니다. 성큼걸이 해안거인은 물속을 걷고, 평지거인과 절벽거인은 더 북쪽 언덕을 돌아다닙니다.",
	-- ["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "해골마: {area:159}의 {npc:4773} 옆의 {npc:4731}",
	-- ["South of the vale the Frayfeather hippogryphs roost on the slopes; nearly every one drops sinew and metallic fragments."] = "골짜기 남쪽 비탈에 공작날개 히포그리프가 둥지를 틀고 있습니다. 거의 모두 힘줄과 금속 파편을 떨어뜨립니다.",
	-- ["South-west, the yetis den in {area:1105}; every yeti there can drop a thick hide."] = "남서쪽 {area:1105}에 설인이 굴을 파고 삽니다. 그곳의 설인은 모두 두꺼운 가죽을 떨어뜨릴 수 있습니다.",
	-- ["Sprite darters and forest walkers"] = "화살요정용과 나무정령",
	-- ["The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore."] = "늪지멀록은 주둔지 남쪽 해변에 삽니다. 먹물쟁이는 주둔지 동쪽 해안을 따라 있고, 청소부는 더 서쪽, 서쪽 해안의 오두막 주변에 있습니다.",
	-- ["The Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see on the way south."] = "괴물게는 동쪽 해안의 해변을 드문드문 돌아다닙니다. 남쪽으로 가는 길에 보이는 대로 모두 처치하세요.",
	-- ["The Northspring harpies nest on the ridges in the far north-west. They are 48-50, a few levels above you: the Windcallers heal, so kill them first and pull one at a time."] = "바람계곡일족 하피는 맨 북서쪽 능선에 둥지를 틀고 있습니다. 48-50레벨로 나보다 몇 레벨 높습니다. 바람마녀가 치유하니 먼저 처치하고, 한 번에 하나씩 끌어오세요.",
	-- ["The Sea Sprays (47-48) wash along the shore just south of the dock: they drop the Water Elemental Cores as well as the Sea Elementals (48-49) do. The Wave and Deep Striders (47-49) wade in the water off the same beach: zap them with {item:18904} first, and shrunken they lose their elite strength. Leave the Land Walkers and Cliff Giants (48-50) of the northern hills for your next {zone:1444} visit.\nThe Ultra-Shrinker lasts two hours: hand both quests back to {npc:14637} before you leave the coast."] = "바다 물보라 정령(47-48)은 부두 바로 남쪽 해안을 따라 다닙니다. 바다 정령(48-49)과 마찬가지로 물의 정령 핵을 떨어뜨립니다. 파도 거인과 성큼걸이 바다거인(47-49)은 같은 해변 앞바다에 있습니다. 먼저 {item:18904}(으)로 쏘면 작아져서 정예의 힘을 잃습니다. 북쪽 언덕의 평지거인과 절벽거인(48-50)은 다음 {zone:1444} 방문 때로 남겨 두세요.\n형상축소기는 2시간 지속됩니다. 해안을 떠나기 전에 두 퀘스트 모두 {npc:14637}에게 제출하세요.",
	-- ["The same murlocs again, plus the Oracles, who stay near the huts on the western shore."] = "다시 같은 멀록에, 서쪽 해안의 오두막 근처에 머무는 점쟁이까지 더해집니다.",
	-- ["The small Horde post on the southern shore."] = "남쪽 해안의 작은 호드 주둔지입니다.",
	-- ["The sprite darters flit over the grove just west of the camp and carry the {item:9589}; the Wandering Forest Walkers, a little further west, carry the Splintered Logs.\nCareful: a {npc:272401} (level 60) flies over the forest west of the camp: keep clear of it."] = "화살요정용은 야영지 바로 서쪽 숲 위를 날아다니며 {item:9589}을(를) 지니고 있습니다. 조금 더 서쪽의 떠도는 나무정령은 쪼개진 통나무를 지니고 있습니다.\n주의: 야영지 서쪽 숲 위로 {npc:272401}(60레벨)이(가) 날아다닙니다. 가까이 가지 마세요.",
	-- ["The zeppelin lands at {object:3202}: Stranglethorn's errands are done (40-50/02), so fly straight on to {area:75}."] = "비행선은 {object:3202}에 내립니다. 가시덤불 골짜기의 심부름은 끝났으니(40-50/02) 곧바로 {area:75}(으)로 비행하세요.",
	-- ["The zeppelin to {zone:1454} leaves from the tower beside {object:3202}; it lands just north-east of {zone:1454}'s main gate."] = "{zone:1454}행 비행선은 {object:3202} 옆의 탑에서 출발하며, {zone:1454} 정문 바로 북동쪽에 도착합니다.",
	-- ["The {area:1108}"] = "{area:1108}",
	-- ["The {area:511}"] = "{area:511}",
	-- ["Three zones, lots of travel"] = "세 지역, 이동이 많음",
	-- ["To {area:1099}"] = "{area:1099}(으)로",
	-- ["To {area:75}"] = "{area:75}(으)로",
	-- ["Underwater"] = "물속",
	-- ["You start in {area:75}. Bind here: you hearth back after the coast."] = "{area:75}에서 시작합니다. 여기에 귀환 지점을 정하세요. 해안 다음에 귀환석으로 돌아옵니다.",
	-- ["Your trainer is in {area:1638}: fly there (no flight path there yet? fly to {area:378} and ride west through {zone:1412}), then on to {area:496}."] = "직업 상급자는 {area:1638}에 있습니다. 그곳으로 날아간 뒤(아직 비행 경로가 없다면 {area:378}(으)로 날아가 {zone:1412}을(를) 지나 서쪽으로 가세요), {area:496}(으)로 날아가세요.",
	-- ["Zeppelin to {object:3202}"] = "{object:3202}행 비행선",
	-- ["Zeppelin to {zone:1454}"] = "{zone:1454}행 비행선",
	-- ["Zeppelin to {zone:1458}"] = "{zone:1458}행 비행선",
	-- ["Zeppelin tower"] = "비행선 탑",
	-- ["for the {npc:5598} in the {zone:1425}, around level 48"] = "48레벨쯤 {zone:1425}의 {npc:5598}에게",
	-- ["for the {object:2555} in {area:15}, later in this guide"] = "이 가이드 후반에 {area:15}의 {object:2555}을(를) 위해",
	-- ["for the {object:2555} in {zone:1445}, later in this guide"] = "이 가이드 후반에 {zone:1445}의 {object:2555}을(를) 위해",
	-- ["for the {zone:1425} owlbeasts, around level 48"] = "48레벨쯤 {zone:1425}의 올빼미야수를 위해",
	-- ["for the {zone:1425}, around level 50"] = "50레벨쯤 {zone:1425}에서",
	-- ["grind on {npc:4329}"] = "{npc:4329} 사냥",
	-- ["{area:1099} flight master"] = "{area:1099}의 비행 조련사",
	-- ["{area:1108}: kill these as you meet them"] = "{area:1108}: 만나는 대로 처치하세요",
	-- ["{area:2403}: kill these as you meet them"] = "{area:2403}: 만나는 대로 처치하세요",
	-- ["{area:496} flight master"] = "{area:496} 비행 조련사",
	-- ["{item:18904}, on the Wave and Deep Striders in the water"] = "{item:18904}, 물속의 파도 거인과 성큼걸이 바다거인에게 사용",
	-- ["{item:18958}, from the Sea Sprays"] = "{item:18958}, 바다 물보라 정령에게서",
	-- ["{npc:2934}, on the way back to Zinge"] = "징에에게 돌아가는 길의 {npc:2934}",
	-- ["{npc:4500} is elite: grouping up is advised. Beat him down until he gives up, then report to {npc:4501}."] = "{npc:4500}은(는) 정예입니다. 파티를 권장합니다. 그가 항복할 때까지 때린 뒤 {npc:4501}에게 보고하세요.",
	-- ["{npc:4500}'s challenge, back in Brackenwall, needs a group of three. Alone, grind the Firemane scouts here on the {area:511}'s northern edge to level 45.37 before you ride back north, so you don't come back down for it. Or, with a group, run the {area:978} dungeon instead."] = "담쟁이 마을로 돌아가서 하는 {npc:4500}의 도전에는 3인 파티가 필요합니다. 혼자라면 북쪽으로 돌아가기 전에 이곳 {area:511} 북쪽 가장자리의 화염갈기혈족 정찰병을 사냥해 45.37레벨까지 올리세요. 그러면 다시 내려올 필요가 없습니다. 파티가 있다면 대신 {area:978} 던전을 도세요.",
	-- ["{npc:4773}, riding trainer"] = "{npc:4773}, 탈것 상급자",
	-- ["{npc:5591}, inside"] = "{npc:5591}, 내부",
	-- ["{npc:7010}, the Drag"] = "{npc:7010}, 골목길",
	-- ["{npc:7776}'s Northspring harpies (48-50) wait for your {zone:1444} visit at about 51: keep the quest."] = "{npc:7776}의 북녘샘 하피(48-50)는 51레벨쯤 {zone:1444}에 갈 때 처리합니다. 퀘스트를 보관하세요.",
	-- ["{npc:7825}, the {object:36126}"] = "{object:36126}의 {npc:7825}",
	-- ["{npc:7854}, inside"] = "{npc:7854}, 내부",
	-- ["{npc:7875}: for {npc:7010} in {zone:1454}, around level 50"] = "{npc:7875}: 50레벨쯤 {zone:1454}의 {npc:7010}에게",
	-- ["{object:172958}, then the {object:172960} and the {object:172961}."] = "{object:172958}, 그다음 {object:172960}와(과) {object:172961}.",
	-- ["{quest:7738}, a rare drop"] = "드물게 떨어지는 {quest:7738}",
	-- ["{zone:1435} and Dustwallow first, then {zone:1444}."] = "{zone:1435}와(과) 먼지진흙 습지대를 먼저, 그다음 {zone:1444}.",
}
