-- Korean (koKR): the guide forever/alliance/07-thousand-needles (forever/alliance/07-thousand-needles.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 2: Darkshire
	-- {npc:6790} Innkeeper Trelayne
	["{npc:6790}, Scarlet Raven Tavern"] = "{npc:6790}, 여관",
	-- {npc:840} Watcher Backus · {area:42} Darkshire
	["{npc:840}, at the north entrance of town; walks around {area:42}: look inside the circle on the map"] = "{npc:840}, 마을 북쪽 입구. {area:42}을(를) 돌아다닙니다. 지도의 원 안을 살펴보십시오",

	-- Step 3: Commander Althea Ebonlocke
	-- {quest:57} The Night Watch · {zone:1431} Duskwood
	["{quest:57}'s skeletons, from your last {zone:1431} visit: Commander Althea is in the town hall."] = "{quest:57}의 해골, 지난번 {zone:1431} 방문 때 모은 것: 알테아 사령관은 시청에 있습니다.",

	-- Step 4: Commander Althea Ebonlocke
	-- {quest:57} The Night Watch
	["once {quest:57}'s skeletons are handed in"] = "{quest:57}의 해골을 제출한 뒤",

	-- Step 5: Commander Althea Ebonlocke
	-- {quest:58} The Night Watch · {zone:1431} Duskwood
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader
	["{quest:58}'s Plague Spreaders, from your last {zone:1431} visit: Commander Althea is in the town hall."] = "",

	-- Step 6: Councilman Millstipe
	-- {quest:377} Crime and Punishment · {area:717} Stockade · {npc:270} Councilman Millstipe
	["{quest:377}, from your {area:717} run: {npc:270} is in the town hall, beside Commander Althea."] = "{area:717} 공략에서 얻은 {quest:377}: {npc:270}은(는) 마을 회관 안, 사령관 알테아 옆에 있습니다.",

	-- Step 7: Calor
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "경로의 이전 방문 때 이것을 놓쳤습니다. 지금 이것부터 합니다. 금방 끝나며 뒤에 이어지는 퀘스트를 열어 줍니다.",
	-- {npc:663} Calor
	["{npc:663}, by the town hall"] = "{npc:663}, 마을 회관 옆",

	-- Step 8: Nightbane Shadow Weavers
	-- plural, as words: Nightbane Shadow Weavers = {npc:533} Nightbane Shadow Weaver
	["Nightbane Shadow Weavers"] = "{npc:533}",
	-- {area:42} Darkshire
	["The worgen hold the woods of Brightwood, west of {area:42} and north of the road. Pull them one at a time."] = "늑대인간이 {area:42} 서쪽, 길 북쪽의 밝은나무 숲을 차지하고 있습니다. 하나씩 끌어오세요.",

	-- Step 10: Nightbane Dark Runners
	-- plural, as words: Nightbane Dark Runners = {npc:205} Nightbane Dark Runner
	["Nightbane Dark Runners"] = "{npc:205}",
	-- {area:42} Darkshire
	["The Dark Runners prowl the woods south of the road, west of {area:42}."] = "암흑길잡이는 {area:42} 서쪽, 길 남쪽 숲을 어슬렁거립니다.",

	-- Step 12: The Insane Ghoul
	-- {npc:511} Insane Ghoul
	["The {npc:511}"] = "{npc:511}",
	-- {npc:511} Insane Ghoul · {area:121} Tranquil Gardens Cemetery · {area:42} Darkshire · {npc:663} Calor
	-- plural, as words: Nightbane Vile Fangs = {npc:206} Nightbane Vile Fang
	["The {npc:511} hides in the small crypt by the {area:121}, south of {area:42}. {npc:663}'s Nightbane Vile Fangs and Tainted Ones (level 29-31) roam the woods around it: they come at the end of this guide, a level later."] = "{npc:511}은(는) {area:42} 남쪽, {area:121} 옆의 작은 납골당에 숨어 있습니다. {npc:663}의 파멸의어둠일족 송곳니투사와 오염된 자(29-31레벨)는 그 주변 숲을 돌아다닙니다. 이들은 한 레벨 뒤, 이 가이드 끝에서 처리합니다.",
	-- {item:1946} Mary's Looking Glass
	["{item:1946}; inside"] = "{item:1946}; 내부",

	-- Step 13: Darkshire
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}, inside"] = "{npc:276}, 내부",

	-- Step 14: Vul'Gol Ogre Mound: kill these as you meet them
	-- {area:93} Vul'Gol Ogre Mound
	["{area:93}: kill these as you meet them"] = "{area:93}: 만나는 대로 처치하세요",
	-- {area:42} Darkshire · {object:119} Abercrombie's Crate · {npc:300} Zzarc' Vul
	["Head south-west from {area:42} to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it. {npc:300} is inside the ogre mound's cave: go in by the cave mouth on the mound's west side."] = "{area:42}에서 남서쪽 오우거 소굴로 가세요. {object:119}은(는) 입구의 야영지에 있으며 망치주먹 오우거가 지킵니다. {npc:300}은(는) 오우거 소굴의 동굴 안에 있습니다. 소굴 서쪽의 동굴 입구로 들어가세요.",
	-- {npc:272273} Lost Watcher · {quest:96138} Merrick's Bow
	["Only if a {npc:272273} dropped {quest:96138}: right-click it"] = "{npc:272273}이(가) {quest:96138}을(를) 떨어뜨렸을 때만: 오른쪽 클릭하세요",
	["Below ground"] = "지하",

	-- Step 15: Defias Strongbox
	-- {zone:1431} Duskwood · {area:94} Raven Hill · {zone:1436} Westfall
	["The Defias camp lies in the south-west of {zone:1431}, south of {area:94} near the {zone:1436} border. The strongbox stands among the tents."] = "데피아즈단 야영지는 {zone:1431} 남서쪽, {area:94} 남쪽의 {zone:1436} 경계 근처에 있습니다. 금고는 천막들 사이에 있습니다.",
	-- {item:5947} Defias Docket
	["{item:5947}; inside"] = "{item:5947}; 내부",
	-- {npc:272284} Lost Defender · {quest:79363} Silvia's Sword
	["Only if a {npc:272284} dropped {quest:79363}: right-click it"] = "",

	-- Step 17: Raven Hill Cemetery: kill these as you meet them
	-- {area:492} Raven Hill Cemetery
	["{area:492}: kill these as you meet them"] = "{area:492}: 만나는 대로 처치하세요",
	-- {area:492} Raven Hill Cemetery · {npc:522} Mor'Ladim · {npc:771} Commander Felstrom
	-- plural, as words: Plague Spreaders = {npc:604} Plague Spreader · Skeletal Warders = {npc:785} Skeletal Warder
	["The Plague Spreaders walk the northern half of the {area:492}. Work the Skeletal Warders, Raiders and Healers on the northern graves and crypt edge, well north of {npc:522}'s (35, elite) southern patrol loop and away from {npc:771} (32, rare).\nCareful: The skeletons in the catacombs are packed close together, so pull them one at a time on the northern edge."] = "",
	-- {npc:785} Skeletal Warder · {npc:522} Mor'Ladim
	["{npc:785} (northern graves, away from {npc:522})"] = "",
	-- {npc:1110} Skeletal Raider
	["{npc:1110} (northern graves)"] = "",
	-- {npc:787} Skeletal Healer
	["{npc:787} (northern graves)"] = "",
	-- {npc:272291} Lost Knight · {quest:79362} Grant's Shield
	["Only if a {npc:272291} dropped {quest:79362}: right-click it"] = "",
	-- {item:281146} Grant's Mace
	["{item:281146}, from the skeletons"] = "",

	-- Step 18: The Weathered Grave
	-- {npc:311} Sven Yorgen · {npc:268} Sirra Von'Indi · {area:42} Darkshire
	["The grave stands among the skeletons at the cemetery's north-west corner, on the way to {npc:311}. Its quest and the next are talk-only, to {npc:268} and Commander Althea in {area:42}: level 35 quests, but no fight."] = "무덤은 {npc:311}에게 가는 길, 묘지 북서쪽 구석의 해골들 사이에 있습니다. 이 퀘스트와 다음 퀘스트는 {area:42}의 {npc:268}와(과) 사령관 알테아에게 대화만 하면 됩니다. 35레벨 퀘스트지만 전투가 없습니다.",

	-- Step 19: Sven Yorgen's Camp
	-- {npc:311} Sven Yorgen
	["{npc:311}'s Camp"] = "{npc:311}의 야영지",
	-- {npc:1212} Bishop Farthing · {zone:1453} Stormwind
	["For {npc:1212} in {zone:1453}, in the next guide"] = "다음 가이드에서 {zone:1453}의 {npc:1212}에게",

	-- Step 20: Back to Darkshire
	-- {area:42} Darkshire
	["Back to {area:42}"] = "{area:42}(으)로 돌아가기",
	-- {area:42} Darkshire · {npc:311} Sven Yorgen · {zone:1431} Duskwood
	["Hearth back to {area:42} (bound at the start of this guide): {npc:311}'s camp is at the far west of {zone:1431}."] = "귀환석으로 {area:42}(으)로 돌아가세요(이 가이드 시작 시 설정). {npc:311}의 야영지는 {zone:1431} 서쪽 끝에 있습니다.",
	-- {npc:263} Lord Ello Ebonlocke
	["{npc:263}, in the town hall"] = "{npc:263}, 마을 회관 안",
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, in the house behind the town hall"] = "{npc:268}, 마을 회관 뒤 집",
	["Wait a moment, then speak with her again"] = "잠시 기다렸다가 그녀와 다시 대화하세요",
	-- {npc:840} Watcher Backus · {area:42} Darkshire
	["{npc:840} walks around {area:42}: look inside the circle on the map"] = "{npc:840}은(는) {area:42}을(를) 배회합니다. 지도 원 안을 살펴보세요.",
	-- {npc:482} Elling Trias · {zone:1453} Stormwind
	["For {npc:482} in {zone:1453}, in the next guide"] = "다음 가이드에서 {zone:1453}의 {npc:482}에게",

	-- Step 21: Nightbane Vile Fangs and Tainted Ones
	-- plural, as words: Nightbane Vile Fangs = {npc:206} Nightbane Vile Fang
	["Nightbane Vile Fangs and Tainted Ones"] = "파멸의어둠일족 송곳니투사와 오염된 자",
	-- {area:42} Darkshire · {area:121} Tranquil Gardens Cemetery · {spell:8282} Curse of Blood
	["The strongest worgen roam the woods south of {area:42}, west and south of the {area:121}.\nCareful: {spell:8282} lasts 10 minutes and adds 13 to each hit of physical damage you take.\nCareful: Some worgen outside the cave stand in groups, including one camp of four. To avoid adds, pull them one at a time from the raised ground next to the cave entrance.\nCareful: Gutspill, a level 32 abomination, walks these woods: let it pass."] = "가장 강한 늑대인간은 {area:42} 남쪽, {area:121} 서쪽과 남쪽 숲을 돌아다닙니다.\n주의: {spell:8282}은(는) 10분간 지속되며, 받는 물리 피해가 타격마다 13 증가합니다.\n주의: 동굴 밖의 일부 늑대인간은 무리 지어 있으며, 4마리가 모인 곳도 있습니다. 추가로 끌려오지 않도록 동굴 입구 옆 높은 지대에서 하나씩 끌어오세요.\n주의: 32레벨 누더기골렘 거트스필이 이 숲을 돌아다닙니다. 지나가게 두세요.",

	-- Step 22: Calor and Jonathan Carevin
	-- {npc:663} Calor · {npc:661} Jonathan Carevin
	["{npc:663} and {npc:661}"] = "{npc:663}와(과) {npc:661}",
	-- {npc:661} Jonathan Carevin · {npc:633} Elaine Carevin
	["{npc:661}, by {npc:633}'s house; inside"] = "{npc:661}, {npc:633}의 집, 안",

	-- Step 23: Viktori Prism'Antras
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}'s house stands at the east end of town, on the way to the flight master."] = "{npc:276}의 집은 비행 조련사로 가는 길, 마을 동쪽 끝에 있습니다.",
	["Inside"] = "내부",

	-- Step 24: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}(으)로 비행",
	-- {area:42} Darkshire
	["{area:42} flight master"] = "{area:42} 비행 조련사",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to Menethil"] = "메네실로 돌아가기",
	-- ["Bluegill Raiders"] = "{npc:1418}",
	-- ["Dragonmaw camp"] = "용아귀부족 야영지",
	-- ["Dragonmaw catapult"] = "용아귀부족 투석기",
	-- ["Follow the canyons east to the salt flats. The goblins and gnomes of the {area:2240} are neutral and give quests to both factions."] = "협곡을 따라 동쪽의 소금 평원으로 가세요. {area:2240}의 고블린과 노움은 중립이며 양 진영 모두에게 퀘스트를 줍니다.",
	-- ["Follow the coast north to the wrecked ship. Cursed Sailors walk the beach, Cursed Marines the deck; {npc:1159} stands on the beach by the bow. Giant Wetlands Crocolisks lurk on the coast just north of it."] = "해안을 따라 북쪽의 난파선으로 가세요. {npc:1157}은(는) 해변을, {npc:1158}은(는) 갑판을 걸어다니고, {npc:1159}은(는) 뱃머리 옆 해변에 서 있습니다. {npc:2089}은(는) 그 바로 북쪽 해안에 숨어 있습니다.",
	-- ["Follow the coast north-east past the wreck: the Bluegill Raiders hold the marsh beyond the Giant Crocolisks."] = "난파선을 지나 해안을 따라 북동쪽으로 가세요. {npc:1418}은(는) 거대한 습지악어 너머 습지를 차지하고 있습니다.",
	-- ["Follow the road east to the excavation site."] = "길을 따라 동쪽의 발굴 현장으로 가세요.",
	-- ["For the Dragonmaw catapult, on the {zone:1437} loop of the next guide"] = "용아귀부족 투석기는 다음 가이드의 {zone:1437} 순환에서",
	-- ["For {npc:1284} in {zone:1453}, in the next guide"] = "다음 가이드에서 {zone:1453}의 {npc:1284}에게",
	-- ["For {npc:4048} in {zone:1444}, much later"] = "한참 뒤에 {zone:1444}의 {npc:4048}에게",
	-- ["For {quest:5762} in Stranglethorn, later"] = "나중에 가시덤불 골짜기에서 {quest:5762}에게",
	-- ["From Theramore follow the road west out of Dustwallow into the {zone:1413} and south along it; give {area:378} a wide berth. {area:485} at the {zone:1413}' south end takes you down into {zone:1441}. The journal lies at the foot of the lift."] = "테라모어에서 길을 따라 서쪽으로 먼지진흙 습지대를 빠져나와 {zone:1413}에 들어간 뒤, 길을 따라 남쪽으로 가세요. {area:378}은(는) 멀리 돌아가세요. {zone:1413} 남쪽 끝의 {area:485}을(를) 타면 {zone:1441}(으)로 내려갑니다. 일지는 승강장 아래에 있습니다.",
	-- ["From {npc:352} in {zone:1453}"] = "{zone:1453}의 {npc:352}에게서",
	-- ["Head south-west from {area:42} to the ogre mound. {object:119} sits in the camp at its entrance; Splinter Fist ogres guard it."] = "{area:42}에서 남서쪽 오우거 소굴로 가세요. {object:119}은(는) 입구의 야영지에 있으며 망치주먹 오우거가 지킵니다.",
	-- ["Her house stands on the hill south-east of {area:42}."] = "그녀의 집은 {area:42} 남동쪽 언덕 위에 있습니다.",
	-- ["Nightbane Shadow Weavers"] = "{npc:533}",
	-- ["Nightbane Vile Fangs and the {npc:511}"] = "{npc:206}와(과) {npc:511}",
	-- ["No {item:4371} for {quest:174}? {npc:3133} sells it in the house beside {npc:276}, in limited stock; {npc:1448} in {area:150} sells it too."] = "{quest:174}에 쓸 {item:4371}이(가) 없나요? {npc:276} 옆집의 {npc:3133}이(가) 한정 수량으로 팔고, {area:150}의 {npc:1448}도 팝니다.",
	-- ["On the road south through the {zone:1413}, {npc:6244} camps east of the road, north-east of {area:378}; come in from the east and keep clear of the Horde guards."] = "{zone:1413}을(를) 지나 남쪽으로 가는 길에서, {npc:6244}은(는) 길 동쪽, {area:378} 북동쪽에 진을 치고 있습니다. 동쪽에서 접근하고 호드 경비병을 피하세요.",
	-- ["Plague Spreaders"] = "{npc:604}",
	-- ["Ride back west along the road to {area:150}."] = "길을 따라 서쪽으로 {area:150}까지 돌아가세요.",
	-- ["Ride east again to the Dragonmaw camp. The four sets of Attack Plans lie in the {area:1036}; {npc:2091}, an elite, stands in the camp too."] = "다시 동쪽의 용아귀부족 야영지로 가세요. 공격 계획서 네 묶음은 {area:1036}에 있습니다. 정예인 {npc:2091}도 야영지에 서 있습니다.",
	-- ["Ride east again; the catapult stands at the Dragonmaw camp south of the road."] = "다시 동쪽으로 가세요. 투석기는 길 남쪽의 용아귀부족 야영지에 있습니다.",
	-- ["Ride east to the ogre mound. {item:1349} sits in the camp at its entrance; Splinter Fist ogres guard it."] = "동쪽의 오우거 소굴로 가세요. {item:1349}은(는) 입구의 야영지에 있으며 망치주먹 오우거가 지킵니다.",
	-- ["Ride west along the road; the hermit's shack stands north-east of the {area:492}."] = "길을 따라 서쪽으로 가세요. 은둔자의 오두막은 {area:492} 북동쪽에 있습니다.",
	-- ["Skeletal Raiders, Healers and Warders hold the west part of the cemetery, just east of {npc:311}'s camp."] = "{npc:1110}, 해골 치료사, 해골 문지기가 {npc:311}의 야영지 바로 동쪽, 묘지 서쪽 구역을 차지하고 있습니다.",
	-- ["Take the boat from Menethil's pier to {area:513} in {zone:1445}."] = "메네실 부두에서 배를 타고 {zone:1445}의 {area:513}(으)로 가세요.",
	-- ["The Defias camp lies in the south-west of {area:10}, south of {area:94} near the {zone:1436} border. The strongbox stands among the tents."] = "데피아즈단 야영지는 {area:10} 남서쪽, {area:94} 남쪽의 {zone:1436} 경계 근처에 있습니다. 금고는 천막들 사이에 있습니다.",
	-- ["The Dragonmaw orcs camp east of the excavation site. Raiders and Swamprunners carry the war banners."] = "용아귀부족 오크는 발굴 현장 동쪽에 진을 치고 있습니다. 약탈자와 늪길잡이가 전투 깃발을 가지고 있습니다.",
	-- ["The Plague Spreaders walk the northern half of the {area:492}. {npc:522}, an elite, wanders the graves: keep away from him."] = "{npc:604}은(는) {area:492} 북쪽 절반을 걸어다닙니다. 정예인 {npc:522}이(가) 무덤 사이를 배회하니 가까이 가지 마세요.",
	-- ["The Plague Spreaders walk the northern half of the {area:492}. {npc:522}, an elite, wanders the graves: keep away from him.\nSkeletal Raiders, Healers and Warders hold the west part of the cemetery, just east of {npc:311}'s camp.\nCareful: The skeletons in the catacombs are packed close together, so you can easily pull extra mobs."] = "역병 전파자가 {area:492} 북반부를 돌아다닙니다. 정예 {npc:522}이(가) 묘지를 배회하니 멀리하세요.\n해골 약탈자, 치유자, 수호자가 {npc:311} 야영지 바로 동쪽 묘지 서쪽을 지킵니다.\n주의: 지하 묘지의 해골들이 바글거려 쉽게 추가 몹을 끌어올 수 있습니다.",
	-- ["The captain walks the deck of the wrecked ship; his strongbox sits in the hold."] = "선장은 난파선 갑판을 걸어다니고, 그의 금고는 선창에 있습니다.",
	-- ["The dig and {npc:1353}"] = "발굴지와 {npc:1353}",
	-- ["The next step, Defeat Nek'rosh, pits you against an elite chieftain: skip it."] = "다음 단계인 네크로쉬 처치는 정예 족장과 싸워야 합니다. 건너뛰세요.",
	-- ["The relics lie in the dig itself. {npc:1353}, a big Razormaw, prowls the raptor valley just west of it."] = "유물은 발굴지 안에 있습니다. 커다란 무쇠턱 랩터인 {npc:1353}은(는) 그 바로 서쪽의 랩터 계곡을 어슬렁거립니다.",
	-- ["The salt flats"] = "소금 평원",
	-- ["The strongest worgen roam the woods south of {area:42}, west and south of the {area:121}. The {npc:511} hides in the small crypt by the cemetery."] = "가장 강한 늑대인간은 {area:42} 남쪽, {area:121}의 서쪽과 남쪽 숲을 돌아다닙니다. {npc:511}은(는) 묘지 옆 작은 납골당에 숨어 있습니다.",
	-- ["The wreck of the Third Fleet"] = "제3함대 난파선",
	-- ["To Theramore"] = "테라모어로",
	-- ["{area:492}, west"] = "{area:492}, 서쪽",
	-- ["{item:2594}, from {npc:1464}"] = "{item:2594}, {npc:1464}에게서",
	-- ["{item:2661}: the {object:331}"] = "{item:2661}: {object:331}",
	-- ["{item:4371}, from {npc:3133}, if you have none"] = "{item:4371}, 없다면 {npc:3133}에게서",
	-- ["{npc:1078} and Whelgar"] = "{npc:1078}와(과) 웰가르",
	-- ["{npc:1217}, upstairs in the inn"] = "{npc:1217}, 여관 위층",
	-- ["{npc:1239}, in the inn"] = "{npc:1239}, 여관 안",
	-- ["{npc:2104}, by the keep"] = "{npc:2104}, 성채 옆",
	-- ["{npc:2104}, in {area:2103}"] = "{area:2103}의 {npc:2104}",
	-- ["{npc:267}, in the town hall"] = "{npc:267}, 마을 회관 안",
	-- ["{npc:4454}: for Martek in the {zone:1418}, later"] = "{npc:4454}: 나중에 {zone:1418}의 마르텍에게",
	-- ["{npc:663}, by the town hall"] = "{npc:663}, 마을 회관 옆",
	-- ["{object:19868} lies all over the flats. Scorpid Reavers, Sparkleshell Tortoises and Saltstone Basilisks roam the north half, Crystalhides, Scorpid Terrors and Snappers the middle, and the Gazers (34-35, five levels above you: one at a time) the far south. Vultures circle over all of it."] = "{object:19868}은(는) 평원 곳곳에 흩어져 있습니다. {npc:4140}, {npc:4142}, {npc:4147}은(는) 북쪽 절반을, 소금바위 수정바실리스크, {npc:4139}, 무쇠턱 소금껍질거북은 가운데를, 소금바위 큰눈바실리스크(34-35, 당신보다 5레벨 높음: 하나씩)는 맨 남쪽을 돌아다닙니다. 독수리는 그 모든 곳 위를 맴돕니다.",
	-- ["{quest:1738}: in {zone:1440}, on the way to {zone:1443}"] = "{quest:1738}: {zone:1443}(으)로 가는 길에 {zone:1440}에서",
	-- ["{quest:65602}: the incubus, beside the succubus; the {item:190309} is near the {quest:1738}"] = "{quest:65602}: 서큐버스 옆의 인큐버스. {item:190309}은(는) {quest:1738} 근처에 있습니다",
	-- ["{quest:98221}: {quest:465} comes after it on Forever"] = "{quest:98221}: Forever에서는 {quest:465}이(가) 그 뒤에 이어집니다",
}
