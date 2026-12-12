-- Russian (ruRU): the guide forever/horde/40-50/01b-riverglades (forever/horde/40-50/01b-riverglades.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16743} Rog'mar
	["About 70 quests in Forever's new zone, from the fort of {area:16743}."] = "Около 70 заданий в новой зоне Forever, из крепости {area:16743}.",

	-- Step 1: Fly to Kargath
	-- {area:340} Kargath
	["Fly to {area:340}"] = "Летите сюда: {area:340}",
	-- {zone:2548} Riverglades · {area:3} Badlands · {area:75} Stonard · {area:340} Kargath
	["The {zone:2548} lie south of the {area:3}. Fly from {area:75} to {area:340}: the way down into the zone starts there."] = "",
	-- {area:75} Stonard
	["{area:75} flight master"] = "Распорядитель полетов: {area:75}",

	-- Step 2: Into the Riverglades
	-- {area:16591} Riverglades
	["Into the {area:16591}"] = "Сюда: {area:16591}",
	-- {area:16591} Riverglades · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {area:16743} Rog'mar
	["New in Forever: this guide follows what players did in the {area:16591}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nFrom {area:340}, ride south-east across the {area:3} to the zone's southern edge: the pass of {area:16685} leads down into the {area:16591}. {area:16743}, the Horde's fort, stands in the middle of the zone, east along the valley."] = "Новое в Forever: этот гайд повторяет то, что делали игроки здесь: {area:16591}. Если шаг неверен, сообщите нам в Discord или на GitHub Polestar и назовите шаг.\nИз места {area:340} езжайте на юго-восток через {area:3} к южному краю зоны: перевал {area:16685} ведет вниз сюда: {area:16591}. {area:16743}, крепость Орды, стоит в центре зоны, к востоку по долине.",

	-- Step 3: Fly to Freewind Post
	-- {area:484} Freewind Post
	["Fly to {area:484}"] = "Летите сюда: {area:484}",
	-- {zone:2548} Riverglades · {zone:1446} Tanaris · {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port · {area:484} Freewind Post · {zone:1441} Thousand Needles · {area:439} Shimmering Flats · {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud
	["New in Forever: this guide follows what players did in the {zone:2548}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nThe {zone:2548} lie across the sea from {zone:1446}: a goblin boat sails from {area:977}, north-east of {area:976}, to {area:16727}. Fly to {area:484} in {zone:1441} and head south-east through the {area:439} to {area:976}. (If you already know {area:340} in the {area:3}, the way in through {area:16685} works too.)"] = "Новое в Forever: этот гайд повторяет то, что делали игроки в зоне {zone:2548}. Если шаг неверен, сообщите нам в Discord или на GitHub Polestar и назовите шаг.\n{zone:2548} лежат за морем от края {zone:1446}: гоблинский корабль ходит из места {area:977}, к северо-востоку от места {area:976}, до места {area:16727}. Летите сюда: {area:484} ({zone:1441}), и идите на юго-восток через {area:439} к месту {area:976}. (Если у вас уже открыт {area:340} ({area:3}), можно пройти и через {area:16685}.)",

	-- Step 4: Gadgetzan
	-- {area:976} Gadgetzan
	["Learn {area:976}'s flight path: it saves the ride next time."] = "Откройте маршрут полета ({area:976}): в следующий раз не придется ехать.",

	-- Step 5: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "Корабль: {area:16727}",
	-- {area:977} Steamwheedle Port · {area:976} Gadgetzan · {area:16727} Powderfuse Port
	["{area:977} is on the coast north-east of {area:976}: wait on the pier for the goblin boat to {area:16727}."] = "{area:977} – на побережье к северо-востоку от места {area:976}: ждите на пристани гоблинский корабль до места {area:16727}.",

	-- Step 6: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark
	["New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{npc:255897} keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort."] = "Новое в Forever: если шаг неверен, сообщите нам в Discord или на GitHub Polestar и назовите шаг.\n{npc:255897} держит лавку в западном конце доков. Остальные поручения порта – позже в этом гайде: этот ящик отправляется в крепость Орды.",
	-- {quest:95062} Frazzlespark's Crate · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95062}: for {npc:256418} in {area:16743}"] = "{quest:95062}: для NPC {npc:256418} ({area:16743})",

	-- Step 7: Sleebo Fizzlespout's workshop
	-- {npc:263367} Sleebo Fizzlespout
	["{npc:263367}'s workshop"] = "Мастерская: {npc:263367}",
	-- {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["West up the road from the port: {npc:263367} has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "На запад по дороге от порта: мастерская NPC {npc:263367} на холме. Газовые выходы – на болоте к юго-западу от нее, во время первой охоты для NPC {npc:258031}.",

	-- Step 8: Rog'mar
	-- {area:16743} Rog'mar · {npc:258031} Neza Bloodsnout · {npc:256657} Kreza Darkthorn · {npc:256418} Krom'rosh · {npc:255993} Grakna · {npc:256675} Innkeeper Toka · {npc:263190} Tan'jani
	["West to {area:16743}, the Horde's fort in the middle of the zone. {npc:258031} stands on its east side, {npc:256657} and {npc:256418} in the middle with {npc:255993}, the wind rider master; {npc:256675} and {npc:263190} on the west side."] = "На запад: {area:16743}, крепость Орды в центре зоны. {npc:258031} стоит на ее восточной стороне, {npc:256657} и {npc:256418} – в центре рядом с NPC {npc:255993}, распорядителем полетов; {npc:256675} и {npc:263190} – на западной стороне.",
	-- {npc:256418} Krom'rosh · {object:3202} Grom'gol
	["{npc:256418}: Aggro'gosh's report from {object:3202}, if you carry it"] = "{npc:256418}: донесение Аггро'гоша из {object:3202}, если оно у вас есть",
	-- {npc:255993} Grakna
	["{npc:255993}, in the middle of the fort"] = "{npc:255993}, в центре крепости",

	-- Step 9: Krom'rosh
	-- {npc:256418} Krom'rosh
	["Frazzlespark's crate from the port goes to {npc:256418}, in the middle of the fort."] = "Ящик Фраззлспарка из порта – для NPC {npc:256418}, в центре крепости.",

	-- Step 10: Sleebo Fizzlespout's workshop
	-- {area:16727} Powderfuse Port · {npc:263367} Sleebo Fizzlespout · {npc:258031} Neza Bloodsnout
	["East of Rog'mar, on the hill above the road to {area:16727}: {npc:263367} has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for {npc:258031}."] = "К востоку от Рог'мара, на холме над дорогой к месту {area:16727}: там мастерская NPC {npc:263367}. Газовые выходы – на болоте к юго-западу от нее, во время первой охоты для NPC {npc:258031}.",

	-- Step 11: The plains and the marsh
	["The plains and the marsh"] = "Равнины и болото",
	-- {area:16729} Terral's Watch · {quest:96103} A Feast for Buzzards
	-- plural, as words: Low Plains Buzzards = {npc:263343} Low Plains Buzzard
	["South-east of Rog'mar the plains run down to {area:16729}. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts {quest:96103}), and the marsh vents are just past it."] = "К юго-востоку от Рог'мара равнины спускаются к месту {area:16729}. Низинные канюки кружат повсюду; в траве лежит обглоданная туша (ее череп начинает задание «{quest:96103}»), а болотные выходы газа – сразу за ней.",

	-- Step 12: Sleebo Fizzlespout
	-- {npc:263367} Sleebo Fizzlespout
	["North-east to the workshop. {npc:263367}'s stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten."] = "На северо-восток к мастерской. Нагрузочное испытание NPC {npc:263367} – бой с его G45-B4G рядом с мастерской: сдайте задание после победы.",
	["the stress test: beat G45-B4G beside the workshop"] = "испытание под нагрузкой: победите G45-B4G у мастерской",

	-- Step 13: Neza Bloodsnout
	-- {area:16743} Rog'mar
	["West back to {area:16743}'s east side."] = "Возвращайтесь на запад, к восточной части места {area:16743}.",

	-- Step 14: The vipers and the tallstriders
	["The vipers and the tallstriders"] = "Гадюки и долгоноги",
	-- {npc:257079} Cavalry Scout Alturin · {area:16729} Terral's Watch · {area:16725} Wheeler's Grange
	-- plural, as words: Glade Vipers = {npc:263307} Glade Viper · Roving Tallstriders = {npc:263348} Roving Tallstrider
	["The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. {npc:257079}, an Alliance elite (level 45), rides the road from {area:16729} to {area:16725} along the grass's south-west edge: keep clear of him."] = "Прогалинные гадюки прячутся в высокой траве к юго-востоку от городка; рядом пасутся бродячие долгоноги. {npc:257079}, элитный враг Альянса (45-й уровень), ездит по дороге от места {area:16729} до места {area:16725} вдоль юго-западного края травы: держитесь от него подальше.",

	-- Step 16: King of the Wild Plains
	-- {npc:263315} Ombassa · {area:16743} Rog'mar
	["{npc:263315}, an elite lion (level 41), prowls the plains south of {area:16743}, where the lions are: grouping up is advised."] = "{npc:263315}, элитный лев (41-й уровень), бродит по равнинам к югу от места {area:16743}, где водятся львы: рекомендуется собрать группу.",

	-- Step 17: The lions
	["The lions"] = "Львы",
	-- {area:16743} Rog'mar · {npc:263315} Ombassa · {npc:263380} Ghostmaw · {npc:257079} Cavalry Scout Alturin
	["The Wildplains lions roam the plains south-east of {area:16743}. Stay along this eastern loop away from {npc:263315} (41, elite) around 59.6,53.2, {npc:263380} along the river, and {npc:257079} to the north-west."] = "",

	-- Step 20: Neza Bloodsnout's elites
	-- {npc:258031} Neza Bloodsnout
	["{npc:258031}'s elites"] = "Элита: {npc:258031}",

	-- Step 21: Snargl's Snout
	-- {npc:255906} Snargl · {area:16737} Bristle Hills
	["{npc:255906} is an elite gnoll (level 40) who roams the south-western camps of the {area:16737}: grouping up is advised."] = "{npc:255906} – элитный гнолл (40 уровня), бродящий по юго-западным лагерям (местность {area:16737}): рекомендуется собрать группу.",

	-- Step 23: Turner's Logging Camp
	-- {npc:263380} Ghostmaw
	-- plural, as words: Wood Bundles = {item:271629} Wood Bundle · Peasant Woodpiles = {object:645516} Peasant Woodpile · Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. {npc:263380}, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass."] = "На юго-запад через реку, к лесозаготовкам Альянса. Топоры – у лесорубов. Собирайте вязанки дров из крестьянских поленниц вокруг лагеря и делайте из них самодельные копья. {npc:263380}, элита (42-й уровень), бродит у реки возле лагеря: если он пойдет к вам, отступите и пропустите его.",
	-- {item:271629} Wood Bundle
	-- plural, as words: Peasant Woodpiles = {object:645516} Peasant Woodpile
	["{item:271629}, from the Peasant Woodpiles"] = "{item:271629}: из крестьянских поленниц",
	-- {item:271629} Wood Bundle
	-- plural, as words: Makeshift Stickin' Spears = {item:271630} Makeshift Stickin' Spear
	["{item:271629}: fletch it into Makeshift Stickin' Spears"] = "{item:271629}: сделайте из нее самодельные копья",

	-- Step 24: The Bristle Hills
	-- {area:16737} Bristle Hills
	["The {area:16737}"] = "{area:16737}",
	-- {area:16737} Bristle Hills · {npc:255906} Snargl
	["West into the {area:16737}: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps.\nCareful: {npc:255906}, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him."] = "На запад, в место {area:16737}: гноллы Красногорья стоят лагерями по склонам, у них – украденная руда. Продвигайтесь через их лагеря на юго-запад.\nОсторожно: {npc:255906}, элитный гнолл (40-й уровень), бродит по юго-западным лагерям: уводите гноллов подальше от него.",

	-- Step 26: Meadowsbrook
	-- {area:16735} Meadowsbrook · {area:16744} Southern Watch · {npc:263380} Ghostmaw
	["East to {area:16735}, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. {area:16744}, the Alliance outpost on the road, has guards: pass south of it.\nCareful: {npc:263380}, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank."] = "На восток, в место {area:16735}, ферму Альянса у реки: батраки работают в полях, мешки с кормом лежат у амбаров. В месте {area:16744}, заставе Альянса на дороге, есть стража: обойдите ее с юга.\nОсторожно: {npc:263380}, элита (42-й уровень), охотится вдоль реки у фермы: следите за берегом.",

	-- Step 27: Rog'mar
	-- {area:16743} Rog'mar · {npc:263190} Tan'jani · {npc:256418} Krom'rosh · {npc:256655} Gorg · {npc:256657} Kreza Darkthorn · {npc:258031} Neza Bloodsnout
	["Back to {area:16743}, where your Hearthstone is set: {npc:263190} on the fort's west side first, then {npc:256418}, {npc:256655} by the cook fire, {npc:256657} and {npc:258031} on your way east through the fort."] = "Вернитесь в место {area:16743}, где привязан ваш Камень возвращения: сначала {npc:263190} в западной части форта, затем {npc:256418}, {npc:256655} у костра, {npc:256657} и {npc:258031} по пути на восток через форт.",
	-- {npc:263190} Tan'jani · {quest:95033} On the Other Side · {npc:8115} Witch Doctor Uzer'i · {area:1099} Camp Mojache · {zone:1444} Feralas
	-- was: ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033}, для NPC {npc:8115} ({area:1099}) в гайде по зоне {zone:1444}"
	["{npc:263190}: {quest:95033} (min level 40), for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "",
	-- {npc:256655} Gorg
	["{npc:256655}, by the cook fire"] = "{npc:256655}, у костра",
	-- {quest:93976} The Goblin Trader · {npc:255897} Friz Frazzlespark · {area:16727} Powderfuse Port
	["{quest:93976}: for {npc:255897} in {area:16727}, keep it"] = "{quest:93976}: для NPC {npc:255897} ({area:16727}), сохраните",

	-- Step 29: WANTED: Ghostmaw
	-- {npc:263380} Ghostmaw · {area:16743} Rog'mar
	["{npc:263380} is an elite (level 42) who hunts along the river south-west of {area:16743}, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort."] = "{npc:263380} – элита (42-й уровень), охотится вдоль реки к юго-западу от места {area:16743}, у лагеря Фархольда, куда вы идете дальше: рекомендуется собрать группу. Плакат висит в центре форта.",
	-- {object:645164} WANTED! (no name in this language: may be words)
	["the {object:645164} poster"] = "плакат «{object:645164}»",

	-- Step 30: The training grounds
	["The training grounds"] = "Тренировочная площадка",
	-- {npc:256655} Gorg · {item:265066} Hearty Stew · {npc:263380} Ghostmaw
	-- plural, as words: Rog'mar Trainees = {npc:256749} Rog'mar Trainee
	["North of the fort the Rog'mar Trainees drill: use {npc:256655}'s {item:265066} on them.\nCareful: {npc:263380}, an elite (level 42), can come up from the river south of the fort: let him pass."] = "К северу от форта тренируются новобранцы Рог'мара: используйте на них {item:265066} ({npc:256655}).\nОсторожно: {npc:263380}, элита (42-й уровень), может выйти с реки к югу от форта: пропустите его.",

	-- Step 32: The river and the Farholde camp
	["The river and the Farholde camp"] = "Река и лагерь Фархольда",
	-- {npc:263190} Tan'jani · {npc:257079} Cavalry Scout Alturin · {npc:263380} Ghostmaw
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with {npc:263190}'s spears. The Alliance trains its scouts and priests at a camp on the far bank. {npc:257079}, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it.\nCareful: {npc:263380}, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass."] = "К юго-западу от Рог'мара река течет между фермами: пронзайте пресноводных кроколисков копьями ({npc:263190}). Альянс обучает разведчиков и жрецов в лагере на дальнем берегу. {npc:257079}, элита Альянса, разъезжает по дороге чуть восточнее лагеря: выманивайте разведчиков и жрецов подальше от него.\nОсторожно: {npc:263380}, элита (42-й уровень), охотится вдоль этой реки: если он идет к вам, отойдите и пропустите его.",
	-- {npc:263190} Tan'jani
	-- plural, as words: Freshwater Crocolisks = {npc:259046} Freshwater Crocolisk
	["{npc:263190}'s spears, on the Freshwater Crocolisks in the river"] = "",

	-- Step 36: Tran'gul
	-- {npc:256710} Tran'gul · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["{npc:256710} stands beside {npc:256418} in the middle of {area:16743}: now that the Farholde camp has had its lesson, he has work in {area:16723}."] = "{npc:256710} стоит рядом с NPC {npc:256418} в центре места {area:16743}: теперь, когда лагерь Фархольда проучен, у него есть работа здесь: {area:16723}.",

	-- Step 37: Fuzzle
	-- {area:16723} Sunnyglade · {npc:259158} Fuzzle
	["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, waits in a cage at the arrow."] = "",
	-- {quest:94961} Biting the Hand · {npc:259158} Fuzzle
	["{quest:94961}, {npc:259158} in his cage"] = "",

	-- Step 38: Sunnyglade
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade
	["The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them.\nCareful: {npc:256899}, an elite ogre (level 41), walks the western streets of {area:16723}, around 44-47,47-52. Pull the cultists out towards you and let him pass."] = "Культисты заполонили улицы и поля; послания несут темные заклинатели в северной части городка. Кости пальцев падают со всех.\nОсторожно: {npc:256899}, элитный огр (41-й уровень), бродит по западным улицам места {area:16723}, около 44-47,47-52. Выманивайте культистов к себе и пропускайте его.",

	-- Step 39: Fuzzle
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["{npc:259158} wants out of {area:16723}: lead him west to his treasure at the edge of town and keep the cultists off him."] = "{npc:259158} хочет выбраться из города {area:16723}: отведите его на запад к его сокровищу на окраине и не подпускайте к нему культистов.",
	-- {npc:259158} Fuzzle
	["{npc:259158} in his cage"] = "",
	-- {npc:259158} Fuzzle · {area:16723} Sunnyglade
	["lead {npc:259158} out of {area:16723} to his treasure, west of the town"] = "выведите {npc:259158} из города {area:16723} к его сокровищу к западу от города",

	-- Step 40: Tran'gul
	-- {area:16743} Rog'mar
	["East back to {area:16743}."] = "Возвращайтесь на восток: {area:16743}.",
	-- {quest:94727} Digging for Answers · {npc:260931} Clubtoe · {area:16723} Sunnyglade
	["{quest:94727}: for {npc:260931} in {area:16723}"] = "{quest:94727}: для NPC {npc:260931} ({area:16723})",

	-- Step 41: Clubtoe
	-- {area:16723} Sunnyglade · {npc:260931} Clubtoe · {npc:256710} Tran'gul
	["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Снова на запад: {area:16723}. {npc:260931}, сумеречный рудокоп, который хочет уйти, ждет в пещере под восточной окраиной городка, этажом ниже улицы. Переубедите его, затем сдайте задание ({npc:256710}); один из пропавших огров стоит в нескольких шагах к западу.",
	-- {npc:260931} Clubtoe
	["talk {npc:260931} round"] = "переубедить: {npc:260931}",
	-- {npc:261208} Twilight Brute
	["{npc:261208}, a few steps west"] = "{npc:261208}, в нескольких шагах к западу",

	-- Step 42: The ritual grounds
	["The ritual grounds"] = "Ритуальная площадка",
	-- {area:16723} Sunnyglade · {npc:256899} Chogg'Zac
	["The ritualists and their empowered brutes gather at the ritual circles in the middle of {area:16723}: wreck five of the circles.\nCareful: {npc:256899}, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull."] = "Ритуалисты и их усиленные громилы собираются у ритуальных кругов в центре места {area:16723}: разрушьте пять кругов.\nОсторожно: {npc:256899}, элитный огр (41-й уровень), заходит сюда с западных улиц: высматривайте его перед каждым пуллом.",
	-- plural, as words: Twilight Ritual Circles = {npc:262006} Twilight Ritual Circle
	["destroy 5 Twilight Ritual Circles"] = "разрушить 5 ритуальных кругов Сумеречного Молота",

	-- Step 43: Armory of Sunnyglade
	-- {area:16723} Sunnyglade · {item:278868} Tremayne Family Blacksmithing Techniques · {npc:5819} Mirelle Tremayne · {zone:1458} Undercity
	["Just west of the ritual circles in {area:16723}'s forge: recover the {item:278868} for {npc:5819} in {zone:1458}."] = "",

	-- Step 45: Twilight No More!
	-- {npc:256899} Chogg'Zac · {area:16723} Sunnyglade · {npc:260931} Clubtoe · {quest:95420} Land of Giants · {npc:255829} Clugfist · {quest:94668} Bloodmaster's Ring · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised. {npc:260931} wants both his heads, and the rest of the zone's ogre story waits on them: {quest:95420}, {npc:255829}'s quests and the {quest:94668} in {area:16726}, then {npc:258570}'s camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out."] = "",

	-- Step 46: Chogg'Zac
	["Clear the cultists around him first and come in with full health and mana."] = "",

	-- Step 47: Clubtoe
	-- {quest:95418} Spread the Word · {npc:256710} Tran'gul · {area:16743} Rog'mar
	["{quest:95418}: for {npc:256710} in {area:16743}"] = "{quest:95418}: для NPC {npc:256710} ({area:16743})",

	-- Step 48: Gelinda Coppergleam
	-- {area:16723} Sunnyglade · {npc:262399} Gelinda Coppergleam
	["South-west from {area:16723} into the Cinderscale dragonkin's hollow: {npc:262399}, a prospector who deals with both sides, camps by its mouth."] = "",

	-- Step 49: The Cinderscale hollow
	["The Cinderscale hollow"] = "Лощина Угольной Чешуи",
	-- {item:271611} Cubic Draconia
	["The whelps nest all over the hollow; the warriors guard its back, by the {item:271611}. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group."] = "Дракончики гнездятся по всей лощине; воины охраняют ее дальнюю часть, у предмета {item:271611}. Воины 41-42-го уровня: выманивайте их по одному. Здесь может быть и Скальдарон, редкий элитный дракон: не трогайте его без группы.",

	-- Step 51: Tran'gul
	-- {area:16743} Rog'mar · {npc:260931} Clubtoe · {npc:256710} Tran'gul · {npc:255829} Clugfist
	["East back to {area:16743}: {npc:260931}'s word goes to {npc:256710}, and {npc:256710}'s to {npc:255829}, the ogres' chieftain."] = "На восток обратно в {area:16743}: весть от NPC {npc:260931} передайте NPC {npc:256710}, а весть от NPC {npc:256710} – вождю огров ({npc:255829}).",
	-- {quest:95420} Land of Giants · {npc:255829} Clugfist · {area:16726} Bolder'ok
	["{quest:95420}: for {npc:255829} in {area:16726}"] = "{quest:95420}: для NPC {npc:255829} ({area:16726})",

	-- Step 52: WANTED: Scoutmaster Vargas
	-- {npc:260211} Scoutmaster Vargas · {npc:256728} Na'zok · {npc:258031} Neza Bloodsnout
	["{npc:260211} is an elite (level 42) at the Alliance scouts' camp in the hills south-east of {npc:256728}, where you go next: grouping up is advised. The poster hangs in the middle of the fort; {npc:258031} takes the eye, later in this guide."] = "{npc:260211} – элита (42-й уровень) в лагере разведчиков Альянса на холмах к юго-востоку от NPC {npc:256728}, куда вы идете дальше: советуем собрать группу. Объявление висит в центре форта; глаз примет {npc:258031} – позже в этом гайде.",
	["the Wanted poster"] = "",

	-- Step 53: Na'zok's camp
	-- {npc:256728} Na'zok
	["{npc:256728}'s camp"] = "Лагерь NPC {npc:256728}",
	-- {area:16743} Rog'mar · {npc:256728} Na'zok
	["North-east from {area:16743} up into the hills: {npc:256728} watches the Paletusk boars from his camp."] = "На северо-восток от места {area:16743}, вверх в холмы: {npc:256728} наблюдает из своего лагеря за кабанами-бледноклыками.",

	-- Step 54: Bolder'ok
	-- {area:16726} Bolder'ok · {npc:255829} Clugfist
	["North-west to {area:16726}, the ogres' town. {npc:255829}, its chieftain, sits on the hill. The ogres are friendly while you leave them alone."] = "На северо-запад, в {area:16726} – город огров. Их вождь, {npc:255829}, сидит на холме. Огры дружелюбны, пока вы их не трогаете.",

	-- Step 55: The Twilight ogres' camp
	["The Twilight ogres' camp"] = "Лагерь огров Сумеречного Молота",
	-- {npc:256728} Na'zok · {npc:260973} Klunk · {item:269257} Skullbasher · {npc:260211} Scoutmaster Vargas
	-- plural, as words: Twilight Maulers = {npc:260968} Twilight Mauler · Farholde Ambushers = {npc:260023} Farholde Ambusher
	["The Twilight Maulers and Firecallers camp on the ridge east of {npc:256728}. {npc:260973}, who carries the {item:269257}, stands among them. Just south of the ogres, {npc:260211} (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him."] = "Громилы и призыватели огня из клана Сумеречного Молота стоят лагерем на гребне к востоку от NPC {npc:256728}. Среди них стоит {npc:260973} – у него {item:269257}. Чуть южнее огров лагерь разведчиков удерживают {npc:260211} (элита Альянса, 42-й уровень) и его засадники из Фархольда: держитесь севернее лагеря, если только не пришли за ним с группой.",
	-- {item:269257} Skullbasher · {npc:260973} Klunk
	["{item:269257}, from {npc:260973}"] = "{item:269257} – добыча: {npc:260973}",

	-- Step 57: The paletusks
	["The paletusks"] = "Бледноклыки",
	-- {npc:256728} Na'zok
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Mature Paletusks = {npc:255851} Mature Paletusk
	["South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with {npc:256728}'s staff to send them home; the Mature Paletusks around the hills drop the boar meat."] = "На юг вниз с холмов, в обход лагеря разведчиков Альянса с запада: коснитесь посохом ({npc:256728}) молодых бледноклыков, чтобы отправить их домой; взрослые бледноклыки на холмах дают кабанину.",
	-- {item:268521} Swineherd's Staff
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk
	["{item:268521}, on the Young Paletusks"] = "{item:268521} – на молодых бледноклыках",
	-- {item:769} Chunk of Boar Meat
	-- plural, as words: Mature Paletusks = {npc:255851} Mature Paletusk
	["{item:769}, from the Mature Paletusks"] = "{item:769} – со взрослых бледноклыков",

	-- Step 59: Jom-jom's Escape
	-- {npc:258048} Jom-jom · {npc:256728} Na'zok · {area:16726} Bolder'ok
	["{npc:258048} waits at the back of the cave by the Twilight ogres' camp north-east of {npc:256728}: go all the way in to find him, then take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "",
	-- {npc:258048} Jom-jom
	["{npc:258048}, in the cave"] = "",
	-- {npc:258048} Jom-jom · {area:16726} Bolder'ok
	["help {npc:258048} reach {area:16726}"] = "Помогите NPC {npc:258048} добраться сюда: {area:16726}",

	-- Step 60: Bolder'ok
	-- {npc:255829} Clugfist · {npc:257062} Jezap Jinglesprocket · {quest:94668} Bloodmaster's Ring
	["Back to {npc:255829} on his hill. {npc:257062} runs the {quest:94668} just below it."] = "Назад к NPC {npc:255829} на холм. Чуть ниже {npc:257062} заправляет заданием {quest:94668}.",

	-- Step 61: Clugfist
	-- {quest:95428} Clugfist's Decree · {npc:256418} Krom'rosh · {area:16743} Rog'mar
	["{quest:95428}: for {npc:256418} in {area:16743}, later in this guide"] = "{quest:95428}: для NPC {npc:256418} ({area:16743}), далее в этом гайде",
	-- {quest:94669} Pay to Play
	["{quest:94669}: the Ring's bouts, one-on-one fights with elites (41-45); a deposit first"] = "{quest:94669}: бои Круга, поединки с элитой (41-45); сначала взнос",

	-- Step 62: The Bloodmaster's Ring: Buzzbeak
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Buzzbeak"] = "{quest:94670}: Жужжеклюв",
	-- {npc:255829} Clugfist · {npc:258626} Mog'thar · {npc:257059} Chub'chob · {npc:257062} Jezap Jinglesprocket
	["Each bout is a fight in the ring below {npc:255829}'s hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), {npc:258626} (43), Snufflesnout (44) and {npc:257059} (45). Come in rested, with full health and mana; if a bout goes wrong, {npc:257062} offers it again."] = "Каждый бой – схватка с элитой на арене под холмом ({npc:255829}): Жужжеклюв (41), Кронк и Костеглод (42), {npc:258626} (43), Нюхорыл (44) и {npc:257059} (45). Приходите отдохнувшими, с полным здоровьем и маной; если бой не удался, {npc:257062} предложит его снова.",
	-- {quest:94670} Bloodmaster's Ring
	["{quest:94670}: Buzzbeak"] = "{quest:94670}: Жужжеклюв",
	["beat Buzzbeak"] = "Победите Жужжеклюва",

	-- Step 63: The Bloodmaster's Ring: Kronk and Bonegnaw
	-- {quest:94670} Bloodmaster's Ring
	["The {quest:94670}: Kronk and Bonegnaw"] = "{quest:94670}: Кронк и Костеглод",
	["Kronk"] = "Кронк",
	["Bonegnaw"] = "Костеглод",

	-- Step 64: The Bloodmaster's Ring: Mog'thar
	-- {quest:94962} Bloodmaster's Ring · {npc:258626} Mog'thar
	["The {quest:94962}: {npc:258626}"] = "{quest:94962}: {npc:258626}",
	-- {npc:258626} Mog'thar · {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:258626} is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; {npc:257058}'s and {npc:263440}'s errands and the last two bouts come after him."] = "",

	-- Step 65: Gobam and Hamur
	-- {npc:257058} Gobam · {npc:263440} Hamur
	["{npc:257058} and {npc:263440}"] = "",
	-- {npc:258626} Mog'thar · {npc:257062} Jezap Jinglesprocket · {npc:257058} Gobam · {npc:263440} Hamur · {area:16727} Powderfuse Port · {item:265806} Riverweed · {area:16743} Rog'mar · {area:16726} Bolder'ok
	["With {npc:258626} beaten, {npc:257062} sends you to {npc:257058}, who keeps the Ring's beasts a few steps north-east of the ring; {npc:263440}, just south of the ring, wants good rock. {npc:257058}'s boar treat needs Sweetberries from the pirates' slopes north of {area:16727} and {item:265806} from the river between {area:16743} and {area:16726}: this guide gathers both and brings you back here after the port, for the Ring's last two bouts."] = "",

	-- Step 66: The rock piles
	["The rock piles"] = "",
	-- {area:16726} Bolder'ok · {npc:263440} Hamur
	["South-east from {area:16726} on the way down to the port: {npc:263440}'s rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp."] = "",

	-- Step 67: Powderfuse Port
	-- {area:16727} Powderfuse Port · {npc:255897} Friz Frazzlespark · {npc:259962} Fimbo Greasemitz
	-- was: ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "На юго-восток, вниз с холмов, к {area:16727} — гоблинской гавани на побережье. {npc:255897} держит лавку в западном конце доков, {npc:259962} готовит у таверны, а {npc:259961} работает на северном причале."
	["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks. {npc:259962} cooks by the inn."] = "",
	-- {object:628948} WANTED! (no name in this language: may be words) · {npc:260235} Trapclaw
	["The {object:628948} poster by the inn: {npc:260235}"] = "Плакат «{object:628948}» у таверны: {npc:260235}",

	-- Step 68: WANTED: Old Rot-Chum
	-- {npc:257001} Old Rot-Chum
	["{npc:257001} is an elite (level 42) on the south shore: grouping up is advised."] = "{npc:257001} — элита (42-й уровень) на южном берегу: лучше собрать группу.",
	-- {object:628948} WANTED! (no name in this language: may be words)
	["The {object:628948} poster by the inn"] = "Плакат «{object:628948}» у таверны",

	-- Step 69: The north pier
	["The north pier"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Find {npc:259961} on the north pier."] = "",

	-- Step 70: Wharfmaster Whizzbuzz
	-- {npc:259961} Wharfmaster Whizzbuzz · {item:277974} Twice Reordered Package
	["{npc:259961} on the north pier takes Lozgil's {item:277974}."] = "{npc:259961} на северном причале примет посылку Лозгила: {item:277974}.",

	-- Step 71: The murlocs, south-west
	["The murlocs, south-west"] = "Мурлоки на юго-западе",
	-- {npc:257001} Old Rot-Chum · {quest:95260} Terrors From the Deep · {npc:260231} Argo Brinewhistle
	["South-west along the shore from the port: the saltwater murlocs camp along this northern stretch of the beach — stay along this loop clear of {npc:257001} (42, elite) patrolling south-east around 77,73. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "",

	-- Step 72: The sand crawlers, south-west
	["The sand crawlers, south-west"] = "",
	-- {npc:257001} Old Rot-Chum · {npc:257861} Admiral Lamora
	["Work the sand crawlers along this stretch of the south-west beach before heading back to port — clear of {npc:257001} to the south and {npc:257861} north of the docks."] = "",

	-- Step 74: Back through the port
	["Back through the port"] = "Обратно через порт",
	-- {npc:259962} Fimbo Greasemitz
	["Back north along the shore: hand in the murlocs, the hide, and {npc:259962}'s Taste of the Sea on the docks on your way north."] = "",
	-- {quest:95261} It Takes Guts
	["{quest:95261}: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates"] = "{quest:95261}: внутренности зверей собираются по пути; грибы растут на гребне к западу от пиратов",

	-- Step 75: Beast Entrails as you go
	-- {item:268632} Beast Entrails
	["{item:268632} as you go"] = "{item:268632} по пути",
	-- {zone:2548} Riverglades · {item:268632} Beast Entrails · {npc:260231} Argo Brinewhistle · {npc:257001} Old Rot-Chum · {npc:263380} Ghostmaw
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: work the Young Paletusks and Plains Prowlers along the ridge west of the pirates (72.4,39.9 to 73.0,41.0).\nCareful: {npc:257001} (elite, 42) wanders the south shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "",

	-- Step 76: Trapclaw
	-- {npc:260235} Trapclaw · {npc:259758} Gul'gash
	["East of the docks among the shore rocks: {npc:260235}, a big crab, scuttles along the outer rocks away from the town guards. {npc:259758}, a rare elite of level 49, roams the coast from the docks north to the pirates' camp: if you see him, keep well away."] = "",

	-- Step 77: The Eastsea pirates
	["The Eastsea pirates"] = "Пираты Восточного моря",
	-- {npc:259758} Gul'gash
	["North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. {npc:259758} walks the camp too: keep an eye out for him."] = "На северо-восток вдоль побережья к лагерю пиратов на утесах. Контрабандный товар носят флибустьеры и мушкетеры. По лагерю также бродит {npc:259758}: следите за ним.",

	-- Step 78: Powderfuse Port
	-- {npc:259961} Wharfmaster Whizzbuzz · {zone:1446} Tanaris · {area:16727} Powderfuse Port
	["Back to the port, from the north pier west through the docks. Leave {npc:259961}'s level 44-45 pirate follow-ups for when the {zone:1446} boat brings you back to {area:16727} later."] = "",
	-- {quest:95293} Smuggler's Special · {npc:260390} Captain Bentcoin
	["{quest:95293}: for {npc:260390} at the pirates' camp"] = "{quest:95293}: для NPC {npc:260390} в лагере пиратов",

	-- Step 80: Sweetberries
	["Sweetberries"] = "",
	-- {npc:257058} Gobam · {item:265808} Sweetberry
	["North along the coast toward the pirates' camp: {npc:257058}'s {item:265808} bushes grow on the slopes west of the camp."] = "",

	-- Step 81: Captain Bentcoin
	-- {npc:260390} Captain Bentcoin · {npc:260391} Captain Haynes · {npc:259758} Gul'gash
	-- was: ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "На восток вдоль утесов к дальнему краю лагеря пиратов: {npc:260390} ждет у воды, рядом – {npc:260391}."
	["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 82: Rotflesh Mushrooms
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom
	["Rotflesh Mushrooms"] = "Гнилогрибы",
	-- plural, as words: Rotflesh Mushrooms = {item:268664} Rotflesh Mushroom · Mature Paletusks = {npc:255851} Mature Paletusk
	-- was: ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "На запад от северного корабля, вверх по гребню: гнилогрибы растут среди камней, рядом с лагерем огров из Сумеречного Молота. Взрослые бледноклыки на гребне тоже дают внутренности."
	["West from the pirates' camp, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "",

	-- Step 83: Finish the Beast Entrails
	-- {item:268632} Beast Entrails
	["Finish the {item:268632}"] = "Добудьте все {item:268632}",
	-- {item:268632} Beast Entrails · {npc:259758} Gul'gash
	-- plural, as words: Young Paletusks = {npc:258331} Young Paletusk · Plains Prowlers = {npc:268831} Plains Prowler
	["Work the Young Paletusks and Plains Prowlers on this ridge south-east of the mushroom camp to finish {item:268632} safely away from the port bruisers and {npc:259758}."] = "",

	-- Step 84: Powderfuse Port
	-- {npc:255897} Friz Frazzlespark · {area:35} Booty Bay · {area:977} Steamwheedle Port · {npc:260231} Argo Brinewhistle
	["Down to the port: {npc:255897} has two errands for {area:35} and {area:977}, and {npc:260231} wants the sea monster off the southern shallows."] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95295} I Know a Guy · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95295}, for {npc:3945} in {area:35} in the next guide"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95296} Shipping and Handling · {npc:260405} Wharfmaster Steamfizzle · {area:977} Steamwheedle Port
	-- was: ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296}, для персонажа {npc:260405} ({area:977}) в гайде «{zone:1444} и {zone:1446}»"
	["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the next guide"] = "",
	-- {quest:95267} The Monster Surfaces · {npc:260244} Monstrous Threshadon
	["{quest:95267}: summon the {npc:260244} (level 42) in the western shallows south-west of the port"] = "",

	-- Step 85: The Monster Surfaces
	-- {npc:260244} Monstrous Threshadon · {npc:257001} Old Rot-Chum
	["The {npc:260244} (level 42) surfaces in the western shallows south-west of the port, well clear of {npc:257001} along the eastern shore."] = "",
	-- {item:268633} Sea Monster's Head
	["{item:268633}, where the Threshadon surfaces when you call him"] = "{item:268633}, там, где всплывает трешадон, когда вы его зовете",

	-- Step 87: The river: Riverweed
	-- {item:265806} Riverweed
	["The river: {item:265806}"] = "",
	-- {area:16726} Bolder'ok · {npc:257058} Gobam · {item:265806} Riverweed · {area:16743} Rog'mar
	["From the port, ride north-west to the river and follow it upstream towards {area:16726}: {npc:257058}'s {item:265806} grows along its banks between {area:16743} and {area:16726}."] = "",

	-- Step 89: Gobam
	-- {area:16726} Bolder'ok · {npc:263440} Hamur · {npc:257058} Gobam · {npc:257062} Jezap Jinglesprocket
	["North up the river to {area:16726}: {npc:263440} just south of the ring, {npc:257058} north-east of it, then {npc:257062}."] = "",

	-- Step 90: The Bloodmaster's Ring: Snufflesnout
	-- {quest:94965} Bloodmaster's Ring
	["The {quest:94965}: Snufflesnout"] = "",
	["Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "",
	["Snufflesnout (44)"] = "Нюхорыл (44)",

	-- Step 91: The Bloodmaster's Ring: Chub'chob
	-- {quest:94965} Bloodmaster's Ring · {npc:257059} Chub'chob
	["The {quest:94965}: {npc:257059}"] = "",
	-- {npc:257059} Chub'chob
	["{npc:257059} (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana."] = "",
	-- {npc:255829} Clugfist
	["{npc:255829}, on the hill"] = "{npc:255829}, на холме",

	-- Step 92: Rog'mar
	-- {area:16743} Rog'mar · {area:16726} Bolder'ok · {npc:256418} Krom'rosh · {npc:255829} Clugfist · {npc:258570} Da'grosh
	-- was: ["Back to {area:16743} from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Из порта обратно в {area:16743}, где привязан ваш Камень возвращения. {npc:256418} в центре форта: по слову персонажа {npc:255829} он отправит вас искать персонажа {npc:258570}, своего воина на западе."
	["Back to {area:16743}: from {area:16726} south-west down the river, or from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "",
	-- {quest:94744} The Wayward Warrior · {npc:258570} Da'grosh · {area:16723} Sunnyglade
	["{quest:94744}: for {npc:258570}, west of {area:16723}"] = "{quest:94744}: для персонажа {npc:258570}, к западу от {area:16723}",

	-- Step 94: Fly to Kargath
	-- {npc:258570} Da'grosh · {npc:256899} Chogg'Zac · {zone:2548} Riverglades · {area:16743} Rog'mar · {npc:255993} Grakna · {area:340} Kargath · {area:3} Badlands
	["The rest of this guide is {npc:258570}'s camp in the west, which waits on {npc:256899}: without him the {zone:2548} end here. Back to {area:16743} from the port, where your Hearthstone is set: {npc:255993}, the wind rider master in the middle of the fort, flies to {area:340} in the {area:3}, where the next guide starts."] = "",

	-- Step 95: Da'grosh
	-- {area:16743} Rog'mar · {area:16723} Sunnyglade · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {npc:256418} Krom'rosh
	["West from {area:16743} through {area:16723} and on up the valley towards {area:16685}: {npc:258570}, {npc:256418}'s wayward warrior, keeps a camp in the hills below the Twilight cult's fortress."] = "На запад из {area:16743} через {area:16723} и дальше вверх по долине к {area:16685}: {npc:258570}, своенравный воин персонажа {npc:256418}, разбил лагерь в холмах под крепостью культа Сумеречного Молота.",

	-- Step 96: Crag'rog
	-- {npc:260993} Crag'rog · {area:16726} Bolder'ok · {npc:258570} Da'grosh
	["{npc:260993}, a {area:16726} ogre, hides in the cave west of {npc:258570}'s camp."] = "{npc:260993}, огр из племени {area:16726}, прячется в пещере к западу от лагеря NPC {npc:258570}.",

	-- Step 97: The Twilight camps
	["The Twilight camps"] = "Лагеря Сумеречного Молота",
	-- {npc:256881} Overlord Kilgar · {npc:256891} Executioner Morg · {npc:258032} Twilight Forgemaster · {item:265821} Twilight Key · {npc:257450} Rog'mar Scout
	-- plural, as words: Twilight Champions = {npc:256799} Twilight Champion · Twilight Enforcers = {npc:256800} Twilight Enforcer
	["Work the northern Twilight camp below the mine, well north of {npc:256881} and {npc:256891} (elites, 46) in the fortress and the {npc:258032} (46, rare) to the south. Twilight Champions drop the {item:265821} that frees a captive {npc:257450}. Watch for patrolling Twilight Enforcers (elites, 45)."] = "",
	-- plural, as words: Rog'mar Scouts = {npc:257450} Rog'mar Scout
	["free five captive Rog'mar Scouts"] = "освободите пятерых пленных разведчиков Рог'мара",

	-- Step 98: The ogre mine
	["The ogre mine"] = "Огрская шахта",
	-- plural, as words: Twilight Enforcers = {npc:256800} Twilight Enforcer
	-- was: ["North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "К северу от лагерей культ заставляет огров-рудокопов работать в шахте: уговорите пятерых из них восстать против хозяев.\nОсторожно: каратели Сумеречного Молота (элита, 45-й уровень) проходят мимо входа в шахту, патрулируя лагеря. Дождитесь, пока один пройдет, прежде чем входить."
	["North of the camps the cult works ogre miners in a mine, and five of them can be talked into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "",
	-- plural, as words: Ogre Miners = {npc:260995} Ogre Miner
	["recruit five Ogre Miners"] = "завербуйте пятерых огров-рудокопов",

	-- Step 101: Bring Me His Head
	-- {npc:256881} Overlord Kilgar
	["{npc:256881} is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised."] = "{npc:256881} – элита (уровень 46) в крепости в верховье долины, вокруг него каратели: рекомендуется собрать группу.",

	-- Step 102: Twilight's Shroud
	-- {area:340} Kargath · {area:3} Badlands · {area:16685} Twilight's Shroud · {npc:258570} Da'grosh · {area:16743} Rog'mar · {area:16723} Sunnyglade
	["The next guide flies from {area:340} in the {area:3}: up through {area:16685}, the pass at the valley's north-west end, just north of {npc:258570}'s camp. Coming from {area:16743}, ride west through {area:16723} and keep north of the Twilight camps below the pass."] = "",

	-- Step 103: Kargath
	-- {area:3} Badlands · {area:340} Kargath · {npc:1068} Gorn · {npc:2944} Boss Tho'grun
	-- was: ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Через {area:3} в {area:340} – крепость Орды, встроенную в скалы у западного края зоны: распорядитель полетов стоит у подножия крепости."
	["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress, and {npc:1068} inside wants {npc:2944} in the south-western {area:3}."] = "",

	-- Step 104: Lotwil Veriatus
	-- {npc:2921} Lotwil Veriatus · {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["East along the road to {npc:2921}: his Greater Rock Elementals (42-44) wait in the same south-western hills as {npc:2944}."] = "",

	-- Step 105: Boss Tho'grun
	-- {npc:2944} Boss Tho'grun · {area:3} Badlands · {area:342} Camp Boff · {npc:269756} Malevolent Mirage
	["{npc:2944} (41-42) does not stay in one spot: he walks a long loop across the southern {area:3} with his guards, from {area:342} in the west along the south to about 61,69, north to about 49,49 and back west. Follow his loop until you meet him; watch for {npc:269756} (level 42 elite), Anathemus (45, rare) and Zaricotl (55-56, rare) roaming the southern {area:3}."] = "",
	-- {item:4640} Sign of the Earth · {npc:2944} Boss Tho'grun
	["{item:4640}, from {npc:2944}"] = "",

	-- Step 106: Greater Rock Elementals
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Greater Rock Elementals"] = "Большие каменные элементали",
	-- {npc:2944} Boss Tho'grun
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["Just west of {npc:2944}, Greater Rock Elementals (42-44) roam the western slopes."] = "",
	-- {item:4628} Bracers of Rock Binding
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	["{item:4628}, from Greater Rock Elementals"] = "",

	-- Step 108: Kargath: Broken Alliances
	-- {area:340} Kargath · {npc:1068} Gorn · {item:4640} Sign of the Earth · {object:3202} Grom'gol
	["Back to {area:340}: {npc:1068} takes the {item:4640}, then the next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Across the {area:3} to {area:340}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress."] = "Через {area:3} в {area:340} – крепость Орды, встроенную в скалы у западного края зоны: распорядитель полетов стоит у подножия крепости.",
	-- ["Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers."] = "Обратно на север вдоль берега: по пути к ползунам сдайте мурлоков и шкуру на причалах.",
	-- ["Back to the port, from the north pier west through the docks."] = "Возвращайтесь в порт: от северного пирса на запад через доки.",
	-- ["Back to the port."] = "Возвращайтесь в порт.",
	-- ["Back to {area:16743} from the port, where your Hearthstone is set. {npc:256418} in the middle of the fort: {npc:255829}'s word sends him looking for {npc:258570}, his warrior in the west."] = "Из порта обратно в {area:16743}, где привязан ваш Камень возвращения. {npc:256418} в центре форта: по слову персонажа {npc:255829} он отправит вас искать персонажа {npc:258570}, своего воина на западе.",
	-- ["Careful: {npc:256899}, the two-headed ogre at the western edge of {area:16723}, is an elite (level 41): grouping up is advised under 43. Clear the cultists around him first and come in with full health and mana: recorded players of 42-43 killed him alone. {npc:255829}'s quests in {area:16726} wait on this one: skip him and {quest:95420}, the {area:16726} quests and {npc:258570}'s camp in the west go with him (about 21,000 XP); the guide then leaves them out."] = "Осторожно: {npc:256899}, двухголовый огр на западной окраине места {area:16723}, – элита (41-й уровень): до 43-го уровня советуем собрать группу. Сначала зачистите культистов вокруг него и вступайте в бой с полным здоровьем и маной: игроки 42-43-го уровня убивали его в одиночку. От него зависят задания NPC {npc:255829} ({area:16726}): если пропустите его, вместе с ним отпадут {quest:95420}, задания в месте {area:16726} и лагерь NPC {npc:258570} на западе (около 21 000 опыта); гайд их тогда пропустит.",
	-- ["Down to the port."] = "Спускайтесь в порт.",
	-- ["East along the cliffs to the far end of the pirates' camp: {npc:260390} waits by the water, {npc:260391} beside him."] = "На восток вдоль утесов к дальнему краю лагеря пиратов: {npc:260390} ждет у воды, рядом – {npc:260391}.",
	-- ["Most beasts in the {zone:2548} drop {item:268632} for {npc:260231}: the shore crawlers on this coast and the boars on the ridge west of the pirates.\nCareful: {npc:257001} (elite, 42) wanders the shore and {npc:263380} (elite, 42) the river: take your beasts away from them."] = "Почти все звери в зоне {zone:2548} оставляют {item:268632} для персонажа {npc:260231}: береговые ползуны на этом побережье и кабаны на гребне к западу от пиратов.\nОсторожно: {npc:257001} (элита, 42) бродит по берегу, а {npc:263380} (элита, 42) — по реке: уводите зверей подальше от них.",
	-- ["North along the beach from the docks: the crawlers drop the meat for {npc:259962}, and their entrails count for {npc:260231}. {npc:260235}, a big crab, scuttles along the rocks east of the docks. {npc:259758}, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away."] = "На север вдоль пляжа от доков: ползуны оставляют мясо для персонажа {npc:259962}, а их внутренности засчитываются для персонажа {npc:260231}. {npc:260235}, большой краб, снует по камням к востоку от доков. {npc:259758}, редкая элита 49-го уровня, бродит по побережью от доков до лагеря пиратов: увидев его, держитесь подальше.",
	-- ["North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs.\nCareful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them."] = "На север вдоль побережья от порта: налетчики и бомбардиры Восточного моря окопались на склонах к западу от лагеря буканьеров, среди пороховых бочек. Остерегайтесь: {npc:259758} на этих утесах.\nОсторожно: налетчики Восточного моря 44–45-го уровня, на уровень-два выше вас: выманивайте их по одному с края склонов и держитесь подальше от лагеря за ними.",
	-- ["North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters.\nCareful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in."] = "К северу от лагерей культ заставляет огров-рудокопов работать в шахте: уговорите пятерых из них восстать против хозяев.\nОсторожно: каратели Сумеречного Молота (элита, 45-й уровень) проходят мимо входа в шахту, патрулируя лагеря. Дождитесь, пока один пройдет, прежде чем входить.",
	-- ["Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north; {quest:95124} stands by the middle one, with her loot chest beside her. Keep an eye out for {npc:259758} on the way.\nCareful: {quest:95124} is level 45, a level or two over you here: clear the deck around her first and come in with full health."] = "Еще раз к пиратским утесам. Заложите заряды Вжиквжика на три корабля, стоящих под лагерем, с юга на север; {quest:95124} стоит у среднего, рядом с сундуком с добычей. По пути остерегайтесь: {npc:259758}.\nОсторожно: {quest:95124} — 45-го уровня, на уровень-два выше вас: сначала зачистите палубу вокруг нее и вступайте в бой с полным здоровьем.",
	-- ["Plant a {item:268505} on the middle ship"] = "Установите {item:268505} на среднем корабле",
	-- ["Plant a {item:268505} on the northern ship"] = "Установите {item:268505} на северном корабле",
	-- ["Plant a {item:268505} on the southern ship"] = "Установите {item:268505} на южном корабле",
	-- ["South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. {npc:259758} wanders down to this beach too."] = "На юго-восток обратно к порту: береговые ползуны на пляже к северу от доков — самый быстрый источник внутренностей. {npc:259758} забредает и на этот пляж.",
	-- ["South-east down out of the hills to {area:16727}, the goblins' harbour on the coast. {npc:255897} keeps a stall at the west end of the docks, {npc:259962} cooks by the inn, and {npc:259961} works the north pier."] = "На юго-восток, вниз с холмов, к {area:16727} — гоблинской гавани на побережье. {npc:255897} держит лавку в западном конце доков, {npc:259962} готовит у таверны, а {npc:259961} работает на северном причале.",
	-- ["South-east out of the hills: {npc:262399}, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow."] = "На юго-восток из холмов: {npc:262399}, старательница, торгующая с обеими сторонами, разбила лагерь у лощины драконидов Пеплочешуйных.",
	-- ["South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts {quest:95260} for {npc:260231} at the docks."] = "На юго-запад вдоль берега от порта: морские мурлоки стоят лагерями на пляжах. По пути у тропы растянута раскрашенная шкура: она начинает задание «{quest:95260}» для NPC {npc:260231} на причалах.",
	-- ["The Wildplains lions roam the plains just south of {area:16743}.\nCareful: {npc:263315}, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks."] = "Львы диких равнин бродят по равнинам чуть к югу от места {area:16743}.\nОсторожно: {npc:263315}, элитный лев (41-й уровень), бродит по тем же равнинам около 59.6,53.2: следите за ним и уводите львов подальше от его пути.",
	-- ["The crawlers and {npc:260235}"] = "Ползуны и {npc:260235}",
	-- ["The cult's camps fill the valley south and west of {npc:258570}. Free the captive Rog'mar Scouts as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. {npc:256881} and {npc:256891} (elites, 46) hold the fortress at the valley's head: pull the cultists away from them. {npc:258023}'s Alliance camp sits at the valley's south end, and its Farholde Lookouts (level 46) attack the Horde: stay north of it."] = "Лагеря культа занимают долину к югу и западу от NPC {npc:258570}. Освобождайте пленных разведчиков Рог'мара по пути. Через лагеря патрулируют каратели Сумеречного Молота (элита, 45-й уровень): прежде чем атаковать, следите за их маршрутом. {npc:256881} и {npc:256891} (элита, 46) удерживают крепость в верхней части долины: оттаскивайте сектантов подальше от них. Лагерь Альянса ({npc:258023}) находится в южном конце долины, и его дозорные Фархольда (46-й уровень) нападают на Орду: держитесь к северу от него.",
	-- ["The next guide flies from {area:340} in the {area:3}: north out of {npc:258570}'s valley and up through {area:16685}, the way through to the {area:3}."] = "Следующий гайд начинается с полета из места {area:340} ({area:3}): на север из долины NPC {npc:258570} и вверх через {area:16685} – это путь в {area:3}.",
	-- ["The pirates' second wave"] = "Вторая волна пиратов",
	-- ["The pirates' ships"] = "Корабли пиратов",
	-- ["The {npc:260244} comes up when you call him: right-click the thing floating in the water at the arrow, in the shallows south-west of the port, and he surfaces there. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} поднимается, когда вы его зовете: щелкните правой кнопкой по предмету, плавающему в воде у стрелки, на мелководье к юго-западу от порта, и он всплывет там. {npc:257001}, элита, ходит по берегу рядом: держитесь от него подальше.",
	-- ["The {npc:260244} prowls the shallows south-west of the port, below the murlocs' beaches. {npc:257001}, an elite, walks the shore close by: give him room."] = "{npc:260244} рыщет по отмели к юго-западу от порта, ниже пляжей мурлоков. {npc:257001} (элита) ходит по берегу неподалеку: держитесь от него подальше.",
	-- ["The {quest:94964}: Snufflesnout and {npc:257059}"] = "{quest:94964}: Нюхорыл и {npc:257059}",
	-- ["The {zone:2548} lie south of the {area:3}. Ride east from the {area:657} to {area:75} and fly to {area:340}: the way down into the zone starts there."] = "{zone:2548} лежат к югу от зоны {area:3}. Езжайте на восток от места {area:657} к месту {area:75} и летите сюда: {area:340}. Оттуда начинается спуск в зону.",
	-- ["West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too."] = "На запад от северного корабля, вверх по гребню: гнилогрибы растут среди камней, рядом с лагерем огров из Сумеречного Молота. Взрослые бледноклыки на гребне тоже дают внутренности.",
	-- ["West of Rog'mar the Twilight cult holds the farm town of {area:16723}. {npc:259158}, a kobold who wants out, hides in the middle of the town."] = "К западу от Рог'мара культ Сумеречного Молота захватил фермерский городок {area:16723}. {npc:259158}, кобольд, который хочет уйти, прячется в центре городка.",
	-- ["West to {area:16723} again: {npc:260931}, a Twilight miner who wants out, waits at the town's eastern edge. Talk him round, then hand {npc:256710}'s quest in; one of the missing ogres stands a few steps west."] = "Снова на запад: {area:16723}. {npc:260931}, сумеречный рудокоп, который хочет уйти, ждет на восточной окраине городка. Переубедите его, затем сдайте задание ({npc:256710}); один из пропавших огров стоит в нескольких шагах к западу.",
	-- ["on board, at the arrow"] = "на борту, у стрелки",
	-- ["the middle ship"] = "средний корабль",
	-- ["the northern ship"] = "северный корабль",
	-- ["the {object:707249} poster"] = "Плакат: {object:707249}",
	-- ["{item:268505}, the southern ship"] = "{item:268505}, южный корабль",
	-- ["{npc:255897}: {quest:95296}, for {npc:260405} at {area:977} in the {zone:1444} & {zone:1446} guide"] = "{npc:255897}: {quest:95296}, для персонажа {npc:260405} ({area:977}) в гайде «{zone:1444} и {zone:1446}»",
	-- ["{npc:257062} offers the last two once Gobam's errands are done (players' recordings), which this guide leaves out. They are level 44 and 45: leave them for later if {npc:258626} was a close fight."] = "{npc:257062} дает последние два боя после поручений Гобама (по записям игроков), которые этот гайд пропускает. Они 44-го и 45-го уровней: отложите их на потом, если бой с {npc:258626} дался с трудом.",
	-- ["{npc:258048} waits by the Twilight ogres' camp north-east of {npc:256728}: take him home to {area:16726} and keep the cultists off him. If he falls, take the quest from him again."] = "{npc:258048} ждет у лагеря огров Сумеречного Молота к северо-востоку от NPC {npc:256728}: отведите его домой ({area:16726}) и отгоняйте от него культистов. Если он погибнет, возьмите задание у него снова.",
	-- ["{npc:263190}'s spears, on the Freshwater Crocolisks"] = "Копья ({npc:263190}) – на пресноводных кроколисков",
	-- ["{npc:263190}: {quest:95033}, for {npc:8115} at {area:1099} in the {zone:1444} guide"] = "{npc:263190}: {quest:95033}, для NPC {npc:8115} ({area:1099}) в гайде по зоне {zone:1444}",
	-- ["{quest:95267}: a big beast in the shallows south-west of the port, near {npc:257001}, the elite"] = "{quest:95267}: крупный зверь на отмели к юго-западу от порта, рядом с NPC {npc:257001} (элита)",
}
