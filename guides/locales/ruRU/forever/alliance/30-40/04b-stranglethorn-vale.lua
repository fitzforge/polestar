-- Russian (ruRU): the guide forever/alliance/30-40/04b-stranglethorn-vale (forever/alliance/30-40/04b-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["For characters of 35 to 36, but several quests here are level 37-38: on purpose, for their experience. The water elementals are 36-37: pull them one at a time."] = "Для персонажей 35-36 уровня, но несколько заданий здесь 37-38 уровня: намеренно, ради опыта. Элементали воды – 36-37 уровня: выманивайте их по одному.",

	-- Step 1: Collin Mauren
	-- {npc:4078} Collin Mauren · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["{npc:4078} is in the {object:2164}, in the {object:2101}."] = "",
	-- {object:2164} Slaughtered Lamb
	["In the {object:2164}, if you still carry it"] = "",

	-- Step 2: Kimberly Grant
	-- {npc:11827} Kimberly Grant · {object:28027} Dwarven District · {object:2096} Trade District · {zone:1453} Stormwind
	["{npc:11827} stands in the {object:28027} / {object:2096} side of {zone:1453}."] = "",
	-- {npc:11827} Kimberly Grant · {quest:98156} Packaged Pristine Pelts · {area:489} Thalanaar
	["{npc:11827}: {quest:98156} from {area:489}"] = "",

	-- Step 3: Class training
	["Class training"] = "Обучение классовым навыкам",
	-- {object:2096} Trade District · {object:2100} Old Town · {object:2101} Mage Quarter · {npc:5504} Sheldras Moontree · {zone:1455} Ironforge
	["Your level 34 ranks: the class trainers stand around the {object:2096}, {object:2100}, the Cathedral and the {object:2101}; {npc:5504}, the druid trainer, stands north-west of the {object:2101}. Shamans train in {zone:1455}, later in 30-40."] = "",

	-- Step 4: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "Летите сюда: {area:42}",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Распорядитель полетов: {zone:1453}",

	-- Step 5: Stranglethorn Vale
	-- {zone:1434} Stranglethorn Vale
	["Into {zone:1434}"] = "В зону {zone:1434}",

	-- Step 6: Rebel Camp
	-- {zone:1431} Duskwood
	["From {zone:1431} take the road south; the camp sits in the hills west of the road."] = "",
	-- {npc:770} Corporal Kaleb · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:770}, if the first Stranglethorn loop didn't give it: for {npc:773} in {area:35}"] = "",

	-- Step 7: Nesingwary's Expedition
	-- {npc:717} Ajeck Rouack
	["South along the road: the hunters' tents stand just west of it. {npc:717} and Hemet gave you these on the first loop: take them now only if you didn't."] = "На юг по дороге: палатки охотников стоят чуть к западу от нее. {npc:717} и Хеминг дали вам эти задания на первом круге: берите их сейчас, только если не взяли тогда.",
	-- {npc:715} Hemet Nesingwary · {zone:1441} Thousand Needles
	["{npc:715}, from {zone:1441}"] = "{npc:715}: из зоны {zone:1441}",
	-- {npc:717} Ajeck Rouack · {npc:729} Sin'Dall
	["{npc:717}. Keep it for the later visit if you skip {npc:729} on the raptor hill."] = "",
	-- {npc:715} Hemet Nesingwary
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["{npc:715}, if the first Stranglethorn loop didn't give it: the Lashtail Raptors, after the jungle ruins"] = "",

	-- Step 8: Bookie Herod
	-- {area:101} Kurzen's Compound
	["East to {area:101}: Herod's records lie in a hut on its west side."] = "На восток к лагерю ({area:101}): записи Херода лежат в хижине на его западной стороне.",
	-- {object:287} Bookie Herod's Records
	["{object:287}, upstairs"] = "",

	-- Step 9: Bookie Herod
	-- {area:101} Kurzen's Compound · {quest:328} The Hidden Key
	["Herod's records lie in a hut on the west side of {area:101}: take {quest:328} there."] = "Записи Херода лежат в хижине на западной стороне места {area:101}: возьмите там задание {quest:328}.",

	-- Step 10: Kurzen's Compound
	-- {npc:218230} Wendel Mathers · {spell:7964} Smoke Bomb · {npc:813} Colonel Kurzen
	-- plural, as words: Kurzen Commandos = {npc:938} Kurzen Commando
	["{npc:218230}, a cook, is caged at the compound's western edge: take his quest now and keep it, his cage key and the fighter's uniform come on the 40-50 Stranglethorn guide, when the Subchiefs and Elites are your level. Headshrinkers stand deeper in the compound; the Commandos lurk stealthed around it and in the cave, and Herod's strongbox sits by the cave mouth. Pick up Green Hills pages as they drop.\nCareful: Kurzen Commandos are level 34-35, not elite, and often spawn stealthed; near death they use {spell:7964}. {npc:813}, an elite of 39-40, stands at the compound's north end: leave him be."] = "{npc:218230}, повар, сидит в клетке у западного края лагеря: возьмите его задание сейчас и сохраните его, ключ от клетки и форма бойца будут в гайде по Тернистой долине 40-50, когда вожаки и элита сравняются с вами по уровню. Охотники за головами стоят в глубине лагеря; коммандо Курцена в незаметности рыщут вокруг него и в пещере, а сундук Херода стоит у входа в пещеру. Подбирайте страницы «Зеленых холмов», когда они выпадают.\nОсторожно: коммандо Курцена 34-35-го уровня, не элита, и часто появляются в незаметности; при смерти они используют {spell:7964}. {npc:813}, элита 39-40-го уровня, стоит в северной части лагеря: не трогайте его.",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, in his cage"] = "{npc:218230} – в своей клетке",
	-- {npc:941} Kurzen Headshrinker
	["{npc:941}, below ground"] = "{npc:941}, под землей",
	-- {object:288} Bookie Herod's Strongbox
	["{object:288}, below ground"] = "",

	-- Step 11: The jungle ruins
	["The jungle ruins"] = "Руины в джунглях",
	["West across the jungle to the troll ruins: each holds one stone tablet of the troll legends, the first two in the ruins south-west of Nesingwary's camp, the last two on the hill in the north-west.\nCareful: the Saltscale murlocs on the shore near the second tablet are elite (35-37): swim to the tablet from the water and keep clear of them."] = "На запад через джунгли к руинам троллей: в каждых лежит одна каменная табличка с легендами троллей, первые две – в руинах к юго-западу от лагеря Эрнестуэя, последние две – на холме на северо-западе.\nОсторожно: мурлоки Соленой Чешуи на берегу у второй таблички – элита (35-37): плывите к табличке по воде и держитесь от них подальше.",
	-- {item:2006} The Second Troll Legend · {object:58} Gri'lek the Wanderer
	["{item:2006}: {object:58}; underwater"] = "",

	-- Step 12: The Ruins of Zul'Kunda
	-- {area:102} Ruins of Zul'Kunda
	["The {area:102}"] = "{area:102}",
	-- {npc:268992} Zimmix Sputterspark · {item:277957} Primitive Key
	-- plural, as words: Stolen Shipments = {item:277953} Stolen Shipment · Bloodscalp Berserkers = {npc:597} Bloodscalp Berserker
	["North along the coast to the ruins on the hill: the last two tablets lie there. {npc:268992}, a goblin, is caged beside the third tablet: any Bloodscalp can drop his {item:277957}. The Stolen Shipments lie at the ruins' east edge. Pick up Green Hills pages as they drop.\nCareful: the Bloodscalp Berserkers, Headhunters and Witch Doctors (36-37) hold the ruins' core: pull them one at a time."] = "На север вдоль побережья к руинам на холме: там последние две таблички. {npc:268992}, гоблин, сидит в клетке рядом с третьей табличкой: {item:277957} может выпасть из любого тролля Кровавого Скальпа. Украденные грузы лежат у восточного края руин. Подбирайте страницы «Зеленых холмов», когда они выпадают.\nОсторожно: берсерки, охотники за головами и знахари Кровавого Скальпа (36-37) держат центр руин: выманивайте их по одному.",
	-- {npc:268992} Zimmix Sputterspark
	["{npc:268992}, in his cage beside the third tablet"] = "{npc:268992} – в клетке рядом с третьей табличкой",
	-- {item:277957} Primitive Key
	["{item:277957}, from the Bloodscalp trolls"] = "{item:277957} – с троллей Кровавого Скальпа",

	-- Step 13: Escort Zimmix Sputterspark
	-- {npc:268992} Zimmix Sputterspark
	["Escort {npc:268992}"] = "Сопроводите: {npc:268992}",
	-- {npc:268992} Zimmix Sputterspark · {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["Lead {npc:268992} out of the ruins and keep him alive: {npc:4631} in {area:35} takes the news at the end of this loop."] = "Выведите NPC {npc:268992} из руин и сохраните ему жизнь: {npc:4631} ({area:35}) примет новость в конце этого круга.",
	-- {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["For {npc:4631} in {area:35}, at the end of this loop"] = "Для NPC {npc:4631} ({area:35}), в конце этого круга",

	-- Step 14: Water Elementals
	-- plural, as words: Lesser Water Elementals = {npc:691} Lesser Water Elemental
	["South-west off the shore to the haunted island: the Lesser Water Elementals (36-37) rise from the water around it. Pull them one at a time."] = "",

	-- Step 15: Sin'Dall on the raptor hill
	-- {npc:729} Sin'Dall
	["{npc:729} on the raptor hill"] = "",
	-- {npc:729} Sin'Dall · {npc:717} Ajeck Rouack
	["Check the hilltop on your way to the raptors. If {npc:729} isn't here or you can't pull her alone, keep moving; {npc:717} can take the paw on the later visit."] = "",
	-- {npc:729} Sin'Dall
	["{npc:729}'s hill"] = "",
	-- {npc:729} Sin'Dall
	["{npc:729} (37) prowls the hilltop."] = "",

	-- Step 16: The Lashtail raptors
	["The Lashtail raptors"] = "Ящеры-кнутохвосты",
	-- {quest:187} Tiger Mastery · {npc:729} Sin'Dall
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["East from the coast, hunt Lashtail Raptors around the hill south-west of Nesingwary's camp. If you have {quest:187}, are at least 36 and see {npc:729} (37) alone, you can take her paw here or leave the hunt for your next visit."] = "",

	-- Step 17: Ajeck Rouack
	-- {npc:717} Ajeck Rouack
	["Hand the paw to {npc:717} beside Hemet."] = "",

	-- Step 18: Nesingwary's Expedition
	-- {npc:715} Hemet Nesingwary
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["{npc:715}: the Jungle Stalkers come in 40-50"] = "{npc:715}: тропические ловцы будут в гайде 40-50",

	-- Step 19: Rebel Camp
	-- {area:99} Rebel Camp
	["North-east up the road to the {area:99}, then back south through the jungle."] = "На северо-восток по дороге к месту {area:99}, затем обратно на юг через джунгли.",
	-- {npc:733} Sergeant Yohwa
	["{npc:733}: the Commandos and Headshrinkers fell in the compound"] = "",
	-- plural, as words: Skullsplitter Witch Doctors = {npc:670} Skullsplitter Witch Doctor
	["keep it: the Skullsplitter Witch Doctors (41-42) wait for the 40-50 Stranglethorn guide"] = "сохраните его: знахари из племени Дробителей Черепов (41-42) ждут гайда по Тернистой долине 40-50",

	-- Step 20: Snapjaw Crocolisks
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["Snapjaw Crocolisks"] = "Кроколиски-хрустогрызы",
	-- {area:35} Booty Bay
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["Snapjaw Crocolisks bask along the river in the middle of the jungle, on the way south to {area:35}. Then hearth back to {area:35}: the hearthstone is still bound there from the first loop."] = "",

	-- Step 21: Tokal
	-- {npc:215643} Tokal · {object:56910} Salty Sailor Tavern · {item:4600} Cherry Grog · {npc:2832} Nixxrax Fillamug
	["{npc:215643}, whom Bibbly sent you to find, waits by the {object:56910}. He asks for a {item:4600}: {npc:2832} sells it in the tavern, a few steps away."] = "",
	-- {item:4600} Cherry Grog · {npc:2832} Nixxrax Fillamug
	["{item:4600}, from {npc:2832}"] = "",

	-- Step 22: Booty Bay
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside"] = "{npc:2495}, внутри",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, upstairs in the tavern"] = "{npc:2496} – наверху в таверне",
	-- {zone:1416} Alterac Mountains
	["For Archmage Ansirem in {zone:1416}"] = "Для верховного мага Ансарема (зона {zone:1416})",
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, наверху",
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, наверху",
	-- {npc:773} Krazek · {item:4278} Lesser Bloodstone Ore · {zone:1417} Arathi Highlands · {skill:186} Mining
	-- plural, as words: Lesser Bloodstone Deposits = {object:2653} Lesser Bloodstone Deposit
	["{npc:773}, upstairs: this optional quest needs four {item:4278}. Mine Lesser Bloodstone Deposits in {zone:1417} with {skill:186} 75, or buy the ore at the Auction House or ask a miner friend. The kobolds do not drop it; skip this quest if you cannot get the ore."] = "{npc:773} – наверху: для этого необязательного задания нужно четыре шт. {item:4278}. Добывайте руду из малых месторождений кровавого камня в зоне {zone:1417} с навыком {skill:186} 75, купите ее на аукционе или попросите друга-шахтера. Кобольды ее не роняют; пропустите задание, если не можете достать руду.",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, внутри",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "",
	-- {npc:4631} Wharfmaster Lozgil
	["{npc:4631}, on the docks"] = "{npc:4631} – на пристани",
	-- {npc:4631} Wharfmaster Lozgil · {quest:1180} Goblin Sponsorship · {area:392} Ratchet
	["{npc:4631}: {quest:1180} from {area:392}"] = "",
	-- {npc:4631} Wharfmaster Lozgil · {npc:2496} Baron Revilgaz
	["{npc:4631}: for {npc:2496}, upstairs in the tavern"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East from the ruins to the hilltop south-west of Nesingwary's camp: the Lashtail Raptors run in the jungle around it. Leave {npc:729}, the great tiger (37) on the hilltop, to the 40-50 Stranglethorn guide: you're about 35 here. Then on to the hunters' tents."] = "На восток от руин к вершине холма к юго-западу от лагеря Эрнестуэя: ящеры-кнутохвосты бегают в джунглях вокруг него. Оставьте NPC {npc:729}, большого тигра (37) на вершине, для гайда по Тернистой долине 40-50: здесь у вас около 35-го уровня. Затем идите к палаткам охотников.",
	-- ["East to the {area:99}, on the way back to Nesingwary's camp."] = "На восток в {area:99}, по пути обратно в лагерь Эрнестуэя.",
	-- ["For characters of 35 to 36, but several quests here are level 37-41: on purpose, for their experience. {quest:205}'s Skullsplitter trolls are 39-42, so pull them one at a time."] = "Для персонажей 35-36 уровня, но несколько заданий здесь 37-41 уровня: намеренно, ради опыта. Тролли из племени Дробителей Черепов в задании {quest:205} – 39-42 уровня, так что выманивайте их по одному.",
	-- ["Loop through the troll ruins of the north and centre: each holds one stone tablet of the troll legends. Shadowmaw Panthers prowl stealthed in the jungle around them; the Venture Co. camp on {area:37} carries the Tumbled Crystals."] = "Обойдите по кругу руины троллей на севере и в центре: в каждых лежит одна каменная табличка с легендами троллей. В джунглях вокруг них в незаметности рыщут тенебрюхие пантеры; упавшие кристаллы носят члены Торговой компании из лагеря у озера ({area:37}).",
	-- ["North along the coast to the ruins on the hill: the last two tablets lie there. Pick up Green Hills pages as they drop."] = "На север вдоль побережья к руинам на холме: там лежат две последние таблички. Подбирайте выпадающие страницы «Зеленых холмов».",
	-- ["North along the coast to the ruins on the hill: the last two tablets lie there. {npc:268992}, a goblin, is caged beside the third tablet: any Bloodscalp can drop his {item:277957}, then lead him out of the ruins. The Stolen Shipments lie at the ruins' east edge. Pick up Green Hills pages as they drop.\nCareful: the Bloodscalp Berserkers, Headhunters and Witch Doctors (36-37) hold the ruins' core: pull them one at a time."] = "На север вдоль побережья к руинам на холме: там лежат последние две таблички. {npc:268992}, гоблин, сидит в клетке рядом с третьей табличкой: {item:277957} может выпасть из любого тролля Кровавого Скальпа, затем выведите его из руин. Украденные грузы лежат у восточного края руин. Подбирайте страницы «Зеленых холмов», когда они выпадают.\nОсторожно: берсерки, охотники за головами и знахари из племени Кровавого Скальпа (36-37) держат центр руин: выманивайте их по одному.",
	-- ["Skullsplitter trolls"] = "Тролли из племени Дробителей Черепов",
	-- ["Snapjaw Crocolisks bask along the river in the middle of the jungle, on the way south to {area:35}."] = "Кроколиски-хрустогрызы греются вдоль реки посреди джунглей, по пути на юг в {area:35}.",
	-- ["South from the compound to {area:37}: the Venture Co. Geologists in the camps on its shore carry the Tumbled Crystals, and the Shadowmaw Panthers prowl stealthed in the jungle south and east of it."] = "От лагеря на юг к озеру ({area:37}): упавшие кристаллы носят геологи Торговой компании из лагерей на его берегу, а тенебрюхие пантеры в незаметности рыщут в джунглях к югу и востоку от него.",
	-- ["South from the compound to {area:37}: the Venture Co. Geologists in the camps on its shore carry the Tumbled Crystals. Careful: Venture Co. Agents (39) walk among them: take the Geologists on the camps' edges, one at a time. Shadowmaw Panthers (37-38) prowl stealthed in the jungle south and east of the lake: keep to the shore camps."] = "От лагеря на юг к озеру ({area:37}): упавшие кристаллы носят геологи Торговой компании из лагерей на его берегу. Осторожно: среди них ходят агенты Торговой компании (39): берите геологов по краям лагерей, по одному. Тенебрюхие пантеры (37-38) в незаметности рыщут в джунглях к югу и востоку от озера: держитесь лагерей на берегу.",
	-- ["The Skullsplitter trolls hold the ruins east of the road between Nesingwary and {object:3202}."] = "Тролли из племени Дробителей Черепов занимают руины к востоку от дороги между лагерем Эрнестуэя и местом {object:3202}.",
	-- ["The haunted island lies just off the shore west of the second tablet: the Lesser Water Elementals rise from the water around it."] = "Остров с призраками лежит у самого берега к западу от второй таблички: из воды вокруг него поднимаются малые элементали воды.",
	-- ["West across the jungle to the troll ruins: each holds one stone tablet of the troll legends, the first two in the ruins south-west of Nesingwary's camp, the last two on the hill in the north-west."] = "На запад через джунгли к руинам троллей: в каждых лежит одна каменная табличка с легендами троллей, первые две – в руинах к юго-западу от лагеря Эрнестуэя, последние две – на холме на северо-западе.",
	-- ["{npc:267} works in {area:42}'s town hall; {npc:661} stands just east of it."] = "{npc:267} работает в ратуше ({area:42}); {npc:661} стоит чуть к востоку от нее.",
	-- ["{npc:715}, if 30-40/04 didn't give it: the Lashtail Raptors, after the jungle ruins"] = "{npc:715}, если гайд 30-40/04 его не дал: ящеры-кнутохвосты, после руин в джунглях",
	-- ["{npc:717}, if 30-40/04 didn't give it: {npc:729}, in the 40-50 Stranglethorn guide"] = "{npc:717}, если 30-40/04 его не дал: {npc:729} – в гайде 40-50 по Тернистой долине",
	-- ["{npc:718}: the Shadowmaw Panthers prowl around {area:37}, after {area:101}"] = "{npc:718}: тенебрюхие пантеры рыщут вокруг озера ({area:37}), после лагеря ({area:101})",
	-- ["{npc:770}, if 30-40/04 didn't give it: for {npc:773} in {area:35}"] = "{npc:770}, если 30-40/04 его не дал: для NPC {npc:773} ({area:35})",
	-- ["{npc:770}: for {npc:773} in {area:35}"] = "{npc:770}: для NPC {npc:773} ({area:35})",
}
