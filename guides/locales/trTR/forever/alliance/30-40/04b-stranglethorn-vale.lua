-- Turkish (trTR): the guide forever/alliance/30-40/04b-stranglethorn-vale (forever/alliance/30-40/04b-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	["For characters of 35 to 36, but several quests here are level 37-38: on purpose, for their experience. The water elementals are 36-37: pull them one at a time."] = "35-36. seviye karakterler için; ama buradaki birkaç görev 37-38. seviye: verdikleri XP için bilerek seçildi. Su elementalleri 36-37: onları tek tek çek.",

	-- Step 1: Collin Mauren
	-- {npc:4078} Collin Mauren · {object:2164} Slaughtered Lamb · {object:2101} Mage Quarter
	["{npc:4078} is in the {object:2164}, in the {object:2101}."] = "{npc:4078}, {object:2101}'daki {object:2164}'de.",
	-- {object:2164} Slaughtered Lamb
	["In the {object:2164}, if you still carry it"] = "{object:2164}'de, hâlâ üzerindeyse",

	-- Step 2: Kimberly Grant
	-- {npc:11827} Kimberly Grant · {object:28027} Dwarven District · {object:2096} Trade District · {zone:1453} Stormwind
	["{npc:11827} stands in the {object:28027} / {object:2096} side of {zone:1453}."] = "",
	-- {npc:11827} Kimberly Grant · {quest:98156} Packaged Pristine Pelts · {area:489} Thalanaar
	["{npc:11827}: {quest:98156} from {area:489}"] = "",

	-- Step 3: Class training
	["Class training"] = "Sınıf eğitimi",
	-- {object:2096} Trade District · {object:2100} Old Town · {object:2101} Mage Quarter · {npc:5504} Sheldras Moontree · {zone:1455} Ironforge
	["Your level 34 ranks: the class trainers stand around the {object:2096}, {object:2100}, the Cathedral and the {object:2101}; {npc:5504}, the druid trainer, stands north-west of the {object:2101}. Shamans train in {zone:1455}, later in 30-40."] = "34. seviye rank'ların: sınıf eğitmenleri {object:2096}, {object:2100}, Cathedral ve {object:2101} çevresinde duruyor; Druid eğitmeni {npc:5504}, {object:2101}'ın kuzeybatısında. Shaman'lar daha sonra, 30-40 içinde {zone:1455}'da eğitim alır.",

	-- Step 4: Fly to Darkshire
	-- {area:42} Darkshire
	["Fly to {area:42}"] = "{area:42}'a uç",
	-- {zone:1453} Stormwind
	["{zone:1453} flight master"] = "{zone:1453} uçuş ustası",

	-- Step 5: Stranglethorn Vale
	-- {zone:1434} Stranglethorn Vale
	["Into {zone:1434}"] = "{zone:1434} bölgesine gir",

	-- Step 6: Rebel Camp
	-- {zone:1431} Duskwood
	["From {zone:1431} take the road south; the camp sits in the hills west of the road."] = "{zone:1431}'dan yolu izleyerek güneye git; kamp, yolun batısındaki tepelerde.",
	-- {npc:770} Corporal Kaleb · {npc:773} Krazek · {area:35} Booty Bay
	["{npc:770}, if the first Stranglethorn loop didn't give it: for {npc:773} in {area:35}"] = "{npc:770}, ilk Stranglethorn turunda vermediyse: {area:35}'deki {npc:773} için",

	-- Step 7: Nesingwary's Expedition
	-- {npc:717} Ajeck Rouack
	["South along the road: the hunters' tents stand just west of it. {npc:717} and Hemet gave you these on the first loop: take them now only if you didn't."] = "Yol boyunca güneye: avcıların çadırları yolun hemen batısında. {npc:717} ve Hemet bunları sana ilk turda verdi: şimdi yalnızca almadıysan al.",
	-- {npc:715} Hemet Nesingwary · {zone:1441} Thousand Needles
	["{npc:715}, from {zone:1441}"] = "{npc:715}, {zone:1441}'dan",
	-- {npc:717} Ajeck Rouack · {npc:729} Sin'Dall
	["{npc:717}. Keep it for the later visit if you skip {npc:729} on the raptor hill."] = "{npc:717}. Raptor tepesindeki {npc:729}'ı atlarsan görevi sonraki ziyaret için elinde tut.",
	-- {npc:715} Hemet Nesingwary
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["{npc:715}, if the first Stranglethorn loop didn't give it: the Lashtail Raptors, after the jungle ruins"] = "{npc:715}, ilk Stranglethorn turunda vermediyse: Lashtail Raptors, orman harabelerinden sonra",

	-- Step 8: Bookie Herod
	-- {area:101} Kurzen's Compound
	["East to {area:101}: Herod's records lie in a hut on its west side."] = "Doğuya, {area:101}'a: Herod'un kayıtları yerleşkenin batı tarafındaki bir kulübede.",
	-- {object:287} Bookie Herod's Records
	["{object:287}, upstairs"] = "{object:287}, üst katta",

	-- Step 9: Bookie Herod
	-- {area:101} Kurzen's Compound · {quest:328} The Hidden Key
	["Herod's records lie in a hut on the west side of {area:101}: take {quest:328} there."] = "Herod'un kayıtları {area:101}'un batı tarafındaki bir kulübede: {quest:328} görevini orada al.",

	-- Step 10: Kurzen's Compound
	-- {npc:218230} Wendel Mathers · {spell:7964} Smoke Bomb · {npc:813} Colonel Kurzen
	-- plural, as words: Kurzen Commandos = {npc:938} Kurzen Commando
	["{npc:218230}, a cook, is caged at the compound's western edge: take his quest now and keep it, his cage key and the fighter's uniform come on the 40-50 Stranglethorn guide, when the Subchiefs and Elites are your level. Headshrinkers stand deeper in the compound; the Commandos lurk stealthed around it and in the cave, and Herod's strongbox sits by the cave mouth. Pick up Green Hills pages as they drop.\nCareful: Kurzen Commandos are level 34-35, not elite, and often spawn stealthed; near death they use {spell:7964}. {npc:813}, an elite of 39-40, stands at the compound's north end: leave him be."] = "Bir aşçı olan {npc:218230}, yerleşkenin batı ucunda kafeste: görevini şimdi al ve elinde tut; kafes anahtarı ve savaşçı üniforması, Subchiefs ve Elites senin seviyene geldiğinde 40-50 Stranglethorn rehberinde gelir. Headshrinkers yerleşkenin daha içlerinde durur; Commandos gizlenmiş halde yerleşkenin çevresinde ve mağarada pusuda bekler, Herod'un kasası da mağara ağzının yanında. Green Hills sayfaları düştükçe topla.\nDikkat: Kurzen Commandos 34-35. seviye, elit değil ve çoğu zaman gizlenmiş halde doğar; ölmek üzereyken {spell:7964} kullanırlar. 39-40. seviye bir elit olan {npc:813} yerleşkenin kuzey ucunda durur: ona bulaşma.",
	-- {npc:218230} Wendel Mathers
	["{npc:218230}, in his cage"] = "{npc:218230}, kafesinde",
	-- {npc:941} Kurzen Headshrinker
	["{npc:941}, below ground"] = "{npc:941}, yer altında",
	-- {object:288} Bookie Herod's Strongbox
	["{object:288}, below ground"] = "{object:288}, yer altında",

	-- Step 11: The jungle ruins
	["The jungle ruins"] = "Orman harabeleri",
	["West across the jungle to the troll ruins: each holds one stone tablet of the troll legends, the first two in the ruins south-west of Nesingwary's camp, the last two on the hill in the north-west.\nCareful: the Saltscale murlocs on the shore near the second tablet are elite (35-37): swim to the tablet from the water and keep clear of them."] = "Ormanı geçerek batıya, trol harabelerine git: her birinde trol efsanelerinden bir taş tablet var; ilk ikisi Nesingwary'nin kampının güneybatısındaki harabelerde, son ikisi kuzeybatıdaki tepede.\nDikkat: ikinci tabletin yakınındaki kıyıda bulunan Saltscale murloc'ları elit (35-37): tablete sudan yüzerek git ve onlardan uzak dur.",
	-- {item:2006} The Second Troll Legend · {object:58} Gri'lek the Wanderer
	["{item:2006}: {object:58}; underwater"] = "{item:2006}: {object:58}; su altında",

	-- Step 12: The Ruins of Zul'Kunda
	-- {area:102} Ruins of Zul'Kunda
	["The {area:102}"] = "{area:102}",
	-- {npc:268992} Zimmix Sputterspark · {item:277957} Primitive Key
	-- plural, as words: Stolen Shipments = {item:277953} Stolen Shipment · Bloodscalp Berserkers = {npc:597} Bloodscalp Berserker
	["North along the coast to the ruins on the hill: the last two tablets lie there. {npc:268992}, a goblin, is caged beside the third tablet: any Bloodscalp can drop his {item:277957}. The Stolen Shipments lie at the ruins' east edge. Pick up Green Hills pages as they drop.\nCareful: the Bloodscalp Berserkers, Headhunters and Witch Doctors (36-37) hold the ruins' core: pull them one at a time."] = "Kıyı boyunca kuzeye, tepedeki harabelere git: son iki tablet orada. Bir goblin olan {npc:268992} üçüncü tabletin yanında kafeste: onun {item:277957} eşyasını herhangi bir Bloodscalp düşürebilir. Stolen Shipments harabelerin doğu ucunda. Green Hills sayfaları düştükçe topla.\nDikkat: Bloodscalp Berserkers, Headhunters ve Witch Doctors (36-37) harabelerin merkezini tutar: onları tek tek çek.",
	-- {npc:268992} Zimmix Sputterspark
	["{npc:268992}, in his cage beside the third tablet"] = "{npc:268992}, üçüncü tabletin yanındaki kafesinde",
	-- {item:277957} Primitive Key
	["{item:277957}, from the Bloodscalp trolls"] = "{item:277957}, Bloodscalp trollerinden",

	-- Step 13: Escort Zimmix Sputterspark
	-- {npc:268992} Zimmix Sputterspark
	["Escort {npc:268992}"] = "{npc:268992}'a eskortluk et",
	-- {npc:268992} Zimmix Sputterspark · {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["Lead {npc:268992} out of the ruins and keep him alive: {npc:4631} in {area:35} takes the news at the end of this loop."] = "{npc:268992}'ı harabelerden çıkar ve hayatta tut: bu turun sonunda {area:35}'deki {npc:4631} haberi alır.",
	-- {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["For {npc:4631} in {area:35}, at the end of this loop"] = "Bu turun sonunda {area:35}'deki {npc:4631} için",

	-- Step 14: Water Elementals
	-- plural, as words: Lesser Water Elementals = {npc:691} Lesser Water Elemental
	["South-west off the shore to the haunted island: the Lesser Water Elementals (36-37) rise from the water around it. Pull them one at a time."] = "",

	-- Step 15: Sin'Dall on the raptor hill
	-- {npc:729} Sin'Dall
	["{npc:729} on the raptor hill"] = "Raptor tepesindeki {npc:729}",
	-- {npc:729} Sin'Dall · {npc:717} Ajeck Rouack
	["Check the hilltop on your way to the raptors. If {npc:729} isn't here or you can't pull her alone, keep moving; {npc:717} can take the paw on the later visit."] = "Raptor'lara giderken tepeye bir bak. {npc:729} burada değilse ya da onu tek başına çekemiyorsan yoluna devam et; {npc:717} pençeyi sonraki ziyarette de alabilir.",
	-- {npc:729} Sin'Dall
	["{npc:729}'s hill"] = "{npc:729}'ın tepesi",
	-- {npc:729} Sin'Dall
	["{npc:729} (37) prowls the hilltop."] = "{npc:729} (37) tepede dolaşıyor.",

	-- Step 16: The Lashtail raptors
	["The Lashtail raptors"] = "Lashtail raptor'ları",
	-- {quest:187} Tiger Mastery · {npc:729} Sin'Dall
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	-- was: ["East from the ruins, hunt Lashtail Raptors around the hill south-west of Nesingwary's camp. If you have {quest:187}, are at least 36 and see {npc:729} (37) alone, you can take her paw here or leave the hunt for your next visit."] = "Harabelerden doğuya git, Nesingwary'nin kampının güneybatısındaki tepenin çevresinde Lashtail Raptors avla. {quest:187} görevin varsa, en az 36. seviyedeysen ve {npc:729}'ı (37) yalnız görürsen pençesini burada alabilir ya da avı bir sonraki ziyaretine bırakabilirsin."
	["East from the coast, hunt Lashtail Raptors around the hill south-west of Nesingwary's camp. If you have {quest:187}, are at least 36 and see {npc:729} (37) alone, you can take her paw here or leave the hunt for your next visit."] = "",

	-- Step 17: Ajeck Rouack
	-- {npc:717} Ajeck Rouack
	["Hand the paw to {npc:717} beside Hemet."] = "Pençeyi Hemet'in yanındaki {npc:717}'a ver.",

	-- Step 18: Nesingwary's Expedition
	-- {npc:715} Hemet Nesingwary
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["{npc:715}: the Jungle Stalkers come in 40-50"] = "{npc:715}: Jungle Stalkers 40-50 rehberinde gelir",

	-- Step 19: Rebel Camp
	-- {area:99} Rebel Camp
	["North-east up the road to the {area:99}, then back south through the jungle."] = "Yol boyunca kuzeydoğuya, {area:99}'e git, sonra ormanın içinden güneye geri dön.",
	-- {npc:733} Sergeant Yohwa
	["{npc:733}: the Commandos and Headshrinkers fell in the compound"] = "{npc:733}: yerleşkede öldürdüğün Commandos ve Headshrinkers",
	-- plural, as words: Skullsplitter Witch Doctors = {npc:670} Skullsplitter Witch Doctor
	["keep it: the Skullsplitter Witch Doctors (41-42) wait for the 40-50 Stranglethorn guide"] = "görevi elinde tut: Skullsplitter Witch Doctors (41-42) 40-50 Stranglethorn rehberini bekliyor",

	-- Step 20: Snapjaw Crocolisks
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["Snapjaw Crocolisks"] = "Snapjaw Crocolisks",
	-- {area:35} Booty Bay
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["Snapjaw Crocolisks bask along the river in the middle of the jungle, on the way south to {area:35}. Then hearth back to {area:35}: the hearthstone is still bound there from the first loop."] = "Snapjaw Crocolisk'ler, güneye {area:35}'e giderken ormanın ortasındaki nehir boyunca güneşlenir. Sonra Hearthstone ile {area:35}'e dön: ilk turdan beri hâlâ oraya bağlı.",

	-- Step 21: Tokal
	-- {npc:215643} Tokal · {object:56910} Salty Sailor Tavern · {item:4600} Cherry Grog · {npc:2832} Nixxrax Fillamug
	["{npc:215643}, whom Bibbly sent you to find, waits by the {object:56910}. He asks for a {item:4600}: {npc:2832} sells it in the tavern, a few steps away."] = "Bibbly'nin seni bulmaya gönderdiği {npc:215643}, {object:56910}'ın yanında bekliyor. Senden bir {item:4600} istiyor: {npc:2832} onu birkaç adım ötedeki tavernada satar.",
	-- {item:4600} Cherry Grog · {npc:2832} Nixxrax Fillamug
	["{item:4600}, from {npc:2832}"] = "{item:4600}, {npc:2832}'dan",

	-- Step 22: Booty Bay
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside"] = "{npc:2495}, içeride",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, upstairs in the tavern"] = "{npc:2496}, hanın üst katında",
	-- {zone:1416} Alterac Mountains
	["For Archmage Ansirem in {zone:1416}"] = "{zone:1416}'daki Archmage Ansirem için",
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, üst katta",
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, üst katta",
	-- {npc:773} Krazek · {item:4278} Lesser Bloodstone Ore · {zone:1417} Arathi Highlands · {skill:186} Mining
	-- plural, as words: Lesser Bloodstone Deposits = {object:2653} Lesser Bloodstone Deposit
	["{npc:773}, upstairs: this optional quest needs four {item:4278}. Mine Lesser Bloodstone Deposits in {zone:1417} with {skill:186} 75, or buy the ore at the Auction House or ask a miner friend. The kobolds do not drop it; skip this quest if you cannot get the ore."] = "{npc:773}, üst katta: bu isteğe bağlı görev dört {item:4278} istiyor. {zone:1417}'da {skill:186} 75 ile Lesser Bloodstone Deposits kaz ya da cevheri Auction House'tan satın al veya madenci bir arkadaşından iste. Kobold'lar bunu düşürmez; cevheri bulamıyorsan bu görevi atla.",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, içeride",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "\"Sea Wolf\" MacKinley, en üst katta",
	-- {npc:4631} Wharfmaster Lozgil
	["{npc:4631}, on the docks"] = "{npc:4631}, rıhtımda",
	-- {npc:4631} Wharfmaster Lozgil · {quest:1180} Goblin Sponsorship · {area:392} Ratchet
	["{npc:4631}: {quest:1180} from {area:392}"] = "",
	-- {npc:4631} Wharfmaster Lozgil · {npc:2496} Baron Revilgaz
	["{npc:4631}: for {npc:2496}, upstairs in the tavern"] = "{npc:4631}: hanın üst katındaki {npc:2496} için",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["East from the ruins, hunt Lashtail Raptors around the hill south-west of Nesingwary's camp. If you have {quest:187}, are at least 36 and see {npc:729} (37) alone, you can take her paw here or leave the hunt for your next visit."] = "Harabelerden doğuya git, Nesingwary'nin kampının güneybatısındaki tepenin çevresinde Lashtail Raptors avla. {quest:187} görevin varsa, en az 36. seviyedeysen ve {npc:729}'ı (37) yalnız görürsen pençesini burada alabilir ya da avı bir sonraki ziyaretine bırakabilirsin.",
	-- ["The haunted island lies just off the shore west of the second tablet: the Lesser Water Elementals rise from the water around it."] = "Perili ada, ikinci tabletin batısında, kıyının hemen açığında: Lesser Water Elementals adanın çevresinde sudan yükselir.",
	-- ["{npc:267} works in {area:42}'s town hall, a short walk from the flight master; {npc:661} stands just east of it."] = "{npc:267}, {area:42}'ın belediye binasında, uçuş ustasına kısa bir yürüyüş mesafesinde çalışır; {npc:661} binanın hemen doğusunda durur.",
	-- ["{npc:267} works in {area:42}'s town hall; {npc:661} stands just east of it."] = "{npc:267}, {area:42}'ın belediye binasında çalışır; {npc:661} binanın hemen doğusunda durur.",
	-- ["{npc:661}: the evidence lies in the {area:121}, on the next guide's way to the {zone:1435}: keep it"] = "{npc:661}: kanıt {area:121}'de, bir sonraki rehberde {zone:1435} bölgesine giden yolun üzerinde: görevi elinde tut",
}
