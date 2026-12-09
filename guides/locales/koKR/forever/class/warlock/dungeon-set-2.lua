-- Korean (koKR): the guide forever/class/warlock/dungeon-set-2 (forever/class/warlock/dungeon-set-2.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Deathmist Raiment (Dungeon Set 2)"] = "죽음안개 의복 (던전 세트 2)",
	["The level 60 upgrade of your Dreadmist Raiment: a long chain, most of it dungeon runs for a group."] = "공포안개 의복의 60레벨 강화: 긴 연계 퀘스트이며 대부분 파티로 도는 던전입니다.",

	-- Step 1: Deliana
	-- {zone:1446} Tanaris · {area:254} Blackrock Mountain · {area:976} Gadgetzan · {zone:1428} Burning Steppes · {zone:1451} Silithus · {zone:1452} Winterspring · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {area:2577} Dire Maul · {area:1584} Blackrock Depths · {area:2057} Scholomance · {npc:270451} Executor Asharell · {npc:16042} Lord Valthalak · {npc:230319} Deliana · {object:171709} High Seat
	-- was: ["What the chain asks, so you can plan: about 30 quests from {zone:1446} to {area:254}. The first part is solo ({area:976}, the {zone:1428}, {zone:1451}, {zone:1452}, the {zone:1423}). Then come runs of {area:2279}, {area:2577}, {area:1584}, Lower and Upper Blackrock Spire and {area:2057}, a summoned Duke in {zone:1451}, two bosses your class's brazier calls, {npc:16042}, and elites in the open world: that part needs a group, and the guide asks before each quest of it. {npc:230319} stands in the {object:171709}, King Magni's throne room."] = "계획을 위한 연계 퀘스트 개요: {zone:1446}에서 {area:254}까지 약 30개의 퀘스트입니다. 첫 부분은 혼자 할 수 있습니다({area:976}, {zone:1428}, {zone:1451}, {zone:1452}, {zone:1423}). 그다음 {area:2279}, {area:2577}, {area:1584}, 검은바위 첨탑 하층과 상층, {area:2057} 공략, {zone:1451}에서 소환하는 공작, 직업 화로로 부르는 보스 둘, {npc:16042}, 그리고 필드 정예가 이어집니다. 이 부분은 파티가 필요하며, 가이드가 각 퀘스트 전에 물어봅니다. {npc:230319}은(는) 마그니 왕의 알현실인 {object:171709}에 서 있습니다."
	["What the chain asks, so you can plan: about 30 quests from {zone:1446} to {area:254}. The first part is solo ({area:976}, the {zone:1428}, {zone:1451}, {zone:1452}, the {zone:1423}). Then come runs of {area:2279}, {area:2577}, {area:1584}, Lower and Upper Blackrock Spire and {area:2057}, {npc:270451} in the {zone:1428}, two bosses your class's brazier calls, {npc:16042}, and elites in the open world: that part needs a group, and the guide asks before each quest of it. {npc:230319} stands in the {object:171709}, King Magni's throne room."] = "",
	-- {item:16006} Delicate Arcanite Converter · {item:16203} Greater Eternal Essence · {item:13423} Stonescale Oil · {item:9061} Goblin Rocket Fuel · {item:12810} Enchanted Leather · {item:14342} Mooncloth · {item:13512} Flask of Supreme Power · {item:21939} Fel Elemental Rod · {item:22014} Hallowed Brazier · {faction:529} Argent Dawn
	-- plural, as words: Dark Iron Bars = {item:11371} Dark Iron Bar · Cured Rugged Hides = {item:15407} Cured Rugged Hide · Dark Runes = {item:20520} Dark Rune · Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["Before you start, gather what can be bought or crafted, so you never ride back for it: a {item:16006} (engineers make it), 4 {item:16203}, 10 {item:13423} (alchemists make it), a stack of {item:9061}, 3 Dark Iron Bars, 20 {item:12810}, 3 {item:14342}, 4 Cured Rugged Hides, 4 Dark Runes, 8 Large Brilliant Shards and a {item:13512}. Gold: 20, then 40, then 40 for the {item:21939}, and about 120-133 for the {item:22014}, which needs Honored with the {faction:529}."] = "시작하기 전에 살 수 있거나 제작할 수 있는 것을 모아 두어 다시 돌아갈 일이 없게 하세요: {item:16006} 1개(기계공학자가 제작), {item:16203} 4개, {item:13423} 10개(연금술사가 제작), {item:9061} 한 묶음, 검은무쇠 주괴 3개, {item:12810} 20개, {item:14342} 3개, 질긴 가죽 4개, 어둠의 룬 4개, 큰 광채 나는 조각 8개, {item:13512} 1개. 골드: 20, 그다음 40, {item:21939}에 40, {faction:529} 우호적이 필요한 {item:22014}에 약 120-133.",
	["Your eight Dreadmist Raiment pieces are handed in along the way (bracers first, then belt and gloves, then boots, legs and shoulders, then helm and chest): bank spares, a hand-in takes the one in your bags. Where a hand-in offers a choice of pieces, each is cut for a different spec: take the one you play."] = "공포안개 의복 8부위는 도중에 제출합니다(손목 먼저, 다음 허리와 장갑, 다음 장화, 다리, 어깨, 마지막 머리와 가슴). 여분은 은행에 넣으세요. 제출 시 가방에 있는 것을 가져갑니다. 제출 보상으로 부위를 고를 수 있으면 각각 다른 전문화용이니 플레이하는 것을 고르세요.",

	-- Step 2: Mokvar
	-- {zone:1446} Tanaris · {area:254} Blackrock Mountain · {area:976} Gadgetzan · {zone:1428} Burning Steppes · {zone:1451} Silithus · {zone:1452} Winterspring · {zone:1423} Eastern Plaguelands · {area:2279} Stratholme · {area:2577} Dire Maul · {area:1584} Blackrock Depths · {area:2057} Scholomance · {npc:270451} Executor Asharell · {npc:16042} Lord Valthalak · {npc:230317} Mokvar · {object:172957} Valley of Wisdom
	-- was: ["What the chain asks, so you can plan: about 30 quests from {zone:1446} to {area:254}. The first part is solo ({area:976}, the {zone:1428}, {zone:1451}, {zone:1452}, the {zone:1423}). Then come runs of {area:2279}, {area:2577}, {area:1584}, Lower and Upper Blackrock Spire and {area:2057}, a summoned Duke in {zone:1451}, two bosses your class's brazier calls, {npc:16042}, and elites in the open world: that part needs a group, and the guide asks before each quest of it. {npc:230317} stands in Grommash Hold, in the {object:172957}."] = "계획을 위한 연계 퀘스트 개요: {zone:1446}에서 {area:254}까지 약 30개의 퀘스트입니다. 첫 부분은 혼자 할 수 있습니다({area:976}, {zone:1428}, {zone:1451}, {zone:1452}, {zone:1423}). 그다음 {area:2279}, {area:2577}, {area:1584}, 검은바위 첨탑 하층과 상층, {area:2057} 공략, {zone:1451}에서 소환하는 공작, 직업 화로로 부르는 보스 둘, {npc:16042}, 그리고 필드 정예가 이어집니다. 이 부분은 파티가 필요하며, 가이드가 각 퀘스트 전에 물어봅니다. {npc:230317}은(는) {object:172957}의 그롬마쉬 요새에 서 있습니다."
	["What the chain asks, so you can plan: about 30 quests from {zone:1446} to {area:254}. The first part is solo ({area:976}, the {zone:1428}, {zone:1451}, {zone:1452}, the {zone:1423}). Then come runs of {area:2279}, {area:2577}, {area:1584}, Lower and Upper Blackrock Spire and {area:2057}, {npc:270451} in the {zone:1428}, two bosses your class's brazier calls, {npc:16042}, and elites in the open world: that part needs a group, and the guide asks before each quest of it. {npc:230317} stands in Grommash Hold, in the {object:172957}."] = "",

	-- Step 3: Winterspring Blood Samples
	-- plural, as words: Winterspring Blood Samples = {item:21928} Winterspring Blood Sample
	["Winterspring Blood Samples"] = "여명의 설원 혈액 표본",
	-- {zone:1452} Winterspring · {area:2255} Everlook
	-- plural, as words: Frostsaber Stalkers = {npc:7432} Frostsaber Stalker · Rabid Shardtooths = {npc:7446} Rabid Shardtooth
	["The Frostsabers and Shardtooth bears of northern {zone:1452}, north of {area:2255}, drop the samples (level 53-60, not elite: at 58 leave the level 60 Frostsaber Stalkers, Pride Watchers and Rabid Shardtooths alone). Fly to {area:2255}."] = "{area:2255} 북쪽, {zone:1452} 북부의 서리호랑이와 너덜이빨 곰이 표본을 떨어뜨립니다(53-60레벨, 비정예. 58레벨이면 60레벨 서리호랑이 추적자, 무리 감시자, 광포한 너덜이빨은 피하세요). {area:2255}(으)로 날아가세요.",

	-- Step 4: Silithus Venom Samples
	-- plural, as words: Silithus Venom Samples = {item:22381} Silithus Venom Sample
	["Silithus Venom Samples"] = "실리더스 독 표본",
	-- {area:3425} Cenarion Hold
	-- plural, as words: Sand Skitterers = {npc:11738} Sand Skitterer · Rock Stalkers = {npc:11739} Rock Stalker
	["The Stonelash scorpids, Sand Skitterers and Rock Stalkers of Silithus drop the samples (level 54-59, not elite). Fly to {area:3425}."] = "실리더스의 돌채찍 전갈, 모래 종종걸음거미, 바위 추적자가 표본을 떨어뜨립니다(54-59레벨, 비정예). {area:3425}(으)로 날아가세요.",

	-- Step 5: Deliana: A Supernatural Device
	-- {item:16703} Dreadmist Bracers · {area:1583} Blackrock Spire · {item:21985} Sealed Blood Container · {area:976} Gadgetzan
	["Bring the samples, 20 gold and your {item:16703}: a rare drop from the mobs of {area:1583}, or the auction house. She gives you a {item:21985} for Mux in {area:976}."] = "표본, 20골드, 그리고 {item:16703}을(를) 가져오세요. {area:1583}의 몹이 드물게 떨어뜨리며 경매장에서도 구할 수 있습니다. 그녀는 {area:976}의 먹스에게 가져갈 {item:21985}을(를) 줍니다.",

	-- Step 6: Mokvar: A Supernatural Device
	-- {item:16703} Dreadmist Bracers · {area:1583} Blackrock Spire · {item:21985} Sealed Blood Container · {area:976} Gadgetzan
	["Bring the samples, 20 gold and your {item:16703}: a rare drop from the mobs of {area:1583}, or the auction house. He gives you a {item:21985} for Mux in {area:976}."] = "표본, 20골드, 그리고 {item:16703}을(를) 가져오세요. {area:1583}의 몹이 드물게 떨어뜨리며 경매장에서도 구할 수 있습니다. 그는 {area:976}의 먹스에게 가져갈 {item:21985}을(를) 줍니다.",

	-- Step 7: Mux Manascrambler
	-- {area:976} Gadgetzan · {item:21946} Ectoplasmic Distiller · {item:22338} Volcanic Ash · {zone:1428} Burning Steppes
	["Mux works in the north-eastern hut of {area:976}, the engineers' hut. He builds the {item:21946} for 40 gold and the parts on your shopping list, plus 25 {item:22338} from the {zone:1428}."] = "먹스는 {area:976} 북동쪽 오두막인 기술자 오두막에서 일합니다. 그는 40골드와 쇼핑 목록의 부품, 그리고 {zone:1428}에서 얻는 {item:22338} 25개를 받고 {item:21946}을(를) 만들어 줍니다.",

	-- Step 8: Volcanic Ash
	-- {zone:1428} Burning Steppes
	["Click the ash piles along the lava river in the west and centre of the {zone:1428}: each gives a few. They only drop while you have the quest."] = "{zone:1428} 서부와 중앙의 용암 강을 따라 있는 잿더미를 클릭하세요. 하나당 몇 개씩 나옵니다. 퀘스트가 있을 때만 나옵니다.",

	-- Step 9: Mux Manascrambler: the Distiller
	-- {npc:16014} Mux Manascrambler
	["{npc:16014}: the Distiller"] = "{npc:16014}: 증류기",
	-- {item:22320} Mux's Quality Goods · {item:9061} Goblin Rocket Fuel · {quest:8924} Hunting for Ectoplasm · {item:21946} Ectoplasmic Distiller
	["Hand in the parts and pay 40 gold: Mux pays you with {item:22320}, a bag holding 8 {item:9061}, and {quest:8924} hands you the {item:21946}. Each placement of the distiller uses one fuel, so carry spares."] = "부품을 건네고 40골드를 내세요. 먹스가 {item:9061} 8개가 든 가방 {item:22320}을(를) 주고, {quest:8924}에서 {item:21946}을(를) 받습니다. 증류기를 설치할 때마다 연료가 하나씩 드니 여분을 챙기세요.",

	-- Step 10: Scorched Ectoplasm
	-- {area:2738} Southwind Village
	-- plural, as words: Tortured Druids = {npc:12178} Tortured Druid
	["Tortured Druids and Sentinels (level 55-57, not elite) haunt {area:2738}, and silithid can join when they die. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes."] = "",

	-- Step 11: Frozen Ectoplasm and the Fel Elemental Rod
	-- {item:21936} Frozen Ectoplasm · {item:21939} Fel Elemental Rod
	["{item:21936} and the {item:21939}"] = "{item:21936}와(과) {item:21939}",
	-- {npc:7523} Suffering Highborne · {npc:7524} Anguished Highborne · {area:2251} Lake Kel'Theril · {npc:16015} Vi'el · {area:2256} Darkwhisper Gorge · {quest:8928} A Shifty Merchant
	["The {npc:7523} and {npc:7524} around {area:2251} are level 54-56, not elite, and ectoplasm drops only from a ghost that dies inside the Distiller's glow. {npc:16015} sells the rod (40 gold) in the cave at the mouth of {area:2256}, with elite demons in the gorge behind. {quest:8928} asks for the rod later, so buying it now saves a trip back."] = "",

	-- Step 12: Stable Ectoplasm
	-- {area:2272} Northdale
	-- plural, as words: Unseen Servants = {npc:8538} Unseen Servant · Eyeless Watchers = {npc:8539} Eyeless Watcher · Death Singers = {npc:8542} Death Singer · Hate Shriekers = {npc:8541} Hate Shrieker
	["Unseen Servants, Eyeless Watchers, Death Singers and Hate Shriekers (level 55-59, not elite) drop it, many of them around {area:2272} in the north-east. Ectoplasm drops only from a ghost that dies inside the Distiller's glow, which lasts a few minutes, and the Shriekers' fear can carry you out of it."] = "",

	-- Step 13: Mux Manascrambler: Magma Lord Bokk
	["Bring the distiller back with the ectoplasm: it is handed in too."] = "증류기를 원형질과 함께 가져오세요. 증류기도 제출합니다.",

	-- Step 14: Magma Lord Bokk
	-- {npc:16043} Magma Lord Bokk · {zone:1428} Burning Steppes
	["{npc:16043} (level 58-60, not elite) stands in a lava pool in the south-west of the {zone:1428}. His earth shock hits for about 600 and knocks you back; pull him away from the lava. Careful: elite dragonkin patrol nearby."] = "{npc:16043}(58-60레벨, 정예 아님)은(는) {zone:1428} 남서부의 용암 웅덩이에 서 있습니다. 대지 충격은 약 600의 피해를 주고 뒤로 밀쳐내니 용암에서 떨어진 곳으로 끌어내세요. 주의: 근처에 정예 용족이 순찰합니다.",

	-- Step 15: Mux Manascrambler: the Ghost Revealer
	-- {npc:16014} Mux Manascrambler
	["{npc:16014}: the Ghost Revealer"] = "{npc:16014}: 유령 탐지기",
	-- {item:21938} Magma Core · {item:21939} Fel Elemental Rod · {item:22115} Extra-Dimensional Ghost Revealer · {npc:16016} Anthion Harmon · {npc:16033} Bodley
	["Mux takes the {item:21938}, then asks for the {item:21939} you already have, and gives you the {item:22115}. Keep the Revealer to the end: it is the only way to see {npc:16016} and {npc:16033}."] = "먹스가 {item:21938}을(를) 받은 뒤 이미 가진 {item:21939}을(를) 요구하고 {item:22115}을(를) 줍니다. 계시기는 끝까지 간직하세요. {npc:16016}과(와) {npc:16033}을(를) 볼 수 있는 유일한 방법입니다.",

	-- Step 16: Deliana: Just Compensation
	-- {quest:84163} Just Compensation · {item:16702} Dreadmist Belt · {area:2279} Stratholme · {area:2057} Scholomance · {item:16705} Dreadmist Wraps · {npc:10901} Lorekeeper Polkelt
	["{quest:84163} takes your {item:16702}: a rare drop from the mobs of {area:2279} and {area:2057}, or the auction house, and your {item:16705}: {npc:10901} in {area:2057} (about 8%), or the auction house."] = "{quest:84163}에는 {item:16702}({area:2279}와 {area:2057} 몹의 희귀 드롭 또는 경매장)과 {item:16705}({area:2057}의 {npc:10901}, 약 8%, 또는 경매장)이(가) 필요합니다.",

	-- Step 17: Mokvar: Just Compensation
	-- {quest:84171} Just Compensation · {item:16702} Dreadmist Belt · {area:2279} Stratholme · {area:2057} Scholomance · {item:16705} Dreadmist Wraps · {npc:10901} Lorekeeper Polkelt
	["{quest:84171} takes your {item:16702}: a rare drop from the mobs of {area:2279} and {area:2057}, or the auction house, and your {item:16705}: {npc:10901} in {area:2057} (about 8%), or the auction house."] = "{quest:84171}에는 {item:16702}({area:2279}와 {area:2057} 몹의 희귀 드롭 또는 경매장)과 {item:16705}({area:2057}의 {npc:10901}, 약 8%, 또는 경매장)이(가) 필요합니다.",

	-- Step 18: Anthion Harmon
	-- {npc:16016} Anthion Harmon · {area:2279} Stratholme · {item:22115} Extra-Dimensional Ghost Revealer
	["{npc:16016}'s ghost is on the bridge before {area:2279}'s main gate, and only the {item:22115} shows him."] = "",

	-- Step 19: Dead Man's Plea
	-- {quest:8945} Dead Man's Plea · {npc:16016} Anthion Harmon · {npc:16031} Ysida Harmon · {npc:10440} Baron Rivendare · {area:2279} Stratholme
	["From here the chain is group content. {quest:8945}: save {npc:16016}'s wife {npc:16031} from {npc:10440} in {area:2279} with a group of five."] = "여기부터는 파티 콘텐츠입니다. {quest:8945}: 5인 파티로 {area:2279}에서 {npc:10440}에게서 {npc:16016}의 아내 {npc:16031}을(를) 구하세요.",

	-- Step 20: Stratholme: the Baron in 45 minutes
	-- {area:2279} Stratholme
	["{area:2279}: the Baron in 45 minutes"] = "{area:2279}: 45분 안에 남작 처치",
	-- {npc:10440} Baron Rivendare · {npc:16031} Ysida Harmon · {npc:250660} The Baron · {item:16699} Dreadmist Leggings
	["Go in by the service entrance (the undead side). The gate behind it starts a 45-minute clock: kill the three ziggurat bosses, Ramstein and the waves after him, and start the fight with {npc:10440} before the clock runs out (you only need to pull him in time). Then {npc:16031} stands free in his room: talk to her there. {npc:250660} also drops the {item:16699} you need later."] = "뒷문(언데드 쪽)으로 들어가세요. 그 뒤의 문을 지나면 45분 타이머가 시작됩니다. 지구라트 보스 셋, 람스타인과 그 뒤의 무리를 처치하고 시간이 끝나기 전에 {npc:10440}과(와)의 전투를 시작하세요(시간 안에 끌어오기만 하면 됩니다). 그러면 {npc:16031}이(가) 그의 방에 풀려나 있으니 거기서 대화하세요. {npc:250660}은(는) 나중에 필요한 {item:16699}도 떨어뜨립니다.",
	["Ysida Freed"] = "이시다 구출",
	-- {npc:16031} Ysida Harmon
	["{npc:16031}, in the Baron's room"] = "남작의 방에 있는 {npc:16031}",
	["she gives you her locket"] = "그녀가 로켓을 줍니다",

	-- Step 21: Lhara
	-- {quest:8947} Anthion's Strange Request · {item:12810} Enchanted Leather · {npc:14846} Lhara · {zone:1429} Elwynn Forest · {zone:1412} Mulgore
	["{quest:8947} takes 20 {item:12810}. Enchanters make it and the auction house has it; {npc:14846} sells it at the Darkmoon Faire, which stands in {zone:1429} or {zone:1412} in turn: go to the one where it is now."] = "{quest:8947}에는 {item:12810} 20개가 필요합니다. 마법부여사가 만들 수 있고 경매장에서도 구할 수 있습니다. 다크문 축제의 {npc:14846}가 팔며, 축제는 {zone:1429}와(과) {zone:1412}에서 번갈아 열립니다. 지금 열린 곳으로 가세요.",

	-- Step 23: Anthion Harmon: Anthion's Strange Request
	-- {item:12810} Enchanted Leather · {item:14342} Mooncloth · {npc:14846} Lhara
	-- plural, as words: Dark Iron Bars = {item:11371} Dark Iron Bar · Cured Rugged Hides = {item:15407} Cured Rugged Hide
	["Back at the bridge (Ghost Revealer again). His Strange Request is the cloth and leather on your shopping list: 3 Dark Iron Bars, 20 {item:12810}, 3 {item:14342} and 4 Cured Rugged Hides; {npc:14846} at the Darkmoon Faire sells {item:12810}."] = "다리로 돌아가세요(다시 유령 탐지기). 그의 이상한 부탁은 구매 목록의 천과 가죽입니다: 검은무쇠 주괴 3개, {item:12810} 20개, {item:14342} 3개, 질긴 가죽 4개. 다크문 축제의 {npc:14846}가 {item:12810}을(를) 팝니다.",

	-- Step 24: Anthion's Old Friend
	-- {npc:16016} Anthion Harmon · {item:21986} Banner of Provocation · {npc:16032} Falrin Treeshaper
	["{npc:16016} sends his incomplete {item:21986} to {npc:16032} in the Athenaeum of Dire Maul West, a dungeon for a group of five."] = "{npc:16016}이(가) 미완성 {item:21986}을(를) 5인 파티 던전인 혈투의 전장 서쪽 아테나에움의 {npc:16032}에게 보냅니다.",

	-- Step 25: Falrin Treeshaper
	-- {area:2577} Dire Maul · {area:1136} High Wilderness · {zone:1444} Feralas · {npc:16032} Falrin Treeshaper · {item:18249} Crescent Key · {quest:8949} Falrin's Vendetta · {item:21982} Ogre Warbeads
	["{area:2577} is in the {area:1136} of central {zone:1444}. {npc:16032} waits in the Athenaeum, the library at the far end of Dire Maul West: the West door needs the {item:18249} (Pusillin in Dire Maul East drops it) or a rogue's lockpicking. {quest:8949}: 25 {item:21982} from the Gordok ogres of Dire Maul North (a full run, not a tribute run, pays best; the Spirestone ogres of Lower Blackrock Spire drop them too, less often). They only drop while you have the quest."] = "{area:2577}은(는) {zone:1444} 중앙의 {area:1136}에 있습니다. {npc:16032}은(는) 혈투의 전장 서쪽 맨 끝 도서관인 아테나에움에서 기다립니다. 서쪽 문은 {item:18249}(혈투의 전장 동쪽의 푸실린이 떨어뜨림)이나 도적의 자물쇠 따기가 필요합니다. {quest:8949}: 혈투의 전장 북쪽의 고르독 오우거에게서 {item:21982} 25개(공물 런보다 전체 런이 효율적이며, 검은바위 첨탑 하층의 뾰족바위 오우거도 드물게 떨어뜨립니다). 퀘스트가 있을 때만 떨어집니다.",
	-- {npc:16032} Falrin Treeshaper
	["{npc:16032}, in the Athenaeum"] = "아테나에움의 {npc:16032}",

	-- Step 27: Ogre Warbeads
	-- {npc:11501} King Gordok
	["A Dire Maul North run with a group of five: kill every Gordok ogre on the way to {npc:11501}."] = "5인 파티로 혈투의 전장 북부를 돕니다. {npc:11501}에게 가는 길의 고르독 오우거를 모두 처치하세요.",
	-- {npc:16032} Falrin Treeshaper
	["{npc:16032}: choose your reward"] = "{npc:16032}: 보상을 선택하세요",

	-- Step 28: The Instigator's Enchantment
	-- {npc:16032} Falrin Treeshaper · {item:22224} Jeering Spectre's Essence · {npc:11496} Immol'thar · {area:2057} Scholomance · {item:13704} Skeleton Key
	-- plural, as words: Eldreth Seethers = {npc:11469} Eldreth Seether · Dark Runes = {item:20520} Dark Rune · Large Brilliant Shards = {item:14344} Large Brilliant Shard
	["{npc:16032} wants a {item:22224} (the Eldreth ghosts of Dire Maul West, best the Eldreth Seethers, and the invisible spectres around {npc:11496}'s prison), 4 Dark Runes (the necromancers and summoners of {area:2057}, whose gate opens to a {item:13704}: one in the group is enough; or the auction house) and 8 Large Brilliant Shards (enchanters, or the auction house)."] = "{npc:16032}은(는) {item:22224}(혈투의 전장 서부의 엘드레스 유령들, 특히 엘드레스 격노령과 {npc:11496}의 감옥 주변의 보이지 않는 망령), 어둠의 룬 4개({area:2057}의 강령술사와 소환사. 그 문은 {item:13704}(으)로 열리며 파티에 한 명만 있으면 됩니다. 또는 경매장), 큰 찬란한 결정 8개(마법부여사 또는 경매장)를 원합니다.",

	-- Step 29: The Challenge
	-- {npc:16032} Falrin Treeshaper · {item:21986} Banner of Provocation · {area:1584} Blackrock Depths
	-- was: ["{npc:16032} finishes the {item:21986}: plant it in the Ring of Law in {area:1584}."] = "{npc:16032}이(가) {item:21986}을(를) 완성합니다. {area:1584}의 법의 심판장에 심으세요."
	["{npc:16032} finishes the {item:21986}, for the Ring of Law in {area:1584}."] = "",

	-- Step 30: Blackrock Depths: the Ring of Law
	-- {area:1584} Blackrock Depths
	["{area:1584}: the Ring of Law"] = "{area:1584}: 법의 심판장",
	-- {area:1584} Blackrock Depths · {area:254} Blackrock Mountain · {zone:1427} Searing Gorge · {zone:1428} Burning Steppes · {npc:10096} High Justice Grimstone · {item:21986} Banner of Provocation · {npc:16059} Theldren · {item:22047} Top Piece of Lord Valthalak's Amulet
	["{area:1584} is the dungeon inside {area:254}, between the {zone:1427} and the {zone:1428}; a group of five. Walk into the Ring of Law so {npc:10096} sentences you, and while he reads the sentence plant the {item:21986} in the middle of the ring. After the first wave, {npc:16059} and his gladiators come instead of the usual boss: five elites who fight like players (crowd control, dispels, no taunts). Kill them all; {npc:16059} drops the {item:22047}."] = "{area:1584}은(는) {zone:1427}과(와) {zone:1428} 사이 {area:254} 안의 던전이며 5인 파티용입니다. 법의 심판장으로 걸어 들어가 {npc:10096}이(가) 판결을 내리게 하고, 그가 판결문을 읽는 동안 심판장 중앙에 {item:21986}을(를) 꽂으세요. 첫 웨이브 후 평소 보스 대신 {npc:16059}와(과) 검투사들이 나옵니다. 플레이어처럼 싸우는 정예 다섯(군중 제어, 해제, 도발 없음)입니다. 모두 처치하세요. {npc:16059}이(가) {item:22047}을(를) 떨어뜨립니다.",
	-- {item:21986} Banner of Provocation
	["{item:21986}, in the ring"] = "심판장에 {item:21986} 꽂기",

	-- Step 31: Anthion Harmon: Anthion's Parting Words
	-- {npc:16016} Anthion Harmon · {area:2279} Stratholme · {quest:84185} Anthion's Parting Words · {item:16704} Dreadmist Sandals · {npc:10436} Baroness Anastari · {item:16699} Dreadmist Leggings · {npc:10440} Baron Rivendare · {item:16701} Dreadmist Mantle · {npc:10503} Jandice Barov · {area:2057} Scholomance
	["Back to {npc:16016} at {area:2279}'s gate (Ghost Revealer). {quest:84185} takes your {item:16704}: {npc:10436} in {area:2279} (about 18%), your {item:16699}: {npc:10440} in {area:2279} (about 10%), and your {item:16701}: {npc:10503} in {area:2057} (about 17%)."] = "{area:2279} 입구의 {npc:16016}에게 돌아가세요(유령 탐지기). {quest:84185}에는 {item:16704}: {area:2279}의 {npc:10436}(약 18%), {item:16699}: {area:2279}의 {npc:10440}(약 10%), {item:16701}: {area:2057}의 {npc:10503}(약 17%)이(가) 필요합니다.",

	-- Step 34: Bodley
	-- {npc:16033} Bodley · {area:1583} Blackrock Spire · {area:254} Blackrock Mountain · {quest:8961} Three Kings of Flame · {item:21987} Incendicite of Incendius · {npc:9017} Lord Incendius · {area:1584} Blackrock Depths · {item:21988} Ember of Emberseer · {npc:9816} Pyroguard Emberseer · {item:279415} Ash of Asharell · {npc:270451} Executor Asharell · {zone:1428} Burning Steppes · {item:22014} Hallowed Brazier · {faction:529} Argent Dawn
	["{npc:16033}'s ghost stands on the ledge before the {area:1583} portal, high inside {area:254}, and only the Ghost Revealer shows him. {quest:8961} needs the {item:21987} ({npc:9017}, {area:1584}), the {item:21988} ({npc:9816}, Upper Blackrock Spire), the {item:279415} ({npc:270451}, {zone:1428}) and a {item:22014} from the {faction:529}."] = "",

	-- Step 36: Honored with the Argent Dawn
	-- {faction:529} Argent Dawn
	["Honored with the {faction:529}"] = "{faction:529} 우호적",
	-- {item:22014} Hallowed Brazier · {item:12846} Argent Dawn Commission · {area:2279} Stratholme · {area:2057} Scholomance · {area:2268} Light's Hope Chapel
	["The {item:22014} is sold only at Honored. The Scourge drop Scourgestones for the Argent officers only while the {item:12846} is worn. Every Scourge kill in the Plaguelands counts, {area:2279} and {area:2057} undead give 5 each up to Honored, and {area:2268}'s dungeon quests give 100-200 each."] = "",
	-- {item:12846} Argent Dawn Commission
	["{item:12846}, while you fight the Scourge"] = "",

	-- Step 37: Hallowed Brazier
	-- {object:2160} The Argent Dawn · {area:2268} Light's Hope Chapel · {area:3197} Chillwind Camp · {area:813} Bulwark
	["{object:2160} quartermasters ({area:2268}, {area:3197}, the {area:813}) sell it: 133 gold 33 silver, less with your reputation discount."] = "{object:2160} 병참장교({area:2268}, {area:3197}, {area:813})가 판매합니다. 133골드 33실버이며 평판 할인으로 더 저렴해집니다.",

	-- Step 38: Blackrock Depths and Upper Blackrock Spire
	-- {area:1584} Blackrock Depths
	["{area:1584} and Upper Blackrock Spire"] = "{area:1584}와(과) 검은바위 첨탑 상층",
	-- {npc:9017} Lord Incendius · {object:174825} Black Anvil (no name in this language: may be words) · {area:1584} Blackrock Depths · {npc:9816} Pyroguard Emberseer
	["{npc:9017} guards the {object:174825} in {area:1584} (a group of five). {npc:9816} is the first boss of Upper Blackrock Spire, a group of up to ten. Each player with the quest loots their own."] = "{npc:9017}은(는) {area:1584}에서 {object:174825}을(를) 지킵니다(5인 파티). {npc:9816}은(는) 검은바위 첨탑 상층의 첫 보스이며 최대 10인 파티입니다. 퀘스트가 있는 각 플레이어가 자기 것을 획득합니다.",
	-- {npc:9816} Pyroguard Emberseer
	["{npc:9816}, Upper Blackrock Spire"] = "검은바위 첨탑 상층의 {npc:9816}",

	-- Step 39: Executor Asharell
	-- {npc:270451} Executor Asharell · {zone:1428} Burning Steppes · {item:279415} Ash of Asharell
	["{npc:270451} (level 62 elite) stands in the south-east of the {zone:1428}: bring a group of five. He drops the {item:279415}, the quest's third piece."] = "",

	-- Step 40: Bodley: Components of Importance
	-- {npc:16033} Bodley
	["{npc:16033}'s next task depends on your class: the piece the summoning brazier needs."] = "{npc:16033}의 다음 임무는 직업에 따라 다릅니다. 소환 화로에 필요한 조각입니다.",

	-- Step 42: Components of Importance: Starbreeze Village Relic
	-- {zone:1452} Winterspring · {area:2255} Everlook · {item:22227} Starbreeze Village Relic
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant · Frostmaul Preservers = {npc:7429} Frostmaul Preserver
	["At the Frostmaul giants' gorge in southern {zone:1452}, south of {area:2255}, Frostmaul Giants and Frostmaul Preservers (level 59-60 elites) drop the {item:22227} (a rare drop: it can take dozens of kills). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one."] = "{zone:1452} 남부, {area:2255} 남쪽의 서리망치 거인 협곡에서 서리망치 거인과 서리망치 보존자(59-60레벨 정예)가 {item:22227}을(를) 떨어뜨립니다(희귀 드롭이라 수십 번 잡아야 할 수 있습니다). 정예이니 장비가 좋지 않다면 한두 명과 함께 가세요. 퀘스트가 있는 동안에만 떨어지며, 퀘스트를 가진 파티원은 각자 하나씩 획득할 수 있습니다.",

	-- Step 44: The Left Piece of Lord Valthalak's Amulet
	-- {npc:16033} Bodley · {item:22050} Brazier of Beckoning
	["{npc:16033} gives you a {item:22050}."] = "{npc:16033}이(가) {item:22050}을(를) 줍니다.",

	-- Step 45: The Left Piece of Lord Valthalak's Amulet: Isalien
	-- {npc:16033} Bodley · {item:22050} Brazier of Beckoning · {npc:16097} Isalien · {npc:11492} Alzzin the Wildshaper
	["A dungeon run for a group of five. {npc:16033}'s {item:22050} calls {npc:16097} to the shrine by {npc:11492} at the end of Dire Maul East: clear the area first. Use the brazier there, kill {npc:16097} and loot the piece. She is an elite priestess spirit with a hippogryph at her side and strong heals: interrupt her or drain her mana. Keep the brazier: {npc:16033} wants it back with the piece."] = "5인 파티 던전입니다. {npc:16033}의 {item:22050}은(는) 혈투의 전장 동부 끝 {npc:11492} 옆 제단으로 {npc:16097}을(를) 불러냅니다. 먼저 주변을 정리하세요. 그곳에서 화로를 사용하고 {npc:16097}을(를) 처치해 조각을 획득하세요. 그녀는 히포그리프를 거느리고 강력한 치유를 쓰는 정예 여사제 영혼입니다. 차단하거나 마나를 소진시키세요. 화로는 버리지 마세요. {npc:16033}이(가) 조각과 함께 돌려받기를 원합니다.",
	-- {item:22050} Brazier of Beckoning · {npc:16097} Isalien
	["{item:22050}: summons {npc:16097}"] = "{item:22050}: {npc:16097} 소환",

	-- Step 48: Bloodkelp
	-- {area:2079} Alcaz Island · {zone:1445} Dustwallow Marsh · {npc:16072} Tidelord Rrurgaz
	["The Strashaz naga of {area:2079}, off the north-east coast of {zone:1445}, carry it (level 59-61 elites, and {npc:16072} at 62): bring a friend or two. The Baskets of Bloodkelp on the island give 1 to 3 each without a fight. Swim over from the coast north of Theramore; elite hydras roam the water."] = "{zone:1445} 북동쪽 해안 앞 {area:2079}의 스트라샤즈 나가가 지니고 있습니다(59-61레벨 정예, {npc:16072}은(는) 62레벨). 친구 한두 명을 데려가세요. 섬의 피다시마 바구니는 전투 없이 각각 1~3개를 줍니다. 테라모어 북쪽 해안에서 헤엄쳐 건너가세요. 물속에 정예 히드라가 돌아다닙니다.",

	-- Step 51: More Components of Importance: Soul Ashes of the Banished
	-- {area:896} Purgation Isle · {zone:1424} Hillsbrad Foothills · {item:22229} Soul Ashes of the Banished
	["At {area:896}, the island off the south coast of the {zone:1424}, the Condemned and Cursed undead (level 57-60 elites), thickest by the tower on the hill drop the {item:22229} (usually 5 to 15 kills; they stun, so a healer or dispeller helps). They are elites: bring a friend or two unless your gear is good. It drops only while you have the quest; everyone in the group with it can loot one."] = "{zone:1424} 남쪽 해안 앞바다의 섬 {area:896}에서 언덕 위 탑 근처에 가장 많은 저주받은 언데드(57-60레벨 정예)가 {item:22229}을(를) 떨어뜨립니다(보통 5-15번. 기절을 거니 치유사나 해제할 수 있는 사람이 도움이 됩니다). 정예이니 장비가 좋지 않다면 한두 명과 함께 가세요. 퀘스트가 있는 동안에만 떨어지며, 퀘스트를 가진 파티원은 각자 하나씩 획득할 수 있습니다.",

	-- Step 54: The Right Piece of Lord Valthalak's Amulet: Kormok
	-- {npc:16033} Bodley · {item:22052} Brazier of Beckoning · {npc:16118} Kormok · {npc:10508} Ras Frostwhisper · {area:2057} Scholomance · {spell:27688} Bone Shield · {item:21984} Left Piece of Lord Valthalak's Amulet · {item:22048} Lord Valthalak's Amulet
	["A dungeon run for a group of five. {npc:16033}'s {item:22052} calls {npc:16118} to {npc:10508}'s room in {area:2057}: clear the room first. Use the brazier there, kill {npc:16118} and loot the piece. He is an elite ogre spirit who keeps raising skeletons: dispel or purge his {spell:27688} and burn him down. After a wipe he stays up: come back without summoning again. Keep the brazier: {npc:16033} wants it back with the piece. Then use the {item:21984} ({npc:16033} gave it back to you) to join the pieces into {item:22048}."] = "5인 파티 던전입니다. {npc:16033}의 {item:22052}은(는) {area:2057}의 {npc:10508}의 방으로 {npc:16118}을(를) 불러냅니다. 먼저 방을 정리하세요. 그곳에서 화로를 사용하고 {npc:16118}을(를) 처치해 조각을 획득하세요. 그는 계속 해골을 일으키는 정예 오우거 영혼입니다. {spell:27688}을(를) 해제하거나 정화하고 빠르게 잡으세요. 전멸해도 그는 남아 있으니 다시 소환하지 말고 돌아오세요. 화로는 버리지 마세요. {npc:16033}이(가) 조각과 함께 돌려받기를 원합니다. 그다음 {npc:16033}이(가) 돌려준 {item:21984}을(를) 사용해 조각을 {item:22048}(으)로 합치세요.",
	-- {item:22052} Brazier of Beckoning · {npc:16118} Kormok
	["{item:22052}: summons {npc:16118}"] = "{item:22052}: {npc:16118} 소환",
	-- {item:21984} Left Piece of Lord Valthalak's Amulet
	["{item:21984}: joins the pieces"] = "{item:21984}: 조각 합치기",

	-- Step 56: Final Preparations
	-- {area:1583} Blackrock Spire · {item:13512} Flask of Supreme Power
	-- plural, as words: Blackrock Bracers = {item:22138} Blackrock Bracer · Scarshield Grunts = {npc:9043} Scarshield Grunt
	["40 Blackrock Bracers from the Blackrock orcs of {area:1583} (the Scarshield Grunts in the mountain's halls outside the portal, level 53-54 elites, drop them most often; Upper {area:1583}'s orcs better than Lower's), only while you have the quest, and a {item:13512} (alchemists make it at an alchemy lab; or the auction house)."] = "{area:1583}의 검은바위 오크에게서 검은바위 팔보호구 40개(차원문 밖 산 회랑의 상처방패 투사(53-54레벨 정예)가 가장 자주 떨어뜨리며, 상층 {area:1583}의 오크가 하층보다 낫습니다)를 퀘스트가 있는 동안에만 얻고, {item:13512} 하나(연금술사가 연금술 실험대에서 만들거나 경매장)를 준비하세요.",

	-- Step 58: Upper Blackrock Spire: Lord Valthalak
	-- {area:1583} Blackrock Spire · {npc:16042} Lord Valthalak
	["Upper {area:1583}: {npc:16042}"] = "상층 {area:1583}: {npc:16042}",
	-- {npc:10430} The Beast · {item:22056} Brazier of Beckoning · {npc:16042} Lord Valthalak · {item:22048} Lord Valthalak's Amulet · {quest:8996} Return to Bodley
	["A raid of up to ten in Upper Blackrock Spire. Clear to {npc:10430}'s room and kill {npc:10430}, then use the {item:22056} there to call {npc:16042} (level 63 boss). Kill his shades quickly; in his last phase he hits the whole room hard. Use {item:22048} on his corpse: his spirit appears. Give him the amulet, then take {quest:8996} from him."] = "검은바위 첨탑 상층의 최대 10인 공격대입니다. {npc:10430}의 방까지 정리하고 {npc:10430}을(를) 처치한 뒤, 그곳에서 {item:22056}을(를) 사용해 {npc:16042}(63레벨 보스)을(를) 불러내세요. 그림자는 빨리 처치하세요. 마지막 단계에서 그는 방 전체에 강하게 피해를 줍니다. 시체에 {item:22048}을(를) 사용하면 영혼이 나타납니다. 그에게 목걸이를 주고 {quest:8996}을(를) 수락하세요.",
	-- {item:22056} Brazier of Beckoning · {npc:10430} The Beast
	["{item:22056}, in {npc:10430}'s room"] = "{npc:10430}의 방에서 {item:22056}",
	-- {item:22048} Lord Valthalak's Amulet
	["{item:22048}, on his corpse"] = "그의 시체에 {item:22048}",

	-- Step 59: Bodley: Back to the Beginning
	-- {npc:16033} Bodley · {item:22056} Brazier of Beckoning
	["Hand {npc:16033} the {item:22056}."] = "{npc:16033}에게 {item:22056}을(를) 건네세요.",

	-- Step 60: Deliana: Saving the Best for Last
	-- {quest:84201} Saving the Best for Last · {item:16698} Dreadmist Mask · {npc:1853} Darkmaster Gandling · {area:2057} Scholomance · {item:16700} Dreadmist Robe · {npc:10363} General Drakkisath
	["{quest:84201} takes your {item:16698}: {npc:1853} in {area:2057} (about 12%), and your {item:16700}: {npc:10363} in Upper Blackrock Spire (about 12%)."] = "{quest:84201}에는 {item:16698}({area:2057}의 {npc:1853}, 약 12%)과 {item:16700}(검은바위 첨탑 상층의 {npc:10363}, 약 12%)이(가) 필요합니다.",

	-- Step 61: Mokvar: Saving the Best for Last
	-- {quest:84209} Saving the Best for Last · {item:16698} Dreadmist Mask · {npc:1853} Darkmaster Gandling · {area:2057} Scholomance · {item:16700} Dreadmist Robe · {npc:10363} General Drakkisath
	["{quest:84209} takes your {item:16698}: {npc:1853} in {area:2057} (about 12%), and your {item:16700}: {npc:10363} in Upper Blackrock Spire (about 12%)."] = "{quest:84209}에는 {item:16698}({area:2057}의 {npc:1853}, 약 12%)과 {item:16700}(검은바위 첨탑 상층의 {npc:10363}, 약 12%)이(가) 필요합니다.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Alliance Warlocks: Polestar's quest data doesn't know Forever's {quest:84193} for you yet, so the guide stops here for you until it does. Take it from {npc:16016} and give {npc:230319} your three pieces. {npc:230319} then sends you to {npc:16033}'s ghost in {area:254} (Ghost Revealer): {quest:8961}, your class's two components and two summons, {area:2079}, {quest:8994} and {npc:16042} in Upper Blackrock Spire, then back to her for Saving the Best for Last, which takes your {item:16698} and {item:16700}."] = "얼라이언스 흑마법사: Polestar의 퀘스트 데이터는 아직 Forever의 {quest:84193}을(를) 알지 못하므로, 반영될 때까지 가이드는 여기서 멈춥니다. {npc:16016}에게서 퀘스트를 받고 {npc:230319}에게 방어구 세 부위를 주세요. 그러면 {npc:230319}이(가) {area:254}에 있는 {npc:16033}의 유령에게 보냅니다(유령 탐지기 필요). {quest:8961}, 직업별 재료 두 가지와 소환 두 번, {area:2079}, {quest:8994}, 검은바위 첨탑 상층의 {npc:16042}을(를) 거친 뒤 그녀에게 돌아가 '최고는 마지막에'를 진행하세요. 이 퀘스트에서 {item:16698}과(와) {item:16700}을(를) 가져갑니다.",
	-- ["Back to {npc:16016} at {area:2279}'s gate (Ghost Revealer). {quest:84193} takes your {item:16704}: {npc:10436} in {area:2279} (about 18%), your {item:16699}: {npc:10440} in {area:2279} (about 10%), and your {item:16701}: {npc:10503} in {area:2057} (about 17%)."] = "{area:2279} 입구의 {npc:16016}에게 돌아가세요(유령 탐지기). {quest:84193}에는 {item:16704}: {area:2279}의 {npc:10436}(약 18%), {item:16699}: {area:2279}의 {npc:10440}(약 10%), {item:16701}: {area:2057}의 {npc:10503}(약 17%)이(가) 필요합니다.",
	-- ["Deathmist Raiment: your class's Dungeon Set 2, eight pieces, each traded for its Dreadmist Raiment piece"] = "죽음안개 의복: 내 직업의 던전 세트 2입니다. 8부위이며 각각 해당 부위의 공포안개 의복과 교환합니다",
	-- ["Polestar's quest data doesn't know Forever's Saving the Best for Last for the {npc:235043} yet, so this guide can't track it: {npc:230317} should offer it now. Take it from him and give him your {item:16698} and {item:16700}."] = "Polestar의 퀘스트 데이터가 아직 {npc:235043}용 Forever의 '최고는 마지막에'를 모르므로 이 가이드가 추적할 수 없습니다. 이제 {npc:230317}이(가) 퀘스트를 줄 것입니다. 그에게 받고 {item:16698}과(와) {item:16700}을(를) 건네세요.",
	-- ["Saving the Best for Last takes your {item:16698}: {npc:1853} in {area:2057} (about 12%), and your {item:16700}: {npc:10363} in Upper Blackrock Spire (about 12%)."] = "'최고는 마지막에'에는 {item:16698}({area:2057}의 {npc:1853}, 약 12%)과 {item:16700}(검은바위 첨탑 상층의 {npc:10363}, 약 12%)이 필요합니다.",
	-- ["The Duke (level 62 elite, bring a group of five) only comes when someone summons him at one of the Twilight's Greater Wind Stones in {zone:1451}: the summoner wears the full Twilight Cultist set (Cowl, Mantle and Robe, from the Twilight cultists of the {zone:1451} camps), carries a {item:20422} ({npc:15282} at {area:3425}: three Abyssal Crests from summoned Templars and a {item:14344}) and a {item:20432}, which calls the {npc:15206} rather than a random Duke. Joining someone else's summon is the quick way: every player with the quest loots their own Cinder."] = "공작(62레벨 정예, 5인 파티 필요)은 누군가 {zone:1451}의 황혼의 상급 바람석 중 하나에서 소환해야만 나타납니다. 소환자는 황혼의 이교도 세트 전체(두건, 어깨보호구, 로브. {zone:1451} 야영지의 황혼의 이교도에게서 획득)를 착용하고, {item:20422}({area:3425}의 {npc:15282}: 소환된 기사단원에게서 얻는 심연의 문장 세 개와 {item:14344} 필요)와(과) {item:20432}을(를) 가지고 있어야 합니다. 이것으로 무작위 공작 대신 {npc:15206}을(를) 소환합니다. 다른 사람의 소환에 합류하는 것이 빠릅니다. 퀘스트가 있는 플레이어는 각자 자기 잿더미를 획득합니다.",
	-- ["The Tortured Druids and Sentinels haunt {area:2738} in {zone:1451} (level 55-57, not elite; silithid can join when they die). Place the {item:21946} among the ghosts, pull them into its glow and kill them there, standing in it yourself: ectoplasm only drops from a ghost that dies inside the glow. It lasts a few minutes, then place it again."] = "{zone:1451}의 {area:2738}에 고통받는 드루이드와 파수꾼이 출몰합니다(55-57레벨, 비정예. 죽을 때 실리시드가 합류할 수 있음). 유령들 사이에 {item:21946}을(를) 설치하고 그 빛 안으로 끌어와 처치하세요. 본인도 빛 안에 서 있어야 합니다. 원형질은 빛 안에서 죽은 유령에게서만 떨어집니다. 몇 분 지속되니 끝나면 다시 설치하세요.",
	-- ["The ghosts and banshees of the {zone:1423} (Unseen Servants, Eyeless Watchers, Death Singers, Hate Shriekers; level 55-59, not elite) drop it; {area:2272} in the north-east is a good spot. The shriekers fear: fight close to the distiller. Place the {item:21946} among the ghosts, pull them into its glow and kill them there, standing in it yourself: ectoplasm only drops from a ghost that dies inside the glow. It lasts a few minutes, then place it again."] = "{zone:1423}의 유령과 밴시(보이지 않는 하인, 눈 없는 감시자, 죽음의 가수, 증오의 비명자. 55-59레벨, 비정예)가 떨어뜨립니다. 북동쪽 {area:2272}이(가) 좋은 장소입니다. 비명자는 공포를 거니 증류기 가까이에서 싸우세요. 유령들 사이에 {item:21946}을(를) 설치하고 그 빛 안으로 끌어와 처치하세요. 본인도 빛 안에 서 있어야 합니다. 원형질은 빛 안에서 죽은 유령에게서만 떨어집니다. 몇 분 지속되니 끝나면 다시 설치하세요.",
	-- ["The {item:22014} is sold only to Honored. Take the {item:12846} ({npc:10840} at {area:3197}, {npc:10839} at the {area:813}, or {npc:11039} at {area:2268}) and wear it: Scourgestones then drop from the Scourge, and the Argent officers take them back for reputation. Every Scourge kill in the Plaguelands counts, {area:2279}'s and {area:2057}'s undead give 5 each up to Honored, and {area:2268}'s dungeon quests give 100-200 each. Polestar's Argent Dawn Reputation guide (Reputation) walks it step by step."] = "{item:22014}은(는) 우호적 이상에게만 판매됩니다. {item:12846}을(를) 받아({area:3197}의 {npc:10840}, {area:813}의 {npc:10839}, 또는 {area:2268}의 {npc:11039}) 착용하세요. 그러면 스컬지에게서 스컬지석이 떨어지고, 은빛 여명회 장교들이 이를 받고 평판을 줍니다. 역병지대의 모든 스컬지 처치가 인정되며, {area:2279}와(과) {area:2057}의 언데드는 우호적까지 마리당 5를 주고, {area:2268}의 던전 퀘스트는 각각 100-200을 줍니다. Polestar의 은빛 여명회 평판 가이드(평판)가 단계별로 안내합니다.",
	-- ["The {spell:17735} and {npc:7524} drift around {area:2251} in {zone:1452} (level 54-56, not elite). Place the {item:21946} among the ghosts, pull them into its glow and kill them there, standing in it yourself: ectoplasm only drops from a ghost that dies inside the glow. It lasts a few minutes, then place it again. While you are in {zone:1452}, buy the {item:21939} (40 gold) from {npc:16015}, an imp in the cave at the mouth of {area:2256} in the far south: keep to the right-hand wall to slip past the elite demons in the gorge. {quest:8928} asks for it later, and this saves the trip back."] = "{spell:17735}와(과) {npc:7524}은(는) {zone:1452}의 {area:2251} 주변을 떠돕니다(54-56레벨, 비정예). 유령들 사이에 {item:21946}을(를) 놓고 그 빛 안으로 끌어들여 직접 빛 안에 선 채로 처치하세요. 엑토플라즘은 빛 안에서 죽은 유령에게서만 떨어집니다. 몇 분간 지속되니 끝나면 다시 놓으세요. {zone:1452}에 있는 동안 최남단 {area:2256} 입구 동굴의 임프 {npc:16015}에게서 {item:21939}(40골드)을(를) 사 두세요. 협곡의 정예 악마들을 피하려면 오른쪽 벽을 따라가세요. 나중에 {quest:8928}에서 필요하니 다시 오는 수고를 덜 수 있습니다.",
	-- ["What the chain asks, so you can plan: about 30 quests from {zone:1446} to {area:254}. The first part is solo ({area:976}, the {zone:1428}, {zone:1451}, {zone:1452}, the {zone:1423}). Then come runs of {area:2279}, {area:2577}, {area:1584}, Lower and Upper Blackrock Spire and {area:2057}, a summoned Duke in {zone:1451}, two bosses your class's brazier calls, {npc:16042}, and elites in the open world: that part needs a group, and the guide asks before each quest of it. {npc:230317} stands in Grommash Hold, in the {object:172957}."] = "계획을 위한 연계 퀘스트 개요: {zone:1446}에서 {area:254}까지 약 30개의 퀘스트입니다. 첫 부분은 혼자 할 수 있습니다({area:976}, {zone:1428}, {zone:1451}, {zone:1452}, {zone:1423}). 그다음 {area:2279}, {area:2577}, {area:1584}, 검은바위 첨탑 하층과 상층, {area:2057} 공략, {zone:1451}에서 소환하는 공작, 직업 화로로 부르는 보스 둘, {npc:16042}, 그리고 필드 정예가 이어집니다. 이 부분은 파티가 필요하며, 가이드가 각 퀘스트 전에 물어봅니다. {npc:230317}은(는) {object:172957}의 그롬마쉬 요새에 서 있습니다.",
	-- ["What the chain asks, so you can plan: about 30 quests from {zone:1446} to {area:254}. The first part is solo ({area:976}, the {zone:1428}, {zone:1451}, {zone:1452}, the {zone:1423}). Then come runs of {area:2279}, {area:2577}, {area:1584}, Lower and Upper Blackrock Spire and {area:2057}, a summoned Duke in {zone:1451}, two bosses your class's brazier calls, {npc:16042}, and elites in the open world: that part needs a group, and the guide asks before each quest of it. {npc:230319} stands in the {object:171709}, King Magni's throne room."] = "계획을 위한 연계 퀘스트 개요: {zone:1446}에서 {area:254}까지 약 30개의 퀘스트입니다. 첫 부분은 혼자 할 수 있습니다({area:976}, {zone:1428}, {zone:1451}, {zone:1452}, {zone:1423}). 그다음 {area:2279}, {area:2577}, {area:1584}, 검은바위 첨탑 하층과 상층, {area:2057} 공략, {zone:1451}에서 소환하는 공작, 직업 화로로 부르는 보스 둘, {npc:16042}, 그리고 필드 정예가 이어집니다. 이 부분은 파티가 필요하며, 가이드가 각 퀘스트 전에 물어봅니다. {npc:230319}은(는) 마그니 왕의 알현실인 {object:171709}에 서 있습니다.",
	-- ["{npc:16016}'s ghost waits on the bridge before {area:2279}'s main gate, at the north end of the {zone:1423}. Use the {item:22115} there to see him."] = "{npc:16016}의 유령은 {zone:1423} 북쪽 끝 {area:2279} 정문 앞 다리에서 기다립니다. 그를 보려면 그곳에서 {item:22115}을(를) 사용하세요.",
	-- ["{npc:16032} finishes the {item:21986}: plant it in the Ring of Law in {area:1584}."] = "{npc:16032}이(가) {item:21986}을(를) 완성합니다. {area:1584}의 법의 심판장에 심으세요.",
	-- ["{npc:16033}'s ghost stands on the ledge before the {area:1583} portal, high inside {area:254}: use the Ghost Revealer there. {quest:8961} wants the {item:21987} ({npc:9017} in {area:1584}), the {item:21988} ({npc:9816} in Upper Blackrock Spire), the {item:21989} (the {npc:15206} in {zone:1451}) and a {item:22014} from the {faction:529}."] = "{npc:16033}의 유령은 {area:254} 안쪽 높은 곳, {area:1583} 차원문 앞 바위턱에 서 있습니다. 그곳에서 유령 감지기를 사용하세요. {quest:8961}에는 {item:21987}({area:1584}의 {npc:9017}), {item:21988}(검은바위 첨탑 상층의 {npc:9816}), {item:21989}({zone:1451}의 {npc:15206}), {faction:529}의 {item:22014}이(가) 필요합니다.",
	-- ["{npc:230317}: Saving the Best for Last"] = "{npc:230317}: 최고는 마지막에",
}
