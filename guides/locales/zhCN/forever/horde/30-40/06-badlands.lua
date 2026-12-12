-- Chinese (simplified) (zhCN): the guide forever/horde/30-40/06-badlands (forever/horde/30-40/06-badlands.guide).
-- Written by `forge i18n guides sync zhCN`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (simplified) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (simplified) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Into the Badlands
	-- {zone:1418} Badlands
	["Into the {zone:1418}"] = "进入{zone:1418}",
	-- {object:2673} Thandol Span · {zone:1437} Wetlands · {object:1668} Dun Algaz · {zone:1432} Loch Modan · {area:144} Thelsamar · {zone:1418} Badlands · {area:1877} Valley of Fangs
	["Head for the {object:2673}, the great bridge at Arathi's southern edge, cross it and follow the road south through the {zone:1437} to the {object:1668} tunnel into {zone:1432}. {area:144}, the dwarf town on the road in the middle of {zone:1432}, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west. The road leaves {zone:1432} to the south into the {zone:1418}; follow it to the goblin camp in the {area:1877}."] = "前往阿拉希南缘的大桥{object:2673}，过桥后沿路向南穿过{zone:1437}，经{object:1668}隧道进入{zone:1432}。{area:144}是{zone:1432}中部道路上的矮人城镇，守卫会攻击部落：到镇前离开大路，从西侧山丘绕过去。道路从{zone:1432}南侧通往{zone:1418}，沿路前往{area:1877}的地精营地。",

	-- Step 2: Valley of Fangs
	-- {quest:1106} Martek the Exiled · {area:439} Shimmering Flats
	["{quest:1106}: Fizzle's letter from the {area:439}"] = "{quest:1106}：来自{area:439}的菲兹尔的信",

	-- Step 3: Rigglefuzz: Pearl Diving
	-- {npc:2817} Rigglefuzz
	-- plural, as words: Blue Pearls = {item:4611} Blue Pearl · Giant Clams = {object:2744} Giant Clam
	["{npc:2817} buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them."] = "{npc:2817}收九颗蓝珍珠（可从海底的巨型蚌壳取得，也可去拍卖行买）。带齐后才显示这一步。",
	-- {item:4611} Blue Pearl
	["{item:4611}, in your bags"] = "背包里有{item:4611}",

	-- Step 4: The Dustbowl
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {area:1878} The Dustbowl
	["Head west along the road towards {area:340}; {npc:2921}'s camp sits in the {area:1878} halfway there."] = "沿道路向西前往{area:340}；{npc:2921}的营地在半途的{area:1878}。",

	-- Step 5: Lotwil Veriatus: Coolant Heads Prevail
	-- {npc:2921} Lotwil Veriatus · {item:3829} Frost Oil · {skill:171} Alchemy
	["{npc:2921} wants a {item:3829} ({skill:171} or the Auction House): this step shows only when you carry one."] = "{npc:2921}要一瓶{item:3829}（可用{skill:171}制作，也可去拍卖行买）。带在身上才显示这一步。",
	-- {item:3829} Frost Oil
	["{item:3829}, in your bags"] = "背包里有{item:3829}",

	-- Step 6: Lotwil Veriatus: Gyro... What?
	-- {item:4389} Gyrochronatom · {skill:202} Engineering
	["Then a {item:4389} ({skill:202}, or the engineering supply vendors): this step shows only when you carry one."] = "接着要一个{item:4389}（可用{skill:202}制作，也可找工程学供应商买）。带在身上才显示这一步。",
	-- {item:4389} Gyrochronatom
	["{item:4389}, in your bags"] = "背包里有{item:4389}",

	-- Step 7: Lucien Tosselwrench: Liquid Stone
	-- {npc:2921} Lotwil Veriatus · {item:929} Healing Potion · {item:3823} Lesser Invisibility Potion · {skill:171} Alchemy
	["Lucien, beside {npc:2921}, wants a {item:929} and a {item:3823} ({skill:171} or the Auction House): this step shows only when you carry both."] = "{npc:2921}旁的卢希恩要一瓶{item:929}和一瓶{item:3823}（可用{skill:171}制作，也可去拍卖行买）。两种都带齐才显示这一步。",
	-- {item:929} Healing Potion
	["{item:929}, in your bags"] = "背包里有{item:929}",
	-- {item:3823} Lesser Invisibility Potion
	["{item:3823}, in your bags"] = "背包里有{item:3823}",

	-- Step 8: Kargath
	-- {area:340} Kargath · {quest:1418} Neeka Bloodscar
	["{area:340} is the Horde fortress built into the cliffs at the zone's western edge. {quest:1418} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "{area:340}是建在地区西缘悬崖中的部落要塞。{quest:1418}站在{area:340}的上层，远高于飞行管理员：沿坡道上去，箭头无法区分上下层。",
	-- {quest:1418} Neeka Bloodscar · {area:75} Stonard
	["{quest:1418}: from Helgrum in {area:75}"] = "",
	-- {area:75} Stonard
	["for Helgrum in {area:75}, around level 42"] = "交给{area:75}的赫格拉姆，约42级",
	-- {npc:6868} Jarkal Mossmeld
	["{npc:6868}, inside"] = "{npc:6868}：在屋内",
	-- {npc:269647} Mus'hale · {area:345} Agmond's End
	["{npc:269647}: Dustbelcher ogres east of {area:345}"] = "",

	-- Step 9: Lesser Rock Elementals
	-- plural, as words: Lesser Rock Elementals = {npc:2735} Lesser Rock Elemental
	["Lesser Rock Elementals"] = "次级石元素",
	-- {area:340} Kargath · {npc:2921} Lotwil Veriatus · {npc:6868} Jarkal Mossmeld
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Rock Elemental Shards = {item:7848} Rock Elemental Shard
	["The small elementals (37-38) drift across the western flats between {area:340} and {npc:2921}'s camp (15.1,37.6 to 17.5,38.8), clear of the bigger Rock Elementals further east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "",

	-- Step 11: Badlands: kill these as you meet them
	-- {zone:1418} Badlands
	["{zone:1418}: kill these as you meet them"] = "{zone:1418}：沿途击杀以下目标",
	-- {area:1878} The Dustbowl · {area:1877} Valley of Fangs · {zone:1418} Badlands
	-- plural, as words: Crag Coyotes = {npc:2727} Crag Coyote · Starving Buzzards = {npc:2829} Starving Buzzard · Malevolent Mirages = {npc:269756} Malevolent Mirage
	["Crag Coyotes (35-36) and Starving Buzzards (35-39) roam the central plains south-east of the {area:1878} and the eastern hills north-east of the {area:1877}. Coyotes drop both jawbones and fangs; Buzzards drop gizzards and wings. Careful: Malevolent Mirages (42, elite) and Zaricotl (55, rare buzzard) roam further across the {zone:1418}: keep away if you see them."] = "",

	-- Step 12: Supplies and Studies
	-- {area:1877} Valley of Fangs · {item:278515} Mus'hale's Stolen Supplies
	-- plural, as words: Dustbelcher Ogres = {npc:2701} Dustbelcher Ogre
	["South-east of the {area:1877}, Dustbelcher Ogres (38-39) camp in the canyon: kill them for {item:278515} and take rubbings from the stone etchings nearby."] = "",

	-- Step 13: Valley of Fangs: Barbecued Buzzard Wings
	-- {npc:2817} Rigglefuzz · {area:1877} Valley of Fangs · {area:340} Kargath
	-- plural, as words: Buzzard Wings = {item:3404} Buzzard Wing
	["Stop at {npc:2817} in the {area:1877} to hand in his Buzzard Wings before turning in at {area:340}."] = "",

	-- Step 14: Kargath: coyotes and ogres
	-- {area:340} Kargath
	["{area:340}: coyotes and ogres"] = "",
	-- {area:340} Kargath · {npc:5394} Neeka Bloodscar · {npc:6868} Jarkal Mossmeld · {npc:269647} Mus'hale
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Head west back to {area:340} for {npc:5394} (upstairs on {area:340}'s upper level), {npc:6868} and {npc:269647} so you reach level 38+ before tackling the Rock Elementals and Stonevault troggs."] = "",
	-- {npc:5394} Neeka Bloodscar
	["{npc:5394}, upstairs"] = "",

	-- Step 15: Rock Elementals
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental
	["Rock Elementals"] = "{npc:92}",
	-- {area:345} Agmond's End
	-- plural, as words: Rock Elementals = {npc:92} Rock Elemental · Malevolent Mirages = {npc:269756} Malevolent Mirage
	-- was: ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "向东南穿过盆地，较大的石元素（39级）在{area:345}西边的斜坡上，每只都会掉落一块石板。所有石元素都可能掉落{npc:6868}需要的石元素的碎片。小心：恶毒魅影（42级，精英）也会飘过这些斜坡。"
	["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "",

	-- Step 16: Agmond's End
	-- {area:345} Agmond's End · {area:1517} Uldaman
	["Theldurin sits among the dwarven ruins at {area:345}, just east of the elementals. His tablet lies just inside {area:1517}'s cave mouth, beside level 38 elites: a quest for a group."] = "塞尔杜林坐在{area:345}的矮人废墟中，就在石元素东边。他的石板就在{area:1517}洞口内侧不远处，旁边有38级精英：这是组队任务。",

	-- Step 17: Stonevault troggs
	["Stonevault troggs"] = "石窟穴居人",
	-- {area:345} Agmond's End
	-- plural, as words: Stonevault Bonesnappers = {npc:2893} Stonevault Bonesnapper
	["The Stonevault Bonesnappers (39-40) dig along the southern canyon north of {area:345}, clear of Anathemus (45, rare)."] = "",

	-- Step 18: Valley of Fangs
	-- {area:1877} Valley of Fangs · {npc:4618} Martek the Exiled
	["Back north to the {area:1877} for {npc:4618}."] = "",
	-- {area:2240} Mirage Raceway · {area:484} Freewind Post · {zone:1446} Tanaris
	["for Fizzle at the {area:2240}, on the way from {area:484} to {zone:1446} around level 43"] = "交给{area:2240}的菲兹尔·铜栓，约43级从{area:484}前往{zone:1446}时会路过",

	-- Step 19: Ancient Chest
	-- {area:1517} Uldaman · {zone:1418} Badlands · {npc:2932} Magregan Deepshadow
	-- plural, as words: Obsidian Golems = {npc:4872} Obsidian Golem · Shadowforge Diggers = {npc:4846} Shadowforge Digger
	["Keep north on the road to {area:1517}'s entrance, in the north of the {zone:1418}: the chest lies just inside the cave mouth. {npc:2932} and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together."] = "继续沿道路向北前往{zone:1418}北部的{area:1517}入口：箱子就在洞口内侧不远处。{npc:2932}和黑曜石石像（38级）站在旁边，暗影熔炉挖掘者（35-36级）在隧道里干活，全是精英：让队伍待在一起。",
	["Below ground"] = "在地下",

	-- Step 20: Agmond's End
	-- {area:1877} Valley of Fangs
	["Head back south down the road, past the {area:1877}."] = "沿道路向南返回，经过 {area:1877}。",

	-- Step 21: The Dustbowl
	-- {npc:2921} Lotwil Veriatus · {quest:711} Study of the Elements: Rock · {area:340} Kargath · {object:3202} Grom'gol
	["North-west across the basin to {npc:2921}'s camp for {quest:711}, then head west back to {area:340}: the next guide flies from {area:340} to {object:3202}."] = "",
	-- {npc:2921} Lotwil Veriatus · {area:340} Kargath · {object:3202} Grom'gol
	-- plural, as words: Greater Rock Elementals = {npc:2736} Greater Rock Elemental
	-- was: ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "{npc:2921}接下来的研究需要西南沟壑中的巨型石元素（42-44级）掉落的护腕，等级远高于当前：先别接。"
	["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it. The next guide flies from {area:340} to {object:3202}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Every rock elemental in the {zone:1418} drops {npc:6868}'s shards: the Lesser Rock Elementals (37) on the flats west of {npc:2921}'s camp are the safe ones, about one kill in five. Only the Greater Rock Elementals (42-44, well above you) in the south-western gulches drop {npc:2921}'s bracers, also about one kill in five: pull one at a time and rest between fights, or leave them. Keep killing coyotes and buzzards you still need on the way."] = "{zone:1418} 的所有石元素都会掉落 {npc:6868} 所需的碎片：{npc:2921} 营地西侧平地上的次级石元素（37 级）较为安全，掉落概率约为五分之一。只有西南部峡谷中的巨型石元素（42-44 级，远高于你当前等级）会掉落 {npc:2921} 所需的护腕，概率也约为五分之一：逐个拉怪，每次战斗后休息，或暂时不打。沿途继续击杀你还需要的土狼和秃鹫。",
	-- ["Head for the {object:2673}, the great bridge at Arathi's southern edge, cross it and go south through the {zone:1437} (keep clear of {area:150}) and east into {zone:1432}; the road leaves {zone:1432} to the south into the {zone:1418}. Follow it south to the goblin camp in the {area:1877}."] = "前往阿拉希南缘的大桥 {object:2673}，过桥后向南穿过 {zone:1437}（避开 {area:150}），再向东进入 {zone:1432}；道路从 {zone:1432} 南侧通往 {zone:1418}。沿路向南到 {area:1877} 的地精营地。",
	-- ["Head north back to {area:340}. {npc:5394} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "向北返回{area:340}。{npc:5394}站在{area:340}的上层，远高于飞行管理员：沿坡道上去，箭头无法区分上下层。",
	-- ["Head west back to {area:340}. {npc:5394} stands on {area:340}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart."] = "向西返回{area:340}。{npc:5394}在{area:340}的上层，远高于飞行管理员所在位置；沿坡道上去，箭头无法区分高度。",
	-- ["Keep north on the road; the chest lies in the {area:1517} dig site, at the foot of the ruins north-west of the road."] = "继续沿道路向北；箱子在{area:1517}挖掘场，位于道路西北方的废墟脚下。",
	-- ["North-west across the basin to {npc:2921}'s camp. Short of Jarkal's shards? The Lesser Rock Elementals (37) on the flats west of the camp drop them about one kill in five."] = "向西北穿过盆地前往{npc:2921}的营地。还缺加卡尔要的碎片？营地西面的平地上有次级石元素（37级），大约每击杀五只就能掉落一份。",
	-- ["South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too."] = "向东南穿过盆地，较大的石元素（39级）在{area:345}西边的斜坡上，每只都会掉落一块石板。所有石元素都可能掉落{npc:6868}需要的石元素的碎片。小心：恶毒魅影（42级，精英）也会飘过这些斜坡。",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards.\nThe bigger Rock Elementals stand on the slopes north-west of the {area:1878}; each one drops a slab. Every rock elemental can drop {npc:6868}'s Rock Elemental Shards."] = "峭壁老山狗和巨型秃鹫在{area:1878}南边的盆地中游荡。山狗掉落颚骨和尖牙；巨型秃鹫掉落胃。\n更大的石元素站在{area:1878}西北方的山坡上；每个都掉落一块石板。每个石元素都可能掉落{npc:6868}要的石元素的碎片。",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth."] = "老峭壁山狗和巨型秃鹫在{area:1878}南面的盆地中游荡。山狗同时掉落颚骨和尖牙，巨型秃鹫掉落胃。小心：恶毒幻象（42级，精英）在{zone:1418}各处飘荡：远远绕开它们。",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely."] = "老峭壁山狗和巨型秃鹫在{area:1878}南面的盆地中游荡。山狗同时掉落颚骨和尖牙，巨型秃鹫掉落胃。小心：恶毒幻象（42级，精英）在{zone:1418}各处飘荡：远远绕开它们。\n小心：巨型秃鹫为39-41级，你39级时41级的比你高两级：挑39和40级的打，一次引一只。之后为{npc:2817}的翅膀击杀的秃鹫（37级）也会掉落胃，但几率较低。",
	-- ["The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418}: give them a wide berth.\nCareful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time. The Buzzards (37) you kill later for {npc:2817}'s wings drop gizzards too, more rarely.\nCareful: Zaricotl (55, a rare buzzard) circles over the {zone:1418} too: if you see him, keep away."] = "老峭壁山狗和巨型秃鹫在{area:1878}南边的盆地游荡。颚骨和尖牙都由山狗掉落，胃由巨型秃鹫掉落。小心，恶毒魅影（42级精英）在{zone:1418}各处游荡，远远绕开。\n小心，巨型秃鹫是39-41级，其中41级的比39级的你高两级。挑39和40级的打，一次拉一只。之后为{npc:2817}收集翅膀时打的秃鹫（37级）也会掉落胃，但几率较低。\n小心，扎里科特（55级稀有秃鹫）也在{zone:1418}上空盘旋，看见它就离远些。",
	-- ["The Stonevault troggs dig around the cave mouths south of the {area:1877}, on the way north from {area:345}; the Bonesnappers and Shamans drop the flakes. The Buzzards for {npc:2817}'s wings circle the hills between the {area:1877} and {area:345}."] = "从{area:345}向北走，在{area:1877}南边的洞口周围有石窟穴居人挖掘；石窟断骨者和石窟萨满祭司会掉落薄片。{npc:2817}要的翅膀来自在{area:1877}和{area:345}之间山丘上盘旋的秃鹫。",
	-- ["The Stonevault troggs dig around the cave mouths south of the {area:1877}, on the way to {area:345}; the Bonesnappers and Shamans drop the flakes. The Buzzards for {npc:2817}'s wings circle the hills between the {area:1877} and {area:345}."] = "石窟穴居人在{area:1877}南边、通往{area:345}路上的洞口周围挖掘；石窟断骨者和石窟萨满祭司掉落薄片。{npc:2817}要的翅膀来自在{area:1877}和{area:345}之间山丘上盘旋的秃鹫。",
	-- ["The next guide flies from {area:340} to {area:35}."] = "下一篇指南会从 {area:340} 飞往 {area:35}。",
	-- ["The next guide flies from {area:340} to {object:3202}."] = "下一份指南会从{area:340}飞往{object:3202}。",
	-- ["The next guide flies from {area:340} to {object:3202}; Warriors, Paladins, Rogues, Priests, Mages and Warlocks go by the {zone:1458} first, for their training and {npc:4486}."] = "下一份指南会从{area:340}飞往{object:3202}。战士、圣骑士、潜行者、牧师、法师和术士先去{zone:1458}训练，顺便找{npc:4486}。",
	-- ["The road north to {area:1517} runs through the {area:1877}: {npc:2817} and {npc:4618} take the wings and the flakes on the way."] = "向北通往{area:1517}的道路穿过{area:1877}：途中把翅膀和薄片交给{npc:2817}和{npc:4618}。",
	-- ["The small elementals drift across the flats between {area:340} and {npc:2921}'s camp, on the road back east. Every rock elemental in the zone can drop {npc:6868}'s Rock Elemental Shards."] = "小型元素在{area:340}和{npc:2921}营地之间的平地上飘荡，就在向东返回的路上。这个地区的每个石元素都可能掉落{npc:6868}要的石元素的碎片。",
	-- ["Theldurin sits among the dwarven ruins at {area:345}, south of the {area:1877}."] = "塞尔杜林坐在{area:1877}南边{area:345}的矮人废墟中。",
	-- ["{area:1878}: kill these as you meet them"] = "{area:1878}：沿途遇到就击杀",
	-- ["{npc:2920}: only if you carry {item:2868} ({skill:164} or the Auction House)"] = "{npc:2920}：仅当你携带{item:2868}时（{skill:164}或拍卖行）",
	-- ["{npc:2921}'s next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it."] = "{npc:2921}接下来的研究需要西南沟壑中的巨型石元素（42-44级）掉落的护腕，等级远高于当前：先别接。",
}
