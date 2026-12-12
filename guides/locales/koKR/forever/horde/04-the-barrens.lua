-- Korean (koKR): the guide forever/horde/04-the-barrens (forever/horde/04-the-barrens.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}(으)로 비행",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore · {npc:3419} Apothecary Zamah
	["Fly to {area:1638} (without its flight path the arrow goes by {area:378} and {zone:1412}): two of its elders give quests worked on this guide's and the next guide's walks, and {npc:3419} takes Lydon's toxin."] = "{area:1638}(으)로 비행하세요(그곳 비행 경로가 없으면 화살표가 {area:378}와(과) {zone:1412}을(를) 거쳐 안내합니다). 그곳의 장로 두 명이 이 가이드와 다음 가이드의 여정에서 진행할 퀘스트를 주고, {npc:3419}에게 라이던의 독소를 제출합니다.",

	-- Step 2: Elder Rise
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:4046} stands on {area:1639}; {npc:3419} waits in the {area:2197} under {area:1640}."] = "",
	-- {npc:4046} Magatha Grimtotem · {npc:3419} Apothecary Zamah
	["{npc:4046}: for {npc:3419} below"] = "",

	-- Step 3: Elder Rise
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {quest:1064} Forsaken Aid · {npc:3419} Apothecary Zamah
	["{npc:4046} stands on {area:1639}; take {quest:1064} for {npc:3419} below."] = "",

	-- Step 4: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise · {npc:2995} Tal
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419}은(는) {area:1640} 아래 동굴인 {area:2197}, {npc:2995} 서쪽에 있습니다.",
	-- {quest:1065} Journey to Tarren Mill
	["{quest:1065}, handed in on 30-40/01-hillsbrad-foothills"] = "",

	-- Step 5: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {item:5638} Toxic Fogger · {object:19594} Venture Co. Copter Pad · {area:461} Windshear Crag
	["{npc:3419}: the {item:5638} goes on the {object:19594} at {area:461}, on this guide's Windshear trip"] = "{npc:3419}: {item:5638}은(는) 이 가이드의 바람가름 바위산 방문 때 {area:461}의 {object:19594}에 사용합니다",

	-- Step 6: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {quest:1086} The Flying Machine Airport · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["The toxin is already with {npc:3419}: take {quest:1086} from her in the {area:2197}, under {area:1640}."] = "독소는 이미 {npc:3419}에게 있습니다: {area:1640} 아래 {area:2197}에서 그녀에게 {quest:1086}을(를) 받으십시오.",

	-- Step 7: Thunder Bluff
	-- {npc:2995} Tal · {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof
	["{npc:2995}, the wind rider master, stands on the central rise: take his flight path if you don't have it. {npc:3024} and {npc:4721} stand a short walk east of him."] = "와이번 조련사 {npc:2995}은(는) 중앙 언덕에 있습니다. 비행 경로가 없다면 얻으세요. {npc:3024}와(과) {npc:4721}은(는) 그의 동쪽으로 조금 걸어간 곳에 있습니다.",
	-- {npc:3024} Tah Winterhoof · {object:667362} Mirkweed · {area:464} Mirkfallon Lake
	["{npc:3024}: the {object:667362} grows in {area:464}, by Sun Rock"] = "{npc:3024}: {object:667362}은(는) 해바위 야영지 옆 {area:464}에서 자랍니다",
	-- {npc:4721} Zangen Stonehoof · {zone:1440} Ashenvale
	["{npc:4721}: the phial comes from {zone:1440}, next guide"] = "{npc:4721}: 약병은 다음 가이드에서 {zone:1440}에서 얻습니다",

	-- Step 8: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "{area:378}(으)로 비행",
	-- {area:378} Camp Taurajo · {npc:2995} Tal · {zone:1456} Thunder Bluff
	["Fly to {area:378}: {npc:2995} on {zone:1456}'s central rise, or the Crossroads' wind rider master if you start this guide there."] = "{area:378}(으)로 비행하세요. {zone:1456} 중앙 언덕의 {npc:2995}, 또는 이 가이드를 크로스로드에서 시작한다면 크로스로드의 와이번 조련사입니다.",

	-- Step 9: Camp Taurajo
	-- {area:378} Camp Taurajo · {npc:3433} Tatternack Steelforge · {npc:3387} Jorn Skyseer · {npc:3430} Mangletooth
	["The flight lands at {area:378}'s wind rider master. {npc:3433} stands at the north edge of the camp, {npc:3387} and {npc:3430} (in the cage) in the middle."] = "비행편은 {area:378}의 와이번 조련사에게 도착합니다. {npc:3433}은(는) 야영지 북쪽 가장자리에, {npc:3387}와(과) {npc:3430}(우리 안)은(는) 한가운데에 있습니다.",
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433}, at the north edge of the camp"] = "{npc:3433}, 야영지 북쪽 가장자리",
	-- {npc:3430} Mangletooth
	["{npc:3430}, in the cage"] = "{npc:3430}, 우리 안",

	-- Step 10: Grunt Logmar
	-- {npc:5911} Grunt Logmar · {npc:268623} Outraged Pillager
	-- plural, as words: Encroaching Soldiers = {npc:268622} Encroaching Soldier
	["{npc:5911} stands by the flight master. His {npc:268623} (23) is elite: grouping up is advised; the two Encroaching Soldiers are not."] = "",
	-- {npc:5911} Grunt Logmar · {npc:3341} Gann Stonespire
	["{npc:5911}: the soldiers and the pillager camp just east of {npc:3341}, on the way south"] = "",

	-- Step 11: Field of Giants
	-- {quest:884} Owatanka · {npc:3387} Jorn Skyseer
	-- plural, as words: Silithid Swarmers = {npc:3252} Silithid Swarmer
	["Silithid Swarmers defend the mounds and release many tiny adds that interrupt spells, and damage shields such as Thorns kill those adds in one hit. If you cross paths with {quest:884} (24) among the thunder lizards on the way south, his Tailspike starts a quest for {npc:3387}."] = "",
	-- {item:5102} Owatanka's Tailspike
	["{item:5102}, if you meet him"] = "",

	-- Step 12: Barrens Kodos
	-- plural, as words: Barrens Kodos = {npc:3236} Barrens Kodo
	["Barrens Kodos"] = "",
	-- {area:390} Field of Giants · {item:4896} Kodo Liver
	-- plural, as words: Barrens Kodos = {npc:3236} Barrens Kodo · Greater Barrens Kodos = {npc:3235} Greater Barrens Kodo
	["Barrens Kodos (19-20) and Greater Barrens Kodos (24-25) graze just east of the {area:390}: kill one or two for the {item:4896}."] = "",

	-- Step 14: Brine
	-- {npc:5899} Brine · {area:378} Camp Taurajo · {area:359} Bael Modan
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole, south of {area:378}, on the way to {area:359}."] = "{npc:5899}의 오두막은 {area:378} 남쪽, {area:359}(으)로 가는 길에 있는 가시멧돼지 물웅덩이 위 능선에 있습니다.",
	-- {npc:5899} Brine · {area:272} Tarren Mill
	["{npc:5899}: the red waterskin from {area:272}"] = "{npc:5899}: {area:272}에서 채운 빨간 물주머니",

	-- Step 15: Brine
	-- {npc:5899} Brine · {zone:1440} Ashenvale
	["{npc:5899}: the blue waterskin is filled in {zone:1440}, next guide"] = "{npc:5899}: 파란 물주머니는 다음 가이드에서 {zone:1440}에서 채웁니다",

	-- Step 16: Gann Stonespire
	-- {npc:3341} Gann Stonespire · {area:359} Bael Modan · {npc:14242} Sulhasa
	["{npc:3341} walks the road south toward {area:359}, between about 46,75 and 46,81: if he isn't at the arrow, follow the road until you meet him. {npc:14242} sits up in the tree just east of the road at 47.9,77.5."] = "",
	-- {npc:3341} Gann Stonespire · {area:1701} Blackthorn Ridge
	["{npc:3341} walks around {area:1701}: look inside the circle on the map"] = "",
	-- {npc:14242} Sulhasa · {npc:3341} Gann Stonespire
	["{npc:14242}, up in the tree just east of {npc:3341}"] = "{npc:14242}, {npc:3341} 바로 동쪽 나무 위",

	-- Step 17: Wrongly Blamed, Justly Corrected
	-- {npc:14242} Sulhasa · {npc:268623} Outraged Pillager
	-- plural, as words: Encroaching Soldiers = {npc:268622} Encroaching Soldier
	["A few steps east of {npc:14242}'s tree, a small camp: two Encroaching Soldiers and the {npc:268623} for Logmar. The {npc:268623} is elite: grouping up is advised."] = "",

	-- Step 18: Blackthorn Ridge
	-- {area:1701} Blackthorn Ridge · {npc:3436} Kuz · {npc:3434} Nak · {npc:3435} Lok Orcbane · {npc:5859} Hagg Taurenbane · {quest:885} Washte Pawne · {npc:3387} Jorn Skyseer · {spell:1752} Sinister Strike
	-- plural, as words: Razormane Stalkers = {npc:3457} Razormane Stalker
	-- was: ["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885}, a rare red wind serpent, flies over the ridge: its feather starts a quest.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "갠 서쪽의 {area:1701}은(는) 서슬갈기일족이 차지하고 있습니다. {npc:3436}은(는) 동쪽에, {npc:3434}은(는) 남쪽에, {npc:3435}은(는) 서쪽 끝에 있습니다. 로크(25)와 서슬갈기일족 광전사(24-25)는 몇 레벨 높습니다. 희귀 정예 {npc:5859}이(가) 가끔 능선을 걸으니 피하십시오. 서슬갈기일족 길잡이와 정찰꾼이 기습용 단검을, 점쟁이가 마법봉을, 광전사가 전투용 방패를 떨어뜨립니다. 희귀한 붉은 바람뱀 {quest:885}이(가) 능선 위를 날며, 그 깃털로 퀘스트가 시작됩니다.\n주의: 서슬갈기일족 정찰꾼은 은신한 채 돌아다니며 {spell:1752}(으)로 공격하므로, 예고 없이 싸움에 합류할 수 있습니다."
	["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are around your level; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885} (25), a red wind serpent, sometimes flies over the ridge: its feather starts a quest for {npc:3387} if you cross paths with it.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "",
	-- {item:5103} Washte Pawne's Feather
	["{item:5103}, if you meet it"] = "",

	-- Step 19: Field to Clear
	-- {npc:3341} Gann Stonespire · {npc:3238} Stormhide
	-- plural, as words: Hecklefang Stalkers = {npc:4128} Hecklefang Stalker · Qiraji Lieutenants = {npc:15806} Qiraji Lieutenant
	["On the way back east to {npc:3341}: Hecklefang Stalkers and {npc:3238} lizards roam the plain between the ridge and his camp. Careful: Qiraji Lieutenants (28, elite) sometimes stand on that plain: give them a wide berth."] = "",
	-- {npc:4128} Hecklefang Stalker · {area:1156} Southern Barrens
	["{npc:4128} walks around {area:1156}: look inside the circle on the map"] = "",

	-- Step 20: Chen's Empty Keg: Stormhides and Thunderhawks
	-- {quest:822} Chen's Empty Keg
	-- plural, as words: Stormhides = {npc:3238} Stormhide
	["{quest:822}: Stormhides and Thunderhawks"] = "",
	-- {area:1701} Blackthorn Ridge · {npc:3341} Gann Stonespire · {item:4897} Thunderhawk Saliva Gland
	-- plural, as words: Stormhides = {npc:3238} Stormhide · Greater Thunderhawks = {npc:3249} Greater Thunderhawk · Lightning Glands = {item:4898} Lightning Gland
	["Stormhides (22-23) and Greater Thunderhawks (23-24) share the same plain between {area:1701} and {npc:3341}: finish the Lightning Glands and {item:4897} here."] = "",

	-- Step 21: Bael Modan
	-- {area:359} Bael Modan · {npc:3392} Prospector Khazgorm
	["South of Gann, the Bael'dun dwarves dig at {area:359}. Excavators and Foremen work the pit; {npc:3392} (26) carries the journal: pull him alone.\nCareful: Excavators (level 21-22) and Foremen (level 22-23) run off for help once they fall to 15% health, so more dwarves can join the fight."] = "갠 남쪽 {area:359}에서 바엘던 드워프들이 발굴하고 있습니다. 바엘던 발굴인부와 현장감독이 구덩이에서 일하며, {npc:3392}(26)이(가) 일지를 가지고 있으니 그만 따로 끌어오십시오.\n주의: 발굴인부(21-22레벨)와 현장감독(22-23레벨)은 생명력이 15%로 떨어지면 도움을 청하러 달아나므로 드워프가 더 합류할 수 있습니다.",
	-- {npc:3375} Bael'dun Foreman · {area:359} Bael Modan
	["{npc:3375} walks around {area:359}: look inside the circle on the map"] = "",

	-- Step 22: Gann Stonespire
	-- {npc:14242} Sulhasa · {npc:3341} Gann Stonespire
	["{npc:14242}, in the tree just east of {npc:3341}"] = "",

	-- Step 23: Bael'dun fortress
	["Bael'dun fortress"] = "바엘던 요새",
	-- {npc:3414} General Twinbraid
	-- plural, as words: Bael'dun Soldiers = {npc:3376} Bael'dun Soldier
	["Stay on the outer western ramparts of Bael'dun fortress, where Bael'dun Soldiers (23-24) and Riflemen (24-25) drop all three items. Keep out of the central hall and bottom floor, where {npc:3414} (30) and his Officers stand.\nCareful: Riflemen (level 24-25) Shoot from 5-30 yd, so nearby ones can join a fight from range."] = "",

	-- Step 25: The flying machine
	["The flying machine"] = "비행 기계",
	-- {item:5021} Explosive Stick of Gann
	["The {item:5021} destroys the dwarves' flying machine, on its platform inside the dig site."] = "",

	-- Step 27: To Camp Taurajo
	-- {area:378} Camp Taurajo
	["To {area:378}"] = "{area:378}(으)로",
	-- {area:378} Camp Taurajo
	["North up the road to {area:378}: your hearthstone takes you there if it is ready."] = "길을 따라 북쪽 {area:378}(으)로 가십시오. 귀환석이 준비되었다면 그곳으로 데려다줍니다.",

	-- Step 32: Grunt Logmar
	-- {npc:5911} Grunt Logmar
	["{npc:5911}, beside the flight master"] = "",

	-- Step 33: Fly to Crossroads
	["Fly to Crossroads"] = "크로스로드로 비행",
	-- {area:378} Camp Taurajo
	["{area:378} flight master"] = "{area:378} 비행 조련사",

	-- Step 34: The Crossroads
	-- {npc:3429} Thork
	["{npc:3429}, at the top of the tower"] = "{npc:3429}, 탑 꼭대기",
	-- {npc:3428} Korran
	["{npc:3428}, west of the north gate"] = "북문 서쪽의 {npc:3428}",

	-- Step 35: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}(으)로 비행",
	["Crossroads flight master"] = "크로스로드 비행 조련사",

	-- Step 36: Sputtervalve
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442} stands beside the flight master you land at. His new orders go back to {npc:4201} on the {area:1076}, later in this guide."] = "{npc:3442}은(는) 착륙하는 곳의 비행 조련사 옆에 있습니다. 그의 새 명령서는 이 가이드 후반에 {area:1076}의 {npc:4201}에게 다시 가져갑니다.",
	-- {npc:3442} Sputtervalve · {quest:1094} Further Instructions · {npc:4201} Ziz Fizziks
	["{npc:3442}: {quest:1094}, from {npc:4201}"] = "{npc:3442}: {npc:4201}에게서 받은 {quest:1094}",
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442}: for {npc:4201}, on the way up the {area:1076}"] = "{npc:3442}: {area:1076}을(를) 오르는 길의 {npc:4201}에게",

	-- Step 37: Sputtervalve
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442} stands beside the flight master. His new orders go back to {npc:4201} on the {area:1076}, later in this guide."] = "{npc:3442}은(는) 비행 조련사 옆에 서 있습니다. 그의 새 명령은 이 가이드 후반에 {area:1076}의 {npc:4201}에게 돌아갑니다.",

	-- Step 38: Brewmaster Drohn
	-- {npc:3292} Brewmaster Drohn · {area:392} Ratchet
	["{npc:3292} stands beside the inn in {area:392}, a short walk west of the flight master."] = "",

	-- Step 39: Mebok Mizzyrix: Deepmoss Spider Eggs
	-- {npc:3446} Mebok Mizzyrix · {npc:3442} Sputtervalve
	["{npc:3446} stands beside the WANTED poster, a few steps from {npc:3442}."] = "",

	-- Step 40: Mebok Mizzyrix
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix
	["{area:718} quests still in your log: {npc:3446} stands beside the WANTED poster, Bigglefuzz on the dock by the flight master."] = "아직 퀘스트 목록에 있는 {area:718} 퀘스트: {npc:3446}은(는) 현상수배 전단 옆에, 비글퍼즈는 비행 조련사 옆 부두에 서 있습니다.",

	-- Step 41: Crane Operator Bigglefuzz
	-- {npc:3665} Crane Operator Bigglefuzz
	["{npc:3665}, on the dock"] = "부두의 {npc:3665}",

	-- Step 42: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak
	["Follow the road west past Regthar's bunkers: {npc:4049} camps beside it at the edge of Stonetalon."] = "길을 따라 서쪽으로 레그타르의 벙커를 지나가세요. {npc:4049}은(는) 돌발톱 산맥 가장자리의 길가에 야영하고 있습니다.",
	-- {npc:4049} Seereth Stonebreak · {npc:4074} XT:9 · {npc:4073} XT:4 · {npc:4201} Ziz Fizziks
	["{npc:4049}: {npc:4074} and {npc:4073} roam east of {npc:4201}, on the way back down from Sun Rock"] = "{npc:4049}: {npc:4074}와(과) {npc:4073}은(는) {npc:4201} 동쪽을 돌아다닙니다. 태양바위 은신처에서 내려오는 길에",

	-- Step 43: The road west
	["The road west"] = "",
	-- {npc:4049} Seereth Stonebreak
	["The road west past {npc:4049}'s camp"] = "{npc:4049}의 야영지를 지나 서쪽으로 가는 길",

	-- Step 44: Malaka'jin
	-- {npc:4049} Seereth Stonebreak · {npc:3995} Witch Doctor Jin'Zil · {area:2539} Malaka'jin · {area:1076} Webwinder Path
	["Follow the road on west past {npc:4049}'s camp into Stonetalon: {npc:3995} waits below ground in {area:2539}, at the foot of the {area:1076}."] = "길을 따라 계속 서쪽으로 {npc:4049}의 야영지를 지나 돌발톱 산맥으로 들어가세요. {npc:3995}은(는) {area:1076} 아래쪽, {area:2539}의 지하에서 기다립니다.",
	-- {npc:3995} Witch Doctor Jin'Zil
	["{npc:3995}, below ground"] = "{npc:3995}, 지하",

	-- Step 45: Ziz Fizziks
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:461} Windshear Crag · {npc:3442} Sputtervalve
	["Up the {area:1076} to {npc:4201}' hut, where the road forks east to {area:461}: {npc:3442}'s orders are for him."] = "{area:1076}을(를) 따라 {npc:4201}의 오두막으로 올라가십시오. 그곳에서 길이 동쪽 {area:461}(으)로 갈라집니다. {npc:3442}의 지시는 그에게 가는 것입니다.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, 내부",
	-- {npc:4201} Ziz Fizziks · {npc:4202} Gerenzo Wrenchwhistle · {area:461} Windshear Crag
	["{npc:4201}: {npc:4202}, at the top of the Venture Co. tower on {area:461}"] = "{npc:4201}: {area:461}의 투자개발회사 탑 꼭대기에 있는 {npc:4202}",
	-- {npc:4202} Gerenzo Wrenchwhistle · {npc:4049} Seereth Stonebreak · {area:461} Windshear Crag
	["Keep {npc:4202} (27) and {npc:4049}'s robots: {area:461} comes in one trip on the way back down from Sun Rock."] = "{npc:4202}(27)와(과) {npc:4049}의 로봇은 그대로 두세요. {area:461}은(는) 태양바위 은신처에서 내려오는 길에 한 번에 처리합니다.",

	-- Step 46: Sun Rock Retreat
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:460} Sun Rock Retreat
	["On up the {area:1076} from {npc:4201}' hut to {area:460}."] = "{npc:4201}의 오두막에서 {area:1076}을(를) 따라 {area:460}까지 계속 올라가세요.",
	-- {npc:11862} Tsunaman · {npc:12736} Je'neu Sancrea
	["{npc:11862}: {npc:12736} at Zoram'gar, next guide"] = "",
	-- {npc:11860} Maggran Earthbinder · {area:1718} Great Lift · {zone:1441} Thousand Needles
	["{npc:11860}: Grish is at the {area:1718}, on the next guide's way into {zone:1441}"] = "{npc:11860}: 그리쉬는 다음 가이드에서 {zone:1441}(으)로 가는 길의 {area:1718}에 있습니다",
	-- {npc:11860} Maggran Earthbinder
	-- plural, as words: Glittering Sunstones = {item:277936} Glittering Sunstone
	["{npc:11860}: Glittering Sunstones from the Bloodfury harpies"] = "{npc:11860}: 혈폭풍하피에게서 얻는 {item:277936}",
	-- {npc:4198} Braelyn Firehand
	["{npc:4198}, outside the gate"] = "정문 밖의 {npc:4198}",

	-- Step 47: Tammra Windfield
	-- {npc:11864} Tammra Windfield
	["{npc:11864} stands by the bonfire inside Sun Rock: Makaba's news that Kaya is alive is for her."] = "{npc:11864}은(는) 해바위 야영지 안의 모닥불 옆에 있습니다. 카야가 살아 있다는 마카바의 소식은 그녀에게 전할 것입니다.",

	-- Step 48: Gaea Seeds
	-- plural, as words: Gaea Seeds = {item:16205} Gaea Seed
	["Gaea Seeds"] = "가이아 씨앗",
	-- {area:464} Mirkfallon Lake
	-- plural, as words: Gaea Seeds = {item:16205} Gaea Seed
	["The Gaea Seeds lie in the grass around the southern shore of {area:464}, north of Sun Rock.\nCareful: Pridewings around the lake can aggro as a linked group."] = "",

	-- Step 49: Mirkweed
	-- {object:667362} Mirkweed · {area:464} Mirkfallon Lake
	-- plural, as words: Dried Mirkweed Piles = {object:667364} Dried Mirkweed Pile
	["The {object:667362} grows on the bottom of {area:464}, off the same southern shore: dive to the plants and the Dried Mirkweed Piles; both give pods. Watch your breath."] = "{object:667362}은(는) 같은 남쪽 기슭 앞, {area:464} 바닥에서 자랍니다. 물속으로 들어가 식물과 마른 수렁풀 더미를 찾으세요. 둘 다 꼬투리를 줍니다. 호흡에 주의하세요.",

	-- Step 50: Stonetalon Mountains: kill these as you meet them
	-- {zone:1442} Stonetalon Mountains
	["{zone:1442}: kill these as you meet them"] = "",
	-- {area:467} Stonetalon Peak
	-- plural, as words: Antlered Coursers = {npc:4018} Antlered Courser · Sap Beasts = {npc:4020} Sap Beast · Twilight Runners = {npc:4067} Twilight Runner · Fey Dragons = {npc:4016} Fey Dragon
	["Follow the road north toward {area:467}. Antlered Coursers graze along the way; the Sap Beasts, Twilight Runners and Fey Dragons roam the woods below the Peak, and the Cenarion druids hold the grove there."] = "길을 따라 북쪽의 {area:467}(으)로 가세요. 가는 길에 순록이 풀을 뜯고, 수액괴물, 황혼의 흑표범, 마룡은 봉우리 아래 숲을 돌아다니며, 세나리온 드루이드가 그곳 숲을 차지하고 있습니다.",

	-- Step 52: Braelyn Firehand: Ordanus
	-- {npc:4273} Keeper Ordanus · {area:426} Raynewood Retreat
	["{npc:4273} (29) stands at the top of the tower in {area:426} alongside several level 25-27 Cenarion guards that pull together: grouping up is advised. Skip it if you are alone."] = "",
	-- {npc:4198} Braelyn Firehand · {npc:4273} Keeper Ordanus · {area:426} Raynewood Retreat · {zone:1440} Ashenvale
	["{npc:4198}: {npc:4273} waits at {area:426} in {zone:1440}, next guide"] = "",

	-- Step 53: The Charred Vale: kill these as you meet them
	-- {area:465} The Charred Vale
	["{area:465}: kill these as you meet them"] = "{area:465}: 만나는 대로 처치하세요",
	-- {area:465} The Charred Vale · {item:16312} Incendrites
	-- plural, as words: Burning Destroyers = {npc:4038} Burning Destroyer · Scorched Basilisks = {npc:4041} Scorched Basilisk
	["{area:465} is south-west of Sun Rock, and its fire elementals drop {item:16312}. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches are level 27, and the valley floor is crowded."] = "",
	-- {item:277936} Glittering Sunstone
	["{item:277936}, from any Bloodfury harpy"] = "혈폭풍하피 누구에게서나 얻는 {item:277936}",
	-- plural, as words: Gaea Dirt Mounds = {object:177929} Gaea Dirt Mound
	["Gaea Dirt Mounds"] = "가이아 흙더미",

	-- Step 54: Sun Rock Retreat
	-- {npc:11861} Mor'rogal · {npc:11862} Tsunaman
	["{npc:11861}, beside {npc:11862}"] = "{npc:11862} 옆의 {npc:11861}",
	-- {npc:11862} Tsunaman
	["{npc:11862}, up on the ledge"] = "바위 턱 위의 {npc:11862}",

	-- Step 55: Shredding Machines
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:461} Windshear Crag · {npc:4074} XT:9 · {npc:4073} XT:4
	["Back down the {area:1076} to {npc:4201}' hut, then east along the road toward {area:461}: {npc:4074} patrols the road just east of the fork, {npc:4073} the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them."] = "{area:1076}을(를) 따라 {npc:4201}의 오두막으로 내려간 뒤, 길을 따라 동쪽 {area:461} 방향으로 가세요. {npc:4074}은(는) 갈림길 바로 동쪽 길을, {npc:4073}은(는) 더 북동쪽의 바위산 아래 비탈을 순찰합니다. 둘 다 홀로 다니는 벌목기 로봇이며 돌아다니니, 만날 때까지 길을 따라가세요.",

	-- Step 56: Gerenzo Wrenchwhistle
	-- {area:461} Windshear Crag · {npc:4073} XT:4 · {quest:1096} Gerenzo Wrenchwhistle
	["On east to {area:461}, past where {npc:4073} roams: {quest:1096} (27) stands at the top of the Venture Co. tower. Clear the Venture Co. on the way up. His Mechanical Arm is for Ziz."] = "{npc:4073}이(가) 돌아다니는 곳을 지나 동쪽 {area:461}(으)로 계속 가세요. {quest:1096}(27)은(는) 투자개발회사 탑 꼭대기에 서 있습니다. 올라가는 길의 투자개발회사 일꾼들을 처치하십시오. 그의 기계 팔은 지즈에게 가져갑니다.",
	-- {item:5736} Gerenzo's Mechanical Arm · {quest:1096} Gerenzo Wrenchwhistle
	["{item:5736}, from {quest:1096}"] = "{item:5736}: {quest:1096}에게서",

	-- Step 57: The Flying Machine Airport
	-- {zone:1456} Thunder Bluff
	["Zamah takes the fogger back at the next guide's {zone:1456} stop."] = "",
	-- {item:5638} Toxic Fogger · {object:19594} Venture Co. Copter Pad
	["Place the {item:5638} on the {object:19594}"] = "{object:19594}에 {item:5638} 놓기",

	-- Step 58: Ziz Fizziks
	-- {npc:4201} Ziz Fizziks · {area:2539} Malaka'jin
	["Back west to {npc:4201}' hut, on the way down to {area:2539}."] = "{area:2539}(으)로 내려가는 길에 서쪽 {npc:4201}의 오두막으로 돌아가십시오.",

	-- Step 59: Malaka'jin
	-- {area:1076} Webwinder Path · {area:2539} Malaka'jin
	["On down the {area:1076} to {area:2539}."] = "{area:1076}을(를) 따라 계속 {area:2539}(으)로 내려가십시오.",

	-- Step 60: Seereth Stonebreak
	-- {area:2539} Malaka'jin · {npc:4049} Seereth Stonebreak
	["East along the road from {area:2539} to {npc:4049}'s camp."] = "{area:2539}에서 길을 따라 동쪽으로 {npc:4049}의 야영지까지 가세요.",

	-- Step 61: Fly to Ratchet
	-- {area:378} Camp Taurajo · {area:392} Ratchet · {quest:873} Isha Awak
	["East along the road to the Crossroads (or hearth to {area:378}) and fly to {area:392}: {quest:873} (27) is on-level now."] = "",

	-- Step 62: Merchant Coast
	-- {quest:874} Mahren Skyseer · {area:392} Ratchet
	["{quest:874} camps on the shore south of {area:392}'s flight master."] = "",

	-- Step 63: Isha Awak
	-- {quest:873} Isha Awak · {area:391} Merchant Coast · {npc:3388} Mahren Skyseer
	-- was: ["{quest:873}, a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "큰 쓰레샤돈인 {quest:873}은(는) {npc:3388} 동쪽, {area:391} 앞바다 얕은 곳에서 헤엄칩니다."
	["{quest:873} (level 27), a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "",

	-- Step 64: The Tidus Stair
	-- {area:2897} Zoram'gar Outpost · {area:392} Ratchet
	["The next guide flies to {area:2897} from {area:392}'s flight master."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A short walk north of {npc:4073}, {quest:1096} (27) stands at the top of the Venture Co. tower on {area:461}: clear the Venture Co. on the way up. His Mechanical Arm is for Ziz."] = "{npc:4073}에서 북쪽으로 조금 걸어가면 {area:461}의 투자개발회사 탑 꼭대기에 {quest:1096}(27)이(가) 서 있습니다. 올라가는 길의 투자개발회사 일꾼들을 처치하십시오. 그의 기계 팔은 지즈에게 가져갑니다.",
	-- ["Assist {npc:261366}: stay by him when {npc:261367} and the {area:21} marines come up the ridge"] = "{npc:261366} 돕기: {npc:261367}와(과) {area:21} 해병이 능선을 올라오면 그의 곁에 있으세요",
	-- ["Back to the {area:380}"] = "{area:380}(으)로 돌아가기",
	-- ["Back west to {npc:4201}' hut, on the way to Sun Rock."] = "해바위 야영지로 가는 길에 서쪽 {npc:4201}의 오두막으로 돌아가십시오.",
	-- ["Bristleback camps"] = "뾰족털일족 야영지",
	-- ["Bruuz"] = "브루즈",
	-- ["Cast {spell:18960}. Tauren: join the two pendant halves at the {area:2362}, on the north-west shore of the lake, before you see {npc:11802} in {area:2361}."] = "{spell:18960}을(를) 시전하세요. 타우렌: {area:2361}의 {npc:11802}을(를) 만나기 전에 호수 북서쪽 기슭 {area:2362}에서 펜던트 두 조각을 합치세요.",
	-- ["Dogran is chained up in the quilboar camp west of the road."] = "도그란은 길 서쪽 가시멧돼지 야영지에 사슬로 묶여 있습니다.",
	-- ["Doras, the wind rider master, stands on the tower in the {object:172982}."] = "와이번 조련사 도라스는 {object:172982}의 탑 위에 있습니다.",
	-- ["Down the {area:458} to {area:378} again."] = "{area:458}을(를) 따라 다시 {area:378}(으)로 내려가십시오.",
	-- ["East across the plains toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "동쪽 평원을 가로질러 해안 쪽으로 가십시오. 도둑맞은 은은 {area:385} 북서쪽 랩터 둥지에 있습니다.",
	-- ["East to the {area:382}. {npc:3439} stands inside the Venture Co. camp; {npc:3445} carries the key."] = "동쪽 {area:382}(으)로 가십시오. {npc:3439}은(는) 투자개발회사 야영지 안에 있으며, {npc:3445}이(가) 열쇠를 가지고 있습니다.",
	-- ["Fill the {item:7766} at the quilboar watering hole"] = "가시멧돼지 물웅덩이에서 {item:7766} 채우기",
	-- ["Fizzule runs the Venture Co. camp at the east end of the {area:382}. He attacks strangers: target him and /salute before he does."] = "피줄은 {area:382} 동쪽 끝의 투자개발회사 야영지를 운영합니다. 낯선 이를 공격하니 먼저 대상으로 지정하고 /salute를 하십시오.",
	-- ["Fly back to the {area:380}. The next guide starts here and takes the road north to the {area:1703} and {zone:1440}."] = "{area:380}(으)로 비행해 돌아가십시오. 다음 가이드는 여기서 시작해 북쪽 길로 {area:1703}와(과) {zone:1440}(으)로 갑니다.",
	-- ["Fly to {area:1637} to train your level 20 ranks. {npc:3354} is in the {object:172958}, {npc:5892} in the {object:172957}."] = "{area:1637}(으)로 비행해 20레벨 기술을 수련하십시오. {npc:3354}은(는) {object:172958}에, {npc:5892}은(는) {object:172957}에 있습니다.",
	-- ["Fly to {area:1637} to train."] = "{area:1637}(으)로 비행해 수련하십시오.",
	-- ["Fly to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}."] = "{area:1638}(으)로 비행해 20레벨 기술을 수련하십시오. {npc:3033}은(는) {area:1639}에 있습니다.",
	-- ["Fly to {area:1638} first: two of its elders give quests worked on this guide's and the next guide's walks."] = "먼저 {area:1638}(으)로 비행하세요. 그곳의 장로 두 명이 이 가이드와 다음 가이드의 여정에서 진행할 퀘스트를 줍니다.",
	-- ["Fly to {area:1638} to train: {npc:3033} is on {area:1639}."] = "{area:1638}(으)로 비행해 수련하십시오. {npc:3033}은(는) {area:1639}에 있습니다.",
	-- ["Follow the {area:458} south to {area:378}."] = "{area:458}을(를) 따라 남쪽 {area:378}(으)로 가십시오.",
	-- ["From {area:2539} follow the road east to {npc:4049}'s camp, then south-east across the plains to {area:378}."] = "{area:2539}에서 길을 따라 동쪽으로 {npc:4049}의 야영지까지 간 뒤, 남동쪽으로 평원을 가로질러 {area:378}(으)로 가세요.",
	-- ["From {area:378} follow the road west through the gate into {zone:1412}, then north past {area:222} to {zone:1456}; a lift at the foot of the bluffs takes you up."] = "{area:378}에서 길을 따라 서쪽 관문을 지나 {zone:1412}(으)로 들어간 뒤, 북쪽으로 {area:222}을(를) 지나 {zone:1456}(으)로 가세요. 절벽 아래의 승강기를 타면 위로 올라갑니다.",
	-- ["From {npc:4201}' hut east along the road toward {area:461}: {npc:4074} patrols the road just east of the fork, {npc:4073} the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them."] = "{npc:4201}의 오두막에서 길을 따라 동쪽 {area:461} 방향으로 가세요. {npc:4074}은(는) 갈림길 바로 동쪽 길을, {npc:4073}은(는) 더 북동쪽의 바위산 아래 비탈을 순찰합니다. 둘 다 홀로 다니는 벌목기 로봇이며 돌아다니니, 만날 때까지 길을 따라가세요.",
	-- ["He gives you the {item:15826}"] = "그가 {item:15826}을(를) 줍니다",
	-- ["He offers {quest:1838} next (1838, level 30): it needs {area:1717} and sends you all over Kalimdor and the Eastern Kingdoms. The Warrior class guide {quest:1838} covers it."] = "다음으로 {quest:1838}(1838, 30레벨)을(를) 줍니다. {area:1717}이(가) 필요하며 칼림도어와 동부 왕국 곳곳을 돌아다니게 합니다. 전사 직업 가이드 {quest:1838}에서 다룹니다.",
	-- ["Hearth to the {area:380}"] = "{area:380}(으)로 귀환",
	-- ["Keep it: the {object:107045} is beside {area:272}"] = "보관하십시오: {object:107045}은(는) {area:272} 옆에 있습니다",
	-- ["Keep it: {npc:12696} in {zone:1440}, next guide"] = "보관하십시오: 다음 가이드의 {zone:1440}에 있는 {npc:12696}",
	-- ["Keep it: {npc:5875} in {zone:1454}, at the end of this guide"] = "보관하십시오: 이 가이드 마지막에 {zone:1454}의 {npc:5875}",
	-- ["Level 20"] = "20레벨",
	-- ["North to the {area:383}. {npc:3682} camps below the hills; {npc:261366}, the hermit on the ridge behind him, has work for you only once {npc:3682} sends you up."] = "북쪽 {area:383}(으)로 가십시오. {npc:3682}은(는) 언덕 아래에 야영하고 있으며, 그 뒤 능선의 은둔자 {npc:261366}은(는) {npc:3682}이 올려 보낸 뒤에만 일을 줍니다.",
	-- ["On the way back down the {area:458} to {area:378}: the Razormane Raiders among the Bristleback camps, either side of the road north of the camp, carry {item:277277}. Hand them to {npc:3432} on your last {area:380} stop."] = "{area:458}을(를) 따라 {area:378}(으)로 내려가는 길에: 야영지 북쪽 길 양쪽 뾰족털일족 야영지 사이의 서슬갈기 침략자가 {item:277277}을(를) 가지고 있습니다. 마지막으로 {area:380}에 들를 때 {npc:3432}에게 건네십시오.",
	-- ["Ride north from the {area:380} to {area:384} and fill the {item:15842} at the {object:19464}, then back to {npc:3448} in the {area:380}. No {skill:182}? {npc:3490} beside him sells {item:2449}, three at a time until he restocks."] = "{area:380}에서 북쪽 {area:384}(으)로 가서 {object:19464}에서 {item:15842}을(를) 채운 뒤, {area:380}의 {npc:3448}에게 돌아가십시오. {skill:182}이(가) 없다면 옆의 {npc:3490}이(가) {item:2449}을(를) 판매합니다. 재입고될 때까지 한 번에 세 개입니다.",
	-- ["Savannah Patriarchs roam the plains east of the hills, and the Sprung Traps lie among them. {quest:876} leads the Witchwing harpies in the hills to the west."] = "우두머리 사바나 사자가 언덕 동쪽 평원을 돌아다니며, 용수철 덫은 그들 사이에 있습니다. {quest:876}이(가) 서쪽 언덕의 칼날바람하피를 이끕니다.",
	-- ["South of Camp Taurajo the Silithid Mounds dot the {area:390}; the eggs lie in them, and Silithid Swarmers come out to defend them. Silithid Harvesters are rare: if you see one, kill it for its head."] = "타우라조 야영지 남쪽 {area:390}에 실리시드 흙더미가 흩어져 있습니다. 알은 그 안에 있으며, 우두머리 실리시드가 나와 지킵니다. 여왕 실리시드는 드무니 보이면 처치해 머리를 얻으십시오.",
	-- ["South of Camp Taurajo, on the road to {npc:3341}, the Silithid Mounds dot the {area:390}; the eggs lie in them, and Silithid Swarmers come out to defend them.\nCareful: Silithid Swarmers in the area release many tiny adds that interrupt spells; damage shields such as Thorns kill them in one hit."] = "타우라조 야영지 남쪽, {npc:3341}에게 가는 길의 {area:390}에 실리시드 흙더미가 흩어져 있습니다. 알은 그 안에 있으며, 우두머리 실리시드가 나와 지킵니다.\n주의: 이 지역의 우두머리 실리시드는 주문을 방해하는 작은 몹을 여럿 풀어놓습니다. 가시 같은 피해 보호막이면 한 방에 죽습니다.",
	-- ["South-west of Sun Rock lies the burned {area:465}. Plant the Gaea Seeds in the dirt mounds on the valley floor; the fire elementals drop {item:16312}. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: the Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches here are level 27 and the valley floor is crowded: pull one at a time and keep to its edges."] = "해바위 야영지 남서쪽에 불타 버린 {area:465}이(가) 있습니다. 골짜기 바닥의 흙더미에 가이아 씨앗을 심으세요. 불의 정령은 {item:16312}을(를) 떨어뜨립니다. 혈폭풍하피와 복병은 북쪽에, 암살자와 약탈자는 남쪽에 둥지를 틀고 있습니다. 주의: 이곳의 불타는 파괴자, 그을린 바실리스크, 혈폭풍 폭풍마녀는 27레벨이고 골짜기 바닥은 붐빕니다. 하나씩 끌어오고 가장자리로 다니세요.",
	-- ["Stay stealthed: {npc:7287} carries the key to the tower; Gallywix and his lockbox are at the top. Gallywix is elite: grouping up is advised."] = "은신을 유지하십시오. {npc:7287}이(가) 탑 열쇠를 가지고 있으며, 갤리윅스와 금고는 꼭대기에 있습니다. 갤리윅스는 정예이므로 파티를 권장합니다.",
	-- ["Sunscale Scytheclaws hunt the plains south of the {area:380}, around the {area:1697}; they drop the horns. Hand them in on your next pass through {area:392}."] = "갈퀴발톱 열대초원랩터가 {area:380} 남쪽, {area:1697} 주변 평원에서 사냥하며 뿔을 떨어뜨립니다. 다음에 {area:392}을(를) 지날 때 제출하십시오.",
	-- ["Tauren: the {npc:11957} waits on the southern hill above the bridge. Skyborne: the {npc:272054} stands south of the twin bridges. Then the dens east of the lake: leave your form, click the statue at the entrance for five minutes of stealth, keep clear of the spirits inside and take one of each relic; the {item:280680} lies at the foot of the white cat statue."] = "타우렌: {npc:11957}은(는) 다리 위 남쪽 언덕에서 기다립니다. 스카이본: {npc:272054}은(는) 쌍둥이 다리 남쪽에 있습니다. 그다음 호수 동쪽 굴로 가십시오. 변신을 풀고, 입구의 석상을 클릭해 5분간 은신하고, 안의 혼령을 피해 유물을 하나씩 가져가십시오. {item:280680}은(는) 흰 살쾡이 석상 아래에 있습니다.",
	-- ["The Bael'dun Soldiers, Riflemen and Officers guard the fortress on the east side of the dig; all three items drop from them."] = "바엘던 병사, 소총병, 장교가 발굴 현장 동쪽의 요새를 지킵니다. 세 아이템 모두 그들이 떨어뜨립니다.",
	-- ["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. Every Bristleback drops a tusk; {npc:3432}'s wife lies at the north edge. Keep one {item:5075}. {quest:883}, a grey kodo, sometimes wanders here: his hoof starts a quest."] = "뾰족털일족 가시멧돼지 야영지가 {area:378} 북쪽 평원, {area:458} 양쪽에 퍼져 있습니다. 모든 뾰족털일족이 엄니를 떨어뜨리며, {npc:3432}의 아내는 북쪽 가장자리에 쓰러져 있습니다. {item:5075} 하나를 보관하십시오. 회색 코도 {quest:883}이(가) 가끔 이곳을 돌아다니며, 그 발굽으로 퀘스트가 시작됩니다.",
	-- ["The Venture Co. Overseers and Enforcers at the mine in the north-east corner of the zone drop the {item:5097}."] = "지역 북동쪽 구석 광산의 투자개발회사 감독과 투자개발회사 집행자가 {item:5097}을(를) 떨어뜨립니다.",
	-- ["The antennae vanish fifteen minutes after they drop, so gather them now, on the way back north: kill the Silithid Swarmers and Creepers at the {area:390}' mounds until you have five, then hearth to {area:378} straight away."] = "더듬이는 떨어진 지 15분 후에 사라지니 북쪽으로 돌아가는 길에 지금 모으십시오. {area:390} 흙더미의 우두머리 실리시드와 독침 실리시드를 다섯 개가 될 때까지 처치한 뒤 곧바로 {area:378}(으)로 귀환하십시오.",
	-- ["The dwarves' flying machine sits on its platform inside the dig site."] = "드워프의 비행 기계는 발굴 현장 안 발판 위에 있습니다.",
	-- ["The dwarves' flying machine sits on its platform inside the dig site. Use the {item:5021} that {npc:3341} gave you on it."] = "드워프의 비행 기계는 발굴 현장 안 발판 위에 있습니다. {npc:3341}이(가) 준 {item:5021}을(를) 그 위에 사용하세요.",
	-- ["The level-20 class quests in {zone:1454} ({npc:3354}, {npc:5892}, the Warlock and Rogue trainers) are only offered from level 20, so finish the level here before you fly. The Thunderhawk Hatchlings (18) on the plains south-west of the {area:380} and the Kolkar (14-15) at the {area:388} are the nearest mobs worth killing; you need well under a level."] = "{zone:1454}의 20레벨 직업 퀘스트({npc:3354}, {npc:5892}, 흑마법사와 도적 상급자)는 20레벨부터만 제공되니 비행하기 전에 여기서 레벨을 마치십시오. {area:380} 남서쪽 평원의 새끼 천둥매(18)와 {area:388}의 콜카르일족(14-15)이 가장 가까운 사냥감입니다. 필요한 경험치는 한 레벨보다 훨씬 적습니다.",
	-- ["The next guide flies to {area:2897}: hearth to {area:378} if your hearthstone is ready, or walk on east to the Crossroads' flight master."] = "다음 가이드는 {area:2897}(으)로 비행합니다. 귀환석이 준비되었다면 {area:378}(으)로 귀환하고, 아니면 동쪽 크로스로드의 비행 조련사까지 걸어가십시오.",
	-- ["The pirates camp on the beach south of {area:392}; {npc:3467} stands at its southern end."] = "해적들은 {area:392} 남쪽 해변에 야영하며, {npc:3467}은(는) 남쪽 끝에 있습니다.",
	-- ["The {area:2363}"] = "{area:2363}",
	-- ["The {area:380}"] = "{area:380}",
	-- ["The {area:383}"] = "{area:383}",
	-- ["The {object:172960} is the canyon under the {object:172982}."] = "{object:172960}은(는) {object:172982} 아래 협곡입니다.",
	-- ["The {object:177790} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177790}은(는) {area:382} 북쪽 가장자리, 투자개발회사 탑 옆에 있습니다. {quest:30}용 {item:15883}이(가) 들어 있습니다.",
	-- ["The {object:177792} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177792}은(는) {area:382} 북쪽 가장자리, 투자개발회사 탑 옆에 있습니다. {quest:30}용 {item:15883}이(가) 들어 있습니다.",
	-- ["The {object:19594} is the platform just south-east of {npc:4202}'s tower: place Zamah's {item:5638} on it. Zamah takes it back on the next guide's {zone:1456} stop."] = "{object:19594}은(는) {npc:4202}의 탑 바로 남동쪽에 있는 발판입니다. 자마의 {item:5638}을(를) 그 위에 놓으세요. 자마의 퀘스트는 다음 가이드에서 {zone:1456}에 들를 때 제출합니다.",
	-- ["Thunderhawk Cloudscrapers circle over the same plains south of the camp."] = "비단천둥매가 야영지 남쪽 같은 평원 위를 맴돕니다.",
	-- ["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard, roams among them: his Tailspike starts a quest."] = "천둥꼬리도마뱀이 {area:378} 바로 남쪽 평원에서 풀을 뜯습니다. 파란 천둥꼬리도마뱀 {quest:884}이(가) 그 사이를 돌아다니며, 그 꼬리가시로 퀘스트가 시작됩니다.",
	-- ["To {zone:1456}"] = "{zone:1456}(으)로",
	-- ["Twitching Antennae"] = "꿈틀거리는 더듬이",
	-- ["Twitching Antennae from the silithid"] = "실리시드에게서 꿈틀거리는 더듬이",
	-- ["Venture Co. tower"] = "투자개발회사 탑",
	-- ["West from {npc:4201}' hut to {area:460}."] = "{npc:4201}의 오두막에서 서쪽 {area:460}(으)로 가세요.",
	-- ["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885}, a rare red wind serpent, flies over the ridge: its feather starts a quest.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "갠 서쪽의 {area:1701}은(는) 서슬갈기일족이 차지하고 있습니다. {npc:3436}은(는) 동쪽에, {npc:3434}은(는) 남쪽에, {npc:3435}은(는) 서쪽 끝에 있습니다. 로크(25)와 서슬갈기일족 광전사(24-25)는 몇 레벨 높습니다. 희귀 정예 {npc:5859}이(가) 가끔 능선을 걸으니 피하십시오. 서슬갈기일족 길잡이와 정찰꾼이 기습용 단검을, 점쟁이가 마법봉을, 광전사가 전투용 방패를 떨어뜨립니다. 희귀한 붉은 바람뱀 {quest:885}이(가) 능선 위를 날며, 그 깃털로 퀘스트가 시작됩니다.\n주의: 서슬갈기일족 정찰꾼은 은신한 채 돌아다니며 {spell:1752}(으)로 공격하므로, 예고 없이 싸움에 합류할 수 있습니다.",
	-- ["Wizzlecrank drives his shredder out of the camp: stay with him and kill whatever attacks him. {npc:3442} takes it in {area:392}."] = "위즐크랭크가 벌목기를 몰고 야영지를 빠져나갑니다. 함께 있으면서 공격하는 적을 처치하십시오. {area:392}의 {npc:3442}이(가) 받습니다.",
	-- ["grind on Thunderhawk Hatchlings south-west of the {area:380}"] = "{area:380} 남서쪽에서 새끼 천둥매 사냥",
	-- ["{area:385}, on the coast further south. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls, and they are why the hold waits until now."] = "더 남쪽 해안의 {area:385}입니다. 테라모어 해병과 테라모어 치료사(15-16)가 훈장을 떨어뜨립니다. {npc:3393}(20)와(과) 포수 둘(19)이 요새 안과 성벽 위에 있어 지금까지 미뤘습니다.",
	-- ["{item:15852}: Lost Barrens Kodos on the plains around the Kolkar camp"] = "{item:15852}: 콜카르일족 야영지 주변 평원의 길잃은 황무지 코도",
	-- ["{item:15885}: use a half at the {area:2362}"] = "{item:15885}: {area:2362}에서 조각을 사용하십시오",
	-- ["{item:2449} from {npc:3490}; herbalists pick it on the plains"] = "{npc:3490}에게서 {item:2449}. 약초채집가는 평원에서 채집하십시오",
	-- ["{item:2449}: herbalists pick it here"] = "{item:2449}: 약초채집가는 여기서 채집하십시오",
	-- ["{npc:11798} in {area:2361} flies druids there"] = "{area:2361}의 {npc:11798}이(가) 드루이드를 그곳으로 태워 줍니다",
	-- ["{npc:11802}: the welcome from {npc:3033}"] = "{npc:11802}: {npc:3033}이(가) 보낸 환영 인사",
	-- ["{npc:12296}: use the {item:15826} on them; they roam the plains all around the {area:380}"] = "{npc:12296}: {item:15826}을(를) 사용하십시오. {area:380} 주변 평원 곳곳을 돌아다닙니다",
	-- ["{npc:209797} swims in the harbour just off {area:392}'s docks. {npc:209797} is elite: grouping up is advised."] = "{npc:209797}은(는) {area:392} 부두 바로 앞 항구에서 헤엄칩니다. {npc:209797}은(는) 정예이므로 파티를 권장합니다.",
	-- ["{npc:2391} in {area:272} teaches Poisons: keep it"] = "{area:272}의 {npc:2391}이(가) 독 조제를 가르칩니다: 보관하세요",
	-- ["{npc:2391} in {area:272} teaches {spell:2842}: keep it"] = "{area:272}의 {npc:2391}이(가) {spell:2842}을(를) 가르칩니다: 보관하세요",
	-- ["{npc:246344} teaches Paladins in {area:1638}. You have no flight path there yet: fly to {area:378}, ride west through {zone:1412} and up a lift, and take the flight path from {npc:2995} on the central rise."] = "{npc:246344}은(는) {area:1638}에서 성기사를 가르칩니다. 아직 그곳 비행 경로가 없으니 {area:378}(으)로 비행한 뒤 서쪽으로 {zone:1412}을(를) 지나 승강기를 타고 올라가, 중앙 언덕의 {npc:2995}에게서 비행 경로를 얻으십시오.",
	-- ["{npc:262119} and his marines hold the wrecked caravan south of {npc:261366}."] = "{npc:262119}와(과) 해병들이 {npc:261366} 남쪽의 부서진 대상단을 차지하고 있습니다.",
	-- ["{npc:3238}, on the plain between {npc:3341} and the ridge"] = "{npc:3238}, {npc:3341}와(과) 능선 사이 평원",
	-- ["{npc:3341} waits in a small camp further south, on the road toward {area:359}."] = "{npc:3341}은(는) 더 남쪽, {area:359}(으)로 가는 길가의 작은 야영지에서 기다립니다.",
	-- ["{npc:3389} stands at the Kolkar watch post just west of the {area:380}."] = "{npc:3389}은(는) {area:380} 바로 서쪽의 콜카르일족 감시 초소에 있습니다.",
	-- ["{npc:3394} stands in the Kolkar camp north-west of {npc:3389}."] = "{npc:3394}은(는) {npc:3389} 북서쪽 콜카르일족 야영지에 있습니다.",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the {area:380}."] = "{npc:3395}은(는) {area:380} 남동쪽 {area:388}의 콜카르일족 사이를 걷습니다.",
	-- ["{npc:3396} leads the Kolkar on the west shore of {area:387}, south of {npc:3389}. Hand his head to {npc:3389} on your last {area:380} stop."] = "{npc:3396}은(는) {npc:3389} 남쪽, {area:387} 서쪽 기슭의 콜카르일족을 이끕니다. 마지막으로 {area:380}에 들를 때 머리를 {npc:3389}에게 건네십시오.",
	-- ["{npc:3401} stands in the {object:172960}. Target him and type /salute to finish {quest:2460}."] = "{npc:3401}은(는) {object:172960}에 있습니다. 그를 대상으로 지정하고 /salute를 입력해 {quest:2460}을(를) 완료하십시오.",
	-- ["{npc:3428}: the eggs are in the {area:390}, later"] = "{npc:3428}: 알은 나중에 {area:390}에서",
	-- ["{npc:3429}. Keep it: Kadrak at the {area:1703}, next guide"] = "{npc:3429}. 보관하십시오: 다음 가이드의 {area:1703}에 있는 카드라크",
	-- ["{npc:3432} offers {quest:95774} once {quest:4921} is handed in"] = "{quest:4921}을(를) 제출하면 {npc:3432}이(가) {quest:95774}을(를) 줍니다",
	-- ["{npc:3442}, beside the wind rider master. Keep it: {quest:1483} is in Stonetalon, later"] = "{npc:3442}, 와이번 조련사 옆. 보관하십시오: {quest:1483}은(는) 나중에 돌발톱 산맥에서 합니다",
	-- ["{npc:3453}, on the dock"] = "{npc:3453}, 부두",
	-- ["{npc:3465} is chained inside the hold. Talk to him to start the escort and stay close: Theramore soldiers attack on the way out. He walks you back to {area:392}."] = "{npc:3465}은(는) 요새 안에 사슬로 묶여 있습니다. 대화해 호위를 시작하고 가까이 있으십시오. 나가는 길에 테라모어 병사가 공격합니다. 그가 {area:392}까지 함께 걸어갑니다.",
	-- ["{npc:4049}: {npc:4074} and {npc:4073} roam east of {npc:4201}, on the way up"] = "{npc:4049}: {npc:4074}와(과) {npc:4073}은(는) 올라가는 길에 {npc:4201} 동쪽을 돌아다닙니다",
	-- ["{npc:4197} lives in {area:2539}, the troll village just inside Stonetalon at the end of the road west from {npc:3389}."] = "{npc:4197}은(는) {npc:3389}에서 서쪽으로 가는 길 끝, 돌발톱 산맥 입구의 트롤 마을 {area:2539}에 삽니다.",
	-- ["{npc:4198}'s next quest, Ordanus, is on the Alliance side of {zone:1440}. Skip it."] = "{npc:4198}의 다음 퀘스트인 오르다누스는 {zone:1440}의 얼라이언스 지역에 있습니다. 건너뛰세요.",
	-- ["{npc:5875} stands in the {object:172960}. Use {item:6626} on the summoning circle there and defeat the succubus to bind her."] = "{npc:5875}은(는) {object:172960}에 있습니다. 그곳 소환진에서 {item:6626}을(를) 사용하고 서큐버스를 쓰러뜨려 속박하십시오.",
	-- ["{npc:5878} camps beside the road east of the {area:380}."] = "{npc:5878}은(는) {area:380} 동쪽 길가에 야영하고 있습니다.",
	-- ["{npc:5899}, just west of {npc:3341}"] = "{npc:5899}, {npc:3341} 바로 서쪽",
	-- ["{npc:5901} waits on the hill south of {area:392}, on your way north."] = "{npc:5901}은(는) 북쪽으로 가는 길, {area:392} 남쪽 언덕에서 기다립니다.",
	-- ["{npc:5909}, a few steps away"] = "{npc:5909}, 몇 걸음 떨어진 곳",
	-- ["{npc:6018} stands in the {object:172961}, on the city's west side."] = "{npc:6018}은(는) 도시 서쪽 {object:172961}에 있습니다.",
	-- ["{npc:6018}: {npc:4606} in the {zone:1458}, two guides on"] = "{npc:6018}: 두 가이드 뒤 {zone:1458}의 {npc:4606}",
	-- ["{object:3972} poster"] = "{object:3972} 게시판",
	-- ["{quest:2458}: {npc:7233}, by the {area:382}"] = "{quest:2458}: {area:382} 옆의 {npc:7233}",
	-- ["{quest:873}, a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "큰 쓰레샤돈인 {quest:873}은(는) {npc:3388} 동쪽, {area:391} 앞바다 얕은 곳에서 헤엄칩니다.",
	-- ["{quest:882}, a big Sunscale raptor, hunts the plains north of the road from {area:392} to the {area:380}."] = "큰 열대초원랩터 {quest:882}이(가) {area:392}에서 {area:380}(으)로 가는 길 북쪽 평원에서 사냥합니다.",
	-- ["{zone:1454} flight master"] = "{zone:1454} 비행 조련사",
	-- ["{zone:1456} first: two of its elders give quests worked on this guide's and the next guide's walks. Fly to {area:378}; from there it is a walk west into {zone:1412} and north to the bluffs, and {zone:1456}'s flight path brings you straight back to {area:378}, where the southern {zone:1413} begin."] = "먼저 {zone:1456}부터 들르세요. 그곳의 장로 두 명이 이 가이드와 다음 가이드의 여정에서 진행할 퀘스트를 줍니다. {area:378}(으)로 비행한 뒤, 그곳에서 서쪽으로 걸어 {zone:1412}에 들어가 북쪽 절벽으로 가세요. {zone:1456}의 비행 경로를 이용하면 남쪽 {zone:1413}이(가) 시작되는 {area:378}(으)로 바로 돌아올 수 있습니다.",
	-- ["{zone:1456}'s central rise"] = "{zone:1456}의 중앙 언덕",
}
