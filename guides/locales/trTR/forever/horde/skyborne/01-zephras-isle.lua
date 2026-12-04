-- Turkish (trTR): the guide forever/horde/skyborne/01-zephras-isle (forever/horde/skyborne/01-zephras-isle.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Step 1: Thendal Village
	-- {area:16635} Thendal Village · {npc:251362} Ailee Farheart · {npc:251361} Rorian the Dayseeker
	["You wake in {area:16635}, in the north of the isle. {npc:251362} stands by the path, {npc:251361} at the village centre."] = "Adanın kuzeyindeki {area:16635}'de uyanırsın. {npc:251362} patikanın yanında, {npc:251361} köyün ortasında durur.",

	-- Step 2: Thendal Grove: kill these as you meet them
	-- {area:16622} Thendal Grove
	["{area:16622}: kill these as you meet them"] = "{area:16622}: karşına çıktıkça bunları öldür",
	-- {npc:250873} Juvenile Vuldren
	["Pesky Cirrusflies and {npc:250873} roam the grove just south-east of the village."] = "Pesky Cirrusfly'lar ve {npc:250873}'lar köyün hemen güneydoğusundaki koruda dolaşır.",

	-- Step 3: Back to Thendal Village
	-- {area:16635} Thendal Village
	["Back to {area:16635}"] = "{area:16635}'e geri dön",
	-- {npc:257554} Halaan Hawk-Eye · {npc:263113} Myriaal Mistwake · {npc:251368} Elatrell Featherlight
	["{npc:257554} and {npc:263113} stand at the top of the watchtower, a few steps north-east of {npc:251368}."] = "{npc:257554} ve {npc:263113} gözetleme kulesinin tepesinde durur; kule {npc:251368} yanından birkaç adım kuzeydoğuda.",
	-- {npc:257554} Halaan Hawk-Eye
	["talk to {npc:257554}"] = "{npc:257554} ile konuş",

	-- Step 4: Rorian the Dayseeker's errands
	-- {npc:251361} Rorian the Dayseeker
	["{npc:251361}'s errands"] = "{npc:251361}'ın işleri",
	-- {spell:1259416} Walk on Air · {npc:251361} Rorian the Dayseeker
	["{spell:1259416} floats down from the top of the watchtower to {npc:251361}, west of the tower."] = "{spell:1259416} ile gözetleme kulesinin tepesinden süzülerek kulenin batısındaki {npc:251361} yanına inersin.",
	-- {npc:251361} Rorian the Dayseeker · {item:4100} Crumpled Note
	["{npc:251361}: the {item:4100}"] = "{npc:251361}: {item:4100}",
	-- {npc:251361} Rorian the Dayseeker
	["{npc:251361}: a note from your trainer"] = "{npc:251361}: eğitmeninden bir not",
	-- {npc:251361} Rorian the Dayseeker · {item:282418} Humming Recall Crystal
	["{npc:251361}: examine the {item:282418}"] = "{npc:251361}: {item:282418}'ı incele",
	-- {npc:251361} Rorian the Dayseeker · {item:9547} Simple Note
	["{npc:251361}: read the {item:9547}"] = "{npc:251361}: {item:9547} notunu oku",
	-- {npc:251374} Windshaper Boro · {npc:251361} Rorian the Dayseeker
	["{npc:251374}, beside {npc:251361}"] = "{npc:251374}, {npc:251361}'ın yanında",
	-- {npc:251373} Xyton Silverwind · {npc:251361} Rorian the Dayseeker
	["{npc:251373}, the druid trainer, on the ground floor of the tree behind {npc:251361}"] = "{npc:251373}, Druid eğitmeni, {npc:251361}'ın arkasındaki ağacın zemin katında",
	-- {npc:251373} Xyton Silverwind
	["Boro and {npc:251373}, while you stand beside them"] = "Boro ve {npc:251373}, yanlarında dururken",

	-- Step 5: Raw Windstones
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["Raw Windstones"] = "Raw Windstone'lar",
	-- plural, as words: Raw Windstones = {object:613286} Raw Windstone
	["The Raw Windstones are blue crystals on the slopes around the village."] = "Raw Windstone'lar köyün çevresindeki yamaçlardaki mavi kristallerdir.",

	-- Step 7: The standing stones
	["The standing stones"] = "Dikili taşlar",
	-- {npc:249363} Yala Windwatcher · {area:17678} Thendal Standing Stones · {npc:251143} Roiling Winds · {object:460001} Elemental Convergence · {spell:1259686} Skysight
	-- plural, as words: Al'Aketh Converts = {npc:251160} Al'Aketh Convert
	["{npc:249363} stands at the {area:17678}, east of the village. {npc:251143} and Al'Aketh Converts gather just north of her. The {object:460001} is just north-east of her: cast your {spell:1259686} racial ability next to it."] = "{npc:249363}, köyün doğusundaki {area:17678}'da durur. {npc:251143} ve Al'Aketh Convert'ler onun hemen kuzeyinde toplanır. {object:460001} onun hemen kuzeydoğusunda: yanında {spell:1259686} ırk becerini kullan.",
	-- {spell:1259686} Skysight · {object:460001} Elemental Convergence
	["Cast {spell:1259686} near the {object:460001}"] = "{object:460001} yakınında {spell:1259686} kullan",

	-- Step 8: The Cirrusfly Queen
	["The queen hovers at the south-east end of the grove, on your way back from the stones."] = "Kraliçe, taşlardan dönüş yolunda, korunun güneydoğu ucunda havada süzülür.",

	-- Step 9: Thendal Village turn-ins
	-- {area:16635} Thendal Village
	["{area:16635} turn-ins"] = "{area:16635} teslimleri",
	-- {npc:251376} Tai'ree Farsight · {npc:251361} Rorian the Dayseeker
	["{npc:251376}, beside {npc:251361}"] = "{npc:251376}, {npc:251361}'ın yanında",
	-- {npc:251389} Akeri Duskblade
	["{npc:251389}, in the watchtower"] = "{npc:251389}, gözetleme kulesinde",
	-- {npc:251964} Blademaster Ren
	["{npc:251964}, in the watchtower"] = "{npc:251964}, gözetleme kulesinde",

	-- Step 10: Thendal Grove: kill these as you meet them
	-- {npc:250926} Scrawny Ursera · {npc:252095} Hanaa Nightwind · {npc:251115} Urs'anah
	["{npc:250926} prowl the slopes south-west of the village, on the way to {npc:252095}.\nThe Ursera den is west of the village. {npc:251115}, their matriarch, sits at its far end."] = "{npc:250926}'lar köyün güneybatısındaki yamaçlarda, {npc:252095}'e giden yol üzerinde dolaşır.\nUrsera ini köyün batısında. Onların reisi {npc:251115}, inin en dibinde oturur.",
	["Below ground"] = "Yer altında",

	-- Step 11: Back to Thendal Village
	-- {npc:257551} Valreaa Valewind · {npc:251366} Aetheen of the Gales · {npc:252095} Hanaa Nightwind
	["Back up from the den to {npc:257551} and {npc:251366} in the village before heading south-west to {npc:252095}: the road from her camp leads on south to Shen'dar."] = "Güneybatıya, {npc:252095}'in yanına gitmeden önce inden köye, {npc:257551} ve {npc:251366}'in yanına çık: onun kampından çıkan yol güneye, Shen'dar'a devam eder.",

	-- Step 12: Hanaa Nightwind
	-- {npc:252095} Hanaa Nightwind · {area:16622} Thendal Grove · {npc:256935} Malduko Cloudcrush
	["{npc:252095} waits in {area:16622}, south-west of the village. The Al'Aketh camp is just beyond her; {npc:256935} leads it.\nCareful: {npc:256935} casts shocks; drag him clear of the other cultists before fighting so they don't join in."] = "{npc:252095}, köyün güneybatısındaki {area:16622}'da bekler. Al'Aketh kampı onun hemen ötesinde; kampı {npc:256935} yönetir.\nDikkat: {npc:256935} şok büyüleri yapar; diğer tarikatçılar katılmasın diye savaşmadan önce onu onlardan uzağa çek.",
	-- {item:251924} Signet of Akir · {npc:252095} Hanaa Nightwind
	["{item:251924}: the Al'Aketh in {npc:252095}'s camp carry it"] = "{item:251924}: {npc:252095}'in kampındaki Al'Aketh'ler taşır",

	-- Step 13: Windshaper Boro
	-- {area:16635} Thendal Village
	["Back to Boro in {area:16635} with the Signet."] = "Signet ile {area:16635}'deki Boro'ya geri dön.",
	-- {item:6635} Earth Sapta · {area:16988} Rise of Spirits · {npc:251166} Minor Manifestation of Earth
	["drink the {item:6635} at the {area:16988}, just east of the village, to see the {npc:251166}"] = "{npc:251166}'ü görmek için köyün hemen doğusundaki {area:16988}'te {item:6635}'yı iç",
	-- {npc:251374} Windshaper Boro · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:251374}: {npc:5873} and your {item:5175}"] = "{npc:251374}: {npc:5873} ve {item:5175} eşyan",

	-- Step 14: Shen'dar Village
	-- {area:16624} Shen'dar Village · {npc:251523} Constable Aonda · {npc:251902} Illaya Amberwind · {npc:254089} Coriella Calmbreeze · {npc:263664} Raan Wildwind · {quest:93159} The Strange Hermit
	["Follow the road south to {area:16624}, in the middle of the isle. {npc:251523} stands on its east side, {npc:251902} in the middle, {npc:254089} just north-west of her, {npc:263664} by the campfire on the west side. With a profession learned, {npc:263664} also offers its Camping 101: its trainer stands in the village. {quest:93159} has his own for engineers."] = "Yoldan güneye, adanın ortasındaki {area:16624}'e git. {npc:251523} köyün doğu yakasında, {npc:251902} ortasında, {npc:254089} onun hemen kuzeybatısında, {npc:263664} batı yakasındaki kamp ateşinin yanında durur. Bir meslek öğrendiysen {npc:263664} o mesleğin Camping 101 görevini de verir: eğitmeni köyde durur. Engineering yapanlara ise {quest:93159} kendi Camping 101 görevini verir.",
	-- {npc:251902} Illaya Amberwind
	["talk to {npc:251902}"] = "{npc:251902} ile konuş",
	-- {npc:263664} Raan Wildwind · {spell:1229451} Boosted Rest
	["/sit by {npc:263664}'s campfire until you get {spell:1229451}"] = "{spell:1229451} alana kadar {npc:263664}'in kamp ateşinin yanında /sit yap",

	-- Step 15: Camping 101: Skinning
	-- {npc:257024} Mendalass Tattermend · {skill:393} Skinning
	["{npc:257024} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:393} beceri seviyen 20 olunca görevi {npc:257024} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 16: Camping 101: First Aid
	-- {npc:257018} Naleeia Tattermend · {skill:129} First Aid
	["{npc:257018} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} beceri seviyen 20 olunca görevi {npc:257018} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 17: Camping 101: Leatherworking
	-- {npc:251993} Indari Sunseam · {skill:165} Leatherworking
	["{npc:251993} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:165} beceri seviyen 20 olunca görevi {npc:251993} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 18: Camping 101: Mining
	-- {npc:257022} Messana Crestwind · {skill:186} Mining
	["{npc:257022} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} beceri seviyen 20 olunca görevi {npc:257022} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 19: Camping 101: Alchemy
	-- {npc:257019} Nyassa Swiftdraught · {skill:171} Alchemy
	["{npc:257019} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:171} beceri seviyen 20 olunca görevi {npc:257019} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 20: Camping 101: Blacksmithing
	-- {npc:251913} Aedi Thriceforged · {skill:164} Blacksmithing
	["{npc:251913} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} beceri seviyen 20 olunca görevi {npc:251913} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 21: Camping 101: Fishing
	-- {npc:251992} Fenn Fairweather · {skill:356} Fishing
	["{npc:251992} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} beceri seviyen 20 olunca görevi {npc:251992} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 22: Camping 101: Herbalism
	-- {npc:257021} Halassa Fernbreeze · {skill:182} Herbalism
	["{npc:257021} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:182} beceri seviyen 20 olunca görevi {npc:257021} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 23: Camping 101: Tailoring
	-- {npc:251991} Taleen Shimmerthread · {skill:197} Tailoring
	["{npc:251991} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:197} beceri seviyen 20 olunca görevi {npc:251991} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 24: Camping 101: Enchanting
	-- {npc:257020} Nasalanna Windsinger · {skill:333} Enchanting
	["{npc:257020} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:333} beceri seviyen 20 olunca görevi {npc:257020} teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 25: Shen'dar Village
	-- {npc:251905} Zerril Softbreeze
	["{npc:251905}: Camping 101 asks you to learn it"] = "{npc:251905}: Camping 101 bunu öğrenmeni istiyor",

	-- Step 36: Shen'dar Village: kill these as you meet them
	-- {area:16624} Shen'dar Village
	["{area:16624}: kill these as you meet them"] = "{area:16624}: bunlarla karşılaştıkça öldür",
	-- {area:16624} Shen'dar Village · {item:5469} Strider Meat · {npc:251905} Zerril Softbreeze
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw · Small Eggs = {item:6889} Small Egg
	["Prideclaws and Galestriders share the meadows around {area:16624}; the Galestriders graze thickest just west of it. They drop both the Small Eggs and the {item:5469} for {npc:251905}."] = "Prideclaw'lar ve Galestrider'lar {area:16624} çevresindeki çayırlarda birlikte dolaşır; Galestrider'lar en yoğun olarak köyün hemen batısında otlar. Hem Small Egg'leri hem de {npc:251905} için {item:5469} düşürürler.",

	-- Step 37: Shen'dar Village hand-ins
	-- {area:16624} Shen'dar Village
	["{area:16624} hand-ins"] = "{area:16624} teslimleri",
	-- {npc:251905} Zerril Softbreeze · {npc:251906} Teeri Wellwind · {npc:251991} Taleen Shimmerthread · {npc:252172} Danarii Bellowveil · {npc:251523} Constable Aonda · {area:16624} Shen'dar Village · {item:5469} Strider Meat
	["{npc:251905}, {npc:251906}, {npc:251991}, {npc:252172} and {npc:251523} all stand in {area:16624}. If you are still short of {item:5469}, the Galestriders graze just west of the village; the Al'Aketh camps south and south-east of it are a level or two higher."] = "{npc:251905}, {npc:251906}, {npc:251991}, {npc:252172} ve {npc:251523}'nın hepsi {area:16624}'de durur. Hâlâ {item:5469} eksiğin varsa, Galestrider'lar köyün hemen batısında otlar; köyün güneyindeki ve güneydoğusundaki Al'Aketh kampları bir iki seviye daha yüksektir.",

	-- Step 38: Shen'dar Highlands: kill these as you meet them
	-- {area:16623} Shen'dar Highlands
	["{area:16623}: kill these as you meet them"] = "{area:16623}: karşına çıktıkça bunları öldür",
	["The apprentices practise north-east of the village.\nThe bandit camps are north-east of the village; \"Badwind\" Bennic holds the top camp. Bandits carry the stolen windstones."] = "Çıraklar köyün kuzeydoğusunda alıştırma yapar.\nHaydut kampları köyün kuzeydoğusunda; en üstteki kampı \"Badwind\" Bennic tutar. Haydutlar çalınan windstone'ları taşır.",

	-- Step 39: Shen'dar bounty board
	["Shen'dar bounty board"] = "Shen'dar ödül panosu",
	["the bounty board"] = "ödül panosu",

	-- Step 40: Shen'dar Village turn-ins
	-- {area:16624} Shen'dar Village
	["{area:16624} turn-ins"] = "{area:16624} teslimleri",

	-- Step 41: Vulgara the Insatiable
	-- {npc:254589} Vulgara the Insatiable
	-- plural, as words: Prideclaws = {npc:251245} Prideclaw
	["{npc:254589} lurks south of the village, among the Prideclaws. {npc:254589} is elite: grouping up is advised."] = "{npc:254589}, köyün güneyinde Prideclaw'ların arasında pusuda bekler. {npc:254589} elittir: grup kurman önerilir.",

	-- Step 42: Falaath Village
	-- {quest:92529} Falaath Village · {npc:257065} Missionary Jasaan
	["{quest:92529} lies south of Shen'dar. {npc:257065} meets you at its edge; search the wardrobe in the house behind him."] = "{quest:92529} Shen'dar'ın güneyindedir. {npc:257065} seni köyün kenarında karşılar; arkasındaki evde gardırobu ara.",
	["search the wardrobe"] = "gardırobu ara",

	-- Step 43: Constable Aonda
	-- {npc:251523} Constable Aonda · {area:16624} Shen'dar Village
	["{npc:251523} waits in {area:16624} for what you found in the wardrobe."] = "{npc:251523}, gardıropta bulduğun şey için {area:16624}'de bekler.",

	-- Step 44: Shen'dar Highlands: kill these as you meet them
	-- {quest:92529} Falaath Village · {npc:251662} Living Lightning · {npc:251966} Commander Cyclas
	-- plural, as words: Supply Caches = {object:576179} Supply Cache
	["Back at {quest:92529}: Stormcallers and {npc:251662} fill the village, the Supply Caches stand among the houses and {npc:251966} waits at its south-east end."] = "{quest:92529}'e geri döndüğünde: köyü Stormcaller'lar ve {npc:251662}'ler doldurur, Supply Cache'ler evlerin arasında durur ve {npc:251966} köyün güneydoğu ucunda bekler.",

	-- Step 46: The West Pylon Watchtower
	-- {area:17674} West Pylon Watchtower
	["The {area:17674}"] = "{area:17674}",
	-- {area:17674} West Pylon Watchtower · {npc:252155} Peacekeeper Vaaniel · {item:254871} Bloody Note
	["Head south-west to the {area:17674}. {npc:252155} is at the top; the {item:254871} lies beside him."] = "Güneybatıya, {area:17674}'a git. {npc:252155} tepededir; {item:254871} onun yanında durur.",
	-- {npc:252155} Peacekeeper Vaaniel
	["talk to {npc:252155}"] = "{npc:252155} ile konuş",

	-- Step 47: Skypriest Aanders
	["Aanders and the fallen guards are just south-west of the tower. Take Raani's feather and the Shadowsong signet from the bodies."] = "Aanders ve düşmüş muhafızlar kulenin hemen güneybatısında. Raani'nin tüyünü ve Shadowsong mührünü cesetlerden al.",

	-- Step 48: Shen'dar Highlands: kill these as you meet them
	-- {area:17674} West Pylon Watchtower · {quest:92529} Falaath Village · {item:263493} Hippogryph Down
	["The hippogryph nests are north-west of the {area:17674}, west of {quest:92529}. The Matriarch sits at their western end; {item:263493} lies on the ground around the nests."] = "Hippogryph yuvaları {area:17674}'ın kuzeybatısında, {quest:92529}'in batısında. Matriarch yuvaların batı ucunda oturur; {item:263493} yuvaların çevresinde yerde durur.",

	-- Step 50: Fendaal Windstone
	-- {area:16638} Valanaar · {npc:273017} Fendaal Windstone · {quest:98512} Al'Aketh Assassins
	["On the road south-east to {area:16638}, {npc:273017} watches the {quest:98512} just north of him."] = "Güneydoğuya, {area:16638}'a giden yolda {npc:273017}, hemen kuzeyindeki {quest:98512} kampını gözetler.",

	-- Step 51: Valanaar
	-- {npc:252476} Talaanis Shadowsong
	["{npc:252476}, upstairs"] = "{npc:252476}, üst katta",
	-- {npc:252383} Valennia Stormfist
	["{npc:252383}, upstairs"] = "{npc:252383}, üst katta",

	-- Step 52: Back to Valanaar
	-- {area:16638} Valanaar
	["Back to {area:16638}"] = "{area:16638}'a dön",

	-- Step 53: Skyhoppers
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers"] = "Skyhopper'lar",
	-- plural, as words: Skyhoppers = {npc:251727} Skyhopper
	["Skyhoppers hop about the fields just west of Valennia."] = "Skyhopper'lar Valennia'nın hemen batısındaki tarlalarda zıplayıp durur.",

	-- Step 54: Ayessa Dawnsinger
	-- {npc:251968} Ayessa Dawnsinger
	["talk to {npc:251968}"] = "{npc:251968} ile konuş",

	-- Step 55: Nyalah Brightfire and Alvarion Windfield
	-- {npc:257006} Nyalah Brightfire · {npc:252448} Alvarion Windfield
	["{npc:257006} and {npc:252448}"] = "{npc:257006} ve {npc:252448}",
	-- {npc:257006} Nyalah Brightfire · {area:16638} Valanaar · {npc:252448} Alvarion Windfield
	["{npc:257006} waits inside a house on {area:16638}'s western edge; {npc:252448} is close by."] = "{npc:257006}, {area:16638}'ın batı kenarındaki bir evin içinde bekler; {npc:252448} da yakınında.",
	-- {npc:255940} Donaal Downbreeze
	["Innkeeper {npc:255940}, by the west gate"] = "Hancı {npc:255940}, batı kapısının yanında",
	-- {npc:252448} Alvarion Windfield
	["Listen to {npc:252448}'s story"] = "{npc:252448}'in hikâyesini dinle",
	-- {npc:252389} Quel'ana Quickgale · {npc:257006} Nyalah Brightfire · {quest:94978} Taming the Beast
	["{npc:252389}, a few steps west of {npc:257006}: {quest:94978}, the first rod"] = "{npc:252389}, {npc:257006}'ın birkaç adım batısında: {quest:94978}, ilk asa",
	-- {npc:257006} Nyalah Brightfire
	["{npc:257006}, inside"] = "{npc:257006}, içeride",

	-- Step 56: Riaani Nightwind
	-- {npc:256083} Riaani Nightwind · {area:16626} Gustberry Lowlands
	["{npc:256083} stands in the {area:16626} just north-west of town."] = "{npc:256083}, kasabanın hemen kuzeybatısındaki {area:16626}'da durur.",
	-- {npc:256083} Riaani Nightwind
	["Listen to {npc:256083}"] = "{npc:256083}'i dinle",
	-- {npc:252377} Seena Skybreaker · {npc:256083} Riaani Nightwind · {quest:94003} The Skybreaker Bulwark
	["{npc:252377}, beside {npc:256083}: {quest:94003}"] = "{npc:252377}, {npc:256083}'in yanında: {quest:94003}",

	-- Step 57: Sessaria Skystride
	-- {npc:252382} Sessaria Skystride · {npc:251968} Ayessa Dawnsinger · {quest:97243} Call of Fire · {npc:268592} Olariaan Swiftburn
	["{npc:252382} stands beside {npc:251968} near the west gate, on your way out to the orchard. {quest:97243} starts at {npc:268592}'s Shrine of Flames, just south-east of the orchard."] = "{npc:252382}, meyve bahçesine çıkarken batı kapısının yakınında, {npc:251968}'in yanında duruyor. {quest:97243} görevi, meyve bahçesinin hemen güneydoğusunda, {npc:268592}'ün bulunduğu Shrine of Flames'te başlar.",

	-- Step 58: Windfield Orchard
	-- {area:16663} Windfield Orchard · {area:16638} Valanaar
	["{area:16663} is west of {area:16638} along the coast road."] = "{area:16663}, kıyı yolu boyunca {area:16638}'ın batısındadır.",

	-- Step 59: The orchard
	["The orchard"] = "Meyve bahçesi",
	-- plural, as words: Hungry Bandits = {npc:252802} Hungry Bandit
	["Stormapples and flutterfly dust lie all over the orchard; Hungry Bandits raid it. Galestriders graze in the fields east of it. The broken construct floats at the orchard's north edge."] = "Stormapple'lar ve flutterfly tozu bahçenin her yerinde durur; Hungry Bandit'ler bahçeyi yağmalar. Galestrider'lar bahçenin doğusundaki tarlalarda otlar. Bozuk yapı (construct) bahçenin kuzey kenarında havada süzülür.",
	-- plural, as words: Ripe Stormapples = {item:253591} Ripe Stormapple
	["Ripe Stormapples"] = "Ripe Stormapple'lar",
	-- plural, as words: Hungry Bandits = {npc:252802} Hungry Bandit
	["Hungry Bandits"] = "Hungry Bandit'ler",
	-- {npc:268592} Olariaan Swiftburn
	["{npc:268592}, at the Shrine of Flames just south-east of the orchard"] = "{npc:268592}, bahçenin hemen güneydoğusundaki Shrine of Flames'de",

	-- Step 61: Gustberry Lowlands: kill these as you meet them
	-- {area:16626} Gustberry Lowlands
	["{area:16626}: kill these as you meet them"] = "{area:16626}: karşına çıktıkça bunları öldür",
	-- {area:16663} Windfield Orchard
	-- plural, as words: Blood-Stained Bandit Masks = {item:253596} Blood-Stained Bandit Mask
	["The Highwayman Bandits hold the hills north of {area:16663}; they drop the Blood-Stained Bandit Masks."] = "Highwayman Bandit'ler {area:16663}'ın kuzeyindeki tepeleri tutar; Blood-Stained Bandit Mask düşürürler.",

	-- Step 62: Standing Our Ground
	-- {npc:252800} Aamelia Windfield
	["Tell {npc:252800} you're ready"] = "{npc:252800}'e hazır olduğunu söyle",

	-- Step 63: Shen'dar Highlands: kill these as you meet them
	-- {item:260881} Crystallized Lightning · {npc:256083} Riaani Nightwind
	["The {item:260881} lies in a cave in the hills north-west of {npc:256083}."] = "{item:260881}, {npc:256083}'in kuzeybatısındaki tepelerde bir mağarada durur.",
	-- {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod
	["tame one with {npc:252389}'s first {item:15908} while you are among them"] = "aralarındayken {npc:252389}'in ilk {item:15908} eşyasıyla birini evcilleştir",
	-- {npc:254588} Windsong Crawler
	["Tame {npc:254588}"] = "Bir {npc:254588} evcilleştir",

	-- Step 64: Enchanted Gyrozephyr
	-- {area:16624} Shen'dar Village · {area:16625} Windsong Lake
	-- plural, as words: Enchanted Gyrozephyrs = {item:260883} Enchanted Gyrozephyr
	["The Enchanted Gyrozephyrs lie under water far to the north, east of {area:16624} and south-west of {area:16625}."] = "Enchanted Gyrozephyr'ler çok kuzeyde, {area:16624}'in doğusunda ve {area:16625}'in güneybatısında, su altında durur.",
	["Underwater"] = "Su altında",

	-- Step 65: Alvarion Windfield and Riaani Nightwind
	-- {npc:252448} Alvarion Windfield · {npc:256083} Riaani Nightwind
	["{npc:252448} and {npc:256083}"] = "{npc:252448} ve {npc:256083}",

	-- Step 66: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 67: Warlock trainer
	["Warlock trainer"] = "Warlock eğitmeni",
	-- {npc:2127} Rupert Boch · {zone:1420} Tirisfal Glades · {area:16638} Valanaar
	["{npc:2127} in {zone:1420}; {area:16638} has no warlock trainer"] = "{zone:1420}'deki {npc:2127}; {area:16638}'da Warlock eğitmeni yok",

	-- Step 69: Taming the Beast
	-- {npc:252389} Quel'ana Quickgale · {item:15908} Taming Rod · {npc:254411} Quel'dora Quickgale · {spell:5149} Beast Training
	-- plural, as words: Ornery Galestriders = {npc:251707} Ornery Galestrider · Vuldren Alphas = {npc:250874} Vuldren Alpha
	["{npc:252389} takes back the first {item:15908} and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. {npc:254411}, beside her, teaches {spell:5149}."] = "{npc:252389} ilk {item:15908} eşyasını geri alır ve sana teker teker iki tane daha verir: Ornery Galestrider ve Vuldren Alpha'lar onun hemen kuzeyindeki tarlalarda dolaşır. Her birini kendi çubuğuyla evcilleştir ve çubuğu ona geri getir. Yanındaki {npc:254411} sana {spell:5149} öğretir.",
	-- {npc:251707} Ornery Galestrider
	["Tame {npc:251707}"] = "Bir {npc:251707} evcilleştir",
	-- {npc:250874} Vuldren Alpha
	["Tame {npc:250874}"] = "Bir {npc:250874} evcilleştir",

	-- Step 70: Ayessa Dawnsinger
	-- {npc:256247} Belathaan Brightwish · {area:16638} Valanaar · {area:16629} Shrine of Akir
	["{npc:256247} waits on the road north of {area:16638}, towards the {area:16629}."] = "{npc:256247}, {area:16638}'ın kuzeyinde, {area:16629}'e giden yolda bekler.",
	-- {npc:268602} Skypriest Faladiel · {npc:256247} Belathaan Brightwish · {area:17675} East Pylon Watchtower
	["{npc:268602}, on the hill south-east of {npc:256247}, west of the falls above the {area:17675}"] = "{npc:268602}, {npc:256247}'in güneydoğusundaki tepede, {area:17675}'ın yukarısındaki şelalenin batısında",

	-- Step 72: Olariaan Swiftburn
	-- {item:277267} Faladiel's Heart · {npc:268592} Olariaan Swiftburn · {area:16638} Valanaar · {area:16623} Shen'dar Highlands · {npc:268605} Kuramaa
	-- plural, as words: Windsong Crawlers = {npc:254588} Windsong Crawler
	["Take {item:277267} to {npc:268592} at the Shrine of Flames, south-west of {area:16638}, then head west into the {area:16623}: {npc:268605}'s home is in the hills south of the Windsong Crawlers' lakes."] = "{item:277267}'ı {area:16638}'ın güneybatısındaki Shrine of Flames'de {npc:268592}'e götür, sonra batıya, {area:16623}'a git: {npc:268605}'nın evi Windsong Crawler'ların göllerinin güneyindeki tepelerde.",

	-- Step 73: Zephras Isle
	-- {object:148418} Eternal Flame
	["The {object:148418}"] = "{object:148418}",

	-- Step 74: The Eternal Flame
	-- {object:148418} Eternal Flame · {npc:268679} Brazier of Eternal Flame · {npc:252382} Sessaria Skystride · {area:16638} Valanaar · {npc:268592} Olariaan Swiftburn
	["Once taken, the {object:148418} lasts six minutes, so the walk to the {npc:268679} beside {npc:252382} in {area:16638} has no room for detours. If it runs out, the quest can be taken again from {npc:268592}."] = "{object:148418} alındıktan sonra altı dakika sürer, bu yüzden {area:16638} kasabasında {npc:252382}'nın yanındaki {npc:268679}'e giden yolda oyalanmaya yer yok. Süre biterse görevi {npc:268592}'den yeniden alabilirsin.",
	-- {npc:252382} Sessaria Skystride · {npc:2523} Searing Totem · {item:5176} Fire Totem · {item:263412} Totem of Charged Flames
	["{npc:252382}: {npc:2523}, your {item:5176} and the {item:263412}"] = "{npc:252382}: {npc:2523}, {item:5176} eşyan ve {item:263412}",

	-- Step 75: Valennia Stormfist
	["Upstairs"] = "Üst kat",

	-- Step 76: Lotheluum Starbreeze
	-- {npc:252359} Lotheluum Starbreeze · {area:16638} Valanaar · {npc:255853} Urs'endris · {area:17675} East Pylon Watchtower · {spell:1259416} Walk on Air
	["{npc:252359} stands on {area:16638}'s east side. {npc:255853} waits by the falls just north of the {area:17675}: leave town to the north, climb the ridge east of the road and glide down to him with {spell:1259416}."] = "{npc:252359}, {area:16638}'ın doğu yakasında durur. {npc:255853}, {area:17675}'ın hemen kuzeyindeki şelalenin yanında bekler: kasabadan kuzeye çık, yolun doğusundaki sırta tırman ve {spell:1259416} ile süzülerek onun yanına in.",

	-- Step 77: The East Pylon Watchtower
	-- {area:17675} East Pylon Watchtower
	["The {area:17675}"] = "{area:17675}",
	-- {area:17675} East Pylon Watchtower · {npc:252666} Commander Belguilos
	["Head north-east to the {area:17675}. The Al'Aketh camp is just west of it, with {npc:252666} at its north end. Every cultist can drop a windstone charm."] = "Kuzeydoğuya, {area:17675}'a git. Al'Aketh kampı onun hemen batısında, kuzey ucunda da {npc:252666} var. Her tarikatçı bir windstone tılsımı düşürebilir.",

	-- Step 79: The turncoat
	["The turncoat"] = "Hain",
	-- {area:16626} Gustberry Lowlands · {area:16638} Valanaar · {npc:273017} Fendaal Windstone
	["The turncoat's house is in the {area:16626} north-west of {area:16638}, just north of {npc:273017}."] = "Hainin evi, {area:16638}'ın kuzeybatısındaki {area:16626}'da, {npc:273017}'un hemen kuzeyinde.",
	["search the dead cultist in the house"] = "evdeki ölü tarikatçıyı ara",
	-- {npc:253372} Dead Cultist
	["{npc:253372}, inside"] = "{npc:253372}, içeride",

	-- Step 80: Ur'endra
	-- {npc:258443} Ur'endra · {area:16623} Shen'dar Highlands · {area:16626} Gustberry Lowlands
	["{npc:258443} has her lair in a cave in the bluffs just south of the turncoat's house, where the {area:16623} meet the {area:16626}."] = "{npc:258443}'nın ini, hainin evinin hemen güneyindeki yarlarda, {area:16623} ile {area:16626}'ın birleştiği yerdeki bir mağarada.",

	-- Step 81: Unfortunate News
	-- {npc:252476} Talaanis Shadowsong
	["talk to {npc:252476}"] = "{npc:252476} ile konuş",

	-- Step 82: Desperate Times
	-- {npc:251968} Ayessa Dawnsinger · {npc:252475} Elaadrin Evengale
	["Valennia asks you to hear out both leaders: {npc:251968} of the Horde and {npc:252475} of the Alliance. {npc:252475}'s name shows red to you, but he talks to you all the same, and the quest needs both."] = "Valennia senden iki lideri de dinlemeni ister: Horde'dan {npc:251968} ve Alliance'tan {npc:252475}. {npc:252475}'in adı sana kırmızı görünür, ama yine de seninle konuşur ve görev ikisini de gerektirir.",

	-- Step 84: Desperate Times
	-- {npc:253844} Valennia Stormfist
	["talk to {npc:253844}"] = "{npc:253844} ile konuş",

	-- Step 85: Zaal Stormshield
	-- {npc:257196} Zaal Stormshield · {item:263993} Skybreaker Bulwark
	["{npc:257196} holds the {item:263993} on the west side of the shrine."] = "{npc:257196}, tapınağın batı yakasında {item:263993}'u tutar.",

	-- Step 86: Strength and Mercy
	-- {npc:255853} Urs'endris · {area:17675} East Pylon Watchtower · {spell:1259416} Walk on Air
	["On your way north from Valennia, {npc:255853} waits by the falls north-east of you, just north of the {area:17675}: from the ridge above them, glide down with {spell:1259416}."] = "Valennia'dan kuzeye giderken {npc:255853}, kuzeydoğundaki şelalenin yanında, {area:17675}'ın hemen kuzeyinde bekler: şelalenin yukarısındaki sırttan {spell:1259416} ile süzülerek in.",

	-- Step 87: Elegael Thornpaw
	-- {area:16631} Shadowgale Forest · {npc:257944} Elegael Thornpaw
	["Head north into {area:16631}; {npc:257944} camps at its southern edge."] = "Kuzeye, {area:16631}'a git; {npc:257944} ormanın güney kenarında kamp kurmuş.",

	-- Step 88: Shadowgale Forest: kill these as you meet them
	-- {area:16631} Shadowgale Forest
	["{area:16631}: kill these as you meet them"] = "{area:16631}: karşına çıktıkça bunları öldür",
	-- {item:265105} Lady's Tear Moss · {npc:257944} Elegael Thornpaw · {item:265141} Bloody Heirloom
	["{item:265105} grows around {npc:257944}'s camp and Shriekings fly over it. The Al'Aketh camp east of her holds the {item:265141}."] = "{item:265105}, {npc:257944}'un kampının çevresinde yetişir, Shrieking'ler de kampın üzerinde uçar. Onun doğusundaki Al'Aketh kampında {item:265141} var.",

	-- Step 89: Elegael Thornpaw again
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944} again"] = "Yine {npc:257944}",

	-- Step 90: The Al'Aketh camp
	["The Al'Aketh camp"] = "Al'Aketh kampı",
	-- {npc:253622} Commander Haalien · {npc:258130} Jorel Windsinger · {npc:258134} Naaleos Leafwhisper · {npc:257944} Elegael Thornpaw · {npc:254151} Vayn Moongaze · {quest:94490} Ripped Missive · {quest:94489} The Wounds of Betrayal
	["{npc:253622}, {npc:258130} and {npc:258134} are in the cult camp east of {npc:257944}. {npc:254151} stands at its edge. Haalien also drops a {quest:94490}: read it to start the next quest. For {quest:94489}, enter the Nightfang Den, heal 7 injured druids and find {npc:258130}."] = "{npc:253622}, {npc:258130} ve {npc:258134}, {npc:257944}'un doğusundaki tarikat kampındadır. {npc:254151} kampın kenarında durur. Haalien ayrıca bir {quest:94490} düşürür: sonraki görevi başlatmak için onu oku. {quest:94489} için Nightfang Den'e gir, 7 yaralı druid'i iyileştir ve {npc:258130}'ı bul.",
	["Heal the injured druids in the Nightfang Den"] = "Nightfang Den'deki yaralı druidleri iyileştir",
	-- {npc:258130} Jorel Windsinger
	["Find {npc:258130}"] = "{npc:258130}'ı bul",

	-- Step 91: Elegael Thornpaw, last time
	-- {npc:257944} Elegael Thornpaw
	["{npc:257944}, last time"] = "{npc:257944}, son kez",

	-- Step 92: The Strange Hermit
	-- {area:16625} Windsong Lake
	["The hermit lives at {area:16625}'s west shore."] = "Münzevi {area:16625}'in batı kıyısında yaşar.",
	-- {npc:251684} Strange Hermit
	["talk to {npc:251684}"] = "{npc:251684} ile konuş",

	-- Step 93: Camping 101: Engineering
	-- {quest:93159} The Strange Hermit · {skill:202} Engineering
	["{quest:93159} has a Camping 101 for engineers too, and takes it back once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{quest:93159} Engineering yapanlar için de bir Camping 101 görevi verir ve {skill:202} beceri seviyen 20 olunca onu teslim alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",

	-- Step 94: Windsong Lake
	-- {item:257128} Zephyrseed · {npc:254344} Endaria Mistgaze · {quest:93736} Unwelcome Spirits · {area:16625} Windsong Lake · {npc:259013} Resaan Nimbuswalker
	-- plural, as words: Wind Hollows = {npc:251676} Wind Hollow · Wind Hollow Essences = {item:262357} Wind Hollow Essence
	["{item:257128} cones grow south of the hermit; the Wind Hollows drift east of the lake and also drop the Wind Hollow Essences for {npc:254344}'s {quest:93736}. The refugees' belongings lie along the north shore of {area:16625}; {npc:259013} is at its north-west end."] = "{item:257128} kozalakları münzevinin güneyinde yetişir; Wind Hollow'lar gölün doğusunda süzülür ve {npc:254344}'in {quest:93736} görevi için Wind Hollow Essence da düşürür. Mültecilerin eşyaları {area:16625}'in kuzey kıyısı boyunca durur; {npc:259013} gölün kuzeybatı ucundadır.",

	-- Step 96: Strange Hermit
	-- {npc:251684} Strange Hermit
	["talk to the {npc:251684}"] = "{npc:251684} ile konuş",

	-- Step 97: The Shrine of Akir
	-- {area:16629} Shrine of Akir
	["The {area:16629}"] = "{area:16629}",
	-- {area:16629} Shrine of Akir · {area:16638} Valanaar · {npc:253576} Hyusaa Quickbreeze
	["The {area:16629} is north of {area:16638}. Fight through the guards up to {npc:253576} at its east side."] = "{area:16629}, {area:16638}'ın kuzeyindedir. Muhafızları yararak doğu yakasındaki {npc:253576}'in yanına kadar ilerle.",
	-- {npc:253590} Valennia Stormfist
	["{npc:253590}, upstairs"] = "{npc:253590}, üst katta",

	-- Step 98: Portal to Rohashi Spires
	-- {area:16630} Rohashi Spires
	["Portal to {area:16630}"] = "Portal to {area:16630}",

	-- Step 99: Confront Lorthuna
	-- {area:16630} Rohashi Spires · {npc:252475} Elaadrin Evengale · {object:617084} Portal to Valanaar
	["Take the Portal to {area:16630} in the shrine up to the heights. Fight east along the ledge to the Peacekeepers at its end, ride the wind current up to the upper terrace and tell {npc:252475} you are ready. Leave the {object:617084} up there alone until Rohash has withdrawn; then it takes you straight back to town."] = "Tapınaktaki {area:16630} portalıyla yükseklere çık. Çıkıntı boyunca doğuya, ucundaki Peacekeeper'lara kadar savaşarak ilerle, rüzgâr akımıyla üst terasa çık ve {npc:252475}'e hazır olduğunu söyle. Rohash geri çekilene kadar oradaki {object:617084}'a dokunma; sonra o seni doğruca kasabaya geri götürür.",

	-- Step 100: The Fate of Zephras
	-- {npc:254344} Endaria Mistgaze · {npc:251968} Ayessa Dawnsinger
	["{npc:254344}, beside {npc:251968}"] = "{npc:254344}, {npc:251968}'ın yanında",

	-- Step 101: Seena Skybreaker
	-- {npc:252377} Seena Skybreaker · {npc:256083} Riaani Nightwind · {area:16638} Valanaar
	["{npc:252377} stands beside {npc:256083}, just north-west of {area:16638}."] = "{npc:252377}, {area:16638}'ın hemen kuzeybatısında, {npc:256083}'in yanında durur.",

	-- Step 102: Valanaar
	-- {npc:251968} Ayessa Dawnsinger · {area:16638} Valanaar · {zone:1412} Mulgore · {npc:259119} Alaana Stormwalker
	["{npc:251968} sends you on to Kalimdor. The skycutter at the dock on {area:16638}'s south-west edge flies to northern {zone:1412}, where {npc:259119} waits."] = "{npc:251968} seni Kalimdor'a gönderir. {area:16638}'ın güneybatı kenarındaki iskelede duran skycutter, {npc:259119}'ın beklediği kuzey {zone:1412}'a uçar.",

	-- Step 104: Leave Zephras Isle to Mulgore
	-- {zone:2521} Zephras Isle · {zone:1412} Mulgore
	["Leave {zone:2521} to {zone:1412}"] = "{zone:2521}'dan ayrıl, {zone:1412}'a geç",

	-- Step 105: Northern Mulgore
	-- {zone:1412} Mulgore
	["Northern {zone:1412}"] = "Kuzey {zone:1412}",
	-- {npc:259119} Alaana Stormwalker
	["You leave the isle for good. {npc:259119} waits where the airship lands."] = "Adadan temelli ayrılıyorsun. {npc:259119}, hava gemisinin indiği yerde bekler.",
	-- {npc:259119} Alaana Stormwalker · {zone:1454} Orgrimmar
	["{npc:259119}: keep it: Thrall in {zone:1454}, at the start of the next guide"] = "{npc:259119}: elinde tut: bir sonraki rehberin başında {zone:1454}'daki Thrall",
	-- {npc:259118} Muln Earthfury · {npc:3033} Turak Runetotem · {zone:1456} Thunder Bluff
	["{npc:259118}, by the landing: for {npc:3033} in {zone:1456}"] = "{npc:259118}, iniş yerinin yanında: {zone:1456}'taki {npc:3033} için",

	-- Step 106: Clarice Foster
	-- {npc:5543} Clarice Foster · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:5543} stands in the {area:2197}, the cave under {area:1640}: go down inside, the arrow cannot tell the floors apart."] = "{npc:5543}, {area:1640}'ın altındaki mağara olan {area:2197}'da durur: içeriden aşağı in, ok katları ayırt edemez.",

	-- Step 108: Traditions of the Bluff
	-- {npc:269068} Eylah Sunhorn · {npc:3014} Nida Winterhoof · {npc:3012} Nata Dawnstrider · {npc:3005} Mahu · {npc:3027} Naal Mistrunner
	["{npc:269068} wants tauren incense, made from four parts that {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier sell."] = "{npc:269068} tauren tütsüsü istiyor; tütsü, şifalı ot satıcısı {npc:3014}, Enchanting malzemecisi {npc:3012}, Leatherworking malzemecisi {npc:3005} ve Cooking malzemecisi {npc:3027}'ın sattığı dört parçadan yapılır.",
	-- {item:278079} Bundle of Herbs · {npc:3014} Nida Winterhoof
	["{item:278079}, from {npc:3014}"] = "{item:278079}, {npc:3014}'tan",
	-- {item:278080} Bundle of Dried Cedar Twigs · {npc:3012} Nata Dawnstrider
	["{item:278080}, from {npc:3012}"] = "{item:278080}, {npc:3012}'dan",
	-- {item:278081} Sinew Thread · {npc:3005} Mahu
	["{item:278081}, from {npc:3005}"] = "{item:278081}, {npc:3005}'dan",
	-- {item:278083} Ceremonial Flint and Tinder · {npc:3027} Naal Mistrunner
	["{item:278083}, from {npc:3027}"] = "{item:278083}, {npc:3027}'dan",

	-- Step 109: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {spell:499} Cat Form · {zone:1413} Barrens
	["{npc:3033} trains druids on {area:1639}. He teaches you {spell:18960}; {npc:11802}'s welcome waits for your {spell:499} trip at about 21, in the {zone:1413} guide."] = "{npc:3033}, {area:1639}'da Druid'lere eğitim verir. Sana {spell:18960} öğretir; {npc:11802}'in karşılama görevi, {zone:1413} rehberinde yaklaşık 21. seviyede yapacağın {spell:499} yolculuğuna kalır.",

	-- Step 110: Hunter Rise
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Use the {item:278078} at the ceremonial mat and burner on the south-facing cliff of {area:1641}."] = "{area:1641}'ın güneye bakan yamacındaki tören hasırı ve buhurdanın yanında {item:278078}'i kullan.",
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Spread the {item:278078} off {area:1641}"] = "{item:278078}'i {area:1641}'ın kenarından yay",

	-- Step 112: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Buradayken {spell:199} becerisini {npc:11869} adlı eğitmenden öğren (10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 113: Ansekhwa
	-- {npc:11869} Ansekhwa
	["While you're here: learn Staves from {npc:11869} (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Hazır buradayken: {npc:11869}'dan Staves öğren (10 gümüş); bir Hunter'ın yakın dövüş silahında asıl önemli olan statlarıdır ve en çok stat iki elli silahlardadır.",

	-- Step 114: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",
	-- {npc:2995} Tal · {area:1637} Orgrimmar · {area:378} Camp Taurajo · {zone:1413} Barrens
	["{npc:2995}, the wind rider master on the central mesa, flies you to {area:1637}: Skyborne know that flight from the start. The {area:378} and Crossroads flight paths come in the {zone:1413} guide."] = "Ortadaki yaylada duran wind rider ustası {npc:2995} seni {area:1637}'a uçurur: Skyborne'lar bu uçuşu baştan bilir. {area:378} ve Crossroads uçuş noktaları {zone:1413} rehberinde gelir.",

	-- Step 115: Rezlak
	-- {zone:1454} Orgrimmar · {npc:3293} Rezlak · {area:370} Drygulch Ravine
	["Leave {zone:1454} by the main gate and follow the road south: {npc:3293} camps beside it, below {area:370}. The stolen sacks lie along the road just east of him."] = "{zone:1454}'dan ana kapıdan çıkıp güneye giden yolu izle: {npc:3293}, {area:370}'in altında, yolun kenarında kamp kurmuş. Çalınan çuvallar onun hemen doğusunda, yol boyunca durur.",

	-- Step 116: Drygulch Ravine
	-- {area:370} Drygulch Ravine · {npc:3293} Rezlak · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm
	["Savages and Storm Witches nest in {area:370}, east of {npc:3293}. A Storm Witch drops the {item:277661}, which starts {quest:97281}."] = "Savage'lar ve Storm Witch'ler {npc:3293}'ın doğusundaki {area:370}'de yuvalanır. Bir Storm Witch {item:277661} düşürür; bu eşya {quest:97281} görevini başlatır.",

	-- Step 117: Rezlak
	-- {npc:3293} Rezlak
	["Back to {npc:3293} by the road."] = "Yol kenarındaki {npc:3293}'ın yanına geri dön.",

	-- Step 118: To Orgrimmar
	-- {zone:1454} Orgrimmar
	["To {zone:1454}"] = "{zone:1454}'a",
	-- {zone:1454} Orgrimmar · {quest:95350} Welcome to Azeroth · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest
	-- was: ["From {npc:3293}'s camp, go on to {zone:1454}'s main gate, a few hundred yards away. The next guide starts in {zone:1454}: Thrall takes {quest:95350}, and the zeppelin leaves for {zone:1420} and {zone:1421}."] = "Von {npc:3293}s Lager aus geh weiter zum Haupttor von {zone:1454}, ein paar hundert Yard entfernt. Der nächste Führer beginnt in {zone:1454}: Thrall nimmt {quest:95350} an, und der Zeppelin startet nach {zone:1420} und {zone:1421}."
	["Back north up the road to {zone:1454}'s main gate, a few hundred yards away. The next guide starts in {zone:1454}: Thrall takes {quest:95350}, and the zeppelin leaves for {zone:1420} and {zone:1421}."] = "Yoldan kuzeye, birkaç yüz yard ötedeki {zone:1454} ana kapısına geri dön. Bir sonraki rehber {zone:1454}'da başlar: {quest:95350} görevini Thrall alır, zeplin de {zone:1420} ve {zone:1421} bölgelerine kalkar.",
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{zone:1454}, {object:172982}",
}
