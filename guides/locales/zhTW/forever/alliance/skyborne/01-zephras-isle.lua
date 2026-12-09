-- Chinese (traditional) (zhTW): the guide forever/alliance/skyborne/01-zephras-isle (forever/alliance/skyborne/01-zephras-isle.guide).
-- Written by `forge i18n guides sync zhTW`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Chinese (traditional) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Chinese (traditional) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Thendal Grove
	-- {area:16622} Thendal Grove · {npc:251362} Ailee Farheart · {npc:251361} Rorian the Dayseeker · {npc:251368} Elatrell Featherlight
	["You wake in {area:16622}. {npc:251362} stands beside you; {npc:251361} is a few steps west, {npc:251368} by the south edge of the grove."] = "你在{area:16622}醒來。{npc:251362}站在你身旁；{npc:251361}在西邊幾步遠，{npc:251368}在林地南緣。",

	-- Step 2: Thendal Grove: kill these as you meet them
	-- {area:16622} Thendal Grove
	["{area:16622}: kill these as you meet them"] = "{area:16622}：遇到就殺",
	-- {npc:250873} Juvenile Vuldren
	["{npc:250873} and Pesky Cirrusflies roam the meadow just south-east of the grove."] = "{npc:250873}和討厭的捲雲蜂在林地東南方的草地上遊蕩。",

	-- Step 3: Back to Thendal Grove
	-- {area:16622} Thendal Grove
	["Back to {area:16622}"] = "返回{area:16622}",
	-- {npc:257554} Halaan Hawk-Eye · {npc:263113} Myriaal Mistwake · {npc:251368} Elatrell Featherlight
	["{npc:257554} and {npc:263113} stand at the top of the watchtower, a few steps north-east of {npc:251368}."] = "{npc:257554}和{npc:263113}站在瞭望塔頂層，就在{npc:251368}東北邊幾步遠處。",
	-- {npc:257554} Halaan Hawk-Eye
	["Listen to {npc:257554}"] = "聆聽{npc:257554}的話",

	-- Step 4: Rorian the Dayseeker
	-- {spell:1259416} Walk on Air · {npc:251361} Rorian the Dayseeker
	["{spell:1259416} floats down from the top of the watchtower to {npc:251361}, west of the tower."] = "",
	-- {npc:251361} Rorian the Dayseeker · {item:4100} Crumpled Note
	["{npc:251361}: the {item:4100}"] = "{npc:251361}：{item:4100}",
	-- {npc:251361} Rorian the Dayseeker
	["{npc:251361}: a note from your trainer"] = "{npc:251361}：來自你訓練師的字條",
	-- {npc:251361} Rorian the Dayseeker · {item:9547} Simple Note
	["{npc:251361}: read the {item:9547}"] = "{npc:251361}：閱讀{item:9547}",
	-- {npc:251964} Blademaster Ren
	["{npc:251964}, in the watchtower"] = "{npc:251964}，在瞭望塔裡",
	-- {npc:251389} Akeri Duskblade
	["{npc:251389}, in the watchtower"] = "{npc:251389}，在瞭望塔裡",
	-- {npc:251379} Dorii Brightwhisper · {item:282416} Glowing Recall Crystal
	["{npc:251379}, the mage trainer: read the {item:282416} first"] = "{npc:251379}，法師訓練師：先閱讀{item:282416}",
	-- {npc:251373} Xyton Silverwind · {npc:251361} Rorian the Dayseeker
	["{npc:251373}, the druid trainer, on the ground floor of the tree behind {npc:251361}"] = "{npc:251373}，德魯伊訓練師，在{npc:251361}身後那棵樹的一樓",
	["The class trainers stand together in the grove"] = "職業訓練師都站在林地裡",

	-- Step 5: Raw Windstones and the Cirrusfly Queen
	-- {npc:251404} Cirrusfly Queen
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["Raw Windstones and the {npc:251404}"] = "原始風石與{npc:251404}",
	-- {quest:92463} The Cirrusfly Queen · {npc:249363} Yala Windwatcher
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["The Raw Windstones glitter on the ground just south of the grove. {quest:92463} hovers over the meadow further east, on the way to {npc:249363}."] = "原始風石在林地南邊的地上閃閃發光。{quest:92463}在更東邊的草地上空盤旋，就在前往{npc:249363}的路上。",

	-- Step 6: Thendal Grove turn-ins
	-- {area:16622} Thendal Grove
	["{area:16622} turn-ins"] = "{area:16622}繳交任務",

	-- Step 7: Yala Windwatcher
	-- {npc:249363} Yala Windwatcher · {npc:251143} Roiling Winds · {object:460002} Ley Line (no name in this language: may be words) · {spell:1259705} Read Leyline
	-- plural, as words: Al'Aketh Converts = {npc:251160} Al'Aketh Convert
	["{npc:249363} keeps watch east of the grove. The {npc:251143} and Al'Aketh Converts gather just north of her; the {object:460002} rises further north: cast your {spell:1259705} racial ability at it."] = "{npc:249363}在林地東邊守望。{npc:251143}和奧拉凱斯皈依者聚集在她北邊；{object:460002}在更北邊升起：對它施放你的種族技能{spell:1259705}。",
	-- {spell:1259705} Read Leyline · {object:460002} Ley Line (no name in this language: may be words)
	["Cast {spell:1259705} at the {object:460002}"] = "對{object:460002}施放{spell:1259705}",

	-- Step 9: Thendal Grove turn-ins
	["Level 4 spells"] = "4級法術",

	-- Step 10: Thendal Grove: kill these as you meet them
	-- {npc:251115} Urs'anah · {npc:250926} Scrawny Ursera
	-- plural, as words: Ursera Scavengers = {npc:250937} Ursera Scavenger
	["The Ursera Scavengers den west of the grove, with {npc:251115}, the matriarch, at the back of the den; {npc:250926} prowl the woods between the den and the grove."] = "厄塞拉食腐者在林地西邊築巢，主母{npc:251115}在巢穴深處；{npc:250926}在巢穴與林地之間的樹林裡遊蕩。",
	["Below ground"] = "地下",
	-- {item:252665} Head of Urs'anah
	["{item:252665}; below ground"] = "{item:252665}；在地下",

	-- Step 11: Aetheen of the Gales
	["Back east out of the den to the grove."] = "從巢穴向東返回林地。",

	-- Step 12: Hanaa Nightwind
	-- {npc:252095} Hanaa Nightwind · {npc:256935} Malduko Cloudcrush
	["{npc:252095} camps south-west of the grove, south of the Ursera den, on the way south to Shen'dar. The Al'Aketh thugs hold the camp south-west of her; {npc:256935} stands in its middle.\nCareful: {npc:256935} casts shocks; drag him clear of the other cultists before fighting so they don't join in."] = "{npc:252095}在林地西南邊、厄塞拉巢穴南邊紮營，就在南下前往申達爾的路上。奧拉凱斯暴徒佔據了她西南邊的營地；{npc:256935}站在營地中央。\n小心：{npc:256935}會施放電擊；開戰前把他引離其他邪教徒，以免他們加入戰鬥。",

	-- Step 13: Shen'dar Village
	-- {area:16624} Shen'dar Village · {npc:263664} Raan Wildwind · {npc:251523} Constable Aonda · {npc:251903} Rathiril Sunlance
	["Follow the road south to {area:16624}. {npc:263664} camps by the fire west of the village; {npc:251523} and {npc:251903} stand in its middle."] = "沿著道路向南前往{area:16624}。{npc:263664}在村子西邊的火堆旁紮營；{npc:251523}和{npc:251903}站在村子中央。",

	-- Step 14: Raan Wildwind
	-- {npc:263664} Raan Wildwind · {area:16624} Shen'dar Village · {quest:93159} The Strange Hermit
	["With a profession learned, {npc:263664} also offers its Camping 101, which its trainer in {area:16624} takes on the village round. {quest:93159} has his own for engineers."] = "學會一項專業後，{npc:263664}還會提供該專業的露營 101，由其在{area:16624}的訓練師在村裡那一輪接收。{quest:93159}為工程師準備了自己的任務。",
	-- {npc:263664} Raan Wildwind · {spell:1229451} Boosted Rest
	["/sit by {npc:263664}'s campfire until you get {spell:1229451}"] = "在{npc:263664}的營火旁 /sit，直到獲得{spell:1229451}",

	-- Step 15: Camping 101: Alchemy
	-- {npc:257019} Nyassa Swiftdraught · {skill:171} Alchemy
	["{npc:257019} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:171}技能達到20後，{npc:257019}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:257019} Nyassa Swiftdraught
	["{npc:263664}: for {npc:257019}"] = "{npc:263664}：交給{npc:257019}",

	-- Step 16: Camping 101: Blacksmithing
	-- {npc:251913} Aedi Thriceforged · {skill:164} Blacksmithing
	["{npc:251913} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:164}技能達到20後，{npc:251913}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:251913} Aedi Thriceforged
	["{npc:263664}: for {npc:251913}"] = "{npc:263664}：交給{npc:251913}",

	-- Step 17: Camping 101: First Aid
	-- {npc:257018} Naleeia Tattermend · {skill:129} First Aid
	["{npc:257018} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:129}技能達到20後，{npc:257018}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:257018} Naleeia Tattermend
	["{npc:263664}: for {npc:257018}"] = "{npc:263664}：交給{npc:257018}",

	-- Step 18: Camping 101: Fishing
	-- {npc:251992} Fenn Fairweather · {skill:356} Fishing
	["{npc:251992} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:356}技能達到20後，{npc:251992}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:251992} Fenn Fairweather
	["{npc:263664}: for {npc:251992}"] = "{npc:263664}：交給{npc:251992}",

	-- Step 19: Camping 101: Leatherworking
	-- {npc:251993} Indari Sunseam · {skill:165} Leatherworking
	["{npc:251993} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:165}技能達到20後，{npc:251993}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:251993} Indari Sunseam
	["{npc:263664}: for {npc:251993}"] = "{npc:263664}：交給{npc:251993}",

	-- Step 20: Camping 101: Mining
	-- {npc:257022} Messana Crestwind · {skill:186} Mining
	["{npc:257022} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:186}技能達到20後，{npc:257022}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:257022} Messana Crestwind
	["{npc:263664}: for {npc:257022}"] = "{npc:263664}：交給{npc:257022}",

	-- Step 21: Camping 101: Skinning
	-- {npc:257024} Mendalass Tattermend · {skill:393} Skinning
	["{npc:257024} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:393}技能達到20後，{npc:257024}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:257024} Mendalass Tattermend
	["{npc:263664}: for {npc:257024}"] = "{npc:263664}：交給{npc:257024}",

	-- Step 22: Camping 101: Tailoring
	-- {npc:251991} Taleen Shimmerthread · {skill:197} Tailoring
	["{npc:251991} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:197}技能達到20後，{npc:251991}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:251991} Taleen Shimmerthread
	["{npc:263664}: for {npc:251991}"] = "{npc:263664}：交給{npc:251991}",

	-- Step 23: Camping 101: Enchanting
	-- {npc:257020} Nasalanna Windsinger · {skill:333} Enchanting
	["{npc:257020} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:333}技能達到20後，{npc:257020}就會接收它：在那之前先採集或製作，指南會同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:257020} Nasalanna Windsinger
	["{npc:263664}: for {npc:257020}"] = "{npc:263664}：交給{npc:257020}",

	-- Step 24: Camping 101: Herbalism
	-- {npc:257021} Halassa Fernbreeze · {skill:182} Herbalism
	["{npc:257021} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "你的{skill:182}技能達到20時，{npc:257021}會接收它：在此之前採集或製作，指南同時繼續進行。",
	-- {npc:263664} Raan Wildwind · {npc:257021} Halassa Fernbreeze
	["{npc:263664}: for {npc:257021}"] = "{npc:263664}：交給{npc:257021}",

	-- Step 25: Zerril Softbreeze
	-- {npc:251905} Zerril Softbreeze
	["{npc:251905}: Camping 101 asks you to learn it"] = "{npc:251905}：露營 101 要求你學習這項技能",

	-- Step 26: Village quests
	["Village quests"] = "村莊任務",

	-- Step 28: Messana Crestwind
	-- {npc:257022} Messana Crestwind · {npc:251993} Indari Sunseam
	["{npc:257022}, beside {npc:251993}"] = "{npc:257022}，在{npc:251993}旁邊",

	-- Step 31: Aedi Thriceforged
	-- {npc:251913} Aedi Thriceforged · {npc:251991} Taleen Shimmerthread
	["{npc:251913}, beside {npc:251991}"] = "{npc:251913}，在{npc:251991}旁邊",

	-- Step 33: Nyassa Swiftdraught
	-- {npc:257019} Nyassa Swiftdraught · {npc:251905} Zerril Softbreeze
	["{npc:257019}, west of {npc:251905}"] = "{npc:257019}，在{npc:251905}西邊",

	-- Step 36: Naleeia Tattermend
	-- {npc:257018} Naleeia Tattermend
	["{npc:257018}, at the south side of the village"] = "{npc:257018}，在村子南側",

	-- Step 37: Fenn Fairweather
	-- {npc:251992} Fenn Fairweather
	["{npc:251992}, on the south edge of the village"] = "{npc:251992}，在村子南緣",

	-- Step 38: Halassa Fernbreeze
	-- {npc:257021} Halassa Fernbreeze
	["{npc:257021}, in the village"] = "{npc:257021}，在村子裡",

	-- Step 39: Prideclaws and Galestriders
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["Prideclaws and Galestriders"] = "群爪與逐風者",
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["Prideclaws and Galestriders roam the grasslands around the village. Galestriders drop both the eggs and the meat: most players get the eggs from the ones just west of the village."] = "群爪和逐風者在村子周圍的草原上遊蕩。逐風者會掉落蛋和肉：大多數玩家是從村子西邊不遠處的逐風者身上取得蛋。",

	-- Step 40: Village quests
	["The bounty board"] = "懸賞告示板",

	-- Step 42: Shen'dar Highlands: kill these as you meet them
	-- {area:16623} Shen'dar Highlands
	["{area:16623}: kill these as you meet them"] = "{area:16623}：遇到就殺",
	-- plural, as words: Highlands Bandits = {npc:251918} Highlands Bandit
	["The Highlands Bandits camp north-east of the village. \"Badwind\" Bennic waits at the far north end of their camp.\nCareful: the bandits stand in close groups and players often died in this camp: pull them one at a time from the edge."] = "高地強盜在村子東北方紮營。『惡風』班尼克在營地最北端等著。\n小心：強盜們站得很密集，很多玩家都死在這個營地：從邊緣一次拉一隻。",
	-- plural, as words: Highlands Bandits = {npc:251918} Highlands Bandit
	["Highlands Bandits"] = "高地強盜",
	["\"Badwind\" Bennic, below ground"] = "“惡風”本尼克，地下",

	-- Step 43: Shen'dar turn-ins
	["Shen'dar turn-ins"] = "申德村繳交任務",

	-- Step 44: Class trainer
	["Class trainer"] = "職業訓練師",

	-- Step 45: Paladin trainer
	["Paladin trainer"] = "聖騎士訓練師",
	-- {npc:5148} Beldruk Doombrow · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:5148} in {zone:1455}; {area:16624} has no paladin trainer"] = "{npc:5148}在{zone:1455}；{area:16624}沒有聖騎士訓練師",

	-- Step 46: Priest trainer
	["Priest trainer"] = "牧師訓練師",
	-- {zone:1438} Teldrassil · {area:16624} Shen'dar Village
	["Lariia in {zone:1438}; {area:16624} has no priest trainer"] = "拉瑞婭在{zone:1438}；{area:16624}沒有牧師訓練師",

	-- Step 47: Shaman trainer
	["Shaman trainer"] = "薩滿訓練師",
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:258098} in {zone:1455}; {area:16624} has no shaman trainer"] = "{npc:258098}在{zone:1455}；{area:16624}沒有薩滿訓練師",

	-- Step 48: Warlock trainer
	["Warlock trainer"] = "術士訓練師",
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:5172} in {zone:1455}; {area:16624} has no warlock trainer"] = "{zone:1455}的{npc:5172}；{area:16624}沒有術士訓練師",

	-- Step 49: Falaath Village
	-- {npc:257065} Missionary Jasaan · {quest:92529} Falaath Village · {spell:1254832} Mark of Akir
	["{npc:257065} waits at the entrance to {quest:92529}, south of Shen'dar. The {spell:1254832} lets you walk in among the faithful."] = "{npc:257065}在申德村南邊的{quest:92529}入口等候。{spell:1254832}讓你能走進信徒之間。",
	["Search the wardrobe"] = "搜查衣櫃",

	-- Step 50: Vulgara the Insatiable
	-- {npc:254589} Vulgara the Insatiable
	["{npc:254589} lurks in the hills south-west of the village, on the way back. {npc:254589} is elite: grouping up is advised."] = "{npc:254589}潛伏在村子西南方的山丘上，就在回程路上。{npc:254589}是精英：建議組隊。",

	-- Step 52: Shen'dar Highlands: kill these as you meet them
	-- {quest:92529} Falaath Village · {npc:251662} Living Lightning · {npc:251966} Commander Cyclas
	["Back in {quest:92529}: Stormcallers and {npc:251662} fill the village, the Stormcallers carry the stolen supplies, and {npc:251966} stands at its south end."] = "回到{quest:92529}：奧拉凱斯風暴召喚者和{npc:251662}遍布村中，風暴召喚者身上帶著被偷的補給品，{npc:251966}站在村子南端。",

	-- Step 53: The Western Watch
	-- {npc:252155} Peacekeeper Vaaniel · {npc:256966} Skypriest Aanders
	["{npc:252155} holds the western watch, south-west of Falaath. {npc:256966} and the fallen guards lie just south of her."] = "{npc:252155}駐守在法拉斯村西南方的西部守望。{npc:256966}和倒下的守衛就躺在她南邊。",
	-- {item:254871} Bloody Note
	["The {item:254871}"] = "{item:254871}",

	-- Step 54: Shen'dar Highlands: kill these as you meet them
	-- {item:263493} Hippogryph Down
	["Head north-west to the hippogryph nests on the western cliffs. {item:263493} lies around the nests; the Matriarch patrols among them.\nThe Novice Seers practise in the clearing west of Shen'dar, on the way back to the village."] = "向西北前往西面懸崖上的角鷹獸巢。{item:263493}散落在巢穴周圍；角鷹獸族母在巢穴之間巡邏。\n見習先知在申德村西邊的空地練習，就在回村子的路上。",

	-- Step 55: Shen'dar Village again
	-- {area:16624} Shen'dar Village
	["{area:16624} again"] = "再回{area:16624}",

	-- Step 57: Fendaal Windstone
	-- {area:16638} Valanaar · {npc:273017} Fendaal Windstone · {quest:98512} Al'Aketh Assassins
	["On the road south-east to {area:16638}, {npc:273017} watches the {quest:98512} just north of him.\nCareful: the {quest:98512} (9-10) stand close together: pull them one at a time."] = "在往東南前往{area:16638}的路上，{npc:273017}監視著他北邊不遠處的{quest:98512}。\n小心：{quest:98512}（9-10級）站得很近：一次拉一隻。",

	-- Step 58: Valanaar, the turncoat
	-- {area:16638} Valanaar
	["{area:16638}, the turncoat"] = "{area:16638}，叛徒",
	-- {npc:252448} Alvarion Windfield · {npc:252359} Lotheluum Starbreeze · {npc:259012} Ealaane Nimbuswalker
	["Speak to {npc:252448} by the inn on the west side, then cross town to {npc:252359} and {npc:259012}."] = "",
	-- {npc:252448} Alvarion Windfield
	["Listen to {npc:252448}'s story"] = "聆聽{npc:252448}的故事",

	-- Step 59: Valanaar
	-- {npc:252383} Valennia Stormfist · {npc:252476} Talaanis Shadowsong · {area:16638} Valanaar · {npc:252475} Elaadrin Evengale · {npc:253204} Dondallion Whisperwind
	["{npc:252383} and {npc:252476} stand at the north end of {area:16638}, {npc:252475} and {npc:253204} at the south end."] = "{npc:252383}和{npc:252476}站在{area:16638}北端，{npc:252475}和{npc:253204}在南端。",
	-- {npc:252476} Talaanis Shadowsong
	["{npc:252476}, upstairs"] = "{npc:252476}，在樓上",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, upstairs"] = "{npc:252383}，在樓上",

	-- Step 61: Skyhoppers
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers"] = "空躍者",
	-- {area:16638} Valanaar
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers swarm the fields west of {area:16638}."] = "空躍者成群出沒於{area:16638}西邊的田野。",

	-- Step 62: The road to Valanaar
	-- {area:16638} Valanaar
	["The road to {area:16638}"] = "前往{area:16638}的路",
	-- {npc:257006} Nyalah Brightfire · {npc:252448} Alvarion Windfield · {area:16638} Valanaar · {npc:252377} Seena Skybreaker · {npc:252389} Quel'ana Quickgale
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["{npc:257006} and {npc:252448} stand on {area:16638}'s west side, beside the inn; {npc:252377} and {npc:252389} train just west of {npc:257006}. Windsong Crawlers line the shore further west, around 51,70."] = "{npc:257006}和{npc:252448}站在{area:16638}西側、旅店旁；{npc:252377}和{npc:252389}在{npc:257006}正西訓練。再往西的海岸一線是風歌爬行者，座標約51,70。",
	-- {npc:252377} Seena Skybreaker · {npc:257006} Nyalah Brightfire · {npc:257196} Zaal Stormshield · {area:16629} Shrine of Akir
	["{npc:252377}, beside {npc:257006}: {npc:257196} holds the Bulwark at the {area:16629}"] = "{npc:252377}，在{npc:257006}旁邊：{npc:257196}在{area:16629}守著壁壘",
	-- {npc:252389} Quel'ana Quickgale · {npc:257006} Nyalah Brightfire · {item:15908} Taming Rod
	["{npc:252389}, beside {npc:257006}: the first {item:15908}"] = "{npc:252389}，在{npc:257006}旁：第一根{item:15908}",
	-- {npc:255940} Donaal Downbreeze
	["Innkeeper {npc:255940}, by the west gate"] = "旅店老闆{npc:255940}，在西門旁",
	-- {npc:257006} Nyalah Brightfire
	["{npc:257006}, inside"] = "{npc:257006}，室內",

	-- Step 64: The missing scholar
	["The missing scholar"] = "失蹤的學者",
	-- {object:581822} Bloodstained Satchel · {area:16638} Valanaar
	["The {object:581822} lies by the path west of {area:16638}."] = "{object:581822}在{area:16638}以西的小路旁。",
	-- {object:581822} Bloodstained Satchel
	["The {object:581822}"] = "{object:581822}",

	-- Step 65: Gustberry Lowlands
	-- {npc:254588} Windsong Crawler · {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod
	["{npc:254588}, among the crabs: tame one with {npc:252389}'s first {item:15908} while you are there"] = "{npc:254588}，在螃蟹群中：你在那裡時用{npc:252389}的第一根{item:15908}馴服一隻",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "馴服{npc:254588}",
	["Underwater"] = "在水下",

	-- Step 66: The missing scholar
	-- plural, as words: Shriekling Matriarchs = {npc:253283} Shriekling Matriarch
	["Fillion's camp is north-west of it, and the Shriekling Matriarchs nest just west of the camp."] = "菲利安的營地在它西北方，始祖鳥族母就在營地西邊築巢。",
	-- {item:257107} Shriekling Matriarch's Head
	["{item:257107}; below ground"] = "{item:257107}；在地下",

	-- Step 67: Aamelia Windfield
	-- {npc:252800} Aamelia Windfield
	["{npc:252800} runs the farm in the south-west lowlands."] = "{npc:252800}在西南低地經營農場。",

	-- Step 68: Gustberry Lowlands: kill these as you meet them
	-- {area:16626} Gustberry Lowlands
	["{area:16626}: kill these as you meet them"] = "{area:16626}：遇到就殺",
	-- {quest:92683} Flutterfly Dust · {npc:250929} Malfunctioning Cyclone Construct
	-- plural, as words: Ripe Stormapples = {item:253591} Ripe Stormapple · Hungry Bandits = {npc:252802} Hungry Bandit · Ornery Galestriders = {npc:251707} Ornery Galestrider
	["Ripe Stormapples and Hungry Bandits are in the orchard by the farm, {quest:92683} in the fields north-east of it, Ornery Galestriders all around. The {npc:250929} stands in the field north-east of the farm."] = "熟透的風暴蘋果和飢餓的強盜在農場旁的果園裡，{quest:92683}在農場東北方的田野中，暴躁的逐風者則到處都是。{npc:250929}站在農場東北方的田野裡。",

	-- Step 69: Aamelia Windfield again
	-- {npc:252800} Aamelia Windfield
	["{npc:252800} again"] = "再找{npc:252800}",
	-- {npc:252800} Aamelia Windfield
	["Back to {npc:252800} at the farmhouse."] = "回到農舍的{npc:252800}那裡。",

	-- Step 70: Bandit Highwaymen
	["Bandit Highwaymen"] = "強盜路霸",
	["The Bandit Highwaymen hold the hills north of the farm."] = "強盜路霸佔據農場北邊的山丘。",

	-- Step 71: Standing our ground
	["Standing our ground"] = "堅守陣地",
	-- {npc:252800} Aamelia Windfield
	["{npc:252800}, at the farmhouse"] = "{npc:252800}，在農舍",
	-- {npc:252800} Aamelia Windfield
	["Tell {npc:252800} you're ready"] = "告訴{npc:252800}你準備好了",

	-- Step 72: Valanaar turn-ins
	-- {area:16638} Valanaar
	["{area:16638} turn-ins"] = "{area:16638}繳交任務",
	-- {npc:252359} Lotheluum Starbreeze · {quest:94006} The Great Ursera Spirit
	["{npc:252359}, between the west gate and Valennia's house: {quest:94006}"] = "{npc:252359}，在西門和瓦倫妮亞的房子之間：{quest:94006}",

	-- Step 73: Valanaar turn-ins
	-- {npc:252373} Anathamaas Aetherwind
	["{npc:252373}, the mage trainer"] = "{npc:252373}，法師訓練師",

	-- Step 74: Taming the Beast
	-- {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod · {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider · Vuldren Alphas = {npc:250874} Vuldren Alpha
	["{npc:252389} takes back the first {item:15908} and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. {npc:254411}, beside her, teaches {spell:5149}."] = "{npc:252389}收回第一根{item:15908}，再逐一交給你兩根：暴躁的疾風行者和鷲龍頭領就在她北邊的田野上游蕩。用對應的馴獸棒馴服每隻，再把馴獸棒帶回給她。她旁邊的{npc:254411}教授{spell:5149}。",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "用{item:15908}馴服牠",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "馴服{npc:251707}",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "馴服{npc:250874}",

	-- Step 75: The Windstone Formations
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations"] = "風石岩層",
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations stand on the rise west of Fillion's camp."] = "風石岩層位於菲利安營地西邊的高地上。",
	-- {item:262668} Wind-Infused Bough
	["{item:262668}: by the formations"] = "{item:262668}：在石陣旁",

	-- Step 77: The eastern watchtower
	["The eastern watchtower"] = "東部瞭望塔",
	-- {npc:252378} Yorana Windyreed · {area:16638} Valanaar · {npc:252666} Commander Belguilos
	["{npc:252378} holds the watchtower north of {area:16638}. The Al'Aketh camp is just west of the tower, its healers around 65,68 and 65,65; {npc:252666} stands at its north end. The Al'Aketh there drop Windstone Charms."] = "{npc:252378}駐守在{area:16638}北邊的瞭望塔。奧拉凱斯營地就在塔的西邊，治療者在65,68和65,65附近；{npc:252666}站在營地北端。那裡的奧拉凱斯敵人會掉落奧拉凱斯風石符咒。",

	-- Step 78: Urs'endris
	-- {npc:255853} Urs'endris · {npc:258443} Ur'endra · {area:16623} Shen'dar Highlands · {area:16638} Valanaar
	["{npc:255853} waits by the falls just north of the watchtower. {npc:258443} prowls the {area:16623} south-west of the dead cultist, where you go after {area:16638}."] = "{npc:255853}在瞭望塔北邊不遠的瀑布旁等候。{npc:258443}在死去的教徒西南方的{area:16623}徘徊，你在{area:16638}之後就會去那裡。",

	-- Step 80: The dead cultist
	["The dead cultist"] = "死去的教徒",
	-- {npc:273017} Fendaal Windstone
	["North-west of Valanaar along the road, past {npc:273017}: the dead cultist lies just north of him."] = "沿著道路前往瓦拉納爾西北方，經過{npc:273017}：死去的教徒就躺在他北邊。",
	["Search the dead cultist"] = "搜查死去的教徒",
	["Inside"] = "在裡面",
	-- {npc:258443} Ur'endra
	["{npc:258443}, in the highlands south-west of the cultist"] = "{npc:258443}，在教徒西南方的高地上",

	-- Step 81: Desperate times
	["Desperate times"] = "危急時刻",

	-- Step 82: Desperate Times
	-- {npc:252475} Elaadrin Evengale · {npc:251968} Ayessa Dawnsinger
	["Valennia asks you to hear out both leaders: {npc:252475} of the Alliance and {npc:251968} of the Horde. {npc:251968}'s name shows red to you, but she talks to you all the same, and the quest needs both."] = "瓦蘭妮雅要你聽聽兩位領袖的說法：聯盟的{npc:252475}和部落的{npc:251968}。{npc:251968}的名字對你顯示為紅色，但她照樣會跟你對話，而任務需要兩人都談過。",
	["Upstairs"] = "樓上",

	-- Step 84: Paladin trainer
	-- {npc:5148} Beldruk Doombrow · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5148} in {zone:1455}; {area:16638} has no paladin trainer"] = "{npc:5148}在{zone:1455}；{area:16638}沒有聖騎士訓練師",

	-- Step 85: Priest trainer
	-- {npc:5141} Theodrus Frostbeard · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5141} in {zone:1455}; {area:16638} has no priest trainer"] = "{npc:5141}在{zone:1455}；{area:16638}沒有牧師訓練師",

	-- Step 86: Shaman trainer
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:258098} in {zone:1455}; {area:16638} has no shaman trainer"] = "{npc:258098}在{zone:1455}；{area:16638}沒有薩滿訓練師",

	-- Step 87: Warlock trainer
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5172} in {zone:1455}; {area:16638} has no warlock trainer"] = "{zone:1455}的{npc:5172}；{area:16638}沒有術士訓練師",

	-- Step 88: Desperate times
	-- {npc:253844} Valennia Stormfist
	["Meet {npc:253844} at the gate"] = "在大門與{npc:253844}會合",
	-- {npc:255853} Urs'endris · {area:16638} Valanaar · {spell:5487} Bear Form
	["{npc:255853}, by the falls north-east of {area:16638}, on the way north: {spell:5487}"] = "{npc:255853}，在{area:16638}東北方瀑布旁，就在向北的路上：{spell:5487}",

	-- Step 89: Elegael Thornpaw
	-- {area:16631} Shadowgale Forest · {npc:257944} Elegael Thornpaw
	["Head north into {area:16631}. {npc:257944} camps in its east."] = "向北進入{area:16631}。{npc:257944}在森林東部紮營。",

	-- Step 90: Shadowgale Forest: kill these as you meet them
	-- {area:16631} Shadowgale Forest
	["{area:16631}: kill these as you meet them"] = "{area:16631}：遇到就殺",
	-- {npc:257944} Elegael Thornpaw · {item:265105} Lady's Tear Moss
	-- plural, as words: Al'Aketh Stormchasers = {npc:252664} Al'Aketh Stormchaser
	["Al'Aketh Stormchasers and Footsoldiers camp just north of {npc:257944} and drop the heirloom; the Shrieklings west of her drop the feathers and talons; the {item:265105} grows along the stream west of her."] = "奧拉凱斯追風者和步行兵就在{npc:257944}北邊紮營，會掉落傳家寶；她西邊的始祖鳥會掉落羽毛和利爪；{item:265105}沿著她西邊的溪流生長。",

	-- Step 91: Elegael Thornpaw again
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944} again"] = "再找{npc:257944}",

	-- Step 92: Vayn Moongaze
	-- {npc:254151} Vayn Moongaze · {npc:258130} Jorel Windsinger · {npc:258134} Naaleos Leafwhisper · {npc:257944} Elegael Thornpaw · {npc:253622} Commander Haalien · {quest:94490} Ripped Missive · {quest:94489} The Wounds of Betrayal
	["{npc:254151}, {npc:258130} and {npc:258134} are north-east of {npc:257944}; {npc:253622} stands east of them. Haalien also drops a {quest:94490}. For {quest:94489}, enter the Nightfang Den, heal 7 injured druids and find {npc:258130}."] = "{npc:254151}、{npc:258130}和{npc:258134}在{npc:257944}東北方；{npc:253622}站在他們東邊。哈利安也會掉落{quest:94490}。{quest:94489}：進入Nightfang Den，治療7名受傷的德魯伊，並找到{npc:258130}。",
	["Heal the injured druids in the Nightfang Den"] = "在Nightfang Den治療受傷的德魯伊",
	-- {npc:258130} Jorel Windsinger
	["Find {npc:258130}"] = "找到{npc:258130}",
	-- {item:258771} Al'Aketh Cultist's Ear · {npc:254151} Vayn Moongaze
	["{item:258771}: the Stormchasers and Footsoldiers around {npc:254151}'s camp"] = "{item:258771}：{npc:254151}營地周圍的逐風者和步兵",

	-- Step 93: Elegael Thornpaw, the missive
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944}, the missive"] = "{npc:257944}，信件",

	-- Step 94: The Strange Hermit
	-- {quest:93159} The Strange Hermit · {npc:257944} Elegael Thornpaw
	-- plural, as words: Zephyrseed Cones = {object:613238} Zephyrseed Cone
	["{quest:93159} lives west of {npc:257944}. The Zephyrseed Cones lie in the woods between his hut and {npc:257944}."] = "{quest:93159}住在{npc:257944}西邊。和風之種錐果散落在他的小屋與{npc:257944}之間的樹林裡。",

	-- Step 95: Camping 101: Engineering
	-- {quest:93159} The Strange Hermit · {skill:202} Engineering
	["{quest:93159} has a Camping 101 for engineers too, and takes it back once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{quest:93159}也為工程師準備了露營 101，並在你的{skill:202}技能達到20時收回：在此之前採集或製作，指南同時繼續進行。",

	-- Step 96: Ruins of Ban'aethal: kill these as you meet them
	-- {area:16833} Ruins of Ban'aethal
	["{area:16833}: kill these as you meet them"] = "{area:16833}：遇到就殺",
	-- {item:266433} Abandoned Belongings · {npc:259013} Resaan Nimbuswalker
	-- plural, as words: Wind Hollows = {npc:251676} Wind Hollow
	["North of the cones: the Wind Hollows drift around the refugees' camp, the {item:266433} lie between the tents, and {npc:259013} lies at its north end."] = "錐果的北邊：風之空靈在難民營地周圍飄蕩，{item:266433}散落在帳篷之間，{npc:259013}躺在營地北端。",

	-- Step 97: Back to the Hermit
	["Back to the Hermit"] = "返回隱士處",

	-- Step 98: Strange Hermit
	-- {npc:251684} Strange Hermit
	["talk to the {npc:251684}"] = "與{npc:251684}對話",

	-- Step 99: The Shrine of Akir
	-- {area:16629} Shrine of Akir
	["The {area:16629}"] = "{area:16629}",
	-- {area:16629} Shrine of Akir · {npc:253576} Hyusaa Quickbreeze · {npc:253590} Valennia Stormfist
	["Fight north to the {area:16629}. Guardians, Spiritcallers and Blademasters hold the approach; {npc:253576} waits at the shrine's door, {npc:253590} inside the inner sanctum."] = "一路向北殺到{area:16629}。奧拉凱斯守護者、招魂師和大劍師守著通道；{npc:253576}在聖殿門口等候，{npc:253590}在內殿裡。",
	-- {item:263993} Skybreaker Bulwark · {npc:257196} Zaal Stormshield
	["{item:263993}: {npc:257196} holds it, west of the shrine's approach; defeat him for it on the way in"] = "{item:263993}：在{npc:257196}身上，位於聖殿通道西邊；進去的路上擊敗他取得",
	-- {npc:253590} Valennia Stormfist
	["{npc:253590}, in the sanctum; upstairs"] = "{npc:253590}，在內殿裡；在樓上",

	-- Step 100: Portal to Rohashi Spires
	-- {area:16630} Rohashi Spires
	["Portal to {area:16630}"] = "通往{area:16630}的傳送門",

	-- Step 101: High Priestess Lorthuna
	-- {area:16630} Rohashi Spires · {npc:252475} Elaadrin Evengale · {object:617084} Portal to Valanaar (no name in this language: may be words)
	["Lorthuna waits up on the {area:16630}, east of the shrine: take the Portal to {area:16630} in the inner sanctum, beside Valennia, and cross the heights east to {npc:252475}. When she falls, the {object:617084} beside her takes you back to town."] = "洛爾圖娜在神殿以東的{area:16630}上方等候：在內殿瓦倫妮婭身旁乘通往{area:16630}的傳送門，再向東穿過高地到達{npc:252475}。她倒下後，她身旁的{object:617084}會把你送回城裡。",

	-- Step 102: Valanaar, the fate of Zephras
	-- {area:16638} Valanaar
	["{area:16638}, the fate of Zephras"] = "{area:16638}，微風島的命運",
	-- {object:617084} Portal to Valanaar (no name in this language: may be words) · {npc:252475} Elaadrin Evengale · {npc:252476} Talaanis Shadowsong · {npc:259012} Ealaane Nimbuswalker
	["The {object:617084} sets you down beside {npc:252475} at the south end of the town. {npc:252476} is at the north end, {npc:259012} a few steps north-west of her."] = "{object:617084}會把你送到城鎮南端的{npc:252475}身旁。{npc:252476}在北端，{npc:259012}在她西北邊幾步遠。",

	-- Step 105: Elaadrin Evengale
	-- {npc:252475} Elaadrin Evengale · {area:279} Dalaran · {area:16638} Valanaar · {npc:259084} Denaaris Stargale
	["{npc:252475} sends you on to {area:279}. Take the skycutter from the dock tower just south of {area:16638}: it lands by the Kirin Tor camp west of {area:279}, beside {npc:259084} and the Skyborne Portal."] = "{npc:252475}派你前往{area:279}。從{area:16638}正南的碼頭塔乘飛空艇：它會降落在{area:279}以西的肯瑞託營地旁，就在{npc:259084}和天裔傳送門旁。",
	-- {npc:252475} Elaadrin Evengale · {npc:259084} Denaaris Stargale
	["{npc:252475}: {npc:259084} waits by the Skyborne portal"] = "{npc:252475}：{npc:259084}在天裔精靈傳送門旁等候",

	-- Step 106: Leave Zephras Isle to Alterac Mountains
	-- {zone:2521} Zephras Isle · {zone:1416} Alterac Mountains
	["Leave {zone:2521} to {zone:1416}"] = "離開{zone:2521}前往{zone:1416}",

	-- Step 107: Denaaris Stargale
	-- {npc:259084} Denaaris Stargale · {area:279} Dalaran · {zone:1453} Stormwind
	["{npc:259084} stands beside the Skyborne Portal, where the skycutter lands by the Kirin Tor camp west of {area:279}. The portal takes you to {zone:1453}."] = "{npc:259084}站在天裔精靈傳送門旁，也就是{area:279}西邊祈倫托營地旁的天空快艇降落處。傳送門會帶你前往{zone:1453}。",
	-- {npc:259084} Denaaris Stargale
	["{npc:259084}, inside"] = "{npc:259084}，在裡面",
	-- {npc:270459} Alfina Nightgaze · {npc:259084} Denaaris Stargale · {npc:5504} Sheldras Moontree · {zone:1453} Stormwind
	["{npc:270459}, beside {npc:259084}: for {npc:5504} in {zone:1453}"] = "{npc:270459}，在{npc:259084}旁邊：交給{zone:1453}的{npc:5504}",
	-- {object:631299} Skyborne Portal to Stormwind
	["{object:631299}, inside"] = "{object:631299}，在裡面",

	-- Step 108: Stormwind flight master
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453}飛行管理員",

	-- Step 109: Stormwind Keep
	-- {object:2117} Stormwind Keep · {zone:1436} Westfall
	["Bolvar Fordragon stands in the throne room of {object:2117}, at the north end of the city. Then leave by the main gate for {zone:1436}."] = "伯瓦爾·弗塔根公爵站在城市北端{object:2117}的王座廳裡。然後從正門離開，前往{zone:1436}。",
	-- {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["For {npc:234} at {area:108}"] = "交給{area:108}的{npc:234}",

	-- Step 110: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {zone:1436} Westfall
	["{npc:1646} stands in {object:2098}, on the way from the Keep to the main gate: his compass is in his old house in {zone:1436}, on the way."] = "{npc:1646}站在從要塞到正門途中的{object:2098}：他的羅盤在{zone:1436}的舊居中，之後順路去取。",

	-- Step 111: Stormwind trainers
	-- {zone:1453} Stormwind
	["{zone:1453} trainers"] = "{zone:1453}訓練師",
	-- {zone:1453} Stormwind · {object:2100} Old Town · {object:28027} Dwarven District · {object:2101} Mage Quarter · {npc:5504} Sheldras Moontree
	["Level 14 spells while you're in {zone:1453}: warriors and rogues train in {object:2100}, hunters in the {object:28027}, mages in the Wizard's Sanctum of the {object:2101}. Druids train with {npc:5504} below."] = "趁你在{zone:1453}時學習14級法術：戰士和盜賊在{object:2100}訓練，獵人在{object:28027}，法師在{object:2101}的法師塔。德魯伊則在下方向{npc:5504}學習。",

	-- Step 112: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "趁在這裡：向{npc:11867}學習{spell:202}（{object:2096}，10銀）；雙手武器讓戰士練級最快。",

	-- Step 113: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "順便：在{npc:11867}處學習法杖（{object:2096}，10銀幣）；獵人的近戰武器主要看屬性，而雙手武器屬性最多。",

	-- Step 114: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "順便：在{npc:11867}處學習劍（{object:2096}，10銀幣）；主手持劍能讓盜賊穩定升級。",

	-- Step 116: Sheldras Moontree
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {spell:499} Cat Form · {zone:1439} Darkshore
	["{npc:5504}, {zone:1453}'s druid trainer, teaches you {spell:18960}. {npc:11802}'s welcome waits for your {spell:499} trip at the end of {zone:1439}."] = "{npc:5504}是{zone:1453}的德魯伊訓練師，會教你{spell:18960}。{npc:11802}的歡迎任務在你{spell:499}任務旅程的終點{zone:1439}等著你。",

	-- Step 117: Druid trainer
	["Druid trainer"] = "德魯伊訓練師",
	-- {npc:5504} Sheldras Moontree
	["Level 14 spells while you're with {npc:5504}."] = "趁你在{npc:5504}那裡時學習14級法術。",

	-- Step 119: Jennea Cannon
	-- {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {quest:1861} Mirror Lake
	["{npc:5497} stands in the Wizard's Sanctum, the tower of the {object:2101}; she gives you a flask for the {quest:1861} waterfall."] = "{npc:5497}站在{object:2101}的法師塔裡；她會給你一個裝{quest:1861}瀑布水的瓶子。",

	-- Step 120: Mirror Lake
	-- {quest:1861} Mirror Lake · {zone:1453} Stormwind · {zone:1436} Westfall
	["The {quest:1861} waterfall is south-west of {zone:1453}'s main gate, on the way west to {zone:1436}."] = "{quest:1861}的瀑布在{zone:1453}正門西南方，位於向西前往{zone:1436}的路上。",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back to Shen'dar"] = "返回申德村",
	-- ["Bolvar Fordragon stands in the throne room of {object:2117}, at the north end of the city. Then leave by the main gate for {area:40}."] = "伯瓦爾·弗塔根公爵站在城市北端{object:2117}的王座廳裡。然後從正門離開，前往{area:40}。",
	-- ["Cast Read Ley Line at the {object:460002}"] = "對{object:460002}施放你的種族技能",
	-- ["Each of Quel'ana's quests hands you a {item:15908}: use it on the beast she names, then bring the rod back to her in {area:16638}. Windsong Crawlers line the shore west of town; Vuldren Alphas and Ornery Galestriders roam the {area:16626} around the Windfield farm. Her sister {npc:254411} stands beside her."] = "奎爾安娜的每個任務都會給你一根{item:15908}：對她指定的野獸使用，然後把馴獸棒帶回{area:16638}交給她。風歌蟹遍布城鎮西邊的海岸；弗德飛狐首領和暴躁的逐風者在荒原農場周圍的{area:16626}遊蕩。她的妹妹{npc:254411}站在她身旁。",
	-- ["Find Fillion and his bedroll"] = "找到菲利安和他的鋪蓋",
	-- ["Havoc in Falaath"] = "法拉斯村的混亂",
	-- ["Heal 7 druids in the Nightfang Den, then find {npc:258130}"] = "在巢穴中治療7名德魯伊，然後找到{npc:258130}",
	-- ["Jump off the top of the watchtower and use {spell:1259416} to float down to {npc:251361}, west of the tower."] = "從瞭望塔頂跳下，使用{spell:1259416}飄落到塔西的{npc:251361}處。",
	-- ["Leave {zone:1453} by the main gate. The {quest:1861} waterfall is south-west of the gates, on the way west to {area:40}: fill {item:7207} at its base."] = "從正門離開{zone:1453}。{quest:1861}瀑布在城門西南方，位於往西前往{area:40}的路上：在瀑布底部裝滿{item:7207}。",
	-- ["Leave {zone:1453} by the main gate. The {quest:1861} waterfall is south-west of the gates, on the way west to {zone:1436}: fill {item:7207} at its base."] = "從正門離開{zone:1453}。{quest:1861}瀑布在城門西南方，位於向西前往{zone:1436}的路上：在瀑布底下裝滿{item:7207}。",
	-- ["Level 6 spells"] = "6級法術",
	-- ["Lorthuna waits on the eastern shore of the isle, east of the {area:16629}."] = "洛舒娜在島嶼東岸、{area:16629}東邊等候。",
	-- ["Rally Valennia, {npc:251968} (west of town) and {npc:252475}"] = "召集維菈妮雅、{npc:251968}（城鎮西邊）和{npc:252475}",
	-- ["Rorian: {quest:92485}"] = "羅里安：{quest:92485}",
	-- ["Skycutter to {area:279}"] = "搭天空快艇前往{area:279}",
	-- ["Speak with {npc:251903} and {npc:254089}, north-west of the village"] = "與村子西北方的{npc:251903}和{npc:254089}交談",
	-- ["Stand with {npc:252800} against {npc:252863}"] = "與{npc:252800}一起對抗{npc:252863}",
	-- ["Take the road south-east. {npc:257006} and {npc:252448} stand by the road west of {area:16638}; Windsong Crawlers line the shore further west, around 51,70."] = "沿著道路向東南走。{npc:257006}和{npc:252448}站在{area:16638}西邊的路旁；風歌蟹遍布更西邊的海岸，約在51,70附近。",
	-- ["The Highlands Bandits camp north-east of the village. \"Badwind\" Bennic waits at the far north end of their camp."] = "高地強盜在村子東北方紮營。『惡風』班尼克在營地最北端等著。",
	-- ["The Novice Seers practise in the clearing west of Shen'dar."] = "見習先知在申德村西邊的空地上練習。",
	-- ["The Windfield farm"] = "荒原農場",
	-- ["The hippogryph roost"] = "角鷹獸棲地",
	-- ["The refugees' camp"] = "難民營地",
	-- ["The skycutter"] = "天空快艇",
	-- ["The skycutter docks at the tower south of {area:16638}. It lands by the Kirin Tor camp on the lake shore west of {area:279}."] = "天空快艇停靠在{area:16638}南邊的塔上。它會降落在{area:279}西邊湖岸的祈倫托營地旁。",
	-- ["Use {spell:1259416}"] = "使用{spell:1259416}",
	-- ["Vuldren and Cirrusflies"] = "弗德飛狐與捲雲蜂",
	-- ["Windshaper Novice Seers"] = "塑風者見習先知",
	-- ["With a profession learned, {npc:263664} also offers its Camping 101, which its trainer in {area:16624} takes on the village round."] = "學會一項專業技能後，{npc:263664}也會提供該專業的「露營入門」任務，由{area:16624}的專業訓練師在繞村途中接手。",
	-- ["{item:262668}: by the wind shrine south of {quest:92529}"] = "{item:262668}：在{quest:92529}南邊的風之神殿旁",
	-- ["{npc:249363} keeps watch east of the grove. The {npc:251143} and Al'Aketh Converts gather just north of her; the {object:460002} rises further north: cast your Read Ley Line racial ability at it."] = "{npc:249363}在林地東邊守望。{npc:251143}和奧拉凱斯皈依者聚集在她北邊；{object:460002}在更北邊升起：對它施放你的種族技能。",
	-- ["{npc:250926} and {npc:251115}"] = "{npc:250926}與{npc:251115}",
	-- ["{npc:250926} prowl the woods just west of the grove; the Ursera Scavengers den further west, with {npc:251115}, the matriarch, at the back of the den."] = "{npc:250926}在林地西邊的樹林裡徘徊；熊獸食腐者的巢穴在更西邊，族母{npc:251115}在巢穴深處。",
	-- ["{npc:251913}, beside her: Camping 101, blacksmiths"] = "{npc:251913}，在她旁邊：露營入門，鍛造師",
	-- ["{npc:251991}: Camping 101, tailors"] = "{npc:251991}：露營入門，裁縫師",
	-- ["{npc:251992}, on the south edge of the village: Camping 101, fishers"] = "{npc:251992}，在村子南緣：露營入門，釣魚者",
	-- ["{npc:251993}: Camping 101, leatherworkers"] = "{npc:251993}：露營入門，製皮師",
	-- ["{npc:252095} camps south of the Ursera den. The Al'Aketh thugs hold the camp south-west of her; {npc:256935} stands in its middle."] = "{npc:252095}在熊獸巢穴南邊紮營。奧拉凱斯暴徒佔據她西南方的營地；{npc:256935}站在營地中央。",
	-- ["{npc:254588}: tame it with the {item:15908}"] = "{npc:254588}：用{item:15908}馴服牠",
	-- ["{npc:257018}, at the south side of the village: Camping 101, {skill:129}"] = "{npc:257018}，在村子南側：露營入門，{skill:129}",
	-- ["{npc:257019}, west of {npc:251905}: Camping 101, alchemists"] = "{npc:257019}，在{npc:251905}西邊：露營入門，煉金師",
	-- ["{npc:257020}: Camping 101, enchanters"] = "{npc:257020}：露營入門，附魔師",
	-- ["{npc:257022}, beside her: Camping 101, miners"] = "{npc:257022}，在她旁邊：露營入門，採礦者",
	-- ["{npc:257024}: Camping 101, skinners"] = "{npc:257024}：露營入門，剝皮者",
	-- ["{npc:263664}, alchemists: for {npc:257019}"] = "{npc:263664}，煉金師：交給{npc:257019}",
	-- ["{npc:263664}, blacksmiths: for {npc:251913}"] = "{npc:263664}，鍛造師：交給{npc:251913}",
	-- ["{npc:263664}, enchanters: for {npc:257020}"] = "{npc:263664}，附魔師：交給{npc:257020}",
	-- ["{npc:263664}, fishers: for {npc:251992}"] = "{npc:263664}，釣魚者：交給{npc:251992}",
	-- ["{npc:263664}, leatherworkers: for {npc:251993}"] = "{npc:263664}，製皮師：交給{npc:251993}",
	-- ["{npc:263664}, miners: for {npc:257022}"] = "{npc:263664}，採礦者：交給{npc:257022}",
	-- ["{npc:263664}, skinners: for {npc:257024}"] = "{npc:263664}，剝皮者：交給{npc:257024}",
	-- ["{npc:263664}, tailors: for {npc:251991}"] = "{npc:263664}，裁縫師：交給{npc:251991}",
	-- ["{npc:263664}, {skill:129}: for {npc:257018}"] = "{npc:263664}，{skill:129}：交給{npc:257018}",
}
