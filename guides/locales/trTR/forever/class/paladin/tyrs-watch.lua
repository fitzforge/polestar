-- Turkish (trTR): the guide forever/class/paladin/tyrs-watch (forever/class/paladin/tyrs-watch.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {spell:7328} Redemption
	["Tyr's Watch and {spell:7328} (Forsaken)"] = "Tyr's Watch ve {spell:7328} (Forsaken)",
	-- {spell:7328} Redemption
	["{spell:7328} to raise fallen allies, plus a weapon and a shield for a new Forsaken paladin."] = "Düşmüş müttefikleri diriltmek için {spell:7328}, ayrıca yeni bir Forsaken Paladin için bir silah ve bir kalkan.",

	-- Step 1: Aramis Hammerhand
	-- {npc:1569} Shadow Priest Sarvis · {item:282423} Consecrated Scroll · {quest:364} The Mindless Ones · {npc:244808} Aramis Hammerhand · {npc:259377} Injured Deathguard · {area:154} Deathknell · {spell:635} Holy Light
	["{npc:1569}'s {item:282423}, after {quest:364}, goes to {npc:244808} by the church, who wants five {npc:259377} around {area:154} healed. {spell:635} hurts a Forsaken paladin a little each time."] = "{quest:364} görevinden sonra {npc:1569}'in verdiği {item:282423} seni kilisenin yanındaki {npc:244808}'e yollar; o da {area:154} çevresindeki beş {npc:259377} iyileştirmeni ister. {spell:635} bir Forsaken Paladin'e her seferinde biraz hasar verir.",
	-- {npc:259377} Injured Deathguard · {spell:635} Holy Light
	["Heal 5 {npc:259377} with {spell:635}"] = "{spell:635} ile 5 {npc:259377} iyileştir",

	-- Step 2: Coming to Terms
	-- {npc:244808} Aramis Hammerhand · {npc:246143} Frightened Paladin
	["At 4 {npc:244808} sends you after a {npc:246143} who fled into the hills west of the church, just south of the bat cave. Talk to her to offer aid: she turns on you, and you have to put her down (level 3, easy)."] = "4. seviyede {npc:244808}, seni kilisenin batısındaki tepelere, yarasa mağarasının hemen güneyine kaçan bir {npc:246143}'in peşine gönderir. Yardım teklif etmek için onunla konuş: sana saldırır ve onu yere sermen gerekir (seviye 3, kolay).",
	-- {npc:246143} Frightened Paladin
	["Talk to the {npc:246143}, then defeat her"] = "{npc:246143} ile konuş, sonra onu yen",

	-- Step 3: Shari Stilwell
	-- {area:154} Deathknell · {area:159} Brill · {npc:246152} Shari Stilwell
	["Follow the road east out of {area:154} to {area:159}. {npc:246152}, the paladin trainer, stands in town; she trains you from here on."] = "{area:154}'den doğuya çıkan yolu {area:159}'e kadar izle. Paladin eğitmeni {npc:246152} kasabada durur; bundan sonra seni o eğitir.",

	-- Step 4: A Second Home
	-- {npc:246152} Shari Stilwell · {area:159} Brill · {quest:91317} The Tarnished · {area:16881} Shadowvale
	["At 8 {npc:246152} in {area:159} sends you to the order's keep on the west coast. {quest:91317} in {area:16881} and the crypt under it hit hard at 8-9: come at 10 or later."] = "8. seviyede {area:159}'deki {npc:246152}, seni batı kıyısındaki tarikatın kalesine gönderir. {area:16881}'de ve altındaki mahzende {quest:91317} 8-9. seviyedeki bir karaktere sert vurur: 10. seviyede ya da daha sonra gel.",

	-- Step 5: Bandarion Keep
	-- {area:16602} Bandarion Keep · {area:156} Solliden Farmstead · {npc:246349} Breton Samuels · {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro · {quest:96896} A Righteous Cause · {npc:267009} Hadric Harlson · {area:159} Brill
	["{area:16602} stands on the bluffs north-west of the {area:156} (the road west starts near 29,46). {npc:246349} waits at the gate. {npc:246389}, the keep's trainer, and {npc:259190}, its stable master, stand at the forest's edge just south of him. They only have work for you from level 10 and after {quest:96896} from Leonid at the keep, the end of {npc:267009}'s chain that starts south-east of {area:159}; take their quests when you see them."] = "{area:16602}, {area:156}'in kuzeybatısındaki yamaçlardadır (batıya giden yol 29,46 yakınında başlar). {npc:246349} kapıda bekler. Kalenin eğitmeni {npc:246389} ve ahır ustası {npc:259190}, onun hemen güneyinde, ormanın kenarında durur. Sana ancak 10. seviyeden itibaren ve kaledeki Leonid'den alınan {quest:96896} görevinden sonra iş verirler; bu görev, {area:159}'in güneydoğusunda başlayan {npc:267009} zincirinin sonudur. Görevlerini gördüğünde al.",

	-- Step 6: Murlocs at the Gates
	-- {area:16881} Shadowvale
	["The Vile Fin murlocs (level 9-11) lurk on the bluffs along the road east of the keep and in the camps around the lake to the south-west, on the way down to {area:16881}."] = "Vile Fin murloc'ları (seviye 9-11) kalenin doğusundaki yol boyunca yamaçlarda ve güneybatıdaki gölün çevresindeki kamplarda, {area:16881}'e inen yolda pusuda bekler.",
	-- plural, as words: Vile Fin Attackers = {npc:250283} Vile Fin Attacker
	["Vile Fin Attackers x8"] = "Vile Fin Attackers x8",
	-- plural, as words: Vile Fin Seers = {npc:250282} Vile Fin Seer
	["Vile Fin Seers x8"] = "Vile Fin Seers x8",

	-- Step 7: Touring the Grounds
	-- {npc:246349} Breton Samuels · {npc:246389} Hilda the Breaker · {npc:246394} Ander Solliden · {npc:246393} Jorin Croge · {npc:246378} Danitha Morr
	["{npc:246349} gives you a weapon, then sends you round the keep to speak with four of its people: {npc:246389} just south of the gate, {npc:246394}, the lookout, who walks the road south-east of the keep, then {npc:246393} and {npc:246378} inside the keep. Pick the conversation option with each."] = "{npc:246349} sana bir silah verir, sonra kalenin dört kişisiyle konuşman için seni kalenin çevresinde dolaştırır: kapının hemen güneyindeki {npc:246389}, kalenin güneydoğusundaki yolda devriye gezen gözcü {npc:246394}, sonra kalenin içindeki {npc:246393} ve {npc:246378}. Her biriyle konuşma seçeneğini seç.",
	-- {npc:246349} Breton Samuels · {item:246164} Skullthumper · {item:246165} Driftwood Smasher
	["{npc:246349}: {item:246164} or {item:246165}"] = "{npc:246349}: {item:246164} ya da {item:246165}",

	-- Step 8: Danitha Morr
	-- {npc:246378} Danitha Morr · {npc:246393} Jorin Croge · {quest:91317} The Tarnished
	["{npc:246378} leads the order from inside the keep; {npc:246393} stands beside it. {quest:91317} need level 9."] = "{npc:246378}, tarikatı kalenin içinden yönetir; {npc:246393} yanında durur. {quest:91317} görevi 9. seviye ister.",

	-- Step 9: Shadowvale
	-- {quest:91317} The Tarnished · {area:16881} Shadowvale · {area:16616} Whispering Forest · {npc:259431} Rudolph Gelhardt
	["{quest:91317} (level 8-9) hold the ruined village of {area:16881} in the {area:16616}, south-west of the keep. Commander {npc:259431} (level 10) stands on the upper floor of a house, with Drudges below him: clear the ground floor first."] = "{quest:91317} (seviye 8-9), kalenin güneybatısında, {area:16616} içindeki yıkık {area:16881} köyünü tutar. Commander {npc:259431} (seviye 10) bir evin üst katında durur, altında Drudge'lar var: önce zemin katı temizle.",
	-- plural, as words: Tarnished Drudges = {npc:259434} Tarnished Drudge
	["Tarnished Drudges x8"] = "Tarnished Drudges x8",
	-- plural, as words: Tarnished Zealots = {npc:259433} Tarnished Zealot
	["Tarnished Zealots x6"] = "Tarnished Zealots x6",

	-- Step 10: The crypt under Shadowvale
	-- {area:16881} Shadowvale
	["The crypt under {area:16881}"] = "{area:16881}'in altındaki mahzen",
	-- {item:246213} Sturdy Lumber · {npc:260396} Whispering Horror
	-- plural, as words: Lumber Piles = {object:554626} Lumber Pile
	["The cellar is under the village, not on the surface: the way down is inside a burned-out house, where the arrow points. Twelve Lumber Piles (stacked beams) lie in the cellar, each good for one {item:246213}. {npc:260396}, an elite (level 11-13), sits at the far end: leave it alone."] = "Mahzen yüzeyde değil, köyün altındadır: aşağı inen yol, okun gösterdiği yanmış bir evin içindedir. Mahzende on iki Lumber Pile (üst üste yığılmış kirişler) var, her biri bir {item:246213} verir. Elit bir yaratık olan {npc:260396} (seviye 11-13) en dipte oturur: ona dokunma.",
	-- plural, as words: Lumber Piles = {object:554626} Lumber Pile
	["Lumber Piles, in the cellar: the way down is here"] = "Lumber Pile'lar, mahzende: aşağı inen yol burada",

	-- Step 11: Hilda the Breaker's bones
	-- {npc:246389} Hilda the Breaker
	["{npc:246389}'s bones"] = "{npc:246389}'ın kemikleri",
	-- plural, as words: Shadowvale Lurchers = {npc:260428} Shadowvale Lurcher · Faintly Glowing Bones = {item:286259} Faintly Glowing Bone
	["The Shadowvale Lurchers and Mystics (level 8-10) in the crypt drop the Faintly Glowing Bones: about one in two from Lurchers, more from one kind of Mystic, less from the other."] = "Mahzendeki Shadowvale Lurcher ve Mystic'ler (seviye 8-10) Faintly Glowing Bones düşürür: Lurcher'lardan yaklaşık iki seferde bir, Mystic'lerin bir türünden daha sık, diğerinden daha seyrek.",
	-- plural, as words: Faintly Glowing Bones = {item:286259} Faintly Glowing Bone
	["Faintly Glowing Bones x6"] = "Faintly Glowing Bones x6",

	-- Step 12: Ephram Barbaro's crystal
	-- {npc:259190} Ephram Barbaro
	["{npc:259190}'s crystal"] = "{npc:259190}'nun kristali",
	-- {item:286269} Glowing Crystal Fragment
	["The {item:286269}, a green crystal, lies on the floor in the left-hand part of the crypt."] = "Yeşil bir kristal olan {item:286269}, mahzenin sol tarafında yerde durur.",

	-- Step 13: Back to the keep
	["Back to the keep"] = "Kaleye dön",
	-- {npc:246378} Danitha Morr · {npc:259431} Rudolph Gelhardt
	["{npc:246378} hands you {npc:259431}'s head for Sylvanas: keep it in your bags, it is what you hand in."] = "{npc:246378}, Sylvanas için sana {npc:259431}'ın kafasını verir: çantalarında sakla, teslim edeceğin şey o.",

	-- Step 14: Hilda the Breaker
	-- {npc:246389} Hilda the Breaker · {npc:259190} Ephram Barbaro
	["{npc:246389} and {npc:259190} wait at the forest's edge south of the gate."] = "{npc:246389} ve {npc:259190}, kapının güneyinde, ormanın kenarında bekler.",

	-- Step 15: Ephram Barbaro
	-- {npc:259190} Ephram Barbaro · {npc:246389} Hilda the Breaker
	["{npc:259190} waits at the forest's edge south of the gate, a few steps west of {npc:246389}."] = "{npc:259190}, kapının güneyinde, ormanın kenarında, {npc:246389}'ın birkaç adım batısında bekler.",

	-- Step 16: A Lesson in Divinity
	-- {npc:246378} Danitha Morr · {item:2589} Linen Cloth · {zone:1458} Undercity
	["{npc:246378} offers the first Lesson in Divinity at level 12. Bring 10 {item:2589} if you have it: the {zone:1458} asks for it next."] = "{npc:246378}, ilk Lesson in Divinity görevini 12. seviyede verir. Varsa 10 {item:2589} getir: sıradaki adımda {zone:1458} onu ister.",

	-- Step 17: The Undercity
	-- {area:159} Brill · {area:153} Ruins of Lordaeron · {zone:1458} Undercity · {npc:10181} Lady Sylvanas Windrunner · {object:36126} Royal Quarter · {npc:257648} Tanis Alderwood · {object:36078} Trade Quarter
	["Walk south from {area:159} to the {area:153} and down into the {zone:1458}. {npc:10181} holds court in the {object:36126}; {npc:257648} begs in the {object:36078}."] = "{area:159}'den güneye, {area:153}'a yürü ve {zone:1458}'ye in. {npc:10181}, {object:36126}'da hüküm sürer; {npc:257648}, {object:36078}'da dilenir.",

	-- Step 18: Linen Cloth
	-- {npc:257648} Tanis Alderwood · {item:2589} Linen Cloth
	-- plural, as words: Scarlet Zealots = {npc:1537} Scarlet Zealot
	["{npc:257648} needs 10 {item:2589}. Humanoids drop it: the Scarlet Zealots and Friars of the glades about three kills in ten. The Undercity Auction House sells it too."] = "{npc:257648} 10 {item:2589} ister. İnsansılar düşürür: Glades'deki Scarlet Zealot ve Friar'lar yaklaşık on öldürmede üç. Undercity Auction House'ta da satılır.",
	-- {item:2589} Linen Cloth
	["{item:2589} x10"] = "{item:2589} x10",

	-- Step 20: The Symbol of Life
	-- {item:6866} Symbol of Life
	["The {item:6866}"] = "{item:6866}",
	-- {area:16602} Bandarion Keep · {npc:246378} Danitha Morr · {item:6866} Symbol of Life · {npc:257655} Deathguard Billmuth
	["Back to {area:16602}. {npc:246378} gives you the {item:6866}; {npc:257655} waits downstairs in the keep. If you lose the symbol, {npc:246378} gives you another."] = "{area:16602}'e dön. {npc:246378} sana {item:6866} verir; {npc:257655} kalenin alt katında bekler. Sembolü kaybedersen {npc:246378} sana yenisini verir.",
	-- {npc:257655} Deathguard Billmuth
	["{npc:257655}, downstairs"] = "{npc:257655}, alt katta",

	-- Step 21: Deathguard Falgan
	-- {area:812} Venomweb Vale · {item:6866} Symbol of Life
	-- plural, as words: Scarlet Crusaders = {npc:238286} Scarlet Crusader
	["{area:812} is at the far east end of the glades, a long walk. Falgan lies dead among the Scarlet Crusaders there. Raised with the {item:6866}, he does not stay alive long, and another player may have raised him already."] = "{area:812}, Glades'in ta doğu ucunda; uzun bir yürüyüş. Falgan orada, Scarlet Crusader'ların arasında ölü yatıyor. {item:6866} ile diriltilince uzun süre hayatta kalmaz ve onu başka bir oyuncu çoktan diriltmiş olabilir.",

	-- Step 22: The Scarlet attack plans
	["The Scarlet attack plans"] = "Scarlet saldırı planları",
	-- {area:812} Venomweb Vale
	-- plural, as words: Scarlet Zealots = {npc:1537} Scarlet Zealot
	["The Scarlet Zealots (level 8-9), Friars (9-10) and Tarnished around {area:812} carry the attack plans. They run for help at low health and respawn in five minutes."] = "{area:812} çevresindeki Scarlet Zealot'lar (seviye 8-9), Friar'lar (9-10) ve Tarnished'lar saldırı planlarını taşır. Canları azalınca yardım çağırmak için kaçarlar ve beş dakikada yeniden doğarlar.",

	-- Step 23: Redemption
	-- {area:16602} Bandarion Keep · {npc:246378} Danitha Morr · {spell:7328} Redemption
	["Back to {area:16602}, across the whole glades: Billmuth downstairs takes the plans, then {npc:246378}, back upstairs in the keep, teaches you {spell:7328}."] = "Bütün Glades'i geçip {area:16602}'e dön: planları alt kattaki Billmuth alır, sonra üst kata çıktığında {npc:246378} sana {spell:7328} öğretir.",
	-- {npc:246378} Danitha Morr · {spell:7328} Redemption
	["{npc:246378}, back upstairs: {spell:7328}"] = "{npc:246378}, yeniden üst katta: {spell:7328}",
}
