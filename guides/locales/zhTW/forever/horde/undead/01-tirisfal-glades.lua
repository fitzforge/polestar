-- Chinese (traditional) (zhTW): the guide forever/horde/undead/01-tirisfal-glades (forever/horde/undead/01-tirisfal-glades.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Undertaker Mordo
	-- {area:154} Deathknell · {npc:1568} Undertaker Mordo
	["You rise in the crypt at the south end of {area:154}. {npc:1568} waits just outside."] = "你在{area:154}南端的墓穴中甦醒。{npc:1568}就在外面等著。",

	-- Step 2: Shadow Priest Sarvis
	-- {area:154} Deathknell
	["Follow the path north into {area:154}; Sarvis stands in front of the church."] = "沿著小路向北進入{area:154}；薩維斯站在教堂前。",
	["Inside"] = "在裡面",

	-- Step 3: Mindless Zombies
	-- plural, as words: Mindless Zombies = {npc:1501} Mindless Zombie
	["Mindless Zombies"] = "無腦的殭屍",
	["The zombies shamble around the graveyard and the houses just east of the church."] = "殭屍在墓地和教堂東邊的房屋周圍蹣跚而行。",

	-- Step 4: Shadow Priest Sarvis
	-- {npc:1569} Shadow Priest Sarvis · {npc:244808} Aramis Hammerhand
	["{npc:1569}: the scroll for {npc:244808}"] = "{npc:1569}：給{npc:244808}的卷軸",
	-- {npc:1661} Novice Elreth
	["{npc:1661}, beside the church; inside"] = "{npc:1661}，在教堂旁；在裡面",
	-- {npc:2119} Dannal Stern
	["{npc:2119}, the warrior trainer; inside"] = "{npc:2119}，戰士訓練師；在裡面",
	-- {npc:2122} David Trias
	["{npc:2122}, the rogue trainer"] = "{npc:2122}，盜賊訓練師",
	-- {npc:2123} Dark Cleric Duesten
	["{npc:2123}, the priest trainer in the church"] = "{npc:2123}，教堂裡的牧師訓練師",
	-- {npc:2124} Isabella
	["{npc:2124}, the mage trainer, in the church"] = "{npc:2124}，法師訓練師，在教堂裡",
	-- {npc:2126} Maximillion
	["{npc:2126}, the warlock trainer"] = "{npc:2126}，術士訓練師",
	-- {area:154} Deathknell
	["The {area:154} trainers stand around the church"] = "{area:154}的訓練師們在教堂周圍",

	-- Step 5: Injured Deathguard
	-- {quest:90902} Rediscovering the Light · {npc:259377} Injured Deathguard · {spell:635} Holy Light
	["{quest:90902}: the {npc:259377} lie around the church. Heal five of them with {spell:635}."] = "{quest:90902}：{npc:259377}躺在教堂周圍。用{spell:635}治療其中五名。",

	-- Step 6: Deathknell: kill these as you meet them
	-- {area:154} Deathknell
	["{area:154}: kill these as you meet them"] = "{area:154}：遇到就殺",
	-- {area:154} Deathknell · {npc:1661} Novice Elreth
	-- plural, as words: Rattlecage Skeletons = {npc:1890} Rattlecage Skeleton · Young Scavengers = {npc:1508} Young Scavenger · Ragged Scavengers = {npc:1509} Ragged Scavenger · Mangy Duskbats = {npc:1513} Mangy Duskbat
	["Rattlecage Skeletons wander the ruined houses in the north half of {area:154}. Young Scavengers and Duskbats roam all around the village; the Ragged Scavengers and Mangy Duskbats are on its east side. {npc:1661} wants their paws and wings: kill them as you meet them while you clear the skeletons."] = "斷骨骷髏在{area:154}北半部的廢墟房屋間遊蕩。小食腐狼和夜行蝙蝠在村莊各處遊蕩；蓬毛食腐狼和癩皮夜行蝙蝠在村莊東側。{npc:1661}要牠們的爪子和翅膀：清理骷髏時遇到就殺。",

	-- Step 7: Back to the church
	["Back to the church"] = "回到教堂",
	-- {npc:1661} Novice Elreth
	["{npc:1661}, inside"] = "{npc:1661}，在裡面",
	-- {npc:244808} Aramis Hammerhand · {spell:635} Holy Light · {npc:259377} Injured Deathguard
	["{npc:244808}: {spell:635}, once five {npc:259377} are healed"] = "{npc:244808}：治癒五名{npc:259377}後獲得{spell:635}",
	-- {npc:1569} Shadow Priest Sarvis
	["{npc:1569}, inside"] = "{npc:1569}，在裡面",
	-- {npc:244808} Aramis Hammerhand
	["{npc:244808}, inside"] = "{npc:244808}，在裡面",
	-- {npc:1570} Executor Arren
	["{npc:1570}, in the church"] = "{npc:1570}，在教堂裡",

	-- Step 8: Scavenging Deathknell
	-- {object:164662} Equipment Boxes · {area:154} Deathknell
	["The {object:164662} lie beside the ruined houses in the north of {area:154}."] = "{object:164662}在{area:154}北部的廢墟房屋旁。",

	-- Step 9: Back to Deathknell
	-- {area:154} Deathknell
	["Back to {area:154}"] = "返回{area:154}",

	-- Step 10: The Frightened Paladin
	-- {npc:246143} Frightened Paladin
	["The {npc:246143}"] = "{npc:246143}",
	-- {quest:91208} Coming to Terms · {npc:246143} Frightened Paladin · {area:155} Night Web's Hollow
	["{quest:91208}: the {npc:246143} fled into the hills west of the church, on the way to {area:155}."] = "{quest:91208}：{npc:246143}逃到了教堂西邊的山丘上，就在前往{area:155}的路上。",
	-- {npc:246143} Frightened Paladin
	["Offer aid to the {npc:246143}"] = "向{npc:246143}伸出援手",

	-- Step 11: Night Web's Hollow
	-- {npc:271961} Webbed Forsaken
	-- plural, as words: Young Night Web Spiders = {npc:1504} Young Night Web Spider · Night Web Spiders = {npc:1505} Night Web Spider
	["Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the cocooned {npc:271961} are inside.\nCareful: A low-level character can die quickly if it pulls several Night Web Spiders in the cave at the same time."] = "向西去山洞。小夜網蜘蛛在外面；夜網蜘蛛和被繭包裹的{npc:271961}在裡面。\n注意：低階角色如果同時引到洞裡幾隻夜網蜘蛛，很容易死。",
	["Below ground"] = "地下",
	["attack the cocoons inside the cave to free them; below ground"] = "在洞內攻擊繭子來解救他們；在地下",
	-- {npc:271961} Webbed Forsaken
	["Free the {npc:271961}"] = "解救{npc:271961}",

	-- Step 13: The Scarlet farm
	["The Scarlet farm"] = "血色十字軍農場",
	-- {area:154} Deathknell · {npc:1919} Samuel Fipps · {quest:6395} Marla's Last Wish
	-- plural, as words: Scarlet Converts = {npc:1506} Scarlet Convert
	["The Scarlet Converts and Initiates hold the farm east of {area:154}. {npc:1919} wanders between the farmhouses: his remains are for {quest:6395}."] = "血色信徒和血色新兵佔據{area:154}東邊的農場。{npc:1919}在農舍之間遊蕩：他的遺骸用於{quest:6395}。",
	-- {item:16333} Samuel's Remains · {npc:1919} Samuel Fipps
	["{item:16333}, from {npc:1919}"] = "{item:16333}，來自{npc:1919}",

	-- Step 14: Marla's Grave
	-- {object:178090} Marla's Grave · {area:154} Deathknell
	["{object:178090} is in the {area:154} graveyard, beside the church."] = "{object:178090}在{area:154}的墓地，教堂旁邊。",

	-- Step 16: Meven Korgal
	-- {npc:1667} Meven Korgal
	["{npc:1667} stands at the south end of the Scarlet farm.\nCareful: He is flanked by two Scarlet guards, one a convert and the other an initiate, who may join the fight."] = "{npc:1667}站在血色農場南端。\n注意：他兩側有兩名血色衛兵，一個是皈依者，另一個是見習者，他們可能會加入戰鬥。",

	-- Step 18: Dark Cleric Duesten
	-- {npc:2123} Dark Cleric Duesten · {npc:2129} Dark Cleric Beryl · {area:159} Brill · {spell:613} Lesser Heal
	["{npc:2123}, the priest trainer in the church, sends you to {npc:2129} in {area:159}. Train {spell:613} (Rank 2) from him now: the wounded guard Beryl sends you to needs it."] = "{npc:2123}，教堂裡的牧師訓練師，會派你去找{area:159}的{npc:2129}。現在就向他學習{spell:613}（等級2）：貝瑞爾派你去找的那名受傷衛兵需要它。",
	-- {npc:2123} Dark Cleric Duesten · {npc:2129} Dark Cleric Beryl · {area:159} Brill
	["{npc:2123}: for {npc:2129} in {area:159}"] = "{npc:2123}：給{area:159}的{npc:2129}",

	-- Step 19: Solliden Farmstead
	-- {area:154} Deathknell · {npc:6784} Calvin Montague · {area:156} Solliden Farmstead · {npc:1519} Deathguard Simmer
	["Leave {area:154} by the road north-east. {npc:6784} stands by the farmhouse at the {area:156}; {npc:1519} stands by the road just past it."] = "沿著東北方的道路離開{area:154}。{npc:6784}站在{area:156}的農舍旁；{npc:1519}站在過了農舍不遠的路旁。",

	-- Step 20: Level 6
	["Level 6"] = "等級6",
	-- plural, as words: Tirisfal Farmers = {npc:1934} Tirisfal Farmer · Scarlet Warriors = {npc:1535} Scarlet Warrior · Decrepit Darkhounds = {npc:1547} Decrepit Darkhound
	["Top up here to level 6 before the pumpkins: the Tirisfal Farmers and Scarlet Warriors in the fields are 6-7. The Decrepit Darkhounds (5-6) roam the hills just east of the farm."] = "打南瓜前先在這裡練到等級6：田裡的提里斯法農夫和血色戰士是6-7級。衰老的黑暗犬（5-6）在農場東邊的山丘上遊蕩。",
	-- {npc:1547} Decrepit Darkhound
	["grind on {npc:1547}"] = "刷{npc:1547}",

	-- Step 21: Tirisfal Pumpkins
	-- plural, as words: Tirisfal Pumpkins = {object:375} Tirisfal Pumpkin
	["Tirisfal Pumpkins"] = "提里斯法南瓜",
	-- {npc:1936} Farmer Solliden
	["The pumpkins grow in the Scarlet-held fields just north-west of the farmhouse.\nCareful: Farmers stand close to the pumpkins, so you can pull more than one at once. Scarlet mobs are found around the edges of the farm and a bit to the northwest. {npc:1936} (8, rare) walks the field."] = "南瓜長在農舍西北邊由血色十字軍佔據的田裡。\n小心：農夫站得離南瓜很近，可能一次拉到不只一隻。血色十字軍的怪物在農場周圍和偏西北一點的地方。{npc:1936}（8，稀有）在田裡走動。",

	-- Step 22: Gordo
	-- {npc:10666} Gordo · {area:166} Cold Hearth Manor · {area:159} Brill · {item:12737} Gloom Weed
	["{npc:10666}, the big abomination, walks the road from here east past {area:166} almost to {area:159}, and back: if he isn't at the arrow, follow the road east until you meet him. The {item:12737} grows along the road around him."] = "{npc:10666}這隻大憎惡沿路從這裡向東經過{area:166}直到接近{area:159}，再折返：如果他不在箭頭處，就沿路向東走直到遇見他。{item:12737}生長在他附近的路邊。",

	-- Step 23: Deathguard Dillinger
	-- {npc:1496} Deathguard Dillinger · {npc:1742} Deathguard Bartholomew · {area:159} Brill
	["{npc:1496} and {npc:1742} stand at the west end of {area:159}, where the road from Solliden comes in."] = "{npc:1496}和{npc:1742}站在{area:159}西端，也就是從索利丹過來的路入口處。",
	-- {npc:1742} Deathguard Bartholomew
	["{npc:1742}, beside Dillinger"] = "{npc:1742}，在迪林傑旁邊",

	-- Step 24: Junior Apothecary Holland
	-- {area:159} Brill
	["Holland walks around the north side of {area:159}, a few steps from Dillinger."] = "霍蘭在{area:159}北側走動，離迪林傑只有幾步遠。",
	-- {npc:10665} Junior Apothecary Holland · {area:159} Brill
	["{npc:10665} walks around {area:159}: look inside the circle on the map"] = "{npc:10665}在{area:159}一帶走動：看地圖圓圈內",

	-- Step 25: Dry Branches
	["Dry Branches"] = "乾樹枝",
	-- {area:159} Brill · {npc:36} Harvest Golem
	["The Dry Branches lie on the ground around the west edge of {area:159} — stay along this north-west loop clear of the {npc:36} to the south."] = "",

	-- Step 26: Eleanor Shackleton
	-- {area:159} Brill · {zone:1458} Undercity
	["Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, east of {area:159} for fishing, at Linnea's camp, or in the {zone:1458} in the next guide."] = "艾莉諾在城鎮西南邊不遠處紮營。學會一項專業後，她還會提供該專業的露營 101，由其訓練師接收：在{area:159}、釣魚在{area:159}東邊、在琳妮婭的營地，或在下一份指南中的{zone:1458}。",
	-- {spell:1229451} Boosted Rest
	["/sit by her campfire until you get {spell:1229451}"] = "在她的營火旁/sit，直到獲得{spell:1229451}",

	-- Step 27: Camping 101: First Aid
	-- {npc:5759} Nurse Neela · {skill:129} First Aid
	["{npc:5759} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:129}技能達到20後，{npc:5759}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:5759} Nurse Neela
	["Eleanor: for {npc:5759}"] = "艾莉諾：給{npc:5759}",

	-- Step 28: Camping 101: Enchanting
	-- {npc:5695} Vance Undergloom · {skill:333} Enchanting
	["{npc:5695} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:333}技能達到20後，{npc:5695}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:5695} Vance Undergloom
	["Eleanor: for {npc:5695}"] = "艾莉諾：給{npc:5695}",

	-- Step 29: Camping 101: Herbalism
	-- {npc:2114} Faruza · {skill:182} Herbalism
	["{npc:2114} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:182}技能達到20後，{npc:2114}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:2114} Faruza
	["Eleanor: for {npc:2114}"] = "艾莉諾：給{npc:2114}",

	-- Step 30: Camping 101: Alchemy
	-- {npc:2132} Carolai Anise · {skill:171} Alchemy
	["{npc:2132} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:171}技能達到20後，{npc:2132}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:2132} Carolai Anise
	["Eleanor: for {npc:2132}"] = "艾莉諾：給{npc:2132}",

	-- Step 31: Camping 101: Skinning
	-- {npc:6289} Rand Rhobart · {skill:393} Skinning
	["{npc:6289} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:393}技能達到20後，{npc:6289}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:6289} Rand Rhobart
	["Eleanor: for {npc:6289}"] = "艾莉諾：給{npc:6289}",

	-- Step 32: Camping 101: Leatherworking
	-- {npc:3549} Shelene Rhobart · {skill:165} Leatherworking
	["{npc:3549} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:165}技能達到20後，{npc:3549}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:3549} Shelene Rhobart
	["Eleanor: for {npc:3549}"] = "艾莉諾：給{npc:3549}",

	-- Step 33: Camping 101: Tailoring
	-- {npc:3523} Bowen Brisboise · {skill:197} Tailoring
	["{npc:3523} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:197}技能達到20後，{npc:3523}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:3523} Bowen Brisboise
	["Eleanor: for {npc:3523}"] = "艾莉諾：給{npc:3523}",

	-- Step 34: Camping 101: Mining
	-- {npc:4598} Brom Killian
	["Eleanor: for {npc:4598}"] = "艾莉諾：給{npc:4598}",

	-- Step 35: Camping 101: Blacksmithing
	-- {npc:4605} Basil Frye
	["Eleanor: for {npc:4605}"] = "艾莉諾：給{npc:4605}",

	-- Step 36: Camping 101: Engineering
	-- {npc:4586} Graham Van Talen
	["Eleanor: for {npc:4586}"] = "艾莉諾：給{npc:4586}",

	-- Step 37: Camping 101: Fishing
	-- {npc:5690} Clyde Kellen · {skill:356} Fishing
	["{npc:5690} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:356}技能達到20時，{npc:5690}會接收它：在此之前採集或製作，指南同時繼續進行。",
	-- {npc:5690} Clyde Kellen
	["Eleanor: for {npc:5690}"] = "艾莉諾：交給{npc:5690}",

	-- Step 38: Brill
	-- {npc:1518} Apothecary Johaan · {npc:1515} Executor Zygand · {npc:1499} Magistrate Sevren
	["{npc:1518} is in the apothecary's house on the west side of the square, {npc:1515} in front of the inn with the Wanted poster beside him, {npc:1499} in the town hall on the square's north side. The inn comes last, in one go."] = "{npc:1518}在廣場西側的藥劑師房子裡，{npc:1515}在旅店前，旁邊有通緝告示，{npc:1499}在廣場北側的市政廳裡。旅店放在最後，一次完成。",
	-- {npc:1518} Apothecary Johaan
	["{npc:1518}, inside"] = "{npc:1518}，在裡面",
	-- {npc:246152} Shari Stilwell
	["{npc:246152}, the Paladin trainer"] = "{npc:246152}，聖騎士訓練師",
	-- {npc:1515} Executor Zygand
	["{npc:1515}, in front of the inn"] = "{npc:1515}，在旅店前",
	-- {npc:1499} Magistrate Sevren
	["{npc:1499}, in the town hall"] = "{npc:1499}，在市政廳裡",

	-- Step 39: Faruza
	-- {npc:2114} Faruza · {quest:97957} Camping 101: Herbalism
	["{npc:2114}, beside Johaan: {quest:97957}"] = "{npc:2114}，在喬漢旁邊：{quest:97957}",

	-- Step 40: Carolai Anise
	-- {npc:2132} Carolai Anise · {quest:97951} Camping 101: Alchemy
	["{npc:2132}, beside Johaan: {quest:97951}"] = "{npc:2132}，在喬漢旁邊：{quest:97951}",

	-- Step 41: Carolai Anise
	-- {npc:2132} Carolai Anise · {area:159} Brill
	["From level 7 {npc:2132}, beside Johaan in the apothecary's house, offers her elixir quest; below 7 it waits for the next {area:159} visit."] = "從7級起，藥劑師屋裡約安身旁的{npc:2132}會給她的藥劑任務；沒到7級就等下次來{area:159}時再接。",
	-- {npc:2132} Carolai Anise
	["{npc:2132}, beside Johaan; inside"] = "{npc:2132}，在喬漢旁邊；在裡面",

	-- Step 42: Discipline
	-- {item:286176} Executor's Motivator
	["Use the {item:286176} on five idle Deathguards around town"] = "對城鎮周圍五名閒置的亡靈衛兵使用{item:286176}",

	-- Step 44: Gallows' End Tavern
	-- {npc:5688} Innkeeper Renee · {npc:265944} William Pickman · {npc:1931} Captured Scarlet Zealot · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Everything here is inside the inn, through its door on the south side: {npc:5688} at the bar, {npc:265944} at the north end of the ground floor, the {npc:1931} in the cellar under that end, and {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) upstairs: take the stairs inside, the arrow cannot tell the floors apart."] = "這裡的一切都在旅店裡，從南側的門進入：{npc:5688}在吧檯，{npc:265944}在一樓北端，{npc:1931}在那一端下方的地窖裡，{npc:2128}（法師）、{npc:2129}（牧師）、{npc:2127}（術士）和{npc:2130}（盜賊）在樓上：從室內樓梯上去，箭頭無法區分樓層。",
	-- {npc:265944} William Pickman
	["{npc:265944}, at the inn's north end: Camping 101 asks you to learn it"] = "{npc:265944}，在旅店北端：野營入門需要你學會它",

	-- Step 45: The cellar stairs
	["The cellar stairs"] = "地窖樓梯",
	-- {npc:1931} Captured Scarlet Zealot
	["The {npc:1931} is in the cellar under the inn's north end. The stairs down start at the west side of that end: go down them, then turn east to him."] = "{npc:1931}在旅店北端下方的地窖裡。向下的樓梯從那一端西側開始：走下樓梯，然後向東轉去找他。",

	-- Step 46: Gallows' End Tavern
	-- {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call · {npc:2131} Austil de Mon
	["Back up from the cellar: {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) are upstairs, {npc:2131} (warriors) on the ground floor; take the stairs inside, the arrow cannot tell the floors apart."] = "從地窖返回樓上：{npc:2128}（法師）、{npc:2129}（牧師）、{npc:2127}（術士）和{npc:2130}（潛行者）在樓上，{npc:2131}（戰士）在一樓；從室內樓梯上去，箭頭無法區分樓層。",
	-- {npc:1931} Captured Scarlet Zealot
	["The {npc:1931}, in the inn's cellar"] = "{npc:1931}，在旅店地下室",
	-- {area:159} Brill · {npc:2131} Austil de Mon · {npc:246152} Shari Stilwell
	["The {area:159} trainers are in the inn ({npc:2131} downstairs, the rest upstairs); {npc:246152}, the Paladin trainer, by the square"] = "{area:159}的訓練師都在旅店裡（{npc:2131}在一樓，其餘在樓上）；聖騎士訓練師{npc:246152}在廣場旁",
	-- {npc:2129} Dark Cleric Beryl
	["{npc:2129}, upstairs"] = "{npc:2129}，在樓上",

	-- Step 47: Nurse Neela
	-- {npc:5759} Nurse Neela · {quest:97955} Camping 101: First Aid
	["{npc:5759}, by the bar: {quest:97955}"] = "{npc:5759}，在吧台旁：{quest:97955}",

	-- Step 49: Coleman Farthing and Gretchen Dedmar
	-- {npc:1500} Coleman Farthing · {npc:1521} Gretchen Dedmar
	["{npc:1500} and {npc:1521}"] = "{npc:1500}和{npc:1521}",
	-- {npc:1500} Coleman Farthing · {npc:1521} Gretchen Dedmar · {area:159} Brill
	["Still in the inn: from level 7 {npc:1500} on the ground floor and {npc:1521} upstairs offer their quests; below 7 they wait for the next {area:159} visit."] = "還在旅店裡：從7級起，一樓的{npc:1500}和樓上的{npc:1521}會給各自的任務；沒到7級就等下次來{area:159}時再接。",
	-- {npc:1500} Coleman Farthing
	["{npc:1500}, in the inn"] = "{npc:1500}，在旅店裡",
	-- {npc:1521} Gretchen Dedmar
	["{npc:1521}, upstairs"] = "{npc:1521}，在樓上",

	-- Step 50: Deathguard Linnea's camp
	-- {npc:1495} Deathguard Linnea
	["{npc:1495}'s camp"] = "{npc:1495}的營地",
	-- {area:159} Brill · {npc:3549} Shelene Rhobart
	["Follow the road south-east from {area:159} past the zeppelin towers. Linnea, Kristof and {npc:3549} camp by the road."] = "沿著道路從{area:159}向東南經過飛艇塔。林奈、克里斯多夫和{npc:3549}在路旁紮營。",
	-- {npc:251001} Deathguard Kristof
	["Ask {npc:251001} for his report"] = "向{npc:251001}索取報告",

	-- Step 51: Rand Rhobart
	-- {npc:6289} Rand Rhobart · {npc:3549} Shelene Rhobart · {quest:97960} Camping 101: Skinning
	["{npc:6289}, beside {npc:3549}: {quest:97960}"] = "{npc:6289}，在{npc:3549}旁邊：{quest:97960}",

	-- Step 53: Deathguard Dillinger
	-- {area:159} Brill
	["Back up the road and through {area:159} to its west end."] = "沿路回去，穿過{area:159}走到它的西端。",
	-- {npc:1496} Deathguard Dillinger
	["Ask {npc:1496} for his report"] = "向{npc:1496}索取報告",

	-- Step 54: Cold Hearth Manor: kill these as you meet them
	-- {area:166} Cold Hearth Manor
	["{area:166}: kill these as you meet them"] = "{area:166}：遇到就殺",
	-- {npc:1525} Rotting Dead · {area:159} Brill · {npc:10666} Gordo · {npc:3549} Shelene Rhobart
	-- plural, as words: Ravaged Corpses = {npc:1526} Ravaged Corpse · Decrepit Darkhounds = {npc:1547} Decrepit Darkhound
	["{npc:1525} and Ravaged Corpses shamble through the fields just west of {area:159}; Decrepit Darkhounds roam there and on west along the road toward {npc:10666}. Johaan wants their blood, {npc:3549} their hides."] = "{npc:1525}和殘破的屍體在{area:159}以西的田野裡蹣跚；衰老的黑暗獵犬在那裡以及再往西、朝{npc:10666}方向的路上一帶遊蕩。約安要它們的血，{npc:3549}要毛皮。",

	-- Step 55: Bowen Brisboise
	-- {npc:3523} Bowen Brisboise · {area:159} Brill · {quest:97961} Camping 101: Tailoring
	["{npc:3523}, by the road west of {area:159}: {quest:97961}"] = "{npc:3523}，在{area:159}西邊的路旁：{quest:97961}",

	-- Step 56: Gordo
	-- {npc:10666} Gordo · {area:159} Brill · {area:166} Cold Hearth Manor
	["{npc:10666} walks the long road west of {area:159}, past {area:166}, and back: the arrow follows his road west until you meet him."] = "{npc:10666}沿著{area:159}以西的長路走過{area:166}再折返：箭頭沿他西行的路線，直到你遇見他。",
	-- {npc:10666} Gordo
	["Ask {npc:10666} for his report"] = "向{npc:10666}索取報告",

	-- Step 57: Calvin Montague
	-- {npc:6784} Calvin Montague · {area:156} Solliden Farmstead
	["{npc:6784} stands by the farmhouse at the {area:156}, on the way to the Crusader's Outpost."] = "{npc:6784}站在{area:156}的農舍旁，在去十字軍哨所的路上。",
	-- {npc:6784} Calvin Montague · {npc:5688} Innkeeper Renee
	["{npc:6784}, by the farmhouse: talk to him for the duel; he offers it once {npc:5688} has his letter"] = "{npc:6784}，在農舍旁：和他交談以進行決鬥；等{npc:5688}拿到信後他才會提出",
	-- {npc:6784} Calvin Montague
	["Beat {npc:6784} in the duel"] = "在決鬥中擊敗{npc:6784}",

	-- Step 58: Crusader's Outpost
	["Crusader's Outpost"] = "十字軍前哨",
	-- {npc:275954} Bareth Dawnstone
	-- plural, as words: Scarlet Warriors = {npc:1535} Scarlet Warrior
	["Scarlet Warriors guard the outpost north-west of the pumpkin fields. {npc:275954} is held inside: talk to him and stay with him until he is out.\nCareful: Scarlet Warriors are level 6-7 and not elite. Once their health falls to 15% they run off to bring help, so more of them may join the fight."] = "血色戰士守衛著南瓜田西北方的前哨。{npc:275954}被關在裡面：和他交談，一直跟著他直到他離開。\n小心：血色戰士為6-7級，非精英。生命值降到15%時會逃跑求援，因此可能有更多加入戰鬥。",
	-- {npc:275954} Bareth Dawnstone
	["{npc:275954}, on the top floor"] = "{npc:275954}，在頂層",
	-- {npc:275954} Bareth Dawnstone
	["Escort {npc:275954} out of the outpost"] = "護送{npc:275954}離開前哨",

	-- Step 59: Brill
	-- {area:159} Brill · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Back east along the road to {area:159}. {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "沿路向東回到{area:159}。{npc:2128}（法師）、{npc:2129}（牧師）、{npc:2127}（術士）和{npc:2130}（盜賊）在旅店樓上：從裡面走樓梯，箭頭分不清樓層。",
	-- {item:2320} Coarse Thread · {npc:2118} Abigail Shiel
	["{item:2320} from {npc:2118}, for Gretchen"] = "向{npc:2118}購買{item:2320}，給格莉絲",

	-- Step 60: Deathguard Kel
	-- {npc:12428} Deathguard Kel · {area:159} Brill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12428} kneels by the north gate of {area:159}'s graveyard, on your way north. Cast {spell:613} (Rank 2) on him, then {spell:1243}: Fortitude first does not count."] = "{npc:12428}跪在{area:159}墓地的北門旁，就在你往北的路上。先對他施放{spell:613}（等級2），再施放{spell:1243}：先施放真言術：韌不算數。",
	-- {npc:12428} Deathguard Kel
	["Heal and fortify {npc:12428}"] = "治療{npc:12428}並為他施放韌性",

	-- Step 61: Tirisfal Glades: kill these as you meet them
	-- {zone:1420} Tirisfal Glades
	["{zone:1420}: kill these as you meet them"] = "{zone:1420}：沿途遇到就擊殺",
	-- {area:159} Brill · {npc:3549} Shelene Rhobart · {quest:5482} Doom Weed · {area:164} Garren's Haunt · {npc:1753} Maggot Eye · {area:157} Agamand Mills
	-- plural, as words: Greater Duskbats = {npc:1553} Greater Duskbat · Vampiric Duskbats = {npc:1554} Vampiric Duskbat · Rot Hide Graverobbers = {npc:1941} Rot Hide Graverobber · Rot Hide Mongrels = {npc:1675} Rot Hide Mongrel
	-- was: ["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him at the end.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "巨型夜行蝙蝠（6-7）在{area:159}周圍的田野和往北的道路上飛行：格瑞琴要牠們的毛皮，{npc:3549}要牠們的翅膀。更遠處的吸血夜行蝙蝠（8-9）也會掉落，但打得更痛。\n{quest:5482}長在{area:159}北邊的墓地田野，腐皮盜墓賊在那裡挖墓；所有腐皮豺狼人都會掉落膿液。\n混血腐皮豺狼人佔據更北邊{area:164}周圍的山丘。{npc:1753}（等級11）先留在他的小屋裡：指南最後會回來找他。\n污鰭魚人分布在北岸：都會掉落鱗片，小神諭者和泥居者會掉落{npc:3549}要的皮。{area:159}正北方的海岸有跳淵者和小神諭者（7-9），附近沒有泥居者（9-10）。"
	["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him after {area:157}.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "",
	-- {npc:1675} Rot Hide Mongrel · {area:164} Garren's Haunt
	["{npc:1675} walks around {area:164}: look inside the circle on the map"] = "{npc:1675}在{area:164}一帶走動：看地圖圓圈內",

	-- Step 62: Brill
	-- {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["{npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "{npc:2128}（法師）、{npc:2129}（牧師）、{npc:2127}（術士）和{npc:2130}（盜賊）在旅店樓上：從室內樓梯上去，箭頭無法區分樓層。",
	-- {npc:246152} Shari Stilwell · {quest:91282} A Second Home · {quest:96899} Bandarion Keep
	["{npc:246152}, the Paladin trainer: {quest:91282}, to {quest:96899}"] = "聖騎士訓練師{npc:246152}：{quest:91282}，接著{quest:96899}",
	-- {npc:1499} Magistrate Sevren
	["{npc:1499}, inside"] = "{npc:1499}，在裡面",
	-- {npc:2129} Dark Cleric Beryl · {item:16607} Acolyte's Sacrificial Robes
	["{npc:2129}, upstairs: the {item:16607}"] = "{npc:2129}，在樓上：{item:16607}",

	-- Step 63: Deathguard Terrence
	-- {npc:1738} Deathguard Terrence · {quest:96895} The Argent Emissary · {npc:267009} Hadric Harlson · {area:159} Brill · {area:157} Agamand Mills
	["From level 10 {npc:1738} offers {quest:96895}: {npc:267009} waits at Linnea's camp, the next stop. Below 10 it waits for the {area:159} visit after {area:157}."] = "從10級起，{npc:1738}會給{quest:96895}：{npc:267009}在下一站琳妮婭的營地等你。沒到10級就等去過{area:157}之後再來{area:159}時接。",

	-- Step 64: Deathguard Linnea's camp
	-- {area:159} Brill
	["Follow the road south-east from {area:159} past the zeppelin towers."] = "沿著道路從{area:159}向東南走，經過飛艇塔。",

	-- Step 65: Hadric Harlson
	-- {npc:267009} Hadric Harlson
	["{npc:267009} stands at the camp beside Linnea."] = "{npc:267009}站在琳妮婭旁邊的營地裡。",

	-- Step 66: Magistrate Sevren
	-- {area:159} Brill · {area:157} Agamand Mills · {npc:1753} Maggot Eye · {npc:1515} Executor Zygand
	["Back up the road to {area:159}, on the way north-west to {area:157}. The Wanted poster for {npc:1753} stands beside {npc:1515}, in front of the inn."] = "",
	["The Wanted poster beside Zygand"] = "齊甘德旁的通緝告示",

	-- Step 67: Agamand Mills
	-- {area:157} Agamand Mills · {npc:1657} Devlin Agamand · {npc:1656} Thurman Agamand · {item:2839} A Letter to Yvette
	-- plural, as words: Cracked Skull Soldiers = {npc:1523} Cracked Skull Soldier · Darkeye Bonecasters = {npc:1522} Darkeye Bonecaster
	["Follow the road north-west to {area:157}. {npc:1657} walks the graveyard south of the mills; Nissa, Gregor and {npc:1656} haunt the mills themselves. Rattlecage and Cracked Skull Soldiers drop the ribs, Darkeye Bonecasters the skulls, and any of them may drop {item:2839}.\nCareful: Rotting undead and Darkeye Bonecasters near the Agamands can join a fight as adds."] = "沿著道路向西北前往{area:157}。{npc:1657}在磨坊南邊的墓地走動；妮薩、格里高和{npc:1656}則在磨坊內徘徊。斷骨骷髏和碎顱士兵會掉落肋骨，暗眼骷髏法師掉落頭骨，牠們都可能掉落{item:2839}。\n小心：阿加曼德家附近的腐爛不死生物和暗眼骷髏法師可能會加入戰鬥。",
	-- {npc:1655} Nissa Agamand
	["{npc:1655}; upstairs"] = "{npc:1655}；在樓上",
	-- {item:2839} A Letter to Yvette
	["{item:2839}, a rare drop"] = "{item:2839}，稀有掉落",
	["Only if the letter dropped"] = "僅限信件有掉落時",

	-- Step 68: Maggot Eye
	-- {area:159} Brill · {area:164} Garren's Haunt · {npc:1753} Maggot Eye
	["On the way back to {area:159}, {area:164} is the Rot Hide camp on the hill east of the mills, south of the shore. {npc:1753} stands in the hut.\nCareful: {npc:1753} is level 11 and gnoll guards stand outside the hut and can join the fight: clear them one at a time first. If you slip past them and fight him inside, he fights alone."] = "",
	-- {item:3635} Maggot Eye's Paw
	["{item:3635}; inside"] = "{item:3635}；在裡面",

	-- Step 69: Brill
	-- {npc:1560} Yvette Farthing
	["{npc:1560}, in the inn"] = "{npc:1560}，在旅店裡",
	-- {npc:2128} Cain Firesong · {npc:4568} Anastasia Hartwell · {zone:1458} Undercity
	["{npc:2128}: {npc:4568} in the {zone:1458} takes it"] = "{npc:2128}：由{zone:1458}的{npc:4568}接收",
	-- {npc:5724} Ageron Kargal · {npc:5675} Carendin Halgar · {zone:1458} Undercity
	["{npc:5724}: {npc:5675} in the {zone:1458} takes it"] = "{npc:5724}：由{zone:1458}的{npc:5675}接收",
	-- {npc:1499} Magistrate Sevren · {area:158} Agamand Family Crypt
	["{npc:1499}: {area:158}, on the way to Leonid"] = "",
	-- {npc:1738} Deathguard Terrence · {area:159} Brill
	["{npc:1738}, if you were below 10 on the last {area:159} visit"] = "{npc:1738}（上次來{area:159}時若還沒到10級）",

	-- Step 70: Ulag the Cleaver
	-- {npc:6390} Ulag the Cleaver
	["{npc:6390} waits in the mausoleum on the hill just north of town, and the gate's trigger lets him out."] = "",

	-- Step 71: Carendin Halgar
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {area:1497} Undercity · {npc:5675} Carendin Halgar · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and down into the {area:1497}. {npc:5675} stands in the {object:36082}. The Scarlet camp is just west of the ruins."] = "從{area:159}向南走到{area:153}，再往下進入{area:1497}。{npc:5675}站在{object:36082}。血色十字軍營地就在廢墟西邊。",
	-- {npc:4551} Michael Garrett
	["{npc:4551}, the bat handler, on the way down from the Ruins"] = "蝙蝠管理員{npc:4551}，在從廢墟下來的路上",
	-- {npc:5675} Carendin Halgar · {quest:1473} Creature of the Void
	["{npc:5675}: he offers {quest:1473} only once this is handed in"] = "{npc:5675}：要先繳交這個任務，他才會提供{quest:1473}",

	-- Step 72: Anastasia Hartwell
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {area:1497} Undercity · {npc:4568} Anastasia Hartwell · {object:36082} Magic Quarter
	["Walk south from {area:159} to the {area:153} and down into the {area:1497}. {npc:4568} stands in the {object:36082}. The Scarlet camp is just west of the ruins."] = "從{area:159}向南走到{area:153}，再往下進入{area:1497}。{npc:4568}站在{object:36082}。血色十字軍營地就在廢墟西邊。",

	-- Step 73: Back to Tirisfal Glades
	-- {zone:1420} Tirisfal Glades
	["Back to {zone:1420}"] = "返回{zone:1420}",
	["The Scarlet camp"] = "血色十字軍營地",

	-- Step 74: Tirisfal Glades: kill these as you meet them
	-- {area:159} Brill · {npc:1662} Captain Perrine
	["Follow the road south-west from {area:159} to the Scarlet Crusade camp. {npc:1662} stands at its south end; every Scarlet there can drop a ring."] = "沿著道路從{area:159}向西南前往血色十字軍營地。{npc:1662}站在營地南端；那裡的每個血色十字軍都可能掉落戒指。",
	-- {npc:1537} Scarlet Zealot
	["{npc:1537} walks around here: look inside the circle on the map"] = "{npc:1537}在這一帶走動：看地圖圓圈內",

	-- Step 75: Perrine's Chest
	-- {object:37098} Perrine's Chest · {npc:1662} Captain Perrine
	["{object:37098} stands beside {npc:1662} at the camp's south end."] = "{object:37098}在營地南端的{npc:1662}旁邊。",

	-- Step 77: Hadric Harlson
	-- {npc:267009} Hadric Harlson · {npc:1495} Deathguard Linnea
	["{npc:267009} stands at {npc:1495}'s camp, on the road to the cult's farm."] = "{npc:267009}站在{npc:1495}的營地裡，就在前往教派農場的路上。",

	-- Step 78: Balnir Farmstead: kill these as you meet them
	-- {area:165} Balnir Farmstead
	["{area:165}: kill these as you meet them"] = "{area:165}：遇到就殺",
	-- {quest:99142} Tomb Weed · {npc:1664} Captain Vachon
	-- plural, as words: Bleeding Horrors = {npc:1529} Bleeding Horror · Wandering Spirits = {npc:1532} Wandering Spirit · Scarlet Friars = {npc:1538} Scarlet Friar
	["Follow the road east past the cult's farm. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows: Linnea wants eight of each.\nThe Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them.\nThe spiders lurk in the woods at the far east end of the glades.\nCareful: Riptear (13) is elite and prowls west and north of the Scarlet Friars' camp: watch for him before you pull."] = "沿著道路向東經過教派的農場。可怕的血殭屍和遊蕩的幽靈在農場東側的墓地出沒，{quest:99142}也長在那裡：林奈各要八個。\n血色苦行修士在墓地東北邊紮營；{npc:1664}站在他們之中。\n蜘蛛潛伏在林地最東端的樹林裡。\n小心：裂牙（13）是精英，在血色苦行修士營地的西邊和北邊徘徊：拉怪前注意他。",
	-- {item:7227} Balnir Snapdragons
	["{item:7227}, in the farmstead's garden"] = "{item:7227}，在農場的花園裡",

	-- Step 79: Tirisfal Glades: kill these as you meet them
	-- {npc:1495} Deathguard Linnea
	-- plural, as words: Necrotic Crystal Fragments = {item:275851} Necrotic Crystal Fragment
	["On the way back west, the Cult of the Damned holds the farm just south-east of {npc:1495}'s camp. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too.\nCareful: the cultists (10-12) stand close together and the Neophytes cast: pull one at a time from the edge of the farm."] = "往西回去的路上，詛咒教派佔據{npc:1495}營地東南邊的農場。死靈水晶碎片散落在教徒之間的地上，教徒身上也帶有一些。\n小心：教徒（10-12）站得很近，新信徒會施法：從農場邊緣一次拉一隻。",

	-- Step 81: Brill
	-- {area:159} Brill · {npc:2128} Cain Firesong · {npc:2129} Dark Cleric Beryl · {npc:2127} Rupert Boch · {npc:2130} Marion Call
	["Back up the road to {area:159}. {npc:2128} (mages), {npc:2129} (priests), {npc:2127} (warlocks) and {npc:2130} (rogues) stand upstairs in the inn: take the stairs inside, the arrow cannot tell the floors apart."] = "沿路回到{area:159}。{npc:2128}（法師）、{npc:2129}（牧師）、{npc:2127}（術士）和{npc:2130}（盜賊）在旅店樓上：從裡面走樓梯，箭頭分不清樓層。",
	-- {npc:1518} Apothecary Johaan · {area:228} Sepulcher
	["{npc:1518}: for Renferrel at the {area:228}"] = "{npc:1518}：替倫弗雷爾跑一趟{area:228}",
	-- {npc:2211} Captured Mountaineer
	["The {npc:2211}, in the inn's cellar"] = "{npc:2211}，在旅店的地下室裡",

	-- Step 82: Clyde Kellen
	-- {npc:5690} Clyde Kellen · {area:159} Brill · {quest:97956} Camping 101: Fishing
	["{npc:5690}, east of {area:159}: {quest:97956}"] = "{npc:5690}，在{area:159}東邊：{quest:97956}",

	-- Step 83: The Family Crypt
	-- {area:157} Agamand Mills · {npc:1658} Captain Dargol
	-- plural, as words: Rotting Ancestors = {npc:1530} Rotting Ancestor
	["On the way north-west past {area:157} toward Leonid: enter the Family Crypt north of the mills. Clear the Wailing and Rotting Ancestors (9-11) on the way in, then defeat {npc:1658} (13) inside for his skull."] = "",

	-- Step 84: Leonid Barthalomew the Revered
	-- {area:159} Brill · {area:157} Agamand Mills · {area:16616} Whispering Forest · {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro · {quest:96896} A Righteous Cause · {area:16881} Shadowvale
	-- was: ["West from {area:164} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "從{area:164}向西經過{area:157}前往{area:16616}。李奧尼德站在{npc:246389}營地的北邊。\n{npc:246389}和{npc:259190}在李奧尼德南邊的森林邊緣紮營。繳交{quest:96896}（等級10）後，所有職業都能接受這兩個任務。他們會派你進入{area:16881}底下的地窖，也就是下一站。"
	["North-west from {area:159} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "",
	-- {npc:246378} Danitha Morr
	["Listen to Leonid and {npc:246378}, then talk to him again"] = "聽萊尼德和{npc:246378}交談，然後再和他說話",

	-- Step 85: Paladin: Bandarion Keep
	-- {quest:96899} Bandarion Keep
	["Paladin: {quest:96899}"] = "聖騎士：{quest:96899}",
	-- {npc:246349} Breton Samuels
	["{npc:246349} waits at the keep's gate beside Leonid."] = "{npc:246349}在城堡大門旁、列昂尼德身邊等候。",

	-- Step 86: Paladin: Murlocs at the Gates
	-- {quest:91285} Murlocs at the Gates
	["Paladin: {quest:91285}"] = "聖騎士：{quest:91285}",
	-- {area:16881} Shadowvale
	["The Vile Fin murlocs lurk on the bluffs just east of the keep and in the camps around the lake to the south-west, on the way down to {area:16881}."] = "邪鰭魚人潛伏在城堡正東的懸崖上，也在西南湖泊周圍、通往{area:16881}的路上營地中。",
	-- plural, as words: Vile Fin Attackers = {npc:250283} Vile Fin Attacker
	["Vile Fin Attackers"] = "邪鰭攻擊者",
	-- plural, as words: Vile Fin Seers = {npc:250282} Vile Fin Seer
	["Vile Fin Seers"] = "邪鰭先知",

	-- Step 87: Shadowvale
	-- {area:16881} Shadowvale · {area:16616} Whispering Forest
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher
	["{area:16881} is the hollow at the west edge of the glades, south-west of the {area:16616}. Go down into the big basement under the ruined house (only a floor and a few pillars left, not the two-storey house): the bottles lie on its floor among the Shadowvale Lurchers and Mystics."] = "{area:16881}是林地西緣的凹地，在{area:16616}西南。下到廢墟房屋下方的大地窖（只剩地板和幾根柱子，不是那棟兩層樓）：瓶子躺在地窖地板上，周圍是暗谷潛伏者和秘法師。",
	["the basement under the ruined house"] = "廢屋下方的地下室",
	-- {item:286269} Glowing Crystal Fragment
	["the {item:286269}, at the basement's south end"] = "{item:286269}，在地窖南端",
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher
	["the Shadowvale Lurchers and Mystics drop the bones; below ground"] = "暗谷潛伏者和秘法師掉落骨頭；在地下",

	-- Step 88: Hilda the Breaker and Ephram Barbaro
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["{npc:246389} and {npc:259190}"] = "{npc:246389}和{npc:259190}",
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["Back up to the forest's edge south of the keep's gate: {npc:246389} and {npc:259190} take the bones and the crystal."] = "回到城堡大門以南的森林邊緣：{npc:246389}和{npc:259190}會收下骨頭和水晶。",

	-- Step 89: Paladin: Bandarion Keep
	-- {npc:259190} Ephram Barbaro · {npc:246389} Hilda the Breaker · {npc:246349} Breton Samuels · {npc:246393} Jorin Croge · {npc:246394} Ander Solliden · {npc:246378} Danitha Morr
	["{npc:259190} and {npc:246389} at the forest's edge, {npc:246349} at the gate, {npc:246393} and {npc:246394} nearby, {npc:246378} inside."] = "{npc:259190}和{npc:246389}在森林邊緣，{npc:246349}在大門，{npc:246393}和{npc:246394}在附近，{npc:246378}在裡面。",
	-- {npc:246378} Danitha Morr
	["{npc:246378}, inside the keep"] = "{npc:246378}，在城堡裡",

	-- Step 90: The Undercity
	-- {object:1661} The Undercity · {area:153} Ruins of Lordaeron · {npc:5675} Carendin Halgar · {object:36082} Magic Quarter · {item:6284} Runes of Summoning · {npc:4606} Aelthalyste · {object:36070} War Quarter · {npc:4568} Anastasia Hartwell
	["{object:1661} is under the {area:153}, beside the zeppelin towers. {npc:5675} is in the {object:36082}: use the {item:6284} on the summoning circle beside him and defeat the voidwalker. {npc:4606} is in the {object:36070}. {npc:4568} is in the {object:36082} too."] = "{object:1661}在{area:153}底下，飛艇塔旁邊。{npc:5675}在{object:36082}：在他旁邊的召喚法陣使用{item:6284}，擊敗虛空行者。{npc:4606}在{object:36070}。{npc:4568}也在{object:36082}。",

	-- Step 92: Brill
	-- {npc:2132} Carolai Anise
	["{npc:2132}, inside"] = "{npc:2132}，在裡面",
	-- {area:159} Brill · {zone:1421} Silverpine Forest
	["The next guide walks south from {area:159} into {zone:1421}."] = "下一份指南從{area:159}向南步行進入{zone:1421}。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to {area:159}."] = "回到{area:159}。",
	-- ["Back up the road to {area:159}, on the way north-west to {area:157}."] = "沿路返回{area:159}，接著往西北去{area:157}。",
	-- ["Balnir graves"] = "巴尼爾墓地",
	-- ["Duskbats and Darkhounds roam all along the road back west; finish the wings and hides on the way."] = "夜行蝙蝠和黑暗犬在往西的回程道路沿線遊蕩；順路把翅膀和外皮收集完。",
	-- ["Eleanor camps just south-west of town."] = "她在城鎮西南方紮營。",
	-- ["Eleanor camps just south-west of town. With a profession learned, she also offers its Camping 101, which its trainer takes: in {area:159}, at Linnea's camp, or in the {zone:1458} in the next guide."] = "她在城鎮西南方紮營。學會專業技能後，艾莉諾也會提供對應的「露營入門」任務，交給該專業的訓練師：在{area:159}、林奈的營地，或下一份指南中的{zone:1458}。",
	-- ["Fields west of {area:159}"] = "{area:159}西邊的田野",
	-- ["Follow the road east to {area:159}. {npc:10665} stands at the north-west edge of town; the {area:2119} is the big inn in the middle, with {npc:1515} in front of it."] = "沿著道路向東前往{area:159}。{npc:10665}站在城鎮西北邊緣；{area:2119}是鎮中央的大旅店，{npc:1515}就在門前。",
	-- ["Follow the road east. Bleeding Horrors and Wandering Spirits haunt the graves on the east side of the farmstead, where the {quest:99142} grows."] = "沿著道路向東。可怕的血殭屍和遊蕩的幽靈在農場東側的墓地出沒，{quest:99142}就生長在那裡。",
	-- ["Follow the road north-east from {area:159} past {area:162}. {npc:1665} and his two Scarlet Bodyguards hold the Scarlet watchtower on the north-east coast, north of the {area:459}: pull the bodyguards first."] = "沿著道路從{area:159}向東北經過{area:162}。{npc:1665}和他的兩名血色保鏢佔據東北海岸的血色十字軍瞭望塔，位於{area:459}北邊：先把保鏢拉開。",
	-- ["Follow the road south back to {area:159}."] = "沿著道路向南回到{area:159}。",
	-- ["Follow the road south-east past {npc:1495}'s camp: the Cult of the Damned holds the farm just south-east of it. The Necrotic Crystal Fragments lie on the ground among the cultists, and the cultists carry some too."] = "沿著道路向東南經過{npc:1495}的營地：詛咒教派佔據它東南方不遠的農場。死靈水晶碎片散落在教徒之間的地上，教徒身上也帶著一些。",
	-- ["Follow the road west past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp."] = "沿著道路向西經過{area:157}前往{area:16616}。萊尼德站在{npc:246389}營地北邊。",
	-- ["Free six Webbed Victims inside the cave for {npc:244808}"] = "為{npc:244808}解救洞內六名被蛛網纏住的受害者",
	-- ["Greater Duskbats"] = "巨型夜行蝙蝠",
	-- ["Greater Duskbats (6-7) fly over the fields around {area:159} and along the road north: Gretchen wants their pelts, {npc:3549} their wings. The Vampiric Duskbats (8-9) farther out drop them too, but hit harder.\nThe {quest:5482} grows in the graveyard fields just north of {area:159}, where the Rot Hide Graverobbers dig; all the Rot Hides drop the ichor.\nThe Rot Hide Mongrels hold the hills further north, around {area:164}. Leave {npc:1753} (level 11) in his hut for now: the guide comes back for him at the end.\nThe Vile Fin murlocs line the north shore: they all drop the scales, and the Minor Oracles and Muckdwellers the skins for {npc:3549}. Straight north of {area:159} the shore holds Puddlejumpers and Minor Oracles (7-9) with no Muckdwellers (9-10) close by."] = "巨型夜行蝙蝠（6-7）在{area:159}周圍的田野和往北的道路上飛行：格瑞琴要牠們的毛皮，{npc:3549}要牠們的翅膀。更遠處的吸血夜行蝙蝠（8-9）也會掉落，但打得更痛。\n{quest:5482}長在{area:159}北邊的墓地田野，腐皮盜墓賊在那裡挖墓；所有腐皮豺狼人都會掉落膿液。\n混血腐皮豺狼人佔據更北邊{area:164}周圍的山丘。{npc:1753}（等級11）先留在他的小屋裡：指南最後會回來找他。\n污鰭魚人分布在北岸：都會掉落鱗片，小神諭者和泥居者會掉落{npc:3549}要的皮。{area:159}正北方的海岸有跳淵者和小神諭者（7-9），附近沒有泥居者（9-10）。",
	-- ["Greater Duskbats fly over the fields around {area:159} and along the road north."] = "巨型夜行蝙蝠在{area:159}周圍的田野上空以及北邊的道路沿線飛行。",
	-- ["Head west into the {area:16616}; {npc:246389} and {npc:259190} camp at its edge."] = "向西進入{area:16616}；{npc:246389}和{npc:259190}在森林邊緣紮營。",
	-- ["Head west to the cave. The Young Night Web Spiders sit outside; the Night Web Spiders and the Webbed Victims are inside."] = "向西前往洞穴。小夜行蜘蛛在洞外；夜行蜘蛛和被蛛網纏住的受害者在洞內。",
	-- ["Hearth to {area:159}"] = "用爐石回{area:159}",
	-- ["More Vile Fin murlocs walk the shore just north of the outpost."] = "更多的邪鰭魚人在前哨北邊的海岸走動。",
	-- ["North to {area:164}, the Rot Hide camp on the hill south of the shore. {npc:1753} (level 11) stands in the hut: clear the gnolls around him first.\nCareful: Gnoll guards stand outside the hut and can join the fight. If you slip past them and fight him inside, he fights alone."] = "往北前往{area:164}，海岸南邊山丘上的腐皮營地。{npc:1753}（等級11）站在小屋裡：先清掉他周圍的豺狼人。\n小心：豺狼人守衛站在小屋外，可能會加入戰鬥。如果你溜過他們在屋內打他，他會單獨作戰。",
	-- ["Paladin: {area:16616}"] = "聖騎士：{area:16616}",
	-- ["Rattlecage skulls"] = "斷骨骷髏的頭骨",
	-- ["Rattlecages, scavengers and duskbats"] = "斷骨骷髏、食腐狼和夜行蝙蝠",
	-- ["Rot Hide graveyards"] = "腐皮豺狼人的墓地",
	-- ["Scarlet Warriors guard the outpost just west of the pumpkin fields. {npc:275954} is held inside: talk to him and stay with him until he is out."] = "血色戰士守衛著南瓜田西邊的前哨。{npc:275954}被關在裡面：和他交談，一直陪著他直到他脫困。",
	-- ["Talk to {npc:265944}"] = "與{npc:265944}交談",
	-- ["The Dry Branches lie on the ground around the south-west edge of {area:159}."] = "乾樹枝散落在{area:159}西南邊緣周圍的地上。",
	-- ["The Rattlecage Skeletons in the ruined houses drop the skulls."] = "廢墟房屋中的斷骨骷髏會掉落頭骨。",
	-- ["The Rot Hide Graverobbers dig through the graveyards north of {area:159}; all the Rot Hides drop the ichor."] = "腐皮盜墓賊在{area:159}北邊的墓地挖掘；所有腐皮豺狼人都會掉落膿液。",
	-- ["The Rot Hide Mongrels hold the hills further north. {npc:1753} (level 11) stands in their camp on the hill south of the shore: clear the gnolls around him first."] = "混血腐皮豺狼人佔據更北邊的山丘。{npc:1753}（等級11）站在海岸南邊山丘上的營地裡：先清掉他周圍的豺狼人。",
	-- ["The Scarlet Friars camp just north-east of the graves; {npc:1664} stands among them."] = "血色苦行修士在墓地東北方紮營；{npc:1664}站在他們之中。",
	-- ["The Vile Fin murlocs line the north shore."] = "邪鰭魚人分布在北岸。",
	-- ["The Wanted poster by the inn"] = "旅店旁的通緝告示",
	-- ["The pumpkins grow in the Scarlet-held fields north-west of Solliden."] = "南瓜生長在索利丹西北方、血色十字軍佔據的田地裡。",
	-- ["The spiders lurk in the woods at the far east end of the glades."] = "蜘蛛潛伏在林地最東端的樹林裡。",
	-- ["The spiders lurk in the woods at the far east end of the glades. {npc:276020}, a rogue abomination, wanders just north-west of them. {npc:276020} is elite: grouping up is advised."] = "蜘蛛潛伏在林地最東端的樹林裡。{npc:276020}是一個失控的憎惡，在牠們西北方遊蕩。{npc:276020}是精英：建議組隊。",
	-- ["The zeppelin lands at the tower just north-east of {zone:1454}'s main gate. Follow the road south into {zone:1411}, cross the {area:815} bridge below {area:379} and follow the road west to the {area:380}."] = "飛艇停靠在{zone:1454}正門東北方的塔。沿著道路向南進入{zone:1411}，在{area:379}下方過{area:815}的橋，再沿著道路向西前往{area:380}。",
	-- ["The {area:159} trainers are in and around the inn"] = "{area:159}的訓練師在旅店內外",
	-- ["The {npc:2211}, in the town hall basement"] = "{npc:2211}，在市政廳地下室",
	-- ["The {quest:5482} grows in the graveyard fields just north of {area:159}."] = "{quest:5482}生長在{area:159}北邊的墓地田野中。",
	-- ["Vicious Night Web Spiders"] = "邪惡的夜行蜘蛛",
	-- ["Vile Fin murlocs"] = "邪鰭魚人",
	-- ["Vile Fin shore"] = "邪鰭海岸",
	-- ["Walk on west to the {area:156}. {npc:1519} stands at the farm; {npc:6784}, by the farmhouse, wants a duel: talk to him."] = "繼續向西走到{area:156}。{npc:1519}站在農場裡；農舍旁的{npc:6784}想和你決鬥：和他交談。",
	-- ["Walk on west to {npc:6784} and talk to him: he wants a duel."] = "向西走到{npc:6784}那裡和他交談：他想和你決鬥。",
	-- ["Walk south-east from {area:159} to the zeppelin towers outside the {area:153} and board the zeppelin to {zone:1454} (the other one goes to {object:3202})."] = "從{area:159}向東南走到{area:153}外的飛艇塔，搭乘前往{zone:1454}的飛艇（另一艘前往{object:3202}）。",
	-- ["Walk south-west from the mills: the pumpkins grow in the Scarlet-held fields north-west of Solliden."] = "從磨坊向西南走：南瓜生長在索利丹西北方、血色十字軍佔據的田地裡。",
	-- ["Walk south-west to the {area:156}; Simmer stands at the farm."] = "向西南走到{area:156}；希米爾站在農場裡。",
	-- ["Webbed Victims"] = "被蛛網纏住的受害者",
	-- ["West from {area:164} past {area:157} to the {area:16616}. Leonid stands just north of {npc:246389}'s camp.\n{npc:246389} and {npc:259190} camp at the forest's edge just south of Leonid. Every class can take both quests once {quest:96896} is handed in (level 10). They send you into the cellar under {area:16881}, the next stop."] = "從{area:164}向西經過{area:157}前往{area:16616}。李奧尼德站在{npc:246389}營地的北邊。\n{npc:246389}和{npc:259190}在李奧尼德南邊的森林邊緣紮營。繳交{quest:96896}（等級10）後，所有職業都能接受這兩個任務。他們會派你進入{area:16881}底下的地窖，也就是下一站。",
	-- ["With {skill:129} learned, Eleanor also offers its Camping 101: {npc:5759} in the {area:159} inn takes it."] = "學會{skill:129}後，艾莉諾也會提供對應的「露營入門」任務：交給{area:159}旅店裡的{npc:5759}。",
	-- ["With {skill:164} learned, Eleanor also offers its Camping 101: {npc:4605} in the {zone:1458} (next guide) takes it."] = "學會{skill:164}後，艾莉諾也會提供對應的「露營入門」任務：交給{zone:1458}的{npc:4605}（下一份指南）。",
	-- ["With {skill:165} learned, Eleanor also offers its Camping 101: {npc:3549} at {npc:1495}'s camp takes it."] = "學會{skill:165}後，艾莉諾也會提供對應的「露營入門」任務：交給{npc:1495}營地的{npc:3549}。",
	-- ["With {skill:171} learned, Eleanor also offers its Camping 101: {npc:2132} in {area:159} takes it."] = "學會{skill:171}後，艾莉諾也會提供對應的「露營入門」任務：交給{area:159}的{npc:2132}。",
	-- ["With {skill:182} learned, Eleanor also offers its Camping 101: {npc:2114} in {area:159} takes it."] = "學會{skill:182}後，艾莉諾也會提供對應的「露營入門」任務：交給{area:159}的{npc:2114}。",
	-- ["With {skill:186} learned, Eleanor also offers its Camping 101: {npc:4598} in the {zone:1458} (next guide) takes it."] = "學會{skill:186}後，艾莉諾也會提供對應的「露營入門」任務：交給{zone:1458}的{npc:4598}（下一份指南）。",
	-- ["With {skill:197} learned, Eleanor also offers its Camping 101: {npc:3523} on the road west of {area:159} takes it."] = "學會{skill:197}後，艾莉諾也會提供對應的「露營入門」任務：交給{area:159}西邊路旁的{npc:3523}。",
	-- ["With {skill:202} learned, Eleanor also offers its Camping 101: {npc:4586} in the {zone:1458} (next guide) takes it."] = "學會{skill:202}後，艾莉諾也會提供對應的「露營入門」任務：交給{zone:1458}的{npc:4586}（下一份指南）。",
	-- ["With {skill:333} learned, Eleanor also offers its Camping 101: {npc:5695} in the {area:159} inn takes it."] = "學會{skill:333}後，艾莉諾也會提供對應的「露營入門」任務：交給{area:159}旅店裡的{npc:5695}。",
	-- ["With {skill:393} learned, Eleanor also offers its Camping 101: {npc:6289} at {npc:1495}'s camp takes it."] = "學會{skill:393}後，艾莉諾也會提供對應的「露營入門」任務：交給{npc:1495}營地的{npc:6289}。",
	-- ["Zeppelin to {zone:1411}"] = "搭飛艇前往{zone:1411}",
	-- ["Zeppelin tower"] = "飛艇塔",
	-- ["in the inn: ask him about cooking"] = "在旅店裡：向他詢問烹飪",
	-- ["{area:16881} is the hollow at the west edge of the glades. The Shadowvale Lurchers and Mystics drop the bones; the bottles lie on the ground among them, and the {item:286269} is at the south end."] = "{area:16881}是林地西緣的窪地。暗影谷蹣跚者和暗影谷秘法師會掉落骨頭；瓶子散落在牠們之間的地上，{item:286269}在南端。",
	-- ["{item:286326}, from {npc:276020}"] = "{item:286326}，來自{npc:276020}",
	-- ["{npc:10666}, the big abomination, walks the road a little further east. The {item:12737} grows along the road around him."] = "{npc:10666}是一個大型憎惡，在道路更東邊一點走動。{item:12737}沿著他周圍的道路生長。",
	-- ["{npc:1495}: {npc:276020}, an elite abomination in the east"] = "{npc:1495}：{npc:276020}，東邊的一個精英憎惡",
	-- ["{npc:1525} and Ravaged Corpses shamble through the fields just west of {area:159}; Darkhounds roam a little further west, toward {npc:10666}."] = "{npc:1525}和破碎的屍體在{area:159}西邊的田野中蹣跚而行；黑暗犬在更西邊一點、朝{npc:10666}的方向遊蕩。",
	-- ["{npc:1667} stands at the south end of the Scarlet farm."] = "{npc:1667}站在血色十字軍農場的南端。",
	-- ["{npc:244808} and {npc:5667}"] = "{npc:244808}與{npc:5667}",
	-- ["{npc:244808} and {npc:5667} stand beside the church."] = "{npc:244808}和{npc:5667}站在教堂旁。",
	-- ["{npc:3615}, the wind rider master"] = "{npc:3615}，雙足飛龍管理員",
	-- ["{npc:6390} waits in the mausoleum on the hill just north of town: open the gate and fight him."] = "{npc:6390}在城鎮北邊山丘上的陵墓裡等候：打開大門和他戰鬥。",
}
