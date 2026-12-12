-- Russian (ruRU): the guide forever/horde/04-the-barrens (forever/horde/04-the-barrens.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "Лететь: {area:1638}",
	-- {area:1638} Thunder Bluff · {area:378} Camp Taurajo · {zone:1412} Mulgore · {npc:3419} Apothecary Zamah
	["Fly to {area:1638} (without its flight path the arrow goes by {area:378} and {zone:1412}): two of its elders give quests worked on this guide's and the next guide's walks, and {npc:3419} takes Lydon's toxin."] = "Летите сюда: {area:1638} (без этого маршрута полета стрелка ведет через {area:378} и {zone:1412}): двое старейшин выдают там задания для этого и следующего гайдов, а {npc:3419} примет токсин Лайдона.",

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
	["{npc:3419} stands in the {area:2197}, the caves under {area:1640}, west of {npc:2995}."] = "{npc:3419} стоит здесь: {area:2197} – пещеры под местом {area:1640}, к западу от NPC {npc:2995}.",
	-- {quest:1065} Journey to Tarren Mill
	["{quest:1065}, handed in on 30-40/01-hillsbrad-foothills"] = "",

	-- Step 5: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {item:5638} Toxic Fogger · {object:19594} Venture Co. Copter Pad · {area:461} Windshear Crag
	["{npc:3419}: the {item:5638} goes on the {object:19594} at {area:461}, on this guide's Windshear trip"] = "{npc:3419}: {item:5638} нужно применить у объекта «{object:19594}» ({area:461}) во время похода к утесу в этом гайде",

	-- Step 6: Apothecary Zamah
	-- {npc:3419} Apothecary Zamah · {quest:1086} The Flying Machine Airport · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["The toxin is already with {npc:3419}: take {quest:1086} from her in the {area:2197}, under {area:1640}."] = "Токсин уже у NPC {npc:3419}: возьмите у нее задание {quest:1086} в месте {area:2197}, под местом {area:1640}.",

	-- Step 7: Thunder Bluff
	-- {npc:2995} Tal · {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof
	["{npc:2995}, the wind rider master, stands on the central rise: take his flight path if you don't have it. {npc:3024} and {npc:4721} stand a short walk east of him."] = "{npc:2995}, распорядитель ветрокрылов, стоит на центральном возвышении: получите у него маршрут полета, если его у вас нет. {npc:3024} и {npc:4721} стоят недалеко к востоку от него.",
	-- {npc:3024} Tah Winterhoof · {object:667362} Mirkweed · {area:464} Mirkfallon Lake
	["{npc:3024}: the {object:667362} grows in {area:464}, by Sun Rock"] = "{npc:3024}: {object:667362} растет здесь: {area:464}, у Солнечного Камня",
	-- {npc:4721} Zangen Stonehoof · {zone:1440} Ashenvale
	["{npc:4721}: the phial comes from {zone:1440}, next guide"] = "{npc:4721}: склянка – в зоне {zone:1440}, следующий гайд",

	-- Step 8: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "Лететь: {area:378}",
	-- {area:378} Camp Taurajo · {npc:2995} Tal · {zone:1456} Thunder Bluff
	["Fly to {area:378}: {npc:2995} on {zone:1456}'s central rise, or the Crossroads' wind rider master if you start this guide there."] = "Летите сюда – {area:378}: {npc:2995} на центральном возвышении ({zone:1456}) или распорядитель ветрокрылов на Перекрестках, если вы начинаете этот гайд там.",

	-- Step 9: Camp Taurajo
	-- {area:378} Camp Taurajo · {npc:3433} Tatternack Steelforge · {npc:3387} Jorn Skyseer · {npc:3430} Mangletooth
	["The flight lands at {area:378}'s wind rider master. {npc:3433} stands at the north edge of the camp, {npc:3387} and {npc:3430} (in the cage) in the middle."] = "Полет заканчивается у распорядителя полетов ({area:378}). {npc:3433} стоит у северного края лагеря, {npc:3387} и {npc:3430} (в клетке) – в центре.",
	-- {npc:3433} Tatternack Steelforge
	["{npc:3433}, at the north edge of the camp"] = "{npc:3433}, у северного края лагеря",
	-- {npc:3430} Mangletooth
	["{npc:3430}, in the cage"] = "{npc:3430}, в клетке",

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
	["{npc:5899}'s hut stands on the ridge above the quilboar watering hole, south of {area:378}, on the way to {area:359}."] = "Хижина ({npc:5899}) стоит на гребне над водопоем свинобразов, к югу от места {area:378}, по пути в {area:359}.",
	-- {npc:5899} Brine · {area:272} Tarren Mill
	["{npc:5899}: the red waterskin from {area:272}"] = "{npc:5899}: красный бурдюк из места {area:272}",

	-- Step 15: Brine
	-- {npc:5899} Brine · {zone:1440} Ashenvale
	["{npc:5899}: the blue waterskin is filled in {zone:1440}, next guide"] = "{npc:5899}: синий бурдюк наполняется в зоне {zone:1440}, следующий гайд",

	-- Step 16: Gann Stonespire
	-- {npc:3341} Gann Stonespire · {area:359} Bael Modan · {npc:14242} Sulhasa
	["{npc:3341} walks the road south toward {area:359}, between about 46,75 and 46,81: if he isn't at the arrow, follow the road until you meet him. {npc:14242} sits up in the tree just east of the road at 47.9,77.5."] = "",
	-- {npc:3341} Gann Stonespire · {area:1701} Blackthorn Ridge
	["{npc:3341} walks around {area:1701}: look inside the circle on the map"] = "{npc:3341} ходит по месту {area:1701}: ищите внутри круга на карте",
	-- {npc:14242} Sulhasa · {npc:3341} Gann Stonespire
	["{npc:14242}, up in the tree just east of {npc:3341}"] = "{npc:14242}, на дереве чуть восточнее {npc:3341}",

	-- Step 17: Wrongly Blamed, Justly Corrected
	-- {npc:14242} Sulhasa · {npc:268623} Outraged Pillager
	-- plural, as words: Encroaching Soldiers = {npc:268622} Encroaching Soldier
	["A few steps east of {npc:14242}'s tree, a small camp: two Encroaching Soldiers and the {npc:268623} for Logmar. The {npc:268623} is elite: grouping up is advised."] = "",

	-- Step 18: Blackthorn Ridge
	-- {area:1701} Blackthorn Ridge · {npc:3436} Kuz · {npc:3434} Nak · {npc:3435} Lok Orcbane · {npc:5859} Hagg Taurenbane · {quest:885} Washte Pawne · {npc:3387} Jorn Skyseer · {spell:1752} Sinister Strike
	-- plural, as words: Razormane Stalkers = {npc:3457} Razormane Stalker
	-- was: ["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885}, a rare red wind serpent, flies over the ridge: its feather starts a quest.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "К западу от Ганна племя Иглогривых занимает {area:1701}. {npc:3436} – на восточной стороне, {npc:3434} – на юге, {npc:3435} – в западном конце. Лок (25) и бешенеры (24-25) на несколько уровней выше вас; по гребню иногда ходит редкий элитный {npc:5859}: не трогайте его. Кинжал падает с землепроходцев и ловчих, жезл – с ясновидцев, боевой щит – с бешенеров. Над гребнем летает редкий красный ветрокрылый змей {quest:885}: его перо начинает задание.\nОсторожно: ловчие Иглогривых передвигаются в незаметности и бьют приемом {spell:1752}, так что могут вмешаться в бой без предупреждения."
	["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are around your level; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885} (25), a red wind serpent, sometimes flies over the ridge: its feather starts a quest for {npc:3387} if you cross paths with it.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "",
	-- {item:5103} Washte Pawne's Feather
	["{item:5103}, if you meet it"] = "",

	-- Step 19: Field to Clear
	-- {npc:3341} Gann Stonespire · {npc:3238} Stormhide
	-- plural, as words: Hecklefang Stalkers = {npc:4128} Hecklefang Stalker · Qiraji Lieutenants = {npc:15806} Qiraji Lieutenant
	["On the way back east to {npc:3341}: Hecklefang Stalkers and {npc:3238} lizards roam the plain between the ridge and his camp. Careful: Qiraji Lieutenants (28, elite) sometimes stand on that plain: give them a wide berth."] = "",
	-- {npc:4128} Hecklefang Stalker · {area:1156} Southern Barrens
	["{npc:4128} walks around {area:1156}: look inside the circle on the map"] = "{npc:4128} ходит по месту {area:1156}: ищите внутри круга на карте",

	-- Step 20: Chen's Empty Keg: Stormhides and Thunderhawks
	-- {quest:822} Chen's Empty Keg
	-- plural, as words: Stormhides = {npc:3238} Stormhide
	["{quest:822}: Stormhides and Thunderhawks"] = "",
	-- {area:1701} Blackthorn Ridge · {npc:3341} Gann Stonespire · {item:4897} Thunderhawk Saliva Gland
	-- plural, as words: Stormhides = {npc:3238} Stormhide · Greater Thunderhawks = {npc:3249} Greater Thunderhawk · Lightning Glands = {item:4898} Lightning Gland
	["Stormhides (22-23) and Greater Thunderhawks (23-24) share the same plain between {area:1701} and {npc:3341}: finish the Lightning Glands and {item:4897} here."] = "",

	-- Step 21: Bael Modan
	-- {area:359} Bael Modan · {npc:3392} Prospector Khazgorm
	["South of Gann, the Bael'dun dwarves dig at {area:359}. Excavators and Foremen work the pit; {npc:3392} (26) carries the journal: pull him alone.\nCareful: Excavators (level 21-22) and Foremen (level 22-23) run off for help once they fall to 15% health, so more dwarves can join the fight."] = "К югу от Ганна дворфы Бейл'дана ведут раскопки ({area:359}). В котловане работают землечерпы и старшины; дневник – у NPC {npc:3392} (26): выманите его одного.\nОсторожно: землечерпы (21-22-й уровень) и старшины (22-23-й уровень) при 15% здоровья убегают за подмогой, так что в бой могут вступить другие дворфы.",
	-- {npc:3375} Bael'dun Foreman · {area:359} Bael Modan
	["{npc:3375} walks around {area:359}: look inside the circle on the map"] = "{npc:3375} ходит по месту {area:359}: ищите внутри круга на карте",

	-- Step 22: Gann Stonespire
	-- {npc:14242} Sulhasa · {npc:3341} Gann Stonespire
	["{npc:14242}, in the tree just east of {npc:3341}"] = "",

	-- Step 23: Bael'dun fortress
	["Bael'dun fortress"] = "Крепость Бейл'дана",
	-- {npc:3414} General Twinbraid
	-- plural, as words: Bael'dun Soldiers = {npc:3376} Bael'dun Soldier
	["Stay on the outer western ramparts of Bael'dun fortress, where Bael'dun Soldiers (23-24) and Riflemen (24-25) drop all three items. Keep out of the central hall and bottom floor, where {npc:3414} (30) and his Officers stand.\nCareful: Riflemen (level 24-25) Shoot from 5-30 yd, so nearby ones can join a fight from range."] = "",

	-- Step 25: The flying machine
	["The flying machine"] = "Летательная машина",
	-- {item:5021} Explosive Stick of Gann
	["The {item:5021} destroys the dwarves' flying machine, on its platform inside the dig site."] = "",

	-- Step 27: To Camp Taurajo
	-- {area:378} Camp Taurajo
	["To {area:378}"] = "В место {area:378}",
	-- {area:378} Camp Taurajo
	["North up the road to {area:378}: your hearthstone takes you there if it is ready."] = "На север по дороге: {area:378}. Камень возвращения перенесет вас туда, если он готов.",

	-- Step 32: Grunt Logmar
	-- {npc:5911} Grunt Logmar
	["{npc:5911}, beside the flight master"] = "",

	-- Step 33: Fly to Crossroads
	["Fly to Crossroads"] = "Летите на Перекрёсток",
	-- {area:378} Camp Taurajo
	["{area:378} flight master"] = "Распорядитель полетов: {area:378}",

	-- Step 34: The Crossroads
	-- {npc:3429} Thork
	["{npc:3429}, at the top of the tower"] = "{npc:3429}, на вершине башни",
	-- {npc:3428} Korran
	["{npc:3428}, west of the north gate"] = "{npc:3428}, к западу от северных ворот",

	-- Step 35: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "Лететь: {area:392}",
	["Crossroads flight master"] = "Распорядитель полетов на Перекрестке",

	-- Step 36: Sputtervalve
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442} stands beside the flight master you land at. His new orders go back to {npc:4201} on the {area:1076}, later in this guide."] = "{npc:3442} стоит рядом с распорядителем полетов, у которого вы приземлитесь. Его новые приказы позже в этом гайде вернутся к NPC {npc:4201} на тропе ({area:1076}).",
	-- {npc:3442} Sputtervalve · {quest:1094} Further Instructions · {npc:4201} Ziz Fizziks
	["{npc:3442}: {quest:1094}, from {npc:4201}"] = "{npc:3442}: {quest:1094}, от NPC {npc:4201}",
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442}: for {npc:4201}, on the way up the {area:1076}"] = "{npc:3442}: для NPC {npc:4201}, по пути вверх ({area:1076})",

	-- Step 37: Sputtervalve
	-- {npc:3442} Sputtervalve · {npc:4201} Ziz Fizziks · {area:1076} Webwinder Path
	["{npc:3442} stands beside the flight master. His new orders go back to {npc:4201} on the {area:1076}, later in this guide."] = "{npc:3442} стоит рядом с распорядителем полетов. Его новые приказы отправляются к NPC {npc:4201} ({area:1076}), позже в этом гайде.",

	-- Step 38: Brewmaster Drohn
	-- {npc:3292} Brewmaster Drohn · {area:392} Ratchet
	["{npc:3292} stands beside the inn in {area:392}, a short walk west of the flight master."] = "",

	-- Step 39: Mebok Mizzyrix: Deepmoss Spider Eggs
	-- {npc:3446} Mebok Mizzyrix · {npc:3442} Sputtervalve
	["{npc:3446} stands beside the WANTED poster, a few steps from {npc:3442}."] = "",

	-- Step 40: Mebok Mizzyrix
	-- {area:718} Wailing Caverns · {npc:3446} Mebok Mizzyrix
	["{area:718} quests still in your log: {npc:3446} stands beside the WANTED poster, Bigglefuzz on the dock by the flight master."] = "Задания для подземелья {area:718} еще в журнале: {npc:3446} стоит рядом с плакатом «РАЗЫСКИВАЕТСЯ», Бигглфазз – на причале у распорядителя полетов.",

	-- Step 41: Crane Operator Bigglefuzz
	-- {npc:3665} Crane Operator Bigglefuzz
	["{npc:3665}, on the dock"] = "{npc:3665}, на пристани",

	-- Step 42: Seereth Stonebreak
	-- {npc:4049} Seereth Stonebreak
	["Follow the road west past Regthar's bunkers: {npc:4049} camps beside it at the edge of Stonetalon."] = "Идите по дороге на запад мимо бункеров Регтара: {npc:4049} стоит лагерем у дороги на краю Когтистых гор.",
	-- {npc:4049} Seereth Stonebreak · {npc:4074} XT:9 · {npc:4073} XT:4 · {npc:4201} Ziz Fizziks
	["{npc:4049}: {npc:4074} and {npc:4073} roam east of {npc:4201}, on the way back down from Sun Rock"] = "{npc:4049}: {npc:4074} и {npc:4073} бродят к востоку от NPC {npc:4201}, по пути вниз от Солнечной скалы",

	-- Step 43: The road west
	["The road west"] = "",
	-- {npc:4049} Seereth Stonebreak
	["The road west past {npc:4049}'s camp"] = "Дорога на запад мимо лагеря ({npc:4049})",

	-- Step 44: Malaka'jin
	-- {npc:4049} Seereth Stonebreak · {npc:3995} Witch Doctor Jin'Zil · {area:2539} Malaka'jin · {area:1076} Webwinder Path
	["Follow the road on west past {npc:4049}'s camp into Stonetalon: {npc:3995} waits below ground in {area:2539}, at the foot of the {area:1076}."] = "Идите дальше по дороге на запад мимо лагеря ({npc:4049}) в Когтистые горы: {npc:3995} ждет под землей здесь: {area:2539}, у подножия тропы ({area:1076}).",
	-- {npc:3995} Witch Doctor Jin'Zil
	["{npc:3995}, below ground"] = "{npc:3995}, под землей",

	-- Step 45: Ziz Fizziks
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:461} Windshear Crag · {npc:3442} Sputtervalve
	["Up the {area:1076} to {npc:4201}' hut, where the road forks east to {area:461}: {npc:3442}'s orders are for him."] = "Вверх по тропе ({area:1076}) к хижине NPC {npc:4201}, где дорога сворачивает на восток к месту {area:461}: приказы NPC {npc:3442} – для него.",
	-- {npc:4201} Ziz Fizziks
	["{npc:4201}, inside"] = "{npc:4201}, внутри",
	-- {npc:4201} Ziz Fizziks · {npc:4202} Gerenzo Wrenchwhistle · {area:461} Windshear Crag
	["{npc:4201}: {npc:4202}, at the top of the Venture Co. tower on {area:461}"] = "{npc:4201}: {npc:4202}, наверху башни Торговой компании ({area:461})",
	-- {npc:4202} Gerenzo Wrenchwhistle · {npc:4049} Seereth Stonebreak · {area:461} Windshear Crag
	["Keep {npc:4202} (27) and {npc:4049}'s robots: {area:461} comes in one trip on the way back down from Sun Rock."] = "Оставьте NPC {npc:4202} (27) и роботов NPC {npc:4049}: {area:461} проходится за один заход по пути вниз от Солнечной скалы.",

	-- Step 46: Sun Rock Retreat
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:460} Sun Rock Retreat
	["On up the {area:1076} from {npc:4201}' hut to {area:460}."] = "Дальше вверх по тропе ({area:1076}) от хижины ({npc:4201}) к месту {area:460}.",
	-- {npc:11862} Tsunaman · {npc:12736} Je'neu Sancrea
	["{npc:11862}: {npc:12736} at Zoram'gar, next guide"] = "",
	-- {npc:11860} Maggran Earthbinder · {area:1718} Great Lift · {zone:1441} Thousand Needles
	["{npc:11860}: Grish is at the {area:1718}, on the next guide's way into {zone:1441}"] = "{npc:11860}: Гриш – здесь: {area:1718}, на пути в зону {zone:1441} в следующем гайде",
	-- {npc:11860} Maggran Earthbinder
	-- plural, as words: Glittering Sunstones = {item:277936} Glittering Sunstone
	["{npc:11860}: Glittering Sunstones from the Bloodfury harpies"] = "{npc:11860}: сверкающие солнечные камни ({item:277936}) с гарпий из стаи Кровавой Ярости",
	-- {npc:4198} Braelyn Firehand
	["{npc:4198}, outside the gate"] = "{npc:4198}, за воротами",

	-- Step 47: Tammra Windfield
	-- {npc:11864} Tammra Windfield
	["{npc:11864} stands by the bonfire inside Sun Rock: Makaba's news that Kaya is alive is for her."] = "{npc:11864} стоит у костра в Солнечном Камне: весть Макабы о том, что Кайя жива, предназначена ей.",

	-- Step 48: Gaea Seeds
	-- plural, as words: Gaea Seeds = {item:16205} Gaea Seed
	["Gaea Seeds"] = "Семена Геи ({item:16205})",
	-- {area:464} Mirkfallon Lake
	-- plural, as words: Gaea Seeds = {item:16205} Gaea Seed
	["The Gaea Seeds lie in the grass around the southern shore of {area:464}, north of Sun Rock.\nCareful: Pridewings around the lake can aggro as a linked group."] = "",

	-- Step 49: Mirkweed
	-- {object:667362} Mirkweed · {area:464} Mirkfallon Lake
	-- plural, as words: Dried Mirkweed Piles = {object:667364} Dried Mirkweed Pile
	["The {object:667362} grows on the bottom of {area:464}, off the same southern shore: dive to the plants and the Dried Mirkweed Piles; both give pods. Watch your breath."] = "{object:667362} растет на дне озера ({area:464}), у того же южного берега: ныряйте к растениям и кучам сушеной мутной травы – и то и другое дает стручки. Следите за дыханием.",

	-- Step 50: Stonetalon Mountains: kill these as you meet them
	-- {zone:1442} Stonetalon Mountains
	["{zone:1442}: kill these as you meet them"] = "{zone:1442}: убивайте их по пути",
	-- {area:467} Stonetalon Peak
	-- plural, as words: Antlered Coursers = {npc:4018} Antlered Courser · Sap Beasts = {npc:4020} Sap Beast · Twilight Runners = {npc:4067} Twilight Runner · Fey Dragons = {npc:4016} Fey Dragon
	["Follow the road north toward {area:467}. Antlered Coursers graze along the way; the Sap Beasts, Twilight Runners and Fey Dragons roam the woods below the Peak, and the Cenarion druids hold the grove there."] = "Идите по дороге на север к месту {area:467}. По пути пасутся беговые олени-рогачи ({npc:4018}); сокотвари ({npc:4020}), сумеречные бегуны ({npc:4067}) и волшебные дракончики ({npc:4016}) бродят в лесу под пиком, а кенарийские друиды занимают рощу там.",

	-- Step 52: Braelyn Firehand: Ordanus
	-- {npc:4273} Keeper Ordanus · {area:426} Raynewood Retreat
	["{npc:4273} (29) stands at the top of the tower in {area:426} alongside several level 25-27 Cenarion guards that pull together: grouping up is advised. Skip it if you are alone."] = "",
	-- {npc:4198} Braelyn Firehand · {npc:4273} Keeper Ordanus · {area:426} Raynewood Retreat · {zone:1440} Ashenvale
	["{npc:4198}: {npc:4273} waits at {area:426} in {zone:1440}, next guide"] = "",

	-- Step 53: The Charred Vale: kill these as you meet them
	-- {area:465} The Charred Vale
	["{area:465}: kill these as you meet them"] = "{area:465}: убивайте их по пути",
	-- {area:465} The Charred Vale · {item:16312} Incendrites
	-- plural, as words: Burning Destroyers = {npc:4038} Burning Destroyer · Scorched Basilisks = {npc:4041} Scorched Basilisk
	["{area:465} is south-west of Sun Rock, and its fire elementals drop {item:16312}. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches are level 27, and the valley floor is crowded."] = "",
	-- {item:277936} Glittering Sunstone
	["{item:277936}, from any Bloodfury harpy"] = "{item:277936}, с любой гарпии из стаи Кровавой Ярости",
	-- plural, as words: Gaea Dirt Mounds = {object:177929} Gaea Dirt Mound
	["Gaea Dirt Mounds"] = "Земляные курганы Геи ({object:177929})",

	-- Step 54: Sun Rock Retreat
	-- {npc:11861} Mor'rogal · {npc:11862} Tsunaman
	["{npc:11861}, beside {npc:11862}"] = "{npc:11861}, рядом с NPC {npc:11862}",
	-- {npc:11862} Tsunaman
	["{npc:11862}, up on the ledge"] = "{npc:11862}, наверху на уступе",

	-- Step 55: Shredding Machines
	-- {area:1076} Webwinder Path · {npc:4201} Ziz Fizziks · {area:461} Windshear Crag · {npc:4074} XT:9 · {npc:4073} XT:4
	["Back down the {area:1076} to {npc:4201}' hut, then east along the road toward {area:461}: {npc:4074} patrols the road just east of the fork, {npc:4073} the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them."] = "Обратно вниз по тропе ({area:1076}) к хижине ({npc:4201}), затем на восток по дороге к месту {area:461}: {npc:4074} патрулирует дорогу чуть восточнее развилки, {npc:4073} – склоны дальше к северо-востоку под утесом. Оба – одиночные роботы-крошшеры; они бродят, так что идите по дороге, пока не встретите их.",

	-- Step 56: Gerenzo Wrenchwhistle
	-- {area:461} Windshear Crag · {npc:4073} XT:4 · {quest:1096} Gerenzo Wrenchwhistle
	["On east to {area:461}, past where {npc:4073} roams: {quest:1096} (27) stands at the top of the Venture Co. tower. Clear the Venture Co. on the way up. His Mechanical Arm is for Ziz."] = "Дальше на восток к месту {area:461}, мимо того места, где бродит {npc:4073}: на вершине башни Торговой компании стоит {quest:1096} (27). По пути наверх перебейте людей Торговой компании. Его механическая рука нужна Зизу.",
	-- {item:5736} Gerenzo's Mechanical Arm · {quest:1096} Gerenzo Wrenchwhistle
	["{item:5736}, from {quest:1096}"] = "{item:5736}, падает с цели {quest:1096}",

	-- Step 57: The Flying Machine Airport
	-- {zone:1456} Thunder Bluff
	["Zamah takes the fogger back at the next guide's {zone:1456} stop."] = "",
	-- {item:5638} Toxic Fogger · {object:19594} Venture Co. Copter Pad
	["Place the {item:5638} on the {object:19594}"] = "Установите {item:5638}: {object:19594}",

	-- Step 58: Ziz Fizziks
	-- {npc:4201} Ziz Fizziks · {area:2539} Malaka'jin
	["Back west to {npc:4201}' hut, on the way down to {area:2539}."] = "Назад на запад к хижине NPC {npc:4201}, по пути вниз к месту {area:2539}.",

	-- Step 59: Malaka'jin
	-- {area:1076} Webwinder Path · {area:2539} Malaka'jin
	["On down the {area:1076} to {area:2539}."] = "Дальше вниз по тропе ({area:1076}). Цель: {area:2539}.",

	-- Step 60: Seereth Stonebreak
	-- {area:2539} Malaka'jin · {npc:4049} Seereth Stonebreak
	["East along the road from {area:2539} to {npc:4049}'s camp."] = "На восток по дороге от места {area:2539} к лагерю ({npc:4049}).",

	-- Step 61: Fly to Ratchet
	-- {area:378} Camp Taurajo · {area:392} Ratchet · {quest:873} Isha Awak
	["East along the road to the Crossroads (or hearth to {area:378}) and fly to {area:392}: {quest:873} (27) is on-level now."] = "",

	-- Step 62: Merchant Coast
	-- {quest:874} Mahren Skyseer · {area:392} Ratchet
	["{quest:874} camps on the shore south of {area:392}'s flight master."] = "",

	-- Step 63: Isha Awak
	-- {quest:873} Isha Awak · {area:391} Merchant Coast · {npc:3388} Mahren Skyseer
	-- was: ["{quest:873}, a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "{quest:873}, большой трешадон, плавает на мелководье у места {area:391}, к востоку от {npc:3388}."
	["{quest:873} (level 27), a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "",

	-- Step 64: The Tidus Stair
	-- {area:2897} Zoram'gar Outpost · {area:392} Ratchet
	["The next guide flies to {area:2897} from {area:392}'s flight master."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A short walk north of {npc:4073}, {quest:1096} (27) stands at the top of the Venture Co. tower on {area:461}: clear the Venture Co. on the way up. His Mechanical Arm is for Ziz."] = "Чуть севернее NPC {npc:4073}, на вершине башни Торговой компании ({area:461}), стоит {quest:1096} (27): по пути наверх перебейте людей Торговой компании. Его механическая рука нужна Зизу.",
	-- ["Assist {npc:261366}: stay by him when {npc:261367} and the {area:21} marines come up the ridge"] = "Помогите NPC {npc:261366}: держитесь рядом, когда на гребень поднимутся {npc:261367} и солдаты ({area:21})",
	-- ["Back to the {area:380}"] = "Назад: {area:380}",
	-- ["Back west to {npc:4201}' hut, on the way to Sun Rock."] = "Назад на запад к хижине NPC {npc:4201}, по пути к Солнечному Камню.",
	-- ["Bristleback camps"] = "Лагеря Дыбогривых",
	-- ["Bruuz"] = "Брууз",
	-- ["Cast {spell:18960}. Tauren: join the two pendant halves at the {area:2362}, on the north-west shore of the lake, before you see {npc:11802} in {area:2361}."] = "Примените {spell:18960}. Таурены: соедините две половинки подвески здесь: {area:2362}, на северо-западном берегу озера, прежде чем идти к NPC {npc:11802} ({area:2361}).",
	-- ["Dogran is chained up in the quilboar camp west of the road."] = "Догран закован в цепи в лагере свинобразов к западу от дороги.",
	-- ["Doras, the wind rider master, stands on the tower in the {object:172982}."] = "Дорас, распорядитель ветрокрылов, стоит на башне ({object:172982}).",
	-- ["Down the {area:458} to {area:378} again."] = "Снова на юг по дороге ({area:458}). Цель: {area:378}.",
	-- ["East across the plains toward the coast: the stolen silver lies in a raptor nest north-west of {area:385}."] = "На восток через равнины к побережью: украденное серебро лежит в гнезде ящеров к северо-западу (ориентир: {area:385}).",
	-- ["East to the {area:382}. {npc:3439} stands inside the Venture Co. camp; {npc:3445} carries the key."] = "На восток. Цель: {area:382}. {npc:3439} стоит в лагере Торговой компании; ключ – у NPC {npc:3445}.",
	-- ["Fill the {item:7766} at the quilboar watering hole"] = "Наполните {item:7766} у водопоя свинобразов",
	-- ["Fizzule runs the Venture Co. camp at the east end of the {area:382}. He attacks strangers: target him and /salute before he does."] = "Физзул руководит лагерем Торговой компании в восточном конце места {area:382}. Он нападает на чужаков: выберите его целью и введите /salute, пока он не напал.",
	-- ["Fly back to the {area:380}. The next guide starts here and takes the road north to the {area:1703} and {zone:1440}."] = "Летите обратно. Цель: {area:380}. Отсюда начинается следующий гайд: дорога на север к месту {area:1703} и в зону {zone:1440}.",
	-- ["Fly to {area:1637} to train your level 20 ranks. {npc:3354} is in the {object:172958}, {npc:5892} in the {object:172957}."] = "Летите сюда: {area:1637} – изучить ранги 20-го уровня. {npc:3354} – здесь: {object:172958}; {npc:5892} – здесь: {object:172957}.",
	-- ["Fly to {area:1637} to train."] = "Летите сюда: {area:1637} – на обучение.",
	-- ["Fly to {area:1638} and train your level 20 ranks: {npc:3033} is on {area:1639}."] = "Летите сюда: {area:1638} – и изучите ранги 20-го уровня: {npc:3033} – здесь: {area:1639}.",
	-- ["Fly to {area:1638} first: two of its elders give quests worked on this guide's and the next guide's walks."] = "Сначала летите сюда: {area:1638} – двое старейшин выдают там задания, которые выполняются по ходу этого и следующего гайдов.",
	-- ["Fly to {area:1638} to train: {npc:3033} is on {area:1639}."] = "Летите сюда: {area:1638} – на обучение: {npc:3033} – здесь: {area:1639}.",
	-- ["Follow the {area:458} south to {area:378}."] = "Идите по дороге ({area:458}) на юг. Цель: {area:378}.",
	-- ["From {area:2539} follow the road east to {npc:4049}'s camp, then south-east across the plains to {area:378}."] = "От места {area:2539} идите по дороге на восток к лагерю ({npc:4049}), затем на юго-восток через равнины к месту {area:378}.",
	-- ["From {area:378} follow the road west through the gate into {zone:1412}, then north past {area:222} to {zone:1456}; a lift at the foot of the bluffs takes you up."] = "От места {area:378} идите по дороге на запад через ворота в зону {zone:1412}, затем на север мимо места {area:222} к городу {zone:1456}; подъемник у подножия утесов поднимет вас наверх.",
	-- ["From {npc:4201}' hut east along the road toward {area:461}: {npc:4074} patrols the road just east of the fork, {npc:4073} the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them."] = "От хижины ({npc:4201}) на восток по дороге к месту {area:461}: {npc:4074} патрулирует дорогу чуть восточнее развилки, {npc:4073} – склоны дальше к северо-востоку под утесом. Оба – одиночные роботы-крошшеры; они бродят, так что идите по дороге, пока не встретите их.",
	-- ["He gives you the {item:15826}"] = "Он даст вам {item:15826}",
	-- ["He offers {quest:1838} next (1838, level 30): it needs {area:1717} and sends you all over Kalimdor and the Eastern Kingdoms. The Warrior class guide {quest:1838} covers it."] = "Затем он предложит {quest:1838} (1838, 30-й уровень): для него нужно место {area:1717}, и оно отправит вас по всему Калимдору и Восточным королевствам. Его описывает классовый гайд воина «{quest:1838}».",
	-- ["Hearth to the {area:380}"] = "Вернуться камнем: {area:380}",
	-- ["Keep it: the {object:107045} is beside {area:272}"] = "Сохраните: {object:107045} – рядом с местом {area:272}",
	-- ["Keep it: {npc:12696} in {zone:1440}, next guide"] = "Сохраните: {npc:12696} ({zone:1440}), следующий гайд",
	-- ["Keep it: {npc:5875} in {zone:1454}, at the end of this guide"] = "Сохраните: {npc:5875} ({zone:1454}), в конце этого гайда",
	-- ["Kolkar camp"] = "Лагерь Колкар",
	-- ["Level 20"] = "20-й уровень",
	-- ["Lost Barrens Kodos roam the plains around the Kolkar camp north-west of {npc:3389}; herbalists pick {item:2449} there too."] = "Потерявшиеся степные кодо бродят по равнинам вокруг лагеря Колкар к северо-западу от {npc:3389}; травники там же собирают {item:2449}.",
	-- ["North to the {area:383}. {npc:3682} camps below the hills; {npc:261366}, the hermit on the ridge behind him, has work for you only once {npc:3682} sends you up."] = "На север. Цель: {area:383}. {npc:3682} стоит лагерем под холмами; у отшельника на гребне за ним ({npc:261366}) найдется работа, только когда {npc:3682} отправит вас наверх.",
	-- ["On the way back down the {area:458} to {area:378}: the Razormane Raiders among the Bristleback camps, either side of the road north of the camp, carry {item:277277}. Hand them to {npc:3432} on your last {area:380} stop."] = "По пути обратно на юг по дороге ({area:458}). Цель: {area:378}. {item:277277} – у налетчиков из племени Иглогривых среди лагерей Дыбогривых, по обе стороны дороги к северу от лагеря. Отдайте их NPC {npc:3432} при последнем заходе сюда: {area:380}.",
	-- ["Ride north from the {area:380} to {area:384} and fill the {item:15842} at the {object:19464}, then back to {npc:3448} in the {area:380}. No {skill:182}? {npc:3490} beside him sells {item:2449}, three at a time until he restocks."] = "Езжайте на север от места {area:380}. Цель: {area:384}. Наполните {item:15842} ({object:19464}), затем назад: {npc:3448} ({area:380}). Нет навыка {skill:182}? {npc:3490} рядом с ним продает {item:2449} – по три штуки, пока не обновит запас.",
	-- ["Savannah Patriarchs roam the plains east of the hills, and the Sprung Traps lie among them. {quest:876} leads the Witchwing harpies in the hills to the west."] = "Патриархи саванны бродят по равнинам к востоку от холмов, среди них лежат сработавшие ловушки. {quest:876} ведет гарпий из стаи Зачарованного Крыла на холмах к западу.",
	-- ["South of Camp Taurajo the Silithid Mounds dot the {area:390}; the eggs lie in them, and Silithid Swarmers come out to defend them. Silithid Harvesters are rare: if you see one, kill it for its head."] = "К югу от Лагеря Таурахо по местности {area:390} разбросаны курганы силитидов; в них лежат яйца, а на защиту выходят членистоноги Силитида. Силитиды-жнецы редки: если увидите одного, убейте его ради головы.",
	-- ["South of Camp Taurajo, on the road to {npc:3341}, the Silithid Mounds dot the {area:390}; the eggs lie in them, and Silithid Swarmers come out to defend them.\nCareful: Silithid Swarmers in the area release many tiny adds that interrupt spells; damage shields such as Thorns kill them in one hit."] = "К югу от Лагеря Таурахо, по дороге к NPC {npc:3341}, по местности {area:390} разбросаны курганы силитидов; в них лежат яйца, а на защиту выходят членистоноги Силитида.\nОсторожно: членистоноги Силитида выпускают много мелких противников, прерывающих заклинания; щиты урона, например «Шипы», убивают их с одного удара.",
	-- ["South-west of Sun Rock lies the burned {area:465}. Plant the Gaea Seeds in the dirt mounds on the valley floor; the fire elementals drop {item:16312}. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: the Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches here are level 27 and the valley floor is crowded: pull one at a time and keep to its edges."] = "К юго-западу от Солнечного Камня лежит выжженная {area:465}. Посадите семена Геи в земляные курганы на дне долины; с огненных элементалей падают {item:16312}. Гарпии и душительницы из стаи Кровавой Ярости гнездятся на севере, душегубки и бродяжницы – на юге. Осторожно: пылающие разрушители, опаленные василиски и ведьмы бури из стаи Кровавой Ярости здесь 27-го уровня, а на дне долины тесно: выманивайте по одному и держитесь ее краев.",
	-- ["Stay stealthed: {npc:7287} carries the key to the tower; Gallywix and his lockbox are at the top. Gallywix is elite: grouping up is advised."] = "Оставайтесь незаметными: ключ от башни – у NPC {npc:7287}; Нервотреп и его денежный ящик – наверху. Нервотреп – элита: лучше собрать группу.",
	-- ["Sunscale Scytheclaws hunt the plains south of the {area:380}, around the {area:1697}; they drop the horns. Hand them in on your next pass through {area:392}."] = "Яркочешуйчатые смертехваты охотятся на равнинах к югу (ориентир: {area:380}), вокруг места {area:1697}; с них падают рога. Сдайте их, когда в следующий раз будете здесь: {area:392}.",
	-- ["Tauren: the {npc:11957} waits on the southern hill above the bridge. Skyborne: the {npc:272054} stands south of the twin bridges. Then the dens east of the lake: leave your form, click the statue at the entrance for five minutes of stealth, keep clear of the spirits inside and take one of each relic; the {item:280680} lies at the foot of the white cat statue."] = "Таурены: {npc:11957} ждет на южном холме над мостом. Небеснорожденные: {npc:272054} стоит к югу от двух мостов. Затем – логова к востоку от озера: выйдите из облика, щелкните по статуе у входа, чтобы получить пять минут незаметности, держитесь подальше от духов внутри и возьмите по одной реликвии каждого вида; {item:280680} лежит у подножия статуи белой кошки.",
	-- ["The Bael'dun Soldiers, Riflemen and Officers guard the fortress on the east side of the dig; all three items drop from them."] = "Солдаты, ружейники и офицеры Бейл'дана охраняют крепость на восточной стороне раскопок; все три предмета падают с них.",
	-- ["The Bristleback quilboar camps spread over the plains north of {area:378}, either side of the {area:458}. Every Bristleback drops a tusk; {npc:3432}'s wife lies at the north edge. Keep one {item:5075}. {quest:883}, a grey kodo, sometimes wanders here: his hoof starts a quest."] = "Лагеря дыбогривых свинобразов раскинулись по равнинам к северу от места {area:378}, по обе стороны дороги ({area:458}). Бивень падает с каждого Дыбогривого; жена NPC {npc:3432} лежит у северного края. Сохраните один предмет: {item:5075}. Здесь иногда бродит серый кодо {quest:883}: его копыто начинает задание.",
	-- ["The Venture Co. Overseers and Enforcers at the mine in the north-east corner of the zone drop the {item:5097}."] = "{item:5097} падает с надзирателей и головорезов Торговой компании у рудника в северо-восточном углу зоны.",
	-- ["The antennae vanish fifteen minutes after they drop, so gather them now, on the way back north: kill the Silithid Swarmers and Creepers at the {area:390}' mounds until you have five, then hearth to {area:378} straight away."] = "Усики исчезают через пятнадцать минут после выпадения, поэтому соберите их сейчас, по пути на север: убивайте членистоногов Силитида и ползучих силитидов у курганов ({area:390}), пока не наберете пять, затем сразу возвращайтесь камнем. Цель: {area:378}.",
	-- ["The dwarves' flying machine sits on its platform inside the dig site."] = "Летательная машина дворфов стоит на площадке внутри раскопок.",
	-- ["The dwarves' flying machine sits on its platform inside the dig site. Use the {item:5021} that {npc:3341} gave you on it."] = "Летательная машина дворфов стоит на площадке внутри раскопок. Используйте на ней {item:5021}, полученную от NPC {npc:3341}.",
	-- ["The level-20 class quests in {zone:1454} ({npc:3354}, {npc:5892}, the Warlock and Rogue trainers) are only offered from level 20, so finish the level here before you fly. The Thunderhawk Hatchlings (18) on the plains south-west of the {area:380} and the Kolkar (14-15) at the {area:388} are the nearest mobs worth killing; you need well under a level."] = "Классовые задания 20-го уровня в городе {zone:1454} ({npc:3354}, {npc:5892}, учителя чернокнижников и разбойников) выдаются только с 20-го уровня, поэтому доберите уровень здесь, прежде чем лететь. Ближайшие подходящие противники – птенцы грозового змея (18) на равнинах к юго-западу (ориентир: {area:380}) и кентавры из племени Колкар (14-15), здесь: {area:388}; нужно гораздо меньше уровня.",
	-- ["The next guide flies to {area:2897}: hearth to {area:378} if your hearthstone is ready, or walk on east to the Crossroads' flight master."] = "Следующий гайд летит сюда: {area:2897}. Вернитесь камнем возвращения в {area:378}, если он готов, или идите дальше на восток к распорядителю полетов на Перекрестке.",
	-- ["The pirates camp on the beach south of {area:392}; {npc:3467} stands at its southern end."] = "Пираты стоят лагерем на пляже к югу (ориентир: {area:392}); {npc:3467} – в его южном конце.",
	-- ["The {area:2363}"] = "{area:2363}",
	-- ["The {area:380}"] = "{area:380}",
	-- ["The {area:383}"] = "{area:383}",
	-- ["The {object:172960} is the canyon under the {object:172982}."] = "{object:172960} – ущелье под местом {object:172982}.",
	-- ["The {object:177790} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177790} лежит у северного края места {area:382}, у башни Торговой компании. В нем – {item:15883} для задания {quest:30}.",
	-- ["The {object:177792} lies at the north edge of the {area:382}, by the Venture Co. tower. It holds the {item:15883} for {quest:30}."] = "{object:177792} лежит у северного края места {area:382}, у башни Торговой компании. В нем – {item:15883} для задания {quest:30}.",
	-- ["The {object:19594} is the platform just south-east of {npc:4202}'s tower: place Zamah's {item:5638} on it. Zamah takes it back on the next guide's {zone:1456} stop."] = "{object:19594} – это платформа чуть юго-восточнее башни NPC {npc:4202}: установите на нее {item:5638} Замы. Зама заберет его в следующем гайде, во время остановки в зоне {zone:1456}.",
	-- ["Thunderhawk Cloudscrapers circle over the same plains south of the camp."] = "Над теми же равнинами к югу от лагеря кружат грозовые змеи-облачники.",
	-- ["Thunderheads graze on the plains just south of {area:378}. {quest:884}, a blue thunder lizard, roams among them: his Tailspike starts a quest."] = "Громоголовы пасутся на равнинах чуть южнее места {area:378}. Среди них бродит синий громоящер {quest:884}: его хвостовой шип начинает задание.",
	-- ["To {zone:1456}"] = "Цель: {zone:1456}",
	-- ["Twitching Antennae"] = "Дергающиеся усики",
	-- ["Twitching Antennae from the silithid"] = "Дергающиеся усики с силитидов",
	-- ["Venture Co. tower"] = "Башня Торговой компании",
	-- ["West from {npc:4201}' hut to {area:460}."] = "От хижины ({npc:4201}) на запад к месту {area:460}.",
	-- ["West of Gann, the Razormane hold {area:1701}. {npc:3436} is on the east side, {npc:3434} to the south, {npc:3435} at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; {npc:5859}, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. {quest:885}, a rare red wind serpent, flies over the ridge: its feather starts a quest.\nCareful: Razormane Stalkers move around in stealth and hit with {spell:1752}, so they can join a fight without warning."] = "К западу от Ганна племя Иглогривых занимает {area:1701}. {npc:3436} – на восточной стороне, {npc:3434} – на юге, {npc:3435} – в западном конце. Лок (25) и бешенеры (24-25) на несколько уровней выше вас; по гребню иногда ходит редкий элитный {npc:5859}: не трогайте его. Кинжал падает с землепроходцев и ловчих, жезл – с ясновидцев, боевой щит – с бешенеров. Над гребнем летает редкий красный ветрокрылый змей {quest:885}: его перо начинает задание.\nОсторожно: ловчие Иглогривых передвигаются в незаметности и бьют приемом {spell:1752}, так что могут вмешаться в бой без предупреждения.",
	-- ["Wizzlecrank drives his shredder out of the camp: stay with him and kill whatever attacks him. {npc:3442} takes it in {area:392}."] = "Он выводит свой крошшер из лагеря: держитесь рядом и убивайте всех, кто на него нападает. Задание принимает {npc:3442} ({area:392}).",
	-- ["grind on Thunderhawk Hatchlings south-west of the {area:380}"] = "убивайте птенцов грозового змея к юго-западу (ориентир: {area:380})",
	-- ["{area:385}, on the coast further south. The Theramore Marines and Preservers (15-16) drop the medals; {npc:3393} (20) and the two cannoneers (19) stand in the keep and on its walls, and they are why the hold waits until now."] = "{area:385}, на побережье дальше к югу. Медали падают с тераморских стражей бухты и оберегательниц (15-16); {npc:3393} (20) и двое канониров (19) стоят в крепости и на ее стенах – поэтому крепость и ждала до сих пор.",
	-- ["{item:15852}: Lost Barrens Kodos on the plains around the Kolkar camp"] = "{item:15852}: потерявшиеся степные кодо ({npc:3234}) на равнинах вокруг лагеря Колкар",
	-- ["{item:15885}: use a half at the {area:2362}"] = "{item:15885}: используйте половинку здесь: {area:2362}",
	-- ["{item:2449} from {npc:3490}; herbalists pick it on the plains"] = "{item:2449}: продает {npc:3490}; травники собирают на равнинах",
	-- ["{item:2449}: herbalists pick it here"] = "{item:2449}: травники собирают здесь",
	-- ["{npc:10079} stands at the top of the {area:1718}, beside {npc:12576}."] = "{npc:10079} стоит наверху ({area:1718}), рядом с NPC {npc:12576}.",
	-- ["{npc:11798} in {area:2361} flies druids there"] = "{npc:11798} ({area:2361}) отправляет туда друидов по воздуху",
	-- ["{npc:11802}: the welcome from {npc:3033}"] = "{npc:11802}: приветствие от {npc:3033}",
	-- ["{npc:12296}: use the {item:15826} on them; they roam the plains all around the {area:380}"] = "{npc:12296}: используйте на них {item:15826}; они бродят по равнинам вокруг места {area:380}",
	-- ["{npc:209797} swims in the harbour just off {area:392}'s docks. {npc:209797} is elite: grouping up is advised."] = "{npc:209797} плавает в гавани прямо у причалов ({area:392}). {npc:209797} – элита: лучше собрать группу.",
	-- ["{npc:2391} in {area:272} teaches Poisons: keep it"] = "{npc:2391} ({area:272}) обучает: Яды – сохраните задание",
	-- ["{npc:2391} in {area:272} teaches {spell:2842}: keep it"] = "{npc:2391} ({area:272}) обучает: {spell:2842} – сохраните задание",
	-- ["{npc:246344} teaches Paladins in {area:1638}. You have no flight path there yet: fly to {area:378}, ride west through {zone:1412} and up a lift, and take the flight path from {npc:2995} on the central rise."] = "{npc:246344} обучает паладинов ({area:1638}). Маршрута полета туда у вас еще нет: летите сюда: {area:378}, езжайте на запад через зону {zone:1412}, поднимитесь на подъемнике и получите маршрут полета у NPC {npc:2995} на центральном возвышении.",
	-- ["{npc:262119} and his marines hold the wrecked caravan south of {npc:261366}."] = "{npc:262119} и его солдаты удерживают разбитый караван к югу (ориентир: {npc:261366}).",
	-- ["{npc:3238}, on the plain between {npc:3341} and the ridge"] = "{npc:3238}, на равнине между {npc:3341} и гребнем",
	-- ["{npc:3341} waits in a small camp further south, on the road toward {area:359}."] = "{npc:3341} ждет в небольшом лагере дальше к югу, на дороге к месту {area:359}.",
	-- ["{npc:3389} stands at the Kolkar watch post just west of the {area:380}."] = "{npc:3389} стоит у дозорного поста против кентавров Колкар чуть западнее места {area:380}.",
	-- ["{npc:3394} stands in the Kolkar camp north-west of {npc:3389}."] = "{npc:3394} стоит в лагере племени Колкар к северо-западу от {npc:3389}.",
	-- ["{npc:3395} walks among the Kolkar at the {area:388} south-east of the {area:380}."] = "{npc:3395} ходит среди кентавров из племени Колкар ({area:388}) к юго-востоку от места {area:380}.",
	-- ["{npc:3396} leads the Kolkar on the west shore of {area:387}, south of {npc:3389}. Hand his head to {npc:3389} on your last {area:380} stop."] = "{npc:3396} ведет кентавров из племени Колкар на западном берегу ({area:387}) к югу от {npc:3389}. Отдайте его голову {npc:3389} при последнем заходе сюда: {area:380}.",
	-- ["{npc:3401} stands in the {object:172960}. Target him and type /salute to finish {quest:2460}."] = "{npc:3401} стоит здесь: {object:172960}. Выберите его целью и введите /salute, чтобы выполнить задание {quest:2460}.",
	-- ["{npc:3428}: the eggs are in the {area:390}, later"] = "{npc:3428}: яйца – здесь: {area:390}, позже",
	-- ["{npc:3429}. Keep it: Kadrak at the {area:1703}, next guide"] = "{npc:3429}. Сохраните задание: Кадрак ({area:1703}), следующий гайд",
	-- ["{npc:3432} offers {quest:95774} once {quest:4921} is handed in"] = "{npc:3432} предложит {quest:95774}, когда будет сдано задание {quest:4921}",
	-- ["{npc:3442}, beside the wind rider master. Keep it: {quest:1483} is in Stonetalon, later"] = "{npc:3442}, рядом с распорядителем ветрокрылов. Сохраните задание: {quest:1483} – в Когтистых горах, позже",
	-- ["{npc:3446}, beside the {object:3972} poster"] = "{npc:3446}, рядом с плакатом ({object:3972})",
	-- ["{npc:3453}, on the dock"] = "{npc:3453}, на причале",
	-- ["{npc:3465} is chained inside the hold. Talk to him to start the escort and stay close: Theramore soldiers attack on the way out. He walks you back to {area:392}."] = "{npc:3465} закован в цепи внутри крепости. Поговорите с ним, чтобы начать сопровождение, и держитесь рядом: на выходе нападут солдаты Терамора. Он доведет вас обратно. Цель: {area:392}.",
	-- ["{npc:4049}: {npc:4074} and {npc:4073} roam east of {npc:4201}, on the way up"] = "{npc:4049}: {npc:4074} и {npc:4073} бродят к востоку от NPC {npc:4201}, по пути наверх",
	-- ["{npc:4197} lives in {area:2539}, the troll village just inside Stonetalon at the end of the road west from {npc:3389}."] = "{npc:4197} живет здесь: {area:2539} – деревня троллей сразу на входе в Когтистые горы, в конце дороги на запад от {npc:3389}.",
	-- ["{npc:4198}'s next quest, Ordanus, is on the Alliance side of {zone:1440}. Skip it."] = "Следующее задание {npc:4198}, «Гордан», – на стороне Альянса в зоне {zone:1440}. Пропустите его.",
	-- ["{npc:5875} stands in the {object:172960}. Use {item:6626} on the summoning circle there and defeat the succubus to bind her."] = "{npc:5875} стоит здесь: {object:172960}. Используйте {item:6626} на круге призыва и победите суккуба, чтобы подчинить ее.",
	-- ["{npc:5878} camps beside the road east of the {area:380}."] = "{npc:5878} стоит лагерем у дороги к востоку (ориентир: {area:380}).",
	-- ["{npc:5899}, just west of {npc:3341}"] = "{npc:5899}, чуть западнее {npc:3341}",
	-- ["{npc:5901} waits on the hill south of {area:392}, on your way north."] = "{npc:5901} ждет на холме к югу (ориентир: {area:392}), по пути на север.",
	-- ["{npc:5909}, a few steps away"] = "{npc:5909}, в нескольких шагах",
	-- ["{npc:6018} stands in the {object:172961}, on the city's west side."] = "{npc:6018} стоит здесь: {object:172961}, в западной части города.",
	-- ["{npc:6018}: {npc:4606} in the {zone:1458}, two guides on"] = "{npc:6018}: {npc:4606} ({zone:1458}), через два гайда",
	-- ["{object:3972} poster"] = "Плакат: {object:3972}",
	-- ["{quest:2458}: {npc:7233}, by the {area:382}"] = "{quest:2458}: {npc:7233}, у места {area:382}",
	-- ["{quest:873}, a big threshadon, swims in the shallows off the {area:391}, east of {npc:3388}."] = "{quest:873}, большой трешадон, плавает на мелководье у места {area:391}, к востоку от {npc:3388}.",
	-- ["{quest:882}, a big Sunscale raptor, hunts the plains north of the road from {area:392} to the {area:380}."] = "{quest:882}, крупный яркочешуйчатый ящер, охотится на равнинах к северу от дороги между местами {area:392} и {area:380}.",
	-- ["{zone:1454} flight master"] = "Распорядитель полетов: {zone:1454}",
	-- ["{zone:1456} first: two of its elders give quests worked on this guide's and the next guide's walks. Fly to {area:378}; from there it is a walk west into {zone:1412} and north to the bluffs, and {zone:1456}'s flight path brings you straight back to {area:378}, where the southern {zone:1413} begin."] = "Сначала {zone:1456}: двое старейшин выдают там задания, которые выполняются по ходу этого и следующего гайдов. Летите сюда: {area:378}; оттуда идите на запад в зону {zone:1412} и на север к утесам, а маршрут полета ({zone:1456}) вернет вас прямо сюда: {area:378}, где начинается южная часть зоны {zone:1413}.",
	-- ["{zone:1456}'s central rise"] = "{zone:1456}, центральное возвышение",
}
