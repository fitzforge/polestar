-- Korean (koKR): the guide forever/alliance/40-50/05-the-hinterlands (forever/alliance/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Wildhammer Keep
	-- {npc:270054} Tove Redstone · {area:349} Wildhammer Keep · {area:348} Aerie Peak
	["{npc:270054}'s missing diplomatic satchel lies inside {area:349}, right beside {area:348}."] = "",

	-- Step 2: Lost Gryphon Eggs
	-- plural, as words: Lost Gryphon Eggs = {item:279229} Lost Gryphon Egg
	["Lost Gryphon Eggs"] = "잃어버린 그리핀 알",
	["Ride just east of the aviary: the lost gryphon eggs lie in the hills around 16.5,50.0."] = "",

	-- Step 3: Rhapsody Shindigger
	-- {quest:1451} Rhapsody Shindigger
	["Continue east along the road to {quest:1451}'s camp."] = "",
	-- {npc:5634} Rhapsody Shindigger
	["Skip {npc:5634}'s Kalimdor Kocktail (it sends you back across Kalimdor)."] = "",

	-- Step 4: Witherbark villages
	["Witherbark villages"] = "마른나무껍질 마을",
	-- {area:352} Zun'watha · {npc:5634} Rhapsody Shindigger · {area:1885} Hiri'watha · {npc:270772} Witch Doctor Ti'ik
	["The first two cages stand together in {area:352} south of {npc:5634}; the third is in {area:1885} just east.\nCareful: {npc:270772} (49) and his Hexed Larvae (45) keep to the huts of the western village, around 25,64: stay clear of those huts."] = "",

	-- Step 5: Witherbark villages: Troll Tribal Necklaces
	-- plural, as words: Troll Tribal Necklaces = {item:9259} Troll Tribal Necklace
	["Witherbark villages: Troll Tribal Necklaces"] = "",
	-- {area:352} Zun'watha · {npc:270772} Witch Doctor Ti'ik · {area:355} Altar of Zul
	-- plural, as words: Troll Tribal Necklaces = {item:9259} Troll Tribal Necklace
	["Finish five Troll Tribal Necklaces from the outer Witherbark trolls around {area:352} along this loop (well clear of {npc:270772} to the south and the elite {area:355} to the east)."] = "",

	-- Step 6: Aerie Peak
	-- {area:348} Aerie Peak · {quest:2989} The Altar of Zul
	["Return to {area:348} to turn in the west loop and pick up {quest:2989}."] = "",
	-- {npc:7884} Fraggar Thundermantle
	["{npc:7884}, inside"] = "{npc:7884}, 내부",
	-- {npc:5636} Gryphon Master Talonaxe
	["{npc:5636}, inside"] = "{npc:5636}, 내부",

	-- Step 7: Sprinkle's Secret Ingredient
	-- {area:355} Altar of Zul · {item:8526} Violet Tragan
	["On the ride south-east toward the {area:355}, dive into the lake at 40.5,59.8 and pick the {item:8526} from the bottom."] = "",
	-- {item:8526} Violet Tragan
	["{item:8526}, underwater"] = "",

	-- Step 8: Vilebranch Soothsayers
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer
	["Vilebranch Soothsayers"] = "썩은가지부족 예언자",
	-- {area:355} Altar of Zul · {npc:7996} Qiaga the Keeper · {npc:8636} Morta'gya the Keeper
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer · Vilebranch Totems = {item:279225} Vilebranch Totem
	["Ride south-east to the west side of the {area:355}. The Vilebranch Soothsayers (46-47) walk the ground around the foot of the altar: their totems are for Maret Firetend, and more Vilebranch Totems lie on the ground among them. Careful: {npc:7996} and {npc:8636} (50, elites) stand on the altar's top and south-east side: pull the Soothsayers from the west at 44.6,65.5 and stay clear of the top until you are ready to tag it."] = "",

	-- Step 9: The Altar of Zul
	-- {area:355} Altar of Zul · {npc:7996} Qiaga the Keeper · {npc:8636} Morta'gya the Keeper
	-- plural, as words: Vilebranch Soothsayers = {npc:4467} Vilebranch Soothsayer
	["Approach the {area:355} from the west side, run up to touch the top platform for quest credit, and drop straight back down off the west side without fighting the elites.\nCareful: Elite trolls guard the top platform, including {npc:7996} and {npc:8636} (50, elites), along with linked Vilebranch Soothsayers."] = "",

	-- Step 10: Skulk Rock
	-- {area:351} Skulk Rock · {zone:1425} The Hinterlands
	-- plural, as words: Green Sludges = {npc:2655} Green Sludge · Jade Oozes = {npc:2656} Jade Ooze
	["Ride north to {area:351} in the middle of the {zone:1425}. Green Sludges and Jade Oozes crawl all around it.\nCareful: Panthers move around the area in stealth."] = "북쪽으로 {zone:1425} 한가운데의 {area:351}까지 가세요. 초록 진흙괴물과 비취 수액괴물이 그 주변 곳곳을 기어다닙니다.\n주의: 표범이 은신한 채 이 지역을 돌아다닙니다.",

	-- Step 11: OOX-09/HL Distress Beacon
	-- {zone:1425} The Hinterlands
	["Only with the distress beacon, a rare drop in the {zone:1425}: it starts a quest to find the robot it calls for."] = "",

	-- Step 12: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["The robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}, then work the eastern beach; its reward waits with {npc:7406} in {area:35}, later in this guide.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 13: Overlook Cliffs and eastern beach
	-- {area:307} Overlook Cliffs
	["{area:307} and eastern beach"] = "",
	-- {area:307} Overlook Cliffs
	["Ride east down to the shore past the {area:307}. Gammerita (level 48 elite turtle) walks the northern stretch of beach: stay at range for her snapshot without fighting her. Bottles of Pupellyverbos Port lie scattered along the sand south along the beach."] = "",
	-- {item:9328} Super Snapper FX
	["{item:9328} on Gammerita: no kill"] = "",

	-- Step 14: Wildkin feathers
	["Wildkin feathers"] = "숲올빼미 깃털",
	-- {npc:7916} Erelas Ambersky · {zone:1425} The Hinterlands · {area:348} Aerie Peak
	-- plural, as words: Wildkin Feathers = {item:10819} Wildkin Feather
	["{npc:7916}'s Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam: finish picking them up on the ride back west to {area:348}."] = "",

	-- Step 15: Aerie Peak
	["Inside"] = "내부",
	-- {npc:270263} Farseer Maret Firetend
	["{npc:270263}, just east of the aviary"] = "{npc:270263}, 그리핀 둥지 바로 동쪽",
	-- {quest:2990} Thadius Grimshade · {area:1438} Nethergarde Keep · {zone:1428} Burning Steppes
	["for {quest:2990} at {area:1438}: the {zone:1428} guide hands it in"] = "",

	-- Step 16: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "{area:1537}(으)로 비행",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "{area:348} 비행 조련사",

	-- Step 17: Class trainer
	["Class trainer"] = "직업 전문가",

	-- Step 18: Ironforge inn
	-- {area:1537} Ironforge
	["{area:1537} inn"] = "{area:1537} 여관",
	-- {object:26486} Stonefire Tavern (no name in this language: may be words) · {zone:1427} Searing Gorge · {area:144} Thelsamar
	["Set your hearth at the {object:26486}: the {zone:1427} guide starts with the hearth back here and the gryphon to {area:144}."] = "",

	-- Step 19: Tram to Stormwind
	-- {zone:1453} Stormwind
	["Tram to {zone:1453}"] = "지하철을 타고 {zone:1453}(으)로",

	-- Step 20: Stormwind Old Town
	-- {object:2100} Old Town
	["Stormwind {object:2100}"] = "",
	-- {object:2100} Old Town · {npc:332} Master Mathias Shaw
	["Stop by SI:7 in {object:2100} on the way to the flight master: {npc:332} has a quick errand waiting in Theramore, where the Un'Goro guide lands."] = "",

	-- Step 21: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "{area:35}(으)로 날아가기",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} 비행 조련사",

	-- Step 22: Booty Bay
	["\"Sea Wolf\" MacKinley, on the top floor"] = "",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, top floor"] = "{npc:2487}, 꼭대기 층",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, 내부",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, inside the inn"] = "",

	-- Step 23: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "파티 퀘스트: {quest:348}은(는) 안개계곡 골짜기의 {npc:1449}에게서 끝납니다. 고릴라 송곳니 열 개를 주면 고릴라(41-42) 세 무리를 차례로 부른 뒤 {npc:1514}(44)을(를) 부릅니다. 플레이어 기록에서 시작한 27명 중 12명이 그곳에서 죽었습니다. 친구 한둘과 함께라면 받으십시오.",
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, beside the inn"] = "{npc:2486}, 여관 옆",

	-- Step 24: Krazek
	-- {npc:773} Krazek · {object:56910} Salty Sailor Tavern · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway · {zone:1446} Tanaris
	["{npc:773} stands upstairs in the {object:56910}: his note goes to {npc:4452} at the {area:2240} on the Un'Goro guide's {zone:1446} landing."] = "",

	-- Step 25: Caravaneer Ruzzgot
	-- {npc:3945} Caravaneer Ruzzgot · {quest:95295} I Know a Guy · {zone:2548} Riverglades
	["{npc:3945}: {quest:95295}, from Friz in {zone:2548}"] = "",

	-- Step 26: Caravaneer Ruzzgot
	-- {quest:95322} Get the Goods · {area:35} Booty Bay
	["{quest:95322}: Bloodsail Trunk just outside {area:35}"] = "",

	-- Step 27: Oglethorpe Obnoticus
	-- {zone:1444} Feralas · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	["Only if you escorted the {zone:1444} robot: its reward waits with {npc:7406} here in {area:35}."] = "",

	-- Step 28: Oglethorpe Obnoticus
	-- {zone:1425} The Hinterlands · {npc:7406} Oglethorpe Obnoticus
	["Only if you escorted the {zone:1425} robot: {npc:7406} has its reward too."] = "",

	-- Step 29: Wild Shore: kill these as you meet them
	-- {area:43} Wild Shore
	["{area:43}: kill these as you meet them"] = "{area:43}: 만나는 대로 처치하세요",
	-- {area:43} Wild Shore · {area:35} Booty Bay · {quest:95385} Torn Mystical Scroll · {npc:260873} Dudd Fizzlescroll · {item:4098} Carefully Folded Note · {npc:2634} Princess Poobah · {area:297} Jaguero Isle
	-- plural, as words: Half-Buried Bottles = {object:2560} Half-Buried Bottle
	["The charts and orders lie in the pirate camp on the {area:43}, just south of {area:35}; its Swashbucklers walk the shore. The Warlocks and Swashbucklers (41-43) are under you now, and the Warlocks can drop {quest:95385} for {npc:260873} (optional: move on once the camp is done). Half-Buried Bottles also wash up along this beach with a chance at a {item:4098} for {npc:2634} on {area:297} (optional)."] = "",
	-- {quest:95385} Torn Mystical Scroll
	-- plural, as words: Bloodsail Warlocks = {npc:1564} Bloodsail Warlock
	["{quest:95385}, optional drop from the Bloodsail Warlocks"] = "",
	-- {item:4098} Carefully Folded Note
	-- plural, as words: Half-Buried Bottles = {object:2560} Half-Buried Bottle
	["{item:4098}, optional from Half-Buried Bottles along the shore"] = "",

	-- Step 30: Princess Poobah
	-- {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {npc:1559} King Mukla
	["Swim east across the channel to {area:297} and hand the note to {npc:2634} (skip her follow-up for {npc:1559}, a level 51 elite)."] = "",

	-- Step 33: The Bloodsail captains
	["The Bloodsail captains"] = "붉은해적단 선장들",
	-- {area:35} Booty Bay · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon · {quest:624} Cortello's Riddle
	["The three Bloodsail ships lie at anchor off the coast just south of {area:35}: {npc:2550} (45) and {npc:2548} (46) on the nearer decks, {npc:2546} (48) on the flagship, each with a crew of 42-45 pirates. Swim out, clear each deck from the edge and pull one at a time; check the lower decks for {quest:624} (optional: one shared scroll across the three ships, skip it if already taken)."] = "",
	-- {quest:624} Cortello's Riddle
	["{quest:624}, shared scroll on a lower deck of one of the three ships (optional)"] = "",

	-- Step 35: Bloodsail Trunk
	["Bloodsail Trunk"] = "",
	-- {area:35} Booty Bay
	["Just outside {area:35}'s tunnel along the cliff path, check the Bloodsail Trunk before heading up the coast to the naga."] = "",

	-- Step 36: Naga Explorers
	-- plural, as words: Naga Explorers = {npc:1907} Naga Explorer
	["Naga Explorers"] = "{npc:1907}",
	["Leave town by the tunnel and ride north along the coast past the Bloodsail camp: the naga comb the beaches beyond it and drop the reeds."] = "터널로 마을을 나와 붉은해적단 야영지를 지나 해안을 따라 북쪽으로 가십시오. 그 너머 해변을 뒤지는 나가가 갈대를 떨어뜨립니다.",

	-- Step 37: Zanzil's village
	["Zanzil's village"] = "잔질의 마을",
	-- {npc:2537} Chucky "Ten Thumbs"
	["Ride on north along the coast to Zanzil's village. Every Zanzil follower can drop the mixture; {npc:2537} walks the south of the camp."] = "해안을 따라 북쪽 잔질의 마을로 계속 가십시오. 모든 잔질 추종자가 혼합물을 떨어뜨릴 수 있습니다. {npc:2537}은(는) 야영지 남쪽을 돌아다닙니다.",

	-- Step 38: Maury "Club Foot" Wilkins and Jon-Jon
	-- {npc:2535} Maury "Club Foot" Wilkins
	-- was: ["{npc:2535} and {npc:2536}"] = "{npc:2535}와(과) {npc:2536}"
	["{npc:2535} and Jon-Jon"] = "",
	-- {npc:2535} Maury "Club Foot" Wilkins · {npc:2536} Jon-Jon the Crow
	["{npc:2535} and {npc:2536} stand together in the hills just north of Zanzil's village."] = "{npc:2535}와(과) {npc:2536}은(는) 잔질의 마을 바로 북쪽 언덕에 함께 서 있습니다.",
	-- {item:3925} Jon-Jon's Golden Spyglass · {npc:2536} Jon-Jon the Crow
	["{item:3925}, from {npc:2536}"] = "",

	-- Step 39: Gorilla hills
	["Gorilla hills"] = "고릴라 언덕",
	-- {area:35} Booty Bay · {npc:1449} Witch Doctor Unbagwa
	-- plural, as words: Gorilla Fangs = {item:2799} Gorilla Fang · Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["Ride back south-east to the Mistvale gorilla hills above {area:35}. {npc:1449} sits among the gorillas: take ten Gorilla Fangs from the Elder Mistvale Gorillas first."] = "남동쪽으로 돌아가 {area:35} 위쪽 안개계곡고릴라 언덕으로 가십시오. {npc:1449}은(는) 고릴라들 사이에 있습니다. 먼저 덩치큰 안개계곡고릴라에게서 고릴라 송곳니 10개를 모으십시오.",

	-- Step 40: Unbagwa's ritual
	["Unbagwa's ritual"] = "운바그와의 의식",
	-- {npc:1514} Mokk the Savage
	["Hand in the fangs and stay: three waves of gorillas come, {npc:1514} last.\nCareful: three waves of gorillas come one after another with little rest between, then {npc:1514}. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy."] = "송곳니를 건네고 그 자리에 머무르십시오. 고릴라가 세 차례 몰려오고, 마지막에 {npc:1514}이(가) 나옵니다.\n주의: 고릴라 세 무리가 쉴 틈 없이 연달아 몰려온 뒤 {npc:1514}이(가) 나타납니다. 생명력과 마나를 가득 채우고 시작하고, 운바그와 근처에 머무르십시오. 일부 직업은 혼자 하기 어렵습니다. 친구와 함께하면 쉽습니다.",
	-- {npc:1449} Witch Doctor Unbagwa · {area:1742} Spirit Den
	["{npc:1449}, inside {area:1742}"] = "{npc:1449}, {area:1742} 안",

	-- Step 42: Booty Bay
	["Ride back down to town."] = "다시 마을로 내려가십시오.",
	-- {npc:2616} Privateer Groy
	["for {npc:2616} in Theramore: keep it, the Un'Goro guide lands there"] = "테라모어의 {npc:2616}에게: 간직하십시오. 운고로 가이드가 그곳에서 끝납니다",
	-- {npc:2498} Crank Fizzlebub · {zone:1441} Thousand Needles
	["{npc:2498}'s next Zanzil errand starts in {zone:1441}: skip it."] = "{npc:2498}의 다음 잔질 심부름은 {zone:1441}에서 시작합니다. 건너뛰세요.",
	["MacKinley's next task sends you after elite ogres: skip it."] = "맥킨리의 다음 임무는 정예 오우거를 잡으러 보냅니다. 건너뛰세요.",

	-- Step 44: Fin Fizracket
	-- {npc:2486} Fin Fizracket
	["{npc:2486}, by the inn"] = "",

	-- Step 46: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "정예 몹입니다. 파티를 권장하니 사람을 구하세요. {quest:8552}은(는) 2인 파티가 필요합니다. 혼자라면 건너뛰세요. 경로에서 경험치를 다시 채워 줍니다.",

	-- Step 50: Negolash's bait
	-- {npc:1494} Negolash
	["{npc:1494}'s bait"] = "",
	-- {npc:1494} Negolash · {quest:619} Enticing Negolash · {area:35} Booty Bay · {item:4595} Junglevine Wine · {npc:2832} Nixxrax Fillamug
	-- plural, as words: Barbecued Buzzard Wings = {item:4457} Barbecued Buzzard Wing
	["{npc:1494} comes only for his food: hand in {quest:619} at Captain Smotts' ruined lifeboat on the shore south-east of {area:35}, with 10 Barbecued Buzzard Wings and 5 {item:4595}, and he comes to the boat. {npc:2832}, the food and drink vendor at the inn, sells the wine. The wings are a cook's dish: if you don't cook, bring them from the Auction House."] = "",
	-- {item:4457} Barbecued Buzzard Wing
	["{item:4457}: in your bags already if you cook"] = "",
	-- {object:2289} Ruined Lifeboat · {npc:1494} Negolash
	["{object:2289}: the food goes in, {npc:1494} comes"] = "",

	-- Step 51: Facing Negolash
	-- {npc:1494} Negolash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:1494} (level 52 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["\"Sea Wolf\" MacKinley, if the Stranglethorn guide didn't give it"] = "\"바다늑대\" 맥킨리, 가시덤불 골짜기 가이드에서 받지 않았다면",
	-- ["Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep. Keep clear of the Helboars further south: they are level 52."] = "잿빛갈기멧돼지와 붉은바위 바실리스크가 요새 남서쪽 비탈에 함께 있습니다. 더 남쪽의 지옥멧돼지는 52레벨이니 피하십시오.",
	-- ["Back to {area:144}"] = "{area:144}(으)로 돌아가기",
	-- ["Boars and basilisks"] = "멧돼지와 바실리스크",
	-- ["Fly from {area:144} to {area:150}, take the boat to {area:442} and fly to {area:702}."] = "{area:144}에서 {area:150}(으)로 날아가, 배를 타고 {area:442}(으)로 간 다음 {area:702}(으)로 날아가십시오.",
	-- ["Fly from {area:348} to {area:42}."] = "{area:348}에서 {area:42}(으)로 날아가십시오.",
	-- ["Fly to {area:42}"] = "{area:42}(으)로 날아가세요",
	-- ["Hearth to {area:144}. The {zone:1427} guide starts at {area:1446}: from here, ride south into the {zone:1418}, west past the Horde town of {area:340} and up the trail into the gorge."] = "귀환석으로 {area:144}에 가십시오. {zone:1427} 가이드는 {area:1446}에서 시작합니다: 여기서 남쪽 {zone:1418}(으)로 가서, 서쪽으로 호드 마을 {area:340}을(를) 지나 오솔길을 따라 협곡으로 올라가십시오.",
	-- ["Hearth to {area:348}."] = "귀환석으로 {area:348}에 가십시오.",
	-- ["Hearthstone on cooldown? Ride back north-west."] = "귀환석이 재사용 대기 중이라면 북서쪽으로 돌아가십시오.",
	-- ["On the way back to {area:348}: the lost gryphon eggs lie in the hills just east of the aviary."] = "{area:348}(으)로 돌아가는 길에: 잃어버린 그리핀 알은 그리핀 둥지 바로 동쪽 언덕에 있습니다.",
	-- ["Portal to {zone:1438}"] = "{zone:1438}행 차원문",
	-- ["Ride back east to {area:1438} and fly to {area:144}."] = "동쪽 {area:1438}(으)로 돌아가 {area:144}(으)로 날아가십시오.",
	-- ["Ride back north to Ironband's camp."] = "북쪽 아이언밴드의 발굴현장으로 돌아가십시오.",
	-- ["Ride east along the south shore of the loch to Ironband's camp."] = "호수 남쪽 기슭을 따라 동쪽 아이언밴드의 발굴현장으로 가십시오.",
	-- ["Ride east through {zone:1430} into the {zone:1435} and south down the road into the {zone:1419}. The bloodmages' camp is the first stop beside the road."] = "동쪽으로 {zone:1430}을(를) 지나 {zone:1435}(으)로 간 다음, 길을 따라 남쪽 {zone:1419}(으)로 내려가십시오. 혈법사들의 야영지가 길가 첫 번째 장소입니다.",
	-- ["Ride on east along the road to the keep first: the {item:6091} expires an hour after {area:42}, and the bloodmages' beasts take longer than that."] = "먼저 길을 따라 동쪽 요새로 가십시오: {item:6091}은(는) {area:42}에서 받은 지 1시간 후에 사라지는데, 혈법사들의 야수 사냥은 그보다 오래 걸립니다.",
	-- ["Ride on east along the road to the keep first: the {item:6091} expires an hour after {area:42}."] = "먼저 길을 따라 동쪽 요새로 가십시오: {item:6091}은(는) {area:42}에서 받은 지 1시간 후에 사라집니다.",
	-- ["Ride south through the pass into the {area:3}' northern edge: the Stonevault troggs dig outside {area:1517} there. The carved urns and the magenta mushroom clusters sit in their caves and tunnels, outside the dungeon itself."] = "고개를 지나 남쪽 {area:3} 북쪽 끝으로 가십시오: 그곳 {area:1517} 밖에서 바위동굴 트로그가 땅을 파고 있습니다. 돌조각 단지와 자홍버섯은 던전 밖, 트로그의 동굴과 굴에 있습니다.",
	-- ["Ride south-east to the {area:355}, the stepped Vilebranch temple in the south of the {zone:1425}, and climb to the top. Qiaga and {npc:8636} (elite, 50) stand up there: touch the top and come straight back down.\nCareful: Elite trolls guard the top platform, including {npc:7996} and {npc:8636}, along with several Vilebranch Soothsayers. The soothsayers cast spells and are linked to the rest of the group."] = "남동쪽으로 {zone:1425} 남쪽에 있는 썩은가지부족의 계단식 신전 {area:355}(으)로 가서 꼭대기까지 올라가십시오. 퀴아가와 {npc:8636}(정예, 50)이(가) 그곳에 있습니다: 꼭대기에 닿으면 곧바로 내려오십시오.\n주의: {npc:7996}와(과) {npc:8636}을(를) 포함한 정예 트롤과 썩은가지부족 점술가 여럿이 꼭대기 단을 지킵니다. 점술가는 주문을 시전하며 무리의 나머지와 연결되어 있습니다.",
	-- ["Ride west: Starving Snickerfangs roam the dry hills just south of the bloodmages' camp; Scorpok Stingers (level 50) scuttle across the middle of the north. {npc:5982} vultures circle over all of it. Pull one at a time."] = "서쪽으로 가십시오: 굶주린 칼송곳니하이에나가 혈법사 야영지 바로 남쪽의 메마른 언덕을 돌아다니고, 스콜포크 독침전갈(50레벨)이 북쪽 한가운데를 기어다닙니다. {npc:5982} 독수리가 그 위를 맴돕니다. 하나씩 끌어내십시오.",
	-- ["Scorpoks and snickerfangs"] = "스콜포크와 칼송곳니하이에나",
	-- ["Step through the portal into {zone:1457}. The Temple of the Moon is in the south of the city."] = "차원문을 지나 {zone:1457}(으)로 들어가십시오. 달의 신전은 도시 남쪽에 있습니다.",
	-- ["Temple of the Moon"] = "달의 신전",
	-- ["The Vilebranch Soothsayers (46-47) walk the ground around the foot of the {area:355}: their totems are for Maret Firetend. Careful: {npc:7996} and {npc:8636} (50, elites) stand on the altar's south-east side: take the Soothsayers on its west side, away from them, and stay off the altar."] = "썩은가지부족 예언자(46-47)는 {area:355} 기슭 주변을 돌아다닙니다. 이들의 토템은 마렛 파이어텐드에게 가져갑니다. 주의: {npc:7996}와(과) {npc:8636}(50, 정예)이(가) 제단 남동쪽에 서 있습니다. 이들을 피해 제단 서쪽의 예언자를 잡고, 제단 위로는 올라가지 마십시오.",
	-- ["The bloodmages"] = "혈법사",
	-- ["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "혈법사들의 두 번째 단계는 같은 재료에 경험치 없이 강화 아이템만 줍니다: 건너뛰십시오.",
	-- ["The charts and orders lie in the pirate camp on the {area:43}, just south of {area:35}; its Swashbucklers walk the shore. The Warlocks and Swashbucklers (41-43) are under you now."] = "해도와 명령서는 {area:35} 바로 남쪽 {area:43}의 해적 야영지에 있습니다. 해적 검객들이 해안을 돌아다닙니다. 흑마법사와 검객(41-43)은 이제 레벨이 낮습니다.",
	-- ["The druid trainers stand in the Enclave; {zone:1455} has none"] = "드루이드 상급자는 세나리온 자치령에 있습니다. {zone:1455}에는 없습니다",
	-- ["The {area:1517} dig"] = "{area:1517} 발굴지",
	-- ["for {quest:2990} at {area:1438}, later"] = "나중에 {area:1438}의 {quest:2990}에게",
	-- ["the book on her table"] = "그녀의 탁자 위 책",
	-- ["the soil comes from {zone:1449}, later"] = "흙은 나중에 {zone:1449}에서 구합니다",
	-- ["{area:1438} flight master"] = "{area:1438} 비행 조련사",
	-- ["{area:144} flight master"] = "{area:144} 비행 조련사",
	-- ["{npc:2487}, top floor, if the Stranglethorn guide didn't give it"] = "{npc:2487}, 꼭대기 층, 가시덤불 골짜기 가이드에서 받지 않았다면",
	-- ["{npc:2494}, if the Stranglethorn guide didn't give it"] = "{npc:2494}, 가시덤불 골짜기 가이드에서 받지 않았다면",
	-- ["{npc:2498}, inside, if the Stranglethorn guide didn't give it"] = "{npc:2498}, 안쪽, 가시덤불 골짜기 가이드에서 받지 않았다면",
	-- ["{npc:2535} and {npc:2536}"] = "{npc:2535}와(과) {npc:2536}",
	-- ["{npc:3516}, at the top of the tree"] = "{npc:3516}, 나무 꼭대기",
	-- ["{npc:5385}, upstairs"] = "{npc:5385}, 위층",
	-- ["{npc:7505}: keep the five, their beasts (48-53) wait for the level-52 {zone:1419} stop"] = "{npc:7505}: 5개 퀘스트는 보관하십시오. 야수(48-53)는 레벨 52 {zone:1419} 단계에서 처리합니다",
	-- ["{npc:7740}, beside her"] = "{npc:7740}, 그녀의 옆",
	-- ["{npc:7744}: the last guide binds here, so this usually ticks at once"] = "{npc:7744}: 이전 가이드에서 이곳에 귀환 지점을 정하므로 보통 바로 완료됩니다",
	-- ["{npc:7907}'s next errand goes to {zone:1446}: skip it."] = "{npc:7907}의 다음 심부름은 {zone:1446}(으)로 갑니다: 건너뛰십시오.",
	-- ["{npc:7916}'s Wildkin Feathers lie on the ground across the {zone:1425}, south and east of {area:348}, where the owlbeasts roam: pick them up as you ride between the altar and {area:351}."] = "{npc:7916}의 숲올빼미 깃털은 {zone:1425} 곳곳, 올빼미야수가 돌아다니는 {area:348} 남쪽과 동쪽 땅 위에 있습니다. 제단과 {area:351} 사이를 오가며 주우십시오.",
	-- ["{npc:7916}: keep it, the feathers come at the end of the {zone:1428} guide"] = "{npc:7916}: 간직하십시오. 깃털은 {zone:1428} 가이드 끝에서 구합니다",
	-- ["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "{npc:8022}의 다음 임무인 {item:9471}은(는) {area:978} 퀘스트입니다: 건너뛰십시오.",
	-- ["{quest:2990}, at the top of the keep"] = "{quest:2990}, 요새 꼭대기",
}
