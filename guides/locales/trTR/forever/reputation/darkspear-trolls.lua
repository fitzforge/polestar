-- Turkish (trTR): the guide forever/reputation/darkspear-trolls (forever/reputation/darkspear-trolls.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["Darkspear Trolls Reputation"] = "Darkspear Trolls itibarı",
	-- {item:14047} Runecloth · {zone:1411} Durotar · {zone:1454} Orgrimmar
	["{item:14047} to Exalted, with the old {zone:1411} quests as a fast extra that pays {zone:1454} too."] = "Exalted'a kadar {item:14047}; hızlı bir ek olarak eski {zone:1411} görevleri, bunlar {zone:1454} itibarı da verir.",
	-- {faction:530} Darkspear Trolls
	["Exalted with the {faction:530}"] = "{faction:530} ile Exalted",

	-- Step 1: Vehena: how it works
	-- {npc:14727} Vehena
	["{npc:14727}: how it works"] = "{npc:14727}: nasıl işler",
	-- {npc:14727} Vehena · {zone:1454} Orgrimmar · {object:172961} Valley of Spirits · {quest:7837} Additional Runecloth · {item:14047} Runecloth · {faction:530} Darkspear Trolls · {zone:1456} Thunder Bluff · {zone:1458} Undercity · {zone:1411} Durotar · {area:414} Zoram Strand · {zone:1440} Ashenvale · {object:3202} Grom'gol
	["Darkspear reputation comes from quests and cloth. {npc:14727}, the Darkspear cloth quartermaster, stands in {zone:1454}'s {object:172961}. She takes four one-time donations of 60 cloth (150 each) and then {quest:7837}, 20 {item:14047} for 50, as often as you like. Every point you earn with the {faction:530} also gives a quarter as much to {zone:1454}, {zone:1456} and the {zone:1458}. While you level, do the Darkspear quests within 5 levels of them: {zone:1411} at 5 to 12, {area:414} in {zone:1440} at 19 to 27, {object:3202} in Stranglethorn at 34 to 46. The Legacy perk Diplomat adds up to 10%. Rewards: at Honored the Darkspear merchants sell to you for 10% less (the Classic rule), the raptor vendor included; at Exalted other races can buy the raptors: 20 gold for a level 40 raptor, 200 gold for a swift raptor at level 60, once you have mount training. The {faction:530} have no tabard or other reward."] = "Darkspear itibarı görevlerden ve kumaştan gelir. Darkspear kumaş levazımcısı {npc:14727}, {zone:1454}'ın {object:172961} bölümünde duruyor. Dört kez tek seferlik 60 kumaş bağışı alır (her biri 150), ardından {quest:7837}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. {faction:530} ile kazandığın her puan {zone:1454}, {zone:1456} ve {zone:1458} itibarına da dörtte biri kadar ekler. Seviye atlarken Darkspear görevlerini, görevle aranızda en fazla 5 seviye fark varken yap: {zone:1411} 5-12, {zone:1440} bölgesindeki {area:414} 19-27, Stranglethorn'daki {object:3202} 34-46. Diplomat adlı Legacy perk'i %10'a kadar ek itibar sağlar. Ödüller: Honored'da Darkspear satıcıları sana %10 daha ucuza satar (Classic kuralı), raptor satıcısı da dahil; Exalted'da diğer ırklar da raptor satın alabilir: binek eğitimin varsa 40. seviyede bir raptor için 20 altın, 60. seviyede hızlı raptor için 200 altın. {faction:530}'un tabard'ı ya da başka bir ödülü yok.",
	["her donations are handed in from her window and never enter the log"] = "bağışları onun penceresinden teslim edilir ve görev günlüğüne hiç girmez",

	-- Step 2: Valley of Trials (optional hub)
	-- {area:363} Valley of Trials
	["{area:363} (optional hub)"] = "{area:363} (isteğe bağlı merkez)",
	-- {area:363} Valley of Trials · {zone:1454} Orgrimmar · {npc:3143} Gornek · {npc:10176} Kaltunk
	["Forever pays these old quests in full at any level. The {area:363} is the best of them: about 1,400 {zone:1454} and 1,400 Darkspear reputation in 25 minutes. {npc:3143} waits in the Den, the big hut; {npc:10176} stands outside it."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:363} bunların en iyisi: 25 dakikada yaklaşık 1.400 {zone:1454} ve 1.400 Darkspear itibarı. {npc:3143}, büyük kulübe olan Den'de bekliyor; {npc:10176} kulübenin dışında duruyor.",
	-- {npc:3144} Eitrigg · {zone:1454} Orgrimmar · {quest:787} The New Horde
	["{npc:3144}, in {zone:1454}: {quest:787}, +50"] = "{npc:3144}, {zone:1454}'da: {quest:787}, +50",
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
	-- {area:367} Sen'jin Village · {area:368} Echo Isles · {zone:1454} Orgrimmar · {npc:3188} Master Gadrin · {npc:3304} Master Vornal · {npc:3194} Vel'rin Fang · {npc:7953} Xar'Ti
	["Forever pays these old quests in full at any level. {area:367} and the {area:368}: about 625 {zone:1454} and 650 Darkspear reputation in 25 minutes. {npc:3188} and {npc:3304} stand by the huts, {npc:3194} near the water, {npc:7953} south of the village."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:367} ve {area:368}: 25 dakikada yaklaşık 625 {zone:1454} ve 650 Darkspear itibarı. {npc:3188} ve {npc:3304} kulübelerin yanında, {npc:3194} suyun yakınında, {npc:7953} köyün güneyinde duruyor.",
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
	-- {quest:97223} Bloodtalon Matriarch
	["Makrura and surf crawlers walk the beaches east and south of Sen'jin. The {quest:97223} is east of the village."] = "Makrura ve surf crawler'lar Sen'jin'in doğusundaki ve güneyindeki kumsallarda dolaşıyor. {quest:97223} köyün doğusunda.",

	-- Step 12: Sen'jin Village: hand in
	-- {area:367} Sen'jin Village
	["{area:367}: hand in"] = "{area:367}: teslim et",

	-- Step 13: Razor Hill: Sen'jin hand-ins
	-- {area:362} Razor Hill
	["{area:362}: Sen'jin hand-ins"] = "{area:362}: Sen'jin teslimleri",

	-- Step 14: Razor Hill (optional hub)
	-- {area:362} Razor Hill
	["{area:362} (optional hub)"] = "{area:362} (isteğe bağlı merkez)",
	-- {area:362} Razor Hill · {zone:1411} Durotar · {zone:1454} Orgrimmar · {npc:3142} Orgnil Soulscar · {npc:3139} Gar'Thok · {npc:3191} Cook Torka · {npc:3147} Furl Scornbrow
	["Forever pays these old quests in full at any level. {area:362} and north {zone:1411}: about 1,650 {zone:1454} and 1,650 Darkspear reputation in 80 minutes. {npc:3142} and {npc:3139} stand in the middle of the town, {npc:3191} by the barracks, {npc:3147} and Turroc at the edges."] = "Forever bu eski görevlerin ödülünü her seviyede tam verir. {area:362} ve kuzey {zone:1411}: 80 dakikada yaklaşık 1.650 {zone:1454} ve 1.650 Darkspear itibarı. {npc:3142} ve {npc:3139} kasabanın ortasında, {npc:3191} kışlanın yanında, {npc:3147} ve Turroc kenarlarda duruyor.",
	-- {quest:806} Dark Storms · {quest:823} Report to Orgnil
	["{quest:806}, +100: needs {quest:823} from Sen'jin"] = "{quest:806}, +100: Sen'jin'den {quest:823} görevi gerekir",

	-- Step 15: Tiragarde Keep
	-- {area:362} Razor Hill · {npc:3192} Lieutenant Benedict · {object:3239} Benedict's Chest · {item:4881} Aged Envelope · {quest:830} The Admiral's Orders · {item:4870} Canvas Scraps
	["The keep is south of {area:362} on the coast. {npc:3192} is in the keep's only building; his key opens {object:3239} on the roof, and the {item:4881} inside starts {quest:830}. The sailors and marines drop the {item:4870}."] = "Kale, {area:362}'in güneyinde, kıyıda. {npc:3192} kalenin tek binasında; anahtarı çatıdaki {object:3239}'i açar, içindeki {item:4881} de {quest:830} görevini başlatır. Denizciler ve deniz piyadeleri {item:4870} düşürür.",

	-- Step 16: Razormane Grounds and the Echo Isles
	-- {area:816} Razormane Grounds · {area:368} Echo Isles
	["{area:816} and the {area:368}"] = "{area:816} ve {area:368}",
	-- {area:362} Razor Hill · {area:368} Echo Isles · {object:3240} Taillasher Eggs
	["The Razormane camps are south-west and west of {area:362}. Then head to the {area:368} for the {object:3240}: each nest gives an egg every time."] = "Razormane kampları {area:362}'in güneybatısında ve batısında. Sonra {object:3240} için {area:368}'a git: her yuva her seferinde bir yumurta verir.",

	-- Step 17: Razor Hill: hand in
	-- {area:362} Razor Hill
	["{area:362}: hand in"] = "{area:362}: teslim et",
	-- {quest:830} The Admiral's Orders · {npc:3230} Nazgrel · {zone:1454} Orgrimmar
	["{quest:830}, +100: to {npc:3230} in {zone:1454}"] = "{quest:830}, +100: {zone:1454}'daki {npc:3230}'e",

	-- Step 18: The wreck
	["The wreck"] = "Batık gemi",
	-- {area:372} Tiragarde Keep
	["The wrecked ship lies in the shallows east of {area:372}. Open the Gnomish Toolboxes."] = "Batık gemi, {area:372}'in doğusundaki sığ sularda yatıyor. Gnomish Toolbox'ları aç.",
	-- {npc:3139} Gar'Thok · {area:362} Razor Hill
	["back at {npc:3139} in {area:362}"] = "{area:362}'de yeniden {npc:3139}'un yanında",

	-- Step 19: North Durotar
	-- {zone:1411} Durotar
	["North {zone:1411}"] = "Kuzey {zone:1411}",
	-- {npc:3293} Rezlak · {area:362} Razor Hill · {npc:3193} Misha Tor'kren
	["{npc:3293} stands on the road north of {area:362}, {npc:3193} at her farm west of it."] = "{npc:3293} {area:362}'in kuzeyindeki yolda, {npc:3193} da onun batısındaki çiftliğinde duruyor.",

	-- Step 20: Thunder Ridge and Razorwind Canyon
	-- {area:369} Thunder Ridge · {area:410} Razorwind Canyon
	["{area:369} and {area:410}"] = "{area:369} ve {area:410}",
	-- {npc:3203} Fizzle Darkstorm · {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {area:410} Razorwind Canyon · {area:362} Razor Hill · {item:4891} Kron's Amulet
	["{npc:3203} keeps a Burning Blade camp in {area:369}, south of {zone:1454}, among the thunder lizards. The supply sacks lie in {area:410}, north of {area:362}. {item:4891} drops from the crocolisks along the river to the west, about one in ten."] = "{npc:3203}, {zone:1454}'ın güneyindeki {area:369}'de, thunder lizard'ların arasında bir Burning Blade kampı tutuyor. Erzak çuvalları {area:362}'in kuzeyindeki {area:410}'da duruyor. {item:4891}, batıdaki nehir boyunca crocolisk'lerden düşer, yaklaşık on öldürmede bir.",

	-- Step 21: Rezlak and Misha
	-- {npc:3293} Rezlak
	["{npc:3293} and Misha"] = "{npc:3293} ve Misha",
	-- {npc:3118} Dustwind Storm Witch · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {npc:3293} Rezlak · {quest:97282} Stormy Potential
	["A {npc:3118} may drop a {item:277661}: use it to start {quest:97281}. Once you hand that in, {npc:3293} offers {quest:97282}."] = "Bir {npc:3118} {item:277661} düşürebilir: {quest:97281} görevini başlatmak için onu kullan. O görevi teslim edince {npc:3293} {quest:97282} görevini verir.",
	-- {npc:3117} Dustwind Savage · {area:370} Drygulch Ravine
	["{npc:3117}, in {area:370}"] = "{npc:3117}, {area:370}'de",

	-- Step 22: Stormy Potential
	-- {area:369} Thunder Ridge · {npc:3293} Rezlak
	-- plural, as words: Charged Thunder Lizard Organs = {item:277665} Charged Thunder Lizard Organ
	["The Charged Thunder Lizard Organs come from the thunder lizards on {area:369}, just west of {npc:3293}."] = "Charged Thunder Lizard Organs, {npc:3293}'ın hemen batısında, {area:369}'deki thunder lizard'lardan çıkar.",

	-- Step 24: Skull Rock
	-- {quest:828} Margoz · {quest:827} Skull Rock · {zone:1454} Orgrimmar
	["{quest:828} camps outside {quest:827}, the cave just east of {zone:1454}."] = "{quest:828}, {zone:1454}'ın hemen doğusundaki {quest:827} mağarasının dışında kamp kurmuş.",

	-- Step 25: Orgrimmar: Neeru Fireblade and Nazgrel
	-- {zone:1454} Orgrimmar · {npc:3216} Neeru Fireblade · {npc:3230} Nazgrel
	["{zone:1454}: {npc:3216} and {npc:3230}"] = "{zone:1454}: {npc:3216} ve {npc:3230}",
	-- {quest:829} Neeru Fireblade · {object:172960} Cleft of Shadow · {npc:3230} Nazgrel
	["{quest:829} is in the {object:172960}; {npc:3230} in Grommash Hold beside Thrall."] = "{quest:829} {object:172960}'da; {npc:3230} Grommash Hold'da, Thrall'ın yanında.",

	-- Step 26: Far Watch Post
	-- {zone:1454} Orgrimmar · {zone:1413} Barrens · {npc:3337} Kargal Battlescar · {quest:809} Ak'Zeloth · {area:379} Far Watch Post
	["Run out of {zone:1454}'s west gate and over the bridge into the {zone:1413}. {npc:3337} and {quest:809} stand at {area:379}."] = "{zone:1454}'ın batı kapısından çık ve köprüyü geçip {zone:1413}'a gir. {npc:3337} ve {quest:809}, {area:379}'ta duruyor.",
	-- {quest:842} Crossroads Conscription · {npc:3338} Sergra Darkthorn
	["{quest:842}, +100: to {npc:3338}"] = "{quest:842}, +100: {npc:3338}'a",

	-- Step 28: Vehena: A Donation of Wool
	-- {npc:14727} Vehena · {item:14047} Runecloth · {quest:7837} Additional Runecloth
	["From here it is cloth. Wool, Silk and Mageweave must all be handed in before {npc:14727} offers the {item:14047} donation, and {quest:7837} needs the {item:14047} donation. Buy cloth at the Auction House, or farm it: humanoids drop it, Wool from level 15 to 25, Silk 25 to 40, Mageweave 40 to 50, {item:14047} 50 and up. At 60 farm mobs of level 52 or more: lower ones are grey."] = "Buradan sonrası kumaş. {npc:14727} {item:14047} bağışını teklif etmeden önce Wool, Silk ve Mageweave'in hepsi teslim edilmiş olmalı; {quest:7837} için de {item:14047} bağışı gerekir. Kumaşı Auction House'tan al ya da farm et: insansılar düşürür; Wool 15-25. seviye, Silk 25-40, Mageweave 40-50, {item:14047} 50 ve üzeri. 60. seviyede 52 ya da daha yüksek seviyeli yaratıkları farm et: daha düşük olanlar gri.",
	-- {item:2592} Wool Cloth
	["{item:2592}: the Thistlefur furbolgs drop it about one kill in four"] = "{item:2592}: Thistlefur furbolg'ları yaklaşık dört öldürmede bir düşürür",

	-- Step 29: A Donation of Silk
	-- {area:287} Hillsbrad
	["Silk: the Syndicate in {area:287} and Alterac drop it about one kill in three, or buy it."] = "Silk: {area:287} ve Alterac'taki Syndicate yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4306} Silk Cloth
	["{item:4306}: the Syndicate"] = "{item:4306}: Syndicate",

	-- Step 30: A Donation of Mageweave
	-- {zone:1448} Felwood · {zone:1446} Tanaris
	["Mageweave: the Jadefire satyrs in southern {zone:1448} and the Dunemaul ogres in {zone:1446} drop it about one kill in three, or buy it."] = "Mageweave: güney {zone:1448}'daki Jadefire satyr'ları ve {zone:1446}'teki Dunemaul ogre'ları yaklaşık üç öldürmede bir düşürür, ya da satın al.",
	-- {item:4338} Mageweave Cloth
	["{item:4338}: the Jadefire satyrs"] = "{item:4338}: Jadefire satyr'ları",

	-- Step 31: A Donation of Runecloth
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand · {zone:1423} Eastern Plaguelands · {area:2577} Dire Maul · {zone:1444} Feralas · {zone:1451} Silithus
	["{item:14047}: the Scarlet at {area:2266} in the {zone:1423}, the Gordok ogres outside {area:2577} in {zone:1444} and the Twilight camps of {zone:1451} drop it about one kill in three. The Auction House is faster if you have gold."] = "{item:14047}: {zone:1423}'deki {area:2266}'de bulunan Scarlet'ler, {zone:1444}'ta {area:2577}'un dışındaki Gordok ogre'ları ve {zone:1451}'taki Twilight kampları yaklaşık üç öldürmede bir düşürür. Altının varsa Auction House daha hızlı.",
	-- {item:14047} Runecloth · {area:2266} Tyr's Hand
	["{item:14047}: the Scarlet outside {area:2266}"] = "{item:14047}: {area:2266}'in dışındaki Scarlet'ler",

	-- Step 32: Everlook: A Little Luck
	-- {quest:969} Luck Be With You · {npc:11755} Harlo Wigglesworth · {area:2255} Everlook · {npc:10307} Witch Doctor Mau'ari · {item:12334} Frostmaul Shards · {area:2249} Frostwhisper Gorge · {zone:1452} Winterspring
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["{quest:969} is level 60, so it pays in full. {npc:11755} in {area:2255} sends you to {npc:10307}, who stands in the same town. The {item:12334} lie on the ground in {area:2249}, the canyon at the south end of {zone:1452}, and the Frostmaul Giants there drop them too (about one in five). The giants are elite level 59 and 60 and stand close together: pick the shards at the edges, pull one giant at a time, or bring a friend."] = "{quest:969} görevi 60. seviye, bu yüzden ödülü tam verir. {area:2255}'taki {npc:11755} seni aynı kasabada duran {npc:10307}'ye gönderir. {item:12334}, {zone:1452}'in güney ucundaki kanyon olan {area:2249}'da yerde duruyor; oradaki Frostmaul Giants da bunları düşürür (yaklaşık beşte bir). Devler 59 ve 60. seviye elit ve birbirine yakın duruyor: parçaları kenarlardan topla, devleri birer birer çek ya da bir arkadaş getir.",

	-- Step 33: Blackrock Mountain, with a group
	["Blackrock Mountain, with a group"] = "Blackrock Mountain, grupla",
	-- {area:1583} Blackrock Spire · {faction:530} Darkspear Trolls · {area:340} Kargath · {zone:1418} Badlands · {quest:4903} Warlord's Command · {npc:3144} Eitrigg · {zone:1458} Undercity · {area:978} Zul'Farrak · {zone:1425} Hinterlands
	["For The Horde! (Rend's head, {area:1583}) and The Lord of Blackrock (Nefarian's head) pay 200 to every Horde city, the {faction:530} included. {area:340} in the {zone:1418} starts the Rend chain: {quest:4903}, {npc:3144}'s Wisdom, then For The Horde!. Take them when your group goes. The Spider God chain of the {zone:1458} guide ({area:978} and the {zone:1425}) pays 225 Darkspear on the way."] = "For The Horde! (Rend'in kafası, {area:1583}) ve The Lord of Blackrock (Nefarian'ın kafası), {faction:530} dahil her Horde şehrine 200 itibar verir. Rend zinciri {zone:1418}'deki {area:340}'ta başlar: {quest:4903}, {npc:3144}'s Wisdom, sonra For The Horde!. Grubunla gideceğin zaman bu görevleri al. {zone:1458} rehberindeki Spider God zinciri ({area:978} ve {zone:1425}) yol üzerinde 225 Darkspear itibarı verir.",
	-- {npc:9077} Warlord Goretooth · {quest:4903} Warlord's Command
	["{npc:9077}: {quest:4903}, a group of five"] = "{npc:9077}: {quest:4903}, beş kişilik grup",

	-- Step 34: Additional Runecloth to Honored
	-- {quest:7837} Additional Runecloth
	["{quest:7837} to Honored"] = "Honored'a kadar {quest:7837}",
	-- {quest:7837} Additional Runecloth · {item:14047} Runecloth
	["{quest:7837}: 20 {item:14047} for 50 reputation, as often as you like. Friendly to Honored is 6,000: 120 hand-ins, 2,400 {item:14047}, less what the quests gave you (a troll starts at Friendly 1,000: 100 hand-ins; an Undead or Skyborne at Neutral 2,000 first needs 20 more to reach Friendly). Hand in every 20 you carry, one after another."] = "{quest:7837}: 50 itibar karşılığında 20 {item:14047}, istediğin kadar. Friendly'den Honored'a 6.000: 120 teslim, 2.400 {item:14047}, görevlerden aldığın itibar bundan düşülür (bir troll Friendly 1.000'den başlar: 100 teslim; Neutral 2.000'den başlayan bir Undead ya da Skyborne'un Friendly'ye ulaşmak için önce 20 teslim daha yapması gerekir). Üzerinde kaç tane 20'lik varsa hepsini art arda teslim et.",

	-- Step 35: Additional Runecloth to Revered
	-- {quest:7837} Additional Runecloth
	["{quest:7837} to Revered"] = "Revered'a kadar {quest:7837}",
	-- {item:14047} Runecloth
	["Honored to Revered is 12,000: 240 hand-ins, 4,800 {item:14047}. The Auction House price of a stack decides whether to farm or buy."] = "Honored'dan Revered'a 12.000: 240 teslim, 4.800 {item:14047}. Farm mı edeceğini, satın mı alacağını bir yığının Auction House fiyatına bakarak seç.",

	-- Step 36: Additional Runecloth to Exalted
	-- {quest:7837} Additional Runecloth
	["{quest:7837} to Exalted"] = "Exalted'a kadar {quest:7837}",
	-- {item:14047} Runecloth · {npc:7952} Zjolnir · {area:367} Sen'jin Village
	["Revered to Exalted is 21,000: 420 hand-ins, 8,400 {item:14047}. At Exalted, {npc:7952} in {area:367} sells the raptors to every Horde race: 20 gold for a level 40 raptor, 200 gold for a swift raptor at level 60 (Forever's prices); in Classic other races needed Exalted to buy them."] = "Revered'dan Exalted'a 21.000: 420 teslim, 8.400 {item:14047}. Exalted'da {area:367}'deki {npc:7952} raptor'ları her Horde ırkına satar: 40. seviyede bir raptor için 20 altın, 60. seviyede hızlı raptor için 200 altın (Forever'ın fiyatları); Classic'te diğer ırkların bunları alabilmesi için Exalted gerekiyordu.",
	-- {npc:7952} Zjolnir
	["{npc:7952}: the raptors"] = "{npc:7952}: raptor'lar",
}
