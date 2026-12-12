-- Turkish (trTR): the guide forever/horde/06-hillsbrad-foothills (forever/horde/06-hillsbrad-foothills.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Tarren Mill
	-- {area:272} Tarren Mill
	["{area:272} is the base for this guide, with a return here between each loop. Everyone stands around the town square."] = "{area:272} bu rehberdeki üssün: her turun arasında buraya dönersin. Herkes kasaba meydanının çevresinde durur.",
	-- {item:7768} Empty Red Waterskin · {object:107045} Spring Well
	["Fill the {item:7768} at the {object:107045} beside the inn"] = "{item:7768} eşyasını hanın yanındaki {object:107045} kuyusunda doldur",
	["The WANTED poster by the inn"] = "Hanın yanındaki WANTED ilanı",
	-- {npc:2229} Krusk
	["{npc:2229}, inside"] = "{npc:2229}, içeride",

	-- Step 2: Serge Hinott
	-- {quest:2479} Hinott's Assistance · {npc:2391} Serge Hinott · {area:272} Tarren Mill
	["After returning Mission: Possible But Not Probable to Shenthul, bring {quest:2479} to {npc:2391} in {area:272}. Stay beside him until the brewing objective completes, then hand in the follow-up to learn Poisons. Finish it even if the Zanzil poison has already been removed; removing the debuff alone does not teach the skill."] = "Mission: Possible But Not Probable görevini Shenthul'a teslim ettikten sonra {quest:2479} görevini {area:272} kasabasındaki {npc:2391}'a götür. Demleme hedefi tamamlanana kadar yanında kal, sonra Poisons'ı öğrenmek için devam görevini teslim et. Zanzil zehri zaten kalkmış olsa bile görevi bitir; debuff'ı kaldırmak tek başına beceriyi öğretmez.",
	-- {npc:2391} Serge Hinott
	["{npc:2391}: Poisons"] = "{npc:2391}: Poisons",
	["Poison chain unfinished? Resume your current stage in the Class guide Poisons (Horde); completed quests do not need restarting. Arrange a group for Gallywix, finish the Hinott follow-up, then return to this leveling guide."] = "Zehir zinciri yarım mı kaldı? Poisons (Horde) sınıf rehberinde bulunduğun aşamadan devam et; tamamlanan görevleri yeniden başlatman gerekmez. Gallywix için bir grup ayarla, Hinott devam görevini bitir, sonra bu seviye rehberine dön.",

	-- Step 3: Bears, creepers and lions
	["Bears, creepers and lions"] = "Ayılar, creeper'lar ve aslanlar",
	-- {item:3477} Creeper Ichor
	-- plural, as words: Gray Bears = {npc:2351} Gray Bear · Forest Moss Creepers = {npc:2350} Forest Moss Creeper · Starving Mountain Lions = {npc:2384} Starving Mountain Lion
	["West of Tarren Mill, Gray Bears, Forest Moss Creepers and Starving Mountain Lions roam the hills on the way down to the farms. The creepers drop {item:3477} rarely; you need only one."] = "Tarren Mill'in batısında, çiftliklere inen yolda Gray Bear, Forest Moss Creeper ve Starving Mountain Lion'lar tepelerde dolaşır. Creeper'lar {item:3477} eşyasını nadiren düşürür; yalnızca bir tane gerekir.",

	-- Step 4: Hillsbrad Fields
	-- {area:287} Hillsbrad · {npc:232} Farmer Ray · {npc:2403} Farmer Getz · {npc:2451} Farmer Kalaba
	-- plural, as words: Kirin Tor Guards = {npc:246848} Kirin Tor Guard
	["The farms east of {area:287} town. {npc:232} works the field by the northern farmhouse, {npc:2403} the one further south-east; Farmhands and Farmers are everywhere. {npc:2451} tends the field south of the farms. Careful: Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields."] = "{area:287} kasabasının doğusundaki çiftlikler. {npc:232} kuzeydeki çiftlik evinin yanındaki tarlada, {npc:2403} daha güneydoğudaki tarlada çalışır; Farmhand ve Farmer'lar her yerde. {npc:2451} çiftliklerin güneyindeki tarlayla ilgilenir. Dikkat: Kirin Tor Guard'lar (55) çiftliklerin kuzeyinde, Alterac'a çıkan yolda durur: tarlalardan ayrılma.",

	-- Step 5: Mountain Lion Blood
	["Careful: When one lion is attacked, nearby lions come to its aid, and the Vicious Black Bears sharing those fields can also join the fight."] = "Dikkat: bir aslana saldırıldığında yakındaki aslanlar yardımına gelir; aynı tarlaları paylaşan Vicious Black Bear'lar da savaşa katılabilir.",

	-- Step 6: Tarren Mill
	-- {npc:2216} Apothecary Lydon
	["{npc:2216}, inside"] = "{npc:2216}, içeride",
	-- {npc:2230} Umpi
	["{npc:2230}, next to Lydon; inside"] = "{npc:2230}, Lydon'un yanında; içeride",

	-- Step 7: Durnholde Keep: kill these as you meet them
	-- {area:275} Durnholde Keep
	["{area:275}: kill these as you meet them"] = "{area:275}: karşılaştıkça bunları öldür",
	-- {npc:2238} Tog'thar · {area:275} Durnholde Keep · {npc:2427} Jailor Eston · {item:3467} Dull Iron Key · {npc:2428} Jailor Marlgen · {item:3499} Burnished Gold Key · {area:272} Tarren Mill
	-- was: ["Drull and {npc:2238} are chained inside {area:275}'s courtyard buildings. Their locks need keys: {npc:2427} carries the {item:3467} and {npc:2428} the {item:3499}, both in the keep. Kill them, then open both locks.\nFrom {area:272} go south-east into the hills on the way to {area:275}. Rogues, Watchmen and Shadow Mages hold the camps along the way; the Shadow Mages carry Lydon's Vials of Innocent Blood."] = "Drull ve {npc:2238}, {area:275} kalesinin avlu binalarında zincirlidir. Kilitleri için anahtar gerekir: {npc:2427} {item:3467} eşyasını, {npc:2428} de {item:3499} eşyasını taşır; ikisi de kalededir. Onları öldür, sonra iki kilidi de aç.\n{area:272} kasabasından {area:275} kalesine giderken güneydoğuya, tepelere doğru git. Yol boyunca kampları Rogue, Watchman ve Shadow Mage'ler tutar; Lydon'un Vials of Innocent Blood şişeleri Shadow Mage'lerdedir."
	["Drull and {npc:2238} are chained inside {area:275}'s courtyard buildings. Their locks need keys: {npc:2427} carries the {item:3467} and {npc:2428} the {item:3499}, both in the keep. Kill them, then open both locks.\nFrom {area:272} go south-east into the hills on the way to {area:275}. Rogues and Watchmen hold the camps along the way."] = "",
	-- {npc:2261} Syndicate Watchman
	["{npc:2261} walks around here: look inside the circle on the map"] = "{npc:2261} burada dolaşır: haritadaki dairenin içine bak",
	-- {item:3467} Dull Iron Key · {npc:2427} Jailor Eston
	["{item:3467}, from {npc:2427}"] = "{item:3467}, {npc:2427} düşürür",
	-- {item:3499} Burnished Gold Key · {npc:2428} Jailor Marlgen
	["{item:3499}, from {npc:2428}"] = "{item:3499}, {npc:2428} düşürür",
	-- {npc:2238} Tog'thar
	["{npc:2238}'s ball and chain, beside the jailors"] = "",
	["Drull's ball and chain, on the way back west"] = "",

	-- Step 9: Stanley
	-- {npc:2274} Stanley · {npc:232} Farmer Ray · {area:286} Hillsbrad Fields
	["{npc:2274} is {npc:232}'s dog, at the northern farmhouse in {area:286}."] = "{npc:2274}, {npc:232}'in köpeğidir; {area:286} alanındaki kuzey çiftlik evinde.",

	-- Step 10: Hillsbrad Fields: kill these as you meet them
	-- {area:286} Hillsbrad Fields
	["{area:286}: kill these as you meet them"] = "{area:286}: karşılaştıkça bunları öldür",
	-- {area:287} Hillsbrad · {npc:2335} Magistrate Burnside
	-- plural, as words: Kirin Tor Guards = {npc:246848} Kirin Tor Guard
	-- was: ["The Peasants work the fields south of the farmhouses.\nCareful: A fleeing peasant that reaches the town hall can bring back many adds, including {area:287} footmen; snares, roots or similar effects keep them from escaping. Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields."] = "Peasant'lar çiftlik evlerinin güneyindeki tarlalarda çalışır.\nDikkat: kaçan bir köylü belediye binasına ulaşırsa {area:287} piyadeleri dahil çok sayıda düşman getirebilir; yavaşlatma, kökleme ya da benzeri etkiler kaçmalarını engeller. Kirin Tor Guard'lar (55) çiftliklerin kuzeyinde, Alterac'a çıkan yolda durur: tarlalardan ayrılma."
	["Work the eastern fields north of the road, away from {area:287} town hall where {npc:2335} (30) stands.\nCareful: A fleeing peasant that reaches the town hall can bring back many adds, including {area:287} footmen; snares, roots or similar effects keep them from escaping. Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields."] = "",

	-- Step 11: Tarren Mill
	-- {quest:528} Battle of Hillsbrad
	["Darthalia's next {quest:528}, Samsa's Souvenirs of Death and Lydon's Elixir of Agony are for the next visit, at about 30."] = "Darthalia'nın sonraki {quest:528} görevi, Samsa'nın Souvenirs of Death görevi ve Lydon'un Elixir of Agony görevi yaklaşık 30. seviyedeki bir sonraki ziyaret içindir.",

	-- Step 12: The Sepulcher
	-- {area:272} Tarren Mill · {area:228} The Sepulcher · {npc:2121} Shadow Priest Allister
	["From {area:272} fly to the {area:228}: {npc:2121} stands by the crypt entrance."] = "{area:272} kasabasından {area:228} kasabasına uç: {npc:2121} mezar girişinin yanında durur.",
	-- {area:272} Tarren Mill
	["{area:272} flight master"] = "{area:272} uçuş ustası",

	-- Step 14: Shadow Priest Allister
	-- {npc:2121} Shadow Priest Allister · {area:233} Ambermill
	["{npc:2121}: {area:233}'s pendants"] = "{npc:2121}: {area:233} kasabasının kolyeleri",

	-- Step 16: Hadrec and Dalar Dawnweaver
	-- {npc:1938} Dalar Dawnweaver
	["Hadrec and {npc:1938}"] = "Hadrec ve {npc:1938}",
	-- {area:236} Shadowfang Keep · {npc:1952} High Executor Hadrec · {npc:1938} Dalar Dawnweaver
	["For your {area:236} run: {npc:1952} stands below ground in the crypt, {npc:1938} just north of Allister."] = "{area:236} zindanı için: {npc:1952} mezarın içinde yer altında, {npc:1938} Allister'ın hemen kuzeyinde durur.",
	-- {npc:1952} High Executor Hadrec
	["{npc:1952}, below ground"] = "{npc:1952}, yer altında",

	-- Step 17: Shadowfang Keep
	-- {area:236} Shadowfang Keep · {area:228} The Sepulcher · {area:204} Pyrewood Village · {npc:4444} Deathstalker Vincent · {quest:1098} Deathstalkers in Shadowfang · {npc:3886} Razorclaw the Butcher · {npc:3887} Baron Silverlaine · {npc:4278} Commander Springvale · {npc:4279} Odo the Blindwatcher · {npc:4274} Fenrus the Devourer · {npc:3927} Wolf Master Nandos · {npc:4275} Archmage Arugal · {npc:1938} Dalar Dawnweaver
	["{area:236} is a dungeon for a group of five, about levels 20 to 30, and a full run takes about an hour. Follow the road south from the {area:228}: the keep stands on the hill above {area:204}, its gate at the top of the path.\nInside: Rethilgore first; the Deathstalker freed from the cells after him opens the courtyard door, and {npc:4444} lies just inside the courtyard, to the right: hand {quest:1098} in to him there. Then {npc:3886}, {npc:3887}, {npc:4278}, {npc:4279}, {npc:4274} and {npc:3927}; {npc:4275} at the top drops his head for {npc:1938}."] = "{area:236}, beş kişilik bir grup için, yaklaşık 20-30. seviyelere yönelik bir zindandır; tam bir tur yaklaşık bir saat sürer. {area:228} kasabasından yolu güneye takip et: kale {area:204} köyünün üstündeki tepede, kapısı patikanın en üstündedir.\nİçeride: önce Rethilgore; ondan sonra hücrelerden kurtarılan Deathstalker avlu kapısını açar ve {npc:4444} avlunun hemen içinde, sağda yatar: {quest:1098} görevini orada ona teslim et. Sonra {npc:3886}, {npc:3887}, {npc:4278}, {npc:4279}, {npc:4274} ve {npc:3927}; en tepedeki {npc:4275}, {npc:1938} için kafasını düşürür.",
	-- {quest:1014} Arugal Must Die · {item:5442} Head of Arugal
	["{quest:1014}: the {item:5442}"] = "{quest:1014}: {item:5442}",

	-- Step 18: Dalar Dawnweaver
	-- {area:228} The Sepulcher · {npc:1938} Dalar Dawnweaver
	["Back north up the road to the {area:228}: {npc:1938} stands just north of Allister."] = "Yoldan kuzeye, {area:228} kasabasına dön: {npc:1938} Allister'ın hemen kuzeyinde durur.",

	-- Step 19: Fly to the Undercity
	-- {area:1497} Undercity
	["Fly to the {area:1497}"] = "{area:1497}'ye uç",
	-- {npc:2226} Karos Razok · {area:1497} Undercity
	["Fly on from {npc:2226}, the bat handler just east of the crypt, to the {area:1497}."] = "Mezarın hemen doğusundaki yarasa bakıcısı {npc:2226} ile {area:1497}'ye uç.",

	-- Step 20: Aelthalyste
	-- {npc:4606} Aelthalyste · {object:36070} War Quarter
	["{npc:4606} stands in the {object:36070}."] = "{npc:4606}, {object:36070} içinde durur.",

	-- Step 21: The Undercity
	-- {zone:1458} Undercity
	["Train and restock in the {zone:1458} before the zeppelin."] = "Zeplinden önce {zone:1458}'de eğitim al ve ikmal yap.",

	-- Step 22: Master Apothecary Faranell
	-- {item:280438} Abominable Head · {area:153} Ruins of Lordaeron
	["The {item:280438} from the {area:153}: Faranell takes it here."] = "{area:153} zindanından getirdiğin {item:280438}: Faranell onu burada alır.",
	-- {npc:2055} Master Apothecary Faranell
	["{npc:2055}, in the Apothecarium"] = "{npc:2055}, Apothecarium'da",

	-- Step 23: Morbin Lightbane
	-- {area:153} Ruins of Lordaeron · {npc:266484} Morbin Lightbane · {object:36126} Royal Quarter
	["Your {area:153} limbs: {npc:266484} stands in the {object:36126}, just past the Apothecarium."] = "{area:153} zindanından getirdiğin uzuvlar: {npc:266484}, Apothecarium'un hemen ilerisinde, {object:36126} içinde durur.",

	-- Step 24: Oran Snakewrithe
	-- {quest:95204} Crest of Lordaeron · {area:153} Ruins of Lordaeron · {npc:7825} Oran Snakewrithe
	["The {quest:95204} from your {area:153} run: {npc:7825} takes it."] = "{area:153} zindanından getirdiğin {quest:95204}: {npc:7825} onu teslim alır.",

	-- Step 25: Archibald
	-- {spell:202} Two-Handed Swords · {npc:11870} Archibald · {object:36070} War Quarter
	["While you're here: learn {spell:202} from {npc:11870} ({object:36070}, 10 silver); two-handers level a Warrior fastest."] = "Buradayken {spell:202} becerisini {npc:11870} adlı eğitmenden öğren ({object:36070}, 10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 26: Archibald
	-- {npc:11870} Archibald · {object:36070} War Quarter
	["While you're here: learn Polearms from {npc:11870} ({object:36070}, 1 gold); two-handers level a Warrior fastest."] = "Buradayken Polearms becerisini {npc:11870} adlı eğitmenden öğren ({object:36070}, 1 altın); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 27: Archibald
	-- {spell:202} Two-Handed Swords · {npc:11870} Archibald · {object:36070} War Quarter
	["While you're here: learn {spell:202} from {npc:11870} ({object:36070}, 10 silver); two-handers level a Paladin fastest."] = "Buradayken {spell:202} becerisini {npc:11870} adlı eğitmenden öğren ({object:36070}, 10 gümüş); Paladin en hızlı iki elli silahla seviye atlar.",

	-- Step 28: Archibald
	-- {npc:11870} Archibald · {object:36070} War Quarter
	["While you're here: learn Polearms from {npc:11870} ({object:36070}, 1 gold); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken Polearms becerisini {npc:11870} adlı eğitmenden öğren ({object:36070}, 1 altın); Hunter'ın yakın dövüş silahında asıl önemli olan statlarıdır ve en çok statı iki elli silahlar taşır.",

	-- Step 29: Archibald
	-- {npc:11870} Archibald · {object:36070} War Quarter
	["While you're here: learn Swords from {npc:11870} ({object:36070}, 10 silver); a sword in the main hand levels a Rogue steadily."] = "Buradayken Swords becerisini {npc:11870} adlı eğitmenden öğren ({object:36070}, 10 gümüş); ana elde bir kılıçla Rogue istikrarlı şekilde seviye atlar.",

	-- Step 30: Trial of the Sea Lion
	-- {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven
	["{npc:11802} is upstairs in his building in {area:2361}, and the arrow cannot tell the floors apart."] = "{npc:11802}, {area:2361} içindeki binasının üst katındadır; ok katları ayırt edemez.",
	-- {item:15885} Pendant of the Sea Lion · {area:2362} Shrine of Remulos
	["{item:15885}: use a half at the {area:2362}"] = "{item:15885}: {area:2362} tapınağında yarım kolyelerden birini kullan",

	-- Step 31: Aquatic Form
	-- {quest:31} Aquatic Form · {npc:11802} Dendrite Starblaze · {npc:11798} Bunthen Plainswind · {area:2361} Nighthaven · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["Take {quest:31} from {npc:11802}, who stands upstairs in his building. Then {npc:11798} in {area:2361} flies druids to {area:1638}: {npc:3033} is on {area:1639}."] = "{quest:31} görevini binasının üst katında duran {npc:11802}'den al. Sonra {area:2361}'daki {npc:11798} Druid'leri {area:1638}'a uçurur: {npc:3033} {area:1639} üzerinde.",
	-- {npc:11798} Bunthen Plainswind · {area:2361} Nighthaven
	["{npc:11798} in {area:2361} flies druids there"] = "{area:2361}'daki {npc:11798} Druid'leri oraya uçurur",

	-- Step 32: The Elder Crone
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {npc:3033} Turak Runetotem · {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:4046} stands on {area:1639} near {npc:3033}; {npc:3419} waits in the {area:2197} under {area:1640}."] = "",
	-- {quest:1065} Journey to Tarren Mill
	["{quest:1065}, handed in on 30-40/01-hillsbrad-foothills"] = "",

	-- Step 34: Back to the Crossroads
	["Back to the Crossroads"] = "Crossroads'a dönüş",
	-- {npc:3033} Turak Runetotem · {npc:3024} Tah Winterhoof · {npc:4721} Zangen Stonehoof
	-- was: ["Train with {npc:3033}. {npc:3419}, in the {area:2197} under {area:1640}, takes Lydon's toxin if you carry it. Before you fly on, {npc:3024} and {npc:4721}, a short walk east of the wind rider master, give two quests worked on the next guides' walks; then fly on to the Crossroads, where the next guide starts."] = "{npc:3033} ile eğitim al. {area:1640} altındaki {area:2197} içinde bulunan {npc:3419}, üzerindeyse Lydon'un toksinini alır. Uçmadan önce wind rider ustasının kısa bir yürüyüş doğusundaki {npc:3024} ve {npc:4721}, sonraki rehberlerin yürüyüşlerinde yapılan iki görev verir; sonra sonraki rehberin başladığı Crossroads'a uç."
	["Train with {npc:3033}. Before you fly on, {npc:3024} and {npc:4721}, a short walk east of the wind rider master, give two quests worked on the next guides' walks; then fly on to the Crossroads, where the next guide starts."] = "",
	-- {npc:3024} Tah Winterhoof · {quest:97538} Pigments for Paints · {area:464} Mirkfallon Lake
	["{npc:3024}: {quest:97538}, the Mirkweed in {area:464} by Sun Rock"] = "{npc:3024}: {quest:97538}, Sun Rock yakınındaki {area:464} gölünde yetişen Mirkweed",
	-- {npc:4721} Zangen Stonehoof · {quest:1195} The Sacred Flame · {zone:1440} Ashenvale
	-- plural, as words: Laughing Sisters = {npc:4054} Laughing Sister
	["{npc:4721}: {quest:1195}, the phial from {zone:1440}'s Laughing Sisters"] = "{npc:4721}: {quest:1195}, {zone:1440} bölgesindeki Laughing Sister'lardan çıkan şişe",

	-- Step 35: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "{zone:1454} zeplini",

	-- Step 36: Orgrimmar
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 37: Orgrimmar
	["Train before you fly on: the next guide flies from here."] = "Uçmadan önce eğitim al: sonraki rehber buradan uçar.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Drull and {npc:2238} are chained inside {area:275}'s courtyard buildings. Their locks need keys: {npc:2427} carries the {item:3467} and {npc:2428} the {item:3499}, both in the keep. Kill them, then open both locks.\nFrom {area:272} go south-east into the hills on the way to {area:275}. Rogues, Watchmen and Shadow Mages hold the camps along the way; the Shadow Mages carry Lydon's Vials of Innocent Blood."] = "Drull ve {npc:2238}, {area:275} kalesinin avlu binalarında zincirlidir. Kilitleri için anahtar gerekir: {npc:2427} {item:3467} eşyasını, {npc:2428} de {item:3499} eşyasını taşır; ikisi de kalededir. Onları öldür, sonra iki kilidi de aç.\n{area:272} kasabasından {area:275} kalesine giderken güneydoğuya, tepelere doğru git. Yol boyunca kampları Rogue, Watchman ve Shadow Mage'ler tutar; Lydon'un Vials of Innocent Blood şişeleri Shadow Mage'lerdedir.",
	-- ["Drull's ball and chain"] = "Drull'un gülle ve zinciri",
	-- ["The Peasants work the fields south of the farmhouses.\nCareful: A fleeing peasant that reaches the town hall can bring back many adds, including {area:287} footmen; snares, roots or similar effects keep them from escaping. Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields."] = "Peasant'lar çiftlik evlerinin güneyindeki tarlalarda çalışır.\nDikkat: kaçan bir köylü belediye binasına ulaşırsa {area:287} piyadeleri dahil çok sayıda düşman getirebilir; yavaşlatma, kökleme ya da benzeri etkiler kaçmalarını engeller. Kirin Tor Guard'lar (55) çiftliklerin kuzeyinde, Alterac'a çıkan yolda durur: tarlalardan ayrılma.",
	-- ["Train with {npc:3033}. {npc:3419}, in the {area:2197} under {area:1640}, takes Lydon's toxin if you carry it. Before you fly on, {npc:3024} and {npc:4721}, a short walk east of the wind rider master, give two quests worked on the next guides' walks; then fly on to the Crossroads, where the next guide starts."] = "{npc:3033} ile eğitim al. {area:1640} altındaki {area:2197} içinde bulunan {npc:3419}, üzerindeyse Lydon'un toksinini alır. Uçmadan önce wind rider ustasının kısa bir yürüyüş doğusundaki {npc:3024} ve {npc:4721}, sonraki rehberlerin yürüyüşlerinde yapılan iki görev verir; sonra sonraki rehberin başladığı Crossroads'a uç.",
	-- ["{item:5620}, from the Syndicate Shadow Mages"] = "{item:5620}, Syndicate Shadow Mage'lerden",
	-- ["{npc:2216}: Zamah's note"] = "{npc:2216}: Zamah'ın notu",
	-- ["{npc:2216}: his toxin is for {npc:3419}, on the {zone:1413} & Stonetalon guide's {zone:1456} stop"] = "{npc:2216}: toksini {zone:1413} & Stonetalon rehberinin {zone:1456} durağında {npc:3419} için",
	-- ["{npc:2216}: the vials come from the Syndicate Shadow Mages on the way to Durnholde"] = "{npc:2216}: şişeler Durnholde yolundaki Syndicate Shadow Mage'lerden çıkar",
	-- ["{npc:2238}'s ball and chain"] = "{npc:2238}'ın gülle ve zinciri",
	-- ["{npc:3419}: the {item:5638}, for {area:461} in the next guide"] = "{npc:3419}: {item:5638}, sonraki rehberde {area:461} için",
}
