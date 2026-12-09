-- Turkish (trTR): the guide forever/alliance/skyborne/01-zephras-isle (forever/alliance/skyborne/01-zephras-isle.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Thendal Grove
	-- {area:16622} Thendal Grove · {npc:251362} Ailee Farheart · {npc:251361} Rorian the Dayseeker · {npc:251368} Elatrell Featherlight
	["You wake in {area:16622}. {npc:251362} stands beside you; {npc:251361} is a few steps west, {npc:251368} by the south edge of the grove."] = "{area:16622} korusunda uyanırsın. {npc:251362} yanında durur; {npc:251361} birkaç adım batıda, {npc:251368} ise korunun güney kenarında.",

	-- Step 2: Thendal Grove: kill these as you meet them
	-- {area:16622} Thendal Grove
	["{area:16622}: kill these as you meet them"] = "{area:16622}: karşına çıktıkça bunları öldür",
	-- {npc:250873} Juvenile Vuldren
	["{npc:250873} and Pesky Cirrusflies roam the meadow just south-east of the grove."] = "{npc:250873} ve Pesky Cirrusfly'lar korunun hemen güneydoğusundaki çayırda dolaşır.",

	-- Step 3: Back to Thendal Grove
	-- {area:16622} Thendal Grove
	["Back to {area:16622}"] = "{area:16622} korusuna dön",
	-- {npc:257554} Halaan Hawk-Eye · {npc:263113} Myriaal Mistwake · {npc:251368} Elatrell Featherlight
	["{npc:257554} and {npc:263113} stand at the top of the watchtower, a few steps north-east of {npc:251368}."] = "{npc:257554} ve {npc:263113} gözetleme kulesinin tepesinde durur; kule {npc:251368} yanından birkaç adım kuzeydoğuda.",
	-- {npc:257554} Halaan Hawk-Eye
	["Listen to {npc:257554}"] = "{npc:257554}'ı dinle",

	-- Step 4: Rorian the Dayseeker
	-- {spell:1259416} Walk on Air · {npc:251361} Rorian the Dayseeker
	["{spell:1259416} floats down from the top of the watchtower to {npc:251361}, west of the tower."] = "{spell:1259416} ile gözetleme kulesinin tepesinden süzülerek kulenin batısındaki {npc:251361} yanına inersin.",
	-- {npc:251361} Rorian the Dayseeker · {item:4100} Crumpled Note
	["{npc:251361}: the {item:4100}"] = "{npc:251361}: {item:4100}",
	-- {npc:251361} Rorian the Dayseeker
	["{npc:251361}: a note from your trainer"] = "{npc:251361}: eğitmeninden bir not",
	-- {npc:251361} Rorian the Dayseeker · {item:9547} Simple Note
	["{npc:251361}: read the {item:9547}"] = "{npc:251361}: {item:9547} notunu oku",
	-- {npc:251964} Blademaster Ren
	["{npc:251964}, in the watchtower"] = "{npc:251964}, gözetleme kulesinde",
	-- {npc:251389} Akeri Duskblade
	["{npc:251389}, in the watchtower"] = "{npc:251389}, gözetleme kulesinde",
	-- {npc:251379} Dorii Brightwhisper · {item:282416} Glowing Recall Crystal
	["{npc:251379}, the mage trainer: read the {item:282416} first"] = "{npc:251379}, Mage eğitmeni: önce {item:282416} eşyasını oku",
	-- {npc:251373} Xyton Silverwind · {npc:251361} Rorian the Dayseeker
	["{npc:251373}, the druid trainer, on the ground floor of the tree behind {npc:251361}"] = "{npc:251373}, Druid eğitmeni, {npc:251361}'ın arkasındaki ağacın zemin katında",
	["The class trainers stand together in the grove"] = "Sınıf eğitmenleri korunun içinde bir arada durur",

	-- Step 5: Raw Windstones and the Cirrusfly Queen
	-- {npc:251404} Cirrusfly Queen
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["Raw Windstones and the {npc:251404}"] = "Raw Windstone'lar ve {npc:251404}",
	-- {quest:92463} The Cirrusfly Queen · {npc:249363} Yala Windwatcher
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["The Raw Windstones glitter on the ground just south of the grove. {quest:92463} hovers over the meadow further east, on the way to {npc:249363}."] = "Raw Windstone'lar korunun hemen güneyinde yerde parıldar. {quest:92463} daha doğuda, {npc:249363} yanına giderken yolda, çayırın üzerinde süzülür.",

	-- Step 6: Thendal Grove turn-ins
	-- {area:16622} Thendal Grove
	["{area:16622} turn-ins"] = "{area:16622} teslimleri",

	-- Step 7: Yala Windwatcher
	-- {npc:249363} Yala Windwatcher · {npc:251143} Roiling Winds · {object:460002} Ley Line · {spell:1259705} Read Leyline
	-- plural, as words: Al'Aketh Converts = {npc:251160} Al'Aketh Convert
	["{npc:249363} keeps watch east of the grove. The {npc:251143} and Al'Aketh Converts gather just north of her; the {object:460002} rises further north: cast your {spell:1259705} racial ability at it."] = "{npc:249363} korunun doğusunda nöbet tutar. {npc:251143} ve Al'Aketh Convert'ler onun hemen kuzeyinde toplanır; {object:460002} daha kuzeyde yükselir: ırk becerin {spell:1259705}'ı onun üzerinde kullan.",
	-- {spell:1259705} Read Leyline · {object:460002} Ley Line
	["Cast {spell:1259705} at the {object:460002}"] = "{object:460002} üzerinde {spell:1259705} kullan",

	-- Step 9: Thendal Grove turn-ins
	["Level 4 spells"] = "4. seviye büyüleri",

	-- Step 10: Thendal Grove: kill these as you meet them
	-- {npc:251115} Urs'anah · {npc:250926} Scrawny Ursera
	-- plural, as words: Ursera Scavengers = {npc:250937} Ursera Scavenger
	["The Ursera Scavengers den west of the grove, with {npc:251115}, the matriarch, at the back of the den; {npc:250926} prowl the woods between the den and the grove."] = "Ursera Scavenger'lar korunun batısındaki inde yaşar, dişi lider {npc:251115} inin dibinde; {npc:250926} ise in ile koru arasındaki ormanda dolaşır.",
	["Below ground"] = "Yer altında",
	-- {item:252665} Head of Urs'anah
	["{item:252665}; below ground"] = "{item:252665}; yer altında",

	-- Step 11: Aetheen of the Gales
	["Back east out of the den to the grove."] = "İnden doğuya çıkıp koruya dön.",

	-- Step 12: Hanaa Nightwind
	-- {npc:252095} Hanaa Nightwind · {npc:256935} Malduko Cloudcrush
	["{npc:252095} camps south-west of the grove, south of the Ursera den, on the way south to Shen'dar. The Al'Aketh thugs hold the camp south-west of her; {npc:256935} stands in its middle.\nCareful: {npc:256935} casts shocks; drag him clear of the other cultists before fighting so they don't join in."] = "{npc:252095} korunun güneybatısında, Ursera ininin güneyinde, güneydeki Shen'dar yolu üzerinde kamp kurmuş. Al'Aketh haydutları onun güneybatısındaki kampı tutar; {npc:256935} kampın ortasında durur.\nDikkat: {npc:256935} şok büyüleri yapar; dövüşmeden önce onu diğer tarikatçılardan uzağa çek ki onlar da katılmasın.",

	-- Step 13: Shen'dar Village
	-- {area:16624} Shen'dar Village · {npc:263664} Raan Wildwind · {npc:251523} Constable Aonda · {npc:251903} Rathiril Sunlance
	["Follow the road south to {area:16624}. {npc:263664} camps by the fire west of the village; {npc:251523} and {npc:251903} stand in its middle."] = "Yolu izleyerek güneye, {area:16624} köyüne git. {npc:263664} köyün batısındaki ateşin yanında kamp kurmuş; {npc:251523} ve {npc:251903} köyün ortasında durur.",

	-- Step 14: Raan Wildwind
	-- {npc:263664} Raan Wildwind · {area:16624} Shen'dar Village · {quest:93159} The Strange Hermit
	["With a profession learned, {npc:263664} also offers its Camping 101, which its trainer in {area:16624} takes on the village round. {quest:93159} has his own for engineers."] = "Bir meslek öğrendiysen {npc:263664} o mesleğin Camping 101 görevini de verir; onu köy turunda {area:16624} köyündeki meslek eğitmenine teslim edersin. {quest:93159}, Engineering yapanlara kendi görevini verir.",
	-- {npc:263664} Raan Wildwind · {spell:1229451} Boosted Rest
	["/sit by {npc:263664}'s campfire until you get {spell:1229451}"] = "{spell:1229451} alana kadar {npc:263664}'in kamp ateşinin yanında /sit yap",

	-- Step 15: Camping 101: Alchemy
	-- {npc:257019} Nyassa Swiftdraught · {skill:171} Alchemy
	["{npc:257019} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} beceri seviyen 20 olunca görevi {npc:257019} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:257019} Nyassa Swiftdraught
	["{npc:263664}: for {npc:257019}"] = "{npc:263664}: {npc:257019} için",

	-- Step 16: Camping 101: Blacksmithing
	-- {npc:251913} Aedi Thriceforged · {skill:164} Blacksmithing
	["{npc:251913} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} beceri seviyen 20 olunca görevi {npc:251913} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:251913} Aedi Thriceforged
	["{npc:263664}: for {npc:251913}"] = "{npc:263664}: {npc:251913} için",

	-- Step 17: Camping 101: First Aid
	-- {npc:257018} Naleeia Tattermend · {skill:129} First Aid
	["{npc:257018} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} beceri seviyen 20 olunca görevi {npc:257018} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:257018} Naleeia Tattermend
	["{npc:263664}: for {npc:257018}"] = "{npc:263664}: {npc:257018} için",

	-- Step 18: Camping 101: Fishing
	-- {npc:251992} Fenn Fairweather · {skill:356} Fishing
	["{npc:251992} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} beceri seviyen 20 olunca görevi {npc:251992} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:251992} Fenn Fairweather
	["{npc:263664}: for {npc:251992}"] = "{npc:263664}: {npc:251992} için",

	-- Step 19: Camping 101: Leatherworking
	-- {npc:251993} Indari Sunseam · {skill:165} Leatherworking
	["{npc:251993} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} beceri seviyen 20 olunca görevi {npc:251993} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:251993} Indari Sunseam
	["{npc:263664}: for {npc:251993}"] = "{npc:263664}: {npc:251993} için",

	-- Step 20: Camping 101: Mining
	-- {npc:257022} Messana Crestwind · {skill:186} Mining
	["{npc:257022} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} beceri seviyen 20 olunca görevi {npc:257022} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:257022} Messana Crestwind
	["{npc:263664}: for {npc:257022}"] = "{npc:263664}: {npc:257022} için",

	-- Step 21: Camping 101: Skinning
	-- {npc:257024} Mendalass Tattermend · {skill:393} Skinning
	["{npc:257024} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} beceri seviyen 20 olunca görevi {npc:257024} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:257024} Mendalass Tattermend
	["{npc:263664}: for {npc:257024}"] = "{npc:263664}: {npc:257024} için",

	-- Step 22: Camping 101: Tailoring
	-- {npc:251991} Taleen Shimmerthread · {skill:197} Tailoring
	["{npc:251991} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} beceri seviyen 20 olunca görevi {npc:251991} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:251991} Taleen Shimmerthread
	["{npc:263664}: for {npc:251991}"] = "{npc:263664}: {npc:251991} için",

	-- Step 23: Camping 101: Enchanting
	-- {npc:257020} Nasalanna Windsinger · {skill:333} Enchanting
	["{npc:257020} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} beceri seviyen 20 olunca görevi {npc:257020} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:257020} Nasalanna Windsinger
	["{npc:263664}: for {npc:257020}"] = "{npc:263664}: {npc:257020} için",

	-- Step 24: Camping 101: Herbalism
	-- {npc:257021} Halassa Fernbreeze · {skill:182} Herbalism
	["{npc:257021} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} beceri seviyen 20 olunca görevi {npc:257021} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:263664} Raan Wildwind · {npc:257021} Halassa Fernbreeze
	["{npc:263664}: for {npc:257021}"] = "{npc:263664}: {npc:257021} için",

	-- Step 25: Zerril Softbreeze
	-- {npc:251905} Zerril Softbreeze
	["{npc:251905}: Camping 101 asks you to learn it"] = "{npc:251905}: Camping 101 bunu öğrenmeni istiyor",

	-- Step 26: Village quests
	["Village quests"] = "Köy görevleri",

	-- Step 28: Messana Crestwind
	-- {npc:257022} Messana Crestwind · {npc:251993} Indari Sunseam
	["{npc:257022}, beside {npc:251993}"] = "{npc:257022}, {npc:251993} yanında",

	-- Step 31: Aedi Thriceforged
	-- {npc:251913} Aedi Thriceforged · {npc:251991} Taleen Shimmerthread
	["{npc:251913}, beside {npc:251991}"] = "{npc:251913}, {npc:251991} yanında",

	-- Step 33: Nyassa Swiftdraught
	-- {npc:257019} Nyassa Swiftdraught · {npc:251905} Zerril Softbreeze
	["{npc:257019}, west of {npc:251905}"] = "{npc:257019}, {npc:251905}'in batısında",

	-- Step 36: Naleeia Tattermend
	-- {npc:257018} Naleeia Tattermend
	["{npc:257018}, at the south side of the village"] = "{npc:257018}, köyün güney tarafında",

	-- Step 37: Fenn Fairweather
	-- {npc:251992} Fenn Fairweather
	["{npc:251992}, on the south edge of the village"] = "{npc:251992}, köyün güney kenarında",

	-- Step 38: Halassa Fernbreeze
	-- {npc:257021} Halassa Fernbreeze
	["{npc:257021}, in the village"] = "{npc:257021}, köyde",

	-- Step 39: Prideclaws and Galestriders
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["Prideclaws and Galestriders"] = "Prideclaw'lar ve Galestrider'lar",
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["Prideclaws and Galestriders roam the grasslands around the village. Galestriders drop both the eggs and the meat: most players get the eggs from the ones just west of the village."] = "Prideclaw ve Galestrider'lar köyün çevresindeki çayırlarda dolaşır. Galestrider'lar hem yumurtaları hem eti düşürür: çoğu oyuncu yumurtaları köyün hemen batısındakilerden toplar.",

	-- Step 40: Village quests
	["The bounty board"] = "Ödül panosu",

	-- Step 42: Shen'dar Highlands: kill these as you meet them
	-- {area:16623} Shen'dar Highlands
	["{area:16623}: kill these as you meet them"] = "{area:16623}: karşına çıktıkça bunları öldür",
	-- plural, as words: Highlands Bandits = {npc:251918} Highlands Bandit
	["The Highlands Bandits camp north-east of the village. \"Badwind\" Bennic waits at the far north end of their camp.\nCareful: the bandits stand in close groups and players often died in this camp: pull them one at a time from the edge."] = "Highlands Bandit'ler köyün kuzeydoğusunda kamp kurmuş. \"Badwind\" Bennic kamplarının en kuzey ucunda bekler.\nDikkat: haydutlar sık gruplar halinde durur ve bu kampta oyuncular sık sık öldü: onları kenardan teker teker çek.",
	-- plural, as words: Highlands Bandits = {npc:251918} Highlands Bandit
	["Highlands Bandits"] = "Highlands Bandit'ler",
	["\"Badwind\" Bennic, below ground"] = "\"Badwind\" Bennic, yer altında",

	-- Step 43: Shen'dar turn-ins
	["Shen'dar turn-ins"] = "Shen'dar teslimleri",

	-- Step 44: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 45: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:5148} Beldruk Doombrow · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:5148} in {zone:1455}; {area:16624} has no paladin trainer"] = "{npc:5148} {zone:1455} şehrinde; {area:16624} köyünde Paladin eğitmeni yok",

	-- Step 46: Priest trainer
	["Priest trainer"] = "Priest eğitmeni",
	-- {zone:1438} Teldrassil · {area:16624} Shen'dar Village
	["Lariia in {zone:1438}; {area:16624} has no priest trainer"] = "Lariia {zone:1438} bölgesinde; {area:16624} köyünde Priest eğitmeni yok",

	-- Step 47: Shaman trainer
	["Shaman trainer"] = "Shaman eğitmeni",
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:258098} in {zone:1455}; {area:16624} has no shaman trainer"] = "{npc:258098} {zone:1455} şehrinde; {area:16624} köyünde Shaman eğitmeni yok",

	-- Step 48: Warlock trainer
	["Warlock trainer"] = "Warlock eğitmeni",
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {area:16624} Shen'dar Village
	["{npc:5172} in {zone:1455}; {area:16624} has no warlock trainer"] = "{npc:5172} {zone:1455} şehrinde; {area:16624} köyünde Warlock eğitmeni yok",

	-- Step 49: Falaath Village
	-- {npc:257065} Missionary Jasaan · {quest:92529} Falaath Village · {spell:1254832} Mark of Akir
	["{npc:257065} waits at the entrance to {quest:92529}, south of Shen'dar. The {spell:1254832} lets you walk in among the faithful."] = "{npc:257065}, Shen'dar'ın güneyindeki {quest:92529} girişinde bekler. {spell:1254832} sayesinde müritlerin arasına girebilirsin.",
	["Search the wardrobe"] = "Gardırobu ara",

	-- Step 50: Vulgara the Insatiable
	-- {npc:254589} Vulgara the Insatiable
	["{npc:254589} lurks in the hills south-west of the village, on the way back. {npc:254589} is elite: grouping up is advised."] = "{npc:254589} köyün güneybatısındaki tepelerde, dönüş yolunda pusuda bekler. {npc:254589} elit: grup kurman önerilir.",

	-- Step 52: Shen'dar Highlands: kill these as you meet them
	-- {quest:92529} Falaath Village · {npc:251662} Living Lightning · {npc:251966} Commander Cyclas
	["Back in {quest:92529}: Stormcallers and {npc:251662} fill the village, the Stormcallers carry the stolen supplies, and {npc:251966} stands at its south end."] = "Yine {quest:92529} içinde: Stormcaller'lar ve {npc:251662} köyü doldurur, çalınan malzemeleri Stormcaller'lar taşır ve {npc:251966} köyün güney ucunda durur.",

	-- Step 53: The Western Watch
	-- {npc:252155} Peacekeeper Vaaniel · {npc:256966} Skypriest Aanders
	["{npc:252155} holds the western watch, south-west of Falaath. {npc:256966} and the fallen guards lie just south of her."] = "{npc:252155} Falaath'ın güneybatısında, batı nöbet noktasını tutar. {npc:256966} ve düşmüş muhafızlar onun hemen güneyinde yatıyor.",
	-- {item:254871} Bloody Note
	["The {item:254871}"] = "{item:254871}",

	-- Step 54: Shen'dar Highlands: kill these as you meet them
	-- {item:263493} Hippogryph Down
	["Head north-west to the hippogryph nests on the western cliffs. {item:263493} lies around the nests; the Matriarch patrols among them.\nThe Novice Seers practise in the clearing west of Shen'dar, on the way back to the village."] = "Kuzeybatıya, batı uçurumlarındaki hipogrif yuvalarına git. {item:263493} yuvaların çevresinde yatıyor; Matriarch aralarında devriye gezer.\nNovice Seer'lar Shen'dar'ın batısındaki açıklıkta, köye dönüş yolunda idman yapar.",

	-- Step 55: Shen'dar Village again
	-- {area:16624} Shen'dar Village
	["{area:16624} again"] = "Yine {area:16624}",

	-- Step 57: Fendaal Windstone
	-- {area:16638} Valanaar · {npc:273017} Fendaal Windstone · {quest:98512} Al'Aketh Assassins
	["On the road south-east to {area:16638}, {npc:273017} watches the {quest:98512} just north of him.\nCareful: the {quest:98512} (9-10) stand close together: pull them one at a time."] = "{area:16638} yönündeki güneydoğu yolunda {npc:273017}, hemen kuzeyindeki {quest:98512} grubunu gözetler.\nDikkat: {quest:98512} (9-10) birbirine yakın durur: onları teker teker çek.",

	-- Step 58: Valanaar, the turncoat
	-- {area:16638} Valanaar
	["{area:16638}, the turncoat"] = "{area:16638}, hain",
	-- {npc:252448} Alvarion Windfield · {npc:252359} Lotheluum Starbreeze · {npc:259012} Ealaane Nimbuswalker
	["Speak to {npc:252448} by the inn on the west side, then cross town to {npc:252359} and {npc:259012}."] = "Batı taraftaki hanın yanında {npc:252448} ile konuş, sonra kasabayı geçip {npc:252359} ve {npc:259012} yanına git.",
	-- {npc:252448} Alvarion Windfield
	["Listen to {npc:252448}'s story"] = "{npc:252448}'in hikâyesini dinle",

	-- Step 59: Valanaar
	-- {npc:252383} Valennia Stormfist · {npc:252476} Talaanis Shadowsong · {area:16638} Valanaar · {npc:252475} Elaadrin Evengale · {npc:253204} Dondallion Whisperwind
	["{npc:252383} and {npc:252476} stand at the north end of {area:16638}, {npc:252475} and {npc:253204} at the south end."] = "{npc:252383} ve {npc:252476} {area:16638} kasabasının kuzey ucunda, {npc:252475} ve {npc:253204} ise güney ucunda durur.",
	-- {npc:252476} Talaanis Shadowsong
	["{npc:252476}, upstairs"] = "{npc:252476}, üst katta",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, upstairs"] = "{npc:252383}, üst katta",

	-- Step 61: Skyhoppers
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers"] = "Skyhopper'lar",
	-- {area:16638} Valanaar
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers swarm the fields west of {area:16638}."] = "Skyhopper'lar {area:16638} kasabasının batısındaki tarlalarda kaynaşır.",

	-- Step 62: The road to Valanaar
	-- {area:16638} Valanaar
	["The road to {area:16638}"] = "{area:16638} yolu",
	-- {npc:257006} Nyalah Brightfire · {npc:252448} Alvarion Windfield · {area:16638} Valanaar · {npc:252377} Seena Skybreaker · {npc:252389} Quel'ana Quickgale
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["{npc:257006} and {npc:252448} stand on {area:16638}'s west side, beside the inn; {npc:252377} and {npc:252389} train just west of {npc:257006}. Windsong Crawlers line the shore further west, around 51,70."] = "{npc:257006} ve {npc:252448} {area:16638} kasabasının batı tarafında, hanın yanında durur; {npc:252377} ve {npc:252389} {npc:257006} yanından hemen batıda idman yapar. Windsong Crawler'lar daha batıda, 51,70 civarında kıyıyı doldurur.",
	-- {npc:252377} Seena Skybreaker · {npc:257006} Nyalah Brightfire · {npc:257196} Zaal Stormshield · {area:16629} Shrine of Akir
	["{npc:252377}, beside {npc:257006}: {npc:257196} holds the Bulwark at the {area:16629}"] = "{npc:252377}, {npc:257006} yanında: {npc:257196}, {area:16629} tapınağında Bulwark'ı tutar",
	-- {npc:252389} Quel'ana Quickgale · {npc:257006} Nyalah Brightfire · {item:15908} Taming Rod
	["{npc:252389}, beside {npc:257006}: the first {item:15908}"] = "{npc:252389}, {npc:257006} yanında: ilk {item:15908}",
	-- {npc:255940} Donaal Downbreeze
	["Innkeeper {npc:255940}, by the west gate"] = "Hancı {npc:255940}, batı kapısının yanında",
	-- {npc:257006} Nyalah Brightfire
	["{npc:257006}, inside"] = "{npc:257006}, içeride",

	-- Step 64: The missing scholar
	["The missing scholar"] = "Kayıp bilgin",
	-- {object:581822} Bloodstained Satchel · {area:16638} Valanaar
	["The {object:581822} lies by the path west of {area:16638}."] = "{object:581822}, {area:16638} kasabasının batısındaki patikanın yanında yatıyor.",
	-- {object:581822} Bloodstained Satchel
	["The {object:581822}"] = "{object:581822}",

	-- Step 65: Gustberry Lowlands
	-- {npc:254588} Windsong Crawler · {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod
	["{npc:254588}, among the crabs: tame one with {npc:252389}'s first {item:15908} while you are there"] = "{npc:254588}, yengeçlerin arasında: oradayken {npc:252389}'in ilk {item:15908} eşyasıyla birini evcilleştir",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "Bir {npc:254588} evcilleştir",
	["Underwater"] = "Su altında",

	-- Step 66: The missing scholar
	-- plural, as words: Shriekling Matriarchs = {npc:253283} Shriekling Matriarch
	["Fillion's camp is north-west of it, and the Shriekling Matriarchs nest just west of the camp."] = "Fillion'un kampı onun kuzeybatısında, Shriekling Matriarch'lar da kampın hemen batısında yuva yapar.",
	-- {item:257107} Shriekling Matriarch's Head
	["{item:257107}; below ground"] = "{item:257107}; yer altında",

	-- Step 67: Aamelia Windfield
	-- {npc:252800} Aamelia Windfield
	["{npc:252800} runs the farm in the south-west lowlands."] = "{npc:252800} güneybatıdaki ovalarda çiftliği işletir.",

	-- Step 68: Gustberry Lowlands: kill these as you meet them
	-- {area:16626} Gustberry Lowlands
	["{area:16626}: kill these as you meet them"] = "{area:16626}: karşına çıktıkça bunları öldür",
	-- {quest:92683} Flutterfly Dust · {npc:250929} Malfunctioning Cyclone Construct
	-- plural, as words: Ripe Stormapples = {item:253591} Ripe Stormapple · Hungry Bandits = {npc:252802} Hungry Bandit · Ornery Galestriders = {npc:251707} Ornery Galestrider
	["Ripe Stormapples and Hungry Bandits are in the orchard by the farm, {quest:92683} in the fields north-east of it, Ornery Galestriders all around. The {npc:250929} stands in the field north-east of the farm."] = "Ripe Stormapple'lar ve Hungry Bandit'ler çiftliğin yanındaki meyve bahçesinde, {quest:92683} onun kuzeydoğusundaki tarlalarda, Ornery Galestrider'lar her yerde. {npc:250929} çiftliğin kuzeydoğusundaki tarlada durur.",

	-- Step 69: Aamelia Windfield again
	-- {npc:252800} Aamelia Windfield
	["{npc:252800} again"] = "Yine {npc:252800}",
	-- {npc:252800} Aamelia Windfield
	["Back to {npc:252800} at the farmhouse."] = "Çiftlik evindeki {npc:252800} yanına dön.",

	-- Step 70: Bandit Highwaymen
	["Bandit Highwaymen"] = "Bandit Highwaymen",
	["The Bandit Highwaymen hold the hills north of the farm."] = "Bandit Highwaymen çiftliğin kuzeyindeki tepeleri tutar.",

	-- Step 71: Standing our ground
	["Standing our ground"] = "Mevzimizi koruyoruz",
	-- {npc:252800} Aamelia Windfield
	["{npc:252800}, at the farmhouse"] = "{npc:252800}, çiftlik evinde",
	-- {npc:252800} Aamelia Windfield
	["Tell {npc:252800} you're ready"] = "{npc:252800}'e hazır olduğunu söyle",

	-- Step 72: Valanaar turn-ins
	-- {area:16638} Valanaar
	["{area:16638} turn-ins"] = "{area:16638} teslimleri",
	-- {npc:252359} Lotheluum Starbreeze · {quest:94006} The Great Ursera Spirit
	["{npc:252359}, between the west gate and Valennia's house: {quest:94006}"] = "{npc:252359}, batı kapısı ile Valennia'nın evi arasında: {quest:94006}",

	-- Step 73: Valanaar turn-ins
	-- {npc:252373} Anathamaas Aetherwind
	["{npc:252373}, the mage trainer"] = "{npc:252373}, Mage eğitmeni",

	-- Step 74: Taming the Beast
	-- {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod · {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider · Vuldren Alphas = {npc:250874} Vuldren Alpha
	["{npc:252389} takes back the first {item:15908} and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. {npc:254411}, beside her, teaches {spell:5149}."] = "{npc:252389} ilk {item:15908} eşyasını geri alır ve sana teker teker iki tane daha verir: Ornery Galestrider ve Vuldren Alpha'lar onun hemen kuzeyindeki tarlalarda dolaşır. Her birini kendi çubuğuyla evcilleştir ve çubuğu ona geri getir. Yanındaki {npc:254411} sana {spell:5149} öğretir.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "{item:15908} ile evcilleştir",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "Bir {npc:251707} evcilleştir",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "Bir {npc:250874} evcilleştir",

	-- Step 75: The Windstone Formations
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations"] = "Windstone Formations",
	-- plural, as words: Windstone Formations = {object:697118} Windstone Formation
	["The Windstone Formations stand on the rise west of Fillion's camp."] = "Windstone Formations, Fillion'un kampının batısındaki yükseltide durur.",
	-- {item:262668} Wind-Infused Bough
	["{item:262668}: by the formations"] = "{item:262668}: kaya oluşumlarının yanında",

	-- Step 77: The eastern watchtower
	["The eastern watchtower"] = "Doğu gözetleme kulesi",
	-- {npc:252378} Yorana Windyreed · {area:16638} Valanaar · {npc:252666} Commander Belguilos
	["{npc:252378} holds the watchtower north of {area:16638}. The Al'Aketh camp is just west of the tower, its healers around 65,68 and 65,65; {npc:252666} stands at its north end. The Al'Aketh there drop Windstone Charms."] = "{npc:252378}, {area:16638} kasabasının kuzeyindeki gözetleme kulesini tutar. Al'Aketh kampı kulenin hemen batısında, şifacıları 65,68 ve 65,65 civarında; {npc:252666} kampın kuzey ucunda durur. Oradaki Al'Aketh'ler Windstone Charms düşürür.",

	-- Step 78: Urs'endris
	-- {npc:255853} Urs'endris · {npc:258443} Ur'endra · {area:16623} Shen'dar Highlands · {area:16638} Valanaar
	["{npc:255853} waits by the falls just north of the watchtower. {npc:258443} prowls the {area:16623} south-west of the dead cultist, where you go after {area:16638}."] = "{npc:255853} gözetleme kulesinin hemen kuzeyindeki şelalenin yanında bekler. {npc:258443}, ölü tarikatçının güneybatısında, {area:16638} kasabasından sonra gideceğin {area:16623} bölgesinde dolaşır.",

	-- Step 80: The dead cultist
	["The dead cultist"] = "Ölü tarikatçı",
	-- {npc:273017} Fendaal Windstone
	["North-west of Valanaar along the road, past {npc:273017}: the dead cultist lies just north of him."] = "Yol boyunca Valanaar'ın kuzeybatısına git, {npc:273017} yanından geç: ölü tarikatçı onun hemen kuzeyinde yatıyor.",
	["Search the dead cultist"] = "Ölü tarikatçının üstünü ara",
	["Inside"] = "İçeride",
	-- {npc:258443} Ur'endra
	["{npc:258443}, in the highlands south-west of the cultist"] = "{npc:258443}, tarikatçının güneybatısındaki yaylalarda",

	-- Step 81: Desperate times
	["Desperate times"] = "Zor zamanlar",

	-- Step 82: Desperate Times
	-- {npc:252475} Elaadrin Evengale · {npc:251968} Ayessa Dawnsinger
	["Valennia asks you to hear out both leaders: {npc:252475} of the Alliance and {npc:251968} of the Horde. {npc:251968}'s name shows red to you, but she talks to you all the same, and the quest needs both."] = "Valennia senden iki liderin de söylediklerini dinlemeni ister: Alliance'tan {npc:252475} ve Horde'dan {npc:251968}. {npc:251968}'ın adı sana kırmızı görünür, ama yine de seninle konuşur ve görev ikisini de gerektirir.",
	["Upstairs"] = "Üst kat",

	-- Step 84: Paladin trainer
	-- {npc:5148} Beldruk Doombrow · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5148} in {zone:1455}; {area:16638} has no paladin trainer"] = "{npc:5148} {zone:1455} şehrinde; {area:16638} kasabasında Paladin eğitmeni yok",

	-- Step 85: Priest trainer
	-- {npc:5141} Theodrus Frostbeard · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5141} in {zone:1455}; {area:16638} has no priest trainer"] = "{npc:5141} {zone:1455} şehrinde; {area:16638} kasabasında Priest eğitmeni yok",

	-- Step 86: Shaman trainer
	-- {npc:258098} Eldrun Stormbreaker · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:258098} in {zone:1455}; {area:16638} has no shaman trainer"] = "{npc:258098} {zone:1455} şehrinde; {area:16638} kasabasında Shaman eğitmeni yok",

	-- Step 87: Warlock trainer
	-- {npc:5172} Briarthorn · {zone:1455} Ironforge · {area:16638} Valanaar
	["{npc:5172} in {zone:1455}; {area:16638} has no warlock trainer"] = "{npc:5172} {zone:1455} şehrinde; {area:16638} kasabasında Warlock eğitmeni yok",

	-- Step 88: Desperate times
	-- {npc:253844} Valennia Stormfist
	["Meet {npc:253844} at the gate"] = "Kapıda {npc:253844} ile buluş",
	-- {npc:255853} Urs'endris · {area:16638} Valanaar · {spell:5487} Bear Form
	["{npc:255853}, by the falls north-east of {area:16638}, on the way north: {spell:5487}"] = "{npc:255853}, {area:16638} kasabasının kuzeydoğusundaki şelalenin yanında, kuzeye giderken yolda: {spell:5487}",

	-- Step 89: Elegael Thornpaw
	-- {area:16631} Shadowgale Forest · {npc:257944} Elegael Thornpaw
	["Head north into {area:16631}. {npc:257944} camps in its east."] = "Kuzeye, {area:16631} ormanına git. {npc:257944} ormanın doğusunda kamp kurmuş.",

	-- Step 90: Shadowgale Forest: kill these as you meet them
	-- {area:16631} Shadowgale Forest
	["{area:16631}: kill these as you meet them"] = "{area:16631}: karşına çıktıkça bunları öldür",
	-- {npc:257944} Elegael Thornpaw · {item:265105} Lady's Tear Moss
	-- plural, as words: Al'Aketh Stormchasers = {npc:252664} Al'Aketh Stormchaser
	["Al'Aketh Stormchasers and Footsoldiers camp just north of {npc:257944} and drop the heirloom; the Shrieklings west of her drop the feathers and talons; the {item:265105} grows along the stream west of her."] = "Al'Aketh Stormchaser ve Footsoldier'lar {npc:257944} yanından hemen kuzeyde kamp kurmuş ve aile yadigârını düşürür; onun batısındaki Shriekling'ler tüyleri ve pençeleri düşürür; {item:265105} onun batısındaki dere boyunca yetişir.",

	-- Step 91: Elegael Thornpaw again
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944} again"] = "Yine {npc:257944}",

	-- Step 92: Vayn Moongaze
	-- {npc:254151} Vayn Moongaze · {npc:258130} Jorel Windsinger · {npc:258134} Naaleos Leafwhisper · {npc:257944} Elegael Thornpaw · {npc:253622} Commander Haalien · {quest:94490} Ripped Missive · {quest:94489} The Wounds of Betrayal
	["{npc:254151}, {npc:258130} and {npc:258134} are north-east of {npc:257944}; {npc:253622} stands east of them. Haalien also drops a {quest:94490}. For {quest:94489}, enter the Nightfang Den, heal 7 injured druids and find {npc:258130}."] = "{npc:254151}, {npc:258130} ve {npc:258134}, {npc:257944} yanından kuzeydoğuda; {npc:253622} onların doğusunda durur. Haalien ayrıca bir {quest:94490} düşürür. {quest:94489} görevi için Nightfang Den'e gir, 7 yaralı druidi iyileştir ve {npc:258130}'ı bul.",
	["Heal the injured druids in the Nightfang Den"] = "Nightfang Den'deki yaralı druidleri iyileştir",
	-- {npc:258130} Jorel Windsinger
	["Find {npc:258130}"] = "{npc:258130}'ı bul",
	-- {item:258771} Al'Aketh Cultist's Ear · {npc:254151} Vayn Moongaze
	["{item:258771}: the Stormchasers and Footsoldiers around {npc:254151}'s camp"] = "{item:258771}: {npc:254151}'in kampının çevresindeki Stormchaser ve Footsoldier'lar",

	-- Step 93: Elegael Thornpaw, the missive
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944}, the missive"] = "{npc:257944}, mektup",

	-- Step 94: The Strange Hermit
	-- {quest:93159} The Strange Hermit · {npc:257944} Elegael Thornpaw
	-- plural, as words: Zephyrseed Cones = {object:613238} Zephyrseed Cone
	["{quest:93159} lives west of {npc:257944}. The Zephyrseed Cones lie in the woods between his hut and {npc:257944}."] = "{quest:93159}, {npc:257944} yanından batıda yaşar. Zephyrseed Cone'lar onun kulübesi ile {npc:257944} arasındaki ormanda yatıyor.",

	-- Step 95: Camping 101: Engineering
	-- {quest:93159} The Strange Hermit · {skill:202} Engineering
	["{quest:93159} has a Camping 101 for engineers too, and takes it back once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{quest:93159} Engineering yapanlar için de bir Camping 101 görevi verir ve {skill:202} beceri seviyen 20 olunca onu teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 96: Ruins of Ban'aethal: kill these as you meet them
	-- {area:16833} Ruins of Ban'aethal
	["{area:16833}: kill these as you meet them"] = "{area:16833}: karşına çıktıkça bunları öldür",
	-- {item:266433} Abandoned Belongings · {npc:259013} Resaan Nimbuswalker
	-- plural, as words: Wind Hollows = {npc:251676} Wind Hollow
	["North of the cones: the Wind Hollows drift around the refugees' camp, the {item:266433} lie between the tents, and {npc:259013} lies at its north end."] = "Kozalakların kuzeyinde: Wind Hollow'lar mültecilerin kampı çevresinde süzülür, {item:266433} çadırların arasında durur, {npc:259013} ise kampın kuzey ucunda yatıyor.",

	-- Step 97: Back to the Hermit
	["Back to the Hermit"] = "Hermit'in yanına dön",

	-- Step 98: Strange Hermit
	-- {npc:251684} Strange Hermit
	["talk to the {npc:251684}"] = "{npc:251684} ile konuş",

	-- Step 99: The Shrine of Akir
	-- {area:16629} Shrine of Akir
	["The {area:16629}"] = "{area:16629}",
	-- {area:16629} Shrine of Akir · {npc:253576} Hyusaa Quickbreeze · {npc:253590} Valennia Stormfist
	["Fight north to the {area:16629}. Guardians, Spiritcallers and Blademasters hold the approach; {npc:253576} waits at the shrine's door, {npc:253590} inside the inner sanctum."] = "Savaşarak kuzeye, {area:16629} tapınağına ilerle. Guardian, Spiritcaller ve Blademaster'lar yaklaşım yolunu tutar; {npc:253576} tapınağın kapısında, {npc:253590} ise iç sığınakta bekler.",
	-- {item:263993} Skybreaker Bulwark · {npc:257196} Zaal Stormshield
	["{item:263993}: {npc:257196} holds it, west of the shrine's approach; defeat him for it on the way in"] = "{item:263993}: tapınağa giden yolun batısında {npc:257196} taşıyor; içeri girerken onu yenip al",
	-- {npc:253590} Valennia Stormfist
	["{npc:253590}, in the sanctum; upstairs"] = "{npc:253590}, sığınakta; üst katta",

	-- Step 100: Portal to Rohashi Spires
	-- {area:16630} Rohashi Spires
	["Portal to {area:16630}"] = "Portal to {area:16630}",

	-- Step 101: High Priestess Lorthuna
	-- {area:16630} Rohashi Spires · {npc:252475} Elaadrin Evengale · {object:617084} Portal to Valanaar
	["Lorthuna waits up on the {area:16630}, east of the shrine: take the Portal to {area:16630} in the inner sanctum, beside Valennia, and cross the heights east to {npc:252475}. When she falls, the {object:617084} beside her takes you back to town."] = "Lorthuna, tapınağın doğusundaki {area:16630} tepelerinde bekler: iç sığınakta, Valennia'nın yanındaki Portal to {area:16630} portalını kullan ve tepeleri doğuya doğru geçip {npc:252475} yanına git. O düştüğünde yanındaki {object:617084} seni kasabaya geri götürür.",

	-- Step 102: Valanaar, the fate of Zephras
	-- {area:16638} Valanaar
	["{area:16638}, the fate of Zephras"] = "{area:16638}, Zephras'ın kaderi",
	-- {object:617084} Portal to Valanaar · {npc:252475} Elaadrin Evengale · {npc:252476} Talaanis Shadowsong · {npc:259012} Ealaane Nimbuswalker
	["The {object:617084} sets you down beside {npc:252475} at the south end of the town. {npc:252476} is at the north end, {npc:259012} a few steps north-west of her."] = "{object:617084} seni kasabanın güney ucunda, {npc:252475} yanına indirir. {npc:252476} kuzey ucunda, {npc:259012} ise onun birkaç adım kuzeybatısında.",

	-- Step 105: Elaadrin Evengale
	-- {npc:252475} Elaadrin Evengale · {area:279} Dalaran · {area:16638} Valanaar · {npc:259084} Denaaris Stargale
	["{npc:252475} sends you on to {area:279}. Take the skycutter from the dock tower just south of {area:16638}: it lands by the Kirin Tor camp west of {area:279}, beside {npc:259084} and the Skyborne Portal."] = "{npc:252475} seni {area:279} şehrine gönderir. {area:16638} kasabasının hemen güneyindeki iskele kulesinden skycutter'a bin: {area:279} şehrinin batısındaki Kirin Tor kampının yanına, {npc:259084} ve Skyborne Portal'ın yanına iner.",
	-- {npc:252475} Elaadrin Evengale · {npc:259084} Denaaris Stargale
	["{npc:252475}: {npc:259084} waits by the Skyborne portal"] = "{npc:252475}: {npc:259084} Skyborne portalının yanında bekler",

	-- Step 106: Leave Zephras Isle to Alterac Mountains
	-- {zone:2521} Zephras Isle · {zone:1416} Alterac Mountains
	["Leave {zone:2521} to {zone:1416}"] = "{zone:2521} adasından ayrılıp {zone:1416} bölgesine geç",

	-- Step 107: Denaaris Stargale
	-- {npc:259084} Denaaris Stargale · {area:279} Dalaran · {zone:1453} Stormwind
	["{npc:259084} stands beside the Skyborne Portal, where the skycutter lands by the Kirin Tor camp west of {area:279}. The portal takes you to {zone:1453}."] = "{npc:259084}, {area:279} şehrinin batısındaki Kirin Tor kampının yanında, skycutter'ın indiği yerde, Skyborne Portal'ın yanında durur. Portal seni {zone:1453} şehrine götürür.",
	-- {npc:259084} Denaaris Stargale
	["{npc:259084}, inside"] = "{npc:259084}, içeride",
	-- {npc:270459} Alfina Nightgaze · {npc:259084} Denaaris Stargale · {npc:5504} Sheldras Moontree · {zone:1453} Stormwind
	["{npc:270459}, beside {npc:259084}: for {npc:5504} in {zone:1453}"] = "{npc:270459}, {npc:259084} yanında: {zone:1453} şehrindeki {npc:5504} için",
	-- {object:631299} Skyborne Portal to Stormwind
	["{object:631299}, inside"] = "{object:631299}, içeride",

	-- Step 108: Stormwind flight master
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 109: Stormwind Keep
	-- {object:2117} Stormwind Keep · {zone:1436} Westfall
	["Bolvar Fordragon stands in the throne room of {object:2117}, at the north end of the city. Then leave by the main gate for {zone:1436}."] = "Bolvar Fordragon, şehrin kuzey ucundaki {object:2117} kalesinin taht salonunda durur. Sonra ana kapıdan çıkıp {zone:1436} bölgesine git.",
	-- {npc:234} Gryan Stoutmantle · {area:108} Sentinel Hill
	["For {npc:234} at {area:108}"] = "{area:108} tepesindeki {npc:234} için",

	-- Step 110: Baros Alexston
	-- {npc:1646} Baros Alexston · {object:2098} Cathedral Square · {zone:1436} Westfall
	["{npc:1646} stands in {object:2098}, on the way from the Keep to the main gate: his compass is in his old house in {zone:1436}, on the way."] = "{npc:1646}, kaleden ana kapıya giderken yol üstündeki {object:2098} meydanında durur: pusulası, yol üstündeki {zone:1436} bölgesinde, eski evinde.",

	-- Step 111: Stormwind trainers
	-- {zone:1453} Stormwind
	["{zone:1453} trainers"] = "{zone:1453} eğitmenleri",
	-- {zone:1453} Stormwind · {object:2100} Old Town · {object:28027} Dwarven District · {object:2101} Mage Quarter · {npc:5504} Sheldras Moontree
	["Level 14 spells while you're in {zone:1453}: warriors and rogues train in {object:2100}, hunters in the {object:28027}, mages in the Wizard's Sanctum of the {object:2101}. Druids train with {npc:5504} below."] = "{zone:1453} şehrindeyken 14. seviye büyüleri: Warrior ve Rogue'lar {object:2100} semtinde, Hunter'lar {object:28027} semtinde, Mage'ler {object:2101} semtindeki Wizard's Sanctum'da eğitim alır. Druid'ler aşağıdaki {npc:5504} ile eğitim alır.",

	-- Step 112: Woo Ping
	-- {spell:202} Two-Handed Swords · {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn {spell:202} from {npc:11867} ({object:2096}, 10 silver); two-handers level a Warrior fastest."] = "Buradayken: {npc:11867}'den {spell:202} öğren ({object:2096}, 10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 113: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Staves from {npc:11867} ({object:2096}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken: {npc:11867}'den Staves öğren ({object:2096}, 10 gümüş); Hunter'ın yakın dövüş silahı çoğunlukla statları için taşınır ve en çok statı iki elli silahlar verir.",

	-- Step 114: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Swords from {npc:11867} ({object:2096}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Buradayken: {npc:11867}'den Swords öğren ({object:2096}, 10 gümüş); ana elde bir kılıçla Rogue istikrarlı biçimde seviye atlar.",

	-- Step 116: Sheldras Moontree
	-- {npc:5504} Sheldras Moontree · {zone:1453} Stormwind · {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {spell:499} Cat Form · {zone:1439} Darkshore
	["{npc:5504}, {zone:1453}'s druid trainer, teaches you {spell:18960}. {npc:11802}'s welcome waits for your {spell:499} trip at the end of {zone:1439}."] = "{zone:1453} şehrinin Druid eğitmeni {npc:5504} sana {spell:18960} öğretir. {npc:11802}'in karşılaması, {zone:1439} rehberinin sonundaki {spell:499} yolculuğunda seni bekliyor.",

	-- Step 117: Druid trainer
	["Druid trainer"] = "Druid eğitmeni",
	-- {npc:5504} Sheldras Moontree
	["Level 14 spells while you're with {npc:5504}."] = "{npc:5504} yanındayken 14. seviye büyüleri.",

	-- Step 119: Jennea Cannon
	-- {npc:5497} Jennea Cannon · {object:2101} Mage Quarter · {quest:1861} Mirror Lake
	["{npc:5497} stands in the Wizard's Sanctum, the tower of the {object:2101}; she gives you a flask for the {quest:1861} waterfall."] = "{npc:5497}, {object:2101}'ın kulesi olan Wizard's Sanctum'da durur; sana {quest:1861} şelalesi için bir şişe verir.",

	-- Step 120: Mirror Lake
	-- {quest:1861} Mirror Lake · {zone:1453} Stormwind · {zone:1436} Westfall
	["The {quest:1861} waterfall is south-west of {zone:1453}'s main gate, on the way west to {zone:1436}."] = "{quest:1861} şelalesi, {zone:1453}'in ana kapısının güneybatısında, batıya {zone:1436}'a giden yolun üzerindedir.",
}
