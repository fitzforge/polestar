-- Turkish (trTR): the guide forever/alliance/04-redridge-mountains (forever/alliance/04-redridge-mountains.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Stormwind
	-- {zone:1429} Elwynn Forest · {quest:174} Look to the Stars · {area:42} Darkshire · {item:4371} Bronze Tube · {npc:3133} Herble Baubbletump · {object:2096} Trade District
	["Train, then leave by the main gate and follow the road east through {zone:1429}.\n{quest:174} in {area:42} needs a {item:4371}. Its vendors keep only one or two, and {npc:3133} in {area:42} is nearly always sold out: buy one at the Auction House in the {object:2096} on your way out. An engineer can make one too."] = "Eğitim al, sonra ana kapıdan çık ve {zone:1429} boyunca doğuya giden yolu izle.\n{area:42}'daki {quest:174} görevi bir {item:4371} ister. Satıcılarında yalnızca bir iki tane bulunur ve {area:42}'daki {npc:3133}'ta neredeyse hep tükenmiştir: çıkarken {object:2096} içindeki Auction House'tan bir tane al. Engineering yapan biri de yapabilir.",
	["Your new spells"] = "Yeni büyülerin",
	-- {item:4371} Bronze Tube · {quest:174} Look to the Stars · {area:42} Darkshire
	["{item:4371}: the Auction House, for {quest:174} in {area:42}"] = "{item:4371}: {area:42}'daki {quest:174} görevi için Auction House'tan",
	-- {npc:1440} Milton Sheaf · {object:2117} Stormwind Keep
	["{npc:1440}, {object:2117}'s Royal Library"] = "",
	-- {npc:1440} Milton Sheaf · {quest:344} Brother Paxton · {area:24} Northshire Abbey
	["{npc:1440}: for {quest:344} in {area:24} on your way east"] = "",

	-- Step 2: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Polearms from {npc:11867} ({object:2096}, 1 gold); two-handers level a Warrior fastest."] = "Buradayken: {npc:11867}'den Polearms öğren ({object:2096}, 1 altın); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 3: Woo Ping
	-- {npc:11867} Woo Ping · {object:2096} Trade District
	["While you're here: learn Polearms from {npc:11867} ({object:2096}, 1 gold); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken: {npc:11867}'den Polearms öğren ({object:2096}, 1 altın); Hunter'ın yakın dövüş silahı çoğunlukla statları için taşınır ve en çok statı iki elli silahlar verir.",

	-- Step 4: Fly to Sentinel Hill
	-- {area:108} Sentinel Hill
	["Fly to {area:108}"] = "{area:108}'e uç",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 5: Half Pendant of Aquatic Endurance
	-- {area:108} Sentinel Hill · {object:177790} Strange Lockbox
	["Fly to {area:108} and head north-west to the coast: the {object:177790} lies on the sea floor off the shore. Then head east along the road through Elwynn."] = "{area:108}'e uç ve kuzeybatıya, kıyıya git: {object:177790} kıyının açığında deniz tabanında durur. Sonra Elwynn içinden geçen yol boyunca doğuya git.",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177790} Strange Lockbox
	["{item:15882}: the {object:177790}"] = "{item:15882}: {object:177790}",

	-- Step 6: Elwynn Forest
	-- {area:91} Tower of Azora
	["The {area:91}"] = "{area:91}",

	-- Step 7: Brother Paxton
	-- {area:24} Northshire Abbey · {npc:1440} Milton Sheaf · {quest:344} Brother Paxton
	["Quick stop north in {area:24} to hand {npc:1440}'s message to {quest:344} before heading east to Redridge."] = "",
	-- {quest:344} Brother Paxton · {area:24} Northshire Abbey
	["{quest:344}, inside {area:24}"] = "",
	-- {quest:345} Ink Supplies · {npc:341} Foreman Oslow · {area:69} Lakeshire
	["{quest:345}: for {npc:341} in {area:69}"] = "",

	-- Step 8: Theocritus
	["On the top floor"] = "En üst katta",

	-- Step 9: Henze Faulk
	-- {area:91} Tower of Azora · {area:86} Stone Cairn Lake · {npc:6172} Henze Faulk · {item:6866} Symbol of Life · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["On the road east, past the {area:91}, head north from the bridge to {area:86}. {npc:6172} lies south of the lake: use the {item:6866} on him. The Defias Rogue Wizards around him carry the {item:6846}."] = "Doğu yolunda {area:91} kulesini geçince köprüden kuzeye, {area:86} gölüne git. {npc:6172} gölün güneyinde yatar: onun üzerinde {item:6866} kullan. Çevresindeki Defias Rogue Wizard'larda {item:6846} var.",
	-- {item:6866} Symbol of Life · {npc:6172} Henze Faulk
	["Use the {item:6866} on {npc:6172}"] = "{npc:6172} üzerinde {item:6866} kullan",
	-- {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{item:6846}: Defias Rogue Wizards"] = "{item:6846}: Defias Rogue Wizard'lar",

	-- Step 10: Henze Faulk
	-- {npc:6172} Henze Faulk · {quest:1786} The Tome of Divinity · {area:86} Stone Cairn Lake · {item:6846} Defias Script
	-- plural, as words: Defias Rogue Wizards = {npc:474} Defias Rogue Wizard
	["{npc:6172} is already raised: take the next part of {quest:1786} from him, south of {area:86}. The Defias Rogue Wizards around him carry the {item:6846}."] = "{npc:6172} zaten diriltilmiş: {area:86} gölünün güneyinde ondan {quest:1786} görevinin sonraki bölümünü al. Çevresindeki Defias Rogue Wizard'larda {item:6846} var.",

	-- Step 11: Three Corners
	-- {area:1002} Three Corners · {zone:1431} Duskwood
	["The road east through Elwynn crosses into Redridge at {area:1002}, where the roads to Redridge, {zone:1431} and Elwynn meet: south to {zone:1431} first."] = "Elwynn içinden doğuya giden yol, Redridge, {zone:1431} ve Elwynn yollarının buluştuğu {area:1002} kavşağında Redridge'e geçer: önce güneye, {zone:1431}'a git.",

	-- Step 13: Darkshire
	-- {area:1002} Three Corners · {zone:1431} Duskwood · {area:42} Darkshire
	["Follow the road south from {area:1002} into {zone:1431}; {area:42} lies on the east side of the forest."] = "{area:1002} kavşağından güneye giden yolu izleyerek {zone:1431}'a gir; {area:42} ormanın doğu tarafında.",
	-- {npc:2409} Felicia Maline
	["{npc:2409}, at the north end of town"] = "{npc:2409}, kasabanın kuzey ucunda",
	-- {npc:265} Madame Eva
	["{npc:265}, in her house by the tavern; inside"] = "{npc:265}, meyhanenin yanındaki evinde; içeride",
	-- {npc:265} Madame Eva
	["{npc:265}, inside"] = "{npc:265}, içeride",
	-- {npc:6790} Innkeeper Trelayne
	["{npc:6790}, Scarlet Raven Tavern"] = "{npc:6790}, Scarlet Raven Tavern",
	-- {npc:267} Clerk Daltry
	["{npc:267}, in the town hall"] = "{npc:267}, belediye binasında",
	-- {npc:267} Clerk Daltry · {quest:66} The Legend of Stalvan · {zone:1436} Westfall · {area:20} Moonbrook · {zone:1431} Duskwood
	["{npc:267}: {quest:66}, the footlocker in {zone:1436}'s {area:20}, at the west end of your next {zone:1431} loop (the {zone:1431} guide)"] = "{npc:267}: {quest:66}, {zone:1436}'daki {area:20} içindeki sandık; bir sonraki {zone:1431} turunun batı ucunda ({zone:1431} rehberi)",
	-- {npc:264} Commander Althea Ebonlocke
	["{npc:264}, in the town hall"] = "{npc:264}, belediye binasında",
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, in the house behind the town hall"] = "{npc:268}, belediye binasının arkasındaki evde",
	-- {npc:633} Elaine Carevin
	["{npc:633}, at the south end of town; inside"] = "{npc:633}, kasabanın güney ucunda; içeride",
	-- {npc:633} Elaine Carevin · {npc:288} Jitters · {quest:163} Raven Hill
	["{npc:633}: {npc:288}, at {quest:163}"] = "{npc:633}: {quest:163} köyündeki {npc:288}",

	-- Step 14: Viktori Prism'Antras
	-- {npc:276} Viktori Prism'Antras · {quest:174} Look to the Stars · {item:4371} Bronze Tube
	["{npc:276} is in her house at the east end of town. {quest:174} needs a {item:4371}, so this step shows only while you carry one: without a tube the guide passes {npc:276} and her chain."] = "{npc:276} kasabanın doğu ucundaki evinde. {quest:174} görevi bir {item:4371} ister, bu yüzden bu adım yalnızca üzerinde bir tane varken görünür: tüp yoksa rehber {npc:276} ve onun görev zincirini atlar.",
	-- {npc:276} Viktori Prism'Antras
	["{npc:276}, inside"] = "{npc:276}, içeride",

	-- Step 15: Viktori Prism'Antras
	-- {npc:302} Blind Mary
	["For {npc:302}, on the hill south-east of town"] = "Kasabanın güneydoğusundaki tepede bulunan {npc:302} için",

	-- Step 16: Councilman Millstipe
	-- {area:717} Stockade · {zone:1453} Stormwind · {npc:270} Councilman Millstipe
	["For your {area:717} run, in {zone:1453} at about 29: {npc:270} is in the town hall. Keep it until then."] = "Yaklaşık 29. seviyede {zone:1453}'deki {area:717} zindanı için: {npc:270} belediye binasında. O zamana kadar sakla.",

	-- Step 17: Tranquil Gardens Cemetery: kill these as you meet them
	-- {area:121} Tranquil Gardens Cemetery
	["{area:121}: kill these as you meet them"] = "{area:121}: bunları karşılaştıkça öldür",
	-- {area:42} Darkshire · {npc:302} Blind Mary · {zone:1431} Duskwood · {item:2378} Skeleton Finger
	-- plural, as words: Skeletal Warriors = {npc:48} Skeletal Warrior · Skeletal Mages = {npc:203} Skeletal Mage
	["Skeletal Warriors and Skeletal Mages walk among the graves south-east of {area:42}, below {npc:302}'s house on the hill. Every skeleton in {zone:1431} can drop a {item:2378}.\nCareful: Because the skeletons stand near each other, running straight in tends to pull several at once."] = "Skeletal Warrior ve Skeletal Mage'ler {area:42}'ın güneydoğusundaki mezarların arasında, tepedeki {npc:302}'nin evinin altında dolaşır. {zone:1431} içindeki her iskelet bir {item:2378} düşürebilir.\nDikkat: İskeletler birbirine yakın durduğu için doğrudan içeri dalmak çoğu zaman birkaçını birden çeker.",

	-- Step 18: Watcher Dodds
	-- {npc:888} Watcher Dodds · {area:245} Yorgen Farmstead
	["{npc:888} stands south of the road, at the {area:245}."] = "{npc:888} yolun güneyinde, {area:245} çiftliğinde durur.",

	-- Step 19: Raven Hill
	-- {quest:163} Raven Hill · {object:673515} Memory of Valor · {npc:288} Jitters
	["Continue west to {quest:163}. The {object:673515} glows by the ruined house south of the road; {npc:288} hides in the house at the west end of the village."] = "Batıya, {quest:163} köyüne devam et. {object:673515} yolun güneyindeki yıkık evin yanında parlar; {npc:288} köyün batı ucundaki evde saklanır.",
	-- {item:281046} Raven Hill Tome · {object:673515} Memory of Valor
	["{item:281046}, from the {object:673515}"] = "{item:281046}, {object:673515}'dan",
	-- {npc:272} Chef Grual · {area:42} Darkshire
	["for {npc:272} in {area:42}"] = "{area:42}'daki {npc:272} için",

	-- Step 20: Sven's Camp
	-- {npc:311} Sven Yorgen · {npc:893} Lars
	["Follow the road north-west past the cemetery to {npc:311}'s camp on the far west edge of the forest. {npc:893} stands beside {npc:311}."] = "Yolu kuzeybatıya, mezarlığı geçerek ormanın en batı kenarındaki {npc:311}'in kampına kadar izle. {npc:893}, {npc:311}'in yanında durur.",

	-- Step 21: The Hushed Bank: kill these as you meet them
	-- {area:1097} The Hushed Bank
	["{area:1097}: kill these as you meet them"] = "{area:1097}: bunları karşılaştıkça öldür",
	-- {npc:289} Abercrombie · {area:1097} The Hushed Bank · {quest:163} Raven Hill · {npc:311} Sven Yorgen · {zone:1436} Westfall
	-- plural, as words: Pygmy Venom Web Spiders = {npc:539} Pygmy Venom Web Spider
	["Rabid Dire Wolves roam the woods around the cemetery and {npc:289}, Starving Dire Wolves the hills north-east of him. Pygmy Venom Web Spiders are the small spiders, and few: most crawl along the {area:1097} west of {quest:163}, fewer up north towards {npc:311}'s camp; they drop the venom too. Every ghoul of the cemetery's northern half can drop a fang. Wolves and the bigger spiders share the {zone:1436} border, so pull with care."] = "Rabid Dire Wolf'lar mezarlığın ve {npc:289}'nin çevresindeki ormanda, Starving Dire Wolf'lar ise onun kuzeydoğusundaki tepelerde dolaşır. Pygmy Venom Web Spider'lar küçük örümceklerdir ve azdır: çoğu {quest:163} köyünün batısında {area:1097} boyunca gezinir, daha azı kuzeyde {npc:311}'in kampına doğru; onlar da zehir düşürür. Mezarlığın kuzey yarısındaki her ghoul bir diş düşürebilir. Kurtlar ve büyük örümcekler {zone:1436} sınırını da paylaşır, bu yüzden dikkatli çek.",
	-- {item:1130} Vial of Spider Venom
	-- plural, as words: Pygmy Venom Web Spiders = {npc:539} Pygmy Venom Web Spider · Venom Web Spiders = {npc:217} Venom Web Spider · Green Recluses = {npc:569} Green Recluse
	["{item:1130}: Pygmy Venom Web Spiders, Venom Web Spiders and Green Recluses"] = "{item:1130}: Pygmy Venom Web Spider, Venom Web Spider ve Green Recluse'lar",
	-- {item:2251} Gooey Spider Leg · {npc:272} Chef Grual · {area:42} Darkshire
	["{item:2251}: keep the ones these spiders drop, for {npc:272} in {area:42}"] = "{item:2251}: bu örümceklerin düşürdüklerini {area:42}'daki {npc:272} için sakla",

	-- Step 22: Abercrombie
	-- {area:492} Raven Hill Cemetery · {zone:1431} Duskwood
	["The hermit's shack stands in the woods north-east of the {area:492}. Leave the cemetery's ghouls and skeletons for the next {zone:1431} guide."] = "",

	-- Step 23: Watcher Dodds
	-- {area:245} Yorgen Farmstead
	["Head back east along the road to the {area:245}."] = "Yol boyunca doğuya, {area:245} çiftliğine geri dön.",

	-- Step 24: Yorgen Farmstead
	["The mound of loose dirt lies south of the farmhouse, by the old stump."] = "Gevşek toprak yığını çiftlik evinin güneyinde, eski kütüğün yanında.",

	-- Step 25: Darkshire
	-- {npc:268} Sirra Von'Indi
	["{npc:268}, inside"] = "{npc:268}, içeride",
	-- {npc:272} Chef Grual
	["{npc:272}, in the Scarlet Raven Tavern"] = "{npc:272}, Scarlet Raven Tavern'da",
	-- {npc:272} Chef Grual · {zone:1431} Duskwood
	-- plural, as words: Gooey Spider Legs = {item:2251} Gooey Spider Leg
	["{npc:272}: six Gooey Spider Legs, which {zone:1431}'s spiders drop even without the quest"] = "{npc:272}: {zone:1431} örümceklerinin görev olmadan da düşürdüğü altı Gooey Spider Leg",
	-- {npc:272} Chef Grual · {area:1097} The Hushed Bank
	["{npc:272}: the six legs from the {area:1097}"] = "{npc:272}: {area:1097}'ten gelen altı bacak",
	-- {npc:288} Jitters · {quest:163} Raven Hill · {zone:1431} Duskwood
	["For {npc:288}, at {quest:163} on the next {zone:1431} loop"] = "Bir sonraki {zone:1431} turunda {quest:163} köyündeki {npc:288} için",
	-- {npc:663} Calor
	["{npc:663}, by the town hall"] = "{npc:663}, belediye binasının yanında",

	-- Step 27: Redridge Mountains
	-- {area:42} Darkshire · {area:1002} Three Corners
	["Back north along the road from {area:42} to {area:1002}."] = "{area:42}'dan yol boyunca kuzeye, {area:1002} kavşağına dön.",

	-- Step 28: Lakeridge Highway
	-- {area:68} Lake Everstill · {npc:903} Guard Howe
	["Follow the road along the south shore of {area:68} to the gryphon master. {npc:903} stands by the road next to her."] = "{area:68} gölünün güney kıyısı boyunca yolu izleyerek grifon ustasına git. {npc:903} onun yanında, yol kenarında durur.",

	-- Step 29: Lake Everstill's murlocs: kill these as you meet them
	-- {area:68} Lake Everstill
	["{area:68}'s murlocs: kill these as you meet them"] = "{area:68} murloc'ları: bunları karşılaştıkça öldür",
	-- {area:68} Lake Everstill
	-- plural, as words: Murloc Flesheaters = {npc:422} Murloc Flesheater
	["Murloc Flesheaters and Tidecallers line the south shore of {area:68}, just east of the gryphons and the bridge. Any of them can carry a fin."] = "Murloc Flesheater ve Tidecaller'lar {area:68} gölünün güney kıyısında, grifonların ve köprünün hemen doğusunda dizilir. Herhangi birinde bir yüzgeç olabilir.",

	-- Step 30: Lakeshire
	-- {npc:381} Dockmaster Baren · {npc:900} Bailiff Conacher · {npc:342} Martie Jainrose · {npc:382} Marshal Marris · {npc:341} Foreman Oslow · {quest:98386} Alther's Mill
	["Cross the long bridge north into town: {npc:381} on the docks, {npc:900} in the town hall, {npc:342} in her garden at the west end. {npc:382} and {npc:341} stand at the north end of the bridge: the Blackrock camps' quests and {quest:98386} are worked on this visit's loop east of the lake."] = "Uzun köprüden kuzeye, kasabaya geç: rıhtımda {npc:381}, belediye binasında {npc:900}, batı ucundaki bahçesinde {npc:342}. {npc:382} ve {npc:341} köprünün kuzey ucunda durur: Blackrock kampı görevleri ve {quest:98386} görevi bu ziyarette gölün doğusundaki turda yapılır.",
	-- {npc:415} Verner Osgood
	["{npc:415}, by the road at the north end of the bridge"] = "{npc:415}, köprünün kuzey ucunda yol kenarında",
	-- {npc:382} Marshal Marris
	["{npc:382}, at the north end of the bridge"] = "{npc:382}, köprünün kuzey ucunda",
	-- {npc:341} Foreman Oslow
	["{npc:341}, beside him"] = "{npc:341}, onun yanında",
	-- {npc:341} Foreman Oslow · {quest:347} Rethban Ore · {area:98} Rethban Caverns
	["{npc:341}: {quest:347}, in {area:98} north-west of town"] = "",
	-- {npc:900} Bailiff Conacher
	["{npc:900}, in the town hall"] = "{npc:900}, belediye binasında",
	["The Wanted poster by the inn"] = "Hanın yanındaki Wanted afişi",

	-- Step 31: Bellygrub
	-- {npc:345} Bellygrub · {area:69} Lakeshire · {npc:342} Martie Jainrose
	["{npc:345} (level 24) roots around the pen just west of {area:69}, beside {npc:342}'s garden. Pull him away from the other boars and fight at full health."] = "{npc:345} (24. seviye), {area:69}'ın hemen batısında, {npc:342}'un bahçesinin yanındaki ağılda eşelenir. Onu diğer domuzlardan uzağa çek ve canın tamken dövüş.",

	-- Step 32: Martie Jainrose
	-- {npc:342} Martie Jainrose
	["{npc:342}'s garden is at the west end of town."] = "{npc:342}'un bahçesi kasabanın batı ucunda.",

	-- Step 33: Rethban Caverns
	-- {npc:342} Martie Jainrose · {area:98} Rethban Caverns · {quest:347} Rethban Ore
	["Follow the road north-west from {npc:342}'s garden into {area:98}: the Redridge gnolls (20-21) inside drop {quest:347}."] = "",

	-- Step 34: Lakeshire
	-- {npc:342} Martie Jainrose
	["Back east through town from {npc:342}'s garden: two Wanted posters hang on the town hall doorway."] = "{npc:342}'un bahçesinden kasabayı geçerek doğuya dön: belediye binasının kapısında iki Wanted afişi asılı.",
	["The Wanted poster on the town hall doorway"] = "Belediye binasının kapısındaki Wanted afişi",
	["The Wanted poster beside it"] = "Yanındaki Wanted afişi",

	-- Step 35: Alther's Mill
	-- {quest:98386} Alther's Mill
	-- plural, as words: Greater Tarantulas = {npc:505} Greater Tarantula · Tarantula Eggs = {object:673101} Tarantula Egg
	["Greater Tarantulas crawl on the slopes around {quest:98386}, north-east of the lake; their Tarantula Eggs lie on the ground among them: click six."] = "Greater Tarantula'lar gölün kuzeydoğusunda, {quest:98386} değirmeninin çevresindeki yamaçlarda gezinir; Tarantula Egg'leri aralarında yerde durur: altısına tıkla.",

	-- Step 36: Blackrock camps
	["Blackrock camps"] = "Blackrock kampları",
	-- {area:1000} Galardell Valley · {area:2099} Stonewatch Keep
	["South-east from the mill, west of {area:1000}'s gnolls, to the Blackrock camps east of {area:2099}. Renegades, Grunts and Outrunners fill them; keep east of the keep, whose orcs are elite. Weapon racks and swords lie about the camps; meat haunches, grain sacks and water barrels hold the supplies."] = "Değirmenden güneydoğuya, {area:1000} gnoll'larının batısından {area:2099}'in doğusundaki Blackrock kamplarına git. Kamplar Renegade, Grunt ve Outrunner'larla dolu; kalenin doğusunda kal, oradaki orklar elit. Kamplarda silah rafları ve kılıçlar durur; erzak et butlarında, tahıl çuvallarında ve su fıçılarında.",
	-- {item:280841} Stolen Weapon
	["{item:280841}: weapon racks and swords on the ground"] = "{item:280841}: silah rafları ve yerdeki kılıçlar",
	-- {item:280839} Blackrock Supplies
	["{item:280839}: meat haunches, grain sacks, water barrels"] = "{item:280839}: et butları, tahıl çuvalları, su fıçıları",

	-- Step 37: Incinerator Gar'im
	["Gar'im keeps to the cave at the camps' south end with his imp and two orcs. Elite: group up if you can; solo, pull the orcs at the mouth first and interrupt his fire cast."] = "Gar'im, imp'i ve iki orkla birlikte kampların güney ucundaki mağarada durur. Elit: yapabiliyorsan grup kur; tek başınaysan önce ağızdaki orkları çek ve ateş büyüsünü kes.",

	-- Step 38: Galardell Valley
	-- {npc:703} Lieutenant Fangore · {area:2099} Stonewatch Keep
	["North up the valley's east side. Shadowhide gnolls fill it; {npc:703} (26) and his two guards stand at its north end: clear the gnolls around him first and fight at full health. Stay out of {area:2099} to the west until the watch tower: its orcs are elite."] = "Vadinin doğu tarafından kuzeye çık. Vadi Shadowhide gnoll'larıyla dolu; {npc:703} (26) ve iki muhafızı kuzey ucunda durur: önce çevresindeki gnoll'ları temizle ve canın tamken dövüş. Gözetleme kulesine kadar batıdaki {area:2099} kalesine girme: orkları elit.",
	-- {item:1075} Shadowhide Pendant
	["{item:1075}: any Shadowhide gnoll"] = "{item:1075}: herhangi bir Shadowhide gnoll'u",

	-- Step 39: A Watchful Eye
	-- {object:31} Old Lion Statue
	["The {object:31} stands at the valley's east edge."] = "{object:31} vadinin doğu kenarında durur.",

	-- Step 40: Looking Further
	-- {area:2099} Stonewatch Keep
	["West to the intact watch tower beside {area:2099}: climb it and leave the Glyph in the empty jar at the top."] = "Batıya, {area:2099} kalesinin yanındaki sağlam gözetleme kulesine git: tırman ve tepedeki boş kavanoza Glyph'i bırak.",

	-- Step 41: Stonewatch Keep
	-- {npc:334} Gath'Ilzogg
	-- plural, as words: Blackrock Shadowcasters = {npc:436} Blackrock Shadowcaster
	["The keep stands beside the tower. {npc:334} (elite) waits in the keep's top room with two guards and a dragon; Blackrock Shadowcasters (elite) and Sentries stand on its west side, so pull one at a time on the way in, and hug the right wall as you enter his room so you don't pull him at once. Elite: group up if you can."] = "Kale kulenin yanında. {npc:334} (elit) kalenin en üst odasında iki muhafız ve bir ejderhayla bekler; batı tarafında Blackrock Shadowcaster'lar (elit) ve Sentry'ler durur, bu yüzden içeri girerken tek tek çek ve odasına girerken onu hemen çekmemek için sağ duvara yapış. Elit: yapabiliyorsan grup kur.",

	-- Step 42: Yowler
	-- {area:95} Redridge Canyons · {area:997} Render's Valley · {npc:518} Yowler
	-- plural, as words: Redridge Alphas = {npc:445} Redridge Alpha
	["From the keep head back west along the lake's north shore and north up the {area:95}. Just south of {area:997}, {npc:518}, a level 25 gnoll, walks among the Redridge Alphas and Mystics."] = "Kaleden gölün kuzey kıyısı boyunca batıya dön ve {area:95} boyunca kuzeye çık. {area:997}'nin hemen güneyinde 25. seviye bir gnoll olan {npc:518}, Redridge Alpha ve Mystic'lerin arasında dolaşır.",

	-- Step 43: Render's Valley
	-- {area:95} Redridge Canyons · {area:997} Render's Valley · {area:69} Lakeshire
	-- plural, as words: Blackrock Champions = {npc:435} Blackrock Champion
	["From the keep head back west along the lake's north shore and north up the {area:95} to {area:997}; {area:69}'s hand-ins wait for Keeshan's escort, which ends there. Blackrock Champions camp in the valley."] = "Kaleden gölün kuzey kıyısı boyunca batıya dön ve {area:95} boyunca kuzeye, {area:997}'ye çık; {area:69} teslimleri, orada biten Keeshan eskortunu bekler. Vadide Blackrock Champion'lar kamp kurar.",
	-- {npc:435} Blackrock Champion
	["{npc:435}, below ground"] = "{npc:435}, yer altında",

	-- Step 44: Corporal Keeshan
	-- {zone:1428} Burning Steppes · {area:69} Lakeshire
	["Keeshan hides at the very north end of the valley, by the {zone:1428} border. Escort him down to {area:69}; Blackrock orcs ambush you on the way."] = "Keeshan vadinin en kuzey ucunda, {zone:1428} sınırının yanında saklanır. Onu {area:69}'a kadar eskort et; yolda Blackrock orkları sana pusu kurar.",
	-- {npc:349} Corporal Keeshan
	["{npc:349}, below ground"] = "{npc:349}, yer altında",

	-- Step 45: Magistrate Solomon: Gath'Ilzogg
	-- {npc:344} Magistrate Solomon
	["{npc:344}, in the town hall"] = "{npc:344}, belediye binasında",

	-- Step 47: Back to Lakeshire
	-- {area:69} Lakeshire
	["Back to {area:69}"] = "{area:69}'a dön",
	-- {area:69} Lakeshire · {npc:900} Bailiff Conacher · {npc:344} Magistrate Solomon · {npc:382} Marshal Marris · {npc:341} Foreman Oslow · {npc:903} Guard Howe
	["Into {area:69} from the north with Keeshan: {npc:900} and {npc:344} in the town hall, {npc:382} and {npc:341} at the north end of the bridge, then over the bridge to {npc:903} and the gryphons."] = "Keeshan ile kuzeyden {area:69}'a gir: belediye binasında {npc:900} ve {npc:344}, köprünün kuzey ucunda {npc:382} ve {npc:341}, sonra köprüyü geçip {npc:903}'ya ve grifonlara.",
	-- {npc:415} Verner Osgood
	["{npc:415}, by the road on the way to the bridge"] = "{npc:415}, köprüye giden yolda, yol kenarında",
	-- {npc:903} Guard Howe
	["{npc:903}, by the gryphons south of the bridge"] = "{npc:903}, köprünün güneyindeki grifonların yanında",
	-- {area:42} Darkshire · {zone:1431} Duskwood
	["Next: the gryphon to {area:42} for {zone:1431}'s second loop (the {zone:1431} guide)."] = "Sıradaki: {zone:1431}'un ikinci turu için grifonla {area:42}'a ({zone:1431} rehberi).",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The cemetery lies north of the village. Skeletal Horrors and Skeletal Fiends (23-25) walk its southern half and carry the fingers; for the fangs, Flesh Eaters (24-25) drop the most, so leave the Bone Chewers, Plague Spreaders and Fetid Corpses (26-30) further in alone. {npc:522}, an elite, wanders the graves: keep away from him.\nCareful: Eliza, a level 31 elite, rises from her grave at the cemetery's north end: keep away from it."] = "Mezarlık köyün kuzeyinde. Skeletal Horror ve Skeletal Fiend'ler (23-25) güney yarısında dolaşır ve parmakları taşır; dişler için en çok Flesh Eater'lar (24-25) düşürür, bu yüzden daha içerideki Bone Chewer, Plague Spreader ve Fetid Corpse'lara (26-30) bulaşma. Elit {npc:522} mezarların arasında dolaşır: ondan uzak dur.\nDikkat: 31. seviye elit Eliza, mezarlığın kuzey ucundaki mezarından kalkar: oradan uzak dur.",
	-- ["The hermit's shack stands in the woods north-east of the {area:492}."] = "Münzevinin kulübesi {area:492} mezarlığının kuzeydoğusundaki ormanda durur.",
	-- ["{area:492}: kill these as you meet them"] = "{area:492}: bunları karşılaştıkça öldür",
}
