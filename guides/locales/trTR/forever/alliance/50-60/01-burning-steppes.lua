-- Turkish (trTR): the guide forever/alliance/50-60/01-burning-steppes (forever/alliance/50-60/01-burning-steppes.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1447} Azshara · {npc:239831} Saria Fairmoon · {zone:1419} Blasted Lands · {zone:1428} Burning Steppes
	["South-west {zone:1447} and {npc:239831} first, then the {zone:1419} and the {zone:1428}, then northern {zone:1447}."] = "",

	-- Step 1: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}'a uç",
	-- {area:541} Marshal's Refuge · {area:415} Astranaar · {zone:1447} Azshara · {zone:1455} Ironforge
	["From {area:541}, fly north to {area:415} to clear south-west {zone:1447}'s lower-level quests before heading to {zone:1455}."] = "",

	-- Step 2: Into Azshara
	-- {zone:1447} Azshara
	["Into {zone:1447}"] = "{zone:1447}'ya giriş",
	-- {area:415} Astranaar · {area:2358} Forest Song · {zone:1447} Azshara · {area:1235} Shadowsong Shrine
	["From {area:415}, ride east along the road past {area:2358} into {zone:1447}: {area:1235} lies just over the border, in {zone:1447}'s south-west corner."] = "{area:415}'dan yol boyunca doğuya, {area:2358}'u geçerek {zone:1447}'ya git: {area:1235} sınırın hemen ötesinde, {zone:1447}'nın güneybatı köşesinde.",
	-- {area:1235} Shadowsong Shrine
	["East along the road to {area:1235}"] = "Yol boyunca doğuya, {area:1235}'a",

	-- Step 3: Shadowsong Shrine
	-- {zone:1447} Azshara · {area:3137} Talrendis Point
	["The shrine lies in the south-west corner of {zone:1447}, south of {area:3137}."] = "Tapınak {zone:1447}'nın güneybatı köşesinde, {area:3137}'in güneyinde.",

	-- Step 4: Talrendis Point
	-- {npc:239822} Commander Truesong · {npc:240482} Berdun Cliffbrew · {area:3137} Talrendis Point
	["Just north-east of the shrine: {npc:239822} and {npc:240482} keep the Alliance camp at {area:3137}."] = "Tapınağın hemen kuzeydoğusunda: {npc:239822} ve {npc:240482}, {area:3137}'teki Alliance kampını yönetiyor.",

	-- Step 5: Mosshoof Runners
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner
	["Mosshoof Runners"] = "Mosshoof Runners",
	-- {area:3137} Talrendis Point
	-- plural, as words: Mosshoof Runners = {npc:8759} Mosshoof Runner
	["The Mosshoof Runners (45-47) graze the hills north of {area:3137}, on the way to the satyrs."] = "Mosshoof Runner'lar (45-47), satyr'lara giden yol üzerinde, {area:3137}'in kuzeyindeki tepelerde otluyor.",

	-- Step 6: Azshara: kill these as you meet them
	-- {zone:1447} Azshara
	["{zone:1447}: kill these as you meet them"] = "{zone:1447}: bunları karşına çıktıkça öldür",
	-- {npc:222478} Sentinel Keldara Sunblade
	["The Highborne ghosts haunt the ruins around the shrine; the Haldarr satyrs hold the camp just north of it. {npc:222478} is held in the satyrs' camp: free her and walk her out."] = "Highborne hayaletleri tapınağın çevresindeki harabelerde dolaşıyor; Haldarr satyr'ları hemen kuzeyindeki kampı tutuyor. {npc:222478} satyr kampında tutsak: onu serbest bırak ve dışarı çıkar.",
	-- {npc:222478} Sentinel Keldara Sunblade
	["{npc:222478}, in the camp"] = "{npc:222478}, kampta",

	-- Step 7: The western shore
	["The western shore"] = "Batı kıyısı",
	-- plural, as words: Spitelash Warriors = {npc:6190} Spitelash Warrior
	["The Spitelash Warriors (46-47) and Screamers (47-48) hold the western shore north-east of the satyrs."] = "Spitelash Warrior'lar (46-47) ve Screamer'lar (47-48), satyr'ların kuzeydoğusundaki batı kıyısını tutuyor.",

	-- Step 8: Talrendis Point
	-- {area:3137} Talrendis Point
	["Back south-west to {area:3137}."] = "Güneybatıya, {area:3137}'e geri dön.",
	-- {npc:239822} Commander Truesong · {quest:88809} Preserving Eldarath · {zone:1447} Azshara
	["{npc:239822}: {quest:88809}, done on this guide's second {zone:1447} pass"] = "",
	-- {npc:239822} Commander Truesong · {quest:88821} Making Contact · {npc:239831} Saria Fairmoon · {area:1228} Shattered Strand
	["{npc:239822}: {quest:88821}, for {npc:239831} on the {area:1228}"] = "",
	-- {npc:239822} Commander Truesong · {quest:92345} Beneath Nordrassil · {npc:4217} Mathrengyl Bearwalker · {zone:1457} Darnassus · {zone:1448} Felwood
	["{npc:239822}: {quest:92345}, for {npc:4217} in {zone:1457}, on the {zone:1448} guide: keep it"] = "{npc:239822}: {quest:92345}, {zone:1448} rehberinde, {zone:1457}'taki {npc:4217} için: elinde tut",
	-- {npc:240482} Berdun Cliffbrew · {quest:89013} Gettin' Buzzed
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["{npc:240482}: {quest:89013}, Honey Wasps north of the camp"] = "",

	-- Step 10: Honey Wasps
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["Honey Wasps"] = "",
	-- {area:3137} Talrendis Point · {item:238503} Wild Honey
	-- plural, as words: Honey Wasps = {npc:236028} Honey Wasp
	["The Honey Wasps (47-49) swarm the hills north of {area:3137}: knock down the hives and kill the wasps for {item:238503}."] = "",

	-- Step 11: Talrendis Point
	-- {npc:240482} Berdun Cliffbrew · {area:3137} Talrendis Point
	["Back south to {npc:240482} at {area:3137}."] = "",

	-- Step 12: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {area:1228} Shattered Strand
	["Ride east across the hills to {npc:239831} overlooking the {area:1228}."] = "",

	-- Step 13: Sesspira's Hoard and the Ruins of Eldarath
	-- {object:524759} Sesspira's Hoard · {area:1221} Ruins of Eldarath
	["{object:524759} and the {area:1221}"] = "",
	-- {area:1221} Ruins of Eldarath · {object:524759} Sesspira's Hoard · {quest:3449} Arcane Runes · {npc:239822} Commander Truesong · {npc:239939} Lord Sarthiss
	-- plural, as words: Eldarath Relics = {item:280608} Eldarath Relic
	["Ride west into the {area:1221}: grab {object:524759} among the eastern ruins, take rubbings of the three {quest:3449}, and gather {npc:239822}'s Eldarath Relics from the Spitelash naga (50-51) while you are here (leave {npc:239939} for the return pass at 51+)."] = "",
	-- {item:280608} Eldarath Relic
	["{item:280608}, from the Spitelash naga"] = "",

	-- Step 14: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon
	["Back east to {npc:239831}."] = "",

	-- Step 15: Southridge Beach and Rune of Sael'hai
	-- {area:1231} Southridge Beach · {object:149483} Rune of Sael'hai
	["{area:1231} and {object:149483}"] = "",
	-- {quest:88884} Highborne Tablets · {npc:239831} Saria Fairmoon
	["The three {quest:88884} lie in the ruins along the beach south of {npc:239831}, and the fourth Arcane Rune stands just west of the southern tablet."] = "",

	-- Step 16: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {quest:89037} Murloc Thieves · {zone:1428} Burning Steppes
	["Back north to {npc:239831}: hold {quest:89037} for the return pass after the {zone:1428}."] = "",
	-- {quest:89037} Murloc Thieves · {npc:239971} Razorgill
	["{quest:89037}: {npc:239971} waits for the return pass"] = "",

	-- Step 17: Ravencrest Monument
	-- {zone:1447} Azshara · {npc:8392} Pilot Xiggs Fuselighter · {item:10444} Standard Issue Flare Gun · {zone:1455} Ironforge
	-- was: ["Swim to the small island off the southern tip of {zone:1447}. If {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "{zone:1447}'nın güney ucunun açığındaki küçük adaya yüz. {npc:8392} orada değilse ona işaret vermek için {item:10444} ateşle ve inmesini bekle."
	["Swim to the small island off the southern tip of {zone:1447}: if {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land. Then hearth to {zone:1455}."] = "",
	-- {quest:3461} Return to Tymor · {zone:1455} Ironforge
	["{quest:3461}: handed in immediately on arrival in {zone:1455}"] = "",

	-- Step 18: To Ironforge
	-- {zone:1455} Ironforge
	["To {zone:1455}"] = "{zone:1455}'a",
	-- {zone:1455} Ironforge · {zone:1425} Hinterlands · {zone:1447} Azshara
	-- was: ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "Hearthstone'un {zone:1455}'a bağlı ({zone:1425} rehberi onu oraya bağlatır): Un'Goro'dan Hearthstone ile hana dön."
	["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from {zone:1447}."] = "",
	-- {zone:1455} Ironforge
	["{zone:1455} inn"] = "{zone:1455} hanı",

	-- Step 19: Tymor
	-- {quest:3449} Arcane Runes · {npc:8507} Tymor · {object:32362} Mystic Ward
	["Hand {quest:3449}' follow-up to {npc:8507} in the {object:32362} right before picking up class quests and training."] = "",

	-- Step 20: Mystic Ward
	-- {npc:11406} High Priest Rohan · {npc:8405} Ogtinc · {zone:1447} Azshara
	["{npc:11406}: for {npc:8405} in {zone:1447}, at the end of this guide: keep it"] = "{npc:11406}: bu rehberin sonunda, {zone:1447}'daki {npc:8405} için: elinde tut",
	-- {npc:7312} Dink · {npc:8395} Sanath Lim-yo · {zone:1447} Azshara
	["{npc:7312}, the mage trainer: for {npc:8395} in {zone:1447}, at the end of this guide: keep it"] = "Mage eğitmeni {npc:7312}: bu rehberin sonunda, {zone:1447}'daki {npc:8395} için: elinde tut",

	-- Step 22: Royal Historian Archesonus
	-- {object:171709} High Seat
	["Archesonus stands beside King Magni in the {object:171709}."] = "Archesonus, {object:171709}'te King Magni'nin yanında duruyor.",

	-- Step 23: Royal Historian Archesonus
	-- {quest:3701} The Smoldering Ruins of Thaurissan · {npc:8978} Thauris Balgarr · {zone:1428} Burning Steppes
	-- plural, as words: War Reavers = {npc:7039} War Reaver
	["{quest:3701} is a group quest at this level: its relics stand among War Reavers and Firewalkers of 53-55, with {npc:8978} (57) close by, two to five over you, and the route has no later {zone:1428} visit. Grouping up is encouraged, look for people to do it with. Skip it if you are alone."] = "{quest:3701} bu seviyede bir grup görevi: kalıntıları 53-55 seviyesindeki War Reaver ve Firewalker'ların arasında, yakınlarında da {npc:8978} (57) var; senden iki ila beş seviye yüksekler ve rotada daha sonra {zone:1428} ziyareti yok. Grup kurman önerilir, birlikte yapacak oyuncular ara. Yalnızsan atla.",
	-- {zone:1428} Burning Steppes
	["The relics are in the {zone:1428}: keep it"] = "Kalıntılar {zone:1428} bölgesinde: elinde tut",

	-- Step 24: Fly to Thelsamar
	-- {area:144} Thelsamar
	["Fly to {area:144}"] = "{area:144}'a uç",
	-- {zone:1455} Ironforge
	["{zone:1455} flight master"] = "{zone:1455} uçuş ustası",

	-- Step 27: Fly to Ironforge
	-- {area:1537} Ironforge
	["Fly to {area:1537}"] = "{area:1537}'a uç",
	-- {area:144} Thelsamar
	["{area:144} flight master"] = "{area:144} uçuş ustası",

	-- Step 29: Fly to Aerie Peak
	-- {area:348} Aerie Peak
	["Fly to {area:348}"] = "{area:348}'e uç",

	-- Step 30: The Super Snapper FX
	-- {item:9328} Super Snapper FX · {zone:1425} Hinterlands · {area:307} Overlook Cliffs
	["Gammerita need not die: target her and use the {item:9328}. She is a level 48 elite, so keep your distance.\nGammerita walks the {zone:1425} shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Gammerita'yı öldürmen gerekmez: onu hedef al ve {item:9328} kullan. 48. seviye bir elit, o yüzden mesafeni koru.\nGammerita, {area:307}'in altındaki {zone:1425} kıyısında, okun gösterdiği yerden güneye yaklaşık 75,66'ya ve kuzeye yaklaşık 82,52'ye kadar dolaşıyor: okun gösterdiği yerde değilse kıyıyı takip et.",
	-- {item:9328} Super Snapper FX
	["the {item:9328} on Gammerita: no kill"] = "Gammerita'ya {item:9328} kullan: öldürmek yok",

	-- Step 31: Fly to Nethergarde Keep
	-- {area:1438} Nethergarde Keep
	["Fly to {area:1438}"] = "{area:1438}'e uç",
	-- {area:348} Aerie Peak
	["{area:348} flight master"] = "{area:348} uçuş ustası",

	-- Step 35: Ambassador Ardalan
	-- {area:1438} Nethergarde Keep
	["Ardalan is inside {area:1438}."] = "Ardalan, {area:1438} içinde.",
	-- {quest:2990} Thadius Grimshade
	["{quest:2990}, at the top of the keep"] = "{quest:2990}, kalenin en üstünde",
	-- {npc:8022} Thadius Grimshade · {item:9471} Nekrum's Medallion · {area:978} Zul'Farrak
	["{npc:8022}' next task, {item:9471}, is a {area:978} quest: skip it."] = "{npc:8022}'in sonraki görevi {item:9471}, bir {area:978} görevi: atla.",
	-- {npc:3546} Bernie Heisten · {quest:87295} Deflective Surface
	["{npc:3546}: {quest:87295}, the scales come from the basilisks ahead"] = "{npc:3546}: {quest:87295}; pullar ileride karşılaşacağın basilisk'lerden düşer",

	-- Step 36: Swamp of Sorrows
	-- {zone:1419} Blasted Lands · {zone:1435} Swamp of Sorrows · {npc:10996} Fallen Hero · {area:75} Stonard
	["Ride north out of the {zone:1419} into the {zone:1435}: the {npc:10996} stands by the road from the {zone:1419}. Keep clear of {area:75}, the Horde town to the north-east."] = "{zone:1419} bölgesinden kuzeye, {zone:1435} bölgesine git: {npc:10996}, {zone:1419} bölgesinden gelen yolun kenarında duruyor. Kuzeydoğudaki Horde kasabası {area:75}'dan uzak dur.",

	-- Step 37: Fallen Hero of the Horde
	-- was: ["Listen to his tale, then ride back south to Kum'isha."] = "Hikâyesini dinle, sonra güneye, Kum'isha'ya geri dön."
	["Listen to his tale, then ride back south to the bloodmages."] = "",

	-- Step 38: Back to the Blasted Lands
	-- {zone:1419} Blasted Lands
	["Back to the {zone:1419}"] = "{zone:1419} bölgesine dönüş",

	-- Step 39: Blasted Lands: kill these as you meet them
	-- {zone:1419} Blasted Lands
	["{zone:1419}: kill these as you meet them"] = "{zone:1419}: bunları karşına çıktıkça öldür",
	-- {zone:1419} Blasted Lands · {npc:5982} Black Slayer · {npc:221740} Calefactus the Unleashed · {npc:247015} Vek'zol · {npc:8301} Clack the Reaver · {npc:8298} Akubar the Seer · {area:1440} Serpent's Coil · {item:8244} Flawless Draenethyst Sphere
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang · Scorpok Stingers = {npc:5988} Scorpok Stinger · Ashmane Boars = {npc:5992} Ashmane Boar · Redstone Basilisks = {npc:5990} Redstone Basilisk · Snickerfang Matriarchs = {npc:272386} Snickerfang Matriarch
	["Ride back south into the {zone:1419} for the bloodmages' beasts: Starving Snickerfangs roam the dry hills south of the bloodmages' camp, Scorpok Stingers scuttle across the middle of the north and {npc:5982} vultures circle over all of it. Ashmane Boars and Redstone Basilisks share the slopes south-west of the keep.\nCareful: two elites roam here: {npc:221740} (50) in the middle of the zone around 44,34, and {npc:247015} (55) on the ridge around 39,32. When you see one, hunt somewhere else.\nCareful: {npc:8301} (53, a rare scorpid) walks the north around 47,36, {npc:8298} (54, rare) the middle around 45,48, and Snickerfang Matriarchs (60) roam the ground east of here, between Kum'isha's hill and the {area:1440} (about 54-62, 31-47): give them room.\nAny mob here may drop a {item:8244}: keep it for Kum'isha."] = "Bloodmage'lerin istediği hayvanlar için güneye, {zone:1419} bölgesine geri dön: Starving Snickerfang'ler bloodmage kampının güneyindeki kuru tepelerde dolaşıyor, Scorpok Stinger'lar kuzeyin ortasında koşuşturuyor ve {npc:5982} akbabaları her yerin üzerinde daireler çiziyor. Ashmane Boar ve Redstone Basilisk'ler kalenin güneybatısındaki yamaçları paylaşıyor.\nDikkat: burada iki elit dolaşıyor: bölgenin ortasında, yaklaşık 44,34 civarında {npc:221740} (50) ve yaklaşık 39,32 civarındaki sırtta {npc:247015} (55). Birini görürsen başka yerde avlan.\nDikkat: {npc:8301} (53, nadir bir scorpid) kuzeyde yaklaşık 47,36 civarında, {npc:8298} (54, nadir) ortada yaklaşık 45,48 civarında dolaşıyor; Snickerfang Matriarch'lar (60) ise buranın doğusunda, Kum'isha'nın tepesi ile {area:1440} arasında (yaklaşık 54-62, 31-47) geziniyor: onlardan uzak dur.\nBuradaki herhangi bir yaratık {item:8244} düşürebilir: Kum'isha için sakla.",
	-- {item:8244} Flawless Draenethyst Sphere
	["{item:8244}, a rare drop"] = "{item:8244}, nadir düşer",
	-- {item:280181} Redstone Basilisk Scale
	-- plural, as words: Redstone Basilisks = {npc:5990} Redstone Basilisk
	["{item:280181}, from the Redstone Basilisks south-west of the keep"] = "",

	-- Step 40: Kum'isha the Collector
	-- {area:2517} Rise of the Defiler · {zone:1419} Blasted Lands · {npc:7664} Razelikh the Defiler · {spell:2691} Mana Burn · {spell:8255} Strong Cleave · {object:141891} Razelikh's Tear · {spell:10854} Flames of Chaos · {npc:247015} Vek'zol
	-- plural, as words: Imperfect Draenethyst Fragments = {item:10593} Imperfect Draenethyst Fragment
	["Kum'isha waits at the {area:2517}, the hill south-west of the keep. The {zone:1419} mobs on the way drop the Imperfect Draenethyst Fragments; bring her what you have. Come at her hill straight from the keep, along the road, and leave by the same way.\nCareful: Felcular, {npc:7664} and Ilifar are all level 60 elites. Razelikh casts {spell:2691}, {spell:8255} and Decimate, and as its health drops it adds {object:141891}, {spell:10854} and then Enrage at 15%.\nCareful: {npc:247015}, a level 55 elite, stands by Kum'isha's hill (about 50,35) and to the west (about 39,32), and the Dreadmaul and Shadowsworn camps around it are 53-55: take the fragments from the mobs on the way from the keep, not beside him."] = "Kum'isha, kalenin güneybatısındaki tepe olan {area:2517}'da bekliyor. Yoldaki {zone:1419} yaratıkları Imperfect Draenethyst Fragment düşürür; elindekileri ona getir. Tepesine doğrudan kaleden, yol boyunca gel ve aynı yoldan ayrıl.\nDikkat: Felcular, {npc:7664} ve Ilifar'ın hepsi 60. seviye elit. Razelikh {spell:2691}, {spell:8255} ve Decimate kullanır; canı azaldıkça bunlara {object:141891}, {spell:10854} ve %15'te Enrage ekler.\nDikkat: 55. seviye elit {npc:247015}, Kum'isha'nın tepesinin yanında (yaklaşık 50,35) ve batısında (yaklaşık 39,32) duruyor; çevresindeki Dreadmaul ve Shadowsworn kampları 53-55: parçaları onun yanında değil, kaleden gelirken yoldaki yaratıklardan topla.",
	-- {npc:7363} Kum'isha the Collector
	["{npc:7363} walks around here: look inside the circle on the map"] = "{npc:7363} burada dolaşıyor: haritadaki dairenin içine bak",

	-- Step 41: The bloodmages
	["The bloodmages"] = "Bloodmage'ler",
	-- {zone:1419} Blasted Lands
	["Ride north-west to the bloodmages' camp beside the road into the {zone:1419}."] = "",
	["The bloodmages' second tier pays for the same parts with a buff item and no experience: skip it."] = "Bloodmage'lerin ikinci kademe görevleri aynı parçalar için XP vermeden yalnızca bir buff eşyası verir: atla.",

	-- Step 42: Nethergarde Keep
	-- {area:1438} Nethergarde Keep · {npc:3546} Bernie Heisten · {area:2418} Morgan's Vigil
	["Back to {area:1438} to hand {npc:3546} his basilisk scales and fly north to {area:2418}."] = "",

	-- Step 43: Fly to Morgan's Vigil
	-- {area:2418} Morgan's Vigil
	["Fly to {area:2418}"] = "{area:2418}'e uç",
	-- {area:1438} Nethergarde Keep
	["{area:1438} flight master"] = "{area:1438} uçuş ustası",

	-- Step 44: Fly to Lakeshire
	-- {area:69} Lakeshire
	["Fly to {area:69}"] = "{area:69}'a uç",

	-- Step 45: Morgan's Vigil flight master
	-- {area:2418} Morgan's Vigil
	["{area:2418} flight master"] = "{area:2418} uçuş ustası",
	-- {area:69} Lakeshire · {zone:1428} Burning Steppes · {area:2418} Morgan's Vigil
	["Ride east out of {area:69} and up the pass into the {zone:1428}: {area:2418} stands at the top."] = "{area:69}'dan doğuya çık ve geçitten yukarı, {zone:1428} bölgesine tırman: {area:2418} tepede.",

	-- Step 46: Morgan's Vigil
	-- {area:2418} Morgan's Vigil · {area:249} Dreadmaul Rock · {area:251} Flame Crest
	["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge. Take {area:249} now and clear {area:251}'s broodlings on the way west first."] = "",

	-- Step 47: Flame Crest
	-- {area:251} Flame Crest
	["Follow the road west, then climb north to the goblin camp on {area:251}."] = "Yolu batıya doğru takip et, sonra kuzeye, {area:251} üzerindeki goblin kampına tırman.",

	-- Step 48: Ruins of Thaurissan: kill these as you meet them
	-- {area:250} Ruins of Thaurissan
	["{area:250}: kill these as you meet them"] = "{area:250}: bunları karşına çıktıkça öldür",
	-- {item:12284} Draco-Incarcinatrix 900 · {npc:7047} Black Broodling · {area:251} Flame Crest · {npc:8981} Malfunctioning Reaver · {npc:7040} Black Dragonspawn
	["Use the {item:12284} on a {npc:7047} on the slopes east of {area:251} just before it dies, then loot the essence it leaves.\nCareful: a {npc:8981} (level 56, rare) walks the slopes by the broodlings, Volchan (60, a rare fire elemental) roams the hills east of {area:251}, and the {npc:7040} and Wyrmkin around them are elite: use the Incarcinatrix on a broodling at the edge and look around before each pull."] = "{area:251}'in doğusundaki yamaçlarda bir {npc:7047} ölmeden hemen önce üzerinde {item:12284} kullan, sonra geride bıraktığı özü topla.\nDikkat: broodling'lerin yanındaki yamaçlarda bir {npc:8981} (seviye 56, nadir) dolaşıyor, {area:251}'in doğusundaki tepelerde Volchan (60, nadir bir ateş elementali) geziyor ve çevrelerindeki {npc:7040} ile Wyrmkin'ler elit: Incarcinatrix'i kenardaki bir broodling'e kullan ve her çekişten önce etrafına bak.",

	-- Step 49: Ruins of Thaurissan
	-- {area:250} Ruins of Thaurissan · {area:251} Flame Crest · {npc:8978} Thauris Balgarr · {object:147516} Dark Iron
	-- plural, as words: War Reavers = {npc:7039} War Reaver · Thaurissan Firewalkers = {npc:7037} Thaurissan Firewalker
	["The relics are the carved stones scattered through the {area:250} around {area:251}: click them until the information is recovered. Take the ones on the ruins' southern edge, nearest {area:251}.\nCareful: the ruins' War Reavers and Thaurissan Firewalkers are 53-55, and {npc:8978} (57) holds the {object:147516} camp south-west of {area:251}: take the relics at the edge of the ruins, pull one at a time, and keep away from the camp."] = "Kalıntılar, {area:251} çevresinde {area:250} boyunca dağılmış oyma taşlar: bilgi tamamlanana kadar onlara tıkla. Harabelerin güney kenarında, {area:251}'e en yakın olanları seç.\nDikkat: harabelerdeki War Reaver ve Thaurissan Firewalker'lar 53-55, {npc:8978} (57) ise {area:251}'in güneybatısındaki {object:147516} kampını tutuyor: kalıntıları harabelerin kenarından al, tek tek çek ve kamptan uzak dur.",

	-- Step 50: Flame Crest
	-- {quest:4808} Felnok Steelspring · {area:2255} Everlook · {zone:1452} Winterspring
	["Ends with {quest:4808} in {area:2255}, {zone:1452}: keep it"] = "{zone:1452} bölgesinde, {area:2255}'ta {quest:4808} ile biter: elinde tut",

	-- Step 51: Cyrus Therepentous
	-- {npc:9459} Cyrus Therepentous · {item:10569} Hoard of the Black Dragonflight · {zone:1427} Searing Gorge · {item:10575} Black Dragonflight Molt
	-- plural, as words: Frenzied Black Drakes = {npc:9461} Frenzied Black Drake
	-- was: ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "{zone:1427}'dan getirdiğin {item:10569}'ı aç ve içinden {item:10575} al, sonra {npc:9459} ile konuşup yaptıklarının kanıtını getirdiğini söyle: savaşacak bir drake yok.\nDikkat: Volchan (60, nadir bir ateş elementali) {npc:9459}'un mağarasının çevresindeki tepelerde dolaşıyor: ortalıktaysa geçip gitmesini bekle."
	["Approach {npc:9459}'s cave from the north-west slope and slip straight inside without pulling the Frenzied Black Drakes (54, elite) outside. Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "",
	["Below ground"] = "Yer altında",
	-- {item:10575} Black Dragonflight Molt
	["{item:10575}, from the hoard"] = "{item:10575}, hazineden",

	-- Step 53: A Taste of Flame
	-- {npc:9461} Frenzied Black Drake
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:9461} is a level 54 elite: most classes solo it at level 56, but you may need help. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:9461} 54. seviye bir elit: çoğu sınıf onu 56. seviyede tek başına keser, ama yardıma ihtiyacın olabilir. Yalnızsan atla.",

	-- Step 55: Dreadmaul Rock
	-- {area:249} Dreadmaul Rock · {npc:9602} Hahk'Zor · {npc:9604} Gorgon'och
	-- plural, as words: Firegut Ogres = {npc:7033} Firegut Ogre · Escaped Core Hounds = {npc:227746} Escaped Core Hound
	-- was: ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52: take the ogres on the near side first and pull the Brutes one at a time.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull.\nCareful: the Firegut chiefs {npc:9602} and {npc:9604} (54) stand on the rock's east side among the Brutes: leave them be."] = "Firegut ogre'ları Vigil'in kuzeyindeki büyük kayayı tutuyor; Brute'lar kayanın doğu tarafında.\nDikkat: Firegut Ogre'lar 50, Ogre Mage'ler 51, ama kayanın doğu tarafındaki Brute'lar 52: önce yakın taraftaki ogre'ları hallet ve Brute'ları tek tek çek.\nDikkat: Escaped Core Hound'lar (seviye 60) Steppes'te dolaşıyor, birkaçı {area:249}'un batı ve güney yamaçlarında: ogre'ları kayanın üzerinde çek ve her çekişten önce etrafına bak.\nDikkat: Firegut şefleri {npc:9602} ve {npc:9604} (54) kayanın doğu tarafında, Brute'ların arasında duruyor: onlara dokunma."
	["Ride back south-east to {area:249}: the Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52-53: take the ogres on the near side first and pull the Brutes one at a time.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull.\nCareful: the Firegut chiefs {npc:9602} and {npc:9604} (54) stand on the rock's east side among the Brutes: leave them be."] = "",
	-- {npc:7034} Firegut Ogre Mage
	["{npc:7034}, below ground"] = "{npc:7034}, yerin altında",

	-- Step 56: Morgan's Vigil
	["Ride back east along the road to the Vigil."] = "Yol boyunca doğuya, Vigil'e geri dön.",
	-- {npc:9177} Oralius · {npc:9176} Gor'tesh · {area:254} Blackrock Mountain
	-- plural, as words: Blackrock Medallions = {item:11467} Blackrock Medallion
	["{npc:9177}' next tasks ({npc:9176}, and fifty Blackrock Medallions) send you among the Blackrock orcs of 55-58 at the foot of {area:254}: skip them."] = "{npc:9177}'un sonraki görevleri ({npc:9176} ve elli Blackrock Medallion) seni {area:254}'ın eteklerindeki 55-58 seviyesindeki Blackrock Orc'larının arasına gönderiyor: atla.",

	-- Step 58: Royal Historian Archesonus
	-- {object:171709} High Seat
	["Archesonus stands beside King Magni in the {object:171709}: the relics you read in the Steppes are his."] = "Archesonus, {object:171709}'te King Magni'nin yanında duruyor: Steppes'te okuduğun kalıntılar onun görevi için.",

	-- Step 59: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",

	-- Step 62: Fly to Talrendis Point
	-- {area:3137} Talrendis Point
	["Fly to {area:3137}"] = "",
	-- {area:442} Auberdine · {area:3137} Talrendis Point · {zone:1447} Azshara · {zone:1448} Felwood · {zone:1457} Darnassus
	-- was: ["The boat lands in {area:442}: fly straight on to {area:415}. Erelas, Jenal and Gracina take their deliveries on the {zone:1448} guide's {zone:1457} stop, which goes there anyway."] = "Gemi {area:442}'e yanaşır: doğrudan {area:415}'a uç. Erelas, Jenal ve Gracina teslimatlarını {zone:1448} rehberinin zaten oraya giden {zone:1457} durağında alır."
	["The boat lands in {area:442}: fly straight to {area:3137} in {zone:1447}. Erelas, Jenal and Gracina take their deliveries on the {zone:1448} guide's {zone:1457} stop, which goes there anyway."] = "",
	-- {area:442} Auberdine
	["{area:442} flight master"] = "{area:442} uçuş ustası",

	-- Step 64: Ogtinc
	-- {area:3137} Talrendis Point · {npc:8405} Ogtinc · {area:1224} Bear's Head
	-- was: ["Ride north-east from the shrine: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "Tapınaktan kuzeydoğuya git: {npc:8405}, yolun yukarısındaki tepelerde, {area:1224}'de kamp kurmuş."
	["Ride north-east from {area:3137}: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "",

	-- Step 65: Sanath Lim-yo
	-- {npc:8395} Sanath Lim-yo · {npc:8379} Archmage Xylem
	["Get off your mount before you talk to {npc:8395}: he teleports you up to {npc:8379}'s tower on the cliff above his camp."] = "{npc:8395} ile konuşmadan önce bineğinden in: seni kampının yukarısındaki uçurumda bulunan {npc:8379}'in kulesine ışınlar.",

	-- Step 66: Archmage Xylem
	["The apprentice at the top of the tower sends you back down."] = "Kulenin tepesindeki çırak seni tekrar aşağı gönderir.",
	-- {area:1220} Thalassian Base Camp · {npc:8420} Kim'jael
	["The blood elves are at the {area:1220}, on the way to {npc:8420}"] = "Blood elf'ler, {npc:8420}'e giden yol üzerindeki {area:1220}'te",

	-- Step 67: Lord Sarthiss
	-- {npc:239939} Lord Sarthiss · {area:1221} Ruins of Eldarath
	["{npc:239939} (52) stands in the {area:1221}, south-west of the Myrmidons: pull him alone."] = "",

	-- Step 68: Ekkal
	-- {npc:235903} Ekkal · {npc:8420} Kim'jael
	["{npc:235903} camps by the road north to {npc:8420}: his satyrs are in {npc:8420}'s camp."] = "{npc:235903}, {npc:8420}'e kuzeye giden yolun kenarında kamp kurmuş: istediği satyr'lar {npc:8420}'in kampında.",

	-- Step 69: Mosshoof Coursers
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["Mosshoof Coursers"] = "Mosshoof Coursers",
	-- {area:1224} Bear's Head · {area:1219} Legashi Encampment
	-- plural, as words: Mosshoof Coursers = {npc:8761} Mosshoof Courser
	["The nearest Mosshoof Coursers graze the hills north-east of the {area:1224}, toward the {area:1219}; a larger herd roams the open ground to the south.\nCareful: the Mosshoof Coursers are 52-53: pull them one at a time from the herd's edge."] = "En yakın Mosshoof Courser'lar {area:1224}'in kuzeydoğusundaki tepelerde, {area:1219}'a doğru otluyor; daha büyük bir sürü güneydeki açık arazide dolaşıyor.\nDikkat: Mosshoof Courser'lar 52-53: onları sürünün kenarından tek tek çek.",

	-- Step 72: Kim'jael
	-- {npc:8420} Kim'jael · {area:1219} Legashi Encampment · {area:1220} Thalassian Base Camp · {npc:6647} Magister Hawkhelm · {npc:235903} Ekkal
	-- plural, as words: Blackmaw Thralls = {npc:250023} Blackmaw Thrall · Blood Elf Surveyors = {npc:6198} Blood Elf Surveyor · Legashi Soulstealers = {npc:236867} Legashi Soulstealer
	-- was: ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "{npc:8420}, kuzeydeki {area:1219}'ta kamp kurmuş; ekipmanı hemen güneydoğusundaki {area:1220}'in her yerine dağılmış.\nDikkat: Blood Elf Surveyor'lar 51-52, Reclaimer'lar 52-53 ve aralarında {npc:6647} (53) var: ekipmanı kampın kenarından al ve elf'leri tek tek çek.\n{npc:235903}'ın istediği satyr, rogue ve hellcaller'lar (51-53), {npc:8420}'in kampının çevresindeki Legashi'lerdir; daha doğudaki Legashi Soulstealer, Hellraiser ve Blackguard'lar (53) bu göreve dahil değil: onların batısında kal."
	["{npc:8420} camps at the {area:1219} in the north; his equipment lies in crates across the {area:1220} just south-east of him. Take crates from the middle and eastern edge of the camp and watch for Blackmaw Thralls (55-57, elite) along its borders.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s western camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "",
	-- {item:20028} Glittering Dust
	["{item:20028}, from the blood elf surveyors and reclaimers"] = "{item:20028}, blood elf surveyor ve reclaimer'lardan",

	-- Step 73: Shattered Strand
	-- {area:1228} Shattered Strand · {npc:8420} Kim'jael
	-- plural, as words: Spitelash Myrmidons = {npc:6196} Spitelash Myrmidon
	["Ride south along the {area:1228}: Spitelash Myrmidons (50-51) and Sirens (50-52) here drop {npc:8420}'s rune. Stay on the central beach away from the higher-level naga on the southern island."] = "",

	-- Step 75: Ekkal
	-- {npc:235903} Ekkal
	-- was: ["On the road back south, {npc:235903} takes the satyrs."] = "Güneye dönüş yolunda {npc:235903} satyr görevini teslim alır."
	["On the road back south-west, {npc:235903} takes the satyrs."] = "",

	-- Step 76: Razorgill
	-- {area:1229} Tower of Eldara · {npc:239971} Razorgill · {item:238385} Memory Crystal
	["Ride east to the coast near the {area:1229}: {npc:239971} (52) leads the murlocs there and drops the {item:238385}. Pull him alone at full health."] = "",

	-- Step 77: Saria Fairmoon
	-- {npc:239831} Saria Fairmoon · {item:238385} Memory Crystal
	["Ride back south-west to {npc:239831} with the {item:238385}. Skip A Monumental Task: its relic sits beside level 54-55 Spitelash Enchantresses on the southern island."] = "",

	-- Step 78: Ichor of Undeath
	-- {item:7972} Ichor of Undeath · {npc:7864} Lingering Highborne
	["{item:7972}: the {npc:7864}, about 10%"] = "{item:7972}: {npc:7864}, yaklaşık %10",

	-- Step 79: Sanath Lim-yo
	-- {npc:8395} Sanath Lim-yo
	["Ride back west to {npc:8395}'s camp and get off your mount: he teleports you up to Xylem again."] = "Batıya, {npc:8395}'nun kampına geri dön ve bineğinden in: seni yine Xylem'in yanına ışınlar.",

	-- Step 81: The Temple of Zin-Malor
	-- {area:1223} Temple of Zin-Malor
	["The {area:1223}"] = "{area:1223}",
	-- {area:1223} Temple of Zin-Malor · {npc:8395} Sanath Lim-yo
	-- plural, as words: Spitelash Sirens = {npc:6195} Spitelash Siren
	["The Spitelash Sirens wander the ruins and the beach around the {area:1223}, just south of {npc:8395}. Only the Sirens carry the coral, not the Screamers."] = "Spitelash Siren'ler, {npc:8395}'nun hemen güneyinde, {area:1223} çevresindeki harabelerde ve kumsalda dolaşıyor. Mercanı Screamer'lar değil, yalnızca Siren'ler taşır.",

	-- Step 82: Sanath Lim-yo
	-- {npc:8395} Sanath Lim-yo
	["Back north to {npc:8395}'s camp at the foot of the cliff and get off your mount: he teleports you up to Xylem again."] = "Kuzeye, uçurumun dibindeki {npc:8395}'nun kampına dön ve bineğinden in: seni yine Xylem'in yanına ışınlar.",

	-- Step 83: Archmage Xylem
	-- {npc:8395} Sanath Lim-yo
	["Back up through {npc:8395}'s teleport."] = "{npc:8395}'nun ışınlamasıyla tekrar yukarı çık.",
	-- {area:1417} Sunken Temple
	["Xylem's last task, Destroy Morphaz, is in the {area:1417}: skip it."] = "Xylem'in son görevi Destroy Morphaz, {area:1417} içinde: atla.",

	-- Step 85: Talrendis Point
	-- {area:3137} Talrendis Point · {zone:1448} Felwood
	["Back to Truesong at {area:3137}: {zone:1448}, the next guide, is a short ride west."] = "{area:3137}'teki Truesong'a geri dön: sonraki rehber olan {zone:1448}, binekle biraz batıda.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A {zone:1419} mob dropped a {item:8244}: Kum'isha pays for it too."] = "Bir {zone:1419} yaratığı {item:8244} düşürdü: Kum'isha onun karşılığını da verir.",
	-- ["Back north into {area:1438}: Connar, then Danneth again once he is home. {npc:3546} takes his scales here too."] = "Kuzeye, {area:1438}'e geri dön: önce Connar, sonra eve vardığında yine Danneth. {npc:3546} istediği pulları da burada alır.",
	-- ["Fly to {area:271}"] = "{area:271}'a uç",
	-- ["For {npc:10838} at {area:3197}, the next stop"] = "Bir sonraki durak olan {area:3197}'teki {npc:10838} için",
	-- ["For {npc:34365} in Alterac, on the Western & {zone:1423} guide's ride to {area:3197}: keep it"] = "Alterac'taki {npc:34365} için; Western & {zone:1423} rehberinde {area:3197}'e giderken uğranır: elinde tut",
	-- ["Hearth back to {zone:1455}'s inn."] = "Hearthstone ile {zone:1455} hanına dön.",
	-- ["Listen to his tale, then ride back south to Kum'isha."] = "Hikâyesini dinle, sonra güneye, Kum'isha'ya geri dön.",
	-- ["On the road back south, {npc:235903} takes the satyrs."] = "Güneye dönüş yolunda {npc:235903} satyr görevini teslim alır.",
	-- ["Open the {item:10569} from {zone:1427} for its {item:10575}, then tell {npc:9459} you bring proof of your deeds: no drake to fight.\nCareful: Volchan (60, a rare fire elemental) roams the hills around {npc:9459}'s cave: if he is about, wait for him to pass."] = "{zone:1427}'dan getirdiğin {item:10569}'ı aç ve içinden {item:10575} al, sonra {npc:9459} ile konuşup yaptıklarının kanıtını getirdiğini söyle: savaşacak bir drake yok.\nDikkat: Volchan (60, nadir bir ateş elementali) {npc:9459}'un mağarasının çevresindeki tepelerde dolaşıyor: ortalıktaysa geçip gitmesini bekle.",
	-- ["Ride back south to the camp."] = "Güneye, kampa geri dön.",
	-- ["Ride east from Kum'isha's hill to the mouth of the {area:1440} caverns, due south of {area:1438}: Danneth hides just inside.\nCareful: Snickerfang Matriarchs (60) roam the ground between Kum'isha's hill and the caverns: watch for them on the ride and go round them, there and back.\nCareful: Shadowsworn Cultists, Thugs and Adepts (51-52) guard the caves, and the deeper chambers hold {npc:7728} (55, elite) and {npc:7666} (58, elite): stay near the mouth, pull one at a time, and lead Danneth straight out.\nWalk him out of the caves and north to {area:1438}: Connar takes him there."] = "Kum'isha'nın tepesinden doğuya, {area:1438}'in tam güneyindeki {area:1440} mağaralarının ağzına git: Danneth hemen girişte saklanıyor.\nDikkat: Snickerfang Matriarch'lar (60) Kum'isha'nın tepesi ile mağaralar arasında dolaşıyor: giderken ve dönerken onlara dikkat et ve etraflarından dolaş.\nDikkat: Mağaraları Shadowsworn Cultist, Thug ve Adept'ler (51-52) koruyor; daha derindeki odalarda {npc:7728} (55, elit) ve {npc:7666} (58, elit) var: ağza yakın kal, tek tek çek ve Danneth'i doğrudan dışarı çıkar.\nOnu mağaralardan çıkarıp kuzeye, {area:1438}'e götür: Connar onu orada teslim alır.",
	-- ["Ride north from {area:271} into Alterac and west to the walls of {area:279}: {npc:34365} stands outside them. Her quest goes to {npc:266524} in {area:1438}, where this guide flies later."] = "{area:271}'dan kuzeye, Alterac'a, oradan batıya, {area:279}'ın surlarına git: {npc:34365} surların dışında duruyor. Görevi, bu rehberin daha sonra uçacağı {area:1438}'teki {npc:266524}'a gidiyor.",
	-- ["Ride north from {area:271} up the road through Alterac to {area:3197}."] = "{area:271}'dan kuzeye, Alterac'tan geçen yoldan {area:3197}'e git.",
	-- ["Ride north-east from the shrine: {npc:8405} camps at the {area:1224}, in the hills above the road."] = "Tapınaktan kuzeydoğuya git: {npc:8405}, yolun yukarısındaki tepelerde, {area:1224}'de kamp kurmuş.",
	-- ["Ride west out of the keep to the bloodmages' camp beside the road into the {zone:1419}."] = "Kaleden batıya, {zone:1419} bölgesine giden yolun kenarındaki bloodmage kampına git.",
	-- ["Skeletal Flayers and Slavering Ghouls (50) roam the fields north of the camp; all the Scourge here drop Scourgestones.\nCareful: These undead notice you from far away, and other undead nearby join the fight when one is pulled.\nCareful: The {npc:10411} (3 spawns, 15 min respawn) turns invisible when out of combat and calls in Rockwing Gargoyles once a fight starts."] = "Kampın kuzeyindeki tarlalarda Skeletal Flayer ve Slavering Ghoul'lar (50) dolaşıyor; buradaki tüm Scourge yaratıkları Scourgestone düşürür.\nDikkat: Bu ölümsüzler seni çok uzaktan fark eder ve biri çekildiğinde yakındaki diğer ölümsüzler de savaşa katılır.\nDikkat: {npc:10411} (3 doğma noktası, 15 dk'da yeniden doğar) savaş dışındayken görünmez olur ve savaş başlayınca Rockwing Gargoyle'ları çağırır.",
	-- ["Spitelash naga guard the {area:1221}."] = "{area:1221}'ı Spitelash naga'ları korur.",
	-- ["Swim to the small island off the southern tip of {zone:1447}. If {npc:8392} isn't there, fire your {item:10444} to signal him, and wait for him to land."] = "{zone:1447}'nın güney ucunun açığındaki küçük adaya yüz. {npc:8392} orada değilse ona işaret vermek için {item:10444} ateşle ve inmesini bekle.",
	-- ["The Firegut ogres hold the great rock north of the Vigil, with the Brutes on its east side.\nCareful: the Firegut Ogres are 50 and the Ogre Mages 51, but the Brutes on the rock's east side are 52: take the ogres on the near side first and pull the Brutes one at a time.\nCareful: Escaped Core Hounds (level 60) roam the Steppes, a few on the slopes west and south of {area:249}: pull the ogres on the rock itself and look around before each pull.\nCareful: the Firegut chiefs {npc:9602} and {npc:9604} (54) stand on the rock's east side among the Brutes: leave them be."] = "Firegut ogre'ları Vigil'in kuzeyindeki büyük kayayı tutuyor; Brute'lar kayanın doğu tarafında.\nDikkat: Firegut Ogre'lar 50, Ogre Mage'ler 51, ama kayanın doğu tarafındaki Brute'lar 52: önce yakın taraftaki ogre'ları hallet ve Brute'ları tek tek çek.\nDikkat: Escaped Core Hound'lar (seviye 60) Steppes'te dolaşıyor, birkaçı {area:249}'un batı ve güney yamaçlarında: ogre'ları kayanın üzerinde çek ve her çekişten önce etrafına bak.\nDikkat: Firegut şefleri {npc:9602} ve {npc:9604} (54) kayanın doğu tarafında, Brute'ların arasında duruyor: onlara dokunma.",
	-- ["The Spitelash naga of these ruins drop Truesong's Eldarath Relics. {npc:239939} (52) stands in the ruins of Eldarath, south-west of the Myrmidons: pull him alone."] = "Bu harabelerdeki Spitelash nagaları Truesong'un istediği Eldarath Relic'leri düşürür. {npc:239939} (52), Eldarath harabelerinde, Myrmidon'ların güneybatısında duruyor: onu tek başına çek.",
	-- ["The boat lands in {area:442}: fly straight on to {area:415}. Erelas, Jenal and Gracina take their deliveries on the {zone:1448} guide's {zone:1457} stop, which goes there anyway."] = "Gemi {area:442}'e yanaşır: doğrudan {area:415}'a uç. Erelas, Jenal ve Gracina teslimatlarını {zone:1448} rehberinin zaten oraya giden {zone:1457} durağında alır.",
	-- ["The {area:1221}"] = "{area:1221}",
	-- ["Tymor in {zone:1455}, on the {zone:1422} guide's {zone:1455} stop: keep it"] = "{zone:1455}'daki Tymor, {zone:1422} rehberinin {zone:1455} durağında: elinde tut",
	-- ["Your Hearthstone is set at {zone:1455} (the {zone:1425} guide binds it there): hearth back to the inn from Un'Goro."] = "Hearthstone'un {zone:1455}'a bağlı ({zone:1425} rehberi onu oraya bağlatır): Un'Goro'dan Hearthstone ile hana dön.",
	-- ["keep it: the {area:199} cauldron waits for the {zone:1422} guide"] = "elinde tut: {area:199} kazanı {zone:1422} rehberine kalıyor",
	-- ["{area:197}: kill these as you meet them"] = "{area:197}: bunları karşına çıktıkça öldür",
	-- ["{area:2418} sits in the south-east of the Steppes, at the top of the pass up from Redridge."] = "{area:2418}, Steppes'in güneydoğusunda, Redridge'den çıkan geçidin tepesinde.",
	-- ["{area:3197} first, then the {zone:1428} and the {zone:1419}, then {zone:1447}."] = "Önce {area:3197}, sonra {zone:1428} ve {zone:1419}, ardından {zone:1447}.",
	-- ["{area:3197} flight master"] = "{area:3197} uçuş ustası",
	-- ["{npc:10838} stands in the middle of the camp."] = "{npc:10838} kampın ortasında duruyor.",
	-- ["{npc:10877} rides around the city's ring on his ram: catch him as he passes."] = "{npc:10877} koçunun sırtında şehrin halkası boyunca dolaşıyor: geçerken yakala.",
	-- ["{npc:239822}: {quest:88809}, the relics drop from the naga of the {area:1221} ahead"] = "{npc:239822}: {quest:88809}; kalıntılar ilerideki {area:1221}'taki nagalardan düşer",
	-- ["{npc:266524}: {npc:266508} is in the {area:1440} caverns, on this loop"] = "{npc:266524}: {npc:266508}, bu turda uğrayacağın {area:1440} mağaralarında",
	-- ["{npc:8420} camps at the {area:1219} in the north; his equipment lies all over the {area:1220} just south-east of him.\nCareful: the Blood Elf Surveyors are 51-52 and the Reclaimers 52-53, with {npc:6647} (53) among them: take the equipment from the camp's edge and pull the elves one at a time.\n{npc:235903}'s satyrs, rogues and hellcallers (51-53) are the Legashi around {npc:8420}'s camp; the Legashi Soulstealers, Hellraisers and Blackguards (53) further east are not part of it: stay west of them."] = "{npc:8420}, kuzeydeki {area:1219}'ta kamp kurmuş; ekipmanı hemen güneydoğusundaki {area:1220}'in her yerine dağılmış.\nDikkat: Blood Elf Surveyor'lar 51-52, Reclaimer'lar 52-53 ve aralarında {npc:6647} (53) var: ekipmanı kampın kenarından al ve elf'leri tek tek çek.\n{npc:235903}'ın istediği satyr, rogue ve hellcaller'lar (51-53), {npc:8420}'in kampının çevresindeki Legashi'lerdir; daha doğudaki Legashi Soulstealer, Hellraiser ve Blackguard'lar (53) bu göreve dahil değil: onların batısında kal.",
}
