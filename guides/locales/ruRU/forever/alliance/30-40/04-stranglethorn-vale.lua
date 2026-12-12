-- Russian (ruRU): the guide forever/alliance/30-40/04-stranglethorn-vale (forever/alliance/30-40/04-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync ruRU`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Russian (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Russian words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Sealed Crate
	-- {object:1561} Sealed Crate · {npc:294} Marshal Haggard · {area:88} Eastvale Logging Camp
	["The {object:1561} stands in the Canal District (where you finished the previous Legend of Stalvan clue): take the trail east to {npc:294} at {area:88}."] = "",

	-- Step 2: Eastvale Logging Camp
	-- {zone:1453} Stormwind · {area:88} Eastvale Logging Camp · {npc:294} Marshal Haggard
	["Follow the road east out of {zone:1453} to {area:88}: {npc:294} stands south of the camp, and his chest sits right beside him."] = "",
	-- {item:921} A Faded Journal Page · {object:1562} Marshal Haggard's Chest
	["{item:921}, from {object:1562}"] = "",
	-- {npc:273} Tavernkeep Smitts · {area:42} Darkshire
	["For {npc:273} in {area:42}"] = "",

	-- Step 3: Fly to Darkshire from Lakeshire
	-- {area:42} Darkshire · {area:69} Lakeshire
	["Fly to {area:42} from {area:69}"] = "",
	-- {zone:1433} Redridge Mountains · {area:69} Lakeshire · {area:42} Darkshire
	["Follow the road east into {zone:1433} to {area:69} and fly south-west to {area:42}."] = "",
	-- {area:69} Lakeshire
	["{area:69} flight master"] = "Распорядитель полетов: {area:69}",

	-- Step 4: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "",
	-- {zone:1453} Stormwind · {area:42} Darkshire · {zone:1434} Stranglethorn Vale
	["From {zone:1453}, fly to {area:42} and head south into {zone:1434}."] = "",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "Распорядитель полетов: {zone:1453}",

	-- Step 5: Darkshire: The Legend of Stalvan
	-- {npc:273} Tavernkeep Smitts · {npc:264} Commander Althea Ebonlocke · {npc:267} Clerk Daltry
	["{npc:273} waits in the Scarlet Raven Tavern, {npc:264} outside the town hall, and {npc:267} inside it."] = "",
	-- {npc:315} Stalvan Mistmantle · {area:1098} Manor Mistmantle · {area:42} Darkshire
	["{npc:315} waits in {area:1098}, just north of {area:42}"] = "",

	-- Step 6: Manor Mistmantle
	-- {area:42} Darkshire · {npc:315} Stalvan Mistmantle
	["Just north of {area:42}, {npc:315} (32) paces outside the manor on the hill. Approach from the south road and pull him out to you, away from the high-level prowlers north of the manor."] = "",
	-- {item:3629} Mistmantle Family Ring · {npc:315} Stalvan Mistmantle
	["{item:3629}, from {npc:315}"] = "",

	-- Step 7: Madame Eva
	-- {area:42} Darkshire · {npc:265} Madame Eva · {zone:1434} Stranglethorn Vale
	["Back south into {area:42} to hand the ring to {npc:265}, then follow the road south into {zone:1434}."] = "",

	-- Step 8: Stranglethorn Vale
	-- {zone:1434} Stranglethorn Vale
	["Into {zone:1434}"] = "В зону {zone:1434}",

	-- Step 9: Rebel Camp
	-- {zone:1431} Duskwood · {area:99} Rebel Camp · {area:101} Kurzen's Compound · {npc:738} Private Thorsen · {quest:215} Jungle Secrets · {quest:200} Bookie Herod
	-- plural, as words: Kurzen's Agents = {npc:775} Kurzen's Agent
	-- was: ["Take the road north; the camp sits in the hills to the west.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "Идите по дороге на север; лагерь – в холмах к западу.\n{npc:738} предлагает задание {quest:215}, только пока находится вне лагеря: примерно раз в полчаса он спускается по тропе к дороге, где на него из засады нападают двое посланников Курцена. Помогите ему убить их и сразу возьмите задание, пока он не ушел обратно наверх. Его там нет? Оставьте задание: гайд пропустит и {quest:200}, которое из него следует."
	["Take the road south from {zone:1431}; the {area:99} sits in the hills just west of the road. Take the quests here first, then work Nesingwary's early hunts just south before clearing {area:101}.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "",
	-- {npc:738} Private Thorsen
	["{npc:738}, at the foot of the path"] = "{npc:738} – у подножия тропы",
	-- {npc:469} Lieutenant Doren
	["{npc:469}, in the hut"] = "{npc:469} – в хижине",
	-- {npc:469} Lieutenant Doren · {quest:200} Bookie Herod · {area:101} Kurzen's Compound
	["{npc:469}: {quest:200}'s records lie at the edge of {area:101}"] = "",
	-- {npc:770} Corporal Kaleb · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:770}: for {npc:773} in {area:35}, on the way south"] = "",

	-- Step 10: Nesingwary's Expedition
	["South along the road; the hunters' tents stand just west of it."] = "",

	-- Step 11: Young tigers and panthers
	["Young tigers and panthers"] = "Молодые тигры и пантеры",
	["Both roam the grass around the camp and along the road north."] = "И те и другие бродят по траве вокруг лагеря и вдоль дороги на север.",

	-- Step 15: Stranglethorn Tigers
	-- plural, as words: Stranglethorn Tigers = {npc:682} Stranglethorn Tiger
	["Stranglethorn Tigers"] = "Тигры Тернистой долины",
	["The adult tigers prowl the hills on both sides of the camp: west of it, and east of it toward the lake. The arrow takes the eastern group."] = "Взрослые тигры рыщут по холмам по обе стороны лагеря: к западу от него и к востоку, в сторону озера. Стрелка ведет к восточной группе.",

	-- Step 16: Ajeck Rouack
	-- {area:35} Booty Bay
	["The elder tigers come on the loop north from {area:35}"] = "",

	-- Step 17: Panthers and looted crate
	["Panthers and looted crate"] = "",
	["Panthers run in the clearings west of the camp toward the coast; the looted crate lies at the edge of the trees there."] = "",
	-- {item:4614} Pendant of Myzrael
	-- was: ["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: four levels over you, leave him unless you are grouped"] = "Барабуль (37, редкий) на побережье к западу от лагеря роняет предмет {item:4614}: он на четыре уровня выше вас, не трогайте его без группы"
	["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: leave him unless you are grouped"] = "",
	-- {object:661516} Thoroughly Scavenged Supplies (no name in this language: may be words)
	["{object:661516}, a looted crate west of Nesingwary's camp: for the second Stranglethorn loop"] = "",

	-- Step 18: Sir S. J. Erlgadin
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["keep it: the Shadowmaw Panthers (37-38) wait for the 40-50 Stranglethorn guide"] = "сохраните его: тенебрюхие пантеры (37-38) ждут гайда 40-50 по Тернистой долине",

	-- Step 19: Booty Bay
	-- {area:35} Booty Bay · {zone:1443} Desolace
	["Follow the main road south the length of the jungle to {area:35}. Bind your hearthstone at the inn: it is your way back here from the north of the jungle at the end of this loop, and again at the end of the second loop, after {zone:1443}."] = "",
	-- {npc:2495} Drizzlik
	["{npc:2495}, by the bank; inside"] = "{npc:2495} – у банка; внутри",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, внутри",
	-- {npc:6807} Innkeeper Skindle · {object:56910} The Salty Sailor Tavern
	["{npc:6807}, {object:56910}; upstairs"] = "",
	-- {npc:2832} Nixxrax Fillamug · {object:56910} The Salty Sailor Tavern
	["{npc:2832}, in the {object:56910}; upstairs"] = "{npc:2832} – {object:56910}; наверху",
	-- {npc:773} Krazek · {npc:770} Corporal Kaleb
	["{npc:773}, upstairs: from {npc:770}"] = "",
	-- {npc:773} Krazek · {npc:738} Private Thorsen · {area:99} Rebel Camp
	["{npc:773}: for {npc:738} at the {area:99}, at the end of this loop"] = "",
	-- {npc:773} Krazek
	["{npc:773}: Nesingwary's camp, on the way back north"] = "",
	-- {npc:737} Kebok
	["{npc:737}, in the tavern: for the second Stranglethorn loop"] = "",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, upstairs in the tavern"] = "{npc:2496} – наверху в таверне",
	-- {npc:250660} The Baron · {area:37} Lake Nazferiti
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	["{npc:250660}'s next errand sends you into the Venture Co. house at {area:37}, among Venture Co. Agents (39): leave it."] = "",

	-- Step 20: Stranglethorn Vale: kill these as you meet them
	-- {zone:1434} Stranglethorn Vale
	["{zone:1434}: kill these as you meet them"] = "{zone:1434}: убивайте их по пути",
	-- {area:35} Booty Bay
	["Head north out of {area:35} into the hills south-west of Nesingwary's camp for the elder tigers and raptors.\nCareful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly.\nCareful: The raptor nest has young raptors that join the fight when you attack the adults."] = "",

	-- Step 21: River crocolisks
	["River crocolisks"] = "Речные кроколиски",
	-- plural, as words: River Crocolisks = {npc:1150} River Crocolisk
	["River Crocolisks (30-31) swim the river right beside Nesingwary's camp."] = "",

	-- Step 22: Nesingwary's Expedition
	-- {npc:773} Krazek · {quest:201} Investigate the Camp · {npc:716} Barnil Stonepot · {item:2755} Green Hills of Stranglethorn
	["{npc:773}'s {quest:201} only asks you to look around the hunters' tents. {npc:716} collects the {item:2755}: turn pages into chapters as you go."] = "",
	-- {quest:201} Investigate the Camp
	["{quest:201}: just look around the hunters' camp"] = "{quest:201}: просто осмотритесь в лагере охотников",
	-- {npc:729} Sin'Dall
	["Keep it for another visit: {npc:729} (37) prowls the Lashtail hill."] = "",
	-- {npc:729} Sin'Dall
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["keep it: the Lashtail Raptors come on the second loop (04b), around {npc:729}'s hill"] = "сохраните его: ящеры-кнутохвосты будут на втором круге (04b), у холма {npc:729}",

	-- Step 23: Kurzen's Compound: kill these as you meet them
	-- {area:101} Kurzen's Compound
	["{area:101}: kill these as you meet them"] = "{area:101}: убивайте их по пути",
	-- {area:101} Kurzen's Compound · {quest:200} Bookie Herod
	-- plural, as words: Kurzen Elites = {npc:939} Kurzen Elite
	-- was: ["The Kurzen rebels hold the camp east of the {area:99}; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "Повстанцы Курцена занимают лагерь к востоку от места {area:99}; действуйте по его внешнему краю, где стоят партизаны и целители Курцена, и обыскивайте ящики с припасами у палаток. Записи для задания «{quest:200}» лежат в хижине в западной части лагеря. Осторожно: элитные бойцы и знахари Курцена (36) удерживают восточную половину лагеря у пещеры: держитесь западной стороны."
	["North-east to {area:101}: work its outer west edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "",
	-- {object:287} Bookie Herod's Records
	["{object:287}, in the hut"] = "",
	["The strongbox is deeper in, by the cave: on the second loop (04b)"] = "",
	-- {item:2633} Jungle Remedy
	["{item:2633}, from Kurzen Medicine Men on the west edge"] = "",
	-- {item:2634} Venom Fern Extract · {object:263} Kurzen Supplies
	["{item:2634}, from a {object:263} crate"] = "{item:2634}: из ящика ({object:263})",

	-- Step 24: Rebel Camp
	-- {npc:738} Private Thorsen · {area:99} Rebel Camp
	["{npc:738} spends most of his time at the top of the {area:99}'s path, by the huts, and now and then walks down it to the road and back (about eight minutes). If he isn't at the arrow, look along that path."] = "",
	-- {npc:738} Private Thorsen
	["{npc:738}: at the top of the path by the huts, or on his walk down it"] = "",

	-- Step 25: The Savage Coast
	-- {area:99} Rebel Camp · {area:301} The Savage Coast · {area:310} Crystalvein Mine
	-- plural, as words: Crystal Spine Basilisks = {npc:689} Crystal Spine Basilisk · Lesser Water Elementals = {npc:691} Lesser Water Elemental
	["Follow the northern jungle south-west from {area:99} to the {area:301}: the Crystal Spine Basilisks around the {area:310} drop the shards, and the haunted island lies just off the coast south-west of the mine (just reach its edge). Careful: its Lesser Water Elementals are 36-37: don't stay."] = "",
	["The haunted island"] = "Остров духов",

	-- Step 26: Booty Bay
	-- {area:35} Booty Bay
	["Hearth back to {area:35}."] = "",
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside"] = "{npc:2495}, внутри",
	-- {npc:2495} Drizzlik
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["{npc:2495}: the Snapjaw Crocolisks, on the second loop"] = "",
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, наверху",
	-- {npc:737} Kebok
	["{npc:737}'s Bloodscalp ears wait for the second Stranglethorn loop: keep the quest."] = "Уши Кровавого Скальпа для NPC {npc:737} ждут второго круга по Тернистой долине: сохраните задание.",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}: the water elementals rise around the haunted island, on the second loop"] = "",

	-- Step 27: Fly to Stormwind
	-- {zone:1453} Stormwind
	["Fly to {zone:1453}"] = "Лететь в {zone:1453}",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "Распорядитель полетов: {area:35}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back south past Nesingwary: Panthers and Stranglethorn Raptors run in the clearings west of the camp toward the coast; the elder tigers hold the hills south-west."] = "Назад на юг мимо Эрнестуэя: пантеры и ящеры Тернистой долины бегают по полянам к западу от лагеря в сторону побережья; старые тигры занимают холмы на юго-западе.",
	-- ["Bloodscalp trolls"] = "Тролли из племени Кровавого Скальпа",
	-- ["Boat to {area:35}"] = "Корабль: {area:35}",
	-- ["Class training"] = "Обучение классовым навыкам",
	-- ["Down to {area:35}"] = "Вниз: {area:35}",
	-- ["East of Zul'Kunda"] = "К востоку от Зул'Кунды",
	-- ["Fly from {area:150} to {area:1537} and train."] = "Летите в {area:1537} (вылет: {area:150}) и обучитесь.",
	-- ["Fly to {area:415}"] = "Летите сюда: {area:415}",
	-- ["Fly to {area:42}: {npc:1573} in {area:1537}'s {object:32372}, or {npc:352} in {zone:1453}'s {object:2096}."] = "Летите в поселок {area:42}: {npc:1573} ({area:1537}, {object:32372}) или {npc:352} ({zone:1453}, {object:2096}).",
	-- ["Fly to {area:467}"] = "Летите в {area:467}",
	-- ["Follow the main road south the length of the jungle, past the {object:3202} turn-off, to {area:35} on the southern cape."] = "Идите по главной дороге на юг через все джунгли, мимо поворота на {object:3202}, до южного мыса: {area:35}.",
	-- ["Follow the main road south the length of the jungle, past the {object:3202} turn-off, to {area:35} on the southern cape. Bind your hearthstone at the inn: it is your way back here from Nesingwary's camp at the end of the jungle loop."] = "Идите по главной дороге на юг через все джунгли, мимо поворота на {object:3202}, до южного мыса: {area:35}. Привяжите камень возвращения в таверне: так вы вернетесь сюда из лагеря Несингвари в конце круга по джунглям.",
	-- ["Follow the west coast north; the haunted island lies off the shore west of Nesingwary's camp. Just reach it."] = "Идите вдоль западного побережья на север; остров духов лежит у берега к западу от лагеря Эрнестуэя. Достаточно добраться до него.",
	-- ["For Archmage Ansirem in {zone:1416}"] = "Для верховного мага Ансарема (зона {zone:1416})",
	-- ["From {area:108} the way leads south out of {zone:1436} into Stranglethorn's north-west, to the {area:310} near the coast; the Crystal Spine Basilisks around it drop the shards.\nThe haunted island lies just off the coast south-west of the mine: just reach its edge. Careful: its Lesser Water Elementals are 36-37: don't stay. The Bloodscalp ruins of Zul'Kunda to the north wait for the second Stranglethorn loop."] = "От места {area:108} путь ведет на юг из зоны {zone:1436} в северо-запад Тернистой долины, к месту {area:310} у побережья; хрустальные василиски вокруг него роняют осколки.\nОстров с призраками лежит у побережья к юго-западу от рудника: достаточно добраться до его края. Осторожно: младшие элементали воды там 36-37 уровня – не задерживайтесь. Руины Кровавого Скальпа Зул'Кунда к северу ждут второго круга по Тернистой долине.",
	-- ["From {area:415} head north-west into the hills: the {quest:1738} is a glowing tree north of the road to {area:413}. If you took {quest:65602}, the {item:190309} lies in a house among the trees north of {area:413} (26.6,22.0): light the {item:190307} from the table outside at a campfire and throw it onto the archaeologist's cart outside the house, which draws the figure in the house away so you can take the figurine upstairs. Then take the road west to Stonetalon."] = "От места {area:415} идите на северо-запад в холмы: {quest:1738} – светящееся дерево к северу от дороги к месту {area:413}. Если вы взяли задание {quest:65602}, {item:190309} лежит в доме среди деревьев к северу от места {area:413} (26.6,22.0): зажгите {item:190307} со стола снаружи у костра и бросьте его на тележку археолога у дома – это отвлечет фигуру в доме, и вы сможете забрать статуэтку наверху. Затем по дороге на запад к Когтистым горам.",
	-- ["From {zone:1431} take the road south into Stranglethorn; the hunters' tents stand just west of the road past the {area:99} turn-off."] = "Из зоны {zone:1431} идите по дороге на юг в Тернистую долину; палатки охотников стоят сразу к западу от дороги, за поворотом к лагерю ({area:99}).",
	-- ["Gluggle (37, rare) on the coast west of camp drops the {item:4614}: four levels over you, leave him unless you are grouped"] = "Барабуль (37, редкий) на побережье к западу от лагеря роняет предмет {item:4614}: он на четыре уровня выше вас, не трогайте его без группы",
	-- ["Gluggle, a rare murloc on the coast west of camp, drops the {item:4614}: take it if you meet him"] = "Барабуль, редкий мурлок на побережье к западу от лагеря, роняет предмет {item:4614}: заберите его, если встретите",
	-- ["Headshrinkers stand deeper in the compound; the Commandos lurk stealthed around it and in the cave. Pick up Green Hills pages as they drop."] = "Охотники за головами Курцена стоят в глубине лагеря; коммандо Курцена прячутся в незаметности вокруг него и в пещере. Подбирайте выпавшие страницы «Зеленых холмов».",
	-- ["Herod's records lie in a hut on the compound's west side; his strongbox sits farther east, by the cave mouth."] = "Записи Герода лежат в хижине на западной стороне лагеря; его сундук стоит дальше на востоке, у входа в пещеру.",
	-- ["Loop through the troll ruins of the north and centre: each holds one stone tablet of the troll legends. Shadowmaw Panthers prowl stealthed in the jungle around them; the Venture Co. camp on {area:37} carries the Tumbled Crystals."] = "Обойдите по кругу руины троллей на севере и в центре: в каждых лежит одна каменная табличка с легендами троллей. В джунглях вокруг них в незаметности рыщут тенебрюхие пантеры; упавшие кристаллы носят члены Торговой компании из лагеря у озера ({area:37}).",
	-- ["North to {area:100}"] = "На север: {area:100}",
	-- ["Panthers, raptors and elder tigers"] = "Пантеры, ящеры и старые тигры",
	-- ["River Crocolisks swim the river by the {area:99}."] = "Речные кроколиски плавают в реке у места {area:99}.",
	-- ["Skullsplitter trolls"] = "Тролли из племени Дробителей Черепов",
	-- ["Snapjaw Crocolisks"] = "Кроколиски-хрустогрызы",
	-- ["Snapjaw Crocolisks bask on the shore and islands along the coast north of {area:35}."] = "Кроколиски-хрустогрызы греются на берегу и островах вдоль побережья к северу от бухты ({area:35}).",
	-- ["Take the road north; the camp sits in the hills to the west.\n{npc:738} offers {quest:215} only while he is out of the camp: about every half hour he walks down the path to the road, where two Kurzen's Agents ambush him. Help him kill them and take the quest at once, before he walks back up. He isn't there? Leave it: the guide passes {quest:200}, which follows from it, as well."] = "Идите по дороге на север; лагерь – в холмах к западу.\n{npc:738} предлагает задание {quest:215}, только пока находится вне лагеря: примерно раз в полчаса он спускается по тропе к дороге, где на него из засады нападают двое посланников Курцена. Помогите ему убить их и сразу возьмите задание, пока он не ушел обратно наверх. Его там нет? Оставьте задание: гайд пропустит и {quest:200}, которое из него следует.",
	-- ["Take the road north; {npc:738} patrols it, the camp sits in the hills to the west."] = "Идите по дороге на север; {npc:738} патрулирует ее, лагерь – в холмах к западу.",
	-- ["Take the road north; {npc:738} stands on it, the camp sits in the hills to the west."] = "Идите по дороге на север; {npc:738} стоит на ней, лагерь – в холмах к западу.",
	-- ["The Bloodscalp trolls hold the ruins on the coast west of Nesingwary's camp."] = "Тролли из племени Кровавого Скальпа занимают руины на побережье к западу от лагеря Эрнестуэя.",
	-- ["The Kurzen rebels hold the camp east of the {area:99}; work its outer edge, where Jungle Fighters and Medicine Men stand, and loot the supply crates by the tents. {quest:200}'s records lie in a hut on the compound's west side. Careful: Kurzen Elites and Witch Doctors (36) hold the compound's eastern half, by the cave: stay on its west side."] = "Повстанцы Курцена занимают лагерь к востоку от места {area:99}; действуйте по его внешнему краю, где стоят партизаны и целители Курцена, и обыскивайте ящики с припасами у палаток. Записи для задания «{quest:200}» лежат в хижине в западной части лагеря. Осторожно: элитные бойцы и знахари Курцена (36) удерживают восточную половину лагеря у пещеры: держитесь западной стороны.",
	-- ["The Skullsplitter trolls hold the ruins east of the road between Nesingwary and {object:3202}."] = "Тролли из племени Дробителей Черепов занимают руины к востоку от дороги между лагерем Эрнестуэя и местом {object:3202}.",
	-- ["The adult tigers prowl the hills just south and west of the camp."] = "Взрослые тигры рыщут по холмам сразу к югу и западу от лагеря.",
	-- ["The elder tigers come later, on the way back from the {area:99}"] = "Старые тигры – позже, на обратном пути от лагеря ({area:99})",
	-- ["The elder tigers next are 34-35: short of 33.2? Keep on the Kurzen Jungle Fighters and Medicine Men around the compound's outer edge until level 33.2. Or, with a group, run the {area:796} dungeon (Library) instead."] = "Старые тигры дальше – 34-35 уровня: не хватает до 33.2? Бейте партизан Курцена и знахарей по внешнему краю лагеря до уровня 33.2. Или с группой пройдите вместо этого подземелье {area:796} (Библиотека).",
	-- ["The jungle ruins"] = "Руины в джунглях",
	-- ["The ore drops from Drywhisker kobolds in {zone:1417}"] = "Руда падает с кобольдов из племени Сухоусов (зона {zone:1417})",
	-- ["The road to {area:608}"] = "Дорога: {area:608}",
	-- ["Thorsen patrols the road north of camp, toward the {area:99}."] = "Торсен патрулирует дорогу к северу от лагеря, в сторону места {area:99}.",
	-- ["Walk back north; the {area:310} lies west of the road in the middle of the jungle. The Crystal Spine Basilisks there drop the shards."] = "Идите назад на север; {area:310} – к западу от дороги, в середине джунглей. Осколки падают с хрустальных василисков, которые там водятся.",
	-- ["Warlocks fly to {area:415} for the {quest:1738}, on the way west."] = "Чернокнижники летят в {area:415} за заданием «{quest:1738}» по пути на запад.",
	-- ["You know the {area:467} flight: it lands closer to {zone:1443} than {area:415} does. From the peak, follow the road south through the mountains to the {area:465}."] = "Вам известен маршрут полета в {area:467}: он ближе к зоне {zone:1443}, чем {area:415}. От пика идите по дороге на юг через горы до места {area:465}.",
	-- ["grind on {npc:937}"] = "убивайте: {npc:937}",
	-- ["keep it: {npc:729} (37) comes in the 40-50 Stranglethorn guide, at about 41"] = "сохраните его: {npc:729} (37) будет в гайде 40-50 по Тернистой долине, примерно на 41 уровне",
	-- ["{area:1537} has no druid trainer: take the {area:2257} from {object:171524} to {zone:1453} and train with {npc:5504}."] = "В городе {area:1537} нет учителя друидов: в районе {object:171524} сядьте на поезд ({area:2257}) до города {zone:1453} и обучитесь у NPC {npc:5504}.",
	-- ["{area:442} flight master"] = "Распорядитель полетов: {area:442}",
	-- ["{item:190309}, north of {area:413}"] = "{item:190309}, к северу (ориентир: {area:413})",
	-- ["{npc:2859}, on the top floor by the docks"] = "{npc:2859} – на верхнем этаже у причалов",
	-- ["{npc:715}, from {zone:1441}"] = "{npc:715}: из зоны {zone:1441}",
	-- ["{npc:716} collects the {item:2755}: the pages drop from almost every humanoid in the jungle. Turn the pages into chapters as you go."] = "{npc:716} собирает страницы ({item:2755}): они падают почти со всех гуманоидов в джунглях. По ходу дела собирайте из страниц главы.",
	-- ["{npc:729} and the Lashtail raptors"] = "{npc:729} и ящеры-кнутохвосты",
	-- ["{npc:729}, the great tiger, lairs on the hilltop south-west of the camp; Lashtail Raptors run south of it, along the way to {area:35}."] = "{npc:729}, огромный тигр, живет на вершине холма к юго-западу от лагеря; ящеры-кнутохвосты бегают к югу от него, по пути в {area:35}.",
	-- ["{npc:737}, in the tavern"] = "{npc:737} – в таверне",
	-- ["{npc:770}: for {npc:773} in {area:35}, later in this guide"] = "{npc:770}: для NPC {npc:773} ({area:35}), позже в этом гайде",
	-- ["{npc:773}, in the tavern; upstairs"] = "{npc:773} – в таверне; наверху",
	-- ["{object:661516}, a looted crate west of Nesingwary's camp: the Stolen Shipments lie in the Bloodscalp ruins on the coast, for the second Stranglethorn loop"] = "{object:661516} – разграбленный ящик к западу от лагеря Несингвари: украденные грузы лежат в руинах Кровавого Скальпа на побережье, для второго круга по Тернистой долине",
	-- ["{quest:207}: four troll legends"] = "{quest:207}: четыре легенды троллей",
}
