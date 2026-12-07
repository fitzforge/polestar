-- Turkish (trTR): the guide forever/horde/troll/01-durotar (forever/horde/troll/01-durotar.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Kaltunk
	-- {npc:3143} Gornek · {npc:10176} Kaltunk
	["{npc:3143} waits inside the Den, the building just west of {npc:10176}."] = "{npc:3143}, {npc:10176}'un hemen batısındaki bina olan Den'in içinde bekler.",
	-- {npc:10176} Kaltunk
	["{npc:10176}, where you start"] = "{npc:10176}, başladığın yerde",
	["Inside"] = "İçeride",

	-- Step 2: Training weapons and boars
	["Training weapons and boars"] = "Eğitim silahları ve yaban domuzları",
	-- plural, as words: Mottled Boars = {npc:3098} Mottled Boar
	["The weapons lie around the Den and the training grounds; the Mottled Boars roam the whole valley floor."] = "Silahlar Den'in ve eğitim alanının çevresinde durur; Mottled Boar'lar tüm vadi tabanında dolaşır.",

	-- Step 3: The Den
	-- {npc:3143} Gornek · {npc:3159} Kzan Thornslash
	["{npc:3143} stands just inside the cave mouth; {npc:3159} at the back of the cave behind him."] = "{npc:3143} mağara ağzının hemen içinde durur; {npc:3159} ise onun arkasında, mağaranın dibinde.",
	-- {npc:3143} Gornek
	["{npc:3143}, inside"] = "{npc:3143}, içeride",
	-- {npc:3707} Ken'jai
	["{npc:3707}, the priest trainer at the Den"] = "Den'deki Priest eğitmeni {npc:3707}",
	-- {npc:3159} Kzan Thornslash
	["{npc:3159}, at the back of the cave; below ground"] = "{npc:3159}, mağaranın dibinde; yerin altında",
	-- {npc:9796} Galgar
	["{npc:9796}, by the cooking fire"] = "{npc:9796}, yemek ateşinin yanında",

	-- Step 4: Hana'zua
	-- {npc:3287} Hana'zua
	["{npc:3287} lies wounded at the foot of the hills north-west of the Den."] = "{npc:3287}, Den'in kuzeybatısındaki tepelerin eteğinde yaralı yatıyor.",

	-- Step 5: Valley of Trials: kill these as you meet them
	-- {area:363} Valley of Trials
	["{area:363}: kill these as you meet them"] = "{area:363}: bunlarla karşılaştıkça öldür",
	-- {npc:3287} Hana'zua · {quest:792} Vile Familiars · {area:365} Burning Blade Coven
	-- plural, as words: Scorpid Workers = {npc:3124} Scorpid Worker · Cactus Apples = {item:11583} Cactus Apple
	["The Scorpid Workers roam the slope south of {npc:3287}; pick the Cactus Apples by the cactuses on the way.\nThe {quest:792} swarm the slope below the {area:365}, the cave on the valley's north side."] = "Scorpid Worker'lar {npc:3287}'nın güneyindeki yamaçta dolaşır; yol üzerinde kaktüslerin yanındaki Cactus Apple'ları topla.\n{quest:792}, vadinin kuzey yakasındaki mağara olan {area:365}'ın altındaki yamaçta kaynaşır.",

	-- Step 6: Galgar
	-- {npc:9796} Galgar
	["{npc:9796} stands just outside the Den's entrance."] = "{npc:9796}, Den'in girişinin hemen dışında durur.",

	-- Step 7: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 8: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {area:363} Valley of Trials
	["{npc:246344} in {zone:1456}; {area:363} has no paladin trainer"] = "{zone:1456}'taki {npc:246344}; {area:363}'da Paladin eğitmeni yok",

	-- Step 9: Druid trainer
	["Druid trainer"] = "Druid eğitmeni",
	-- {npc:3034} Sheal Runetotem · {zone:1412} Mulgore · {area:363} Valley of Trials
	["{npc:3034} in {zone:1412}; {area:363} has no druid trainer"] = "{zone:1412}'daki {npc:3034}; {area:363}'da Druid eğitmeni yok",

	-- Step 10: Back to the Den
	["Back to the Den"] = "Den'e geri dön",
	-- {npc:11378} Foreman Thazz'ril
	["{npc:11378}, at the lumber pile east of the Den"] = "{npc:11378}, Den'in doğusundaki kereste yığınının yanında",

	-- Step 11: Lazy Peons
	-- {quest:5441} Lazy Peons · {item:16114} Foreman's Blackjack
	["Wake {quest:5441} with the {item:16114}"] = "{quest:5441} görevi için peon'ları {item:16114} ile uyandır",

	-- Step 13: Sarkoth
	-- {quest:790} Sarkoth · {npc:3287} Hana'zua · {area:365} Burning Blade Coven
	["{quest:790}, a large scorpid (level 4), prowls the slope just west of the Den, below {npc:3287}, on the way north to the {area:365}."] = "Büyük bir scorpid olan {quest:790} (4. seviye), Den'in hemen batısındaki yamaçta, {npc:3287}'nın aşağısında, kuzeye {area:365}'a giden yol üzerinde dolaşır.",

	-- Step 14: Canaga Earthcaller
	-- {npc:3143} Gornek · {quest:804} Sarkoth · {npc:5887} Canaga Earthcaller · {quest:1516} Call of Earth
	["Back to the Den: {npc:3143} takes {quest:804}'s claw and {npc:5887}, just outside, has {quest:1516} now that you are level 4."] = "Den'e geri dön: {quest:804} görevinin pençesini {npc:3143} alır, hemen dışarıdaki {npc:5887} de artık 4. seviye olduğun için {quest:1516} görevini verir.",

	-- Step 16: Thazz'ril's Pick
	["Inside the cave, go straight on at the first split, then right and follow the stream on your left to the waterfall: the pick glows by the water, behind a column of rock."] = "Mağaranın içinde ilk ayrımda düz devam et, sonra sağa dön ve solundaki dereyi şelaleye kadar izle: kazma suyun yanında, bir kaya sütununun arkasında parlar.",

	-- Step 17: Yarrog Baneshadow
	-- {npc:3183} Yarrog Baneshadow
	["Inside the cave, keep to the right wall all the way round, over the stream: {npc:3183} waits at the end."] = "Mağaranın içinde dere üzerinden geçerek baştan sona sağ duvarı takip et: {npc:3183} en sonda bekler.",
	["Below ground"] = "Yer altında",

	-- Step 18: Felstalker hooves
	-- {npc:3102} Felstalker
	["{npc:3102} hooves"] = "{npc:3102} toynakları",
	-- plural, as words: Felstalkers = {npc:3102} Felstalker
	["Felstalkers roam the slope below the cave, on the valley's north side."] = "Felstalker'lar vadinin kuzey yakasında, mağaranın altındaki yamaçta dolaşır.",

	-- Step 19: Zureetha Fargaze
	-- {npc:11378} Foreman Thazz'ril · {npc:3143} Gornek · {npc:3707} Ken'jai · {npc:3145} Zureetha Fargaze · {npc:5887} Canaga Earthcaller · {npc:6786} Ukor
	["{npc:11378} first, just east of the Den as you come down from the cave; then inside the Den ({npc:3143}, your trainer, {npc:3707}), and {npc:3145} and {npc:5887} at the entrance on the way out east to {npc:6786}."] = "Önce mağaradan inerken Den'in hemen doğusundaki {npc:11378}; sonra Den'in içinde ({npc:3143}, eğitmenin, {npc:3707}), ardından doğuya, {npc:6786}'a giderken girişteki {npc:3145} ve {npc:5887}.",
	-- {npc:3707} Ken'jai · {npc:3706} Tai'jin · {area:362} Razor Hill
	["{npc:3707}, the priest trainer at the Den: for {npc:3706} in {area:362}"] = "Den'deki Priest eğitmeni {npc:3707}: {area:362}'deki {npc:3706} için",
	-- {object:654925} Lost Journal
	["the {object:654925} on the ground beside her"] = "yanında yerde duran {object:654925}",

	-- Step 20: Call of Earth
	-- {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth · {area:639} Spirit Rock
	["Only the {item:6635} shows the {npc:5891} on {area:639}."] = "{area:639} üzerindeki {npc:5891} yalnızca {item:6635} ile görünür.",
	-- {npc:5891} Minor Manifestation of Earth · {area:639} Spirit Rock
	["{npc:5891}, on {area:639}"] = "{npc:5891}, {area:639}'ta",
	-- {npc:5887} Canaga Earthcaller · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5887}: {npc:5873} and your {item:5175}"] = "{npc:5887}: {npc:5873} ve {item:5175} eşyan",

	-- Step 21: Ukor
	-- {npc:6786} Ukor
	["{npc:6786} stands on the road at the valley's eastern exit."] = "{npc:6786} vadinin doğu çıkışında, yolun üzerinde durur.",

	-- Step 22: Sen'jin Village
	-- {area:367} Sen'jin Village · {area:362} Razor Hill
	["Follow the road east out of the valley to {area:367} on the coast.\nCareful: Ukorsbane (8) is elite and walks among the Ridgeshade spiders in the camp south of {area:362}: pull the spiders away from him."] = "Yoldan doğuya, vadiden çıkıp kıyıdaki {area:367}'e git.\nDikkat: Ukorsbane (8) elittir ve {area:362}'in güneyindeki kamptaki Ridgeshade örümceklerinin arasında dolaşır: örümcekleri ondan uzağa çek.",
	-- {npc:266881} Pa'zula
	-- plural, as words: Hexed Pendants = {item:275724} Hexed Pendant
	["{npc:266881}: enchanters only, the residue is disenchanted from Hexed Pendants"] = "{npc:266881}: yalnızca Enchanting yapanlar için, kalıntı Hexed Pendant'ların disenchant edilmesinden çıkar",
	-- {npc:5880} Un'Thuwa
	["{npc:5880}, the mage trainer in Sen'jin"] = "Sen'jin'deki Mage eğitmeni {npc:5880}",

	-- Step 23: Brakk's campfire
	-- {npc:265809} Brakk
	["{npc:265809}'s campfire"] = "{npc:265809}'ın kamp ateşi",
	-- {npc:265809} Brakk · {area:362} Razor Hill · {spell:1229451} Boosted Rest · {area:367} Sen'jin Village · {zone:1454} Orgrimmar
	["{npc:265809} camps just south of {area:362}. Sit by his campfire (/sit) until the {spell:1229451} buff appears. With a profession learned, {npc:265809} also offers its Camping 101, which its trainer takes: in {area:362}, by {area:367} for fishing, or in {zone:1454} at the start of the next guide."] = "{npc:265809}, {area:362}'in hemen güneyinde kamp kurmuş. {spell:1229451} buff'ı belirene kadar kamp ateşinin yanında otur (/sit). Bir meslek öğrendiysen {npc:265809} o mesleğin Camping 101 görevini de verir; görevi o mesleğin eğitmeni alır: {area:362}'de, Fishing için {area:367}'in yanında ya da bir sonraki rehberin başında {zone:1454}'da.",

	-- Step 24: Camping 101: Mining
	-- {npc:3175} Krunn · {skill:186} Mining
	["{npc:3175} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:186} becerin 20 olunca {npc:3175} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265809} Brakk · {npc:3175} Krunn
	["{npc:265809}: for {npc:3175}"] = "{npc:265809}: {npc:3175} için",

	-- Step 25: Camping 101: Engineering
	-- {npc:11025} Mukdrak · {skill:202} Engineering
	["{npc:11025} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:202} becerin 20 olunca {npc:11025} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265809} Brakk · {npc:11025} Mukdrak
	["{npc:265809}: for {npc:11025}"] = "{npc:265809}: {npc:11025} için",

	-- Step 26: Camping 101: First Aid
	-- {npc:5943} Rawrk · {skill:129} First Aid
	["{npc:5943} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:129} becerin 20 olunca {npc:5943} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265809} Brakk · {npc:5943} Rawrk
	["{npc:265809}: for {npc:5943}"] = "{npc:265809}: {npc:5943} için",

	-- Step 27: Camping 101: Skinning
	-- {npc:265809} Brakk
	["{npc:265809}: for Thuwd"] = "{npc:265809}: Thuwd için",

	-- Step 28: Camping 101: Leatherworking
	-- {npc:265809} Brakk
	["{npc:265809}: for Karolek"] = "{npc:265809}: Karolek için",

	-- Step 29: Camping 101: Herbalism
	-- {npc:265809} Brakk
	["{npc:265809}: for Jandi"] = "{npc:265809}: Jandi için",

	-- Step 30: Camping 101: Enchanting
	-- {npc:265809} Brakk
	["{npc:265809}: for Jhag"] = "{npc:265809}: Jhag için",

	-- Step 31: Camping 101: Alchemy
	-- {npc:265809} Brakk · {npc:11046} Whuut
	["{npc:265809}: for {npc:11046}"] = "{npc:265809}: {npc:11046} için",

	-- Step 32: Camping 101: Fishing
	-- {npc:5941} Lau'Tiki · {skill:356} Fishing
	["{npc:5941} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:356} becerin 20 olunca {npc:5941} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265809} Brakk · {npc:5941} Lau'Tiki
	["{npc:265809}: for {npc:5941}, on the shore south of Sen'jin"] = "{npc:265809}: Sen'jin'in güneyindeki kıyıda bulunan {npc:5941} için",

	-- Step 33: Razor Hill
	-- {quest:5648} Garments of Spirituality · {spell:613} Lesser Heal · {npc:3706} Tai'jin
	["Priests: {quest:5648} counts only {spell:613} (Rank 2). {npc:3706} trains priests too: learn it from her now if you have not yet."] = "Priest'ler: {quest:5648} için yalnızca {spell:613} (Rank 2) sayılır. {npc:3706} de Priest'lere eğitim verir: henüz öğrenmediysen şimdi ondan öğren.",
	-- {npc:266940} Turroc
	["{npc:266940}, on the east side of town; inside"] = "{npc:266940}, kasabanın doğu yakasında; içeride",
	-- {npc:3706} Tai'jin · {npc:266940} Turroc
	["{npc:3706}, in the barracks beside {npc:266940}"] = "{npc:3706}, {npc:266940}'un yanındaki kışlada",

	-- Step 34: Razor Hill
	-- {npc:3191} Cook Torka
	["{npc:3191}: Camping 101 asks you to learn it"] = "{npc:3191}: Camping 101 bunu öğrenmeni ister",
	-- {npc:6928} Innkeeper Grosk
	["{npc:6928}, inside"] = "{npc:6928}, içeride",
	-- {npc:3147} Furl Scornbrow
	["{npc:3147}, in the watchtower"] = "{npc:3147}, gözetleme kulesinde",

	-- Step 38: Camping 101: Tailoring
	-- {npc:265809} Brakk
	["{npc:265809}: for Snang"] = "{npc:265809}: Snang için",

	-- Step 39: Camping 101: Blacksmithing
	-- {npc:3174} Dwukk · {skill:164} Blacksmithing
	["{npc:3174} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{skill:164} becerin 20 olunca {npc:3174} görevi alır: o zamana kadar topla ya da üret, rehber bu arada devam eder.",
	-- {npc:265809} Brakk · {npc:3174} Dwukk
	["{npc:265809}: for {npc:3174}"] = "{npc:265809}: {npc:3174} için",

	-- Step 40: Grunt Kor'ja
	-- {npc:12430} Grunt Kor'ja · {area:362} Razor Hill · {spell:613} Lesser Heal · {spell:1243} Power Word: Fortitude
	["{npc:12430} kneels behind the rocks just off the road south of {area:362}, on your way to the keep. Cast {spell:613} (Rank 2) on her, then {spell:1243}: Rank 1 of {spell:613} does not count."] = "{npc:12430}, kaleye giderken {area:362}'in güneyinde, yolun hemen kenarındaki kayaların arkasında diz çökmüş. Ona {spell:613} (Rank 2), ardından {spell:1243} yap: {spell:613} Rank 1 sayılmaz.",
	-- {npc:12430} Grunt Kor'ja
	["Heal and fortify {npc:12430}"] = "{npc:12430}'yı iyileştir ve güçlendir",

	-- Step 41: Tiragarde Keep
	-- {area:362} Razor Hill · {item:4870} Canvas Scraps
	["The keep stands on the coast south-east of {area:362}. The raiders' axe, bow and shield lie on its outskirts. Sailors and marines drop the {item:4870}."] = "Kale, {area:362}'in güneydoğusunda, kıyıda durur. Akıncıların baltası, yayı ve kalkanı kalenin çevresinde durur. Denizciler ve deniz piyadeleri {item:4870} düşürür.",

	-- Step 42: Level 7
	["Level 7"] = "Seviye 7",
	-- {npc:3192} Lieutenant Benedict
	["Top up here to level 7 before {npc:3192} (8) and the marines at the top of the keep."] = "{npc:3192} (8) ve kalenin tepesindeki deniz piyadelerinden önce burada 7. seviyeye ulaş.",
	-- {npc:3128} Kul Tiras Sailor
	["grind on {npc:3128}"] = "{npc:3128} keserek XP topla",

	-- Step 43: Lieutenant Benedict
	-- {npc:3192} Lieutenant Benedict · {item:4881} Aged Envelope
	["{npc:3192} waits at the top of the keep; his key opens the chest beside him, which holds the {item:4881}."] = "{npc:3192} kalenin tepesinde bekler; anahtarı yanındaki sandığı açar, sandıkta {item:4881} vardır.",
	["Upstairs"] = "Üst kat",

	-- Step 44: Razor Hill
	-- {area:362} Razor Hill · {npc:3139} Gar'Thok · {npc:3147} Furl Scornbrow · {npc:3142} Orgnil Soulscar · {npc:266940} Turroc
	["Back north-west to {area:362}: {npc:3139} first, then {npc:3147} in the watchtower, then {npc:3142} and {npc:266940} on the way out east to the shore."] = "Kuzeybatıya, {area:362}'e geri dön: önce {npc:3139}, sonra gözetleme kulesindeki {npc:3147}, ardından doğuya, kıyıya giderken yol üzerinde {npc:3142} ve {npc:266940}.",
	-- {npc:266940} Turroc
	["{npc:266940}, inside"] = "{npc:266940}, içeride",
	-- {npc:3706} Tai'jin · {npc:266940} Turroc · {item:16606} Juju Hex Robes
	["{npc:3706}, beside {npc:266940}: the {item:16606}"] = "{npc:3706}, {npc:266940}'un yanında: {item:16606}",

	-- Step 45: Scuttle Coast: kill these as you meet them
	-- {area:373} Scuttle Coast
	["{area:373}: kill these as you meet them"] = "{area:373}: bunlarla karşılaştıkça öldür",
	-- {area:362} Razor Hill
	["Makrura and surf crawlers line the beaches north-east of Sen'jin; the Taillasher eggs sit in nests along the beach.\nThe gnomish toolboxes lie in the wreckage along the shore east and south-east of {area:362}. Follow the shore south to Sen'jin."] = "Makrura'lar ve surf crawler'lar Sen'jin'in kuzeydoğusundaki kumsallarda dizilidir; Taillasher yumurtaları kumsal boyunca yuvalarda durur.\nGnome alet kutuları {area:362}'in doğusunda ve güneydoğusunda, kıyı boyunca enkazın içinde durur. Kıyıyı güneye, Sen'jin'e kadar izle.",
	["Underwater"] = "Su altında",

	-- Step 46: Sen'jin Village
	-- {area:366} Kolkar Crag · {npc:3304} Master Vornal
	["Through Sen'jin on the way west to {area:366}: {npc:3304} takes the eyes and mucus now."] = "Batıya, {area:366}'a giderken Sen'jin'den geç: gözleri ve sümüğü şimdi {npc:3304} alır.",

	-- Step 47: Kolkar Crag
	-- {area:366} Kolkar Crag · {npc:275811} Pal'juh
	["{area:366} lies west of Sen'jin. The three attack plans sit on the ground among the centaur tents. {npc:275811} is held at the crag as well."] = "{area:366}, Sen'jin'in batısındadır. Üç saldırı planı centaur çadırlarının arasında yerde durur. {npc:275811} da kayalıkta tutsak.",
	-- {npc:275811} Pal'juh
	["Free {npc:275811} and see her safely out of the crag"] = "{npc:275811}'yu serbest bırak ve kayalıktan güvenle çıkmasını sağla",

	-- Step 48: Sen'jin Village
	-- {area:368} Echo Isles
	["Back east to Sen'jin on the way to the {area:368}."] = "{area:368}'a giderken doğuya, Sen'jin'e geri dön.",

	-- Step 49: Bloodtalon Matriarch
	-- plural, as words: Durotar Tigers = {npc:3121} Durotar Tiger
	["Wade across to the northern Echo Isle. The Matriarch prowls among the raptors there; Durotar Tigers roam the isle and the shore south of Sen'jin."] = "Sığ sudan yürüyerek kuzeydeki Echo Isle'a geç. Matriarch oradaki raptor'ların arasında dolaşır; Durotar Tiger'lar adada ve Sen'jin'in güneyindeki kıyıda dolaşır.",

	-- Step 50: Level 9
	["Level 9"] = "Seviye 9",
	-- {quest:826} Zalazane
	-- plural, as words: Hexed Trolls = {npc:3207} Hexed Troll
	["Top up here to level 9 before the southern isles: the Voodoo and Hexed Trolls there are 8-9 and {quest:826} is 10."] = "Güney adalarına geçmeden önce burada 9. seviyeye ulaş: oradaki Voodoo ve Hexed Troll'ler 8-9, {quest:826} ise 10. seviye.",
	-- {npc:3121} Durotar Tiger
	["grind on {npc:3121}"] = "{npc:3121} keserek XP topla",

	-- Step 51: Echo Isles: kill these as you meet them
	-- {area:368} Echo Isles
	["{area:368}: kill these as you meet them"] = "{area:368}: bunlarla karşılaştıkça öldür",
	-- {quest:826} Zalazane
	-- plural, as words: Hexed Trolls = {npc:3207} Hexed Troll · Hexed Pendants = {item:275724} Hexed Pendant · Voodoo Trolls = {npc:3206} Voodoo Troll
	["Head south through the isles. The Loa idols lie all over the southern isles; Voodoo and Hexed Trolls hold them and drop the Hexed Pendants. {quest:826} and Minshina's cage are on the southernmost isle.\nCareful: the trolls stand close together and the Voodoo Trolls cast from range: pull one at a time. {quest:826} himself is level 10.\nWade back west to the shore south of Sen'jin when the isles are done."] = "Adalar boyunca güneye git. Loa heykelcikleri güney adalarının her yerinde durur; Voodoo ve Hexed Troll'ler onların başında bekler ve Hexed Pendant düşürür. {quest:826} ve Minshina'nın kafesi en güneydeki adadadır.\nDikkat: troller birbirine yakın durur ve Voodoo Troll'ler uzaktan büyü yapar: tek tek çek. {quest:826}'in kendisi 10. seviye.\nAdalar bitince sığ sudan batıya, Sen'jin'in güneyindeki kıyıya geri yürü.",

	-- Step 57: Level 10
	["Level 10"] = "Seviye 10",
	-- {area:362} Razor Hill · {quest:96825} This Fruit Could Bite Back
	["Top up here to level 10: your class quest at {area:362} needs level 10.\nThe prickly pears for {quest:96825} grow by these huts: pick them while you grind."] = "Burada 10. seviyeye ulaş: {area:362}'deki sınıf görevin 10. seviye ister.\n{quest:96825} görevinin dikenli armutları bu kulübelerin yanında yetişir: yaratık keserken topla.",
	-- {npc:3111} Razormane Quilboar
	["grind on {npc:3111}"] = "{npc:3111} keserek XP topla",

	-- Step 58: Razor Hill
	-- {npc:3336} Takrin Pathseeker · {npc:3337} Kargal Battlescar · {npc:5907} Kranal Fiss
	["{npc:3336}: {npc:3337} is on the way to {npc:5907}"] = "{npc:3336}: {npc:3337}, {npc:5907}'e giden yol üzerinde",

	-- Step 59: Far Watch Post
	-- {area:814} Southfury River · {npc:3337} Kargal Battlescar · {area:379} Far Watch Post · {npc:5907} Kranal Fiss
	["West over the {area:814} bridge: {npc:3337} stands at {area:379} above it, on your way to {npc:5907}."] = "{area:814} köprüsünden batıya geç: {npc:3337}, {npc:5907}'e giden yolun üzerinde, köprünün yukarısındaki {area:379}'ta durur.",

	-- Step 64: Kranal Fiss
	-- {area:814} Southfury River · {area:379} Far Watch Post · {npc:5907} Kranal Fiss
	["West over the {area:814} bridge, past {area:379} and on along the ridge: {npc:5907} stands alone above the Razormane camp."] = "{area:814} köprüsünden batıya geç, {area:379}'u geride bırak ve sırt boyunca devam et: {npc:5907}, Razormane kampının yukarısında tek başına durur.",

	-- Step 65: Telf Joolam
	-- {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Back over the bridge and south along the {zone:1411} bank of the river to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "Köprüden geri geç ve nehrin {zone:1411} kıyısı boyunca güneye, dar bir patikanın dağa tırmandığı yere git: tepedeki tapınağı {npc:5900} bekler. Yukarı çıkarken kenarlara dikkat et ve aynı patikadan geri in.",

	-- Step 66: Razormane Grounds
	["Quilboars and scouts hold the huts west of town, where the prickly pears grow; dustrunners and battleguards hold the camps farther west."] = "Quilboar'lar ve izciler, dikenli armutların yetiştiği, kasabanın batısındaki kulübeleri tutar; dustrunner'lar ve battleguard'lar daha batıdaki kampları tutar.",

	-- Step 67: Rezlak
	-- {zone:1454} Orgrimmar · {npc:3293} Rezlak
	["Head north-east to the road toward {zone:1454}. {npc:3293} camps beside it; the stolen sacks lie along the road south of him."] = "Kuzeydoğuya, {zone:1454} yönündeki yola git. {npc:3293} yolun kenarında kamp kurmuş; çalınan çuvallar onun güneyinde, yol boyunca durur.",

	-- Step 68: Drygulch Ravine
	-- {area:370} Drygulch Ravine · {npc:3293} Rezlak · {item:277661} Dull Storm Orb · {area:371} Dustwind Cave · {item:6652} Reagent Pouch
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["Savages and Storm Witches nest in {area:370}, east of {npc:3293}. A Storm Witch drops the {item:277661}. Shamans: the Burning Blade Cultists by {area:371}, at the ravine's south end, drop the {item:6652}."] = "Savage'lar ve Storm Witch'ler {npc:3293}'ın doğusundaki {area:370}'de yuvalanır. Bir Storm Witch {item:277661} düşürür. Shaman'lar: vadinin güney ucunda, {area:371} yakınındaki Burning Blade Cultist'ler {item:6652} düşürür.",

	-- Step 69: Deathskip to Northern Durotar
	["Deathskip to Northern Durotar"] = "Ölerek Kuzey Durotar'a git (deathskip)",
	-- {npc:3118} Dustwind Storm Witch · {npc:6491} Spirit Healer
	["Die to the mobs at 52.0,21.4 ({npc:3118}): a death there sends you to this graveyard. Release your spirit and take the {npc:6491}'s resurrection."] = "52.0,21.4'teki yaratıklara ({npc:3118}) kendini öldürt: orada ölmek seni bu mezarlığa gönderir. Ruhunu serbest bırak ve {npc:6491}'dan diril.",

	-- Step 72: Thunder Ridge: kill these as you meet them
	-- {area:369} Thunder Ridge
	["{area:369}: kill these as you meet them"] = "{area:369}: bunlarla karşılaştıkça öldür",
	-- {area:369} Thunder Ridge · {npc:3293} Rezlak
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["Thunder Lizards and Lightning Hides graze on {area:369}, just west and south-west of {npc:3293}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Thunder Lizard'lar ve Lightning Hide'lar {npc:3293}'ın hemen batısında ve güneybatısında, {area:369}'de otlar.\nDikkat: 12. seviye elit Halikor, {area:369}'de kertenkelelerin arasında dolaşır: çekmeden önce nerede olduğuna bak.",

	-- Step 74: Misha Tor'kren
	-- {area:814} Southfury River · {item:4891} Kron's Amulet
	["Misha's hut stands south of the lizards. The crocolisks along the {area:814} to the west carry {item:4891}."] = "Misha'nın kulübesi kertenkelelerin güneyinde durur. Batıdaki {area:814} boyunca dolaşan crocolisk'ler {item:4891} taşır.",

	-- Step 75: Level 11
	["Level 11"] = "Seviye 11",
	-- {npc:3203} Fizzle Darkstorm
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard
	["Top up here to level 11 before {npc:3203} (12) and his imp: the Thunder Lizards (9-10) graze on the ridge just west of Misha's hut."] = "{npc:3203} (12) ve imp'inden önce burada 11. seviyeye ulaş: Thunder Lizard'lar (9-10) Misha'nın kulübesinin hemen batısındaki sırtta otlar.",
	-- {npc:3130} Thunder Lizard
	["grind on {npc:3130}"] = "{npc:3130} keserek XP topla",

	-- Step 76: Fizzle Darkstorm
	-- {area:369} Thunder Ridge · {npc:3099} Dire Mottled Boar · {item:15908} Taming Rod
	["Fizzle holds the Burning Blade camp on {area:369}, just north of Misha's hut. Hunters: tame a {npc:3099} with the {item:15908} on the way.\nCareful: Burning Blade cultists surround Fizzle, some linked so they aggro in pairs, and they respawn quickly.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Fizzle, Misha'nın kulübesinin hemen kuzeyinde, {area:369}'deki Burning Blade kampını tutar. Hunter'lar: yol üzerinde {item:15908} ile bir {npc:3099} evcilleştir.\nDikkat: Fizzle'ın çevresini Burning Blade tarikatçıları sarar, bazıları bağlantılıdır ve ikişer ikişer saldırır; ayrıca hızla yeniden doğarlar.\nDikkat: 12. seviye elit Halikor, {area:369}'de kertenkelelerin arasında dolaşır: çekmeden önce nerede olduğuna bak.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "{item:15908} ile evcilleştir",

	-- Step 77: Heglan Shadeeye
	-- {npc:275657} Heglan Shadeeye · {area:362} Razor Hill
	["{npc:275657} stands on the shore east of {area:362}. The trident, banner and dagger lie on the beach around him."] = "{npc:275657}, {area:362}'in doğusundaki kıyıda durur. Üç dişli mızrak, sancak ve hançer çevresindeki kumsalda yatıyor.",

	-- Step 79: Paladin trainer
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {area:362} Razor Hill
	["{npc:246344} in {zone:1456}; {area:362} has no paladin trainer"] = "{zone:1456}'taki {npc:246344}; {area:362}'de Paladin eğitmeni yok",

	-- Step 80: Druid trainer
	-- {npc:3034} Sheal Runetotem · {zone:1412} Mulgore · {area:362} Razor Hill
	["{npc:3034} in {zone:1412}; {area:362} has no druid trainer"] = "{zone:1412}'daki {npc:3034}; {area:362}'de Druid eğitmeni yok",

	-- Step 81: Razor Hill
	-- {area:362} Razor Hill · {npc:3139} Gar'Thok · {npc:3142} Orgnil Soulscar
	["Back to {area:362}: {npc:3139}, then {npc:3142}."] = "{area:362}'e geri dön: önce {npc:3139}, sonra {npc:3142}.",
	-- {npc:3169} Tarshaw Jaggedscar · {npc:5810} Uzzek · {area:379} Far Watch Post
	["{npc:3169}, inside: for {npc:5810} at {area:379}, on the way out"] = "{npc:3169}, içeride: çıkış yolunda {area:379}'taki {npc:5810} için",
	-- {npc:3294} Ophek · {npc:5875} Gan'rul Bloodeye · {zone:1454} Orgrimmar
	["{npc:3294}, by the inn: for {npc:5875} in {zone:1454}"] = "{npc:3294}, hanın yanında: {zone:1454}'daki {npc:5875} için",
	-- {npc:3706} Tai'jin · {npc:6018} Ur'kyo · {zone:1454} Orgrimmar
	["{npc:3706}, for {npc:6018} in {zone:1454}: keep it"] = "{npc:3706}, {zone:1454}'daki {npc:6018} için: elinde tut",
	-- {npc:3336} Takrin Pathseeker · {npc:3337} Kargal Battlescar · {area:379} Far Watch Post · {zone:1413} The Barrens
	["{npc:3336}: {npc:3337} stands at {area:379}, on the {zone:1413} guide's road"] = "{npc:3336}: {npc:3337}, {zone:1413} rehberinin yolu üzerindeki {area:379}'ta durur",

	-- Step 82: Spitelash naga
	["Spitelash naga"] = "Spitelash naga'ları",
	-- {area:370} Drygulch Ravine · {npc:275657} Heglan Shadeeye · {npc:3107} Surf Crawler
	-- plural, as words: Spitelash Scouts = {npc:275662} Spitelash Scout
	["North-east to the beach below {area:370}, north of {npc:275657}: Spitelash Scouts and Attendants hold it. Hunters: tame a {npc:3107} on the beach."] = "Kuzeydoğuya, {npc:275657}'ın kuzeyinde, {area:370}'in altındaki kumsala git: orayı Spitelash Scout'lar ve Attendant'lar tutar. Hunter'lar: kumsalda bir {npc:3107} evcilleştir.",

	-- Step 83: Margoz
	-- {quest:828} Margoz · {quest:827} Skull Rock
	["{quest:828} camps on the hill west of the naga beach, south of {quest:827}."] = "{quest:828}, naga kumsalının batısındaki tepede, {quest:827}'un güneyinde kamp kurmuş.",

	-- Step 85: Gan'rul Bloodeye
	-- {zone:1454} Orgrimmar · {area:817} Skull Rock · {npc:5875} Gan'rul Bloodeye · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["{zone:1454}'s main gate is just west of {area:817}. {npc:5875} stands in the {object:172960}, the canyon under the {object:172982}."] = "{zone:1454}'ın ana kapısı {area:817}'un hemen batısında. {npc:5875}, {object:172982}'in altındaki kanyon olan {object:172960}'da durur.",

	-- Step 86: Hanashi
	-- {npc:2704} Hanashi · {object:172958} Valley of Honor
	["While you're here: learn Staves from {npc:2704} ({object:172958}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Buradayken Staves becerisini {npc:2704} adlı eğitmenden öğren ({object:172958}, 10 gümüş); seviye atlarken bir asa, tek elli bir silahtan daha fazla büyü statı taşır.",

	-- Step 87: Valley of Strength
	-- {zone:1454} Orgrimmar · {area:817} Skull Rock · {npc:268701} Thatog · {object:172982} Valley of Strength · {object:173016} Borstan's Firepit
	["{zone:1454}'s main gate is just west of {area:817}. {npc:268701} stands by the bank in the {object:172982}; {object:173016} is a few steps north."] = "{zone:1454}'ın ana kapısı {area:817}'un hemen batısında. {npc:268701}, {object:172982}'deki bankanın yanında durur; {object:173016} birkaç adım kuzeydedir.",

	-- Step 88: The Drag
	-- {npc:3348} Kor'geld · {npc:3347} Yelmak · {npc:11046} Whuut
	["On through the Drag: {npc:3348} and {npc:3347} run the alchemy shop; {npc:11046} is next door."] = "Drag'den devam et: Alchemy dükkânını {npc:3348} ve {npc:3347} işletir; {npc:11046} hemen yandaki dükkânda.",

	-- Step 89: Valley of Honor
	-- {object:172958} Valley of Honor
	["The cattails and speargrass grow along the water in the {object:172958}, east of the Drag."] = "Cattail ve speargrass, Drag'in doğusundaki {object:172958} içinde suyun kenarında yetişir.",

	-- Step 91: Thrall
	-- {object:172957} Valley of Wisdom · {npc:4949} Thrall · {npc:3230} Nazgrel
	["Grommash Hold stands in the {object:172957} at the end of the Drag: {npc:4949} sits on his throne, {npc:3230} stands beside the door."] = "Grommash Hold, Drag'in sonundaki {object:172957}'da durur: {npc:4949} tahtında oturur, {npc:3230} kapının yanında durur.",
	-- {npc:3230} Nazgrel · {quest:831} The Admiral's Orders
	["{npc:3230}, in Grommash Hold: {quest:831}"] = "{npc:3230}, Grommash Hold'da: {quest:831}",

	-- Step 92: Valley of Wisdom
	-- {npc:268684} Thra · {npc:268682} Migi
	-- plural, as words: Smooth Boulders = {item:277952} Smooth Boulder
	["{npc:268684} and {npc:268682} sit behind Grommash Hold; the Smooth Boulders lie around them."] = "{npc:268684} ve {npc:268682} Grommash Hold'un arkasında oturur; Smooth Boulder'lar çevrelerinde durur.",

	-- Step 93: Back to Durotar
	-- {zone:1411} Durotar
	["Back to {zone:1411}"] = "{zone:1411}'a geri dön",

	-- Step 94: Skull Rock's mouth
	-- {area:817} Skull Rock
	["{area:817}'s mouth"] = "{area:817} girişi",

	-- Step 95: Skull Rock
	-- {quest:827} Skull Rock · {item:4871} Searing Collar · {npc:3204} Gazz'uz · {item:4903} Eye of Burning Shadow
	["Burning Blade cultists hold the caves of {quest:827}; any of them drops a {item:4871}. {npc:3204}, a level 14 warlock, stands deep inside and drops the {item:4903}.\nCareful: voidwalkers fight beside the Burning Blade cultists in {quest:827} and {npc:3204} (14) waits at the back with his own: pull one cultist at a time near the entrance for the collars. The {item:4903} is optional: leave {npc:3204} unless you are 13 or have a friend."] = "{quest:827} mağaralarını Burning Blade tarikatçıları tutar; herhangi biri {item:4871} düşürür. 14. seviye bir Warlock olan {npc:3204} en derinde durur ve {item:4903} düşürür.\nDikkat: {quest:827} içinde Burning Blade tarikatçılarının yanında voidwalker'lar savaşır, {npc:3204} (14) da kendi voidwalker'ıyla en arkada bekler: tasmalar için girişin yakınında tarikatçıları tek tek çek. {item:4903} isteğe bağlıdır: 13. seviye değilsen ya da yanında bir arkadaşın yoksa {npc:3204}'a dokunma.",
	-- {item:14544} Lieutenant's Insignia
	["{item:14544}, from the same cultists; below ground"] = "{item:14544}, aynı tarikatçılardan; yerin altında",

	-- Step 96: Tablet of Verga
	-- {object:58595} Burning Blade Stash · {area:817} Skull Rock
	["The {object:58595} stands in {area:817}, among the cultists you just fought."] = "{object:58595}, az önce savaştığın tarikatçıların arasında, {area:817}'ta durur.",

	-- Step 98: Razor Hill
	-- {area:362} Razor Hill · {npc:3171} Thotar · {npc:5810} Uzzek · {area:379} Far Watch Post · {quest:99051} Threat from Below · {npc:3142} Orgnil Soulscar · {zone:1413} The Barrens
	["Back to {area:362}: {npc:3171}'s next beast and {npc:5810}'s road to {area:379} start here. Everyone else hands {quest:99051} to {npc:3142} when the {zone:1413} guide passes {area:362} on its way out."] = "{area:362}'e geri dön: {npc:3171}'ın sonraki hayvanı ve {npc:5810}'in {area:379}'a giden yolu burada başlar. Diğer herkes {quest:99051} görevini, {zone:1413} rehberi çıkışta {area:362}'den geçerken {npc:3142}'a teslim eder.",

	-- Step 99: Razor Hill
	-- {npc:3142} Orgnil Soulscar · {quest:99051} Threat from Below
	["{npc:3142}: {quest:99051}, if not handed in yet"] = "{npc:3142}: {quest:99051}, henüz teslim etmediysen",
	-- {npc:3142} Orgnil Soulscar · {npc:275666} Aggor the Young
	["{npc:3142}: {npc:275666}, an elite sea giant"] = "{npc:3142}: elit bir deniz devi olan {npc:275666}",

	-- Step 100: Aggor the Young
	-- {npc:275666} Aggor the Young · {zone:1411} Durotar
	["{npc:275666}, a young sea giant, walks {zone:1411}'s north coast, north of the naga beach. {npc:275666} is elite: grouping up is advised."] = "Genç bir deniz devi olan {npc:275666}, naga kumsalının kuzeyinde, {zone:1411}'ın kuzey kıyısında dolaşır. {npc:275666} elittir: grup kurman önerilir.",
	-- {npc:3142} Orgnil Soulscar · {area:362} Razor Hill
	["{npc:3142}, back in {area:362}"] = "{npc:3142}, {area:362}'de",

	-- Step 101: Armored Scorpid
	-- {area:362} Razor Hill · {npc:3171} Thotar
	-- plural, as words: Armored Scorpids = {npc:3126} Armored Scorpid
	["Armored Scorpids crawl over the plains west of {area:362}. Tame one, then return to {npc:3171}."] = "Armored Scorpid'ler {area:362}'in batısındaki ovalarda sürünür. Birini evcilleştir, sonra {npc:3171}'ın yanına dön.",
	-- {npc:3171} Thotar · {npc:3352} Ormak Grimshot · {zone:1454} Orgrimmar · {spell:5149} Beast Training
	["{npc:3171}: {npc:3352} in {zone:1454} teaches {spell:5149}"] = "{npc:3171}: {zone:1454}'daki {npc:3352} {spell:5149} öğretir",

	-- Step 102: Far Watch Post
	-- {area:362} Razor Hill · {area:814} Southfury River · {npc:3337} Kargal Battlescar · {npc:5810} Uzzek · {area:379} Far Watch Post · {zone:1411} Durotar · {zone:1454} Orgrimmar
	["West from {area:362} over the {area:814} bridge: {npc:3337} and {npc:5810} stand together at {area:379} above it. From there the road north through {zone:1411} leads to {zone:1454}."] = "{area:362}'den batıya, {area:814} köprüsünden geç: {npc:3337} ve {npc:5810}, köprünün yukarısındaki {area:379}'ta birlikte durur. Oradan {zone:1411} boyunca kuzeye giden yol {zone:1454}'a çıkar.",

	-- Step 103: Thunder lizards on the way north
	["Thunder lizards on the way north"] = "Kuzeye giderken thunder lizard'lar",
	-- {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {item:6486} Singed Scale · {npc:5810} Uzzek · {area:379} Far Watch Post
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["Thunder Lizards and Lightning Hides graze on {area:369}, beside the road north to {zone:1454}; any of them can drop a {item:6486}. {npc:5810} takes it when the next guide passes {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Thunder Lizard'lar ve Lightning Hide'lar, {zone:1454}'a giden kuzey yolunun kenarında, {area:369}'de otlar; herhangi biri {item:6486} düşürebilir. Onu, bir sonraki rehber {area:379}'tan geçerken {npc:5810} alır.\nDikkat: 12. seviye elit Halikor, {area:369}'de kertenkelelerin arasında dolaşır: çekmeden önce nerede olduğuna bak.",

	-- Step 105: Ormak Grimshot
	-- {zone:1454} Orgrimmar · {area:817} Skull Rock · {npc:3352} Ormak Grimshot · {object:172958} Valley of Honor
	["Head to {zone:1454}'s main gate, just west of {area:817}. {npc:3352} stands with the hunter trainers in the {object:172958}."] = "{area:817}'un hemen batısındaki {zone:1454} ana kapısına git. {npc:3352}, {object:172958}'da Hunter eğitmenleriyle birlikte durur.",

	-- Step 106: Hanashi
	-- {npc:2704} Hanashi · {object:172958} Valley of Honor
	["While you're here: learn Staves from {npc:2704} ({object:172958}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken Staves becerisini {npc:2704} adlı eğitmenden öğren ({object:172958}, 10 gümüş); Hunter'ın yakın dövüş silahında asıl önemli olan statlarıdır ve en çok statı iki elli silahlar taşır.",

	-- Step 107: To Orgrimmar
	-- {zone:1454} Orgrimmar
	["To {zone:1454}"] = "{zone:1454}'a",
	-- {zone:1454} Orgrimmar · {area:817} Skull Rock · {area:379} Far Watch Post · {quest:829} Neeru Fireblade · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest · {zone:1413} The Barrens
	["Head to {zone:1454}'s main gate, just west of {area:817} (Warriors: north along the road from {area:379}). The next guide starts in {zone:1454}: {quest:829} takes the cultists' quest, the trainers teach your new ranks, and the zeppelin leaves from the towers outside the gate for {zone:1420} and {zone:1421}. {zone:1413} come after Silverpine."] = "{area:817}'un hemen batısındaki {zone:1454} ana kapısına git (Warrior'lar: {area:379}'tan yoldan kuzeye). Bir sonraki rehber {zone:1454}'da başlar: tarikatçıların görevini {quest:829} alır, eğitmenler yeni rank'lerini öğretir ve zeplin kapının dışındaki kulelerden {zone:1420} ve {zone:1421} bölgelerine kalkar. {zone:1413} Silverpine'dan sonra gelir.",
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{zone:1454}, {object:172982}",

	-- Step 108: The Binding
	-- {npc:5875} Gan'rul Bloodeye · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {item:6535} Tablet of Verga · {item:7464} Glyphs of Summoning · {zone:1454} Orgrimmar
	["{npc:5875} stands in the {object:172960}, the canyon under the {object:172982}. Hand him the {item:6535}, then use the {item:7464} on the summoning circle beside him and defeat the voidwalker to bind it.\nCareful: the voidwalker you summon hits hard and it is the fight Warlocks die to most in {zone:1454}: start at full health and mana, send your imp in, keep Corruption and Immolate on it, and use a healthstone if you have one."] = "{npc:5875}, {object:172982}'in altındaki kanyon olan {object:172960}'da durur. {item:6535}'yı ona ver, sonra yanındaki çağırma çemberinde {item:7464}'ı kullan ve voidwalker'ı bağlamak için onu yen.\nDikkat: çağırdığın voidwalker sert vurur ve Warlock'ların {zone:1454}'da en çok öldüğü savaş budur: tam can ve manayla başla, imp'ini saldırt, üzerinde Corruption ve Immolate'i sürekli tut ve varsa bir healthstone kullan.",
}
