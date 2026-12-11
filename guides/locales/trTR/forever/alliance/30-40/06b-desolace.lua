-- Turkish (trTR): the guide forever/alliance/30-40/06b-desolace (forever/alliance/30-40/06b-desolace.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1443} Desolace
	["Kodo bones, demons and lost treasure in south {zone:1443}."] = "{zone:1443}'in güneyinde kodo kemikleri, iblisler ve kayıp hazine.",
	["Short: about one level of quests"] = "Kısa: yaklaşık bir seviyelik görev",
	-- {zone:1434} Stranglethorn Vale
	["Then on to {zone:1434}"] = "Sonra {zone:1434} bölgesine devam",
	["Stays on the main route"] = "Ana rotada kalır",
	["A long trip out to Kalimdor"] = "Kalimdor'a uzun bir yolculuk",

	-- Step 1: Fly to Menethil Harbor
	-- {area:150} Menethil Harbor
	["Fly to {area:150}"] = "{area:150}'a uç",

	-- Step 3: Theramore flight master
	["Theramore flight master"] = "Theramore uçuş ustası",
	-- {area:514} Foothold Citadel
	["Off the boat, walk up the pier to Baldruc, the flight master by the gate of {area:514}."] = "Gemiden inince iskeleden yukarı, {area:514}'in kapısının yanındaki uçuş ustası Baldruc'a yürü.",

	-- Step 4: Nijel's Point
	-- {npc:5638} Kreldig Ungor · {zone:1443} Desolace · {npc:11863} Azore Aldamort
	["{npc:5638}, if the first {zone:1443} visit didn't take it: the wreck lies below {npc:11863}'s tower"] = "{npc:5638}, ilk {zone:1443} ziyaretinde almadıysan: batık {npc:11863}'un kulesinin aşağısında",
	-- {npc:5396} Captain Pentigast · {zone:1443} Desolace
	["{npc:5396}, if the first {zone:1443} visit didn't give it"] = "{npc:5396}, ilk {zone:1443} ziyaretinde vermediyse",

	-- Step 5: Azore Aldamort
	-- {npc:11863} Azore Aldamort · {area:2405} Ethel Rethor · {zone:1443} Desolace
	["{npc:11863}'s tower stands on the hill at the ruins of {area:2405}, west across the north of {zone:1443}."] = "{npc:11863}'un kulesi, {zone:1443}'in kuzeyinden batıya geçince, {area:2405} harabelerindeki tepede durur.",
	-- {npc:11863} Azore Aldamort · {zone:1443} Desolace
	["{npc:11863}, if the first {zone:1443} visit didn't take the sceptre back to him"] = "{npc:11863}, ilk {zone:1443} ziyaretinde asayı ona geri götürmediysen",

	-- Step 6: Azore Aldamort
	-- {zone:1443} Desolace · {area:2405} Ethel Rethor · {npc:11863} Azore Aldamort
	-- was: ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "Yolu izleyerek {zone:1443}'in kuzeyinden batıya, {area:2405} harabelerine git. {npc:11863}'un kulesi oradaki tepede, batığa giden yolun üzerinde."
	["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the coast."] = "",
	-- {npc:11863} Azore Aldamort · {quest:93464} The Visiting Mage · {zone:1435} Swamp of Sorrows
	["{npc:11863}: {quest:93464}, from Magtoor in the {zone:1435}"] = "{npc:11863}: {zone:1435} bölgesindeki Magtoor'dan aldığın {quest:93464} görevi",
	-- {npc:11863} Azore Aldamort · {zone:1443} Desolace
	["{npc:11863}, if the first {zone:1443} visit didn't give it"] = "{npc:11863}, ilk {zone:1443} ziyaretinde vermediyse",

	-- Step 7: Karnitol's Chest
	-- {npc:11863} Azore Aldamort
	["The wrecked ship's chest lies just south-west of {npc:11863}'s tower."] = "Batık geminin sandığı {npc:11863}'un kulesinin hemen güneybatısında.",

	-- Step 8: Claim Rackmore's Treasure!
	-- {object:177787} Rackmore's Log · {object:35251} Karnitol's Chest · {zone:1443} Desolace
	["{object:177787} lies beside {object:35251}, if you didn't take it on your first {zone:1443} visit. His silver key drops from the Drysnap crabs around the wreck; the golden one comes from the Slitherblade naga on the north-west coast, next."] = "{object:177787}, ilk {zone:1443} ziyaretinde almadıysan {object:35251}'in yanında duruyor. Rackmore'un gümüş anahtarı batığın çevresindeki Drysnap yengeçlerinden düşer; altın anahtar ise sıradaki adımda kuzeybatı kıyısındaki Slitherblade naga'larından gelir.",
	-- {object:177787} Rackmore's Log · {zone:1443} Desolace
	["{object:177787}, if the first {zone:1443} visit didn't take it"] = "{object:177787}, ilk {zone:1443} ziyaretinde almadıysan",
	["Underwater"] = "Su altında",

	-- Step 9: Sar'theris Strand: kill these as you meet them
	-- {area:598} Sar'theris Strand
	["{area:598}: kill these as you meet them"] = "{area:598}: karşına çıktıkça bunları öldür",
	-- {npc:11863} Azore Aldamort · {area:2406} Ranazjar Isle · {item:15766} Gem of the Serpent · {object:177673} Serpent Statue · {npc:12369} Lord Kragaru · {quest:6027} Book of the Ancients
	-- was: ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches, most of them underwater ({spell:131} helps): take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Slitherblade naga'ları {npc:11863}'un kulesinin kuzeyindeki kuzeybatı kıyısını, hem kıyıda hem de açık suda tutar. Karnitol'un çantası arada bir Tidehunters ve Sea Witches'den düşer, çoğu su altındadır ({spell:131} işe yarar): düşerse al, isteğe bağlı. Rackmore'un altın anahtarını herhangi bir naga düşürebilir. En kuzey ucun açığındaki {area:2406}'a yüz ve {item:15766}'ı {object:177673} üzerinde kullan: {npc:12369} (38) ortaya çıkar; {quest:6027} için onu öldür."
	["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches: take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "",
	-- {item:6245} Karnitol's Satchel
	["{item:6245}, from Slitherblade Sea Witches and Tidehunters"] = "",
	-- {item:15881} Rackmore's Golden Key
	["{item:15881}, from the Slitherblade naga"] = "{item:15881}, Slitherblade naga'larından",
	-- {item:15766} Gem of the Serpent · {object:177673} Serpent Statue
	["{item:15766}, on the {object:177673}"] = "{item:15766}, {object:177673} üzerinde",

	-- Step 10: Rackmore's Chest
	-- {object:177673} Serpent Statue
	["Rackmore's chest lies just south-east of the {object:177673}."] = "Rackmore'un sandığı {object:177673}'nun hemen güneydoğusunda.",

	-- Step 12: Bibbly F'utzbuckle
	-- {area:2407} Kormek's Hut
	["Follow the road south to {area:2407}."] = "Yolu izleyerek güneye, {area:2407}'a git.",
	-- {npc:11438} Bibbly F'utzbuckle · {zone:1443} Desolace
	["{npc:11438}, if the first {zone:1443} visit didn't give it"] = "{npc:11438}, ilk {zone:1443} ziyaretinde vermediyse",

	-- Step 13: Maraudine centaurs
	["Maraudine centaurs"] = "Maraudine centaur'ları",
	-- {area:607} Valley of Spears · {npc:11863} Azore Aldamort
	["The Maraudine centaurs hold the {area:607} south-west of {npc:11863}'s tower; every kind drops the totems."] = "",

	-- Step 14: Melizza Brimbuzzle
	-- {npc:11863} Azore Aldamort · {area:607} Valley of Spears · {npc:12277} Melizza Brimbuzzle · {area:596} Kodo Graveyard
	-- was: ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277}, mezarlığın batısındaki centaur kampında tutsak. Onu serbest bırak ve çıkış yolunda hayatta tut; mezarlığın yanında durur.\nDikkat: eskort sırasında altı centaur saldırır ve onları önceden temizleyemezsin: yalnızca eskort sırasında ortaya çıkarlar ve birbirine bağlı gelirler. Oyuncu kayıtlarına göre görevi alan 30 kişiden 14'ü en az bir kez başarısız oldu. Yanına bir arkadaş al ya da yalnızsan atla. Başlamadan önce yol üzerindeki normal centaur'ları temizlemek işe yarar."
	["Head south from {npc:11863}'s tower into the {area:607}: {npc:12277} is held in the centaur camp west of the {area:596}. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "",
	-- {npc:12277} Melizza Brimbuzzle
	["escort {npc:12277} back toward the graveyard"] = "mezarlığa doğru {npc:12277}'a geri eşlik et",

	-- Step 15: Kodo Graveyard
	-- {npc:6019} Hornizz Brimbuzzle · {area:596} Kodo Graveyard · {npc:12277} Melizza Brimbuzzle · {object:176751} Kodo Bones
	-- was: ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons.\nCareful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass."] = "{npc:6019}, {area:2407}'ın güneybatısında, {area:596}'ın kenarında durur; {object:176751} iskeletlerin arasında.\nDikkat: Horde'un şampiyonu Rexxar (62, elit), ayısı Misha ile mezarlığın yanından geçen yolda yürür ve Alliance oyuncularına saldırır: yaklaştığında yoldan iyice uzaklaş ve geçmesine izin ver."
	["{npc:6019} stands at the edge of the {area:596}, east of where {npc:12277} stops; {object:176751} lie among the skeletons.\nCareful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass."] = "",

	-- Step 16: Flesh Picker
	-- {npc:217590} Flesh Picker · {area:596} Kodo Graveyard · {npc:217412} Amaryllis Webb · {item:213565} Entomology Starter Kit · {item:213562} Bug Catching Net
	["A {npc:217590} crawls about the {area:596}: open {npc:217412}'s {item:213565} and use its {item:213562} on one. Don't kill it."] = "{area:596}'da bir {npc:217590} dolaşır: {npc:217412}'in verdiği {item:213565}'i aç ve içindeki {item:213562}'i birinin üzerinde kullan. Onu öldürme.",
	-- {item:213562} Bug Catching Net · {npc:217590} Flesh Picker · {item:213567} Flesh Picker Specimen
	["{item:213562}, on a {npc:217590}: the {item:213567}"] = "{item:213562}, bir {npc:217590} üzerinde: {item:213567}",

	-- Step 18: Hornizz Brimbuzzle
	-- {quest:6134} Ghost-o-plasm Round Up · {area:2657} Valley of Bones
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre · Magram Necrokhans = {npc:253274} Magram Necrokhan
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:6134}'s magnets draw the Magrami Spectres a few yards from the Magram Necrokhans and Corpsefeeders (45, elite) in the {area:2657}. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {quest:6134} görevinin mıknatısları Magrami Spectres'ı, {area:2657}'daki Magram Necrokhans ve Corpsefeeders'ın (45, elit) birkaç yarda yakınına çeker. Yalnızsan atla.",

	-- Step 19: Gelkis Village
	-- {area:606} Gelkis Village · {area:602} Mannoroc Coven · {npc:5397} Uthek the Wise · {zone:1443} Desolace
	-- plural, as words: Crude Charms = {item:6079} Crude Charm
	["South-west to {area:606} on the way to {area:602}: {npc:5397} takes the Crude Charms from the first {zone:1443} visit."] = "",

	-- Step 20: Mannoroc Coven
	-- {area:602} Mannoroc Coven · {item:6252} Doomwarder Blood · {npc:5760} Lord Azrethoc
	-- plural, as words: Mana Eaters = {npc:4678} Mana Eater · Mage Hunters = {npc:4681} Mage Hunter · Felhound Brains = {item:6250} Felhound Brain · Nether Maidens = {npc:4679} Nether Maiden · Nether Wings = {item:6251} Nether Wing · Doomwarder Captains = {npc:4680} Doomwarder Captain
	["Head south-east into the {area:602}: Mana Eaters (37-38) and Mage Hunters (38-39) on its north edge drop Felhound Brains, Nether Maidens (37-38) on its north-west side drop Nether Wings, and Doomwarder Captains (38) at its south end drop {item:6252}.\nCareful: Nether Sorceresses (39-40) stand beside the Doomwarder Captains, and {npc:5760}, a level 40 elite, walks the coven's middle among the Mage Hunters: pull mobs out to you. Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "",
	-- {item:6250} Felhound Brain
	-- plural, as words: Mana Eaters = {npc:4678} Mana Eater · Mage Hunters = {npc:4681} Mage Hunter
	["{item:6250}, from the Mana Eaters and Mage Hunters"] = "",
	-- {item:6251} Nether Wing
	-- plural, as words: Nether Maidens = {npc:4679} Nether Maiden
	["{item:6251}, from the Nether Maidens"] = "{item:6251}, Nether Maidens'dan",
	-- {item:6252} Doomwarder Blood
	-- plural, as words: Doomwarder Captains = {npc:4680} Doomwarder Captain
	["{item:6252}, from the Doomwarder Captains"] = "{item:6252}, Doomwarder Captains'dan",

	-- Step 21: Level 38.60
	["Level 38.60"] = "",
	-- {area:2657} Valley of Bones · {area:1316} Razorfen Downs
	-- plural, as words: Mana Eaters = {npc:4678} Mana Eater
	["Short of 38.60 before the {area:2657}? Top up on the Mana Eaters (37-38) along the Coven's north edge until level 38.60. Or, with a group, run the {area:1316} dungeon instead."] = "",
	-- {npc:4678} Mana Eater
	["grind on {npc:4678}"] = "",

	-- Step 22: The Valley of Bones
	-- {area:2657} Valley of Bones
	["The {area:2657}"] = "{area:2657}",
	-- {area:2657} Valley of Bones
	-- plural, as words: Undead Ravagers = {npc:11561} Undead Ravager · Magram Necrokhans = {npc:253274} Magram Necrokhan · Magram Necromancers = {npc:253272} Magram Necromancer
	-- was: ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven: the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them."] = "Undead Ravagers, Magram köyünün güneyinde, Coven'ın doğusundaki kemik tarlalarında dolaşır: ok, batı kenarlarına götürür. Dikkat: Magram Necrokhans ve Corpsefeeders (45, elit), Magram Necromancers (42) ile birlikte kemik tarlalarının daha doğusunda dolaşır: Ravagers'ı onlardan uzağa, kendine çek."
	["East from the south end of the Coven into the {area:2657}: Undead Ravagers roam the bone fields south of the Magram village, and the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them."] = "",

	-- Step 23: The ghost magnets
	["The ghost magnets"] = "Hayalet mıknatısları",
	-- {item:15848} Crate of Ghost Magnets
	-- plural, as words: Magrami Spectres = {npc:11560} Magrami Spectre
	["Use the {item:15848} at its arrow, on the fields' eastern side, to draw the Magrami Spectres; the Necrokhans and Corpsefeeders (45, elite) walk close by: keep the group together."] = "Magrami Spectres'ı çekmek için {item:15848} eşyasını tarlaların doğu tarafında, okun gösterdiği yerde kullan; Necrokhans ve Corpsefeeders (45, elit) yakında dolaşır: grubu bir arada tut.",

	-- Step 26: Nijel's Point
	-- {area:608} Nijel's Point · {npc:5396} Captain Pentigast · {npc:5638} Kreldig Ungor · {npc:1182} Brother Anton
	["Return to {area:608} (your Hearthstone is bound here): {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "",
	-- {npc:5637} Roetten Stonehammer · {zone:1455} Ironforge
	["for {npc:5637} in {zone:1455}: keep it"] = "{zone:1455}'daki {npc:5637} için: görevi elinde tut",
	-- {npc:3980} Raleigh the Devout · {area:271} Southshore
	["for {npc:3980} in {area:271}: keep it"] = "{area:271}'daki {npc:3980} için: görevi elinde tut",

	-- Step 27: Fly to Theramore
	["Fly to Theramore"] = "Theramore'a uç",
	["The next guide starts in Theramore."] = "Sonraki rehber Theramore'da başlıyor.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back at the coven on the way west: the Mana Eaters (37-38) on its north edge and the Mage Hunters (38-39) further in drop the brains. {npc:5760} (40, elite) walks among the Mage Hunters: pull them out to you."] = "Batıya giderken yeniden Coven'a uğra: kuzey kenarındaki Mana Eaters (37-38) ve daha içerideki Mage Hunters (38-39) beyinleri düşürür. {npc:5760} (40, elit) Mage Hunters'ın arasında dolaşır: onları kendine çek.",
	-- ["Follow the road north to {area:608}: {npc:5396} stands at its south end, {npc:5638} in the middle, {npc:1182} to the north."] = "Yolu izleyerek kuzeye, {area:608}'a git: {npc:5396} güney ucunda, {npc:5638} ortada, {npc:1182} kuzeyde durur.",
	-- ["Follow the road west across the north of {zone:1443} to the ruins of {area:2405}. {npc:11863}'s tower stands on the hill there, on the way to the wreck."] = "Yolu izleyerek {zone:1443}'in kuzeyinden batıya, {area:2405} harabelerine git. {npc:11863}'un kulesi oradaki tepede, batığa giden yolun üzerinde.",
	-- ["The Maraudine centaurs hold the {area:607} west of the graveyard; every kind drops the totems."] = "Maraudine centaur'ları mezarlığın batısındaki {area:607}'i tutar; her türü totemleri düşürür.",
	-- ["The Slitherblade naga hold the north-west coast north of {npc:11863}'s tower, on the shore and out in the water. Karnitol's satchel drops now and then from their Tidehunters and Sea Witches, most of them underwater ({spell:131} helps): take it if it comes, it is optional. Any naga can drop Rackmore's golden key. Swim out to {area:2406} off the far northern tip and use the {item:15766} on the {object:177673}: {npc:12369} (38) rises; kill him for the {quest:6027}."] = "Slitherblade naga'ları {npc:11863}'un kulesinin kuzeyindeki kuzeybatı kıyısını, hem kıyıda hem de açık suda tutar. Karnitol'un çantası arada bir Tidehunters ve Sea Witches'den düşer, çoğu su altındadır ({spell:131} işe yarar): düşerse al, isteğe bağlı. Rackmore'un altın anahtarını herhangi bir naga düşürebilir. En kuzey ucun açığındaki {area:2406}'a yüz ve {item:15766}'ı {object:177673} üzerinde kullan: {npc:12369} (38) ortaya çıkar; {quest:6027} için onu öldür.",
	-- ["The demons gather at the {area:602} in southern {zone:1443}. Nether Maidens (37-38) hold its north-west side and drop the wings; Doomwarder Captains (38) stand at the south end and drop the blood.\nCareful: Nether Sorceresses (39-40) stand beside the Doomwarder Captains, and {npc:5760}, a level 40 elite, walks the coven's middle: pull the captains away from them. Most of the mobs here walk patrol routes, so you can easily pull extra mobs."] = "İblisler {zone:1443}'in güneyindeki {area:602}'da toplanır. Nether Maidens (37-38) kuzeybatı tarafını tutar ve kanatları düşürür; Doomwarder Captains (38) güney ucunda durur ve kanı düşürür.\nDikkat: Doomwarder Captains'ın yanında Nether Sorceresses (39-40) durur, 40. seviye bir elit olan {npc:5760} da Coven'ın ortasında dolaşır: kaptanları onlardan uzağa çek. Buradaki yaratıkların çoğu devriye gezer, bu yüzden kolayca fazladan yaratık çekebilirsin.",
	-- ["Undead Ravagers roam the bone fields south of the Magram village, east of the Coven: the arrow leads to their western edge. Careful: Magram Necrokhans and Corpsefeeders (45, elite) walk the bone fields further east, with Magram Necromancers (42): pull the Ravagers to you, away from them."] = "Undead Ravagers, Magram köyünün güneyinde, Coven'ın doğusundaki kemik tarlalarında dolaşır: ok, batı kenarlarına götürür. Dikkat: Magram Necrokhans ve Corpsefeeders (45, elit), Magram Necromancers (42) ile birlikte kemik tarlalarının daha doğusunda dolaşır: Ravagers'ı onlardan uzağa, kendine çek.",
	-- ["{npc:12277} is held in the centaur camp west of the graveyard. Free her and keep her alive on the walk out; she stops by the graveyard.\nCareful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help."] = "{npc:12277}, mezarlığın batısındaki centaur kampında tutsak. Onu serbest bırak ve çıkış yolunda hayatta tut; mezarlığın yanında durur.\nDikkat: eskort sırasında altı centaur saldırır ve onları önceden temizleyemezsin: yalnızca eskort sırasında ortaya çıkarlar ve birbirine bağlı gelirler. Oyuncu kayıtlarına göre görevi alan 30 kişiden 14'ü en az bir kez başarısız oldu. Yanına bir arkadaş al ya da yalnızsan atla. Başlamadan önce yol üzerindeki normal centaur'ları temizlemek işe yarar.",
	-- ["{npc:6019} stands at the edge of the {area:596}, south-west of {area:2407}; {object:176751} lie among the skeletons.\nCareful: Rexxar (62, elite), the Horde's champion, walks the road past the graveyard with his bear Misha and attacks Alliance players: when he comes by, step well away from the road and let him pass."] = "{npc:6019}, {area:2407}'ın güneybatısında, {area:596}'ın kenarında durur; {object:176751} iskeletlerin arasında.\nDikkat: Horde'un şampiyonu Rexxar (62, elit), ayısı Misha ile mezarlığın yanından geçen yolda yürür ve Alliance oyuncularına saldırır: yaklaştığında yoldan iyice uzaklaş ve geçmesine izin ver.",
}
