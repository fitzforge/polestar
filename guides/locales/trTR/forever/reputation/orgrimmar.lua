-- Turkish (trTR): the guide forever/reputation/orgrimmar (forever/reputation/orgrimmar.guide).
-- Laid out as `forge i18n guides sync trTR` writes it, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in English (there is no Turkish client; it is listed above the line). Turkish suffixes after a
-- name follow its English pronunciation, after an apostrophe: {npc:234}'a, {zone:1429}'dan.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Orgrimmar Reputation"] = "Orgrimmar itibarı",
	-- {zone:1411} Durotar · {zone:1448} Felwood · {zone:1447} Azshara · {item:14047} Runecloth
	["{zone:1411} and Crossroads quests while you level, {zone:1448} and {zone:1447} quests from 55, then {item:14047} to Exalted."] = "Seviye atlarken {zone:1411} ve Crossroads görevleri, 55'ten itibaren {zone:1448} ve {zone:1447} görevleri, sonra Exalted'a kadar {item:14047}.",
	-- {faction:76} Orgrimmar
	["Exalted with {faction:76}"] = "{faction:76} ile Exalted",

	-- Step 1: Orgrimmar: how it works
	-- {faction:76} Orgrimmar
	["{faction:76}: how it works"] = "{faction:76}: nasıl işler",
	-- {faction:76} Orgrimmar · {npc:14726} Rashona Straglash · {quest:7832} Additional Runecloth · {item:14047} Runecloth · {zone:1456} Thunder Bluff · {zone:1458} Undercity · {zone:1411} Durotar · {npc:4949} Thrall · {quest:5726} Hidden Enemies
	["{faction:76} reputation comes from quests and cloth. {npc:14726}, the cloth quartermaster, stands in the Drag beside the cloth and leather armor shop. She takes four one-time donations of 60 cloth (150 each) and then {quest:7832}, 20 {item:14047} for 50, as often as you like. Every point you earn with {faction:76} also gives a quarter as much to {zone:1456}, the {zone:1458} and the Darkspear Trolls. While you level, do {faction:76}'s quests within 5 levels of them: {zone:1411} at 5 to 12, the Crossroads at 12 to 20, {npc:4949}'s {quest:5726} at 12 to 16. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored Orgrimmar's merchants sell to you for 10% less (the Classic rule), the wolf vendor included; at Exalted other races can buy the wolves: 20 gold for a level 40 wolf, 200 gold for a swift wolf at level 60, once you have mount training. {faction:76} has no tabard or other reward."] = "{faction:76} itibarı görevlerden ve kumaştan gelir. Kumaş levazımcısı {npc:14726}, Drag'de kumaş ve deri zırh dükkânının yanında duruyor. Dört kez tek seferlik 60 kumaş bağışı alır (her biri 150), ardından {quest:7832}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. {faction:76} ile kazandığın her puan {zone:1456}, {zone:1458} ve Darkspear Trolls itibarına da dörtte biri kadar ekler. Seviye atlarken {faction:76} görevlerini, görevle aranızda en fazla 5 seviye fark varken yap: {zone:1411} 5-12, Crossroads 12-20, {npc:4949}'ın {quest:5726} görevi 12-16. Diplomat adlı Legacy perk'i %10'a kadar ek itibar sağlar. Ödüller: Honored'da Orgrimmar satıcıları sana %10 daha ucuza satar (Classic kuralı), kurt satıcısı da dahil; Exalted'da diğer ırklar da kurt satın alabilir: binek eğitimin varsa 40. seviyede bir kurt için 20 altın, 60. seviyede hızlı kurt için 200 altın. {faction:76}'ın tabard'ı ya da başka bir ödülü yok.",
	["her donations are handed in from her window and never enter the log"] = "bağışları onun penceresinden teslim edilir ve görev günlüğüne hiç girmez",

	-- Step 2: Valley of Trials (optional hub)
	-- {area:363} Valley of Trials
	["{area:363} (optional hub)"] = "{area:363} (isteğe bağlı merkez)",
	-- {area:363} Valley of Trials · {faction:76} Orgrimmar · {npc:3143} Gornek · {npc:10176} Kaltunk
	["Forever pays these old quests in full at any level. The {area:363} is the best of them: about 1,400 {faction:76} and 1,400 Darkspear reputation in 25 minutes. {npc:3143} waits in the Den, the big hut; {npc:10176} stands outside it."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:363} bunların en iyisi: 25 dakikada yaklaşık 1.400 {faction:76} ve 1.400 Darkspear itibarı. {npc:3143}, büyük kulübe olan Den'de bekliyor; {npc:10176} kulübenin dışında duruyor.",
	-- {npc:3144} Eitrigg · {faction:76} Orgrimmar · {quest:787} The New Horde
	["{npc:3144}, in {faction:76}: {quest:787}, +50"] = "{npc:3144}, {faction:76}'da: {quest:787}, +50",
	-- {npc:5765} Ruzan · {quest:792} Vile Familiars
	["{npc:5765}: {quest:792}, warlocks only"] = "{npc:5765}: {quest:792}, yalnızca Warlock'lar için",

	-- Step 3: Boars, weapons and peons
	["Boars, weapons and peons"] = "Domuzlar, silahlar ve peon'lar",
	["The training weapons lie on the ground in the Den and among the boars to the north."] = "Eğitim silahları Den'de ve kuzeydeki domuzların arasında yerde duruyor.",
	-- {npc:10556} Lazy Peon · {item:16114} Foreman's Blackjack
	["{npc:10556}: hit it with the {item:16114}"] = "{npc:10556}: {item:16114} ile vur",
	-- {npc:10556} Lazy Peon
	["Wake {npc:10556}"] = "{npc:10556}'u uyandır",

	-- Step 4: The Den: hand in
	-- {area:364} The Den
	["{area:364}: hand in"] = "{area:364}: teslim et",

	-- Step 5: North of the Den
	["North of the Den"] = "Den'in kuzeyi",
	-- {npc:3287} Hana'zua · {quest:790} Sarkoth · {quest:792} Vile Familiars · {area:365} Burning Blade Coven · {quest:6394} Thazz'ril's Pick
	["The cactus apples grow beside the cacti north of the Den. {npc:3287} lies wounded by the rocks to the north; {quest:790}, his big scorpid, roams close by. {quest:792} swarm at the mouth of the {area:365}; {quest:6394} lies inside: take the middle tunnel where it splits three ways."] = "Kaktüs elmaları Den'in kuzeyindeki kaktüslerin yanında yetişiyor. {npc:3287} kuzeydeki kayaların yanında yaralı yatıyor; büyük scorpid'i {quest:790} yakınlarda dolaşıyor. {quest:792}, {area:365} mağarasının ağzında kaynaşıyor; {quest:6394} içeride: tünel üçe ayrıldığında ortadakine gir.",
	-- {quest:6394} Thazz'ril's Pick
	["{quest:6394}, in the cave"] = "{quest:6394}, mağarada",

	-- Step 6: The Den: hand in again
	-- {area:364} The Den
	["{area:364}: hand in again"] = "{area:364}: yine teslim et",

	-- Step 7: Burning Blade Coven
	-- {npc:3183} Yarrog Baneshadow
	["Go back into the cave and keep to the right-hand wall all the way, over a small stream, to {npc:3183} on a ledge above a pool."] = "Mağaraya geri gir ve küçük bir dereyi geçerek sonuna kadar sağdaki duvarı takip et; {npc:3183} bir havuzun üstündeki çıkıntıda.",
	-- {quest:794} Burning Blade Medallion · {npc:3183} Yarrog Baneshadow
	["{quest:794}, from {npc:3183}"] = "{quest:794}, {npc:3183}'dan",
	-- {npc:3145} Zureetha Fargaze
	["{npc:3145}, in the Den"] = "{npc:3145}, Den'de",
	-- {quest:805} Report to Sen'jin Village · {quest:97225} Forgotten Loa Idols
	["{quest:805}, +50: {quest:97225} waits on it"] = "{quest:805}, +50: {quest:97225} görevi buna bağlı",

	-- Step 9: Sen'jin Village (optional hub)
	-- {area:367} Sen'jin Village
	["{area:367} (optional hub)"] = "{area:367} (isteğe bağlı merkez)",
	-- {area:367} Sen'jin Village · {area:368} Echo Isles · {faction:76} Orgrimmar · {npc:3188} Master Gadrin · {npc:3304} Master Vornal · {npc:3194} Vel'rin Fang · {npc:7953} Xar'Ti
	["Forever pays these old quests in full at any level. {area:367} and the {area:368}: about 700 {faction:76} and 650 Darkspear reputation in 25 minutes. {npc:3188} and {npc:3304} stand by the huts, {npc:3194} near the water, {npc:7953} south of the village."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:367} ve {area:368}: 25 dakikada yaklaşık 700 {faction:76} ve 650 Darkspear itibarı. {npc:3188} ve {npc:3304} kulübelerin yanında, {npc:3194} suyun yakınında, {npc:7953} köyün güneyinde duruyor.",
	-- {quest:97225} Forgotten Loa Idols · {quest:805} Report to Sen'jin Village
	["{quest:97225}, +100: needs {quest:805} from the Den"] = "{quest:97225}, +100: Den'den {quest:805} görevi gerekir",

	-- Step 10: The Echo Isles
	-- {area:368} Echo Isles
	["The {area:368}"] = "{area:368}",
	-- {area:368} Echo Isles · {quest:826} Zalazane
	-- plural, as words: Durotar Tigers = {npc:3121} Durotar Tiger
	["Swim to the largest of the {area:368}, south-east of the village. {quest:826}, the idols and the skulls at the circle of power are all there; the Durotar Tigers prowl the smaller islands."] = "Köyün güneydoğusundaki {area:368} adalarının en büyüğüne yüz. {quest:826}, idoller ve güç dairesindeki kafatasları hep orada; Durotar Tigers küçük adalarda dolaşıyor.",
	-- {quest:808} Minshina's Skull · {object:3237} Imprisoned Darkspear
	["{quest:808}: click an {object:3237} skull"] = "{quest:808}: bir {object:3237} kafatasına tıkla",

	-- Step 11: The coast and the road
	["The coast and the road"] = "Kıyı ve yol",
	-- {quest:97223} Bloodtalon Matriarch · {area:362} Razor Hill
	["Makrura and surf crawlers walk the beaches east and south of Sen'jin. The {quest:97223} is east of the village. The Ridgeshade spiders are along the road south of {area:362} and north-east of the Den."] = "Makrura ve surf crawler'lar Sen'jin'in doğusundaki ve güneyindeki kumsallarda dolaşıyor. {quest:97223} köyün doğusunda. Ridgeshade örümcekleri {area:362}'in güneyindeki yol boyunca ve Den'in kuzeydoğusunda.",

	-- Step 12: Sen'jin Village: hand in
	-- {area:367} Sen'jin Village
	["{area:367}: hand in"] = "{area:367}: teslim et",

	-- Step 13: Thrall: Hidden Enemies (optional hub)
	-- {npc:4949} Thrall · {quest:5726} Hidden Enemies
	["{npc:4949}: {quest:5726} (optional hub)"] = "{npc:4949}: {quest:5726} (isteğe bağlı merkez)",
	-- {quest:5726} Hidden Enemies · {faction:76} Orgrimmar · {area:2437} Ragefire Chasm
	["Forever pays these old quests in full at any level. {quest:5726}: 400 {faction:76} reputation in 20 minutes, with a run through {area:2437} that a level 60 clears alone."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {quest:5726}: 20 dakikada 400 {faction:76} itibarı; içinde 60. seviyedeki birinin tek başına temizleyebileceği bir {area:2437} turu da var.",

	-- Step 14: Skull Rock: the Lieutenant's Insignia
	-- {quest:827} Skull Rock · {item:14544} Lieutenant's Insignia
	["{quest:827}: the {item:14544}"] = "{quest:827}: {item:14544}",
	-- {quest:827} Skull Rock · {faction:76} Orgrimmar
	-- plural, as words: Burning Blade Fanatics = {npc:3197} Burning Blade Fanatic
	["{quest:827} is the cave just east of {faction:76}. Burning Blade Fanatics and Apprentices inside drop the insignia about one kill in five."] = "{quest:827}, {faction:76}'ın hemen doğusundaki mağara. İçerideki Burning Blade Fanatics ve Apprentices nişanı yaklaşık beş öldürmede bir düşürür.",

	-- Step 15: Orgrimmar: Thrall and Neeru Fireblade
	-- {faction:76} Orgrimmar · {npc:4949} Thrall · {npc:3216} Neeru Fireblade
	["{faction:76}: {npc:4949} and {npc:3216}"] = "{faction:76}: {npc:4949} ve {npc:3216}",
	-- {npc:3216} Neeru Fireblade · {object:172960} Cleft of Shadow
	["{npc:3216} is in the {object:172960}, and his whole story counts once he is told he may speak openly."] = "{npc:3216} {object:172960}'da; ona açıkça konuşabileceği söylenince bütün hikâyesi sayılır.",
	-- {npc:3216} Neeru Fireblade
	["{npc:3216}: hear him out"] = "{npc:3216}: sonuna kadar dinle",

	-- Step 16: Ragefire Chasm
	-- {area:2437} Ragefire Chasm · {object:172960} Cleft of Shadow · {npc:11518} Jergosh the Invoker · {npc:11519} Bazzalan
	["{area:2437} opens off the {object:172960}. {npc:11518} and {npc:11519} wait at the far end."] = "{area:2437}'ın girişi {object:172960}'da. {npc:11518} ve {npc:11519} en dipte bekliyor.",
	-- {npc:11518} Jergosh the Invoker · {npc:11519} Bazzalan
	["{npc:11518} and {npc:11519}"] = "{npc:11518} ve {npc:11519}",

	-- Step 17: Orgrimmar: Hidden Enemies done
	-- {faction:76} Orgrimmar · {quest:5728} Hidden Enemies
	["{faction:76}: {quest:5728} done"] = "{faction:76}: {quest:5728} tamamlandı",

	-- Step 18: Razor Hill: Sen'jin hand-ins
	-- {area:362} Razor Hill
	["{area:362}: Sen'jin hand-ins"] = "{area:362}: Sen'jin teslimleri",

	-- Step 19: Razor Hill (optional hub)
	-- {area:362} Razor Hill
	["{area:362} (optional hub)"] = "{area:362} (isteğe bağlı merkez)",
	-- {area:362} Razor Hill · {zone:1411} Durotar · {faction:76} Orgrimmar · {npc:3142} Orgnil Soulscar · {npc:3139} Gar'Thok · {npc:3191} Cook Torka · {npc:3147} Furl Scornbrow · {npc:266940} Turroc
	["Forever pays these old quests in full at any level. {area:362} and north {zone:1411}: about 1,800 {faction:76} and 1,650 Darkspear reputation in 80 minutes. {npc:3142} and {npc:3139} stand in the middle of the town, {npc:3191} by the barracks, {npc:3147} and {npc:266940} at the edges."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:362} ve kuzey {zone:1411}: 80 dakikada yaklaşık 1.800 {faction:76} ve 1.650 Darkspear itibarı. {npc:3142} ve {npc:3139} kasabanın ortasında, {npc:3191} kışlanın yanında, {npc:3147} ve {npc:266940} kenarlarda duruyor.",
	-- {quest:806} Dark Storms · {quest:823} Report to Orgnil
	["{quest:806}, +100: needs {quest:823} from Sen'jin"] = "{quest:806}, +100: Sen'jin'den {quest:823} görevi gerekir",

	-- Step 20: Tiragarde Keep
	-- {area:362} Razor Hill · {npc:3192} Lieutenant Benedict · {object:3239} Benedict's Chest · {item:4881} Aged Envelope · {quest:830} The Admiral's Orders · {item:4870} Canvas Scraps · {item:275713} Raider's Bow
	["The keep is south of {area:362} on the coast. {npc:3192} is in the keep's only building; his key opens {object:3239} on the roof, and the {item:4881} inside starts {quest:830}. The sailors and marines drop the {item:4870}; the {item:275713}, Battleaxe and Shield lie outside the keep."] = "Kale, {area:362}'in güneyinde, kıyıda. {npc:3192} kalenin tek binasında; anahtarı çatıdaki {object:3239}'i açar, içindeki {item:4881} de {quest:830} görevini başlatır. Denizciler ve deniz piyadeleri {item:4870} düşürür; {item:275713}, Battleaxe ve Shield kalenin dışında duruyor.",

	-- Step 21: Razormane Grounds and the Echo Isles
	-- {area:816} Razormane Grounds · {area:368} Echo Isles
	["{area:816} and the {area:368}"] = "{area:816} ve {area:368}",
	-- {area:362} Razor Hill · {area:368} Echo Isles · {object:3240} Taillasher Eggs
	["The Razormane camps are south-west and west of {area:362}; the Prickly Pear cacti grow among them. Then head to the {area:368} for the {object:3240}: each nest gives an egg every time."] = "Razormane kampları {area:362}'in güneybatısında ve batısında; Prickly Pear kaktüsleri aralarında yetişiyor. Sonra {object:3240} için {area:368}'a git: her yuva her seferinde bir yumurta verir.",

	-- Step 22: Razor Hill: hand in
	-- {area:362} Razor Hill
	["{area:362}: hand in"] = "{area:362}: teslim et",
	-- {quest:830} The Admiral's Orders · {npc:3230} Nazgrel · {faction:76} Orgrimmar
	["{quest:830}, +100: to {npc:3230} in {faction:76}"] = "{quest:830}, +100: {faction:76}'daki {npc:3230}'e",

	-- Step 23: The wreck
	["The wreck"] = "Batık gemi",
	-- {area:372} Tiragarde Keep
	["The wrecked ship lies in the shallows east of {area:372}. Open the Gnomish Toolboxes."] = "Batık gemi, {area:372}'in doğusundaki sığ sularda yatıyor. Gnomish Toolbox'ları aç.",
	-- {npc:3139} Gar'Thok · {area:362} Razor Hill
	["back at {npc:3139} in {area:362}"] = "{area:362}'de yeniden {npc:3139}'un yanında",

	-- Step 24: North Durotar
	-- {zone:1411} Durotar
	["North {zone:1411}"] = "Kuzey {zone:1411}",
	-- {npc:3293} Rezlak · {area:362} Razor Hill · {npc:3193} Misha Tor'kren
	["{npc:3293} stands on the road north of {area:362}, {npc:3193} at her farm west of it."] = "{npc:3293} {area:362}'in kuzeyindeki yolda, {npc:3193} da onun batısındaki çiftliğinde duruyor.",

	-- Step 25: Thunder Ridge and Razorwind Canyon
	-- {area:369} Thunder Ridge · {area:410} Razorwind Canyon
	["{area:369} and {area:410}"] = "{area:369} ve {area:410}",
	-- {npc:3203} Fizzle Darkstorm · {area:369} Thunder Ridge · {faction:76} Orgrimmar · {area:410} Razorwind Canyon · {area:362} Razor Hill · {item:4891} Kron's Amulet
	["{npc:3203} keeps a Burning Blade camp in {area:369}, south of {faction:76}, among the thunder lizards. The supply sacks lie in {area:410}, north of {area:362}. {item:4891} drops from the crocolisks along the river to the west, about one in ten."] = "{npc:3203}, {faction:76}'ın güneyindeki {area:369}'de, thunder lizard'ların arasında bir Burning Blade kampı tutuyor. Erzak çuvalları {area:362}'in kuzeyindeki {area:410}'da duruyor. {item:4891}, batıdaki nehir boyunca crocolisk'lerden düşer, yaklaşık on öldürmede bir.",

	-- Step 26: Rezlak and Misha
	-- {npc:3293} Rezlak
	["{npc:3293} and Misha"] = "{npc:3293} ve Misha",
	-- {npc:3118} Dustwind Storm Witch · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {npc:3293} Rezlak · {quest:97282} Stormy Potential
	["A {npc:3118} may drop a {item:277661}: use it to start {quest:97281}. Once you hand that in, {npc:3293} offers {quest:97282}."] = "Bir {npc:3118} {item:277661} düşürebilir: {quest:97281} görevini başlatmak için onu kullan. O görevi teslim edince {npc:3293} {quest:97282} görevini verir.",
	-- {npc:3117} Dustwind Savage · {area:370} Drygulch Ravine
	["{npc:3117}, in {area:370}"] = "{npc:3117}, {area:370}'de",

	-- Step 27: Stormy Potential
	-- {area:369} Thunder Ridge · {npc:3293} Rezlak
	-- plural, as words: Charged Thunder Lizard Organs = {item:277665} Charged Thunder Lizard Organ
	["The Charged Thunder Lizard Organs come from the thunder lizards on {area:369}, just west of {npc:3293}."] = "Charged Thunder Lizard Organs, {npc:3293}'ın hemen batısında, {area:369}'deki thunder lizard'lardan çıkar.",

	-- Step 29: Skull Rock
	-- {quest:828} Margoz · {quest:827} Skull Rock · {faction:76} Orgrimmar
	["{quest:828} camps outside {quest:827}, the cave just east of {faction:76}."] = "{quest:828}, {faction:76}'ın hemen doğusundaki {quest:827} mağarasının dışında kamp kurmuş.",

	-- Step 30: Orgrimmar: Neeru Fireblade and Nazgrel
	-- {faction:76} Orgrimmar · {npc:3216} Neeru Fireblade · {npc:3230} Nazgrel
	["{faction:76}: {npc:3216} and {npc:3230}"] = "{faction:76}: {npc:3216} ve {npc:3230}",
	-- {quest:829} Neeru Fireblade · {object:172960} Cleft of Shadow · {npc:3230} Nazgrel · {npc:4949} Thrall
	["{quest:829} is in the {object:172960}; {npc:3230} in Grommash Hold beside {npc:4949}."] = "{quest:829} {object:172960}'da; {npc:3230} Grommash Hold'da, {npc:4949}'ın yanında.",

	-- Step 31: Far Watch Post
	-- {faction:76} Orgrimmar · {zone:1413} Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {area:379} Far Watch Post
	["Run out of {faction:76}'s west gate and over the bridge into the {zone:1413}. {npc:3337} and {quest:809} stand at {area:379}."] = "{faction:76}'ın batı kapısından çık ve köprüyü geçip {zone:1413}'a gir. {npc:3337} ve {quest:809}, {area:379}'ta duruyor.",
	-- {quest:842} Crossroads Conscription · {quest:860} Sergra Darkthorn
	["{quest:842}, +100: to {quest:860}"] = "{quest:842}, +100: {quest:860}'a",

	-- Step 33: The Crossroads (optional hub)
	-- {area:380} The Crossroads
	["{area:380} (optional hub)"] = "{area:380} (isteğe bağlı merkez)",
	-- {area:380} The Crossroads · {faction:76} Orgrimmar · {quest:860} Sergra Darkthorn · {npc:3464} Gazrog · {npc:3429} Thork · {npc:3449} Darsok Swiftdagger · {npc:267310} Gur'ak · {npc:3432} Mankrik
	["Forever pays these old quests in full at any level. {area:380}: about 1,500 {faction:76} reputation in 70 minutes, {faction:76}'s only. {quest:860}, {npc:3464}, {npc:3429}, {npc:3449} and {npc:267310} stand in the town, {npc:3432} by the inn."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:380}: 70 dakikada yaklaşık 1.500 {faction:76} itibarı, yalnızca {faction:76} için. {quest:860}, {npc:3464}, {npc:3429}, {npc:3449} ve {npc:267310} kasabada, {npc:3432} handın yanında duruyor.",

	-- Step 34: Around the Crossroads
	["Around the Crossroads"] = "Crossroads çevresi",
	-- {npc:267307} Chol'aruk · {area:1699} Thorn Hill · {npc:10668} Beaten Corpse · {area:378} Camp Taurajo
	-- was: ["The Razormane camps and the supply crates are north-east of the town; {npc:267307}, an elite boar, sits deep in the {area:1699} cave there. The Witchwing harpies nest far to the north-west. The {npc:10668} lies north-east of {area:378}, in the south: right-click it. Raptors and plainstriders are everywhere."] = "Die Lager der Razormane und die Vorratskisten liegen nordöstlich der Stadt; {npc:267307}, ein Elite-Eber, sitzt tief in der Höhle von {area:1699} dort. Die Witchwing-Harpyien nisten weit im Nordwesten. Die {npc:10668} liegt nordöstlich von {area:378}, im Süden: Klick sie mit rechts an. Raptoren und Plainstrider sind überall."
	["The Razormane camps and the supply crates are north-east of the town; {npc:267307}, an elite boar, sits deep in the {area:1699} cave there. The Witchwing harpies nest far to the north-west. The {npc:10668} lies north-east of {area:378}, in the south. Raptors and plainstriders are everywhere."] = "Razormane kampları ve erzak sandıkları kasabanın kuzeydoğusunda; elit bir domuz olan {npc:267307}, oradaki {area:1699} mağarasının derinlerinde oturuyor. Witchwing harpy'leri çok uzakta, kuzeybatıda yuva yapmış. {npc:10668}, güneyde, {area:378}'nun kuzeydoğusunda yatıyor. Raptor'lar ve plainstrider'lar her yerde.",
	-- {npc:10668} Beaten Corpse
	["{npc:10668}: right-click it"] = "{npc:10668}: sağ tıkla",

	-- Step 35: The Crossroads: hand in
	-- {area:380} The Crossroads
	["{area:380}: hand in"] = "{area:380}: teslim et",

	-- Step 36: Zhevras, quilboars, harpies and the Raptor Grounds
	-- {area:1697} Raptor Grounds
	["Zhevras, quilboars, harpies and the {area:1697}"] = "Zhevra'lar, quilboar'lar, harpy'ler ve {area:1697}",
	-- {npc:3438} Kreenig Snarlsnout · {quest:3281} Stolen Silver · {area:1697} Raptor Grounds · {area:378} Camp Taurajo
	-- plural, as words: Zhevra Runners = {npc:3242} Zhevra Runner · Witchwing Slayers = {npc:3278} Witchwing Slayer
	["Zhevra Runners graze south and west of the town. {npc:3438} leads the Razormane camps north-east. The Witchwing Slayers carry the rings. The {quest:3281} is in the {area:1697} east of {area:378}: follow the nest-lined path on its left side to the last nest."] = "Zhevra Runners kasabanın güneyinde ve batısında otluyor. {npc:3438} kuzeydoğudaki Razormane kamplarının lideri. Yüzükler Witchwing Slayers'ta. {quest:3281} görevinin eşyası, {area:378}'nun doğusundaki {area:1697}'da: sol tarafındaki yuvalarla çevrili patikayı son yuvaya kadar izle.",

	-- Step 37: The Crossroads: hand in again
	-- {area:380} The Crossroads
	["{area:380}: hand in again"] = "{area:380}: yine teslim et",

	-- Step 38: Prowlers, Serena Bloodfeather and Echeyakee
	-- {npc:3452} Serena Bloodfeather · {quest:881} Echeyakee
	["Prowlers, {npc:3452} and {quest:881}"] = "Prowler'lar, {npc:3452} ve {quest:881}",
	-- {quest:876} Serena Bloodfeather · {quest:881} Echeyakee · {object:147524} Echeyakee's Lair
	-- plural, as words: Savannah Prowlers = {npc:3425} Savannah Prowler
	["Savannah Prowlers roam west and north of the Crossroads, and {quest:876} leads the Witchwing harpies in the far north-west. {quest:881}, a white lion, appears at the kodo bones of {object:147524}, north of the town."] = "Savannah Prowlers, Crossroads'un batısında ve kuzeyinde dolaşır; {quest:876} uzak kuzeybatıdaki Witchwing harpy'lerinin lideri. Beyaz bir aslan olan {quest:881}, kasabanın kuzeyindeki {object:147524}'de, kodo kemiklerinin başında ortaya çıkar.",

	-- Step 39: Chen's Empty Keg (optional hub)
	-- {quest:819} Chen's Empty Keg
	["{quest:819} (optional hub)"] = "{quest:819} (isteğe bağlı merkez)",
	-- {quest:819} Chen's Empty Keg · {zone:1413} Barrens · {npc:3292} Brewmaster Drohn · {area:392} Ratchet · {faction:76} Orgrimmar
	["Forever pays it in full at any level. {quest:819} lies on the ground at one of several spots in the central and northern {zone:1413}, most of them by the roads around the Crossroads; once someone takes it, it turns up at another. {npc:3292} in {area:392} pays 250 {faction:76} reputation for the keg and its first filling, then 50 for every filling after, as often as you like."] = "Forever bunun ödülünü her seviyede tam verir. {quest:819}, orta ve kuzey {zone:1413}'daki birkaç noktadan birinde yerde duruyor, çoğu Crossroads çevresindeki yolların kenarında; biri onu alınca başka bir noktada çıkar. {area:392}'teki {npc:3292} fıçı ve ilk dolumu için 250 {faction:76} itibarı, sonraki her dolum için 50 verir, istediğin kadar.",
	-- {quest:819} Chen's Empty Keg
	["{quest:819}: look for it by the roads"] = "{quest:819}: yol kenarlarında ara",

	-- Step 41: Lions, plainstriders and a thunder lizard
	["Lions, plainstriders and a thunder lizard"] = "Aslanlar, plainstrider'lar ve bir thunder lizard",
	-- {zone:1413} Barrens
	["Savannah lions, plainstriders and thunder lizards roam the whole northern {zone:1413}. The lions drop a tusk about every other kill, the plainstriders a kidney about two kills in five; any thunder lizard may drop the horn, about one in five."] = "Savannah aslanları, plainstrider'lar ve thunder lizard'lar bütün kuzey {zone:1413}'da dolaşıyor. Aslanlar yaklaşık iki öldürmede bir diş, plainstrider'lar yaklaşık beş öldürmede iki böbrek düşürür; herhangi bir thunder lizard boynuzu düşürebilir, yaklaşık beşte bir.",

	-- Step 42: Ratchet: the repeatable keg
	-- {area:392} Ratchet
	["{area:392}: the repeatable keg"] = "{area:392}: tekrarlanabilir fıçı",
	-- {item:4897} Thunderhawk Saliva Gland · {item:4896} Kodo Liver · {npc:3238} Stormhide · {area:378} Camp Taurajo · {area:392} Ratchet
	-- plural, as words: Lightning Glands = {item:4898} Lightning Gland · Greater Thunderhawks = {npc:3249} Greater Thunderhawk
	["From now on Drohn takes 5 Lightning Glands, a {item:4897} and a {item:4896} for 50, as often as you like. The {npc:3238} thunder lizards (a gland about every other kill), the Greater Thunderhawks and the kodos south of {area:378} drop them. Gather several sets before you head back to {area:392}."] = "Bundan sonra Drohn, 50 itibar karşılığında 5 Lightning Gland, bir {item:4897} ve bir {item:4896} alır, istediğin kadar. {npc:3238} thunder lizard'ları (yaklaşık iki öldürmede bir bez), Greater Thunderhawks ve {area:378}'nun güneyindeki kodolar bunları düşürür. {area:392}'e dönmeden önce birkaç set topla.",
	-- {item:4898} Lightning Gland
	-- plural, as words: Stormhides = {npc:3238} Stormhide
	["{item:4898}, from Stormhides"] = "{item:4898}, Stormhide'lardan",
	-- {item:4897} Thunderhawk Saliva Gland
	-- plural, as words: Greater Thunderhawks = {npc:3249} Greater Thunderhawk
	["{item:4897}, from Greater Thunderhawks"] = "{item:4897}, Greater Thunderhawk'lardan",
	-- {item:4896} Kodo Liver
	["{item:4896}, from the kodos"] = "{item:4896}, kodolardan",

	-- Step 43: Rashona Straglash: A Donation of Wool
	-- {npc:14726} Rashona Straglash · {item:14047} Runecloth · {quest:7832} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14726} offers the {item:14047} donation, and {quest:7832} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Buradan sonrası kumaş. {npc:14726} {item:14047} bağışını teklif etmeden önce Wool, Silk ve Mageweave'in hepsi teslim edilmiş olmalı; {quest:7832} için de {item:14047} bağışı gerekir. Kumaşı Auction House'tan al ya da farm et: insansılar düşürür; Wool 15-25. seviye, Silk 25-40, Mageweave 40-50, {item:14047} 50 ve üzeri. 60. seviyede 52 ya da daha yüksek seviyeli yaratıkları farm et: daha düşük olanlar gri.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: Thistlefur furbolg'ları yaklaşık dört öldürmede bir düşürür",

	-- Step 44: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Silk: {area:287} ve Alterac'taki Syndicate yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: Syndicate",

	-- Step 45: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Mageweave: güney {zone:1448}'daki Jadefire satyr'ları ve {zone:1446}'teki Dunemaul ogre'ları yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: Jadefire satyr'ları",

	-- Step 46: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: {zone:1423}'deki {area:2266}'de bulunan Scarlet'ler, {zone:1444}'ta {area:2577}'un dışındaki Gordok ogre'ları ve {zone:1451}'taki Twilight kampları yaklaşık üç öldürmede bir düşürür. Altının varsa Auction House daha hızlı.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: {area:2266}'in dışındaki Scarlet'ler",

	-- Step 47: Bloodvenom Post: Wild Guardians
	-- {npc:10306} Trull Failbane · {area:1997} Bloodvenom Post · {zone:1452} Winterspring · {zone:1448} Felwood
	["These quests are level 56 to 59, so they pay in full at 60. {npc:10306} stands at {area:1997}; the owlbeasts live in {zone:1452}, through the Timbermaw tunnel north of {zone:1448}."] = "Bu görevler 56-59. seviye, bu yüzden 60'ta ödülü tam verir. {npc:10306} {area:1997}'ta duruyor; owlbeast'ler, {zone:1448}'un kuzeyindeki Timbermaw tünelinden geçince ulaştığın {zone:1452}'te yaşıyor.",

	-- Step 48: Winterspring: owlbeasts
	-- {zone:1452} Winterspring
	["{zone:1452}: owlbeasts"] = "{zone:1452}: owlbeast'ler",
	-- {area:2255} Everlook
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast · Ragged Owlbeasts = {npc:7450} Ragged Owlbeast
	["Raging Owlbeasts north-west of {area:2255}, Ragged Owlbeasts further west."] = "Raging Owlbeasts {area:2255}'un kuzeybatısında, Ragged Owlbeasts daha batıda.",

	-- Step 49: Bloodvenom Post: hand in
	-- {area:1997} Bloodvenom Post
	["{area:1997}: hand in"] = "{area:1997}: teslim et",

	-- Step 50: Winterspring: Moontouched Owlbeasts
	-- {zone:1452} Winterspring
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["{zone:1452}: Moontouched Owlbeasts"] = "{zone:1452}: Moontouched Owlbeasts",
	-- {area:2255} Everlook
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["Moontouched Owlbeasts north of {area:2255} and south of it."] = "Moontouched Owlbeasts {area:2255}'un kuzeyinde ve güneyinde.",

	-- Step 51: Bloodvenom Post: hand in again
	-- {area:1997} Bloodvenom Post
	["{area:1997}: hand in again"] = "{area:1997}: yine teslim et",

	-- Step 52: Winterspring: Berserk Owlbeasts
	-- {zone:1452} Winterspring
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["{zone:1452}: Berserk Owlbeasts"] = "{zone:1452}: Berserk Owlbeasts",
	-- {area:2255} Everlook · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["Most Berserk Owlbeasts are north of {area:2255}. A {item:12558} may drop from the owlbeasts now: use it to start {quest:4882}."] = "Berserk Owlbeasts'in çoğu {area:2255}'un kuzeyinde. Owlbeast'ler artık {item:12558} düşürebilir: {quest:4882} görevini başlatmak için onu kullan.",

	-- Step 53: Bloodvenom Post: last hand-in
	-- {area:1997} Bloodvenom Post
	["{area:1997}: last hand-in"] = "{area:1997}: son teslim",
	-- {quest:4882} Guarding Secrets · {zone:1456} Thunder Bluff · {npc:5770} Nara Wildmane · {area:1639} Elder Rise
	["{quest:4882}, +100 {zone:1456}: to {npc:5770} on {area:1639} in {zone:1456}"] = "{quest:4882}, +100 {zone:1456}: {zone:1456}'taki {area:1639}'da {npc:5770}'e",
	-- {quest:4721} Wild Guardians · {faction:76} Orgrimmar
	["{quest:4721}: 300 {faction:76} reputation."] = "{quest:4721}: 300 {faction:76} itibarı.",

	-- Step 54: Valormok: Betrayed
	-- {area:1237} Valormok · {zone:1447} Azshara · {quest:3505} Betrayed · {npc:8576} Ag'tor Bloodfist · {npc:4485} Belgrom Rockmaul
	["Fly to {area:1237} in western {zone:1447}: on Forever, {quest:3505} starts with {npc:8576} there, with no letter from {npc:4485} first. The {quest:3505} quests are level 53 and pay in full at 60 too, as every quest does in Forever. {npc:8576} sends you north-east to the blood elf camp on the bluffs of the northern peninsula."] = "Batı {zone:1447}'daki {area:1237}'a uç: Forever'da {quest:3505} görevi, önce {npc:4485}'dan mektup almadan, doğrudan oradaki {npc:8576} ile başlar. {quest:3505} görevleri 53. seviye ve Forever'daki her görev gibi 60'ta da ödülü tam verir. {npc:8576} seni kuzeydoğuya, kuzey yarımadanın yamaçlarındaki blood elf kampına gönderir.",

	-- Step 55: Magus Rimtori's camp
	-- {npc:8578} Magus Rimtori
	["{npc:8578}'s camp"] = "{npc:8578}'nin kampı",
	-- {object:151286} Kaldorei Tome of Summoning · {quest:3505} Betrayed · {npc:8578} Magus Rimtori
	["The {object:151286} is the book inside the ring of stone pillars. For {quest:3505}, breaking the crystals around the circle brings a guard, then {npc:8578}."] = "{object:151286}, taş sütun halkasının içindeki kitap. {quest:3505} için dairenin çevresindeki kristalleri kırınca önce bir muhafız, sonra {npc:8578} gelir.",
	-- {npc:8578} Magus Rimtori
	["Find {npc:8578}'s camp"] = "{npc:8578}'nin kampını bul",
	-- {object:151286} Kaldorei Tome of Summoning
	["the {object:151286}"] = "{object:151286}",

	-- Step 56: Valormok and Orgrimmar
	-- {area:1237} Valormok · {faction:76} Orgrimmar
	["{area:1237} and {faction:76}"] = "{area:1237} ve {faction:76}",
	-- {npc:4485} Belgrom Rockmaul · {faction:76} Orgrimmar
	["{npc:4485}, in {faction:76}"] = "{npc:4485}, {faction:76}'da",
	-- {quest:3506} Betrayed · {faction:76} Orgrimmar
	["{quest:3506}: 300 {faction:76} reputation at 60."] = "{quest:3506}: 60'ta 300 {faction:76} itibarı.",

	-- Step 57: Blackrock Mountain, with a group
	["Blackrock Mountain, with a group"] = "Blackrock Mountain, grupla",
	-- {area:340} Kargath · {zone:1418} Badlands · {faction:76} Orgrimmar · {area:1584} Blackrock Depths · {area:1583} Blackrock Spire · {quest:4724} The Pack Mistress · {item:12652} Bijou's Reconnaissance Report · {quest:4903} Warlord's Command · {npc:3144} Eitrigg
	["{area:340} in the {zone:1418} hands out {faction:76} quests for {area:1584} and {area:1583}, all level 58 to 60 and paid in full: Precarious Predicament and Operation: Death to Angerforge (150 each), {quest:4724} and {item:12652} (100 each), {quest:4903} (150), {npc:3144}'s Wisdom (100) and For The Horde! (Rend's head, 200 to every Horde city). These are dungeon quests: take them when your group goes."] = "{zone:1418}'deki {area:340}, {area:1584} ve {area:1583} için {faction:76} görevleri verir; hepsi 58-60. seviye ve ödülü tam: Precarious Predicament ve Operation: Death to Angerforge (her biri 150), {quest:4724} ve {item:12652} (her biri 100), {quest:4903} (150), {npc:3144}'s Wisdom (100) ve For The Horde! (Rend'in kafası, her Horde şehrine 200). Bunlar zindan görevleri: grubunla gideceğin zaman al.",
	-- {npc:9077} Warlord Goretooth · {quest:4903} Warlord's Command
	["{npc:9077}: {quest:4903}, +150, a group of five"] = "{npc:9077}: {quest:4903}, +150, beş kişilik grup",
	-- {npc:9081} Galamav the Marksman · {quest:4724} The Pack Mistress
	["{npc:9081}: {quest:4724}, +100, a group of five"] = "{npc:9081}: {quest:4724}, +100, beş kişilik grup",

	-- Step 58: Additional Runecloth to Honored
	-- {quest:7832} Additional Runecloth
	["{quest:7832} to Honored"] = "Honored'a kadar {quest:7832}",
	-- {quest:7832} Additional Runecloth · {item:14047} Runecloth
	["{quest:7832}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (an orc starts at Friendly 1,000: 100 hand-ins; an Undead or Skyborne starts at Neutral 2,000 and first needs 20 hand-ins, 400 {item:14047}, to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7832}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. Friendly'den Honored'a 6.000: 120 teslim, 2.400 {item:14047}, görevlerden aldığın itibar bundan düşülür (bir orc Friendly 1.000'den başlar: 100 teslim; bir Undead ya da Skyborne Neutral 2.000'den başlar ve Friendly'ye ulaşmak için önce 20 teslim, yani 400 {item:14047} gerekir). Üzerinde kaç tane 20'lik varsa hepsini art arda teslim et.",

	-- Step 59: Additional Runecloth to Revered
	-- {quest:7832} Additional Runecloth
	["{quest:7832} to Revered"] = "Revered'a kadar {quest:7832}",
	-- {item:14047} Runecloth
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}. The Auction House price of a stack decides whether to farm or buy."] = "Honored'dan Revered'a 12.000: 240 teslim, 4.800 {item:14047}. Farm mı edeceğini, satın mı alacağını bir yığının Auction House fiyatına bakarak seç.",

	-- Step 60: Additional Runecloth to Exalted
	-- {quest:7832} Additional Runecloth
	["{quest:7832} to Exalted"] = "Exalted'a kadar {quest:7832}",
	-- {item:14047} Runecloth · {faction:76} Orgrimmar · {npc:3362} Ogunaro Wolfrunner · {object:172958} Valley of Honor
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. Raid heads pay too: The Lord of Blackrock (Nefarian) 200 to every Horde city and Victory for the Horde (Onyxia) 400 to {faction:76}. At Exalted, {npc:3362} in the {object:172958} sells the wolves to every Horde race: 20 gold for a level 40 wolf, 200 gold for a swift wolf at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "Revered'dan Exalted'a 21.000: 420 teslim, 8.400 {item:14047}. Raid kafaları da itibar verir: The Lord of Blackrock (Nefarian) her Horde şehrine 200, Victory for the Horde (Onyxia) {faction:76}'a 400. Exalted'da {object:172958}'daki {npc:3362} kurtları her Horde ırkına satar: 40. seviyede bir kurt için 20 altın, 60. seviyede hızlı kurt için 200 altın (Forever'ın fiyatları); Classic'te diğer ırkların bunları alabilmesi için Exalted gerekiyordu.",
	-- {npc:3362} Ogunaro Wolfrunner
	["{npc:3362}: the wolves"] = "{npc:3362}: kurtlar",
}
