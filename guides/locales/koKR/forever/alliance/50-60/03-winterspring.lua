-- Korean (koKR): the guide forever/alliance/50-60/03-winterspring (forever/alliance/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync koKR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Korean (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Korean words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1448} Felwood · {zone:1447} Azshara · {zone:1452} Winterspring · {area:493} Moonglade · {zone:1457} Darnassus
	["{zone:1448} and Un'Goro first, then one unified {zone:1447} sweep, {zone:1448}, {zone:1452}, {area:493} and {zone:1457}."] = "",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "{area:2255}(으)로 날아가기",

	-- Step 2: Everlook
	-- {area:2255} Everlook · {npc:11754} Meggi Peppinrocker
	["The flight lands in {area:2255}: {npc:11754} and Umi stand around the town before you ride west."] = "",
	-- {npc:11754} Meggi Peppinrocker · {npc:9298} Donova Snowden · {area:2255} Everlook
	["{npc:11754}, for {npc:9298}: walks around {area:2255}, look inside the circle on the map"] = "",
	-- {npc:10305} Umi Rumplesnicker
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{npc:10305}: the Rogue Ice Thistles on the road west carry the furs"] = "",

	-- Step 3: The road west: feathers
	["The road west: feathers"] = "",
	-- {npc:9298} Donova Snowden
	-- plural, as words: Moontouched Feathers = {item:12383} Moontouched Feather · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast · Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["Moontouched Feathers lie on the ground all along the road west to {npc:9298}, where the Ragged Owlbeasts (53) roam: pick them up as you ride. Leave the Rogue Ice Thistles and Fledgling Chillwinds for the return pass at 54+."] = "",

	-- Step 4: Donova Snowden
	-- {npc:9298} Donova Snowden
	["{npc:9298} camps beside the hot springs at the western end of the road."] = "",
	-- {item:11243} Videre Elixir
	["With the {item:11243} from Gregan"] = "",

	-- Step 5: Donova Snowden
	-- {quest:5082} Threat of the Winterfall · {area:1769} Timbermaw Hold · {area:1998} Talonbranch Glade · {area:392} Ratchet
	["Take {quest:5082} now and clear the Winterfall camp on the return pass at 54+; head through {area:1769} to {area:1998} for {area:392} and Un'Goro first."] = "",
	["Worked on the return pass at 54+: keep it"] = "",
	-- {npc:9299} Gaeriyan · {area:976} Gadgetzan
	["{npc:9299}, at the graveyard just east of {area:976}, later in this guide"] = "",

	-- Step 6: Felwood
	-- {area:1769} Timbermaw Hold · {npc:9298} Donova Snowden · {zone:1448} Felwood · {area:1998} Talonbranch Glade
	["Through {area:1769}'s tunnel, just north of {npc:9298}, to {zone:1448} and south to {area:1998}."] = "",
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood
	["{area:1769}, {zone:1448} side"] = "",

	-- Step 7: Talonbranch Glade
	-- {area:1998} Talonbranch Glade
	["Ride south to {area:1998}, the night elves' camp on the road."] = "",

	-- Step 8: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "",

	-- Step 9: Fly to Theramore
	["Fly to Theramore"] = "테라모어 섬으로 비행",

	-- Step 10: The Barrens
	-- {zone:1413} The Barrens · {area:392} Ratchet
	["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "",

	-- Step 12: The Stone Circle
	-- {quest:3444} The Stone Circle
	["{quest:3444} stands on the hill just south-west of the flight master."] = "",

	-- Step 13: Islen Waterseer
	-- {npc:5901} Islen Waterseer
	["{npc:5901} stands on the coast south-east of town."] = "",
	-- {zone:1448} Felwood
	["For Greta in {zone:1448}, next on this guide"] = "",

	-- Step 14: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}(으)로 날아가기",
	-- {area:392} Ratchet · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {quest:4101} Cleansing Felwood
	["Fly north from {area:392} to {area:415} for {area:2479} turn-ins and {quest:4101} before heading south to Un'Goro at 52+."] = "",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} 비행 조련사",

	-- Step 15: Felwood: Emerald Sanctuary
	-- {area:415} Astranaar · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride east along the road from {area:415} and north into {zone:1448} to the {area:2479}."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",

	-- Step 16: The Emerald Sanctuary: Verifying the Corruption
	-- {area:2479} Emerald Sanctuary · {quest:5156} Verifying the Corruption
	["The {area:2479}: {quest:5156}"] = "",

	-- Step 17: The Emerald Sanctuary: Shadow Hold
	-- {area:2479} Emerald Sanctuary · {area:1770} Shadow Hold
	["The {area:2479}: {area:1770}"] = "",
	-- {npc:10924} Ivy Leafrunner · {npc:11079} Wynd Nightchaser · {area:2253} Starfall Village
	["{npc:10924}: for {npc:11079} in {area:2253}, later in this guide; keep it"] = "",

	-- Step 18: Statue of Malorne
	-- {area:1767} Irontree Woods · {object:661778} Statue of Malorne (no name in this language: may be words) · {quest:86611} Stag Lord's Bauble
	["Ride north up the road toward {area:1767} first and click the {object:661778} for {quest:86611}."] = "",
	-- {object:661778} Statue of Malorne (no name in this language: may be words) · {npc:9465} Golhine the Hooded · {area:1998} Talonbranch Glade
	["{object:661778}: for {npc:9465} at {area:1998}"] = "",

	-- Step 19: Irontree Woods: Cleansing Felwood
	-- {area:1767} Irontree Woods · {item:11503} Blood Amber
	-- plural, as words: Warpwood Moss Flayers = {npc:7100} Warpwood Moss Flayer
	["Ride north-east to the western edge of {area:1767} for {item:11503} from Warpwood Moss Flayers (52-53)."] = "",
	-- {item:11503} Blood Amber
	-- plural, as words: Warpwood Moss Flayers = {npc:7100} Warpwood Moss Flayer
	["{item:11503}, from Warpwood Moss Flayers"] = "",

	-- Step 20: Talonbranch Glade: Stag Lord's Bauble
	-- {area:1998} Talonbranch Glade · {npc:9465} Golhine the Hooded
	["Step east into {area:1998} to hand the bauble to {npc:9465}."] = "",

	-- Step 21: Arathandris Silversky: Cleansing Felwood
	-- {area:2479} Emerald Sanctuary · {quest:4101} Cleansing Felwood · {zone:1446} Tanaris · {area:1770} Shadow Hold
	["Ride south to the ruins by the {area:2479} to turn in {quest:4101} before flying south to {zone:1446} and Un'Goro ({area:1770} runs on your return pass at 52+)."] = "",
	-- {npc:9528} Arathandris Silversky
	["{npc:9528}, in the ruins just east of the Sanctuary"] = "",

	-- Step 22: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "",
	-- {area:1998} Talonbranch Glade · {area:415} Astranaar · {area:976} Gadgetzan · {zone:1446} Tanaris
	["Ride back to {area:1998} (or south to {area:415}) and fly to {area:976} in {zone:1446}."] = "",

	-- Step 23: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {quest:4243} Chasing A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} ({quest:4243}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "{area:976}의 경매장은 운고로 전 마지막 경매장입니다. 그곳에서 {npc:9623}({quest:4243})이(가) 호위 전에 {skill:202} 아이템인 {item:10561}을(를) 요구합니다: 이 연계를 하려면 여기서 하나 사십시오.",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, 내부",
	-- {npc:7876} Tran'rek
	["{npc:7876}, north side of town: the tar is in Un'Goro"] = "",

	-- Step 24: Steamwheedle Port: Screecher Spirits
	-- {area:977} Steamwheedle Port · {quest:3520} Screecher Spirits · {npc:8579} Yeh'kinya
	["Quick ride east across the dunes to {area:977} to turn in {quest:3520} to {npc:8579}."] = "",

	-- Step 25: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir
	["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299}은(는) 마을 바로 동쪽 묘지에 있는 유령입니다. 그곳에서 {item:11243}을(를) 마시면 죽습니다. 영혼을 해방한 뒤 유령 상태로 그에게 말을 거세요. 그런 다음 시체로 달려가 되살아나세요. 묘비는 근처에 있습니다.",
	-- {npc:8737} Linken · {area:541} Marshal's Refuge
	["{npc:8737} in {area:541}, Un'Goro: keep it"] = "",

	-- Step 26: Broken Pillar
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar
	["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "남서쪽으로 {area:1938}의 {npc:7771} 야영지로 가세요.",
	-- {npc:7771} Marvon Rivetseeker · {area:1417} Sunken Temple
	["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "",

	-- Step 28: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "{area:541}(으)로 날아가기",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} 비행 조련사",

	-- Step 29: Marshal's Refuge
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9999} Ringo · {npc:9117} J.D. Collie · {npc:9618} Karna Remtravel
	["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:9117} waits in the cave at the back of the refuge; {npc:9618} stands just outside, on the way out east."] = "",
	-- {npc:9997} Spraggle Frock
	["The wooden sign beside {npc:9997}"] = "{npc:9997} 옆의 나무 표지판",

	-- Step 30: J.D. Collie: Northern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: catch-up if not done on the first Un'Goro visit"] = "",

	-- Step 31: Linken
	-- {npc:8737} Linken · {npc:9117} J.D. Collie
	["{npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, 지하",
	-- {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["For {npc:9116} in {zone:1448}, later in this guide: keep it"] = "",

	-- Step 32: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9997} Spraggle Frock · {npc:6584} King Mosh
	["{npc:9166} circle the slopes east of the refuge: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "",

	-- Step 33: Northern Pylon
	["Northern Pylon"] = "북쪽 수정탑",
	["The pylon stands on the slope east of the refuge."] = "수정탑은 야영지 동쪽 비탈에 있습니다.",

	-- Step 34: A-Me 01
	-- {area:1943} Ironstone Plateau
	["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "동쪽으로 {area:1943}까지 가세요. 로봇은 고릴라들 사이에 서 있습니다. 그곳의 깊은 동굴에는 들어가지 마세요.",
	["Below ground"] = "지하",

	-- Step 35: A-Me 01, with a Mithril Casing
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing
	["{npc:9623}, with a {item:10561}"] = "",
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {npc:9618} Karna Remtravel · {area:541} Marshal's Refuge
	["{npc:9623} takes your {item:10561}, then asks you to see her back to {npc:9618} at {area:541}."] = "",

	-- Step 36: Escort A-Me 01
	-- {npc:9623} A-Me 01
	["Escort {npc:9623}"] = "",
	-- {npc:9623} A-Me 01 · {area:541} Marshal's Refuge
	["Stay with {npc:9623} on the walk down to {area:541}: the plateau's gorillas and the crater's beasts go for her on the way."] = "",

	-- Step 37: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau
	["{area:1943}: kill these as you meet them"] = "{area:1943}: 만나는 대로 처치하세요",
	-- {area:1943} Ironstone Plateau · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "고릴라는 수정탑 바로 동쪽의 {area:1943}에 삽니다. 여기 올라온 김에 지금 {npc:9619}에게 줄 가죽을 모으세요. 가장 깊은 동굴에는 들어가지 마세요. {npc:9622}은(는) 55레벨입니다.\n주의: 운고로 고릴라(50-51레벨)는 생명력이 25%로 떨어지면 20미터 안의 동료를 불러 도움을 요청합니다. 이 지역에는 고릴라로 가득한 동굴이 있어, 그곳에서 싸우면 많은 적이 몰려듭니다.",
	-- {item:11478} Un'Goro Gorilla Pelt
	["{item:11478}; below ground"] = "",
	-- {item:11479} Un'Goro Stomper Pelt
	["{item:11479}; below ground"] = "",
	-- {item:11480} Un'Goro Thunderer Pelt
	["{item:11480}; below ground"] = "",

	-- Step 39: J.D. Collie: Eastern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon"] = "",

	-- Step 40: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:4292} The Bait for Lar'korwi · {zone:1422} Western Plaguelands
	["Ride east across the crater floor to {npc:9619}'s camp at the foot of the ramp. Hold {quest:4292} (level 56) for the {zone:1422} guide's Un'Goro stop at 56+."] = "",
	-- {quest:4291} The Scent of Lar'korwi
	["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, 첫 방문 때부터 아직 가지고 있다면",
	["Worked on 04-western-plaguelands at 56+: keep it"] = "",
	-- {area:1943} Ironstone Plateau
	["The pelts come from the gorillas on {area:1943}"] = "가죽은 {area:1943}의 고릴라에게서 모읍니다",
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, 첫 방문 이후 라바사우루스가 비늘을 떨어뜨렸다면",

	-- Step 41: Damaged Blue Crystal
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417}은(는) {npc:9619}의 야영지에서 서쪽으로 조금만 가면 있습니다.",

	-- Step 44: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau · {area:541} Marshal's Refuge · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "",

	-- Step 45: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {zone:1422} Western Plaguelands
	["Hold {quest:4301} (level 55) for the {zone:1422} guide's Un'Goro stop at 56+."] = "",

	-- Step 46: The abandoned camp
	["The abandoned camp"] = "",
	-- {item:11113} Crate of Foodstuffs
	["The expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "",

	-- Step 47: Eastern Pylon
	["Eastern Pylon"] = "동쪽 수정탑",
	["The pylon stands on the eastern cliffs above the eastern jungle."] = "",

	-- Step 48: Eastern Crater: Un'Goro Soil
	-- {item:11018} Un'Goro Soil
	["Eastern Crater: {item:11018}"] = "",
	-- {item:11018} Un'Goro Soil · {area:537} Fire Plume Ridge
	["Gather {item:11018} from the dirt piles along the eastern crater right beside the pylon, staying clear of the stegodons in the south-west and the fire elementals on {area:537}."] = "",

	-- Step 49: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {npc:9047} Jenal · {zone:1457} Darnassus
	-- plural, as words: Venomhide Ravasaurs = {npc:6508} Venomhide Ravasaur
	["Gather twenty {quest:3764} from the dirt piles and creatures along the eastern crater (staying clear of the level-60 Venomhide Ravasaurs in the south-east and the stegodons in the south-west) for {npc:9047} in {zone:1457}."] = "",
	-- {quest:3764} Un'Goro Soil · {npc:9047} Jenal · {zone:1457} Darnassus
	["{quest:3764}, 20 for {npc:9047} in {zone:1457}"] = "",

	-- Step 50: Lakkari Tar Pits: kill these as you meet them
	-- {area:538} Lakkari Tar Pits
	["{area:538}: kill these as you meet them"] = "{area:538}: 만나는 대로 처치하세요",
	-- {area:538} Lakkari Tar Pits · {item:11834} Super Sticky Tar
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lords = {npc:6519} Tar Lord
	["Ride north-west to the {area:538} for {item:11834} from the Tar Beasts and Tar Lords (now at 52+)."] = "",

	-- Step 51: The Slithering Scar: Gorishi Scent Gland
	-- {area:540} The Slithering Scar
	-- plural, as words: Gorishi Workers = {npc:6552} Gorishi Worker
	["The Gorishi wasps of the {area:540} in the south carry the gland: work the south-eastern edge of the scar (54.8,82.4 to 54.2,84.6), clear of the higher packs and level 60 roaming demon to the north-west.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "",

	-- Step 52: The Gorishi hive
	["The Gorishi hive"] = "고리쉬 벌집",
	["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "분화구 남쪽을 따라 서쪽으로 가세요. 고리시 벌집이 그곳을 채우고 있습니다. 애벌레가 매달린 방인 부화장에 긁개 유리병을 사용하세요.",

	-- Step 53: Bones and equipment
	["Bones and equipment"] = "뼈와 장비",
	-- {item:11112} Research Equipment
	-- plural, as words: Dinosaur Bones = {item:11114} Dinosaur Bone
	["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle.\nCareful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away."] = "",

	-- Step 54: Western Pylon
	["Western Pylon"] = "서쪽 수정탑",
	["The pylon stands on the western cliffs."] = "수정탑은 서쪽 절벽에 있습니다.",

	-- Step 55: Krakle
	-- {area:543} Golakka Hot Springs · {npc:10302} Krakle
	["North-east from the pylon to {area:543}: {npc:10302} the goblin sits by the water."] = "",

	-- Step 56: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	["The lava vents are near the top of {area:537}, to the east."] = "",

	-- Step 57: Krakle
	-- {npc:10302} Krakle
	["Back west to {npc:10302} at the hot springs."] = "",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}, later in this guide: keep it"] = "",

	-- Step 58: Ringo
	-- {npc:9999} Ringo · {area:537} Fire Plume Ridge
	["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999}은(는) 분화구 한가운데 {area:537}의 남동쪽 비탈에 앉아 있습니다.",

	-- Step 59: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "{npc:9999} 호위",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "",

	-- Step 60: J.D. Collie: Northern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon hand-in"] = "",

	-- Step 61: J.D. Collie: Eastern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon hand-in"] = "",

	-- Step 63: Fly to Gadgetzan
	-- {area:541} Marshal's Refuge
	["{area:541} flight master"] = "{area:541} 비행 조련사",

	-- Step 64: Gadgetzan
	-- {zone:1422} Western Plaguelands
	["Pestlezugg's next task, Pawn Captures Queen, runs on the {zone:1422} guide's Un'Goro stop at 56+."] = "",

	-- Step 65: Fly to Astranaar: Shadow Hold and Silver Heart
	-- {area:415} Astranaar · {area:1770} Shadow Hold · {quest:4084} Silver Heart
	["Fly to {area:415}: {area:1770} and {quest:4084}"] = "",
	-- {area:976} Gadgetzan · {area:415} Astranaar · {area:2479} Emerald Sanctuary · {area:1770} Shadow Hold · {quest:4084} Silver Heart · {zone:1447} Azshara
	["Fly north from {area:976} to {area:415} and stop at {area:2479} for {area:1770} and {quest:4084} (now at 52+) before sweeping {zone:1447} at 53+."] = "",

	-- Step 67: The Emerald Sanctuary: Silver Heart
	-- {area:2479} Emerald Sanctuary · {quest:4084} Silver Heart
	["The {area:2479}: {quest:4084}"] = "",
	-- {quest:4084} Silver Heart · {item:11172} Silvery Claws · {item:11173} Irontree Heart · {area:1767} Irontree Woods
	["{quest:4084}: {item:11172} from the bears and {item:11173} from {area:1767}"] = "",

	-- Step 68: Shadow Hold braziers
	-- {area:1770} Shadow Hold
	["{area:1770} braziers"] = "{area:1770} 화로",
	-- {area:1770} Shadow Hold · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {item:11511} Cenarion Beacon · {npc:9528} Arathandris Silversky · {quest:4101} Cleansing Felwood
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills (optional: skip {npc:11018}'s rescue if it does not drop). The cultists drop Corrupted Soul Shards only while you carry a {item:11511}, which {npc:9528} hands out on request once {quest:4101} is done: without one, the shards are not there to get."] = "",
	-- {object:176159} Brazier of Malice
	["{object:176159}, below ground"] = "{object:176159}, 지하",
	-- {object:176160} Brazier of Suffering
	["{object:176160}, below ground"] = "{object:176160}, 지하",
	-- {object:176158} Brazier of Pain
	["{object:176158}, below ground"] = "{object:176158}, 지하",
	-- {object:176161} Brazier of Hatred
	["{object:176161}, below ground"] = "{object:176161}, 지하",
	-- {item:13140} Blood Red Key · {area:1770} Shadow Hold
	["{item:13140}, if one drops while clearing {area:1770}"] = "",
	-- {item:11515} Corrupted Soul Shard · {item:11511} Cenarion Beacon
	["{item:11515}, from the same cultists if you carry a {item:11511}"] = "",

	-- Step 69: A Strange Red Key
	-- {item:13140} Blood Red Key · {quest:5202} A Strange Red Key · {npc:11018} Arko'narin · {area:1770} Shadow Hold
	["Use the {item:13140} to start {quest:5202}, then free {npc:11018} from her cage in {area:1770}'s southern chamber."] = "",

	-- Step 70: Captured Arko'narin
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, in her cell; below ground"] = "{npc:11016}, 그녀의 감방에; 지하",

	-- Step 71: Arko'narin
	-- {area:1770} Shadow Hold
	["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "그녀를 {area:1770} 밖으로 인도하고 동굴 밖에 나올 때까지 살려 두세요. 먼저 돌아오는 길을 정리하세요.",

	-- Step 72: Irontree Woods: Irontree Heart
	-- {area:1767} Irontree Woods · {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper · Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Ride north-east to the northern rim of {area:1767} for an {item:11173} from Irontree Stompers (52-53), staying along this northern loop well clear of the Ancient Irontree Walkers (59, elite)."] = "",
	-- {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper
	["{item:11173}, from Irontree Stompers"] = "",

	-- Step 73: Silvery Claws
	-- {item:11172} Silvery Claws
	["Take {item:11172} from Angerclaw bears and Felpaw wolves along the road back south to the Sanctuary."] = "",
	-- {item:11172} Silvery Claws
	-- plural, as words: Angerclaw Bears = {npc:8956} Angerclaw Bear
	["{item:11172}, from Angerclaw Bears and Felpaw Wolves"] = "",

	-- Step 74: The Emerald Sanctuary: Shadow Hold and Silver Heart hand-ins
	-- {area:2479} Emerald Sanctuary · {area:1770} Shadow Hold · {quest:4084} Silver Heart
	["The {area:2479}: {area:1770} and {quest:4084} hand-ins"] = "",
	-- {area:1770} Shadow Hold · {quest:4084} Silver Heart · {zone:1447} Azshara · {quest:5242} A Final Blow · {npc:9517} Shadow Lord Fel'dan · {zone:1422} Western Plaguelands · {zone:1448} Felwood
	["Ride south to the Sanctuary to hand in {area:1770} and {quest:4084} before riding east into {zone:1447}. Hold {quest:5242} ({npc:9517} 57) for the {zone:1422} guide's {zone:1448} pass at 56+."] = "",
	-- {quest:5242} A Final Blow
	["{quest:5242}: worked on 04-western-plaguelands at 56+: keep it"] = "",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, 내부",
	-- {quest:4005} Aquementas · {zone:1446} Tanaris · {zone:1422} Western Plaguelands
	["{quest:4005}: summoned in {zone:1446} on the {zone:1422} guide's southern pass: keep it"] = "",

	-- Step 75: Jessir Moonbow
	-- {npc:11018} Arko'narin · {area:1770} Shadow Hold · {npc:11019} Jessir Moonbow · {quest:5204} Retribution of the Light · {npc:9518} Rakaiah · {zone:1422} Western Plaguelands · {zone:1448} Felwood
	["If you rescued {npc:11018} from {area:1770}, hand her report to {npc:11019} and hold {quest:5204} ({npc:9518} 56) for the {zone:1422} guide's {zone:1448} pass at 56+."] = "",
	-- {quest:5204} Retribution of the Light
	["{quest:5204}: worked alongside 5242 on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 76: Arathandris Silversky
	-- {npc:9528} Arathandris Silversky · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{npc:9528} takes the six Corrupted Soul Shards from {area:1770} on the spot."] = "",

	-- Step 77: Jadefire Glen: satyrs
	-- {area:2480} Jadefire Glen
	["{area:2480}: satyrs"] = "",
	-- {zone:1448} Felwood · {zone:1440} Ashenvale · {npc:7109} Jadefire Felsworn · {area:2480} Jadefire Glen · {npc:9454} Xavathras · {area:2481} Ruins of Constellas
	["On your way south out of {zone:1448} toward {zone:1440}, clear the {npc:7109}, Shadowstalkers and Rogues (50-52) in {area:2480} just west of the road, leaving {npc:9454} (54) at the {area:2481} for your return {zone:1448} pass at 53+."] = "",

	-- Step 78: Into Azshara
	-- {zone:1447} Azshara
	["Into {zone:1447}"] = "{zone:1447}(으)로",
	-- {zone:1448} Felwood · {zone:1440} Ashenvale · {area:2358} Forest Song · {area:3137} Talrendis Point · {zone:1447} Azshara
	["Ride south out of {zone:1448} into {zone:1440} and east past {area:2358} to {area:3137} for one unified {zone:1447} sweep."] = "",

	-- Step 79: Talrendis Point: Azshara follow-ups
	-- {area:3137} Talrendis Point · {zone:1447} Azshara
	["{area:3137}: {zone:1447} follow-ups"] = "",

	-- Step 83: Honey Wasps
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["Honey Wasps"] = "",
	-- {area:3137} Talrendis Point · {item:238503} Wild Honey
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["The Honey Wasps (47-49) swarm the hills north of {area:3137}: knock down the hives and kill the wasps for {item:238503}."] = "",

	-- Step 84: Talrendis Point: Wild Honey
	-- {npc:240482} Berdun Cliffbrew · {area:3137} Talrendis Point
	["Back south to {npc:240482} at {area:3137}."] = "",

	-- Step 85: Sanath Lim-yo
	-- {npc:8395} Sanath Lim-yo · {npc:8379} Archmage Xylem
	["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "",

	-- Step 86: Archmage Xylem
	["The apprentice at the top of the tower sends you back down."] = "",
	-- {area:1220} Thalassian Base Camp · {npc:8420} Kim'jael
	["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "",

	-- Step 87: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {area:1228} Shattered Strand
	["Ride east across the hills to {npc:239831} overlooking the {area:1228}."] = "",

	-- Step 88: Sesspira's Hoard
	-- {area:1221} Ruins of Eldarath · {object:524759} Sesspira's Hoard (no name in this language: may be words)
	["Ride west into the {area:1221} for {object:524759} among the eastern ruins."] = "",

	-- Step 89: Ruins of Eldarath: Arcane Runes
	-- {quest:3449} Arcane Runes · {area:1221} Ruins of Eldarath
	["Take rubbings of the three {quest:3449} scattered through the {area:1221}."] = "",

	-- Step 90: Ruins of Eldarath: Preserving Eldarath
	-- {npc:239822} Commander Truesong · {npc:239939} Lord Sarthiss
	-- plural, as words: Eldarath Relics = {item:280608} Eldarath Relic
	["Gather {npc:239822}'s Eldarath Relics from the Spitelash naga (50-51) and slay {npc:239939} (52) in the southern ruins."] = "",
	-- {item:280608} Eldarath Relic
	["{item:280608}, from the Spitelash naga"] = "",

	-- Step 91: Saria Fairmoon: Highborne Tablets
	-- {npc:239831} Saria Fairmoon
	["Back east to {npc:239831}."] = "",

	-- Step 92: Southridge Beach: Highborne Tablets
	-- {quest:88884} Highborne Tablets · {npc:239831} Saria Fairmoon
	["The three {quest:88884} lie in the ruins along the beach south of {npc:239831}."] = "",

	-- Step 93: Rune of Sael'hai
	-- {area:1231} Southridge Beach
	["The fourth Arcane Rune stands just west of {area:1231}."] = "",

	-- Step 94: Saria Fairmoon: Murloc Thieves
	-- {npc:239831} Saria Fairmoon · {quest:89037} Murloc Thieves · {npc:239971} Razorgill
	["Back north to {npc:239831} to pick up {quest:89037} for {npc:239971} on the eastern shore."] = "",

	-- Step 95: Ogtinc
	-- {npc:8405} Ogtinc · {area:1224} Bear's Head
	["Ride north-west to {npc:8405} at the {area:1224} in the hills above the road."] = "",

	-- Step 96: Ogtinc: Of Coursers We Know
	-- {npc:8405} Ogtinc
	["{npc:8405}: catch-up if 8254 was handed in before this guide"] = "",

	-- Step 97: Mosshoof Coursers
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers"] = "{npc:8761}",
	-- {area:1224} Bear's Head · {area:1219} Legashi Encampment
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224} toward the {area:1219}."] = "",

	-- Step 99: Ekkal
	-- {npc:235903} Ekkal · {npc:8420} Kim'jael
	["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s western camp."] = "",

	-- Step 100: Kim'jael
	-- {npc:8420} Kim'jael · {area:1219} Legashi Encampment · {area:1220} Thalassian Base Camp
	["{npc:8420} camps at the {area:1219} in the north; his equipment lies in crates at the eastern edge of the {area:1220} south-east of him."] = "",

	-- Step 101: Thalassian Base Camp: Kim'jael's Equipment
	-- {npc:8420} Kim'jael · {area:1220} Thalassian Base Camp · {npc:6647} Magister Hawkhelm
	-- plural, as words: Blackmaw Thralls = {npc:250023} Blackmaw Thrall · Blood Elf Surveyors = {npc:6198} Blood Elf Surveyor
	["Loot {npc:8420}'s four crates strictly along the eastern edge of the {area:1220}, clear of the Blackmaw Thralls (55-57, elite) patrolling the western and northern borders.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: pull the elves one at a time along the eastern crates."] = "",
	-- {item:274966} Silvermoon Shimmerwine
	["{item:274966}, from the blood elf surveyors and reclaimers"] = "",
	-- {item:20028} Glittering Dust
	["{item:20028}, from the blood elf surveyors and reclaimers"] = "",

	-- Step 102: Kim'jael and Legashi satyrs
	-- {npc:8420} Kim'jael
	["{npc:8420} and Legashi satyrs"] = "",
	-- {npc:8420} Kim'jael · {area:1228} Shattered Strand · {npc:235903} Ekkal
	["Hand the equipment back to {npc:8420}, take his follow-up for the {area:1228}, and clear {npc:235903}'s satyrs, rogues and hellcallers (51-53) in the western camp around {npc:8420}."] = "",

	-- Step 103: Ekkal: Report to Rageroar
	-- {npc:235903} Ekkal · {quest:86752} Report to Rageroar · {area:1225} Ursolan
	["Back south-west to {npc:235903} to hand in his satyrs and pick up {quest:86752} for {area:1225}."] = "",

	-- Step 104: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap
	["Ride north-east up the road to the furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 105: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 106: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235471} Fel Mote
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather a {item:235471} beside the cauldron."] = "",

	-- Step 107: Legashi Encampment: Satyrweed
	-- {item:235470} Satyrweed · {npc:250023} Blackmaw Thrall
	["Gather five {item:235470} along the northern and eastern side of the camp, well clear of the {npc:250023} (55-57, elite) patrolling to the west."] = "",

	-- Step 108: Legashi Cauldron: Running Firewater
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 109: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces
	["Step east to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54)."] = "",

	-- Step 110: Legashi Stronghold: Blackguards
	-- {area:16234} Legashi Stronghold
	["{area:16234}: Blackguards"] = "",
	-- {npc:235892} Prince Halanox
	-- plural, as words: Legashi Blackguards = {npc:236876} Legashi Blackguard
	["Kill Legashi Blackguards along the northern rim of the stronghold, well clear of {npc:235892} (55, elite) deeper inside."] = "",

	-- Step 111: Graal: Later, Satyr
	-- {npc:237007} Graal · {area:16234} Legashi Stronghold · {npc:236770} Korsa
	["Find {npc:237007} caged along the northern edge of {area:16234} and escort him back to {npc:236770} outside the camp."] = "",
	-- {npc:237007} Graal · {area:16234} Legashi Stronghold
	["Help {npc:237007} break out of {area:16234}"] = "",

	-- Step 112: Korsa: hand-in
	-- {npc:236770} Korsa
	["{npc:236770}: hand-in"] = "",
	-- {quest:86797} Return to Rageroar · {area:1225} Ursolan
	["{quest:86797} at {area:1225}"] = "",

	-- Step 113: Elder Bramblesnap and Rageroar
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906} and Rageroar"] = "",
	-- {area:1225} Ursolan · {npc:235906} Elder Bramblesnap · {npc:236573} Gatekeeper Rageroar · {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["Ride west back to {area:1225}: test {npc:235906}'s tincture and panacea on the beasts beside camp, and report back to {npc:236573} for {npc:11555} in {area:1769}."] = "",

	-- Step 114: Gatekeeper Rageroar: Timbermaw Reinforcements
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold
	["For {npc:11555} in {area:1769}, ahead on this guide: keep it"] = "",

	-- Step 115: Shattered Strand
	-- {area:1228} Shattered Strand · {npc:8420} Kim'jael
	-- plural, as words: Spitelash Myrmidons = {npc:6196} Spitelash Myrmidon
	["Ride south to the {area:1228}: Spitelash Myrmidons (50-51) and Sirens (50-52) drop {npc:8420}'s rune."] = "",

	-- Step 116: Kim'jael: Rune hand-in
	-- {npc:8420} Kim'jael
	["{npc:8420}: Rune hand-in"] = "",
	-- {npc:8420} Kim'jael
	["Quick ride back north to {npc:8420} with his rune."] = "",

	-- Step 117: Razorgill
	-- {area:1229} Tower of Eldara · {npc:239971} Razorgill · {item:238385} Memory Crystal
	["Ride south-east to the coast near the {area:1229}: {npc:239971} (52) leads the murlocs there and drops the {item:238385}."] = "",

	-- Step 118: Saria Fairmoon: A Monumental Task
	-- {npc:239831} Saria Fairmoon · {item:238385} Memory Crystal · {quest:89038} A Monumental Task · {area:1232} Ravencrest Monument
	["Ride south-west to {npc:239831} with the {item:238385} and pick up {quest:89038} for {area:1232}."] = "",
	-- {quest:89038} A Monumental Task · {item:238517} Mark of the Queen · {area:1232} Ravencrest Monument
	["{quest:89038}: {item:238517} at {area:1232}"] = "",

	-- Step 119: Pilot Xiggs Fuselighter
	-- {zone:1447} Azshara · {npc:8392} Pilot Xiggs Fuselighter · {item:10444} Standard Issue Flare Gun
	["Swim to the small island off the southern tip of {zone:1447}: if {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "",
	-- {quest:3461} Return to Tymor · {zone:1455} Ironforge
	["{quest:3461}: handed in on {zone:1455} arrival in 01-burning-steppes"] = "",

	-- Step 120: Pilot Xiggs Fuselighter: Return to Tymor
	-- {npc:8392} Pilot Xiggs Fuselighter
	["{npc:8392}: catch-up if 3449 was handed in before this guide"] = "",

	-- Step 121: Ravencrest Monument: Mark of the Queen
	-- {area:1232} Ravencrest Monument · {item:238517} Mark of the Queen · {npc:239831} Saria Fairmoon
	-- plural, as words: Spitelash Battlemasters = {npc:7885} Spitelash Battlemaster
	["Ride north-east to {area:1232} and loot the {item:238517} (clear a path to the monument first), then hand it back to {npc:239831} before finishing the Spitelash Battlemasters and Enchantresses at 53+."] = "",

	-- Step 122: Saria Fairmoon: Your Final Reward
	-- {npc:239831} Saria Fairmoon · {quest:89053} Your Final Reward · {npc:239822} Commander Truesong
	["Ride back north-west to {npc:239831}: she springs an ambush on {quest:89053}, then loot her knapsack beside camp for {npc:239822}."] = "",

	-- Step 123: Talrendis Point: Eldarath and Ill Tidings
	-- {area:3137} Talrendis Point · {quest:89470} Ill Tidings
	["{area:3137}: Eldarath and {quest:89470}"] = "",
	-- {area:3137} Talrendis Point · {quest:88809} Preserving Eldarath · {quest:89470} Ill Tidings · {npc:239822} Commander Truesong · {area:1232} Ravencrest Monument
	["Ride west to {area:3137} to turn in {quest:88809} and {quest:89470} to {npc:239822} so you tackle {area:1232} cleanly at 53+."] = "",

	-- Step 124: Ravencrest Monument: Reclaiming Ravencrest
	-- {area:1232} Ravencrest Monument · {npc:239822} Commander Truesong
	-- plural, as words: Spitelash Battlemasters = {npc:7885} Spitelash Battlemaster
	["Ride south-east to {area:1232} (now at 53+) to slay five Spitelash Battlemasters (53-54) and five Enchantresses (54-55) and nullify the three Naga Power Stones with {npc:239822}'s ward."] = "",

	-- Step 125: Ichor of Undeath
	-- {item:7972} Ichor of Undeath · {npc:7864} Lingering Highborne
	["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: {npc:7864}, 약 10%",

	-- Step 126: Sanath Lim-yo: Magic Dust
	-- {npc:8395} Sanath Lim-yo
	["Ride west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "",

	-- Step 128: The Temple of Zin-Malor
	-- {area:1223} Temple of Zin-Malor
	["The {area:1223}"] = "{area:1223}",
	-- {area:1223} Temple of Zin-Malor · {npc:8395} Sanath Lim-yo
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren
	["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "",

	-- Step 129: Sanath Lim-yo: The Siren's Coral
	-- {npc:8395} Sanath Lim-yo
	["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "",

	-- Step 130: Archmage Xylem: The Siren's Coral
	-- {npc:8395} Sanath Lim-yo
	["Back up through {npc:8395}'s teleport."] = "",
	-- {area:1417} Sunken Temple
	["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "",

	-- Step 131: Ogtinc: Ichor hand-in
	-- {npc:8405} Ogtinc
	["{npc:8405}: Ichor hand-in"] = "",

	-- Step 132: Talrendis Point: Reclaiming Ravencrest hand-in
	-- {area:3137} Talrendis Point · {quest:88812} Reclaiming Ravencrest
	["{area:3137}: {quest:88812} hand-in"] = "",

	-- Step 133: Commander Truesong: The Head of the Serpent
	-- {npc:8408} Warlord Krellian · {area:1221} Ruins of Eldarath · {zone:1448} Felwood
	["Optional: {npc:8408} in the {area:1221} is level 55; take him on if you are 54+ or skip straight west into {zone:1448}."] = "",
	-- {npc:239822} Commander Truesong · {npc:8408} Warlord Krellian · {area:1221} Ruins of Eldarath
	["{npc:239822}: {npc:8408} in the {area:1221}"] = "",

	-- Step 134: Warlord Krellian
	-- {area:1221} Ruins of Eldarath · {npc:8408} Warlord Krellian
	["Optional: ride east into the {area:1221} and slay {npc:8408} (55) for his head."] = "",

	-- Step 135: Talrendis Point: The Head of the Serpent
	-- {npc:239822} Commander Truesong · {zone:1448} Felwood
	["Back west to {npc:239822} before riding west into {zone:1448}."] = "",

	-- Step 136: Into Felwood
	-- {zone:1448} Felwood
	["Into {zone:1448}"] = "",
	-- {area:3137} Talrendis Point · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2480} Jadefire Glen
	["Ride west from {area:3137} across {zone:1440} and north up the road into {zone:1448} to {area:2480}."] = "",

	-- Step 137: Ruins of Constellas: Xavathras
	-- {area:2481} Ruins of Constellas · {npc:9454} Xavathras · {quest:4421} The Corruption of the Jadefire
	["Ride north to the back of the {area:2481} around 32.2,67.1 for {npc:9454} (54), finishing {quest:4421}. Clear the stealthed Shadowstalkers around him first, then pull {npc:9454} alone at full health."] = "",

	-- Step 138: The Emerald Sanctuary
	-- {npc:9116} Eridan Bluewind · {quest:4421} The Corruption of the Jadefire · {quest:4906} Further Corruption · {area:2618} Jadefire Run · {area:1762} Felpaw Village · {npc:10648} Xavaric
	["Ride south to {npc:9116} at the Sanctuary to turn in {quest:4421} and take {quest:4906}: clear the satyrs at {area:2618} on your ride north to {area:1762}, and leave {npc:10648} (55) for your return at 57+."] = "",
	-- {quest:4906} Further Corruption · {npc:10648} Xavaric
	["{quest:4906}: clear the satyrs now; {npc:10648} (55) waits for 04-western-plaguelands"] = "",

	-- Step 139: Jadefire Run: satyrs
	-- {area:2618} Jadefire Run
	["{area:2618}: satyrs"] = "",
	-- {area:2618} Jadefire Run · {area:1762} Felpaw Village · {npc:10648} Xavaric
	["Ride north up the road to {area:2618} on your way to {area:1762} and clear the level 52-54 Jadefire satyrs; skip {npc:10648} (55) at the back of the camp until your return pass at 57+."] = "",

	-- Step 140: Felpaw Village
	-- {area:1762} Felpaw Village · {area:1769} Timbermaw Hold · {quest:86798} Timbermaw Reinforcements · {npc:11555} Gorn One Eye · {quest:87346} Chieftain Bloodmaw · {zone:1422} Western Plaguelands
	["Ride north up the road to {area:1762}, west of {area:1769}'s cave mouth. Hand {quest:86798} to {npc:11555} inside the tunnel, and hold {quest:87346} (level 55-56) for the {zone:1422} guide's return through {area:1769} at 56+.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "",

	-- Step 141: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "",

	-- Step 142: Nafien
	-- {npc:11556} Salfa · {zone:1452} Winterspring
	["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "",

	-- Step 143: Nafien: Feathers
	-- {npc:15395} Nafien
	["{npc:15395}: Feathers"] = "",

	-- Step 144: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Step into the cave mouth of {area:1769}."] = "",

	-- Step 145: Kernda
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["{npc:11558} stands just inside the {area:1769} cave: she takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: 여기 돌아다닙니다: 지도에서 원 안을 보세요",

	-- Step 146: Gorn One Eye: Timbermaw Reinforcements
	-- {npc:11555} Gorn One Eye · {area:1769} Timbermaw Hold · {quest:87346} Chieftain Bloodmaw
	["Hand Rageroar's letter to {npc:11555} inside {area:1769} and hold {quest:87346} for your return pass at 56+."] = "",
	-- {quest:87346} Chieftain Bloodmaw
	["{quest:87346}, worked on 04-western-plaguelands at 56+"] = "",

	-- Step 147: Meilosh
	-- {npc:11557} Meilosh · {npc:11558} Kernda · {quest:6031} Runecloth
	["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} only from Friendly with the Timbermaw; otherwise skip it."] = "",
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	["{quest:6031}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "",
	-- {npc:11557} Meilosh
	["{npc:11557}; below ground"] = "{npc:11557}; 지하",

	-- Step 148: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "{zone:1452}(으)로",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Through {area:1769}'s tunnel to its {zone:1452} end."] = "",

	-- Step 149: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}은(는) {area:1769} 터널의 {zone:1452} 쪽 출구, 나오는 바로 그 자리에 서 있습니다.",

	-- Step 150: Donova Snowden
	-- {npc:9298} Donova Snowden · {npc:10302} Krakle · {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge · {area:2255} Everlook · {quest:5250} Starfall
	["Ride on to {npc:9298}'s camp beside the hot springs: hand in {npc:10302}'s note and take {quest:4842} (worked at {area:2256} later in this guide), then ride east along the road for {area:2255} and {quest:5250} before clearing the Winterfall camp at 56+."] = "",
	-- {quest:4842} Strange Sources · {area:2256} Darkwhisper Gorge
	["{quest:4842}: worked at {area:2256} later in this guide"] = "",

	-- Step 151: The road to Everlook: yeti furs
	-- {area:2255} Everlook
	["The road to {area:2255}: yeti furs"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti
	["The Rogue Ice Thistles (53-55) live along the road east toward {area:2255}. The hills east of {area:2255} hold the higher Ice Thistle Yetis (55-56), Matriarchs and Patriarchs: hunt the Rogue Ice Thistles here along the road."] = "",
	-- {item:12366} Thick Yeti Fur
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{item:12366}, from the Rogue Ice Thistles"] = "",

	-- Step 152: Everlook
	-- {area:2255} Everlook · {quest:977} Are We There, Yeti? · {zone:1422} Western Plaguelands
	["Ride east into {area:2255}: hold {quest:977} part 2 (Matriarchs 56-58) for the {zone:1422} guide's {area:2255} pass at 56+."] = "",
	-- {npc:11755} Harlo Wigglesworth · {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["{npc:11755}: for {npc:10301} in {area:2253}, just back up the road"] = "",
	-- {npc:10431} Gregor Greystone · {zone:1428} Burning Steppes
	["{npc:10431}: keep it for the Plaguelands, after {zone:1428}; inside"] = "",

	-- Step 153: Starfall Village
	-- {area:2253} Starfall Village · {npc:11079} Wynd Nightchaser · {npc:10301} Jaron Stoneshaper
	["Ride back north-west to {area:2253} on its hill: {npc:11079} and {npc:10301} stand together."] = "",
	-- {quest:5250} Starfall
	["The relics are in the ruins just south of {quest:5250}"] = "",

	-- Step 154: The Ruins of Kel'Theril
	-- {npc:10304} Aurora Skycaller · {zone:1423} Eastern Plaguelands
	["{npc:10304} in the {zone:1423} takes the four relic fragments, in the Plaguelands guide."] = "",

	-- Step 155: Jaron Stoneshaper's camp
	-- {npc:10301} Jaron Stoneshaper
	["{npc:10301}'s camp"] = "{npc:10301}의 야영지",
	-- {npc:10301} Jaron Stoneshaper · {area:2245} Mazthoril · {quest:4861} Enraged Wildkin · {zone:1422} Western Plaguelands · {area:2255} Everlook
	["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it. Leave {quest:4861} (56-58 owlbeasts) for the {zone:1422} guide's {area:2255} pass at 56+."] = "",

	-- Step 156: Darkwhisper Gorge
	-- {area:2245} Mazthoril · {area:2256} Darkwhisper Gorge · {quest:4842} Strange Sources · {area:2249} Frostwhisper Gorge
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["Skirt the road south from {area:2245} to {area:2256}'s mouth for {quest:4842}, and turn back as soon as discovery ticks.\nCareful: Frostmaul Giants and Preservers (59-60, elite) flank {area:2249} and Hederine demons (59-60, elite) hold {area:2256}: stay at the mouth."] = "",
	-- {area:2256} Darkwhisper Gorge
	["Discover {area:2256}"] = "",

	-- Step 157: Donova Snowden: Strange Sources
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs · {npc:11556} Salfa
	["Ride north-west back to {npc:9298} beside {area:2246} on your way to {npc:11556}."] = "",

	-- Step 158: Salfa: Winterfall Activity
	-- {npc:9298} Donova Snowden · {npc:11556} Salfa · {quest:5082} Threat of the Winterfall · {zone:1422} Western Plaguelands · {area:2255} Everlook
	["Ride north-west back past {npc:9298} to {npc:11556} at the tunnel mouth (hold {quest:5082} 5082 for the {zone:1422} guide's {area:2255}-to-{npc:9298} pass at 56+)."] = "",
	-- {area:2255} Everlook
	["Worked from {area:2255} on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 159: Sindrayl
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:10897} Sindrayl · {area:2361} Nighthaven
	["Take the {area:493} branch of {area:1769}'s tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn."] = "",

	-- Step 160: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "{area:702}(으)로 날아가기",
	-- {area:493} Moonglade · {area:702} Rut'theran Village · {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["Fly west from {area:493} to {area:702} for your final Kalimdor deliveries before hearthing to {zone:1455} for the {zone:1419} and {zone:1428}."] = "",

	-- Step 161: Rut'theran Village
	-- {area:702} Rut'theran Village · {npc:7916} Erelas Ambersky
	["The flight lands in {area:702}. {npc:7916} stands a short walk north-west of the flight master."] = "비행은 {area:702}에 착지합니다. {npc:7916}은(는) 비행 마스터에서 북서쪽으로 조금 걸어간 곳에 서 있습니다.",
	-- {quest:979} Find Ranshalla · {area:2255} Everlook
	["{quest:979}: worked from {area:2255} on 04-western-plaguelands at 56+: keep it"] = "",

	-- Step 163: Erelas Ambersky: Moontouched Wildkin
	-- {zone:1448} Felwood · {quest:978} Moontouched Wildkin · {zone:1452} Winterspring · {zone:1422} Western Plaguelands · {zone:2482} Mount Hyjal
	["If you were under 52 on the {zone:1448} guide's stop, take {quest:978} now for your {zone:1452} pass on the {zone:1422} guide before {zone:2482}."] = "",
	-- {npc:7916} Erelas Ambersky · {zone:1452} Winterspring
	["{npc:7916}: feathers along {zone:1452}'s road on 04-western-plaguelands"] = "",

	-- Step 165: Herald Moonstalker
	-- {npc:10878} Herald Moonstalker
	["{npc:10878} stands by the Temple of the Moon."] = "",

	-- Step 166: Jenal: Un'Goro Soil
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047} waits in the {area:1658}, west of the druids' building."] = "",
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil
	["{npc:9047}, in the {area:1658}: {quest:3764}"] = "",

	-- Step 168: Arch Druid Fandral Staghelm
	-- {area:1658} Cenarion Enclave · {npc:4217} Mathrengyl Bearwalker
	["Fandral stands at the top of the druids' building of the {area:1658}; {npc:4217}, next, is lower down inside it."] = "",
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "",

	-- Step 169: Fandral: Morrowgrain Research
	-- {quest:3781} Morrowgrain Research
	["Fandral: {quest:3781}"] = "",

	-- Step 171: Mathrengyl Bearwalker
	-- {npc:4217} Mathrengyl Bearwalker · {zone:1455} Ironforge · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["After {npc:4217}, the next guide hearths straight back to {zone:1455} for the {zone:1419} and {zone:1428}."] = "",
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}, 위층",
	-- {quest:6762} Rabine Saturna · {area:493} Moonglade · {zone:2482} Mount Hyjal
	["{quest:6762} in {area:493}: {zone:2482}'s {area:493} errand takes you to her; keep it"] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} has no druid trainer"] = "{zone:1455}에는 드루이드 상급자가 없습니다",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh."] = "이곳의 퍼볼그는 누구든 {item:12771}(약 10분의 1 확률: 이 퀘스트들에 필요한 처치 수 안에 나옵니다)과 {quest:8471}(약 30분의 1 확률)을(를) 떨어뜨릴 수 있습니다. 떨어진 것을 오른쪽 클릭하세요. 퍼볼그가 떨어뜨리는 {item:14047}은(는) 메일로쉬를 위해 보관하세요.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs (56-57) and Patriarchs (57-58) carry the horns.\nCareful: take the Matriarchs at the edge of the hills, one at a time, and leave the Patriarchs: their horns drop from both."] = "언덕으로 돌아가세요. 뿔은 맹렬한 얼음엉겅퀴설인(56-57)과 얼음엉겅퀴설인 우두머리(57-58)만 가지고 있습니다.\n주의: 맹렬한 얼음엉겅퀴설인을 언덕 가장자리에서 하나씩 잡고, 우두머리는 피하세요. 뿔은 둘 다에게서 나옵니다.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns."] = "언덕으로 돌아가세요. 맹렬한 얼음엉겅퀴설인과 덩치큰 얼음엉겅퀴설인만 뿔을 지니고 있습니다.",
	-- ["Back to {npc:11053} at {area:3197}."] = "{area:3197}의 {npc:11053}에게 돌아가세요.",
	-- ["Boat to {area:150}"] = "배를 타고 {area:150}(으)로",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "주의: 59레벨 정예 Ancient Irontree Walker가 {quest:5086} 사이에 서 있습니다. 야영지 북동쪽 끝(약 50.6,22.4)의 소산물을 하나씩 처치하고, 끌어오기 전마다 보행자가 있는지 살피십시오.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "분화구 남쪽을 가로질러 비탈 옆의 {npc:9619}에게 가세요.",
	-- ["Eastern Pylon and the crate"] = "동쪽 수정탑과 상자",
	-- ["Fly to {area:271}"] = "{area:271}(으)로 날아가세요",
	-- ["Fly to {area:3197}"] = "{area:3197}(으)로 비행",
	-- ["Follow the road east across the zone to the chapel."] = "길을 따라 동쪽으로 지역을 가로질러 예배당까지 가세요.",
	-- ["Follow the road west to {npc:9298}'s camp beside the hot springs."] = "길을 따라 서쪽으로 온천 옆 {npc:9298}의 야영지까지 가세요.",
	-- ["Follow the southern road east into the {area:139}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "남쪽 길을 따라 동쪽으로 {area:139}에 들어가세요. {area:2262}의 폐허는 그 남쪽에 있습니다. {npc:10926}의 유령은 남쪽 끝의 무너진 집 옆에서 놀고 있습니다.",
	-- ["Follow the southern road east into the {zone:1423}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "남쪽 길을 따라 동쪽으로 {zone:1423}에 들어가세요. {area:2262}의 폐허는 그 남쪽에 있습니다. {npc:10926}의 유령은 남쪽 끝의 무너진 집 옆에서 놀고 있습니다.",
	-- ["Follow {npc:9298}'s directions to the mouth of {area:2256}, past the Frostmaul giants: pass them one at a time."] = "{npc:9298}의 안내를 따라 서리망치거인들을 지나 {area:2256} 입구로 가세요. 거인은 하나씩 지나가세요.",
	-- ["For Kernda in {area:1769}: keep it"] = "{area:1769}의 케른다에게: 보관하세요",
	-- ["Free Darrowshire Spirits: talk to them"] = "{npc:11064} 해방: 대화하기",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}."] = "얼음엉겅퀴설인은 {area:2244} 남쪽 언덕에, 서리바람 키메라는 {area:2255} 쪽 계곡에 삽니다.",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}.\nCareful: the Ice Thistle Yetis are 55-56 and the Chimaeras 55-57: take the Rogue Ice Thistles (53-55) and the Fledgling Chillwinds (53-55) at the edge of the hills, and leave the Chillwind Ravagers (57-59) alone."] = "얼음엉겅퀴설인은 {area:2244} 남쪽 언덕에, 서리바람 키메라는 {area:2255} 쪽 골짜기에 삽니다.\n주의: 얼음엉겅퀴설인은 55-56레벨, 키메라는 55-57레벨입니다. 언덕 가장자리의 떠도는 얼음엉겅퀴설인(53-55)과 어린 서리바람 키메라(53-55)를 잡고, 갈퀴발톱 서리바람 키메라(57-59)는 피하세요.",
	-- ["Inside"] = "내부",
	-- ["Into {zone:1423}"] = "{zone:1423}(으)로",
	-- ["Its jars are filled on the {zone:1451} guide's Un'Goro visit: keep it"] = "단지는 {zone:1451} 가이드의 운고로 방문 때 채웁니다: 보관하세요",
	-- ["Keep it: Gregan in {zone:1444} brews the elixir later"] = "보관하세요: 나중에 {zone:1444}의 그레간이 비약을 만듭니다",
	-- ["Level 55 at {area:2246}"] = "{area:2246}에서 55레벨",
	-- ["North-west out of the camp to {area:199}, west of Andorhal: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54)."] = "야영지에서 북서쪽으로 안돌할 서쪽의 {area:199}까지 가세요. {npc:11075}(53)이(가) 비명소리 구울(54) 사이에서 가마솥을 지킵니다.",
	-- ["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the same ghost in {area:2262}."] = "{area:3197}에서 동쪽으로 난 길가, {area:197}에 {npc:10927}의 농가가 있습니다. 그녀의 {quest:5142} 퀘스트는 {area:2262}의 같은 유령에게 이어집니다.",
	-- ["On {npc:10978}, by the inn"] = "{npc:10978}에게, 여관 옆",
	-- ["Optional: {area:1417}"] = "선택: {area:1417}",
	-- ["Pick up the supplies around the wagon and take {npc:10301}'s amulet back from the owlbeasts nearby."] = "마차 주변의 보급품을 줍고, 근처 올빼미야수에게서 {npc:10301}의 목걸이를 되찾으세요.",
	-- ["Pristine Yeti Horns"] = "온전한 설인 뿔",
	-- ["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "퓨어하트, 두마, 밸러피스트, 맥도넬은 야영지 한가운데, 비행 조련사 옆에 서 있습니다.",
	-- ["Ride back south-east to the Sanctuary."] = "남동쪽의 성소로 돌아가세요.",
	-- ["Ride east along the road to {area:2255}."] = "길을 따라 동쪽 {area:2255}(으)로 가세요.",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "동쪽으로 {area:537}까지 가서 올라간 뒤, 꼭대기 근처 용암 분출구에서 {npc:10541}을(를) 사용하세요.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "동쪽을 따라 북쪽의 고릴라 고원으로 가세요. 55레벨 고릴라 {npc:9622}은(는) 가장 깊은 동굴에 있습니다. 먼저 동굴 입구의 고릴라를 정리하세요.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "북쪽으로 {area:2627}까지 가세요. {npc:12384}은(는) 무너진 오두막에 살고, 그의 영수증 장부는 근처의 무너진 여관에 있습니다.",
	-- ["Ride north-west back to the village."] = "북서쪽으로 마을까지 돌아가세요.",
	-- ["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "계곡을 따라 남동쪽으로 내려가 {area:2245}의 눈 속에 있는 {npc:10301}의 부서진 상자로 가세요. 부서진 마차가 그 바로 동쪽에 있습니다.",
	-- ["Ride west along the road to the night elf village."] = "길을 따라 서쪽으로 나이트 엘프 마을까지 가세요.",
	-- ["Ride west along the road to {npc:10301}."] = "길을 따라 서쪽으로 {npc:10301}에게 가세요.",
	-- ["Scare {npc:10978} with {item:12928}"] = "{item:12928}(으)로 {npc:10978} 겁주기",
	-- ["Short of level 54 after the yetis? Running the {area:1417} (50-54) instead of grinding gets you there faster in a group. Come back to {area:2255} afterwards."] = "설인 사냥 후에도 54레벨이 안 되나요? 사냥 대신 파티로 {area:1417}(50-54)을(를) 돌면 더 빨리 도달합니다. 그 후 {area:2255}(으)로 돌아오세요.",
	-- ["The Deadwood cauldron in {zone:1448}: keep it"] = "{zone:1448}의 마른가지일족 가마솥: 보관하세요",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "예배당 서쪽, {area:2264} 주변의 스컬지는 두 종류의 스컬지석을 모두 떨어뜨립니다. 그들에게서 대로우샤이어의 영혼이 솟아오르니 하나하나 대화해 풀어 주세요.\n주의: {npc:10411}은(는) 전투 밖에서는 보이지 않으며, 싸움이 시작되면 바위날개 가고일을 부릅니다. 3마리만 있으며 15분마다 다시 나타납니다.",
	-- ["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "타르 야수와 타르 군주는 분화구로 내려가는 길에 있는 피난처 남쪽의 {area:538}에서 뒹굴고 있습니다.",
	-- ["The Winterfall camp"] = "눈사태일족 야영지",
	-- ["The Winterfall furbolg village lies east of {area:2255}: Shaman (56-57), Den Watchers (55-56) and Ursa (57-58), all above you. Kill the Shaman first, they heal, and pull from the edge. {npc:10738} in the cave at the back is elite: stay out."] = "눈사태일족 펄볼그 마을은 {area:2255} 동쪽에 있습니다. 주술사(56-57), 보초(55-56), 펄볼그(57-58) 모두 당신보다 높습니다. 치유하는 주술사를 먼저 처치하고, 가장자리부터 끌어오세요. 뒤쪽 동굴의 {npc:10738}은(는) 정예이니 들어가지 마세요.",
	-- ["The crater"] = "분화구",
	-- ["The next guide starts here and flies to {area:3197}."] = "다음 가이드는 여기서 시작해 {area:3197}(으)로 날아갑니다.",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "수정탑은 {npc:9684}의 굴 위 동쪽 절벽에 있습니다. 탐험대의 {item:11113}은(는) 동쪽 밀림의 버려진 야영지에 있습니다.",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins and the Moontouched Feathers on the ground where the wildkin roam."] = "폐허는 {area:2253} 남쪽의 얼어붙은 호수 주변에 있습니다. 폐허에 놓인 유물 조각 네 개를 줍고, 올빼미야수가 돌아다니는 땅에서 달빛 깃든 깃털을 주우세요.",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "인형 조각 세 개는 {area:2262}의 무너진 집들에 있습니다. 하나를 주울 때 유령이 나타날 수 있습니다. 조각을 합쳐 인형을 만드세요.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten) and, rarely, a {quest:8471}: right-click whichever drops. Keep the {quest:6031} the furbolgs drop for Meilosh."] = "서쪽 눈사태일족 야영지는 {npc:11556}와(과) {npc:9298} 사이의 언덕에 있습니다. 이곳의 펄볼그는 누구든 {item:12771}(약 10분의 1 확률)을, 드물게 {quest:8471}을(를) 떨어뜨릴 수 있습니다. 떨어진 것을 오른쪽 클릭하세요. 펄볼그가 떨어뜨리는 {quest:6031}은(는) 메일로쉬를 위해 보관하세요.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Top up here first to level 55 on its Pathfinders (53-54) at the camp's edge: the Den Watchers inside are 55-56. Killing them raises your Timbermaw reputation and fills your bags with {item:14047} for Meilosh. Or, with a group, run {area:1584} or {area:2577} instead."] = "서쪽 눈사태일족 야영지는 {npc:11556}와(과) {npc:9298} 사이의 언덕에 있습니다. 먼저 야영지 가장자리의 눈사태일족 길잡이(53-54)를 잡아 55레벨까지 올리세요. 안쪽의 눈사태일족 굴 감시자는 55-56레벨입니다. 이들을 처치하면 나무구렁 평판이 오르고, 메일로쉬에게 줄 {item:14047}도 가방에 쌓입니다. 파티가 있다면 대신 {area:1584}이나 {area:2577}을(를) 도세요.",
	-- ["The western Winterfall furbolgs drop the beads."] = "서쪽 눈사태일족 펄볼그가 구슬을 떨어뜨립니다.",
	-- ["The {area:2247}"] = "{area:2247}",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["To {zone:1455}"] = "{zone:1455}(으)로",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for. Or, with a group, run {area:1584} or {area:2577} instead."] = "{area:2255}에서 퀘스트를 제출하기 전에 여기서 55.05레벨까지 올리세요. 제출하면 56레벨이 됩니다. {area:2246} 옆에 진을 친 눈사태일족 펄볼그(길잡이, 토템술사, 굴 감시자)를 사냥하세요. 이들을 처치하면 이곳 퀘스트와 {area:1769} 통과에 필요한 나무구렁 평판이 오르고, 그중 하나가 {quest:8471}을(를) 떨어뜨리며, 메일로쉬가 요구하는 룬무늬 옷감 30개도 모입니다. 파티가 있다면 대신 {area:1584}이나 {area:2577}을(를) 도세요.",
	-- ["Wait a moment for {npc:9116}"] = "{npc:9116}을(를) 잠시 기다리세요",
	-- ["Walk through {area:1769} to {zone:1448} and fly on to the Eastern Kingdoms ({area:442}, the boat to {area:150}). Fly to {area:271} and ride north up the road through Alterac to {area:3197}."] = "{area:1769}을(를) 지나 {zone:1448}(으)로 간 뒤 동부 왕국으로 날아가세요({area:442}, {area:150}행 배). {area:271}(으)로 날아가 알터랙을 지나는 길을 따라 북쪽으로 {area:3197}까지 가세요.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there at 47, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "귀환석이 {zone:1455}에 설정되어 있지 않습니다({zone:1425} 가이드는 47레벨에 그곳에 귀환 지점을 정하고, 이 가이드는 그곳을 통해 {zone:1452}을(를) 떠납니다). 대신 마을로 돌아올 때를 위해 {area:2255}에 귀환 지점을 정하세요.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "귀환석이 {zone:1455}에 설정되어 있지 않습니다({zone:1425} 가이드가 그곳에 귀환 지점을 정하고, 이 가이드는 그곳을 통해 {zone:1452}을(를) 떠납니다). 대신 마을로 돌아올 때를 위해 {area:2255}에 귀환 지점을 정하세요.",
	-- ["Your Hearthstone is still set at {zone:1455}: from there the gryphon to {area:3197} is about ten minutes quicker than {area:2255}'s flight to Theramore and the boat."] = "귀환석이 아직 {zone:1455}에 설정되어 있습니다. 그곳에서 {area:3197}행 그리폰을 타는 것이 {area:2255}에서 테라모어 섬으로 날아가 배를 타는 것보다 약 10분 빠릅니다.",
	-- ["Zaeldarr is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "잴다르는 정예이니 파티를 권장합니다. 그는 지역 남서쪽의 지하실인 {area:2261}의 맨 아래에서 기다립니다.",
	-- ["grind on {npc:7442}"] = "{npc:7442} 사냥",
	-- ["grind on {npc:7460} at the {area:2247}, {zone:1452}"] = "{zone:1452}의 {area:2247}에서 {npc:7460}을(를) 사냥하세요",
	-- ["{area:150} flight master"] = "{area:150} 비행 조련사",
	-- ["{area:1942}: kill these as you meet them"] = "{area:1942}: 만나는 대로 처치하세요",
	-- ["{area:199} cauldron"] = "{area:199} 가마솥",
	-- ["{area:2246}: kill these as you meet them"] = "{area:2246}: 만나는 대로 처치하세요",
	-- ["{area:2247}: kill these as you meet them"] = "{area:2247}: 만나는 대로 처치하세요",
	-- ["{area:2255} first, then Un'Goro, then {zone:1448} and {zone:1452} again."] = "먼저 {area:2255}, 그다음 운고로, 그리고 다시 {zone:1448}, {zone:1452}.",
	-- ["{area:2255} flight master"] = "{area:2255} 비행 조련사",
	-- ["{area:2255}'s inn"] = "{area:2255} 여관",
	-- ["{area:489} flight master"] = "{area:489} 비행 조련사",
	-- ["{item:12771}, a rare drop"] = "{item:12771}, 드문 전리품",
	-- ["{npc:10301}'s supplies"] = "{npc:10301}의 보급품",
	-- ["{npc:10431}: keep both for the Plaguelands; inside"] = "{npc:10431}: 둘 다 역병지대를 위해 보관하세요. 안",
	-- ["{npc:10431}: keep it for the Plaguelands; inside"] = "{npc:10431}: 역병지대를 위해 보관하세요. 안쪽",
	-- ["{npc:10926}'s doll"] = "{npc:10926}의 인형",
	-- ["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: {area:2262}을(를) 위해 보관하세요",
	-- ["{npc:10978}: {npc:7583} and {npc:10977} come later"] = "{npc:10978}: {npc:7583}와(과) {npc:10977}은(는) 나중에",
	-- ["{npc:11020}, below ground"] = "{npc:11020}, 지하",
	-- ["{npc:11038}: Zaeldarr is a level 54 elite"] = "{npc:11038}: 추방자 자엘다르는 54레벨 정예입니다",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "{npc:11063}의 다음 임무는 {area:2264}의 57-60레벨 스컬지 사이에서 해야 하니 건너뛰세요.",
	-- ["{npc:11118}: the last guide binds here, so this usually ticks at once"] = "{npc:11118}: 이전 가이드에서 이곳에 귀환 지점을 정하므로 보통 바로 완료됩니다",
	-- ["{npc:11556} guards the mouth of {area:1769}, north-west of {npc:9298}."] = "{npc:11556}은(는) {npc:9298} 북서쪽의 {area:1769} 입구를 지킵니다.",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}은(는) {area:1769} 터널의 {zone:1452} 쪽 출구, 나오는 바로 그 자리에 서 있습니다.",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: 흰개미는 나중에 {area:2627}에서 모읍니다",
	-- ["{npc:11629}: keep it for {area:2262}; inside"] = "{npc:11629}: {area:2262}을(를) 위해 보관하세요. 안",
	-- ["{npc:12250} is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "{npc:12250}은(는) 정예이니 파티를 권장합니다. 그는 지역 남서쪽의 지하실인 {area:2261}의 맨 아래에서 기다립니다.",
	-- ["{npc:8496}, inside"] = "{npc:8496}, 내부",
	-- ["{npc:9116} stands inside, in the {area:2479}."] = "{npc:9116}은(는) {area:2479} 안에 서 있습니다.",
	-- ["{npc:9517}; below ground"] = "{npc:9517}; 지하",
	-- ["{npc:9518}, below ground"] = "{npc:9518}, 지하",
	-- ["{npc:9616} works in the {object:32356}: hand him {zone:1448}'s ooze jars now, on your way through."] = "{npc:9616}은(는) 탐험가의 전당에서 일합니다. 지나가는 길에 {zone:1448}의 수액 단지를 지금 건네주세요.",
	-- ["{npc:9860}, below ground"] = "{npc:9860}, 지하",
	-- ["{npc:9861}, below ground"] = "{npc:9861}, 지하",
	-- ["{quest:5152}, in the {area:28}: keep it"] = "{quest:5152}, {area:28}에서: 보관하세요",
	-- ["{quest:5152}, in the {zone:1422}: keep it"] = "{quest:5152}, {zone:1422}에서: 보관하세요",
	-- ["{quest:6031}, for Meilosh later"] = "{quest:6031}, 나중에 메일로쉬에게",
	-- ["{quest:8471}, a rare drop"] = "{quest:8471}, 드문 전리품",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}: 길에서 만나는 대로 잡으세요",
	-- ["{zone:1455} flight master"] = "{zone:1455} 비행 조련사",
	-- ["{zone:1455} inn"] = "{zone:1455} 여관",
}
