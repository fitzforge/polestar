-- Russian (ruRU): the guide forever/alliance/30-40/06-badlands (forever/alliance/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "Летите сюда: {area:144}",
	-- {area:144} Thelsamar · {zone:1432} Loch Modan
	["Fly to {area:144} in {zone:1432}."] = "",

	-- Step 2: To Thelsamar
	-- {area:144} Thelsamar
	["To {area:144}"] = "В место {area:144}",
	-- {zone:1426} Dun Morogh · {zone:1432} Loch Modan · {area:144} Thelsamar
	["Follow the road east through {zone:1426} and the tunnel into {zone:1432} to {area:144}."] = "",

	-- Step 3: Thelsamar
	-- {npc:1470} Ghak Healtouch
	["{npc:1470}, below ground"] = "{npc:1470}, под землей",

	-- Step 4: Prospector Ironband
	-- {zone:1418} Badlands
	["South-east along the loch to Ironband's dig site, right on the way to the {zone:1418} pass."] = "",
	-- {npc:1344} Prospector Ironband · {zone:1455} Ironforge
	["{npc:1344}, from {zone:1455}"] = "",

	-- Step 5: Into Badlands
	-- {zone:1418} Badlands
	["Into {zone:1418}"] = "В зону {zone:1418}",

	-- Step 6: Dorgaron
	-- {npc:269577} Dorgaron · {area:346} Hammertoe's Digsite · {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["{npc:269577} of the Explorers' League camps at the foot of the pass. His artifacts drop from the Shadowforge diggers at {area:346} and the Stonevault Bonesnappers at {area:345}, and the helmet lies in the Shadowforge camp."] = "{npc:269577} из Лиги исследователей стоит лагерем у подножия перевала. Его артефакты падают с землекопов Тенегорна (место {area:346}) и костегрызов из племени Каменного Свода (место {area:345}), а каска лежит в лагере Тенегорна.",
	-- {npc:269577} Dorgaron · {item:278404} Pristine Mattock · {zone:1418} Badlands
	["{npc:269577}: keep it, the {item:278404} waits for the 40-50 {zone:1418} visit"] = "{npc:269577}: сохраните, {item:278404} понадобится при посещении зоны {zone:1418} на 40-50",

	-- Step 8: Hammertoe's Digsite
	-- {zone:1432} Loch Modan · {zone:1418} Badlands · {npc:2910} Prospector Ryedol · {npc:2860} Sigrun Ironhew
	["Head back west to the road and follow it south out of {zone:1432} through the pass into the {zone:1418}. {npc:2910} and {npc:2860} camp side by side at the dig."] = "Вернитесь на запад к дороге и идите по ней на юг из зоны {zone:1432} через перевал в зону {zone:1418}. {npc:2910} и {npc:2860} стоят лагерем бок о бок у раскопок.",

	-- Step 9: Hammertoe's Digsite: kill these as you meet them
	-- {area:346} Hammertoe's Digsite
	["{area:346}: kill these as you meet them"] = "{area:346}: убивайте их по пути",
	-- {npc:269577} Dorgaron
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Shadowforge Ruffians = {npc:4845} Shadowforge Ruffian
	["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it. Careful: Shadowforge Ruffians (36-37, elite) walk among them, most on the slopes between the pass and the camp: pull the Tunnelers and Darkweavers away from them."] = "",
	-- {item:278403} Explorers' League Mining Helmet
	["{item:278403}, in the Shadowforge camp"] = "{item:278403}: в лагере Тенегорна",
	-- {item:7847} Buzzard Gizzard
	-- plural, as words: Starving Buzzards = {npc:2829} Starving Buzzard · Giant Buzzards = {npc:2831} Giant Buzzard
	["{item:7847}: the Starving Buzzards (35-37) circling the hills north of the digsite drop it most often; leave the Giant Buzzards (39-41) of the far west"] = "{item:7847}: чаще всего падает с голодных канюков (35-37), кружащих над холмами к северу от раскопок; гигантских канюков (39-41) на дальнем западе не трогайте",

	-- Step 10: The excavation crate
	["The excavation crate"] = "Ящик с раскопок",
	["Head north-east to the abandoned dig; the supply crate lies there among the Dustbelcher ogres."] = "Идите на северо-восток к заброшенным раскопкам; ящик с припасами лежит там среди огров из клана Гнилобрюхов.",

	-- Step 11: Hammertoe's Digsite
	-- {area:1517} Uldaman
	["Ryedol's next errand goes into {area:1517}: skip it."] = "Следующее поручение Ржанца ведет сюда: {area:1517}. Пропустите его.",

	-- Step 12: Valley of Fangs
	-- {npc:4618} Martek the Exiled · {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {zone:1418} Badlands
	["{npc:4618} and {npc:2817} camp together in the {area:1877}, in the middle of the {zone:1418}."] = "{npc:4618} и {npc:2817} стоят лагерем вместе ({area:1877}), в центре зоны {zone:1418}.",
	-- {area:345} Agmond's End · {zone:1418} Badlands
	["Keep it: {area:345}'s Stonevault troggs (39-41) wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 13: Agmond's End
	-- {area:345} Agmond's End · {quest:738} Find Agmond · {quest:739} Murdaloc · {zone:1418} Badlands
	["The battered skeleton lies at the outer edge of {area:345}: turn in {quest:738} and take {quest:739} for the 40-50 {zone:1418} visit without pulling the Stonevault troggs (39-41) deeper in the camp. Theldurin sits by the ruined camp further south."] = "",
	-- {quest:739} Murdaloc · {zone:1418} Badlands
	["Keep it: {quest:739} and the Bonesnappers wait for the 40-50 {zone:1418} visit"] = "",

	-- Step 14: Buzzards east of Agmond's End
	-- {area:345} Agmond's End
	["Buzzards east of {area:345}"] = "",
	-- {area:345} Agmond's End · {spell:5242} Battle Shout · {spell:1160} Demoralizing Shout · {area:340} Kargath
	-- plural, as words: Dustbelcher Maulers = {npc:2717} Dustbelcher Mauler · Dustbelcher Lords = {npc:2719} Dustbelcher Lord
	["Buzzards circle the plain east of {area:345}. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "",
	-- {item:7847} Buzzard Gizzard · {area:345} Agmond's End
	["{item:7847}, if you still need one: the Buzzards east of {area:345} drop it only rarely"] = "{item:7847}, если он еще нужен: с канюков к востоку от места {area:345} падает лишь изредка",

	-- Step 15: Theldurin the Lost
	-- {area:1517} Uldaman
	["Theldurin sits by the ruined camp south of the trogg camp. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "Тельдарин сидит у разрушенного лагеря к югу от лагеря троггов. Его скрижаль лежит сразу за входом в пещеру ({area:1517}), рядом с элитными противниками 38-го уровня: задание для группы.",

	-- Step 16: Lotwil Veriatus
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus
	["Head west into the {area:1878}; {npc:2921} works by his machines in the middle of it."] = "Идите на запад. Цель: {area:1878}; в ее центре у своих машин работает {npc:2921}.",

	-- Step 17: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "Младшие каменные элементали",
	-- {area:1878} Dustbowl · {npc:2921} Lotwil Veriatus · {npc:1470} Ghak Healtouch · {npc:2860} Sigrun Ironhew · {npc:269756} Malevolent Mirage
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard · Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards. The Dustbelcher Ogres (38-39) on the {area:1878}'s west side drop {npc:2860}'s scrap. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth.\nCareful: the Lesser Rock Elementals are 37-39 and hit hard: fight them one at a time."] = "Младшие каменные элементали бродят по месту {area:1878} к западу от NPC {npc:2921}; осколки каменного элементаля для NPC {npc:1470} могут падать с любого каменного элементаля. С огров из клана Гнилобрюхов (38-39) на западной стороне ({area:1878}) падает лом для NPC {npc:2860}. Осторожно: {npc:269756}, элита 42-го уровня, бродит по месту {area:1878}: обходите его стороной.\nОсторожно: младшие каменные элементали – 37-39-го уровня и бьют сильно: сражайтесь с ними по одному.",
	-- {item:4630} Scrap Metal
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["{item:4630}, from the Dustbelcher Ogres"] = "{item:4630} – с огров из клана Гнилобрюхов",

	-- Step 19: The Ancient Chest
	-- {object:126260} Ancient Chest
	["The {object:126260}"] = "{object:126260}",
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Head north to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "Идите на север ко входу ({area:1517}) на севере зоны {zone:1418}: сундук лежит сразу за входом в пещеру. Рядом с ним стоят {npc:2932} и обсидиановые големы (38), а в туннеле работают землекопы Тенегорна (35-36), все элитные: держитесь группой.",
	-- {item:4631} Tablet of Ryun'eh
	["{item:4631}; below ground"] = "{item:4631}; под землей",

	-- Step 20: Valley of Fangs
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:1517} Uldaman · {area:345} Agmond's End
	["{npc:2817} camps in the {area:1877}, on the road between {area:1517} and {area:345}."] = "",

	-- Step 21: Sigrun Ironhew
	-- {area:1877} Valley of Fangs · {area:346} Hammertoe's Digsite · {npc:2860} Sigrun Ironhew
	["East from the {area:1877} to {area:346}: {npc:2860} takes the scrap metal."] = "На восток от места {area:1877}: {area:346}. {npc:2860} принимает металлолом.",

	-- Step 22: Theldurin the Lost
	-- {area:345} Agmond's End
	["Head south to {area:345}."] = "Идите на юг. Цель: {area:345}.",
	-- {quest:727} To Ironforge for Yagyin's Digest · {npc:2786} Gerrig Bonegrip · {zone:1455} Ironforge
	["{quest:727}: for {npc:2786} in {zone:1455}, keep it"] = "",

	-- Step 23: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "Каменные элементали",
	-- {npc:2921} Lotwil Veriatus · {npc:269756} Malevolent Mirage · {area:1878} Dustbowl
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Giant Buzzards = {npc:2831} Giant Buzzard · Elder Crag Coyotes = {npc:2729} Elder Crag Coyote
	["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west. Careful: a {npc:269756}, a level 42 elite, drifts about the {area:1878}: give it a wide berth."] = "Каменные элементали бродят к юго-востоку от NPC {npc:2921}; на равнине к западу от них – гигантские канюки и старые скальные койоты. Осторожно: {npc:269756}, элита 42-го уровня, бродит по месту {area:1878}: обходите его стороной.",

	-- Step 25: To Stoutlager Inn
	-- {area:2101} Stoutlager Inn
	["To {area:2101}"] = "В таверну: {area:2101}",

	-- Step 26: Thelsamar
	-- {npc:1470} Ghak Healtouch
	-- was: ["{npc:1470}, in the inn"] = "{npc:1470}, в таверне"
	["{npc:1470}, in the inn; below ground"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {npc:217590} crawls about the {area:596}: catch one with the tool from {npc:217412}'s Entomology Starter Kit."] = "Здесь ({area:596}) ползает {npc:217590}: поймайте одного инструментом из набора начинающего энтомолога от {npc:217412}.",
	-- ["Buzzards circle the plain to the east. Careful: the Dustbelcher Maulers, Shamans and Wyrmhunters (40-43) camp far to the south-west: leave them.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: the Stonevault Bonesnappers are 39-40 and the Shamans 40-41, a level or two over you here: pull them from the camp's edge, one at a time.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Над равниной к востоку кружат канюки. Осторожно: изверги, шаманы и охотники на драконов из клана Гнилобрюхов (40-43) стоят лагерем далеко на юго-западе: не трогайте их.\nРазбитый скелет лежит на краю лагеря троггов из племени Каменного Свода; убийца Агмонда ({quest:739}) ходит среди костегрызов.\nОсторожно: костегрызы из племени Каменного Свода – 39-40-го уровня, шаманы – 40-41-го, на уровень-два выше вас: выманивайте их с края лагеря по одному.\nОсторожно: вожди клана Гнилобрюхов – 44-45-го уровня. Они применяют {spell:5242} и {spell:1160}, а при здоровье ниже 50% зовут на помощь союзников в радиусе 15 м. Семеро из них стоят примерно в 750 м к югу (ориентир: {area:340}).",
	-- ["Fly to Theramore"] = "Лететь на остров Терамор",
	-- ["Follow the road north to {area:608}."] = "Идите по дороге на север. Цель: {area:608}.",
	-- ["Follow the road north to {area:608}: {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "Идите по дороге на север. Цель: {area:608}. {npc:5396} стоит в южной части, {npc:5638} – в центре, {npc:1182} – на севере.",
	-- ["Follow the road south to {area:2407}."] = "Идите по дороге на юг. Цель: {area:2407}.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "Идите по дороге на запад через север зоны {zone:1443} к руинам ({area:2405}). Там на холме, по пути к обломкам корабля, стоит башня {npc:11863}.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}; the wrecked ship's chest lies on the shore just west of them."] = "Идите по дороге на запад через север зоны {zone:1443} к руинам ({area:2405}); сундук с разбитого корабля лежит на берегу чуть западнее.",
	-- ["For {npc:4454} at the {area:2240}: the {zone:1446} guide passes him at 45, keep it"] = "Для NPC {npc:4454} ({area:2240}): гайд по зоне {zone:1446} проходит мимо него на 45-м уровне, сохраните задание",
	-- ["Greater Rock Elementals"] = "Большие каменные элементали",
	-- ["Lesser Rock Elementals"] = "Младшие каменные элементали",
	-- ["Maraudine centaurs"] = "Кентавры из племени Мародин",
	-- ["Ogres and buzzards"] = "Огры и канюки",
	-- ["Rackmore's chest lies just south-east of the {object:177673}."] = "Сундук Ракмора лежит чуть юго-восточнее объекта {object:177673}.",
	-- ["Ride north-east to the dwarven ruins in the north of the {zone:1418}; the chest sits among the Shadowforge dwarves. {npc:2745} nearby is elite: give him room."] = "Езжайте на северо-восток к руинам дворфов на севере зоны {zone:1418}; сундук стоит среди дворфов Тенегорна. {npc:2745} поблизости – элита: держитесь от него подальше.",
	-- ["Shadowforge camp"] = "Лагерь Тенегорна",
	-- ["Take the boat to Theramore from the far pier."] = "Сядьте на корабль до острова Терамор у дальнего причала.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east."] = "Огры из клана Гнилобрюхов стоят лагерем чуть южнее долины; лом падает с любого из них. Над равниной к востоку кружат канюки.",
	-- ["The Dustbelcher ogres camp just south of the valley; any of them drops scrap. Buzzards circle the plain to the east.\nThe battered skeleton lies at the edge of the Stonevault trogg camp; {quest:739}, Agmond's killer, walks among the Bonesnappers.\nCareful: Dustbelcher Lords are level 44-45. They use {spell:5242} and {spell:1160}, and below 50% health they call for help from allies within 15 yd. Seven of them stand about 750 yd south of {area:340}."] = "Огры из клана Гнилобрюхов стоят лагерем чуть южнее долины; лом падает с любого из них. Над равниной к востоку кружат канюки.\nРазбитый скелет лежит на краю лагеря троггов из племени Каменного Свода; убийца Агмонда ({quest:739}) ходит среди костегрызов.\nОсторожно: повелители из клана Гнилобрюхов – 44-45-го уровня. Они применяют {spell:5242} и {spell:1160}, а при здоровье ниже 50% зовут на помощь союзников в радиусе 15 м. Семеро из них стоят примерно в 750 м к югу (ориентир: {area:340}).",
	-- ["The Greater Rock Elementals (level 42) walk the far south-west corner below {area:342}; pull them one at a time. The Dustbelcher Wyrmhunters and Maulers at {area:342} also drop scrap."] = "Большие каменные элементали (42-й уровень) ходят в дальнем юго-западном углу, под местом {area:342}; выманивайте по одному. Лом падает и с охотников на драконов и извергов из клана Гнилобрюхов ({area:342}).",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}."] = "Младшие каменные элементали бродят здесь: {area:1878}, к западу от {npc:2921}.",
	-- ["The Lesser Rock Elementals wander the {area:1878} west of {npc:2921}; every rock elemental can drop {npc:1470}'s Rock Elemental Shards."] = "Младшие каменные элементали бродят здесь: {area:1878}, к западу от {npc:2921}; осколки каменных элементалей для NPC {npc:1470} могут выпасть из любого каменного элементаля.",
	-- ["The Maraudine centaurs hold the {area:607} west of the graveyard; every kind drops the totems."] = "Кентавры из племени Мародин занимают {area:607} к западу от кладбища; тотемы падают со всех.",
	-- ["The Rock Elementals roam south-east of {npc:2921}; Giant Buzzards and Elder Crag Coyotes share the plain to their west."] = "Каменные элементали бродят к юго-востоку от {npc:2921}; на равнине к западу от них – гигантские канюки и старые скальные койоты.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map and {npc:269577}'s mining helmet lie among their tents. Tunnelers and Darkweavers carry Ryedol's pick and {npc:269577}'s artifacts. Crag Coyotes roam the slopes around it."] = "Дворфы Тенегорна стоят лагерем чуть севернее раскопок; смятая карта и шахтерская каска NPC {npc:269577} лежат среди их палаток. Кирка Ржанца и артефакты NPC {npc:269577} – у проходчиков и темнопрядов. По склонам вокруг бродят скальные койоты.",
	-- ["The Shadowforge dwarves camp just north of the digsite; the crumpled map lies among their tents. Tunnelers and Darkweavers carry Ryedol's pick. Crag Coyotes roam the slopes around it."] = "Дворфы Тенегорна стоят лагерем чуть севернее раскопок; смятая карта лежит среди их палаток. Кирка Ржанца – у проходчиков и темнопрядов. По склонам вокруг бродят скальные койоты.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it, and any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Наги Скользящего Клинка занимают северо-западное побережье к северу от башни {npc:11863}; сумка Карнитола лежит на морском дне напротив, а золотой ключ Ракмора может выпасть из любой наги. Плывите к месту {area:2406} у дальней северной оконечности и используйте {item:15766} на объекте {object:177673}: появится {npc:12369} (38); убейте его ради предмета {quest:6027}.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower; Karnitol's satchel lies on the sea floor off it. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Наги Скользящего Клинка занимают северо-западное побережье к северу от башни {npc:11863}; сумка Карнитола лежит на морском дне напротив. Плывите к месту {area:2406} у дальней северной оконечности и используйте {item:15766} на объекте {object:177673}: появится {npc:12369} (38); убейте его ради предмета {quest:6027}.",
	-- ["The battered skeleton lies just east of the ogres, at the edge of the Stonevault trogg camp; the Bonesnappers and Shamans around it drop the flakes. Theldurin sits by the ruined camp further south."] = "Разбитый скелет лежит чуть восточнее огров, на краю лагеря троггов из племени Каменного Свода; хлопья падают с костегрызов и шаманов вокруг. Тельдарин сидит у разрушенного лагеря дальше к югу.",
	-- ["The clams lie on Stranglethorn's north-west coast, in the next guide: keep it"] = "Моллюски – на северо-западном побережье Тернистой долины, в следующем гайде: сохраните задание",
	-- ["The demons gather at the {area:602} in southern {zone:1443}: felhounds (Mana Eaters, Mage and Ley Hunters), Nether Maidens and Sisters, and Doomwarder Captains around the pit."] = "Демоны собираются здесь: {area:602}, юг зоны {zone:1443}: гончие Скверны (пожиратели маны, охотники на магов и охотники за магией), девы и сестры Пустоты, а вокруг ямы – капитаны тюремщиков судеб.",
	-- ["The flight master stands by the gate of {area:514}; {npc:5083} and {npc:4964} are inside the citadel."] = "Распорядитель полетов стоит у ворот ({area:514}); {npc:5083} и {npc:4964} – внутри цитадели.",
	-- ["The next guide starts in Theramore."] = "Следующий гайд начинается на острове Терамор.",
	-- ["The skeleton's next task, Murdaloc, waits until the later {zone:1418} guide at 43."] = "Следующее задание скелета, «Мурдалок», подождет до более позднего гайда по зоне {zone:1418} на 43-м уровне.",
	-- ["The wrecked ship's chest lies just south-west of {npc:11863}'s tower."] = "Сундук с разбитого корабля лежит чуть юго-западнее башни {npc:11863}.",
	-- ["The wrecked ship's chest lies on the shore just west of {npc:11863}'s tower."] = "Сундук с разбитого корабля лежит на берегу чуть западнее башни {npc:11863}.",
	-- ["The {area:2657}"] = "{area:2657}",
	-- ["Theramore"] = "Остров Терамор",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven; at the far south-east, use the {item:15848} to draw the Magrami Spectres."] = "Опустошители-отрекшиеся бродят по костяным полям к югу от деревни племени Маграм, к востоку от Ковена; на дальнем юго-востоке используйте {item:15848}, чтобы приманить призраков из племени Маграм.",
	-- ["escort {npc:12277} back toward the graveyard"] = "сопроводите {npc:12277} обратно к кладбищу",
	-- ["for the Dustwallow loop in the next guide"] = "для круга по Пылевым топям в следующем гайде",
	-- ["for {npc:2786} in {zone:1455}: keep it"] = "для NPC {npc:2786} ({zone:1455}): сохраните задание",
	-- ["for {npc:3980} in {area:271}: keep it"] = "для NPC {npc:3980} ({area:271}): сохраните задание",
	-- ["for {npc:5637} in {zone:1455}: keep it"] = "для NPC {npc:5637} ({zone:1455}): сохраните задание",
	-- ["only if you carry {item:2868} (a blacksmith's craft)"] = "только если у вас есть {item:2868} (изделие кузнеца)",
	-- ["{area:345}: kill these as you meet them"] = "{area:345}: убивайте их по пути",
	-- ["{item:15766}, on the {object:177673}"] = "{item:15766} – на объекте {object:177673}",
	-- ["{item:15881}, from the Slitherblade naga"] = "{item:15881} – с наг Скользящего Клинка",
	-- ["{item:278402}, from the Shadowforge diggers and the Bonesnappers"] = "{item:278402}: с землекопов Тенегорна и костегрызов",
	-- ["{npc:11626}'s caravan stops on the road east of {area:606}. Take the quest and walk with the kodos past the {area:602}, killing the demons that jump them; talk to {npc:11596} at his camp east of the {area:596} afterwards."] = "Караван (это {npc:11626}) останавливается на дороге к востоку (ориентир: {area:606}). Возьмите задание и идите с кодо мимо места {area:602}, убивая нападающих демонов; потом поговорите со {npc:11596} в его лагере к востоку (ориентир: {area:596}).",
	-- ["{npc:11863}'s tower stands on the hill east of the wreck."] = "Башня {npc:11863} стоит на холме к востоку от обломков корабля.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard."] = "{npc:12277} держат в лагере кентавров к западу от кладбища. Освободите ее и защищайте по пути наружу; она остановится у кладбища.",
	-- ["{npc:12369}, a centaur chieftain, camps on the north-west coast, north of {npc:11863}'s tower."] = "{npc:12369}, вождь кентавров, стоит лагерем на северо-западном побережье, к северу от башни {npc:11863}.",
	-- ["{npc:1470}, in the inn"] = "{npc:1470}, в таверне",
	-- ["{npc:217590}: catch it, for My Little Friends"] = "{npc:217590}: поймайте для задания «Мои маленькие друзья»",
	-- ["{npc:2920}, beside {npc:2921}"] = "{npc:2920}, рядом с {npc:2921}",
	-- ["{npc:2921}'s next test needs crafted gear: skip it."] = "Для следующего испытания {npc:2921} нужно изготовленное снаряжение: пропустите его.",
	-- ["{npc:4618} and {npc:2817} camp in the {area:1877}, on the road between {area:1517} and {area:345}."] = "{npc:4618} и {npc:2817} стоят лагерем здесь: {area:1877}, на дороге между местами {area:1517} и {area:345}.",
	-- ["{npc:5638}'s next task, {item:6245}, is a drop on the far coast: skip it."] = "Следующее задание {npc:5638}, {item:6245}, – добыча на дальнем побережье: пропустите его.",
	-- ["{npc:5638}, if 30-40/02 didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}, если вы не взяли это задание в гайде 30-40/02: обломки корабля лежат под башней {npc:11863}",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons."] = "{npc:6019} стоит на краю места {area:596}, к юго-западу (ориентир: {area:2407}); {object:176751} лежат среди скелетов.",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons. A {npc:217590} crawls about the graveyard: catch one with the Entomology Starter Kit, then tick it off."] = "{npc:6019} стоит на краю места {area:596}, к юго-западу (ориентир: {area:2407}); {object:176751} лежат среди скелетов. По кладбищу ползает {npc:217590}: поймайте одного с помощью набора начинающего энтомолога и отметьте цель.",
	-- ["{object:177787} lies beside {object:35251}. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "{object:177787} лежит рядом с объектом {object:35251}. Его серебряный ключ падает с крабов Сухого Щелчка вокруг обломков корабля; золотой – с наг Скользящего Клинка на северо-западном побережье, далее по гайду.",
}
