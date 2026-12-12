-- Korean (koKR): the guide forever/horde/undead/01-tirisfal-glades (forever/horde/undead/01-tirisfal-glades.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Undertaker Mordo
	-- {area:154} Deathknell · {npc:1568} Undertaker Mordo
	["You rise in the crypt at the south end of {area:154}. {npc:1568} waits just outside."] = "{area:154} 남쪽 끝의 지하실에서 깨어납니다. {npc:1568}이(가) 바로 밖에서 기다립니다.",

	-- Step 2: Shadow Priest Sarvis
	-- {area:154} Deathknell
	["Follow the path north into {area:154}; Sarvis stands in front of the church."] = "길을 따라 북쪽 {area:154}(으)로 가세요. 어둠의사제 사비스가 교회 앞에 서 있습니다.",
	["Inside"] = "내부",

	-- Step 3: Mindless Zombies
	-- plural, as words: Mindless Zombies = {npc:1501} Mindless Zombie
	["Mindless Zombies"] = "넋 나간 좀비",
	["The zombies shamble around the graveyard and the houses just east of the church."] = "좀비는 교회 바로 동쪽의 묘지와 집 주변을 배회합니다.",

	-- Step 4: Shadow Priest Sarvis
	-- {npc:1569} Shadow Priest Sarvis · {npc:244808} Aramis Hammerhand
	["{npc:1569}: the scroll for {npc:244808}"] = "{npc:1569}: {npc:244808}에게 줄 두루마리",
	-- {npc:1661} Novice Elreth
	["{npc:1661}, beside the church; inside"] = "교회 옆의 {npc:1661}, 안",
	-- {npc:2119} Dannal Stern
	["{npc:2119}, the warrior trainer; inside"] = "전사 상급자 {npc:2119}, 안",
	-- {npc:2122} David Trias
	["{npc:2122}, the rogue trainer"] = "도적 상급자 {npc:2122}",
	-- {npc:2123} Dark Cleric Duesten
	["{npc:2123}, the priest trainer in the church"] = "교회 안의 사제 상급자 {npc:2123}",
	-- {npc:2124} Isabella
	["{npc:2124}, the mage trainer, in the church"] = "교회 안의 마법사 상급자 {npc:2124}",
	-- {npc:2126} Maximillion
	["{npc:2126}, the warlock trainer"] = "흑마법사 상급자 {npc:2126}",
	-- {area:154} Deathknell
	["The {area:154} trainers stand around the church"] = "{area:154}의 상급자들은 교회 주변에 있습니다",

	-- Step 5: Injured Deathguard
	-- {quest:90902} Rediscovering the Light · {npc:259377} Injured Deathguard · {spell:635} Holy Light
	["{quest:90902}: the {npc:259377} lie around the church. Heal five of them with {spell:635}."] = "{quest:90902}: {npc:259377}이(가) 교회 주변에 누워 있습니다. 그중 5명을 {spell:635}(으)로 치유하세요.",

	-- Step 6: Deathknell: kill these as you meet them
	-- {area:154} Deathknell
	["{area:154}: kill these as you meet them"] = "{area:154}: 만나는 대로 처치하세요",
	-- {area:154} Deathknell · {npc:1661} Novice Elreth
	-- plural, as words: Rattlecage Skeletons = {npc:1890} Rattlecage Skeleton · Young Scavengers = {npc:1508} Young Scavenger · Ragged Scavengers = {npc:1509} Ragged Scavenger · Mangy Duskbats = {npc:1513} Mangy Duskbat
	["Rattlecage Skeletons wander the ruined houses in the north half of {area:154}. Young Scavengers and Duskbats roam all around the village; the Ragged Scavengers and Mangy Duskbats are on its east side. {npc:1661} wants their paws and wings: kill them as you meet them while you clear the skeletons."] = "덜그럭거리는 해골은 {area:154} 북쪽의 폐허가 된 집들을 배회합니다. 새끼 승냥이와 그늘박쥐는 마을 곳곳을 돌아다니고, 승냥이와 병든 그늘박쥐는 마을 동쪽에 있습니다. {npc:1661}은(는) 그들의 발과 날개를 원합니다. 해골을 처치하면서 만나는 대로 처치하세요.",

	-- Step 7: Back to the church
	["Back to the church"] = "교회로 돌아가기",
	-- {npc:1661} Novice Elreth
	["{npc:1661}, inside"] = "{npc:1661}, 내부",
	-- {npc:244808} Aramis Hammerhand · {spell:635} Holy Light · {npc:259377} Injured Deathguard
	["{npc:244808}: {spell:635}, once five {npc:259377} are healed"] = "{npc:244808}: {spell:635}, {npc:259377} 다섯 명을 치유하면 한 번",
	-- {npc:1569} Shadow Priest Sarvis
	["{npc:1569}, inside"] = "{npc:1569}, 내부",
	-- {npc:244808} Aramis Hammerhand
	["{npc:244808}, inside"] = "{npc:244808}, 내부",
	-- {npc:1570} Executor Arren
	["{npc:1570}, in the church"] = "교회 안의 {npc:1570}",

	-- Step 8: Scavenging Deathknell
	-- {object:164662} Equipment Boxes · {area:154} Deathknell
	["The {object:164662} lie beside the ruined houses in the north of {area:154}."] = "{object:164662}은(는) {area:154} 북쪽의 폐허가 된 집 옆에 있습니다.",

	-- Step 9: Back to Deathknell
	-- {area:154} Deathknell
	["Back to {area:154}"] = "{area:154}(으)로 돌아가기",

	-- Step 10: The Frightened Paladin
	-- {npc:246143} Frightened Paladin
	["The {npc:246143}"] = "{npc:246143}",
	-- {quest:91208} Coming to Terms · {npc:246143} Frightened Paladin · {area:155} Night Web's Hollow
	["{quest:91208}: the {npc:246143} fled into the hills west of the church, on the way to {area:155}."] = "{quest:91208}: {npc:246143}은(는) {area:155}(으)로 가는 길, 교회 서쪽 언덕으로 도망쳤습니다.",
	-- {npc:246143} Frightened Paladin
	["Offer aid to the {npc:246143}"] = "{npc:246143}에게 도움을 주세요",

	-- Step 11: Night Web's Hollow
	-- {npc:271961} Webbed Forsaken
	-- plural, as words: Young Night Web Spiders = {npc:1504} Young Night Web Spider · Night Web Spiders = {npc:1505} Night Web Spider
	["Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the cocooned {npc:271961} are inside.\nCareful: A low-level character can die quickly if it pulls several Night Web Spiders in the cave at the same time."] = "서쪽으로 가 동굴로 들어가세요. 새끼 검은그물거미는 바깥에 앉아 있고, 검은그물거미와 명에 싸인 {npc:271961}은(는) 안에 있습니다.\n주의: 저레벨 캐릭터가 동굴에서 검은그물거미 여러 마리를 동시에 끌어당기면 빨리 죽을 수 있습니다.",
	["Below ground"] = "지하",
	["attack the cocoons inside the cave to free them; below ground"] = "동굴 안의 고치를 공격해 그들을 풀어 주세요; 지하",
	-- {npc:271961} Webbed Forsaken
	["Free the {npc:271961}"] = "{npc:271961} 풀어 주기",

	-- Step 13: The Scarlet farm
	["The Scarlet farm"] = "붉은십자군 농장",
	-- {area:154} Deathknell · {npc:1919} Samuel Fipps · {quest:6395} Marla's Last Wish
	-- plural, as words: Scarlet Converts = {npc:1506} Scarlet Convert
	["The Scarlet Converts and Initiates hold the farm east of {area:154}. {npc:1919} wanders between the farmhouses: his remains are for {quest:6395}."] = "붉은십자군 순례자와 견습마법사가 {area:154} 동쪽 농장을 차지하고 있습니다. {npc:1919}은(는) 농가 사이를 돌아다닙니다. 그의 유해는 {quest:6395}에 필요합니다.",
	-- {item:16333} Samuel's Remains · {npc:1919} Samuel Fipps
	["{item:16333}, from {npc:1919}"] = "{npc:1919}에게서 {item:16333}",

	-- Step 14: Marla's Grave
	-- {object:178090} Marla's Grave · {area:154} Deathknell
	["{object:178090} is in the {area:154} graveyard, beside the church."] = "{object:178090}은(는) 교회 옆 {area:154} 묘지에 있습니다.",

	-- Step 16: Meven Korgal
	-- {npc:1667} Meven Korgal
	["{npc:1667} stands at the south end of the Scarlet farm.\nCareful: He is flanked by two Scarlet guards, one a convert and the other an initiate, who may join the fight."] = "{npc:1667}은(는) 붉은십자군 농장 남쪽 끝에 서 있습니다.\n주의: 그는 붉은십자군 경비병 둘, 하나는 개종자, 다른 하나는 입회자가 옆에 있고 전투에 합류할 수 있습니다.",

	-- Step 18: Dark Cleric Duesten
	-- {npc:2123} Dark Cleric Duesten · {npc:2129} Dark Cleric Beryl · {area:159} Brill · {spell:613} Lesser Heal
	["{npc:2123}, the priest trainer in the church, sends you to {npc:2129} in {area:159}. Train {spell:613} (Rank 2) from him now: the wounded guard Beryl sends you to needs it."] = "교회 안의 사제 상급자 {npc:2123}이(가) {area:159}의 {npc:2129}에게 보냅니다. 지금 그에게서 {spell:613}(2레벨)을 배우세요. 베릴이 보내는 부상당한 경비병에게 필요합니다.",
	-- {npc:2123} Dark Cleric Duesten · {npc:2129} Dark Cleric Beryl · {area:159} Brill
	["{npc:2123}: for {npc:2129} in {area:159}"] = "{npc:2123}: {area:159}의 {npc:2129}에게",

	-- Step 19: Solliden Farmstead
	-- {area:154} Deathknell · {npc:6784} Calvin Montague · {area:156} Solliden Farmstead · {npc:1519} Deathguard Simmer
	["Leave {area:154} by the road north-east. {npc:6784} stands by the farmhouse at the {area:156}; {npc:1519} stands by the road just past it."] = "북동쪽 길로 {area:154}을(를) 떠나세요. {npc:6784}은(는) {area:156}의 농가 옆에 서 있고, {npc:1519}은(는) 그 바로 너머 길가에 서 있습니다.",

	-- Step 20: Level 6
	["Level 6"] = "레벨 6",
	-- plural, as words: Tirisfal Farmers = {npc:1934} Tirisfal Farmer · Scarlet Warriors = {npc:1535} Scarlet Warrior · Decrepit Darkhounds = {npc:1547} Decrepit Darkhound
	["Top up here to level 6 before the pumpkins: the Tirisfal Farmers and Scarlet Warriors in the fields are 6-7. The Decrepit Darkhounds (5-6) roam the hills just east of the farm."] = "호박을 하기 전에 여기서 레벨 6까지 채우세요. 들판의 티리스팔 농부와 붉은십자군 전사는 6-7레벨입니다. 광포한 암흑사냥개(5-6)는 농장 바로 동쪽 언덕을 돌아다닙니다.",
	-- {npc:1547} Decrepit Darkhound
	["grind on {npc:1547}"] = "{npc:1547} 사냥",

	-- Step 21: Tirisfal Pumpkins
	-- plural, as words: Tirisfal Pumpkins = {object:375} Tirisfal Pumpkin
	["Tirisfal Pumpkins"] = "티리스팔 호박",
	-- {npc:1936} Farmer Solliden
	["The pumpkins grow in the Scarlet-held fields just north-west of the farmhouse.\nCareful: Farmers stand close to the pumpkins, so you can pull more than one at once. Scarlet mobs are found around the edges of the farm and a bit to the northwest. {npc:1936} (8, rare) walks the field."] = "호박은 농가 바로 북서쪽, 붉은십자군이 차지한 밭에서 자랍니다.\n주의: 농부들이 호박 가까이에 서 있어 한 번에 여럿을 끌 수 있습니다. 붉은십자군은 농장 가장자리와 약간 북서쪽에 있습니다. {npc:1936}(8, 희귀)이(가) 밭을 걸어 다닙니다.",

	-- Step 22: Gordo
	-- {npc:10666} Gordo · {area:166} Cold Hearth Manor · {area:159} Brill · {item:12737} Gloom Weed
	["{npc:10666}, the big abomination, walks the road from here east past {area:166} almost to {area:159}, and back: if he isn't at the arrow, follow the road east until you meet him. The {item:12737} grows along the road around him."] = "{npc:10666}, 커다란 혐오괴물이 여기에서 동쪽으로 {area:166}을(를) 지나 {area:159} 근처까지 오고 돌아오는 도로를 거닙니다. 화살표 자리에 없으면 만날 때까지 동쪽 도로를 따라가세요. {item:12737}은(는) 그 주변 도로를 따라 자랍니다.",

	-- Step 23: Deathguard Dillinger
	-- {npc:1496} Deathguard Dillinger · {npc:1742} Deathguard Bartholomew · {area:159} Brill
	["{npc:1496} and {npc:1742} stand at the west end of {area:159}, where the road from Solliden comes in."] = "{npc:1496}과(와) {npc:1742}가 {area:159} 서쪽 끝, 솔리든에서 들어오는 도로가 만나는 곳에 서 있습니다.",
	-- {npc:1742} Deathguard Bartholomew
	["{npc:1742}, beside Dillinger"] = "{npc:1742}, 딜린저 옆",

	-- Step 24: Junior Apothecary Holland
	-- {area:159} Brill
	["Holland walks around the north side of {area:159}, a few steps from Dillinger."] = "홀란드가 {area:159} 북쪽 바깥을 돌고, 딜린저에서 몇 걸음 떨어져 있습니다.",
	-- {npc:10665} Junior Apothecary Holland · {area:159} Brill
	["{npc:10665} walks around {area:159}: look inside the circle on the map"] = "{npc:10665}이(가) {area:159} 주변을 거닙니다. 지도의 원 안을 보세요.",

	-- Step 25: Dry Branches
	["Dry Branches"] = "마른 가지",
	-- {area:159} Brill · {npc:36} Harvest Golem
	["The Dry Branches lie on the ground around the west edge of {area:159} — stay along this north-west loop clear of the {npc:36} to the south."] = "",

	-- Step 26: Eleanor Shackleton
	-- {area:159} Brill · {zone:1458} Undercity
	["Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, east of {area:159} for fishing, at Linnea's camp, or in the {zone:1458} in the next guide."] = "엘리노어는 마을 바로 남서쪽에서 야영합니다. 전문 기술을 배웠다면 그녀도 해당 야영 101을 주며, 그 상급자가 받습니다: {area:159}에서, 낚시는 {area:159} 동쪽에서, 린니아의 야영지에서, 또는 다음 가이드의 {zone:1458}에서.",
	-- {spell:1229451} Boosted Rest
	["/sit by her campfire until you get {spell:1229451}"] = "{spell:1229451}을(를) 얻을 때까지 그녀의 모닥불 옆에서 /앉기 하세요",

	-- Step 27: Camping 101: First Aid
	-- {npc:5759} Nurse Neela · {skill:129} First Aid
	["{npc:5759} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} 숙련도가 20이 되면 {npc:5759}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:5759} Nurse Neela
	["Eleanor: for {npc:5759}"] = "엘리노어: {npc:5759}에게",

	-- Step 28: Camping 101: Enchanting
	-- {npc:5695} Vance Undergloom · {skill:333} Enchanting
	["{npc:5695} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} 숙련도가 20이 되면 {npc:5695}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:5695} Vance Undergloom
	["Eleanor: for {npc:5695}"] = "엘리노어: {npc:5695}에게",

	-- Step 29: Camping 101: Herbalism
	-- {npc:2114} Faruza · {skill:182} Herbalism
	["{npc:2114} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} 숙련도가 20이 되면 {npc:2114}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:2114} Faruza
	["Eleanor: for {npc:2114}"] = "엘리노어: {npc:2114}에게",

	-- Step 30: Camping 101: Alchemy
	-- {npc:2132} Carolai Anise · {skill:171} Alchemy
	["{npc:2132} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} 숙련도가 20이 되면 {npc:2132}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:2132} Carolai Anise
	["Eleanor: for {npc:2132}"] = "엘리노어: {npc:2132}에게",

	-- Step 31: Camping 101: Skinning
	-- {npc:6289} Rand Rhobart · {skill:393} Skinning
	["{npc:6289} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} 숙련도가 20이 되면 {npc:6289}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:6289} Rand Rhobart
	["Eleanor: for {npc:6289}"] = "엘리노어: {npc:6289}에게",

	-- Step 32: Camping 101: Leatherworking
	-- {npc:3549} Shelene Rhobart · {skill:165} Leatherworking
	["{npc:3549} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} 숙련도가 20이 되면 {npc:3549}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:3549} Shelene Rhobart
	["Eleanor: for {npc:3549}"] = "엘리노어: {npc:3549}에게",

	-- Step 33: Camping 101: Tailoring
	-- {npc:3523} Bowen Brisboise · {skill:197} Tailoring
	["{npc:3523} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} 숙련도가 20이 되면 {npc:3523}이(가) 받습니다. 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속 진행됩니다.",
	-- {npc:3523} Bowen Brisboise
	["Eleanor: for {npc:3523}"] = "엘리노어: {npc:3523}에게",

	-- Step 34: Camping 101: Mining
	-- {npc:4598} Brom Killian
	["Eleanor: for {npc:4598}"] = "엘리노어: {npc:4598}에게",

	-- Step 35: Camping 101: Blacksmithing
	-- {npc:4605} Basil Frye
	["Eleanor: for {npc:4605}"] = "엘리노어: {npc:4605}에게",

	-- Step 36: Camping 101: Engineering
	-- {npc:4586} Graham Van Talen
	["Eleanor: for {npc:4586}"] = "엘리노어: {npc:4586}에게",

	-- Step 37: Camping 101: Fishing
	-- {npc:5690} Clyde Kellen · {skill:356} Fishing
	["{npc:5690} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} 숙련도가 20이 되면 {npc:5690}이(가) 받습니다: 그때까지 채집하거나 제작하십시오. 그동안 가이드는 계속됩니다.",
	-- {npc:5690} Clyde Kellen
	["Eleanor: for {npc:5690}"] = "엘리노어: {npc:5690}에게",

	-- Step 38: Brill
	-- {npc:1518} Apothecary Johaan · {npc:1515} Executor Zygand · {npc:1499} Magistrate Sevren
	["{npc:1518} is in the apothecary's house on the west side of the square, {npc:1515} in front of the inn with the Wanted poster beside him, {npc:1499} in the town hall on the square's north side. The inn comes last, in one go."] = "{npc:1518}은(는) 광장 서쪽 약초상 집에, {npc:1515}은(는) 현상수배 전단이 옆에 붙은 여관 앞에, {npc:1499}은(는) 광장 북쪽 시청에 있습니다. 여관은 마지막에 한 번에 가세요.",
	-- {npc:1518} Apothecary Johaan
	["{npc:1518}, inside"] = "{npc:1518}, 내부",
	-- {npc:246152} Shari Stilwell
	["{npc:246152}, the Paladin trainer"] = "성기사 상급자 {npc:246152}",
	-- {npc:1515} Executor Zygand
	["{npc:1515}, in front of the inn"] = "{npc:1515}, 여관 앞",
	-- {npc:1499} Magistrate Sevren
	["{npc:1499}, in the town hall"] = "마을 회관 안의 {npc:1499}",

	-- Step 39: Faruza
	-- {npc:2114} Faruza · {quest:97957} Camping 101: Herbalism
	["{npc:2114}, beside Johaan: {quest:97957}"] = "연금술사 요한 옆의 {npc:2114}: {quest:97957}",

	-- Step 40: Carolai Anise
	-- {npc:2132} Carolai Anise · {quest:97951} Camping 101: Alchemy
	["{npc:2132}, beside Johaan: {quest:97951}"] = "연금술사 요한 옆의 {npc:2132}: {quest:97951}",

	-- Step 41: Carolai Anise
	-- {npc:2132} Carolai Anise · {area:159} Brill
	["From level 7 {npc:2132}, beside Johaan in the apothecary's house, offers her elixir quest; below 7 it waits for the next {area:159} visit."] = "7레벨부터 약초상 집에서 조안 옆의 {npc:2132}가 자기 영약 퀘스트를 줍니다. 7 미만이면 다음 {area:159} 방문을 기다립니다.",
	-- {npc:2132} Carolai Anise
	["{npc:2132}, beside Johaan; inside"] = "연금술사 요한 옆의 {npc:2132}, 안",

	-- Step 42: Discipline
	-- {item:286176} Executor's Motivator
	["Use the {item:286176} on five idle Deathguards around town"] = "마을 주변에서 빈둥거리는 죽음의경비병 5명에게 {item:286176}을(를) 사용하세요",

	-- Step 44: Gallows' End Tavern
	-- {npc:5688} Innkeeper Renee · {npc:265944} William Pickman · {npc:1931} Captured Scarlet Zealot · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Everything here is inside the inn, through its door on the south side: {npc:5688} at the bar, {npc:265944} at the north end of the ground floor, the {npc:1931} in the cellar under that end, and {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) upstairs: take the stairs inside, the arrow cannot tell the floors apart."] = "여기의 모든 것은 남쪽 문으로 들어가는 여관 안에 있습니다. {npc:5688}은(는) 바에, {npc:265944}은(는) 1층 북쪽 끝에, {npc:1931}은(는) 그 끝 아래 지하실에, {npc:2128}(마법사), {npc:2129}(사제), {npc:2127}(흑마법사), {npc:2130}(도적)은(는) 2층에 있습니다. 안쪽 계단으로 올라가세요. 화살표는 층을 구분하지 못합니다.",
	-- {npc:265944} William Pickman
	["{npc:265944}, at the inn's north end: Camping 101 asks you to learn it"] = "{npc:265944}, 여관 북쪽 끝: 야영 101이 그것을 배우라고 합니다",

	-- Step 45: The cellar stairs
	["The cellar stairs"] = "지하실 계단",
	-- {npc:1931} Captured Scarlet Zealot
	["The {npc:1931} is in the cellar under the inn's north end. The stairs down start at the west side of that end: go down them, then turn east to him."] = "{npc:1931}은(는) 여관 북쪽 끝 아래 지하실에 있습니다. 아래로 가는 계단은 그 끝의 서쪽에서 시작합니다. 계단을 내려간 뒤 동쪽으로 돌아 그에게 가세요.",

	-- Step 46: Gallows' End Tavern
	-- {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call · {npc:2131} Austil de Mon
	["Back up from the cellar: {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) are upstairs, {npc:2131} (warriors) on the ground floor; take the stairs inside, the arrow cannot tell the floors apart."] = "지하실에서 다시 위로: {npc:2128}(마법사), {npc:2129}(사제), {npc:2127}(흑마법사), {npc:2130}(도적)은(는) 2층에, {npc:2131}(전사)은(는) 1층에 있습니다. 안쪽 계단으로 올라가세요. 화살표는 층을 구분하지 못합니다.",
	-- {npc:1931} Captured Scarlet Zealot
	["The {npc:1931}, in the inn's cellar"] = "여관 지하실의 {npc:1931}",
	-- {area:159} Brill · {npc:2131} Austil de Mon · {npc:246152} Shari Stilwell
	["The {area:159} trainers are in the inn ({npc:2131} downstairs, the rest upstairs); {npc:246152}, the Paladin trainer, by the square"] = "{area:159}의 훈련사들은 여관에 있습니다({npc:2131}은(는) 아래층, 나머지는 위층). 성기사 훈련사 {npc:246152}은(는) 광장에 있습니다.",
	-- {npc:2129} Dark Cleric Beryl
	["{npc:2129}, upstairs"] = "위층의 {npc:2129}",

	-- Step 47: Nurse Neela
	-- {npc:5759} Nurse Neela · {quest:97955} Camping 101: First Aid
	["{npc:5759}, by the bar: {quest:97955}"] = "바 옆의 {npc:5759}: {quest:97955}",

	-- Step 49: Coleman Farthing and Gretchen Dedmar
	-- {npc:1500} Coleman Farthing · {npc:1521} Gretchen Dedmar
	["{npc:1500} and {npc:1521}"] = "{npc:1500}와(과) {npc:1521}",
	-- {npc:1500} Coleman Farthing · {npc:1521} Gretchen Dedmar · {area:159} Brill
	["Still in the inn: from level 7 {npc:1500} on the ground floor and {npc:1521} upstairs offer their quests; below 7 they wait for the next {area:159} visit."] = "여전히 여관에 있습니다. 7레벨부터 1층의 {npc:1500}과(와) 위층의 {npc:1521}이(가) 자기 퀘스트를 줍니다. 7 미만이면 다음 {area:159} 방문을 기다립니다.",
	-- {npc:1500} Coleman Farthing
	["{npc:1500}, in the inn"] = "여관 안의 {npc:1500}",
	-- {npc:1521} Gretchen Dedmar
	["{npc:1521}, upstairs"] = "{npc:1521}, 위층",

	-- Step 50: Deathguard Linnea's camp
	-- {npc:1495} Deathguard Linnea
	["{npc:1495}'s camp"] = "{npc:1495}의 야영지",
	-- {area:159} Brill · {npc:3549} Shelene Rhobart
	["Follow the road south-east from {area:159} past the zeppelin towers. Linnea, Kristof and {npc:3549} camp by the road."] = "{area:159}에서 남동쪽 길을 따라 비행선 탑을 지나가세요. 리니아, 크리스토프, {npc:3549}이(가) 길가에서 야영합니다.",
	-- {npc:251001} Deathguard Kristof
	["Ask {npc:251001} for his report"] = "{npc:251001}에게 보고를 요청하세요",

	-- Step 51: Rand Rhobart
	-- {npc:6289} Rand Rhobart · {npc:3549} Shelene Rhobart · {quest:97960} Camping 101: Skinning
	["{npc:6289}, beside {npc:3549}: {quest:97960}"] = "{npc:3549} 옆의 {npc:6289}: {quest:97960}",

	-- Step 53: Deathguard Dillinger
	-- {area:159} Brill
	["Back up the road and through {area:159} to its west end."] = "길을 따라 돌아가 {area:159}을(를) 지나 서쪽 끝까지 가세요.",
	-- {npc:1496} Deathguard Dillinger
	["Ask {npc:1496} for his report"] = "{npc:1496}에게 보고를 요청하세요",

	-- Step 54: Cold Hearth Manor: kill these as you meet them
	-- {area:166} Cold Hearth Manor
	["{area:166}: kill these as you meet them"] = "{area:166}: 만나는 대로 처치하세요",
	-- {npc:1525} Rotting Dead · {area:159} Brill · {npc:10666} Gordo · {npc:3549} Shelene Rhobart
	-- plural, as words: Ravaged Corpses = {npc:1526} Ravaged Corpse · Decrepit Darkhounds = {npc:1547} Decrepit Darkhound
	["{npc:1525} and Ravaged Corpses shamble through the fields just west of {area:159}; Decrepit Darkhounds roam there and on west along the road toward {npc:10666}. Johaan wants their blood, {npc:3549} their hides."] = "{npc:1525}과(와) 심하게 훼손된 시체가 {area:159} 바로 서쪽 들판을 비틀거리며 돌아다니고, 광포한 암흑사냥개가 그곳과 도로를 따라 서쪽 {npc:10666} 쪽까지 떠돕니다. 조안은 그 피를, {npc:3549}는 가죽을 원합니다.",

	-- Step 55: Bowen Brisboise
	-- {npc:3523} Bowen Brisboise · {area:159} Brill · {quest:97961} Camping 101: Tailoring
	["{npc:3523}, by the road west of {area:159}: {quest:97961}"] = "{area:159} 서쪽 길가의 {npc:3523}: {quest:97961}",

	-- Step 56: Gordo
	-- {npc:10666} Gordo · {area:159} Brill · {area:166} Cold Hearth Manor
	["{npc:10666} walks the long road west of {area:159}, past {area:166}, and back: the arrow follows his road west until you meet him."] = "{npc:10666}이(가) {area:159} 서쪽의 긴 도로를 따라 {area:166}을(를) 지나 돌아오며 거닙니다. 화살표가 그의 서쪽 길을 따라가니 만날 때까지 가세요.",
	-- {npc:10666} Gordo
	["Ask {npc:10666} for his report"] = "{npc:10666}에게 보고를 요청하세요",

	-- Step 57: Calvin Montague
	-- {npc:6784} Calvin Montague · {area:156} Solliden Farmstead
	["{npc:6784} stands by the farmhouse at the {area:156}, on the way to the Crusader's Outpost."] = "{npc:6784}가 {area:156}의 농가 곁, 성전사 전초기지로 가는 길에 서 있습니다.",
	-- {npc:6784} Calvin Montague · {npc:5688} Innkeeper Renee
	["{npc:6784}, by the farmhouse: talk to him for the duel; he offers it once {npc:5688} has his letter"] = "{npc:6784}, 농가 곁: 결투를 위해 그와 말을 거세요. {npc:5688}이(가) 자기 편지를 가지면 제안합니다.",
	-- {npc:6784} Calvin Montague
	["Beat {npc:6784} in the duel"] = "결투에서 {npc:6784}을(를) 이기세요",

	-- Step 58: Crusader's Outpost
	["Crusader's Outpost"] = "붉은십자군 전초기지",
	-- {npc:275954} Bareth Dawnstone
	-- plural, as words: Scarlet Warriors = {npc:1535} Scarlet Warrior
	["Scarlet Warriors guard the outpost north-west of the pumpkin fields. {npc:275954} is held inside: talk to him and stay with him until he is out.\nCareful: Scarlet Warriors are level 6-7 and not elite. Once their health falls to 15% they run off to bring help, so more of them may join the fight."] = "붉은십자군 전사가 호두밭 북서쪽 전초기지를 지킵니다. {npc:275954}는(은) 안에 잡혀 있습니다. 그와 말을 걸고 나올 때까지 함께 가세요.\n주의: 붉은십자군 전사는 6~7레벨 비정예입니다. 체력이 15%까지 떨어지면 지원을 불러오러 달아나니 더 많은 적이 전투에 합류할 수 있습니다.",
	-- {npc:275954} Bareth Dawnstone
	["{npc:275954}, on the top floor"] = "{npc:275954}, 최상층",
	-- {npc:275954} Bareth Dawnstone
	["Escort {npc:275954} out of the outpost"] = "{npc:275954}을(를) 전초기지 밖으로 호위하세요",

	-- Step 59: Brill
	-- {area:159} Brill · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Back east along the road to {area:159}. {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "동쪽 도로를 따라 {area:159}로 돌아가세요. {npc:2128}(마법사), {npc:2129}(사제), {npc:2127}(흑마법사), {npc:2130}(도적)은(는) 여관 2층에 서 있습니다. 안쪽 계단으로 올라가세요. 화살표는 층을 구분하지 못합니다.",
	-- {item:2320} Coarse Thread · {npc:2118} Abigail Shiel
	["{item:2320} from {npc:2118}, for Gretchen"] = "그레첸 데드마에게 줄 {item:2320}, {npc:2118}에게서 구입",

	-- Step 60: Deathguard Kel
	-- {npc:12428} Deathguard Kel · {area:159} Brill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12428} kneels by the north gate of {area:159}'s graveyard, on your way north. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Fortitude first does not count."] = "{npc:12428}은(는) 북쪽으로 가는 길에 있는 {area:159} 묘지 북문 옆에 무릎 꿇고 있습니다. 그에게 {spell:613}(2레벨)을 시전한 뒤 {spell:1243}을(를) 시전하세요. 인내를 먼저 걸면 인정되지 않습니다.",
	-- {npc:12428} Deathguard Kel
	["Heal and fortify {npc:12428}"] = "{npc:12428}을(를) 치유하고 인내를 걸어 주세요",

	-- Step 61: Tirisfal Glades: kill these as you meet them
	-- {zone:1420} Tirisfal Glades
	["{zone:1420}: kill these as you meet them"] = "{zone:1420}: 만나는 대로 처치하세요",
	-- {area:159} Brill · {npc:3549} Shelene Rhobart · {quest:5482} Doom Weed · {area:164} Garren's Haunt · {npc:1753} Maggot Eye · {area:157} Agamand Mills
	-- plural, as words: Greater Duskbats = {npc:1553} Greater Duskbat · Vampiric Duskbats = {npc:1554} Vampiric Duskbat · Rot Hide Graverobbers = {npc:1941} Rot Hide Graverobber · Rot Hide Mongrels = {npc:1675} Rot Hide Mongrel
	-- was: ["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him at the end.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "거대한 그늘박쥐(6-7)는 {area:159} 주변 들판과 북쪽 길을 따라 날아다닙니다. 그레첸은 가죽을, {npc:3549}은(는) 날개를 원합니다. 더 멀리 있는 그늘흡혈박쥐(8-9)도 떨어뜨리지만 더 세게 때립니다.\n{quest:5482}은(는) {area:159} 바로 북쪽 묘지 들판에서 자라며, 썩은가죽일족 도굴꾼이 땅을 파고 있습니다. 썩은가죽일족은 모두 체액을 떨어뜨립니다.\n썩은가죽일족 싸움꾼은 더 북쪽 {area:164} 주변 언덕을 차지하고 있습니다. {npc:1753}(레벨 11)은(는) 지금은 오두막에 두세요. 가이드 끝에서 다시 옵니다.\n썩은지느러미 멀록은 북쪽 해안에 늘어서 있습니다. 모두 비늘을 떨어뜨리고, 하급 예언자와 진흙거주자는 {npc:3549}에게 줄 가죽을 떨어뜨립니다. {area:159} 바로 북쪽 해안에는 웅덩이뜀뛰기와 하급 예언자(7-9)가 있고 근처에 진흙거주자(9-10)는 없습니다."
	["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him after {area:157}.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "",
	-- {npc:1675} Rot Hide Mongrel · {area:164} Garren's Haunt
	["{npc:1675} walks around {area:164}: look inside the circle on the map"] = "{npc:1675}이(가) {area:164} 주변을 거닙니다. 지도의 원 안을 보세요.",

	-- Step 62: Brill
	-- {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["{npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:2128}(마법사), {npc:2129}(사제), {npc:2127}(흑마법사), {npc:2130}(도적)은(는) 여관 2층에 서 있습니다. 안쪽 계단으로 올라가세요. 화살표는 층을 구분하지 못합니다.",
	-- {npc:246152} Shari Stilwell · {quest:91282} A Second Home · {quest:96899} Bandarion Keep
	["{npc:246152}, the Paladin trainer: {quest:91282}, to {quest:96899}"] = "{npc:246152}, 성기사 훈련사: {quest:91282}, {quest:96899}(으)로",
	-- {npc:1499} Magistrate Sevren
	["{npc:1499}, inside"] = "{npc:1499}, 내부",
	-- {npc:2129} Dark Cleric Beryl · {item:16607} Acolyte's Sacrificial Robes
	["{npc:2129}, upstairs: the {item:16607}"] = "위층의 {npc:2129}: {item:16607}",

	-- Step 63: Deathguard Terrence
	-- {npc:1738} Deathguard Terrence · {quest:96895} The Argent Emissary · {npc:267009} Hadric Harlson · {area:159} Brill · {area:157} Agamand Mills
	["From level 10 {npc:1738} offers {quest:96895}: {npc:267009} waits at Linnea's camp, the next stop. Below 10 it waits for the {area:159} visit after {area:157}."] = "10레벨부터 {npc:1738}이(가) {quest:96895}를(을) 줍니다: {npc:267009}가 다음 정류지인 린니아의 야영지에서 기다립니다. 10 미만이면 {area:157} 다음의 {area:159} 방문을 기다립니다.",

	-- Step 64: Deathguard Linnea's camp
	-- {area:159} Brill
	["Follow the road south-east from {area:159} past the zeppelin towers."] = "{area:159}에서 남동쪽 길을 따라 비행선 탑을 지나가세요.",

	-- Step 65: Hadric Harlson
	-- {npc:267009} Hadric Harlson
	["{npc:267009} stands at the camp beside Linnea."] = "{npc:267009}이(가) 린니아 곁 야영지에 서 있습니다.",

	-- Step 66: Magistrate Sevren
	-- {area:159} Brill · {area:157} Agamand Mills · {npc:1753} Maggot Eye · {npc:1515} Executor Zygand
	["Back up the road to {area:159}, on the way north-west to {area:157}. The Wanted poster for {npc:1753} stands beside {npc:1515}, in front of the inn."] = "",
	["The Wanted poster beside Zygand"] = "자이간드 옆의 현상수배 전단",

	-- Step 67: Agamand Mills
	-- {area:157} Agamand Mills · {npc:1657} Devlin Agamand · {npc:1656} Thurman Agamand · {item:2839} A Letter to Yvette
	-- plural, as words: Cracked Skull Soldiers = {npc:1523} Cracked Skull Soldier · Darkeye Bonecasters = {npc:1522} Darkeye Bonecaster
	["Follow the road north-west to {area:157}. {npc:1657} walks the graveyard south of the mills; Nissa, Gregor and {npc:1656} haunt the mills themselves. Rattlecage and Cracked Skull Soldiers drop the ribs, Darkeye Bonecasters the skulls, and any of them may drop {item:2839}.\nCareful: Rotting undead and Darkeye Bonecasters near the Agamands can join a fight as adds."] = "길을 따라 북서쪽 {area:157}(으)로 가세요. {npc:1657}은(는) 방앗간 남쪽 묘지를 걸어 다니고, 니사, 그레고르, {npc:1656}은(는) 방앗간 안에 출몰합니다. 덜그럭거리는 해골병사와 금이간 해골병사는 갈비뼈를, 검은눈 해골마법사는 두개골을 떨어뜨리며, 누구든 {item:2839}을(를) 떨어뜨릴 수 있습니다.\n주의: 아가만드 근처의 썩어가는 언데드와 검은눈 해골마법사가 싸움에 합류할 수 있습니다.",
	-- {npc:1655} Nissa Agamand
	["{npc:1655}; upstairs"] = "{npc:1655}; 위층",
	-- {item:2839} A Letter to Yvette
	["{item:2839}, a rare drop"] = "희귀 획득품 {item:2839}",
	["Only if the letter dropped"] = "편지를 얻었을 때만",

	-- Step 68: Maggot Eye
	-- {area:159} Brill · {area:164} Garren's Haunt · {npc:1753} Maggot Eye
	["On the way back to {area:159}, {area:164} is the Rot Hide camp on the hill east of the mills, south of the shore. {npc:1753} stands in the hut.\nCareful: {npc:1753} is level 11 and gnoll guards stand outside the hut and can join the fight: clear them one at a time first. If you slip past them and fight him inside, he fights alone."] = "",
	-- {item:3635} Maggot Eye's Paw
	["{item:3635}; inside"] = "{item:3635}; 안쪽",

	-- Step 69: Brill
	-- {npc:1560} Yvette Farthing
	["{npc:1560}, in the inn"] = "여관 안의 {npc:1560}",
	-- {npc:2128} Cain Firesong · {npc:4568} Anastasia Hartwell · {zone:1458} Undercity
	["{npc:2128}: {npc:4568} in the {zone:1458} takes it"] = "{npc:2128}: {zone:1458}의 {npc:4568}에게 가져가세요",
	-- {npc:5724} Ageron Kargal · {npc:5675} Carendin Halgar · {zone:1458} Undercity
	["{npc:5724}: {npc:5675} in the {zone:1458} takes it"] = "{npc:5724}: {zone:1458}의 {npc:5675}이(가) 받습니다",
	-- {npc:1499} Magistrate Sevren · {area:158} Agamand Family Crypt
	["{npc:1499}: {area:158}, on the way to Leonid"] = "",
	-- {npc:1738} Deathguard Terrence · {area:159} Brill
	["{npc:1738}, if you were below 10 on the last {area:159} visit"] = "{npc:1738}, 지난 {area:159} 방문에서 10 미만이었다면",

	-- Step 70: Ulag the Cleaver
	-- {npc:6390} Ulag the Cleaver
	["{npc:6390} waits in the mausoleum on the hill just north of town, and the gate's trigger lets him out."] = "",

	-- Step 71: Carendin Halgar
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {area:1497} Undercity · {npc:5675} Carendin Halgar · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and down into the {area:1497}. {npc:5675} stands in the {object:36082}. The Scarlet camp is just west of the ruins."] = "{area:159}에서 남쪽 {area:153}(으)로 가서 {area:1497}(으)로 내려가세요. {npc:5675}은(는) {object:36082}에 있습니다. 붉은십자군 야영지는 폐허 바로 서쪽입니다.",
	-- {npc:4551} Michael Garrett
	["{npc:4551}, the bat handler, on the way down from the Ruins"] = "폐허에서 내려오는 길의 박쥐 조련사 {npc:4551}",
	-- {npc:5675} Carendin Halgar · {quest:1473} Creature of the Void
	["{npc:5675}: he offers {quest:1473} only once this is handed in"] = "{npc:5675}: 이것을 제출해야만 {quest:1473}을(를) 줍니다",

	-- Step 72: Anastasia Hartwell
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {area:1497} Undercity · {npc:4568} Anastasia Hartwell · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and down into the {area:1497}. {npc:4568} stands in the {object:36082}. The Scarlet camp is just west of the ruins."] = "{area:159}에서 남쪽 {area:153}(으)로 가서 {area:1497}(으)로 내려가세요. {npc:4568}은(는) {object:36082}에 있습니다. 붉은십자군 야영지는 폐허 바로 서쪽입니다.",

	-- Step 73: Back to Tirisfal Glades
	-- {zone:1420} Tirisfal Glades
	["Back to {zone:1420}"] = "{zone:1420}로 돌아가기",
	["The Scarlet camp"] = "붉은십자군 야영지",

	-- Step 74: Tirisfal Glades: kill these as you meet them
	-- {area:159} Brill · {npc:1662} Captain Perrine
	["Follow the road south-west from {area:159} to the Scarlet Crusade camp. {npc:1662} stands at its south end; every Scarlet there can drop a ring."] = "{area:159}에서 남서쪽 길을 따라 붉은십자군 야영지로 가세요. {npc:1662}은(는) 남쪽 끝에 있으며, 그곳의 붉은십자군은 모두 반지를 떨어뜨릴 수 있습니다.",
	-- {npc:1537} Scarlet Zealot
	["{npc:1537} walks around here: look inside the circle on the map"] = "{npc:1537}이(가) 이곳 주변을 거닙니다. 지도의 원 안을 보세요.",

	-- Step 75: Perrine's Chest
	-- {object:37098} Perrine's Chest · {npc:1662} Captain Perrine
	["{object:37098} stands beside {npc:1662} at the camp's south end."] = "{object:37098}은(는) 야영지 남쪽 끝 {npc:1662} 옆에 있습니다.",

	-- Step 77: Hadric Harlson
	-- {npc:267009} Hadric Harlson · {npc:1495} Deathguard Linnea
	["{npc:267009} stands at {npc:1495}'s camp, on the road to the cult's farm."] = "{npc:267009}은(는) 교단 농장으로 가는 길의 {npc:1495} 야영지에 있습니다.",

	-- Step 78: Balnir Farmstead: kill these as you meet them
	-- {area:165} Balnir Farmstead
	["{area:165}: kill these as you meet them"] = "{area:165}: 만나는 대로 처치하세요",
	-- {quest:99142} Tomb Weed · {npc:1664} Captain Vachon
	-- plural, as words: Bleeding Horrors = {npc:1529} Bleeding Horror · Wandering Spirits = {npc:1532} Wandering Spirit · Scarlet Friars = {npc:1538} Scarlet Friar
	["Follow the road east past the cult's farm. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows: Linnea wants eight of each.\nThe Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them.\nThe spiders lurk in the woods at the far east end of the glades.\nCareful: Riptear (13) is elite and prowls west and north of the Scarlet Friars' camp: watch for him before you pull."] = "길을 따라 동쪽으로 교단 농장을 지나가세요. 피투성이 좀비와 떠도는 영혼은 농장 동쪽 무덤에 출몰하며, 그곳에 {quest:99142}이(가) 자랍니다. 리니아는 각각 8개를 원합니다.\n붉은십자군 수사는 무덤 바로 북동쪽에 야영하며, {npc:1664}이(가) 그들 사이에 있습니다.\n거미는 숲 동쪽 끝 숲속에 숨어 있습니다.\n주의: 립티어(13)는 정예이며 붉은십자군 수사 야영지의 서쪽과 북쪽을 배회합니다. 끌기 전에 그를 살피세요.",
	-- {item:7227} Balnir Snapdragons
	["{item:7227}, in the farmstead's garden"] = "농장 정원의 {item:7227}",

	-- Step 79: Tirisfal Glades: kill these as you meet them
	-- {npc:1495} Deathguard Linnea
	-- plural, as words: Necrotic Crystal Fragments = {item:275851} Necrotic Crystal Fragment
	["On the way back west, the Cult of the Damned holds the farm just south-east of {npc:1495}'s camp. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too.\nCareful: the cultists (10-12) stand close together and the Neophytes cast: pull one at a time from the edge of the farm."] = "서쪽으로 돌아가는 길에, 저주받은 자의 교단이 {npc:1495}의 야영지 바로 남동쪽 농장을 차지하고 있습니다. 괴저 수정 파편은 교단원들 사이 땅에 놓여 있고, 교단원들도 일부 가지고 있습니다.\n주의: 교단원(10-12)은 붙어 서 있고 수습생은 주문을 씁니다. 농장 가장자리에서 하나씩 끄세요.",

	-- Step 81: Brill
	-- {area:159} Brill · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Back up the road to {area:159}. {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "도로를 따라 올라가 {area:159}로. {npc:2128}(마법사), {npc:2129}(사제), {npc:2127}(흑마법사), {npc:2130}(도적)은(는) 여관 2층에 서 있습니다. 안쪽 계단으로 올라가세요. 화살표는 층을 구분하지 못합니다.",
	-- {npc:1518} Apothecary Johaan · {area:228} Sepulcher
	["{npc:1518}: for Renferrel at the {area:228}"] = "{npc:1518}: {area:228}의 렌페를을 위해",
	-- {npc:2211} Captured Mountaineer
	["The {npc:2211}, in the inn's cellar"] = "여관 지하실의 {npc:2211}",

	-- Step 82: Clyde Kellen
	-- {npc:5690} Clyde Kellen · {area:159} Brill · {quest:97956} Camping 101: Fishing
	["{npc:5690}, east of {area:159}: {quest:97956}"] = "{npc:5690}, {area:159} 동쪽: {quest:97956}",

	-- Step 83: The Family Crypt
	-- {area:157} Agamand Mills · {npc:1658} Captain Dargol
	-- plural, as words: Rotting Ancestors = {npc:1530} Rotting Ancestor
	["On the way north-west past {area:157} toward Leonid: enter the Family Crypt north of the mills. Clear the Wailing and Rotting Ancestors (9-11) on the way in, then defeat {npc:1658} (13) inside for his skull."] = "",

	-- Step 84: Leonid Barthalomew the Revered
	-- {area:159} Brill · {area:157} Agamand Mills · {area:16616} Whispering Forest · {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro · {quest:96896} A Righteous Cause · {area:16881} Shadowvale
	-- was: ["West from {area:164} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "{area:164}에서 서쪽으로 {area:157}을(를) 지나 {area:16616}(으)로 가세요. 레오니드는 {npc:246389}의 야영지 바로 북쪽에 있습니다.\n{npc:246389}와(과) {npc:259190}은(는) 레오니드 바로 남쪽 숲 가장자리에서 야영합니다. {quest:96896}을(를) 제출하면(레벨 10) 모든 직업이 두 퀘스트를 수락할 수 있습니다. 다음 목적지인 {area:16881} 아래 지하실로 보냅니다."
	["North-west from {area:159} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "",
	-- {npc:246378} Danitha Morr
	["Listen to Leonid and {npc:246378}, then talk to him again"] = "리어니드와 {npc:246378}의 대화를 들은 뒤 그에게 다시 말을 거세요",

	-- Step 85: Paladin: Bandarion Keep
	-- {quest:96899} Bandarion Keep
	["Paladin: {quest:96899}"] = "성기사: {quest:96899}",
	-- {npc:246349} Breton Samuels
	["{npc:246349} waits at the keep's gate beside Leonid."] = "{npc:246349}가 레오니드 곁 성채 문에서 기다립니다.",

	-- Step 86: Paladin: Murlocs at the Gates
	-- {quest:91285} Murlocs at the Gates
	["Paladin: {quest:91285}"] = "성기사: {quest:91285}",
	-- {area:16881} Shadowvale
	["The Vile Fin murlocs lurk on the bluffs just east of the keep and in the camps around the lake to the south-west, on the way down to {area:16881}."] = "빌 핀 멀록이 성채 바로 동쪽 절벽과 남서쪽 호수 주변 야영지, 그리고 {area:16881}(으)로 내려가는 길에 숨어 있습니다.",
	-- plural, as words: Vile Fin Attackers = {npc:250283} Vile Fin Attacker
	["Vile Fin Attackers"] = "Vile Fin Attacker",
	-- plural, as words: Vile Fin Seers = {npc:250282} Vile Fin Seer
	["Vile Fin Seers"] = "Vile Fin Seer",

	-- Step 87: Shadowvale
	-- {area:16881} Shadowvale · {area:16616} Whispering Forest
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher
	["{area:16881} is the hollow at the west edge of the glades, south-west of the {area:16616}. Go down into the big basement under the ruined house (only a floor and a few pillars left, not the two-storey house): the bottles lie on its floor among the Shadowvale Lurchers and Mystics."] = "{area:16881}은(는) 글레이즈 서쪽 가장자리 골짜기로, {area:16616} 남서쪽에 있습니다. 폐허가 된 집 아래 큰 지하실로 낮아져 가세요(바닥과 기둥 몇 개만 남은 것이지 2층 집이 아닙니다). 병은 그 바닥의 그림자골 잠복자와 신비술사 사이에 있습니다.",
	["the basement under the ruined house"] = "폐허가 된 집 아래 지하실",
	-- {item:286269} Glowing Crystal Fragment
	["the {item:286269}, at the basement's south end"] = "{item:286269}, 지하실 남쪽 끝",
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher
	["the Shadowvale Lurchers and Mystics drop the bones; below ground"] = "그림자골 잠복자와 신비술사가 뼛가지를 떨어뜨립니다; 지하",

	-- Step 88: Hilda the Breaker and Ephram Barbaro
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["{npc:246389} and {npc:259190}"] = "{npc:246389}와(과) {npc:259190}",
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["Back up to the forest's edge south of the keep's gate: {npc:246389} and {npc:259190} take the bones and the crystal."] = "성채 문 남쪽 숲 가장자리로 다시 올라가세요. {npc:246389}과(와) {npc:259190}이(가) 뼛가지와 수정을 받습니다.",

	-- Step 89: Paladin: Bandarion Keep
	-- {npc:259190} Ephram Barbaro · {npc:246389} Hilda the Breaker · {npc:246349} Breton Samuels · {npc:246393} Jorin Croge · {npc:246394} Ander Solliden · {npc:246378} Danitha Morr
	["{npc:259190} and {npc:246389} at the forest's edge, {npc:246349} at the gate, {npc:246393} and {npc:246394} nearby, {npc:246378} inside."] = "{npc:259190}과(와) {npc:246389}는(은) 숲 가장자리에, {npc:246349}는(은) 문에, {npc:246393}과(와) {npc:246394}는(은) 근처에, {npc:246378}는(은) 안에 있습니다.",
	-- {npc:246378} Danitha Morr
	["{npc:246378}, inside the keep"] = "{npc:246378}, 성채 안",

	-- Step 90: The Undercity
	-- {object:1661} The Undercity · {area:153} Ruins of Lordaeron · {npc:5675} Carendin Halgar · {object:36082} Magic Quarter · {item:6284} Runes of Summoning · {npc:4606} Aelthalyste · {object:36070} War Quarter · {npc:4568} Anastasia Hartwell
	["{object:1661} is under the {area:153}, beside the zeppelin towers. {npc:5675} is in the {object:36082}: use the {item:6284} on the summoning circle beside him and defeat the voidwalker. {npc:4606} is in the {object:36070}. {npc:4568} is in the {object:36082} too."] = "{object:1661}은(는) 비행선 탑 옆 {area:153} 아래에 있습니다. {npc:5675}은(는) {object:36082}에 있습니다. 그 옆의 소환진에서 {item:6284}을(를) 사용하고 공허방랑자를 물리치세요. {npc:4606}은(는) {object:36070}에 있습니다. {npc:4568}도 {object:36082}에 있습니다.",

	-- Step 92: Brill
	-- {npc:2132} Carolai Anise
	["{npc:2132}, inside"] = "{npc:2132}, 내부",
	-- {area:159} Brill · {zone:1421} Silverpine Forest
	["The next guide walks south from {area:159} into {zone:1421}."] = "다음 가이드는 {area:159}에서 남쪽으로 걸어 {zone:1421}(으)로 들어갑니다.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to {area:159}."] = "{area:159}(으)로 돌아가세요.",
	-- ["Back up the road to {area:159}, on the way north-west to {area:157}."] = "도로를 따라 북서쪽으로 올라가 {area:159}로, {area:157}로 가는 길입니다.",
	-- ["Balnir graves"] = "발니르 농장 무덤",
	-- ["Duskbats and Darkhounds roam all along the road back west; finish the wings and hides on the way."] = "서쪽으로 돌아가는 길 내내 그늘박쥐와 암흑사냥개가 돌아다닙니다. 가는 길에 날개와 가죽을 마저 모으세요.",
	-- ["Eleanor camps just south-west of town."] = "엘리노어 섀클턴은 마을 바로 남서쪽에서 야영합니다.",
	-- ["Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, at Linnea's camp, or in the {zone:1458} in the next guide."] = "엘리노어 섀클턴은 마을 바로 남서쪽에서 야영합니다. 전문 기술을 배웠다면 그녀가 해당 야영 기초 퀘스트도 주며, 그 기술의 상급자에게 가져가면 됩니다. 상급자는 {area:159}, 리니아의 야영지, 또는 다음 가이드의 {zone:1458}에 있습니다.",
	-- ["Fields west of {area:159}"] = "{area:159} 서쪽 들판",
	-- ["Follow the road east to {area:159}. {npc:10665} stands at the north-west edge of town; the {area:2119} is the big inn in the middle, with {npc:1515} in front of it."] = "길을 따라 동쪽 {area:159}(으)로 가세요. {npc:10665}은(는) 마을 북서쪽 끝에 있습니다. {area:2119}은(는) 마을 한가운데의 큰 여관이며, 그 앞에 {npc:1515}이(가) 있습니다.",
	-- ["Follow the road east. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows."] = "길을 따라 동쪽으로 가세요. 피투성이 좀비와 떠도는 영혼이 농장 동쪽 무덤에 출몰하며, 그곳에 {quest:99142}이(가) 자랍니다.",
	-- ["Follow the road north-east from {area:159} past {area:162}. {npc:1665} and his two Scarlet Bodyguards hold the Scarlet watchtower on the north-east coast, north of the {area:459}: pull the bodyguards first."] = "{area:159}에서 북동쪽 길을 따라 {area:162}을(를) 지나가세요. {npc:1665}와(과) 붉은십자군 경호원 2명이 {area:459} 북쪽, 북동쪽 해안의 붉은십자군 감시탑을 지킵니다. 경호원부터 끌어내세요.",
	-- ["Follow the road south back to {area:159}."] = "길을 따라 남쪽 {area:159}(으)로 돌아가세요.",
	-- ["Follow the road south-east past {npc:1495}'s camp: the Cult of the Damned holds the farm just south-east of it. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too."] = "길을 따라 남동쪽으로 {npc:1495}의 야영지를 지나가세요. 저주받은 자의 교단이 그 바로 남동쪽 농장을 차지하고 있습니다. 괴저 수정 파편은 신도들 사이 땅에 놓여 있고, 신도들도 일부 지니고 있습니다.",
	-- ["Follow the road west past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp."] = "길을 따라 서쪽으로 {area:157}을(를) 지나 {area:16616}(으)로 가세요. 리어니드 바돌로매는 {npc:246389}의 야영지 바로 북쪽에 있습니다.",
	-- ["Free six Webbed Victims inside the cave for {npc:244808}"] = "{npc:244808}을(를) 위해 동굴 안에서 거미줄에 갇힌 희생자 6명을 구출하세요",
	-- ["Greater Duskbats"] = "거대한 그늘박쥐",
	-- ["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him at the end.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "거대한 그늘박쥐(6-7)는 {area:159} 주변 들판과 북쪽 길을 따라 날아다닙니다. 그레첸은 가죽을, {npc:3549}은(는) 날개를 원합니다. 더 멀리 있는 그늘흡혈박쥐(8-9)도 떨어뜨리지만 더 세게 때립니다.\n{quest:5482}은(는) {area:159} 바로 북쪽 묘지 들판에서 자라며, 썩은가죽일족 도굴꾼이 땅을 파고 있습니다. 썩은가죽일족은 모두 체액을 떨어뜨립니다.\n썩은가죽일족 싸움꾼은 더 북쪽 {area:164} 주변 언덕을 차지하고 있습니다. {npc:1753}(레벨 11)은(는) 지금은 오두막에 두세요. 가이드 끝에서 다시 옵니다.\n썩은지느러미 멀록은 북쪽 해안에 늘어서 있습니다. 모두 비늘을 떨어뜨리고, 하급 예언자와 진흙거주자는 {npc:3549}에게 줄 가죽을 떨어뜨립니다. {area:159} 바로 북쪽 해안에는 웅덩이뜀뛰기와 하급 예언자(7-9)가 있고 근처에 진흙거주자(9-10)는 없습니다.",
	-- ["Greater Duskbats fly over the fields around {area:159} and along the road north."] = "거대한 그늘박쥐는 {area:159} 주변 들판과 북쪽 길을 따라 날아다닙니다.",
	-- ["Head west into the {area:16616}; {npc:246389} and {npc:259190} camp at its edge."] = "서쪽 {area:16616}(으)로 가세요. {npc:246389}와(과) {npc:259190}이(가) 숲 가장자리에서 야영합니다.",
	-- ["Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the Webbed Victims are inside."] = "서쪽 동굴로 가세요. 새끼 검은그물거미는 밖에 있고, 검은그물거미와 거미줄에 갇힌 희생자는 안에 있습니다.",
	-- ["Hearth to {area:159}"] = "귀환석으로 {area:159}에 가기",
	-- ["More Vile Fin murlocs walk the shore just north of the outpost."] = "전초기지 바로 북쪽 해안에도 썩은지느러미멀록이 더 있습니다.",
	-- ["North to {area:164}, the Rot Hide camp on the hill south of the shore. {npc:1753} (level 11) stands in the hut: clear the gnolls around him first.\nCareful: Gnoll guards stand outside the hut and can join the fight. If you slip past them and fight him inside, he fights alone."] = "북쪽 {area:164}, 해안 남쪽 언덕의 썩은가죽일족 야영지로 가세요. {npc:1753}(레벨 11)은(는) 오두막 안에 있습니다. 먼저 주변 놀을 처치하세요.\n주의: 오두막 밖의 놀 경비병이 싸움에 합류할 수 있습니다. 그들을 피해 안에서 싸우면 혼자 싸웁니다.",
	-- ["Paladin: {area:16616}"] = "성기사: {area:16616}",
	-- ["Rattlecage skulls"] = "덜그럭거리는 해골의 두개골",
	-- ["Rattlecages, scavengers and duskbats"] = "해골, 승냥이, 그늘박쥐",
	-- ["Rot Hide graveyards"] = "썩은가죽일족 묘지",
	-- ["Scarlet Warriors guard the outpost just west of the pumpkin fields. {npc:275954} is held inside: talk to him and stay with him until he is out."] = "붉은십자군 전사가 호박밭 바로 서쪽 전초기지를 지킵니다. {npc:275954}이(가) 안에 갇혀 있습니다. 말을 걸고 빠져나올 때까지 함께 있으세요.",
	-- ["Talk to {npc:265944}"] = "{npc:265944}와(과) 대화하세요",
	-- ["The Dry Branches lie on the ground around the south-west edge of {area:159}."] = "마른 가지는 {area:159} 남서쪽 끝 주변 땅에 떨어져 있습니다.",
	-- ["The Rattlecage Skeletons in the ruined houses drop the skulls."] = "폐허가 된 집의 덜그럭거리는 해골이 두개골을 떨어뜨립니다.",
	-- ["The Rot Hide Graverobbers dig through the graveyards north of {area:159}; all the Rot Hides drop the ichor."] = "썩은가죽일족 도굴꾼이 {area:159} 북쪽 묘지를 파헤칩니다. 썩은가죽일족은 모두 체액을 떨어뜨립니다.",
	-- ["The Rot Hide Mongrels hold the hills further north. {npc:1753} (level 11) stands in their camp on the hill south of the shore: clear the gnolls around him first."] = "썩은가죽일족 싸움꾼이 더 북쪽 언덕을 차지하고 있습니다. {npc:1753}(11레벨)은(는) 해안 남쪽 언덕의 야영지에 있습니다. 주변 놀부터 처치하세요.",
	-- ["The Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them."] = "붉은십자군 수사가 무덤 바로 북동쪽에서 야영하며, {npc:1664}이(가) 그들 사이에 있습니다.",
	-- ["The Vile Fin murlocs line the north shore."] = "썩은지느러미멀록이 북쪽 해안을 따라 늘어서 있습니다.",
	-- ["The Wanted poster by the inn"] = "여관 옆의 현상수배 전단",
	-- ["The pumpkins grow in the Scarlet-held fields north-west of Solliden."] = "호박은 솔리덴 농장 북서쪽, 붉은십자군이 차지한 들판에 자랍니다.",
	-- ["The spiders lurk in the woods at the far east end of the glades."] = "거미는 숲 동쪽 맨 끝의 수풀에 숨어 있습니다.",
	-- ["The spiders lurk in the woods at the far east end of the glades. {npc:276020}, a rogue abomination, wanders just north-west of them. {npc:276020} is elite: grouping up is advised."] = "거미는 숲 동쪽 맨 끝의 수풀에 숨어 있습니다. 떠돌이 누더기골렘 {npc:276020}이(가) 그 바로 북서쪽을 배회합니다. {npc:276020}은(는) 정예이니 파티를 권장합니다.",
	-- ["The zeppelin lands at the tower just north-east of {zone:1454}'s main gate. Follow the road south into {zone:1411}, cross the {area:815} bridge below {area:379} and follow the road west to the {area:380}."] = "비행선은 {zone:1454} 정문 바로 북동쪽 탑에 내립니다. 길을 따라 남쪽 {zone:1411}(으)로 가서, {area:379} 아래 {area:815} 다리를 건넌 뒤 서쪽 길을 따라 {area:380}로 가세요.",
	-- ["The {area:159} trainers are in and around the inn"] = "{area:159}의 상급자들은 여관 안팎에 있습니다",
	-- ["The {npc:2211}, in the town hall basement"] = "마을 회관 지하실의 {npc:2211}",
	-- ["The {quest:5482} grows in the graveyard fields just north of {area:159}."] = "{quest:5482}은(는) {area:159} 바로 북쪽의 묘지 들판에 자랍니다.",
	-- ["Vicious Night Web Spiders"] = "흉포한 검은그물거미",
	-- ["Vile Fin murlocs"] = "썩은지느러미멀록",
	-- ["Vile Fin shore"] = "썩은지느러미 물가",
	-- ["Walk on west to the {area:156}. {npc:1519} stands at the farm; {npc:6784}, by the farmhouse, wants a duel: talk to him."] = "계속 서쪽의 {area:156}(으)로 가세요. {npc:1519}이(가) 농장에 있고, 농가 옆의 {npc:6784}이(가) 결투를 원합니다. 그에게 말을 거세요.",
	-- ["Walk on west to {npc:6784} and talk to him: he wants a duel."] = "서쪽의 {npc:6784}에게 가서 말을 거세요. 결투를 원합니다.",
	-- ["Walk south-east from {area:159} to the zeppelin towers outside the {area:153} and board the zeppelin to {zone:1454} (the other one goes to {object:3202})."] = "{area:159}에서 남동쪽으로 {area:153} 밖의 비행선 탑으로 가서 {zone:1454}행 비행선에 타세요(다른 하나는 {object:3202}(으)로 갑니다).",
	-- ["Walk south-west from the mills: the pumpkins grow in the Scarlet-held fields north-west of Solliden."] = "방앗간에서 남서쪽으로 가세요. 호박은 솔리덴 농장 북서쪽, 붉은십자군이 차지한 들판에 자랍니다.",
	-- ["Walk south-west to the {area:156}; Simmer stands at the farm."] = "남서쪽 {area:156}(으)로 가세요. 죽음의경비병 시머가 농장에 있습니다.",
	-- ["Webbed Victims"] = "거미줄에 갇힌 희생자",
	-- ["West from {area:164} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "{area:164}에서 서쪽으로 {area:157}을(를) 지나 {area:16616}(으)로 가세요. 레오니드는 {npc:246389}의 야영지 바로 북쪽에 있습니다.\n{npc:246389}와(과) {npc:259190}은(는) 레오니드 바로 남쪽 숲 가장자리에서 야영합니다. {quest:96896}을(를) 제출하면(레벨 10) 모든 직업이 두 퀘스트를 수락할 수 있습니다. 다음 목적지인 {area:16881} 아래 지하실로 보냅니다.",
	-- ["With {skill:129} learned, Eleanor also offers its Camping 101: {npc:5759} in the {area:159} inn takes it."] = "{skill:129}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {area:159} 여관의 {npc:5759}에게 가져가세요.",
	-- ["With {skill:164} learned, Eleanor also offers its Camping 101: {npc:4605} in the {zone:1458} (next guide) takes it."] = "{skill:164}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {zone:1458}(다음 가이드)의 {npc:4605}에게 가져가세요.",
	-- ["With {skill:165} learned, Eleanor also offers its Camping 101: {npc:3549} at {npc:1495}'s camp takes it."] = "{skill:165}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {npc:1495}의 야영지에 있는 {npc:3549}에게 가져가세요.",
	-- ["With {skill:171} learned, Eleanor also offers its Camping 101: {npc:2132} in {area:159} takes it."] = "{skill:171}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {area:159}의 {npc:2132}에게 가져가세요.",
	-- ["With {skill:182} learned, Eleanor also offers its Camping 101: {npc:2114} in {area:159} takes it."] = "{skill:182}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {area:159}의 {npc:2114}에게 가져가세요.",
	-- ["With {skill:186} learned, Eleanor also offers its Camping 101: {npc:4598} in the {zone:1458} (next guide) takes it."] = "{skill:186}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {zone:1458}(다음 가이드)의 {npc:4598}에게 가져가세요.",
	-- ["With {skill:197} learned, Eleanor also offers its Camping 101: {npc:3523} on the road west of {area:159} takes it."] = "{skill:197}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {area:159} 서쪽 길가의 {npc:3523}에게 가져가세요.",
	-- ["With {skill:202} learned, Eleanor also offers its Camping 101: {npc:4586} in the {zone:1458} (next guide) takes it."] = "{skill:202}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {zone:1458}(다음 가이드)의 {npc:4586}에게 가져가세요.",
	-- ["With {skill:333} learned, Eleanor also offers its Camping 101: {npc:5695} in the {area:159} inn takes it."] = "{skill:333}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {area:159} 여관의 {npc:5695}에게 가져가세요.",
	-- ["With {skill:393} learned, Eleanor also offers its Camping 101: {npc:6289} at {npc:1495}'s camp takes it."] = "{skill:393}을(를) 배웠다면 엘리노어가 해당 야영 기초 퀘스트도 줍니다. {npc:1495}의 야영지에 있는 {npc:6289}에게 가져가세요.",
	-- ["Zeppelin to {zone:1411}"] = "비행선으로 {zone:1411}에 가기",
	-- ["Zeppelin tower"] = "비행선 탑",
	-- ["in the inn: ask him about cooking"] = "여관 안: 요리에 대해 물어보세요",
	-- ["{area:16881} is the hollow at the west edge of the glades. The Shadowvale Lurchers and Mystics drop the bones; the bottles lie on the ground among them, and the {item:286269} is at the south end."] = "{area:16881}은(는) 숲 서쪽 끝의 분지입니다. {npc:260428}와(과) 비술사가 뼈를 떨어뜨리고, 병은 그들 사이 땅에 놓여 있으며, {item:286269}은(는) 남쪽 끝에 있습니다.",
	-- ["{item:286326}, from {npc:276020}"] = "{npc:276020}에게서 {item:286326}",
	-- ["{npc:10666}, the big abomination, walks the road a little further east. The {item:12737} grows along the road around him."] = "덩치 큰 누더기골렘 {npc:10666}은(는) 조금 더 동쪽 길을 걸어 다닙니다. {item:12737}은(는) 그 주변 길가에 자랍니다.",
	-- ["{npc:1495}: {npc:276020}, an elite abomination in the east"] = "{npc:1495}: 동쪽의 정예 누더기골렘 {npc:276020}",
	-- ["{npc:1525} and Ravaged Corpses shamble through the fields just west of {area:159}; Darkhounds roam a little further west, toward {npc:10666}."] = "{npc:1525}와(과) 심하게 훼손된 시체가 {area:159} 바로 서쪽 들판을 배회합니다. 암흑사냥개는 조금 더 서쪽, {npc:10666} 쪽에 돌아다닙니다.",
	-- ["{npc:1667} stands at the south end of the Scarlet farm."] = "{npc:1667}은(는) 붉은십자군 농장 남쪽 끝에 서 있습니다.",
	-- ["{npc:244808} and {npc:5667}"] = "{npc:244808}와(과) {npc:5667}",
	-- ["{npc:244808} and {npc:5667} stand beside the church."] = "{npc:244808}와(과) {npc:5667}이(가) 교회 옆에 서 있습니다.",
	-- ["{npc:3615}, the wind rider master"] = "와이번 조련사 {npc:3615}",
	-- ["{npc:6390} waits in the mausoleum on the hill just north of town: open the gate and fight him."] = "{npc:6390}은(는) 마을 바로 북쪽 언덕의 묘지에서 기다립니다. 문을 열고 그와 싸우십시오.",
}
