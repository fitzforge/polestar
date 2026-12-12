-- Korean (koKR): the guide forever/horde/tauren/01-mulgore (forever/horde/tauren/01-mulgore.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Camp Narache
	-- {area:221} Camp Narache · {npc:2980} Grull Hawkwind
	["You start on the mesa of {area:221}. {npc:2980} and the chief stand by the big tent in the middle."] = "{area:221}의 고원에서 시작합니다. {npc:2980}와(과) 족장은 한가운데 큰 천막 옆에 서 있습니다.",
	-- {npc:2981} Chief Hawkwind
	["{npc:2981}, inside"] = "{npc:2981}, 내부",

	-- Step 2: Greatmother Hawkwind
	-- {npc:2991} Greatmother Hawkwind · {object:2907} Water Pitcher
	["{npc:2991} sits by the tent on the camp's eastern edge; the {object:2907} stands next to her."] = "{npc:2991}은(는) 야영지 동쪽 가장자리 천막 옆에 앉아 있으며, {object:2907}은(는) 그 옆에 있습니다.",

	-- Step 3: Camp Narache: kill these as you meet them
	-- {area:221} Camp Narache
	["{area:221}: kill these as you meet them"] = "{area:221}: 만나는 대로 처치하세요",
	-- {npc:2980} Grull Hawkwind
	["Plainstriders roam the mesa all around the camp: take their meat and feathers on the way back to {npc:2980}."] = "",

	-- Step 4: Grull Hawkwind
	-- {npc:3059} Harutt Thunderhorn
	["{npc:3059}, the warrior trainer; inside"] = "전사 상급자 {npc:3059}, 안",
	-- {npc:3061} Lanka Farshot
	["{npc:3061}, the hunter trainer"] = "사냥꾼 상급자 {npc:3061}",
	-- {npc:3062} Meela Dawnstrider
	["{npc:3062}, the shaman trainer in camp"] = "야영지의 주술사 상급자 {npc:3062}",
	-- {npc:3060} Gart Mistrunner
	["{npc:3060}, the druid trainer beside him"] = "그 옆의 드루이드 상급자 {npc:3060}",
	["Inside"] = "내부",

	-- Step 5: The Hunt Continues
	-- {npc:6775} Antur Fallow
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, then hunt the cougars south through the hills towards the Seer's tent at their foot."] = "{npc:6775}은(는) 야영지 서쪽 끝, 산지퓨마가 돌아다니는 언덕의 북서쪽 모퉁이에 서 있습니다. 그의 퀘스트를 받은 다음, 언덕을 지나 남쪽으로, 기슭에 있는 예언자의 천막 쪽으로 퓨마를 사냥하며 가세요.",

	-- Step 6: Seer Graytongue
	["The Seer's tent stands at the foot of the cougars' hills."] = "예언자 그레이텅의 천막은 퓨마가 사는 언덕 기슭에 있습니다.",

	-- Step 7: The shrine of An'she and Mu'sha
	["The shrine of An'she and Mu'sha"] = "안셰와 무샤의 제단",
	-- {object:660739} Ritual Fire (no name in this language: may be words)
	["The incense burns out in ten minutes: run straight east along the southern hills to the {object:660739}."] = "향은 10분 안에 다 탑니다. 남쪽 언덕을 따라 곧장 동쪽의 {object:660739}(으)로 달려가세요.",

	-- Step 8: Grull Hawkwind
	-- {area:221} Camp Narache
	["Back north-west up to {area:221}."] = "북서쪽으로 올라가 {area:221}(으)로 돌아가세요.",
	-- {npc:3209} Brave Windfeather · {npc:2980} Grull Hawkwind · {area:221} Camp Narache
	["{npc:3209}, next to {npc:2980}; walks around {area:221}: look inside the circle on the map"] = "",

	-- Step 9: Red Cloud Mesa: kill these as you meet them
	-- {area:220} Red Cloud Mesa
	["{area:220}: kill these as you meet them"] = "{area:220}: 만나는 대로 처치하세요",
	-- {npc:8554} Chief Sharptusk Thornmantle · {object:3076} Dirt-stained Map
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {object:3076} lies on the ground in the camp."] = "전투멧돼지는 제단 북쪽에서 풀을 뜯고, 뾰족털 가시멧돼지는 북동쪽 협곡을 차지하고 있습니다. {npc:8554}은(는) 협곡 동쪽 끝에 서 있고, {object:3076}은(는) 야영지 바닥에 있습니다.",
	["Below ground"] = "지하",

	-- Step 10: Deathskip to Red Cloud Mesa
	-- {area:220} Red Cloud Mesa
	["Deathskip to {area:220}"] = "",
	-- {npc:2954} Bristleback Battleboar · {npc:6491} Spirit Healer
	["Die to the mobs at 63.7,78.4 ({npc:2954}): a death there sends you to this graveyard. Release your spirit and take the {npc:6491}'s resurrection."] = "",

	-- Step 11: Camp Narache
	["Back west to the camp."] = "서쪽의 야영지로 돌아가세요.",
	-- {npc:3209} Brave Windfeather · {area:221} Camp Narache
	["{npc:3209} walks around {area:221}: look inside the circle on the map"] = "",

	-- Step 12: Seer Ravenfeather
	-- {npc:5888} Seer Ravenfeather · {area:221} Camp Narache · {quest:1519} Call of Earth
	["{npc:5888} stands in {area:221}. {quest:1519} needs level 4, which you reach with the turn-ins here."] = "{npc:5888}은(는) {area:221}에 서 있습니다. {quest:1519}에는 4레벨이 필요하며, 여기서 퀘스트를 제출하면 도달합니다.",

	-- Step 13: Ritual Salve
	-- {area:358} Brambleblade Ravine
	-- plural, as words: Bristleback Shamans = {npc:2953} Bristleback Shaman
	["Back east to {area:358}: the Bristleback Shamans stand among the quilboar there."] = "동쪽의 {area:358}(으)로 돌아가세요. 뾰족털일족 주술사는 그곳 가시멧돼지 사이에 있습니다.",

	-- Step 14: Call of Earth
	-- {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["Only the {item:6635} shows the {npc:5891}, on the mesa east of the camp."] = "",
	-- {npc:5888} Seer Ravenfeather · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5888}: {npc:5873} and your {item:5175}"] = "{npc:5888}: {npc:5873}, {item:5175}",

	-- Step 15: Kaga Wildhoof
	-- {npc:265810} Kaga Wildhoof · {area:222} Bloodhoof Village · {area:220} Red Cloud Mesa · {spell:1229451} Boosted Rest · {zone:1456} Thunder Bluff · {zone:1413} Barrens
	-- was: ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "길을 따라 {area:220}에서 북쪽으로 나가십시오. {npc:265810}이(가) {area:222} 바로 남쪽 길에서 기다립니다. {spell:1229451}을(를) 얻을 때까지 그녀의 모닥불 옆에서 /sit 하십시오. 전문 기술을 배웠다면 카가도 해당 야영 101을 주며, 그 상급자가 받습니다: 블러드후프 마을, {zone:1456} 정거장, 또는 기계공학은 {zone:1413} 서부에서."
	["{npc:265810} waits on the road just south of {area:222}, north out of {area:220}, and sitting by her campfire gives {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "",
	-- {spell:1229451} Boosted Rest
	["/sit by Kaga's campfire until you get {spell:1229451}"] = "{spell:1229451}을(를) 얻을 때까지 카가의 모닥불 옆에서 /앉기",

	-- Step 16: Camping 101: Skinning
	-- {npc:6290} Yonn Deepcut · {skill:393} Skinning
	["{npc:6290} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} 숙련도가 20이 되면 {npc:6290}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:6290} Yonn Deepcut
	["{npc:265810}: for {npc:6290}"] = "{npc:265810}: {npc:6290}에게",

	-- Step 17: Camping 101: Leatherworking
	-- {npc:3069} Chaw Stronghide · {skill:165} Leatherworking
	["{npc:3069} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} 숙련도가 20이 되면 {npc:3069}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:3069} Chaw Stronghide
	["{npc:265810}: for {npc:3069}"] = "{npc:265810}: {npc:3069}에게",

	-- Step 18: Camping 101: First Aid
	-- {npc:5939} Vira Younghoof · {skill:129} First Aid
	["{npc:5939} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} 숙련도가 20이 되면 {npc:5939}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:5939} Vira Younghoof
	["{npc:265810}: for {npc:5939}"] = "{npc:265810}: {npc:5939}에게",

	-- Step 19: Camping 101: Fishing
	-- {npc:5938} Uthan Stillwater · {skill:356} Fishing
	["{npc:5938} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} 숙련도가 20이 되면 {npc:5938}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:5938} Uthan Stillwater
	["{npc:265810}: for {npc:5938}"] = "{npc:265810}: {npc:5938}에게",

	-- Step 20: Camping 101: Herbalism
	-- {npc:3013} Komin Winterhoof · {skill:182} Herbalism
	["{npc:3013} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} 숙련도가 20이 되면 {npc:3013}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:3013} Komin Winterhoof
	["{npc:265810}: for {npc:3013}"] = "{npc:265810}: {npc:3013}에게",

	-- Step 21: Camping 101: Mining
	-- {npc:3001} Brek Stonehoof · {skill:186} Mining
	["{npc:3001} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} 숙련도가 20이 되면 {npc:3001}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:3001} Brek Stonehoof
	["{npc:265810}: for {npc:3001}"] = "{npc:265810}: {npc:3001}에게",

	-- Step 22: Camping 101: Alchemy
	-- {npc:11047} Kray · {skill:171} Alchemy
	["{npc:11047} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} 숙련도가 20이 되면 {npc:11047}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:11047} Kray
	["{npc:265810}: for {npc:11047}"] = "{npc:265810}: {npc:11047}에게",

	-- Step 23: Camping 101: Blacksmithing
	-- {npc:10278} Thrag Stonehoof · {skill:164} Blacksmithing
	["{npc:10278} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} 숙련도가 20이 되면 {npc:10278}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:10278} Thrag Stonehoof
	["{npc:265810}: for {npc:10278}"] = "{npc:265810}: {npc:10278}에게",

	-- Step 24: Camping 101: Enchanting
	-- {npc:11071} Mot Dawnstrider · {skill:333} Enchanting
	["{npc:11071} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} 숙련도가 20이 되면 {npc:11071}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:11071} Mot Dawnstrider
	["{npc:265810}: for {npc:11071}"] = "{npc:265810}: {npc:11071}에게",

	-- Step 25: Camping 101: Tailoring
	-- {npc:11051} Vhan · {skill:197} Tailoring
	["{npc:11051} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} 숙련도가 20이 되면 {npc:11051}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:11051} Vhan
	["{npc:265810}: for {npc:11051}"] = "{npc:265810}: {npc:11051}에게",

	-- Step 26: Camping 101: Engineering
	-- {npc:10993} Twizwick Sprocketgrind · {skill:202} Engineering
	["{npc:10993} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} 숙련도가 20이 되면 {npc:10993}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:265810} Kaga Wildhoof · {npc:10993} Twizwick Sprocketgrind · {zone:1413} Barrens
	["{npc:265810}: for {npc:10993}, in the western {zone:1413}"] = "{npc:265810}: {zone:1413} 서부의 {npc:10993}에게",

	-- Step 27: Bloodhoof Village
	-- {npc:3063} Krang Stonehoof
	-- plural, as words: Novice Warriors = {npc:10721} Novice Warrior
	["{npc:3063}'s quest: beat three Novice Warriors (or players in duels) next to him."] = "{npc:3063}의 퀘스트: 그 옆에서 풋내기 전사 세 명(또는 결투로 플레이어)을 이기세요.",
	-- {npc:3222} Brave Wildrunner · {area:222} Bloodhoof Village
	["{npc:3222} walks around {area:222}: look inside the circle on the map"] = "",

	-- Step 28: Bloodhoof Village
	-- {npc:3067} Pyall Silentstride
	["{npc:3067}: Camping 101 asks you to learn it"] = "",

	-- Step 29: Yonn Deepcut
	-- {npc:6290} Yonn Deepcut · {npc:3067} Pyall Silentstride · {quest:97936} Camping 101: Skinning
	["{npc:6290}, beside {npc:3067}: {quest:97936}"] = "{npc:3067} 옆의 {npc:6290}: {quest:97936}",

	-- Step 30: Chaw Stronghide
	-- {npc:3069} Chaw Stronghide · {npc:3067} Pyall Silentstride · {quest:97934} Camping 101: Leatherworking
	["{npc:3069}, beside {npc:3067}: {quest:97934}"] = "{npc:3067} 옆의 {npc:3069}: {quest:97934}",

	-- Step 33: Poison Water
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop · Adult Plainstriders = {npc:2956} Adult Plainstrider · Elder Plainstriders = {npc:2957} Elder Plainstrider · Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["Prairie Wolves, Wiry Swoops and Adult Plainstriders roam the plains around the village; the plains just south of it, toward the well, hold them without the Elder Plainstriders (8-9) and Prairie Wolf Alphas (9-10) that roam farther out."] = "초원늑대, 뾰족깃검독수리, 다자란 초원타조가 마을 주변 평원을 돌아다닙니다. 마을 바로 남쪽, 우물 방향 평원에는 더 바깥을 돌아다니는 덩치큰 초원타조(8-9)와 우두머리 초원늑대(9-10) 없이 이들만 있습니다.",
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop
	["Wiry Swoops south-east of the village"] = "",
	-- {object:2910} Well Stone
	["{object:2910}, 170 yd east"] = "",

	-- Step 35: Winterhoof Water Well
	-- {npc:2988} Morin Cloudstalker · {quest:99079} Longwalker Malah · {area:821} Rolling Plains
	["The well lies south-east of the village. {npc:2988} camps beside it, and {quest:99079} stands on the {area:821} a little east."] = "",
	-- {npc:2988} Morin Cloudstalker
	["{npc:2988} walks around here: look inside the circle on the map"] = "",

	-- Step 37: Mulgore: kill these as you meet them
	-- {zone:1412} Mulgore
	-- was: ["{area:474}: kill these as you meet them"] = "{area:474}: 만나는 대로 처치하세요"
	["{zone:1412}: kill these as you meet them"] = "",
	-- {quest:96130} Chakuyak · {npc:3056} Ghost Howl
	-- plural, as words: Prairie Stalkers = {npc:2959} Prairie Stalker · Flatland Cougars = {npc:3035} Flatland Cougar
	["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it.\nCareful: {npc:3056} (12, a rare white wolf) roams the plains too: leave it be."] = "",

	-- Step 38: Bloodhoof Village
	-- {npc:277182} Ahab Wheathoof · {item:287505} Tender Strider Meat
	["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182}은(는) 마을 북쪽 가장자리에 서 있습니다. 카일은 초원타조에게서 얻는 {item:287505}을(를) 원합니다.",

	-- Step 39: Thunderhorn Water Well
	-- {item:287505} Tender Strider Meat
	-- plural, as words: Adult Plainstriders = {npc:2956} Adult Plainstrider
	["The well lies north of the village. Adult Plainstriders graze around it: they drop the {item:287505} for Kyle."] = "",

	-- Step 40: Bloodhoof Village
	-- {npc:277154} Kyle the Frenzied · {item:287505} Tender Strider Meat
	["{npc:277154} runs around the village: give him the {item:287505}"] = "",
	-- {npc:277182} Ahab Wheathoof
	["{npc:277182}, at the north end of the village"] = "마을 북쪽 끝의 {npc:277182}",

	-- Step 41: Dwarven Digging
	-- {area:222} Bloodhoof Village · {area:404} Bael'dun Digsite
	-- plural, as words: Prospector's Picks = {item:4702} Prospector's Pick
	["Head west from {area:222} to the {area:404}: the dwarves (level 7-9) carry the Prospector's Picks."] = "",
	-- {item:4703} Broken Tools
	["{item:4703}, at the digsite forge"] = "{item:4703}, 발굴현장 대장간에서",

	-- Step 42: Sharing the Land
	-- {area:818} Palemane Rock · {npc:272203} Perith Stormhoof
	["South of the digsite, the Palemane gnolls (level 5-8) hold {area:818}. {npc:272203} is held in their camp: lead him out."] = "",
	-- {npc:2950} Palemane Skinner · {area:16677} Bristleback Retreat
	["{npc:2950} walks around {area:16677}: look inside the circle on the map"] = "",
	-- {npc:2951} Palemane Poacher
	["{npc:2951}, below ground"] = "{npc:2951}, 지하",

	-- Step 44: The Ravaged Caravan
	-- {zone:1456} Thunder Bluff
	["The wrecked caravan lies north-east of the village, east of the road to {zone:1456}."] = "",

	-- Step 45: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["South to the {area:396}, south-east of the village."] = "",

	-- Step 46: Venture Co. Workers
	-- plural, as words: Venture Co. Workers = {npc:2978} Venture Co. Worker
	["Venture Co. Workers"] = "",
	-- {quest:764} The Venture Co. · {npc:3051} Supervisor Fizsprocket
	-- plural, as words: Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["The goblins work the hills north-east of the well, around the mine's mouth: the Workers and Supervisors outside are all {quest:764} needs. Prairie Wolf Alphas roam among the wolves on the plains on the way.\nCareful: stay out of the mine itself, where the goblins stand close together and {npc:3051} is level 12."] = "",

	-- Step 47: Galak centaurs
	["Galak centaurs"] = "갈라크일족 켄타우로스",
	-- {npc:275767} Herak the Pillager
	["South-east to the Galak camp on the plains east of the well; Herak leads them.\nCareful: {npc:275767} is level 11: clear the centaurs around him first and fight him alone."] = "",

	-- Step 48: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["Back west to the {area:396}."] = "",

	-- Step 49: Bloodhoof Village
	-- {npc:2993} Baine Bloodhoof · {npc:3057} Cairne Bloodhoof · {zone:1456} Thunder Bluff
	["{npc:2993}, for {npc:3057} in {zone:1456}"] = "{zone:1456}의 {npc:3057}에게 갈 {npc:2993}",

	-- Step 50: Wildmane Water Well
	-- {zone:1456} Thunder Bluff · {area:398} Wildmane Water Well · {zone:1412} Mulgore
	["Cross north-west past {zone:1456} to the {area:398} in the far north of {zone:1412}."] = "북서쪽으로 {zone:1456}을(를) 지나 {zone:1412} 맨 북쪽의 {area:398}(으)로 가세요.",

	-- Step 51: Seer Wiserunner
	-- {npc:2984} Seer Wiserunner · {area:404} Bael'dun Digsite
	["{npc:2984} stands at the edge of the {area:404}, south of the well."] = "{npc:2984}은(는) 우물 남쪽, {area:404} 가장자리에 서 있습니다.",

	-- Step 52: Dangers of the Windfury
	-- {area:819} Windfury Ridge
	["The Windfury harpies hold {area:819}, north and west of the well."] = "성난바람하피는 우물 북쪽과 서쪽의 {area:819}을(를) 차지하고 있습니다.",

	-- Step 53: Bloodhoof Village
	-- {npc:2948} Mull Thunderhorn · {zone:1456} Thunder Bluff
	["{npc:2948}, for Hamuul in {zone:1456}"] = "{zone:1456}의 하물에게 갈 {npc:2948}",

	-- Step 54: Yaw Sharpmane
	-- {npc:3065} Yaw Sharpmane · {area:222} Bloodhoof Village · {item:15908} Taming Rod · {npc:2956} Adult Plainstrider · {npc:2959} Prairie Stalker · {npc:2970} Swoop
	["{npc:3065} stands at the north end of {area:222}. Tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a {npc:2970} to the north-west."] = "{npc:3065}은(는) {area:222} 북쪽 끝에 서 있습니다. {item:15908}(으)로 길들이세요: 평원의 {npc:2956}, 마을 북쪽의 {npc:2959}, 북서쪽의 {npc:2970}.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "{item:15908}(으)로 길들이기",

	-- Step 55: Red Rocks
	-- {area:225} Red Rocks · {zone:1456} Thunder Bluff · {npc:3233} Lorekeeper Raintotem · {npc:2994} Ancestral Spirit
	-- plural, as words: Bristleback Interlopers = {npc:3232} Bristleback Interloper
	["Head north to {area:225}, east of {zone:1456}. {npc:3233} stands at the foot of the rocks; the Bristleback Interlopers dig at the burial ground and the {npc:2994} waits on top."] = "북쪽으로 {zone:1456} 동쪽의 {area:225}(으)로 가세요. {npc:3233}은(는) 바위 기슭에 서 있습니다. 뾰족털일족 약탈자는 매장지를 파헤치고 있고, {npc:2994}은(는) 꼭대기에서 기다립니다.",
	-- {item:5203} Flatland Prowler Claw · {area:225} Red Rocks
	-- plural, as words: Flatland Prowlers = {npc:3566} Flatland Prowler
	["{item:5203}: Flatland Prowlers roam the plains around {area:225}"] = "{item:5203}: 굶주린 평원퓨마는 {area:225} 주변 평원을 돌아다닙니다",

	-- Step 56: Thunder Bluff
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}'s tent"] = "",

	-- Step 57: Thunder Bluff
	-- {npc:2995} Tal · {npc:3057} Cairne Bloodhoof
	["Ride a lift up to the mesas. {npc:2995} keeps the wind riders on the central rise; {npc:3057} stands in the great tent there."] = "승강기를 타고 고원으로 올라가세요. {npc:2995}은(는) 중앙 고지에서 윈드라이더를 돌보고, {npc:3057}은(는) 그곳 큰 천막에 서 있습니다.",
	-- {npc:3057} Cairne Bloodhoof · {npc:3058} Arra'chea · {zone:1456} Thunder Bluff
	["{npc:3057}: {npc:3058} roams the plains east of {zone:1456}"] = "",

	-- Step 58: Traditions of the Bluff
	-- {npc:269068} Eylah Sunhorn · {npc:3014} Nida Winterhoof · {npc:3012} Nata Dawnstrider · {npc:3005} Mahu · {npc:3027} Naal Mistrunner
	["{npc:269068} wants tauren incense, made from four parts that {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier sell."] = "",
	-- {npc:2987} Eyahn Eagletalon · {npc:269068} Eylah Sunhorn
	["{npc:2987}, beside {npc:269068}"] = "{npc:2987} 옆의 {npc:269068}",
	-- {item:278079} Bundle of Herbs · {npc:3014} Nida Winterhoof
	["{item:278079}, from {npc:3014}"] = "{npc:3014}에게서 사는 {item:278079}",
	-- {item:278080} Bundle of Dried Cedar Twigs · {npc:3012} Nata Dawnstrider
	["{item:278080}, from {npc:3012}"] = "{npc:3012}에게서 사는 {item:278080}",
	-- {item:278081} Sinew Thread · {npc:3005} Mahu
	["{item:278081}, from {npc:3005}"] = "{npc:3005}에게서 사는 {item:278081}",
	-- {item:278083} Ceremonial Flint and Tinder · {npc:3027} Naal Mistrunner
	["{item:278083}, from {npc:3027}"] = "{npc:3027}에게서 사는 {item:278083}",
	-- {npc:6746} Innkeeper Pala · {quest:5922} Moonglade
	["{npc:6746}, at the south end of the central rise: the hearth from {quest:5922} brings you back here"] = "",
	-- {npc:6746} Innkeeper Pala · {quest:5926} Heeding the Call · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:6746}: {quest:5926}, for {npc:3033} on {area:1639}"] = "{npc:6746}: {area:1639}의 {npc:3033}에게 가는 {quest:5926}",

	-- Step 65: Hunter Rise
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Use the {item:278078} at the ceremonial mat and burner on the south-facing cliff of {area:1641}."] = "{area:1641}의 남쪽 절벽에 있는 의식용 깔개와 향로에서 {item:278078}을(를) 사용하세요.",
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Spread the {item:278078} off {area:1641}"] = "{area:1641}에서 {item:278078} 뿌리기",
	-- {npc:3441} Melor Stonehoof · {quest:860} Sergra Darkthorn
	["{npc:3441}: for {quest:860} at the Crossroads"] = "{npc:3441}: 크로스로드의 {quest:860}에게",
	-- {npc:3039} Holt Thunderhorn · {npc:3041} Torm Ragetotem
	["{npc:3039}, beside {npc:3041}"] = "{npc:3039} 옆의 {npc:3041}",

	-- Step 67: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "",

	-- Step 68: Ansekhwa
	-- {npc:11869} Ansekhwa
	["While you're here: learn Staves from {npc:11869} (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "",

	-- Step 69: Class trainer
	["Class trainer"] = "직업 전문가",

	-- Step 70: Rogue trainer
	["Rogue trainer"] = "",
	-- {npc:3155} Rwag · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3155} in {zone:1411}; {zone:1412} has no rogue trainer"] = "",

	-- Step 71: Warlock trainer
	["Warlock trainer"] = "",
	-- {npc:3156} Nartok · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3156} in {zone:1411}; {zone:1412} has no warlock trainer"] = "",

	-- Step 73: Arra'chea
	-- {npc:3058} Arra'chea · {zone:1456} Thunder Bluff · {area:225} Red Rocks
	["{npc:3058} (level 11), a black kodo, roams the plains east of {zone:1456} between {area:225} and the cliffs: kill him for his horn before heading back up the lift."] = "",

	-- Step 74: Clarice Foster
	-- {npc:5543} Clarice Foster · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:5543} stands in the {area:2197}, the cave under {area:1640}: go down inside, the arrow cannot tell the floors apart."] = "",
	-- {npc:5906} Xanis Flameweaver · {npc:5543} Clarice Foster · {area:1640} Spirit Rise
	["{npc:5906}, a few steps from {npc:5543} on {area:1640}"] = "",

	-- Step 75: Eyahn Eagletalon
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}, in the great tent nearby"] = "",

	-- Step 76: Elder Rise
	-- {npc:5769} Arch Druid Hamuul Runetotem · {npc:3448} Tonga Runetotem
	["{npc:5769}: for {npc:3448} at the Crossroads"] = "{npc:5769}: 크로스로드의 {npc:3448}에게",

	-- Step 77: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:3033} trains druids in the Cenarion Circle's tent on {area:1639}."] = "",

	-- Step 78: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {quest:5930} Great Bear Spirit
	["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the north-western woods. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{spell:18960}을(를) 시전하세요. {npc:11802}은(는) {area:2361}에 있고, {quest:5930}은(는) 북서쪽 숲에 있습니다. {npc:11802}은(는) 자기 건물 위층에 서 있습니다. 건물 안에서 올라가세요. 화살표는 층을 구분하지 못합니다.",

	-- Step 79: Back to Thunder Bluff
	-- {area:1639} Elder Rise
	["Cross to {area:1639}."] = "",

	-- Step 80: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "{object:177525}",
	-- {zone:1412} Mulgore · {item:15710} Cenarion Lunardust
	["The stone stands in the pass out of {zone:1412}, on your way east. Use the {item:15710} there and defeat Lunaclaw."] = "돌은 동쪽으로 가는 길에 있는 {zone:1412} 출구 고갯길에 있습니다. 그곳에서 {item:15710}을(를) 사용하고 초승달발톱을 물리치세요.",

	-- Step 81: Into Mulgore
	-- {zone:1412} Mulgore
	["Into {zone:1412}"] = "{zone:1412}(으)로",
	-- {area:1639} Elder Rise · {zone:1456} Thunder Bluff · {zone:1412} Mulgore · {zone:1413} Barrens
	["From {area:1639}, take {zone:1456}'s north lift down: at its foot the way runs east along the ledge, then south-east across {zone:1412} to the {zone:1413}."] = "{area:1639}에서 {zone:1456}의 북쪽 승강기를 타고 내려가십시오. 그 아래에서 길은 바위턱을 따라 동쪽으로, 그다음 남동쪽으로 {zone:1412}을(를) 가로질러 {zone:1413}까지 이어집니다.",

	-- Step 83: Into Barrens
	-- {zone:1413} Barrens
	["Into {zone:1413}"] = "{zone:1413}(으)로",

	-- Step 84: Kirge Sternhorn
	-- {npc:3418} Kirge Sternhorn · {area:378} Camp Taurajo · {zone:1412} Mulgore · {area:458} Gold Road
	["{npc:3418} stands at {area:378}, where the road from {zone:1412} meets the {area:458} north to the Crossroads."] = "{npc:3418}은(는) {zone:1412}에서 오는 길이 크로스로드로 향하는 북쪽의 {area:458}과 만나는 {area:378}에 서 있습니다.",
	-- {npc:3418} Kirge Sternhorn · {npc:3429} Thork
	["{npc:3418}: for {npc:3429} at the Crossroads"] = "{npc:3418}: 크로스로드의 {npc:3429}에게",
	-- {npc:10378} Omusa Thunderhorn · {npc:3418} Kirge Sternhorn
	["{npc:10378}, beside {npc:3418}"] = "{npc:3418} 옆의 {npc:10378}",

	-- Step 86: The Crossroads
	-- {zone:1412} Mulgore · {npc:3448} Tonga Runetotem · {quest:860} Sergra Darkthorn · {npc:3615} Devrak · {area:380} The Crossroads · {zone:1421} Silverpine Forest · {zone:1413} Barrens
	["Leave {zone:1412} by the south-eastern pass and follow the road to the Crossroads. {npc:3448} stands at the south gate, {quest:860} by the inn, {npc:3615} on the tower platform. {area:380}' own quests come after {zone:1421}, in the {zone:1413} guide."] = "",
	-- {npc:3429} Thork
	["{npc:3429}, by the wind rider tower"] = "윈드라이더 탑 옆의 {npc:3429}",
	-- {npc:3615} Devrak
	["{npc:3615}, the wind rider master"] = "윈드라이더 조련사 {npc:3615}",

	-- Step 87: Jahan Hawkwing
	-- {npc:3483} Jahan Hawkwing · {npc:3615} Devrak · {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem
	["{npc:3483} sells armor on the north side of the Crossroads. His bundle goes to {npc:3615}, who sends it with you on the flight to {zone:1456} you take for {npc:3033} anyway."] = "",

	-- Step 88: Class turn-in in Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Class turn-in in {area:1638}"] = "{area:1638}에서 직업 퀘스트 완료",
	-- {npc:8359} Ahanu
	["{npc:8359}, by the wind riders on the central rise"] = "",

	-- Step 93: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {area:379} Far Watch Post
	["{npc:5907} stands alone on the ridge above the Razormane camp, north-east of the Crossroads on the road to {area:379}."] = "{npc:5907}은(는) 크로스로드 북동쪽, {area:379}(으)로 가는 길의 서슬갈기일족 야영지 위 능선에 홀로 서 있습니다.",

	-- Step 94: Uzzek
	-- {area:379} Far Watch Post · {area:814} Southfury River · {zone:1454} Orgrimmar · {npc:5810} Uzzek · {npc:3337} Kargal Battlescar
	["{area:379} sits above the {area:814} bridge on the road to {zone:1454}: {npc:5810} stands beside {npc:3337}."] = "{area:379}은(는) {zone:1454}(으)로 가는 길의 {area:814} 다리 위에 있습니다. {npc:5810}은(는) {npc:3337} 옆에 서 있습니다.",

	-- Step 95: Telf Joolam
	-- {area:379} Far Watch Post · {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Over the bridge below {area:379} and south along the {zone:1411} bank of the river to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "{area:379} 아래 다리를 건너 강의 {zone:1411} 쪽 기슭을 따라 남쪽으로, 좁은 길이 산을 오르는 곳까지 가십시오. {npc:5900}이(가) 꼭대기의 제단을 지킵니다. 올라가는 길에 가장자리를 조심하고, 같은 길로 다시 내려오십시오.",

	-- Step 96: Thunder lizards on the way north
	["Thunder lizards on the way north"] = "북쪽으로 가는 길의 천둥 도마뱀",
	-- {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {item:6486} Singed Scale · {npc:5810} Uzzek · {area:379} Far Watch Post
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["Thunder Lizards and Lightning Hides graze on {area:369}, beside the road north to {zone:1454}; any of them can drop a {item:6486}. {npc:5810} takes them when the next guide passes {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "천둥 도마뱀과 번개가죽이 {zone:1454}(으)로 가는 북쪽 길 옆 {area:369}에서 풀을 뜯습니다. 어느 것이든 {item:6486}을(를) 떨어뜨릴 수 있습니다. 다음 가이드가 {area:379}을(를) 지날 때 {npc:5810}이(가) 받습니다.\n주의: 12레벨 정예 Halikor가 도마뱀 사이에서 {area:369}을(를) 돌아다닙니다. 끌어오기 전에 그가 있는지 살피십시오.",

	-- Step 97: Rezlak
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {area:370} Drygulch Ravine
	["{npc:3293} camps beside the road north to {zone:1454}, below {area:370}. The stolen sacks lie along the road just east of him."] = "",

	-- Step 98: Drygulch Ravine
	-- {area:370} Drygulch Ravine · {npc:3293} Rezlak · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {area:371} Dustwind Cave · {item:6652} Reagent Pouch · {item:5026} Fire Tar
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["Savages and Storm Witches nest in {area:370}, east of {npc:3293}. A Storm Witch drops the {item:277661}, which starts {quest:97281}.\nShamans: the Burning Blade Cultists by {area:371}, at the ravine's south end, drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "",

	-- Step 99: Rezlak
	-- {npc:3293} Rezlak
	["Back to {npc:3293} by the road."] = "",

	-- Step 100: To Orgrimmar
	-- {zone:1454} Orgrimmar
	["To {zone:1454}"] = "{zone:1454}(으)로",
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest
	["From {npc:3293}'s camp, go on to {zone:1454}'s main gate, a few hundred yards away. The next guide starts in {zone:1454} and takes the zeppelin to {zone:1420} and {zone:1421}."] = "",
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{zone:1454}의 {object:172982}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back south to the {area:396}."] = "남쪽의 {area:396}(으)로 돌아가세요.",
	-- ["Back south-east to the {area:396}."] = "남동쪽의 {area:396}(으)로 돌아가세요.",
	-- ["Back to Bloodhoof"] = "블러드후프 마을로 돌아가기",
	-- ["Back to {npc:5888} in the camp. The {npc:5891} waits on the mesa east of the camp: drink the {item:6635} there to see it, then take the {item:6656} back to the Seer."] = "야영지의 {npc:5888}에게 돌아가세요. {npc:5891}은(는) 야영지 동쪽 고원에서 기다립니다. 그곳에서 {item:6635}을(를) 마시면 보입니다. {item:6656}을(를) 예언자에게 가져가세요.",
	-- ["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {item:4851} lies on the ground in the camp."] = "전투멧돼지는 제단 북쪽에서 풀을 뜯고, 뾰족털 가시멧돼지는 북동쪽 협곡을 차지하고 있습니다. {npc:8554}은(는) 협곡 동쪽 끝에 서 있고, {item:4851}은(는) 야영지 바닥에 있습니다.",
	-- ["Burning Blade Cultists hold {area:1898}, east of the road north to {zone:1454}; they drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "불타는칼날단 이교도가 {zone:1454}(으)로 가는 북쪽 길 동쪽의 {area:1898}을(를) 차지하고 있으며, {item:6652}을(를) 떨어뜨립니다. {item:5026}은(는) 다음 가이드에서 서슬갈기일족 야영지에 처음 갈 때 그들에게서 얻습니다.",
	-- ["Finish the wolf heart, cougar femur, plainstrider scale and swoop gizzard on the plains around the village."] = "마을 주변 평원에서 늑대 심장, 퓨마 대퇴골, 초원타조 비늘, 검독수리 모래주머니를 마저 모으세요.",
	-- ["Flatland Prowlers roam the plains around {area:225}"] = "굶주린 평원퓨마는 {area:225} 주변 평원을 돌아다닙니다",
	-- ["Follow the path south out of camp to the Seer's tent at the foot of the hills."] = "길을 따라 야영지에서 남쪽으로 나가 언덕 기슭의 예언자 천막으로 가세요.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}."] = "길을 따라 {area:220}에서 북쪽으로 나가세요. {npc:265810}은(는) {area:222} 바로 남쪽 길에서 기다립니다. {spell:1229451}을(를) 얻을 때까지 그녀의 모닥불 옆에서 /앉기 하세요.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof or on the {zone:1456} stop."] = "길을 따라 {area:220}에서 북쪽으로 나가세요. {npc:265810}은(는) {area:222} 바로 남쪽 길에서 기다립니다. {spell:1229451}을(를) 얻을 때까지 그녀의 모닥불 옆에서 /앉기 하세요. 전문 기술을 배웠다면 카가가 야영 기초 퀘스트도 주며, 해당 전문 기술 상급자에게 완료합니다. 상급자는 블러드후프 마을이나 {zone:1456}에 있습니다.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "길을 따라 {area:220}에서 북쪽으로 나가십시오. {npc:265810}이(가) {area:222} 바로 남쪽 길에서 기다립니다. {spell:1229451}을(를) 얻을 때까지 그녀의 모닥불 옆에서 /sit 하십시오. 전문 기술을 배웠다면 카가도 해당 야영 101을 주며, 그 상급자가 받습니다: 블러드후프 마을, {zone:1456} 정거장, 또는 기계공학은 {zone:1413} 서부에서.",
	-- ["Galak centaurs and Prairie Wolf Alphas"] = "갈라크일족 켄타우로스와 우두머리 초원늑대",
	-- ["Hearth to {area:222} and ride north to {area:1639}."] = "귀환석으로 {area:222}에 간 뒤 북쪽의 {area:1639}(으)로 가세요.",
	-- ["Leave {zone:1412} by the south-eastern pass and follow the road to the {area:380}. {quest:860} stands by the inn, {npc:3448} at the south gate. {zone:1413} guide starts here."] = "남동쪽 고갯길로 {zone:1412}을(를) 나가 길을 따라 {area:380}(으)로 가세요. {quest:860}은(는) 여관 옆에, {npc:3448}은(는) 남문에 서 있습니다. {zone:1413} 가이드는 여기서 시작합니다.",
	-- ["Level 11"] = "11레벨",
	-- ["Plainstriders roam the grass all around the camp."] = "초원타조는 야영지 주변 풀밭 곳곳을 돌아다닙니다.",
	-- ["Prairie Wolf Alphas"] = "우두머리 초원늑대",
	-- ["Prairie Wolf Alphas roam among the wolves on the plains around {npc:275789} and the Galak camp to the east."] = "우두머리 초원늑대는 {npc:275789}와(과) 동쪽 갈라크일족 야영지 주변 평원에서 늑대들 사이를 돌아다닙니다.",
	-- ["Prairie Wolves and Adult Plainstriders roam the plains around the village."] = "초원늑대와 다자란 초원타조가 마을 주변 평원을 돌아다닙니다.",
	-- ["South-east to the {area:396}."] = "남동쪽의 {area:396}(으)로 가세요.",
	-- ["Speak with {npc:3067}"] = "{npc:3067}와(과) 대화하기",
	-- ["Swoops glide over the plains all around Bloodhoof."] = "검독수리는 블러드후프 마을 주변 평원 곳곳을 활공합니다.",
	-- ["The Galak centaurs camp on the plains east of the well; Herak leads them."] = "갈라크일족 켄타우로스는 우물 동쪽 평원에 야영하고 있으며, 헤라크가 그들을 이끕니다.",
	-- ["The Galak centaurs camp on the plains north of the {area:821}; Herak leads them. Prairie Wolf Alphas roam among the wolves."] = "갈라크일족 켄타우로스는 {area:821} 북쪽 평원에 야영하고 있으며, 헤라크가 그들을 이끕니다. 우두머리 초원늑대는 늑대들 사이를 돌아다닙니다.",
	-- ["The Palemane gnolls hold {area:818}, south of the digsite and west of Bloodhoof. {npc:272203} is held in their camp: lead him out."] = "회색갈기일족 놀은 발굴지 남쪽, 블러드후프 마을 서쪽의 {area:818}을(를) 차지하고 있습니다. {npc:272203}은(는) 그들의 야영지에 붙잡혀 있습니다. 밖으로 데리고 나오세요.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks. Smash them at the dwarves' forge in the digsite."] = "{area:404}의 드워프들이 발굴조사단장의 곡괭이를 지니고 있습니다. 발굴현장 안의 드워프 대장간에서 부수세요.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks. Smash them at the forge in {area:222}."] = "{area:404}의 드워프들이 발굴조사단장의 곡괭이를 지니고 있습니다. {area:222}의 대장간에서 부수세요.",
	-- ["The goblins work the mine in the hills north-east of the well. {quest:765} stands in the back of the mine; his {item:281031} start {quest:98424}, and the other pages lie inside the mine."] = "고블린들은 우물 북동쪽 언덕의 광산에서 일합니다. {quest:765}은(는) 광산 안쪽에 서 있습니다. 그의 {item:281031}이(가) {quest:98424}을(를) 시작하며, 나머지 쪽은 광산 안에 있습니다.",
	-- ["The goblins work the mine in the hills north-east of the well. {quest:765} stands in the back of the mine; his {item:281031} start {quest:98424}, and the other pages lie inside the mine.\nCareful: the goblins stand close together in the tunnels and {quest:765} is level 12: clear the way one pull at a time."] = "고블린들은 우물 북동쪽 언덕의 광산에서 일합니다. {quest:765}은(는) 광산 안쪽에 서 있습니다. 그의 {item:281031}이(가) {quest:98424}을(를) 시작하며, 나머지 쪽은 광산 안에 있습니다.\n주의: 고블린들은 갱도에 서로 가까이 서 있고 {quest:765}은(는) 12레벨입니다. 한 번에 하나씩 끌어와 길을 뚫으세요.",
	-- ["The well lies north of the village. Well Stones sit around the well, {item:4809} lies under the trees nearby. Kill wolves, cougars, plainstriders and swoops on the way for {quest:766} and {quest:761}."] = "우물은 마을 북쪽에 있습니다. 우물돌은 우물 주변에, {item:4809}은(는) 근처 나무 아래에 있습니다. 가는 길에 {quest:766}와(과) {quest:761}을(를) 위해 늑대, 퓨마, 초원타조, 검독수리를 처치하세요.",
	-- ["The well lies north of the village. Well Stones sit around the well, {object:2912} lies under the trees nearby. Kill wolves, cougars, plainstriders and swoops on the way for {quest:766} and {quest:761}."] = "우물은 마을 북쪽에 있습니다. 우물돌은 우물 주변에, {object:2912}은(는) 근처 나무 아래에 있습니다. 가는 길에 {quest:766}와(과) {quest:761}을(를) 위해 늑대, 퓨마, 초원타조, 검독수리를 처치하세요.",
	-- ["The well lies south-east of the village."] = "우물은 마을 남동쪽에 있습니다.",
	-- ["The wrecked caravan lies north-west of the centaurs, east of the road to {zone:1456}."] = "부서진 대상단은 켄타우로스 북서쪽, {zone:1456}(으)로 가는 길 동쪽에 있습니다.",
	-- ["The {area:380}"] = "{area:380}",
	-- ["Top up here to level 11 before the mine: {quest:765} is 12. The Venture Co. Workers (8-9) in the hills outside it count for {quest:764} too."] = "광산에 가기 전에 여기서 11레벨까지 올리세요. {quest:765}은(는) 12레벨입니다. 광산 밖 언덕의 투자개발회사 노역꾼(8-9)도 {quest:764}에 포함됩니다.",
	-- ["With {skill:129} learned, Kaga also offers its Camping 101: {npc:5939} in Bloodhoof takes it."] = "{skill:129}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. 블러드후프 마을의 {npc:5939}에게 완료하세요.",
	-- ["With {skill:164} learned, Kaga also offers its Camping 101: {npc:10278} in {zone:1456} takes it."] = "{skill:164}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. {zone:1456}의 {npc:10278}에게 완료하세요.",
	-- ["With {skill:165} learned, Kaga also offers its Camping 101: {npc:3069} in Bloodhoof takes it."] = "{skill:165}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. 블러드후프 마을의 {npc:3069}에게 완료하세요.",
	-- ["With {skill:171} learned, Kaga also offers its Camping 101: {npc:11047} in {zone:1456} takes it."] = "{skill:171}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. {zone:1456}의 {npc:11047}에게 완료하세요.",
	-- ["With {skill:182} learned, Kaga also offers its Camping 101: {npc:3013} in {zone:1456} takes it."] = "{skill:182}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. {zone:1456}의 {npc:3013}에게 완료하세요.",
	-- ["With {skill:186} learned, Kaga also offers its Camping 101: {npc:3001} in {zone:1456} takes it."] = "{skill:186}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. {zone:1456}의 {npc:3001}에게 완료하세요.",
	-- ["With {skill:197} learned, Kaga also offers its Camping 101: {npc:11051} in {zone:1456} takes it."] = "{skill:197}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. {zone:1456}의 {npc:11051}에게 완료하세요.",
	-- ["With {skill:333} learned, Kaga also offers its Camping 101: {npc:11071} in {zone:1456} takes it."] = "{skill:333}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. {zone:1456}의 {npc:11071}에게 완료하세요.",
	-- ["With {skill:356} learned, Kaga also offers its Camping 101: {npc:5938} in Bloodhoof takes it."] = "{skill:356}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. 블러드후프 마을의 {npc:5938}에게 완료하세요.",
	-- ["With {skill:393} learned, Kaga also offers its Camping 101: {npc:6290} in Bloodhoof takes it."] = "{skill:393}을(를) 배웠다면 카가가 야영 기초 퀘스트도 줍니다. 블러드후프 마을의 {npc:6290}에게 완료하세요.",
	-- ["grind on {npc:2978}"] = "{npc:2978} 사냥",
	-- ["{area:1898} cultists"] = "{area:1898} 이교도",
	-- ["{area:474}: kill these as you meet them"] = "{area:474}: 만나는 대로 처치하세요",
	-- ["{npc:269068} wants tauren incense: buy its four parts from {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier, then combine them into {item:278078}."] = "{npc:269068}은(는) 타우렌 향을 원합{npc:3014}. 약초 상인 니다, 마법부여 재료 상인 {npc:3012}, 가죽세공 재료 상인 {npc:3005}, 요리 재료 상인 {npc:3027}에게서 재료 네 가지를 사서 {item:278078}(으)로 합치세요.",
	-- ["{npc:275789} stands on the {area:821} a little east of the well."] = "{npc:275789}은(는) 우물 조금 동쪽의 {area:821}에 서 있습니다.",
	-- ["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182}은(는) 마을 북쪽 가장자리에 서 있습니다. 카일은 초원타조에게서 얻는 {item:287505}을(를) 원합니다.",
	-- ["{npc:2988} camps by the {area:396} south-east of Bloodhoof."] = "{npc:2988}은(는) 블러드후프 마을 남동쪽의 {area:396} 옆에 야영하고 있습니다.",
	-- ["{npc:2991} sits by the tent on the camp's eastern edge; the {item:4755} stands next to her."] = "{npc:2991}은(는) 야영지 동쪽 가장자리 천막 옆에 앉아 있으며, {item:4755}은(는) 그 옆에 있습니다.",
	-- ["{npc:3209}, next to {npc:2980}"] = "{npc:2980} 옆의 {npc:3209}",
	-- ["{npc:5888} stands in {area:221}. {quest:1516} needs level 4, which you reach with the turn-ins here."] = "{npc:5888}은(는) {area:221}에 서 있습니다. {quest:1516}에는 4레벨이 필요하며, 여기서 퀘스트를 완료하면 도달합니다.",
	-- ["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, hunt the cougars from there south and east, then come back up to {npc:2980}."] = "{npc:6775}은(는) 야영지 서쪽 끝, 산지퓨마가 돌아다니는 언덕의 북서쪽 모퉁이에 서 있습니다. 그의 퀘스트를 받고, 거기서부터 남쪽과 동쪽으로 퓨마를 사냥한 뒤 {npc:2980}에게 돌아오세요.",
	-- ["{quest:96130} and {quest:756}"] = "{quest:96130}와(과) {quest:756}",
	-- ["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it."] = "외로운 늑대 {quest:96130}은(는) 마을 서쪽 평원을 돌아다닙니다. 긴발톱 초원늑대와 평원퓨마는 그 북쪽과 서쪽 평원을 돌아다닙니다.",
}
