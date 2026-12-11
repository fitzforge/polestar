-- Russian (ruRU): the guide forever/alliance/50-60/03-winterspring (forever/alliance/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:2255} Everlook · {zone:1448} Felwood · {zone:1452} Winterspring
	["{area:2255} first, then Un'Goro, then {zone:1448} and {zone:1452} again."] = "Сначала {area:2255}, затем Ун'Горо, потом снова {zone:1448} и {zone:1452}.",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "Летите сюда: {area:2255}",

	-- Step 2: Everlook
	-- {area:2255} Everlook · {npc:11754} Meggi Peppinrocker
	["The flight lands in {area:2255}: {npc:11754} and Umi stand around the town before you ride west."] = "",
	-- {npc:11754} Meggi Peppinrocker · {npc:9298} Donova Snowden · {area:2255} Everlook
	-- was: ["{npc:11754} walks around {area:2255}: look inside the circle on the map"] = "{npc:11754} ходит по месту {area:2255}: ищите внутри круга на карте"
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
	["Fly to Theramore"] = "Лететь на остров Терамор",

	-- Step 10: The Barrens
	-- {zone:1413} The Barrens · {area:392} Ratchet
	["From Theramore, ride west into the {zone:1413} and north up the coast to {area:392}."] = "Из Терамора езжайте на запад ({zone:1413}) и на север вдоль побережья сюда: {area:392}.",

	-- Step 11: Ratchet
	-- {npc:8496} Liv Rizzlefix
	["{npc:8496}: the ash is in Un'Goro; inside"] = "",

	-- Step 12: The Stone Circle
	-- {quest:3444} The Stone Circle
	["{quest:3444} stands on the hill just south-west of the flight master."] = "",

	-- Step 13: Islen Waterseer
	-- {npc:5901} Islen Waterseer
	["{npc:5901} stands on the coast south-east of town."] = "",
	-- {zone:1448} Felwood
	["For Greta in {zone:1448}, later in this guide: keep it"] = "",

	-- Step 14: Fly to Gadgetzan
	-- {area:976} Gadgetzan
	["Fly to {area:976}"] = "Летите сюда: {area:976}",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "Распорядитель полетов: {area:392}",

	-- Step 15: Gadgetzan
	-- {area:976} Gadgetzan · {npc:9623} A-Me 01 · {quest:4243} Chasing A-Me 01 · {item:10561} Mithril Casing · {skill:202} Engineering
	["{area:976}'s Auction House is the last one before Un'Goro. There, {npc:9623} ({quest:4243}) asks for a {item:10561}, an {skill:202} item, before her escort: buy one here if you want that chain."] = "Аукцион в месте {area:976} – последний перед Ун'Горо. Там {npc:9623} ({quest:4243}) просит {item:10561}, инженерный предмет ({skill:202}), перед сопровождением: купите здесь, если хотите эту цепочку.",
	-- {npc:5594} Alchemist Pestlezugg
	["{npc:5594}, inside"] = "{npc:5594}, внутри",
	-- {npc:7876} Tran'rek
	["{npc:7876}, north side of town: the tar is in Un'Goro"] = "",

	-- Step 16: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir
	["{npc:9299} is a ghost at the graveyard just east of town: drink a {item:11243} there, which kills you, release your spirit and talk to him as a ghost. Then run back to your body to come back to life: the gravestone stands nearby."] = "{npc:9299} – призрак на кладбище чуть к востоку от городка: выпейте там {item:11243} (он вас убьет), освободите дух и поговорите с ним в облике призрака. Затем бегите обратно к телу, чтобы ожить: надгробие стоит неподалеку.",
	-- {npc:8737} Linken · {area:541} Marshal's Refuge
	["{npc:8737} in {area:541}, Un'Goro: keep it"] = "",

	-- Step 17: Broken Pillar
	-- {npc:7771} Marvon Rivetseeker · {area:1938} Broken Pillar
	["Ride south-west to {npc:7771}'s camp at the {area:1938}."] = "Езжайте на юго-запад к лагерю ({npc:7771}): {area:1938}.",
	-- {npc:7771} Marvon Rivetseeker · {area:1417} Sunken Temple
	["{npc:7771}'s next task, Into the Depths, is inside the {area:1417}: skip it."] = "",

	-- Step 19: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "Летите сюда: {area:541}",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "Распорядитель полетов: {area:976}",

	-- Step 20: Marshal's Refuge
	-- {area:976} Gadgetzan · {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock · {npc:9999} Ringo · {npc:9117} J.D. Collie · {npc:9618} Karna Remtravel
	["Fly from {area:976} to {area:541}. {npc:9997}'s friend {npc:9999} has gone missing; {npc:9117} waits in the cave at the back of the refuge; {npc:9618} stands just outside, on the way out east."] = "",
	-- {npc:9997} Spraggle Frock
	["The wooden sign beside {npc:9997}"] = "",

	-- Step 21: J.D. Collie: Northern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon"] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground: catch-up if not done on the first Un'Goro visit"] = "",

	-- Step 22: Linken
	-- {npc:8737} Linken · {npc:9117} J.D. Collie
	["{npc:8737} stands at the back of the refuge, with {npc:9117} in the cave behind him."] = "",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, под землей",
	-- {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["For {npc:9116} in {zone:1448}, later in this guide: keep it"] = "",

	-- Step 23: Pterrordax
	-- {npc:9166} Pterrordax · {npc:9997} Spraggle Frock · {npc:6584} King Mosh
	["{npc:9166} circle the slopes east of the refuge: they count for {npc:9997}.\nCareful: {npc:6584} (60), a rare devilsaur, roams the crater's west around 27,46: if you meet him, ride away."] = "",

	-- Step 24: Northern Pylon
	["Northern Pylon"] = "Северный пилон",
	["The pylon stands on the slope east of the refuge."] = "Пилон стоит на склоне к востоку от лагеря.",

	-- Step 25: A-Me 01
	-- {area:1943} Ironstone Plateau
	["Ride east to {area:1943}, where the robot stands among the gorillas. Stay out of the deep cave there."] = "Езжайте на восток: {area:1943}, где робот стоит среди горилл. Не заходите там в глубокую пещеру.",
	["Below ground"] = "Под землей",

	-- Step 26: A-Me 01, with a Mithril Casing
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing
	["{npc:9623}, with a {item:10561}"] = "",
	-- {npc:9623} A-Me 01 · {item:10561} Mithril Casing · {npc:9618} Karna Remtravel · {area:541} Marshal's Refuge
	["{npc:9623} takes your {item:10561}, then asks you to see her back to {npc:9618} at {area:541}."] = "",

	-- Step 27: Escort A-Me 01
	-- {npc:9623} A-Me 01
	["Escort {npc:9623}"] = "",
	-- {npc:9623} A-Me 01 · {area:541} Marshal's Refuge
	["Stay with {npc:9623} on the walk down to {area:541}: the plateau's gorillas and the crater's beasts go for her on the way."] = "",

	-- Step 28: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau
	["{area:1943}: kill these as you meet them"] = "{area:1943}: убивайте их по пути",
	-- {area:1943} Ironstone Plateau · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, just east of the pylon: take the pelts for {npc:9619} now, while you are up here. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "Гориллы живут здесь: {area:1943}, чуть к востоку от пилона. Соберите шкуры для {npc:9619} сейчас, пока вы наверху. Не заходите в самую глубокую пещеру: {npc:9622} – 55-го уровня.\nОсторожно: гориллы Ун'Горо (50–51-го уровня), потеряв 75% здоровья, зовут на помощь союзников в радиусе 20 ярдов. В этой местности есть пещера, полная обезьян, и бой там привлечет много противников.",
	-- {item:11478} Un'Goro Gorilla Pelt
	["{item:11478}; below ground"] = "{item:11478}; под землей",
	-- {item:11479} Un'Goro Stomper Pelt
	["{item:11479}; below ground"] = "{item:11479}; под землей",
	-- {item:11480} Un'Goro Thunderer Pelt
	["{item:11480}; below ground"] = "{item:11480}; под землей",

	-- Step 30: J.D. Collie: Eastern Pylon
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon"] = "",

	-- Step 31: Lakkari Tar Pits: kill these as you meet them
	-- {area:538} Lakkari Tar Pits
	["{area:538}: kill these as you meet them"] = "{area:538}: убивайте их по пути",
	-- {area:538} Lakkari Tar Pits
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Tar Lords = {npc:6519} Tar Lord
	["The Tar Beasts and Tar Lords wallow in the {area:538}, south of the refuge on the way down into the crater."] = "Смоляные чудища и смоляные повелители барахтаются здесь: {area:538} – к югу от убежища, по пути вниз в кратер.",

	-- Step 32: The crater
	["The crater"] = "Кратер",
	-- {area:538} Lakkari Tar Pits · {area:537} Fire Plume Ridge · {area:540} Slithering Scar · {item:11018} Un'Goro Soil
	-- plural, as words: Tar Beasts = {npc:6517} Tar Beast · Gorishi Workers = {npc:6552} Gorishi Worker
	["Tar Beasts wallow in the {area:538}; the fire elementals of {area:537} in the middle carry the ash; the Gorishi wasps of the {area:540} in the south carry the gland. Every creature in the crater can drop {item:11018}.\nCareful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd."] = "",

	-- Step 33: Torwa Pathfinder
	-- {npc:9619} Torwa Pathfinder · {quest:4292} The Bait for Lar'korwi · {zone:1451} Silithus
	["{npc:9619} camps at the foot of the ramp into the crater. Hold {quest:4292} (level 56) for the {zone:1451} guide's Un'Goro stop at 58+."] = "",
	-- {quest:4291} The Scent of Lar'korwi
	["{quest:4291}, if you still carry it from the first visit"] = "{quest:4291}, если оно еще осталось с первого визита",
	["Worked on 06-silithus at 58+: keep it"] = "",
	-- {area:1943} Ironstone Plateau
	["The pelts come from the gorillas on {area:1943}"] = "Шкуры – с горилл на плато: {area:1943}",
	-- {quest:87494} Microcrystal Contamination
	["{quest:87494}, if a ravasaur dropped the scale since the first visit"] = "{quest:87494}, если с первого визита с равазавра выпала чешуя",

	-- Step 34: Damaged Blue Crystal
	-- {item:280417} Damaged Blue Crystal · {npc:9619} Torwa Pathfinder
	["The {item:280417} is a short ride west of {npc:9619}'s camp."] = "{item:280417} – недалеко к западу от лагеря {npc:9619}.",

	-- Step 37: Ironstone Plateau: kill these as you meet them
	-- {area:1943} Ironstone Plateau · {area:541} Marshal's Refuge · {npc:9619} Torwa Pathfinder · {npc:9622} U'cha
	-- plural, as words: Un'Goro Gorillas = {npc:6514} Un'Goro Gorilla
	["The gorillas live on {area:1943}, east of {area:541}. Keep their pelts for {npc:9619}. Stay out of the deepest cave: {npc:9622} is level 55.\nCareful: Un'Goro Gorillas (level 50-51) call for help from allies within 20 yd once they drop to 25% health. There is a cave full of apes in the area, and fighting there brings many adds."] = "",

	-- Step 38: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {zone:1451} Silithus
	["Hold {quest:4301} (level 55) for the {zone:1451} guide's Un'Goro stop at 59+."] = "",
	["Worked on 06-silithus at 59+: keep it"] = "",

	-- Step 39: The abandoned camp
	["The abandoned camp"] = "",
	-- {item:11113} Crate of Foodstuffs
	["The expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "",

	-- Step 40: Eastern Pylon
	["Eastern Pylon"] = "Восточный пилон",
	["The pylon stands on the eastern cliffs above the eastern jungle."] = "",

	-- Step 41: The Marshlands: kill these as you meet them
	-- {area:1942} The Marshlands
	["{area:1942}: kill these as you meet them"] = "{area:1942}: убивайте их по пути",

	-- Step 42: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["Gather twenty {quest:3764} from dirt piles and creatures around the crater for Jenal in {zone:1457} (handed in on the next guide)."] = "",
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["{quest:3764}, 20 for Jenal in {zone:1457}"] = "",

	-- Step 43: The Gorishi hive
	["The Gorishi hive"] = "Улей Гориши",
	["West along the south of the crater: the Gorishi hive fills it. Use the Scraping Vial on a hatchery, a chamber with hanging larvae."] = "На запад вдоль южной части кратера: ее занимает улей силитидов Гориши. Используйте пузырек для соскоба в инкубаторе – камере со свисающими личинками.",

	-- Step 44: Bones and equipment
	["Bones and equipment"] = "Кости и оборудование",
	-- {item:11112} Research Equipment
	-- plural, as words: Dinosaur Bones = {item:11114} Dinosaur Bone
	["West across the south of the crater: Dinosaur Bones lie on the ground in the south-west, among the stegodons: those are elite, pick the bones up around them and take the rest from the Diemetradons. The expedition's {item:11112} lies in the south-west jungle.\nCareful: Gruff (57), a rare devilsaur, prowls the south around 38,75: if you meet him, ride away."] = "",

	-- Step 45: Western Pylon
	["Western Pylon"] = "Западный пилон",
	["The pylon stands on the western cliffs."] = "Пилон стоит на западных утесах.",

	-- Step 46: Krakle
	-- {area:543} Golakka Hot Springs · {npc:10302} Krakle
	["North-east from the pylon to {area:543}: {npc:10302} the goblin sits by the water."] = "",

	-- Step 47: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge
	["The lava vents are near the top of {area:537}, to the east."] = "",

	-- Step 48: Krakle
	-- {npc:10302} Krakle
	["Back west to {npc:10302} at the hot springs."] = "",
	-- {npc:9298} Donova Snowden · {zone:1452} Winterspring
	["Ends with {npc:9298} in {zone:1452}, later in this guide: keep it"] = "",

	-- Step 49: Ringo
	-- {npc:9999} Ringo · {area:537} Fire Plume Ridge
	["{npc:9999} sits on the south-east slope of {area:537}, in the middle of the crater."] = "{npc:9999} сидит на юго-восточном склоне вулкана ({area:537}) в середине кратера.",

	-- Step 50: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "Сопроводите NPC {npc:9999}",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "",

	-- Step 51: J.D. Collie: Northern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Northern Pylon hand-in"] = "",

	-- Step 52: J.D. Collie: Eastern Pylon hand-in
	-- {npc:9117} J.D. Collie
	["{npc:9117}: Eastern Pylon hand-in"] = "",

	-- Step 54: Fly to Gadgetzan
	-- {area:541} Marshal's Refuge
	["{area:541} flight master"] = "Распорядитель полетов ({area:541})",

	-- Step 55: Gadgetzan
	-- {npc:10041} Gorishi Hive Queen · {area:540} Slithering Scar
	["Pestlezugg's next task, Pawn Captures Queen, sends you back to the {npc:10041} in the {area:540}: skip it."] = "",

	-- Step 57: Liv Rizzlefix
	-- {npc:8496} Liv Rizzlefix
	["{npc:8496}, inside"] = "{npc:8496}, внутри",

	-- Step 58: Fly to Talrendis Point
	-- {area:3137} Talrendis Point
	["Fly to {area:3137}"] = "Летите сюда: {area:3137}",
	-- {area:3137} Talrendis Point · {zone:1447} Azshara · {zone:1448} Felwood · {area:1225} Ursolan
	["Fly north to {area:3137} in {zone:1447} (on the same flight line to {zone:1448}) to clear northern {zone:1447}'s level 53-54 {area:1225} and Legashi quests at level before riding west into {zone:1448}."] = "",

	-- Step 59: Ekkal: Report to Rageroar
	-- {area:3137} Talrendis Point · {npc:235903} Ekkal · {quest:86752} Report to Rageroar
	["Ride north-east up the road from {area:3137}: stop by {npc:235903} to pick up {quest:86752}."] = "",

	-- Step 60: Ursolan
	-- {area:1225} Ursolan · {quest:86799} Encroaching Corruption · {npc:235909} Furze · {npc:235906} Elder Bramblesnap
	["Ride north-east up the road to the furbolg camp at {area:1225}: take {quest:86799} from {npc:235909} and speak with {npc:235906} just north-west of him."] = "",
	-- {npc:235906} Elder Bramblesnap · {object:506307} Legashi Cauldron (no name in this language: may be words)
	["{npc:235906}: {object:506307} to the east"] = "",

	-- Step 61: Gatekeeper Rageroar
	-- {npc:236573} Gatekeeper Rageroar · {npc:235906} Elder Bramblesnap
	["{npc:236573}, beside {npc:235906}"] = "",
	-- {npc:236573} Gatekeeper Rageroar · {npc:236770} Korsa · {area:16234} Legashi Stronghold
	["{npc:236573}: {npc:236770} at {area:16234}"] = "",

	-- Step 62: Legashi Encampment
	-- {object:506307} Legashi Cauldron (no name in this language: may be words) · {item:235470} Satyrweed · {item:235471} Fel Mote · {npc:250023} Blackmaw Thrall
	["Ride east to the {object:506307} in the satyr camp: kill nearby Legashi satyrs (51-54) for the Firewater Recipe, then gather five {item:235470} and a {item:235471} right around the camp.\nCareful: {npc:250023} (55-57, elite) patrols the western edge of the camp: steer around him while gathering {item:235470}."] = "",
	-- {quest:86927} Running Firewater · {npc:235906} Elder Bramblesnap · {area:1225} Ursolan
	["{quest:86927}: back to {npc:235906} at {area:1225}"] = "",

	-- Step 63: Korsa: Legashi Stronghold
	-- {npc:236770} Korsa · {area:16234} Legashi Stronghold · {quest:86777} Master Feardred · {quest:86792} Thinning Their Forces · {npc:235892} Prince Halanox
	["Step east to {npc:236770} outside {area:16234} for {quest:86777} (53) and {quest:86792} (53-54).\nCareful: {npc:235892} (55, elite) stands deep inside the stronghold: pull the Hellraisers, Soulstealers and Blackguards at the outer edge away from him."] = "",

	-- Step 64: Elder Bramblesnap: Tincture and Panacea
	-- {npc:235906} Elder Bramblesnap
	["{npc:235906}: Tincture and Panacea"] = "",
	-- {npc:235906} Elder Bramblesnap · {area:1225} Ursolan · {npc:235909} Furze
	["Ride west back to {npc:235906} at {area:1225}: test his tincture on three weakened beasts right beside camp, then deliver the panacea to {npc:235909}."] = "",

	-- Step 65: Felwood
	-- {zone:1447} Azshara · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Ride south-west out of {zone:1447} into {zone:1440} and north along the road into {zone:1448} to the {area:2479}, the druids' camp by the road."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "",

	-- Step 66: The Emerald Sanctuary
	-- {npc:10924} Ivy Leafrunner · {npc:11079} Wynd Nightchaser · {area:2253} Starfall Village
	["{npc:10924}: for {npc:11079} in {area:2253}, later in this guide; keep it"] = "",
	-- {quest:4084} Silver Heart · {item:11172} Silvery Claws · {item:11173} Irontree Heart · {area:1767} Irontree Woods · {area:1770} Shadow Hold
	["{quest:4084}: {item:11172} from the bears and {item:11173} from {area:1767} north of {area:1770}"] = "",

	-- Step 67: Jadefire Glen and Ruins of Constellas
	-- {area:2480} Jadefire Glen · {area:2481} Ruins of Constellas
	["{area:2480} and {area:2481}"] = "",
	-- {npc:9454} Xavathras · {area:2481} Ruins of Constellas
	["The Jadefire satyrs hold the glen west of the road, with {npc:9454} (54) at the back of the {area:2481} around 32.2,67.1. Clear the stealthed Shadowstalkers around him first, then pull {npc:9454} alone at full health."] = "",

	-- Step 68: Shadow Hold braziers
	-- {area:1770} Shadow Hold
	["{area:1770} braziers"] = "Жаровни: {area:1770}",
	-- {area:1770} Shadow Hold · {item:13140} Blood Red Key · {npc:11018} Arko'narin · {npc:9528} Arathandris Silversky
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{area:1770} is full of level 53-55 Shadow Council mobs in large linked groups, many with stuns. The Darkweavers, Warlocks and Enforcers drop the {item:13140} about once in thirty kills, and it opens {npc:11018}'s cell. Keep six Corrupted Soul Shards for {npc:9528} by the Sanctuary."] = "",
	-- {object:176159} Brazier of Malice
	["{object:176159}, below ground"] = "{object:176159}, под землёй",
	-- {object:176160} Brazier of Suffering
	["{object:176160}, below ground"] = "{object:176160}, под землёй",
	-- {object:176158} Brazier of Pain
	["{object:176158}, below ground"] = "{object:176158}, под землёй",
	-- {object:176161} Brazier of Hatred
	["{object:176161}, below ground"] = "{object:176161}, под землёй",
	-- {item:11515} Corrupted Soul Shard · {npc:9528} Arathandris Silversky
	["{item:11515}, from the same cultists for {npc:9528}"] = "",
	-- {npc:11016} Captured Arko'narin
	["{npc:11016}, in her cell; below ground"] = "{npc:11016}, в её клетке; под землёй",

	-- Step 69: Arko'narin
	-- {area:1770} Shadow Hold
	["Lead her out of {area:1770} and keep her alive until she is outside the cave: clear the way back first."] = "Выведите её из {area:1770} и не дайте ей погибнуть, пока она не выйдет из пещеры: сначала зачистите обратный путь.",

	-- Step 70: Statue of Malorne
	-- {area:1770} Shadow Hold · {area:1767} Irontree Woods · {object:661778} Statue of Malorne (no name in this language: may be words) · {quest:86611} Stag Lord's Bauble
	["On the ride north-east from {area:1770} toward {area:1767}, click the {object:661778} for {quest:86611}."] = "",
	-- {object:661778} Statue of Malorne (no name in this language: may be words) · {npc:9465} Golhine the Hooded · {area:1998} Talonbranch Glade
	["{object:661778}: for {npc:9465} at {area:1998}"] = "",

	-- Step 71: Irontree Woods: Silver Heart
	-- {area:1767} Irontree Woods · {item:11173} Irontree Heart · {item:11172} Silvery Claws
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper · Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	["Ride north-east to the northern edge of {area:1767} for an {item:11173} from the Irontree Stompers (52-53), staying north of the Ancient Irontree Walkers (59, elite), and take {item:11172} from the Angerclaw bears along the road back south."] = "",
	-- {item:11173} Irontree Heart
	-- plural, as words: Irontree Stompers = {npc:7139} Irontree Stomper
	["{item:11173}, from Irontree Stompers"] = "",
	-- {item:11172} Silvery Claws
	-- plural, as words: Angerclaw Bears = {npc:8956} Angerclaw Bear
	["{item:11172}, from Angerclaw Bears and Felpaw Wolves"] = "",

	-- Step 72: Talonbranch Glade: Stag Lord's Bauble
	-- {area:1998} Talonbranch Glade · {npc:9465} Golhine the Hooded
	["Step east into {area:1998} to hand the bauble to {npc:9465}."] = "",

	-- Step 73: The Emerald Sanctuary
	-- {quest:4906} Further Corruption · {npc:10648} Xavaric · {quest:5204} Retribution of the Light · {npc:9518} Rakaiah · {quest:5242} A Final Blow · {npc:9517} Shadow Lord Fel'dan · {zone:1451} Silithus · {zone:1448} Felwood
	["Ride back south to the Sanctuary. Hold {quest:4906} ({npc:10648} 55), {quest:5204} ({npc:9518} 56) and {quest:5242} ({npc:9517} 57) for the {zone:1451} guide's {zone:1448} pass at 59+."] = "",
	-- {quest:5242} A Final Blow
	["{quest:5242}: worked on 06-silithus at 59+: keep it"] = "",
	-- {quest:5204} Retribution of the Light
	["{quest:5204}: worked alongside 5242 on 06-silithus at 59+: keep it"] = "",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, внутри",
	-- {quest:4906} Further Corruption
	["{quest:4906}: worked on 06-silithus at 59+: keep it"] = "",
	-- {quest:4005} Aquementas · {zone:1446} Tanaris · {zone:1451} Silithus
	["{quest:4005}: summoned in {zone:1446} on the {zone:1451} guide's way south: keep it"] = "",

	-- Step 74: Arathandris Silversky
	-- {npc:9528} Arathandris Silversky · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{npc:9528} is in the ruins just down the road from the Sanctuary: he takes the six Corrupted Soul Shards from {area:1770} on the spot."] = "",

	-- Step 75: Felpaw Village
	-- {area:1762} Felpaw Village · {area:1769} Timbermaw Hold
	["Ride north up the road to {area:1762}, west of {area:1769}'s cave mouth.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "",

	-- Step 76: Deadwood Ritual Totem
	-- {quest:8470} Deadwood Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "",

	-- Step 77: Nafien
	-- {npc:11556} Salfa · {zone:1452} Winterspring
	["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "",

	-- Step 78: Nafien: Feathers
	-- {npc:15395} Nafien
	["{npc:15395}: Feathers"] = "",

	-- Step 79: Timbermaw Hold
	-- {area:1769} Timbermaw Hold
	["Step into the cave mouth of {area:1769}."] = "",

	-- Step 80: Kernda
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["{npc:11558} stands just inside the {area:1769} cave: she takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda
	["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: ходит здесь: ищите внутри круга на карте",

	-- Step 81: Meilosh
	-- {npc:11557} Meilosh · {npc:11558} Kernda · {quest:6031} Runecloth
	["{npc:11557}, just inside the cave beside {npc:11558}, takes thirty {quest:6031} only from Friendly with the Timbermaw; otherwise skip it."] = "",
	-- {quest:6031} Runecloth · {npc:11557} Meilosh
	["{quest:6031}, for {npc:11557}, if you are Friendly with the Timbermaw"] = "",
	-- {npc:11557} Meilosh
	["{npc:11557}; below ground"] = "{npc:11557}; под землёй",

	-- Step 82: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "В зону {zone:1452}",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Through {area:1769}'s tunnel to its {zone:1452} end."] = "",

	-- Step 83: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} стоит прямо у выхода туннеля ({area:1769}) в край {zone:1452}, там, где вы выходите.",

	-- Step 84: Donova Snowden
	-- {npc:9298} Donova Snowden · {npc:10302} Krakle · {quest:4842} Strange Sources · {zone:1451} Silithus · {area:2255} Everlook · {quest:5250} Starfall
	["Ride on to {npc:9298}'s camp beside the hot springs: hand in {npc:10302}'s note and take {quest:4842} (worked at 58+ on the {zone:1451} guide), then ride east along the road for {area:2255} and {quest:5250} before clearing the Winterfall camp at 54+."] = "",
	-- {quest:4842} Strange Sources · {area:2249} Frostwhisper Gorge
	["{quest:4842}: worked from {area:2249} on 06-silithus at 58+: keep it"] = "",

	-- Step 85: The road to Everlook: furs and horns
	-- {area:2255} Everlook
	["The road to {area:2255}: furs and horns"] = "",
	-- {area:2255} Everlook
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Fledgling Chillwinds = {npc:7447} Fledgling Chillwind · Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti · Chillwind Chimaeras = {npc:7448} Chillwind Chimaera
	["The Rogue Ice Thistles and the Fledgling Chillwinds (both 53-55) live along the road east toward {area:2255}. The hills east of {area:2255} hold only the Ice Thistle Yetis (55-56), Matriarchs and Patriarchs, and the Chillwind Chimaeras (55-57) and Ravagers (57-59): don't hunt the furs and horns there."] = "",
	-- {item:12366} Thick Yeti Fur
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle
	["{item:12366}, from the Rogue Ice Thistles"] = "",
	-- {item:12444} Uncracked Chillwind Horn
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind
	["{item:12444}, from the Fledgling Chillwinds"] = "",

	-- Step 86: Everlook
	-- {area:2255} Everlook · {quest:977} Are We There, Yeti? · {zone:1451} Silithus
	["Ride east into {area:2255}: hold {quest:977} part 2 (Matriarchs 56-58) for the {zone:1451} guide's {area:2255} pass at 58+."] = "",
	-- {npc:11755} Harlo Wigglesworth · {npc:10301} Jaron Stoneshaper · {area:2253} Starfall Village
	["{npc:11755}: for {npc:10301} in {area:2253}, just back up the road"] = "",
	-- {npc:10431} Gregor Greystone
	["{npc:10431}: keep it for the Plaguelands, on the next guide; inside"] = "",

	-- Step 87: Starfall Village
	-- {area:2253} Starfall Village · {npc:11079} Wynd Nightchaser · {npc:10301} Jaron Stoneshaper
	["Ride back north-west to {area:2253} on its hill: {npc:11079} and {npc:10301} stand together."] = "",
	-- {quest:5250} Starfall
	["The relics are in the ruins just south of {quest:5250}"] = "",

	-- Step 88: The Ruins of Kel'Theril
	-- {npc:10304} Aurora Skycaller · {zone:1423} Eastern Plaguelands
	["{npc:10304} in the {zone:1423} takes the four relic fragments, in the next guide."] = "",

	-- Step 89: Jaron Stoneshaper's camp
	-- {npc:10301} Jaron Stoneshaper
	["{npc:10301}'s camp"] = "Лагерь {npc:10301}",
	-- {npc:10301} Jaron Stoneshaper · {area:2245} Mazthoril
	["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Скачите на юго-восток вниз по долине к поврежденному ящику {npc:10301} в снегу ({area:2245}); его разбитая повозка — чуть восточнее.",

	-- Step 90: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}: убивайте их по пути",
	-- {npc:9298} Donova Snowden · {item:12771} Empty Firewater Flask · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	-- plural, as words: Winterfall Ritual Totems = {quest:8471} Winterfall Ritual Totem
	["Ride back north up the valley and west along the road to the Winterfall camp beside {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need): right-click it. They also drop Winterfall Ritual Totems (about one in thirty), which {npc:11558} takes inside {area:1769} if you are Neutral with the Timbermaw.\nCareful: the Pathfinders are 53 and the Totemics 54, but the Den Watchers inside the camp are 55: take the camp from its edge and pull one at a time."] = "",

	-- Step 91: Winterfall Ritual Totem
	-- {npc:11558} Kernda
	["{npc:11558} takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "",
	-- {npc:11558} Kernda · {area:1769} Timbermaw Hold · {area:493} Moonglade
	["For {npc:11558} in {area:1769} on the way into {area:493}"] = "",

	-- Step 92: Donova Snowden
	-- {area:1762} Felpaw Village · {zone:1448} Felwood
	["The Deadwood cauldron in {area:1762}, just outside the {zone:1448} end of the tunnel"] = "",

	-- Step 93: Salfa: Winterfall Activity
	-- {area:1769} Timbermaw Hold · {quest:8464} Winterfall Activity · {npc:11556} Salfa · {zone:1451} Silithus · {area:2255} Everlook
	["On the way north into {area:1769}, take {quest:8464} from {npc:11556} at the tunnel mouth for the {zone:1451} guide's {area:2255} pass at 58+."] = "",
	-- {area:2255} Everlook
	["Worked from {area:2255} on 06-silithus at 58+: keep it"] = "",

	-- Step 94: Deadwood Cauldron
	-- {area:1769} Timbermaw Hold · {area:1762} Felpaw Village · {area:493} Moonglade · {npc:9298} Donova Snowden · {quest:5085} Mystery Goo · {zone:1451} Silithus · {zone:1452} Winterspring
	["Step into {area:1769}'s tunnel to the Deadwood cauldron at the top of {area:1762}, just west of the cave mouth, then take the {area:493} branch straight down to {area:493} ({npc:9298} takes {quest:5085} on the {zone:1451} guide's return through {zone:1452})."] = "",
	-- {quest:5085} Mystery Goo · {npc:9298} Donova Snowden
	["{quest:5085}: handed to {npc:9298} on 06-silithus at 58+: keep it"] = "",

	-- Step 95: Kernda: Winterfall totem
	-- {npc:11558} Kernda
	["{npc:11558}: Winterfall totem"] = "",
	-- {quest:8471} Winterfall Ritual Totem · {npc:11558} Kernda · {area:1769} Timbermaw Hold · {area:493} Moonglade
	["Hand the {quest:8471} to {npc:11558} inside {area:1769} on your way into {area:493}."] = "",

	-- Step 96: Sindrayl
	-- {area:493} Moonglade · {area:1769} Timbermaw Hold · {npc:10897} Sindrayl · {area:2361} Nighthaven
	["Take the {area:493} branch of {area:1769}'s tunnel down to {area:493}. {npc:10897}, {area:493}'s flight master, stands south of the lake, outside {area:2361}: learn the flight path from him. The flight master in {area:2361} itself flies only Druids, from her gossip, and has no flight path to learn. The next guide flies on from here."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Any furbolg here can drop an {item:12771} (about one in ten: it comes within the kills these quests need) and a {quest:8471} (about one in thirty): right-click whichever drops. Keep the {item:14047} the furbolgs drop for Meilosh."] = "С любого фурболга здесь может выпасть {item:12771} (примерно один из десяти: попадется за то число убийств, что нужно для этих заданий) и {quest:8471} (примерно один из тридцати): щелкните правой кнопкой мыши по выпавшему. Сохраните {item:14047}, которая падает с фурболгов, для Мелиоша.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs (56-57) and Patriarchs (57-58) carry the horns.\nCareful: take the Matriarchs at the edge of the hills, one at a time, and leave the Patriarchs: their horns drop from both."] = "Обратно на холмы: рога есть только у матриархов (56-57) и патриархов (57-58) ледополохов.\nОсторожно: бейте матриархов на краю холмов по одному, а патриархов не трогайте: рога падают с обоих.",
	-- ["Back to the hills: only the Ice Thistle Matriarchs and Patriarchs carry the horns."] = "Вернитесь на холмы: рога есть только у матриархов и патриархов ледополохов.",
	-- ["Back to {npc:11053} at {area:3197}."] = "Вернитесь к NPC {npc:11053} ({area:3197}).",
	-- ["Boat to {area:150}"] = "Корабль: {area:150}",
	-- ["Careful: Ancient Irontree Walkers, level 59 elites, stand among the {quest:5086}: work the Horrors at the camp's north-east tip (about 50.6,22.4), one at a time, and look for a walker before each pull."] = "Осторожно: древние железнолесные ходоки, элитные противники 59-го уровня, стоят среди целей задания «{quest:5086}»: бейте ужасов на северо-восточной оконечности лагеря (около 50.6,22.4) по одному и перед каждым нападением высматривайте ходока.",
	-- ["Cross the south of the crater to {npc:9619} by the ramp."] = "Пересеките юг кратера и вернитесь к {npc:9619} у спуска.",
	-- ["Eastern Pylon and the crate"] = "Восточный пилон и ящик",
	-- ["Fly to {area:271}"] = "Летите сюда: {area:271}",
	-- ["Fly to {area:3197}"] = "Летите сюда: {area:3197}",
	-- ["Fly to {area:415}"] = "Летите сюда: {area:415}",
	-- ["Follow the road east across the zone to the chapel."] = "Идите по дороге на восток через всю зону к часовне.",
	-- ["Follow the road west to {npc:9298}'s camp beside the hot springs."] = "Идите по дороге на запад к лагерю {npc:9298} у горячих источников.",
	-- ["Follow the southern road east into the {area:139}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "Идите по южной дороге на восток в зону {area:139}; руины ({area:2262}) лежат к югу от нее. Призрак {npc:10926} играет у разрушенного дома в южной части.",
	-- ["Follow the southern road east into the {zone:1423}; the ruins of {area:2262} lie south of it. {npc:10926}'s ghost plays by the ruined house at the south end."] = "Идите по южной дороге на восток в зону {zone:1423}; руины ({area:2262}) лежат к югу от нее. Призрак {npc:10926} играет у разрушенного дома в южной части.",
	-- ["Follow {npc:9298}'s directions to the mouth of {area:2256}, past the Frostmaul giants: pass them one at a time."] = "Следуйте указаниям {npc:9298} ко входу сюда: {area:2256}, мимо великанов ледяного молота: проходите мимо них по одному.",
	-- ["For Kernda in {area:1769}: keep it"] = "Для Кернды ({area:1769}): сохраните",
	-- ["Free Darrowshire Spirits: talk to them"] = "Освободите духов Дарроушира: поговорите с ними",
	-- ["From {area:271}, ride north up the road through Alterac to {area:3197}."] = "Отсюда: {area:271} скачите на север по дороге через Альтеракские горы сюда: {area:3197}.",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}."] = "Йети с Холмов ледополоха живут на холмах к югу от места {area:2244}, хладноветрые химеры — в долине по пути к месту {area:2255}.",
	-- ["Ice Thistle yetis live in the hills south of {area:2244}, Chillwind Chimaeras in the valley toward {area:2255}.\nCareful: the Ice Thistle Yetis are 55-56 and the Chimaeras 55-57: take the Rogue Ice Thistles (53-55) and the Fledgling Chillwinds (53-55) at the edge of the hills, and leave the Chillwind Ravagers (57-59) alone."] = "Йети с Холмов ледополоха живут на холмах к югу от места {area:2244}, хладноветрые химеры — в долине по пути к месту {area:2255}.\nОсторожно: йети с Холмов ледополоха 55-56-го уровня, а химеры 55-57-го: бейте ледополохов-разбойников (53-55) и стылодыхов-слетков (53-55) на краю холмов, а хладновеев-опустошителей (57-59) не трогайте.",
	-- ["Inside"] = "Внутри",
	-- ["Into {zone:1423}"] = "В зону {zone:1423}",
	-- ["Its jars are filled on the {zone:1451} guide's Un'Goro visit: keep it"] = "Банки наполняются во время визита в Ун'Горо по гайду {zone:1451}: сохраните",
	-- ["Keep it: Gregan in {zone:1444} brews the elixir later"] = "Сохраните: Греган ({zone:1444}) позже сварит эликсир",
	-- ["Level 55 at {area:2246}"] = "55-й уровень у места {area:2246}",
	-- ["North-west out of the camp to {area:199}, west of Andorhal: {npc:11075} (53) guards the cauldron among the Jabbering Ghouls (54)."] = "Из лагеря на северо-запад, сюда: {area:199}, к западу от Андорала: {npc:11075} (53) охраняет котел среди болтливых вурдалаков (54).",
	-- ["On the road east out of {area:3197}, {npc:10927}'s farmhouse stands on {area:197}: her {quest:5142} goes to the same ghost in {area:2262}."] = "На дороге на восток от места {area:3197} стоит дом NPC {npc:10927} ({area:197}): ее задание {quest:5142} ведет к тому же призраку ({area:2262}).",
	-- ["On {npc:10978}, by the inn"] = "Взяв задание у NPC {npc:10978}, у таверны",
	-- ["Optional: {area:1417}"] = "Необязательно: {area:1417}",
	-- ["Pick up the supplies around the wagon and take {npc:10301}'s amulet back from the owlbeasts nearby."] = "Подберите припасы вокруг повозки и заберите амулет {npc:10301} у совухов поблизости.",
	-- ["Pristine Yeti Horns"] = "Нетронутые рога йети",
	-- ["Pureheart, Dumah, Valorfist and MacDonnell stand around the middle of the camp, by the flight master."] = "Чистое Сердце, Дума, Доблестный Кулак и Макдоннел стоят в центре лагеря, у распорядителя полетов.",
	-- ["Ride back south-east to the Sanctuary."] = "Возвращайтесь на юго-восток в Изумрудное святилище.",
	-- ["Ride east along the road to {area:2255}."] = "Езжайте на восток по дороге в {area:2255}.",
	-- ["Ride east to {area:537}, climb it and use {npc:10541} at the lava vents near the top."] = "Езжайте на восток к вулкану ({area:537}), поднимитесь на него и используйте {npc:10541} у лавовых отдушин у вершины.",
	-- ["Ride north along the east side to the gorilla plateau. {npc:9622}, a level 55 gorilla, sits in its deepest cave: clear the gorillas at the cave mouth first."] = "Езжайте на север по восточной стороне к плато горилл. {npc:9622}, горилла 55-го уровня, сидит в самой глубокой пещере: сначала перебейте горилл у входа.",
	-- ["Ride north to {area:2627}. {npc:12384} lives in the ruined hut, and his receipt book lies in the ruined inn nearby."] = "Скачите на север сюда: {area:2627}. {npc:12384} живет в разрушенной хижине, а его книга расписок лежит в разрушенной таверне поблизости.",
	-- ["Ride north-west back to the village."] = "Скачите на северо-запад обратно в деревню.",
	-- ["Ride south-east down the valley to {npc:10301}'s damaged crate in the snow at {area:2245}, with his wrecked wagon just east of it."] = "Скачите на юго-восток вниз по долине к поврежденному ящику {npc:10301} в снегу ({area:2245}); его разбитая повозка — чуть восточнее.",
	-- ["Ride west along the road to the night elf village."] = "Скачите на запад по дороге к деревне ночных эльфов.",
	-- ["Ride west along the road to {npc:10301}."] = "Скачите на запад по дороге к {npc:10301}.",
	-- ["Scare {npc:10978} with {item:12928}"] = "Напугайте {npc:10978} с помощью предмета {item:12928}",
	-- ["Short of level 54 after the yetis? Running the {area:1417} (50-54) instead of grinding gets you there faster in a group. Come back to {area:2255} afterwards."] = "Не хватает до 54-го уровня после йети? Прохождение подземелья {area:1417} (50-54) в группе доведет вас быстрее, чем охота. После этого вернитесь сюда: {area:2255}.",
	-- ["The Deadwood cauldron in {zone:1448}: keep it"] = "Котел Мертвого Леса ({zone:1448}): сохраните",
	-- ["The Scourge around {area:2264}, west of the chapel, drop both kinds of Scourgestone; Darrowshire Spirits rise from them: talk to each one to free it.\nCareful: {npc:10411} goes invisible when out of combat and calls Rockwing Gargoyles once a fight starts. Only 3 exist and they respawn every 15 min."] = "С Плети вокруг места {area:2264}, к западу от часовни, падают оба вида камней Плети; из убитых поднимаются духи Дарроушира: поговорите с каждым, чтобы освободить его.\nОсторожно: {npc:10411} вне боя невидим, а когда начинается бой, призывает горгулий Камнекрылов. Их всего 3, и они возрождаются каждые 15 мин.",
	-- ["The Winterfall camp"] = "Лагерь Зимней Спячки",
	-- ["The Winterfall furbolg village lies east of {area:2255}: Shaman (56-57), Den Watchers (55-56) and Ursa (57-58), all above you. Kill the Shaman first, they heal, and pull from the edge. {npc:10738} in the cave at the back is elite: stay out."] = "Деревня фурболгов из племени Зимней Спячки лежит к востоку от места {area:2255}: шаманы (56-57), дозорные (55-56) и ведмеди (57-58), все выше вас. Сначала убивайте шаманов, они лечат, и выманивайте с краю. {npc:10738} в пещере в глубине — элитный: не заходите туда.",
	-- ["The next guide starts here and flies to {area:3197}."] = "Следующий гайд начинается здесь и ведет полетом сюда: {area:3197}.",
	-- ["The pylon stands on the eastern cliffs above {npc:9684}'s lair; the expedition's {item:11113} sits at the abandoned camp in the eastern jungle."] = "Пилон стоит на восточных утесах над логовом зверя {npc:9684}; {item:11113} экспедиции – в заброшенном лагере в восточных джунглях.",
	-- ["The ruins lie around the frozen lake south of {area:2253}. Pick up the four relic fragments lying in the ruins and the Moontouched Feathers on the ground where the wildkin roam."] = "Руины окружают замерзшее озеро к югу от места {area:2253}. Подберите четыре фрагмента реликвий, лежащих в руинах, и светолунные перья на земле там, где бродят дикие совухи.",
	-- ["The three pieces of the doll lie in the ruined houses of {area:2262}; picking one up can call out ghosts. Combine them into the doll."] = "Три части куклы лежат в разрушенных домах ({area:2262}); если подобрать одну, могут появиться призраки. Соедините их в куклу.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Any furbolg here can drop an {item:12771} (about one in ten) and, rarely, a {quest:8471}: right-click whichever drops. Keep the {quest:6031} the furbolgs drop for Meilosh."] = "Западный лагерь племени Зимней Спячки стоит на холмах между NPC {npc:11556} и {npc:9298}. С любого фурболга здесь может выпасть {item:12771} (примерно один из десяти) и, редко, {quest:8471}: щелкните правой кнопкой мыши по выпавшему. Сохраните {quest:6031}, который падает с фурболгов, для Мелиоша.",
	-- ["The western Winterfall camp sits in the hills between {npc:11556} and {npc:9298}. Top up here first to level 55 on its Pathfinders (53-54) at the camp's edge: the Den Watchers inside are 55-56. Killing them raises your Timbermaw reputation and fills your bags with {item:14047} for Meilosh. Or, with a group, run {area:1584} or {area:2577} instead."] = "Западный лагерь племени Зимней Спячки стоит на холмах между NPC {npc:11556} и {npc:9298}. Сначала доберите здесь 55-й уровень на следопытах (53-54) на краю лагеря: дозорные логова внутри — 55-56-го уровня. Их убийство повышает репутацию у Древобрюхих и наполняет сумки предметом {item:14047} для Мелиоша. Или, если есть группа, пройдите вместо этого {area:1584} или {area:2577}.",
	-- ["The western Winterfall furbolgs drop the beads."] = "Бусы падают с фурболгов западного лагеря Зимней Спячки.",
	-- ["The {area:2247}"] = "{area:2247}",
	-- ["The {quest:5086}"] = "{quest:5086}",
	-- ["To {zone:1455}"] = "В таверну: {zone:1455}",
	-- ["Top up here to level 55.05 before the hand-ins at {area:2255}: they take you to level 56. Grind the Winterfall furbolgs camped by {area:2246} (Pathfinders, Totemics, Den Watchers): killing them raises your Timbermaw reputation, which the quests here and the walk through {area:1769} need, one of them drops the {quest:8471}, and they fill your bags with the thirty Runecloth Meilosh asks for. Or, with a group, run {area:1584} or {area:2577} instead."] = "Доберите здесь 55.05 уровня перед сдачей заданий в месте {area:2255}: они поднимут вас до 56-го. Убивайте фурболгов Зимней Спячки у места {area:2246} (следопытов, тотемщиков, дозорных логова): это повышает репутацию у Древобрюхих, нужную для здешних заданий и прохода через {area:1769}, с одного из них падает {quest:8471}, а еще они наполнят сумки тридцатью рунными тканями для Мелиоша. Или, если есть группа, пройдите вместо этого {area:1584} или {area:2577}.",
	-- ["Wait a moment for {npc:9116}"] = "Подождите немного {npc:9116}",
	-- ["Walk through {area:1769} to {zone:1448} and fly on to the Eastern Kingdoms ({area:442}, the boat to {area:150}). Fly to {area:271} and ride north up the road through Alterac to {area:3197}."] = "Пройдите через {area:1769} в зону {zone:1448} и летите дальше в Восточные королевства ({area:442}, корабль до места {area:150}). Летите сюда: {area:271} и скачите на север по дороге через Альтеракские горы сюда: {area:3197}.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there at 47, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "Ваш камень возвращения не привязан к месту {zone:1455} (гайд по зоне {zone:1425} привязывает вас там на 47-м уровне, и этот гайд покидает зону {zone:1452} через него): вместо этого привяжитесь здесь ({area:2255}), чтобы возвращаться в город.",
	-- ["Your Hearthstone is not set at {zone:1455} (the {zone:1425} guide binds there, and this guide leaves {zone:1452} through it): bind at {area:2255} instead, for the trips back to town."] = "Ваш камень возвращения не привязан к месту {zone:1455} (гайд по зоне {zone:1425} привязывает вас там, и этот гайд покидает зону {zone:1452} через него): вместо этого привяжитесь здесь ({area:2255}), чтобы возвращаться в город.",
	-- ["Your Hearthstone is still set at {zone:1455}: from there the gryphon to {area:3197} is about ten minutes quicker than {area:2255}'s flight to Theramore and the boat."] = "Ваш камень возвращения все еще привязан к месту {zone:1455}: оттуда полет на грифоне сюда ({area:3197}) примерно на десять минут быстрее, чем перелет отсюда ({area:2255}) на Терамор и корабль.",
	-- ["Zaeldarr is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "Зельдарр — элитный: лучше собрать группу. Он ждет на самом дне ({area:2261}) — склепа на юго-западе зоны.",
	-- ["grind on {npc:7442}"] = "убивайте: {npc:7442}",
	-- ["grind on {npc:7460} at the {area:2247}, {zone:1452}"] = "убивайте противников {npc:7460}: {area:2247}, {zone:1452}",
	-- ["{area:150} flight master"] = "Распорядитель полетов: {area:150}",
	-- ["{area:199} cauldron"] = "Котел: {area:199}",
	-- ["{area:2247}: kill these as you meet them"] = "{area:2247}: убивайте их по пути",
	-- ["{area:2255} flight master"] = "Распорядитель полетов: {area:2255}",
	-- ["{area:2255}'s inn"] = "Таверна ({area:2255})",
	-- ["{area:489} flight master"] = "Распорядитель полетов: {area:489}",
	-- ["{item:12383}, 110 yd north"] = "{item:12383}, 110 м к северу",
	-- ["{item:12771}, a rare drop"] = "{item:12771}, редкая добыча",
	-- ["{item:15785}; below ground"] = "{item:15785}; под землей",
	-- ["{npc:10301}'s supplies"] = "Припасы {npc:10301}",
	-- ["{npc:10431}: keep both for the Plaguelands; inside"] = "{npc:10431}: сохраните оба для Чумных земель; внутри",
	-- ["{npc:10431}: keep it for the Plaguelands; inside"] = "{npc:10431}: сохраните для Чумных земель; внутри",
	-- ["{npc:10926}'s doll"] = "Кукла {npc:10926}",
	-- ["{npc:10927}: keep it for {area:2262}"] = "{npc:10927}: сохраните для места {area:2262}",
	-- ["{npc:10978}: {npc:7583} and {npc:10977} come later"] = "{npc:10978}: {npc:7583} и {npc:10977} будут позже",
	-- ["{npc:11020}, below ground"] = "{npc:11020}, под землей",
	-- ["{npc:11038}: Zaeldarr is a level 54 elite"] = "{npc:11038}: Заэльдарр – элитный противник 54-го уровня",
	-- ["{npc:11063}'s next task, at {area:2264}, is among Scourge of 57-60: skip it."] = "Следующее задание NPC {npc:11063} ({area:2264}) — среди Плети 57-60-го уровня: пропустите его.",
	-- ["{npc:11118}: the last guide binds here, so this usually ticks at once"] = "{npc:11118}: предыдущий гайд привязывает вас здесь, так что это обычно отмечается сразу",
	-- ["{npc:11556} guards the mouth of {area:1769}, north-west of {npc:9298}."] = "{npc:11556} охраняет вход сюда: {area:1769}, к северо-западу от {npc:9298}.",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556} стоит прямо у выхода туннеля ({area:1769}) в край {zone:1452}, там, где вы выходите.",
	-- ["{npc:11616}: the termites come later, in {area:2627}"] = "{npc:11616}: термиты будут позже, здесь: {area:2627}",
	-- ["{npc:11629}: keep it for {area:2262}; inside"] = "{npc:11629}: сохраните для места {area:2262}; внутри",
	-- ["{npc:11754} walks around {area:2255}: look inside the circle on the map"] = "{npc:11754} ходит по месту {area:2255}: ищите внутри круга на карте",
	-- ["{npc:12250} is elite: grouping up is advised. He waits at the bottom of the {area:2261}, the crypt in the south-west of the zone."] = "{npc:12250} — элитный: лучше собрать группу. Он ждет на самом дне {area:2261} — склепа на юго-западе зоны.",
	-- ["{npc:9116} stands inside, in the {area:2479}."] = "{npc:9116} стоит внутри, в месте {area:2479}.",
	-- ["{npc:9517}; below ground"] = "{npc:9517}; под землёй",
	-- ["{npc:9518}, below ground"] = "{npc:9518}, под землей",
	-- ["{npc:9616} works in the {object:32356}: hand him {zone:1448}'s ooze jars now, on your way through."] = "{npc:9616} работает в месте {object:32356}: отдайте ему банки со слизью из зоны {zone:1448} сейчас, по пути.",
	-- ["{npc:9860}, below ground"] = "{npc:9860}, под землей",
	-- ["{npc:9861}, below ground"] = "{npc:9861}, под землей",
	-- ["{object:175894}, inside"] = "{object:175894}, внутри",
	-- ["{quest:5152}, in the {area:28}: keep it"] = "{quest:5152}, {area:28}: сохраните",
	-- ["{quest:5152}, in the {zone:1422}: keep it"] = "{quest:5152}, {zone:1422}: сохраните",
	-- ["{quest:6031}, for Meilosh later"] = "{quest:6031}, для Мелиоша позже",
	-- ["{quest:8471}, a rare drop"] = "{quest:8471}, редкая добыча",
	-- ["{zone:1452}: kill these as you meet them"] = "{zone:1452}: убивайте их по пути",
	-- ["{zone:1455} flight master"] = "Распорядитель полетов ({zone:1455})",
	-- ["{zone:1455} inn"] = "Таверна: {zone:1455}",
}
