-- Turkish (trTR): the guide forever/40-50/shendralas (forever/40-50/shendralas.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1444} Feralas
	["About a dozen quests on a short trip into Forever's new zone (about 45-46 for the Alliance, 47 for the Horde), then on to {zone:1444}."] = "Forever'ın yeni bölgesine kısa bir gezide yaklaşık on iki görev (Alliance için yaklaşık 45-46, Horde için 47), ardından {zone:1444} bölgesine devam.",

	-- Step 1: North into Desolace
	-- {area:405} Desolace
	["North into {area:405}"] = "Kuzeye, {area:405} bölgesine",
	-- {zone:2652} Shen'dralas · {area:405} Desolace · {area:2657} Valley of Bones · {area:1099} Camp Mojache · {area:2577} Dire Maul
	["New in Forever: this guide follows what players did in {zone:2652}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{zone:2652} lies south of {area:405}, through the {area:2657}, and has no flight path of its own. From {area:1099} ride north-west on the road past {area:2577} and on north into {area:405}: the road comes out on {area:405}'s southern edge."] = "Forever'da yeni: bu rehber, oyuncuların {zone:2652}'ta yaptıklarını izler. Bir adım yanlışsa Polestar'ın Discord'unda ya da GitHub'ında bize bildir ve hangi adım olduğunu yaz.\n{zone:2652}, {area:405} bölgesinin güneyindedir; oraya {area:2657} üzerinden gidilir ve kendi uçuş noktası yoktur. {area:1099} kampından, {area:2577} önünden geçen yolda kuzeybatıya git ve kuzeye, {area:405} bölgesine devam et: yol, {area:405} bölgesinin güney kenarına çıkar.",
	-- {area:405} Desolace · {zone:1444} Feralas
	["{area:405}, where the road from {zone:1444} comes in"] = "{area:405}, {zone:1444}'tan gelen yolun girdiği yer",

	-- Step 2: Fly to Shadowprey Village
	-- {area:2408} Shadowprey Village
	["Fly to {area:2408}"] = "{area:2408}'e uç",
	-- {zone:2652} Shen'dralas · {area:405} Desolace · {area:2657} Valley of Bones · {zone:1454} Orgrimmar · {object:3202} Grom'gol · {zone:1458} Undercity
	["New in Forever: this guide follows what players did in {zone:2652}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{zone:2652} lies south of {area:405}, through the {area:2657}, and has no flight path of its own. Its quests are for levels 41-45. Coming from the Eastern Kingdoms, take the zeppelin to {zone:1454} first (from {object:3202} or the {zone:1458})."] = "Forever'da yeni: bu rehber, oyuncuların {zone:2652}'ta yaptıklarını izler. Bir adım yanlışsa Polestar'ın Discord'unda ya da GitHub'ında bize bildir ve hangi adım olduğunu yaz.\n{zone:2652}, {area:405} bölgesinin güneyindedir; oraya {area:2657} üzerinden gidilir ve kendi uçuş noktası yoktur. Görevleri 41-45. seviyeler içindir. Eastern Kingdoms'dan geliyorsan önce zeplinle {zone:1454}'a git ({object:3202}'dan ya da {zone:1458}'den).",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 3: Fly to Nijel's Point
	-- {area:608} Nijel's Point
	["Fly to {area:608}"] = "{area:608}'e uç",
	-- {zone:2652} Shen'dralas · {area:405} Desolace · {area:2657} Valley of Bones · {area:150} Menethil Harbor
	["New in Forever: this guide follows what players did in {zone:2652}. If a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\n{zone:2652} lies south of {area:405}, through the {area:2657}, and has no flight path of its own. Its quests are for levels 41-45. Coming from the Eastern Kingdoms, take the boat from {area:150} to Theramore first."] = "Forever'da yeni: bu rehber, oyuncuların {zone:2652}'ta yaptıklarını izler. Bir adım yanlışsa Polestar'ın Discord'unda ya da GitHub'ında bize bildir ve hangi adım olduğunu yaz.\n{zone:2652}, {area:405} bölgesinin güneyindedir; oraya {area:2657} üzerinden gidilir ve kendi uçuş noktası yoktur. Görevleri 41-45. seviyeler içindir. Eastern Kingdoms'dan geliyorsan önce {area:150}'dan Theramore'a giden gemiye bin.",

	-- Step 4: Into the Valley of Bones
	-- {area:2657} Valley of Bones
	["Into the {area:2657}"] = "{area:2657}'a giriş",
	-- {area:405} Desolace · {area:2408} Shadowprey Village · {area:606} Gelkis Village · {area:2657} Valley of Bones · {area:16651} Shen'dralas
	["Ride east along {area:405}'s southern edge (from {area:2408}: past {area:606}): the {area:2657} opens there into {area:16651}."] = "{area:405} bölgesinin güney kenarı boyunca doğuya git ({area:2408}'den: {area:606}'in önünden geçerek): {area:2657} orada {area:16651}'a açılır.",

	-- Step 5: Into the Valley of Bones
	-- {area:608} Nijel's Point · {area:405} Desolace · {area:604} Magram Village · {area:2657} Valley of Bones · {area:16651} Shen'dralas
	["Ride south from {area:608} down the road through eastern {area:405} to {area:604}: just past its western edge the path climbs into the {area:2657} and {area:16651}."] = "{area:608}'ten, {area:405} bölgesinin doğusundan geçen yolda güneye, {area:604}'e git: köyün batı kenarını geçer geçmez patika {area:2657}'a ve {area:16651}'a tırmanır.",

	-- Step 6: The Valley of Bones: a Tattered Journal
	-- {area:2657} Valley of Bones · {quest:93644} Tattered Journal
	["The {area:2657}: a {quest:93644}"] = "{area:2657}: bir {quest:93644}",
	-- {quest:93644} Tattered Journal · {zone:2652} Shen'dralas · {area:2657} Valley of Bones
	-- plural, as words: Outcast Necromancers = {npc:11559} Outcast Necromancer · Magram Necromancers = {npc:253272} Magram Necromancer
	["New in Forever: if a step is wrong, tell us on Polestar's Discord or GitHub and name the step.\nThe Outcast Necromancers and the Magram Necromancers of the valley drop a {quest:93644} whose writer lives in {zone:2652}: players got it within a few kills. Take it from the Outcast Necromancers and leave the Magram alone: the Magram centaurs leave you be until you attack, but once you have killed Magram the whole clan turns on you, and their Necrokhans (level 45, elites) stand around the western pylon you repair later.\nThe Gelkis and Magram centaurs have {area:2657} quest chains of their own, worth about 20,000 to 30,000 more experience, but each chain asks for Honored with its clan. The two clans are rivals, so work for one of them: the Gelkis and Magram Centaur Reputation guide, under Reputation, shows how."] = "Forever'da yeni: bir adım yanlışsa Polestar'ın Discord'unda ya da GitHub'ında bize bildir ve hangi adım olduğunu yaz.\nVadideki Outcast Necromancers ve Magram Necromancers, yazarı {zone:2652}'ta yaşayan bir {quest:93644} düşürür: oyuncular onu birkaç öldürmede düşürdü. Onu Outcast Necromancers'dan al ve Magram'lara bulaşma: Magram kentaurları sen saldırana kadar sana ilişmez, ama bir Magram öldürdüğün anda bütün klan sana düşman olur ve klanın Necrokhans adlı elitleri (45. seviye) daha sonra tamir edeceğin batı pilonunun çevresinde durur.\nGelkis ve Magram kentaurlarının kendi {area:2657} görev zincirleri var ve bunlar yaklaşık 20.000 ile 30.000 arası ek XP değerinde, ama her zincir kendi klanıyla Honored ister. İki klan birbirinin rakibidir, o yüzden yalnızca biri için çalış: İtibar başlığı altındaki Gelkis ve Magram Centaur itibar rehberi nasıl yapılacağını gösterir.",

	-- Step 7: The western pylon
	["The western pylon"] = "Batı pilonu",
	-- {quest:92914} Strange Pylons
	-- plural, as words: Decrepit Pylon Protectors = {npc:252711} Decrepit Pylon Protector · Magram Necrokhans = {npc:253274} Magram Necrokhan
	["East through the valley to the strange crystal on its pedestal: clicking it starts {quest:92914}. The Decrepit Pylon Protectors (levels 42-43) around it are the mana elementals that guard it. Corpsefeeders (level 45, elite) roam the valley east of here.\nCareful: click the crystal from the road on its west side and move on: the Protectors stand two and three together east and north-east of it, where Corpsefeeders and the Magram Necrokhans (elites, 45) walk too."] = "Vadiden doğuya, kaidesinin üzerindeki tuhaf kristale git: ona tıklayınca {quest:92914} görevi başlar. Çevresindeki Decrepit Pylon Protectors (42-43. seviye), onu koruyan mana elementalleridir. Buranın doğusundaki vadide Corpsefeeders (45. seviye, elit) dolaşır.\nDikkat: kristale batı tarafındaki yoldan tıkla ve yoluna devam et: Protectors onun doğusunda ve kuzeydoğusunda ikişer üçer durur; Corpsefeeders ve Magram Necrokhans (elitler, 45) da orada dolaşır.",

	-- Step 8: Bristleback Retreat: the eastern pylon
	-- {area:16677} Bristleback Retreat
	["{area:16677}: the eastern pylon"] = "{area:16677}: doğu pilonu",
	-- {area:16677} Bristleback Retreat · {npc:253527} Kog'thug the Brave
	["East along the valley road to the quilboar of {area:16677}: the second pylon stands at the eastern end of their camp. A Corpsefeeder (level 45, elite) walks this road: let it pass. The Bristlebacks (levels 42-43) attack on sight; {npc:253527} (level 43, elite) and his bodyguards hold the south side of the camp."] = "Vadi yolu boyunca doğuya, {area:16677}'teki quilboar'lara git: ikinci pilon kamplarının doğu ucunda durur. Bu yolda bir Corpsefeeder (45. seviye, elit) dolaşır: geçmesine izin ver. Bristlebacks (42-43. seviye) seni görünce saldırır; {npc:253527} (43. seviye, elit) ve korumaları kampın güney tarafını tutar.",
	["the eastern pylon"] = "doğu pilonu",

	-- Step 9: The temple of Shen'dralas: the third pylon
	-- {zone:2652} Shen'dralas
	["The temple of {zone:2652}: the third pylon"] = "{zone:2652} tapınağı: üçüncü pilon",
	["South to the Shen'dralar temple at the zone's heart, keeping west of Kog'thug's bodyguards: the third pylon stands inside. The temple's guards are neutral: leave them be."] = "Kog'thug'ın korumalarının batısında kalarak güneye, bölgenin kalbindeki Shen'dralar tapınağına git: üçüncü pilon içeride durur. Tapınağın muhafızları tarafsızdır: onlara dokunma.",

	-- Step 10: Evenshade's Overlook
	-- {npc:253471} Mordent Evenshade · {quest:93644} Tattered Journal
	["North-west from the temple to {npc:253471}'s camp on the overlook, beside the spirit healer: the {quest:93644} is his, and he wants to hear about the pylons."] = "Tapınaktan kuzeybatıya, seyir tepesinde ruh şifacısının yanındaki {npc:253471}'in kampına git: {quest:93644} onun ve pilonlar hakkında bilgi almak istiyor.",

	-- Step 11: North into Desolace
	-- {npc:253471} Mordent Evenshade · {area:405} Desolace · {area:604} Magram Village
	["{npc:253471} wants a fragment and a shard of the pylons back from {area:405}'s two centaur villages: {area:604} lies just beyond the valley's northern way out.\nCareful: if you have killed Magram or Gelkis centaurs, that clan's guards may attack you when you walk into its village."] = "{npc:253471}, pilonlardan kalan bir parça ve bir kırığı {area:405} bölgesindeki iki kentaur köyünden geri getirmeni istiyor: {area:604}, vadinin kuzey çıkışının hemen ötesindedir.\nDikkat: Magram ya da Gelkis kentaurları öldürdüysen, o klanın köyüne girdiğinde muhafızları sana saldırabilir.",

	-- Step 12: Magram Village
	-- {item:255656} Pylon Fragment
	-- plural, as words: Magram Guardians = {npc:255560} Magram Guardian
	["The {item:255656} lies at the western edge of the village; Magram Guardians (levels 39-41) watch over it. They leave you be unless you have fought the Magram: pick the fragment up without a fight. Every Magram you kill turns the clan against you, and back in the valley that means the Necrokhans (level 45, elites) at the western pylon as well."] = "{item:255656} köyün batı kenarında durur; Magram Guardians (39-41. seviye) onu korur. Magram'larla savaşmadıysan sana ilişmezler: parçayı savaşmadan al. Öldürdüğün her Magram klanı sana düşman eder; vadiye döndüğünde bu, batı pilonundaki Necrokhans (45. seviye, elitler) için de geçerlidir.",

	-- Step 13: Gelkis Village
	-- {area:405} Desolace · {area:606} Gelkis Village · {item:255657} Pylon Shard
	-- plural, as words: Gelkis Guardians = {npc:255561} Gelkis Guardian
	["West along {area:405}'s southern edge to {area:606}: the {item:255657} lies at its southern end, watched by Gelkis Guardians (levels 39-41)."] = "{area:405} bölgesinin güney kenarı boyunca batıya, {area:606}'e git: {item:255657} köyün güney ucunda durur ve Gelkis Guardians (39-41. seviye) onu korur.",

	-- Step 14: Back into the Valley of Bones
	-- {area:2657} Valley of Bones
	["Back into the {area:2657}"] = "{area:2657}'a geri dön",
	-- {area:405} Desolace · {area:2657} Valley of Bones · {area:16651} Shen'dralas
	["East again along {area:405}'s southern edge: the {area:2657} opens into {area:16651}."] = "Yine {area:405} bölgesinin güney kenarı boyunca doğuya git: {area:2657}, {area:16651}'a açılır.",

	-- Step 16: The temple: the Mana Sieve
	-- {item:255662} Mana Sieve
	["The temple: the {item:255662}"] = "Tapınak: {item:255662}",
	-- {npc:253471} Mordent Evenshade · {item:255662} Mana Sieve · {npc:255486} Historian Biraxas · {quest:96018} Powering the Pylons
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift
	["{npc:253471} sends you for the {item:255662}, kept inside the temple beside {npc:255486}. {quest:96018} asks you to gather mana with the Sieve before you repair the pylons: with it in your bags you can handle the Unstable Mana Rifts, the floating sparks of mana all along the road north."] = "{npc:253471} seni tapınağın içinde, {npc:255486}'ın yanında saklanan {item:255662} için gönderir. {quest:96018} görevi, pilonları tamir etmeden önce Sieve ile mana toplamanı ister: o çantandayken, kuzeye giden yol boyunca süzülen mana kıvılcımlarını, yani Unstable Mana Rifts'i kullanabilirsin.",

	-- Step 17: Unstable Mana Rifts: mana for the western pylon
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift
	["Unstable Mana Rifts: mana for the western pylon"] = "Unstable Mana Rifts: batı pilonu için mana",
	-- {item:255662} Mana Sieve
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift · Coalesced Mana Crystals = {item:255667} Coalesced Mana Crystal
	["Walk through the blue sparks that spawn from Unstable Mana Rifts to collect Coalesced Mana Crystals. Keep the {item:255662} in your bags. The rifts are along the road north. Each repair uses four crystals."] = "Coalesced Mana Crystal toplamak için Unstable Mana Rift'lerden çıkan mavi kıvılcımların içinden geç. {item:255662} çantanda kalsın. Yarıklar kuzeye giden yol boyunca. Her tamir dört kristal harcar.",
	-- {item:255667} Coalesced Mana Crystal · {item:255662} Mana Sieve
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift
	["{item:255667}, from the Unstable Mana Rifts with the {item:255662}"] = "{item:255667}, {item:255662} ile Unstable Mana Rifts'ten",

	-- Step 18: The road south of the western pylon
	["The road south of the western pylon"] = "Batı pilonunun güneyindeki yol",
	-- {npc:252711} Decrepit Pylon Protector · {item:271882} Pile of Pylon Parts
	-- plural, as words: Coalesced Mana Crystals = {item:255667} Coalesced Mana Crystal · Magram Necrokhans = {npc:253274} Magram Necrokhan · Nascent Pylon Protectors = {npc:276401} Nascent Pylon Protector
	["The road just south of the pylon, on its west edge, is the quiet side, with no Protectors behind, and from there one {npc:252711} at a time comes away, the one nearest the pylon's south side first. The {item:271882}' Repair and Recharge Pylon takes the four Coalesced Mana Crystals.\nCareful: stay off the pylon's east and north-east side. The Protectors stand there two and three together, a Corpsefeeder (level 45, elite) walks among them and the Magram Necrokhans (elites, 45) stand just beyond: nearly every recorded death at this pylon happened east of it. If the Magram attack you (they do once you have killed Magram), wait at the arrow until any Necrokhan by the pylon walks off before you pull. Nascent Pylon Protectors (elites, 43) wander the road south of it: let them pass.\nIf you die here, walk your ghost back to the arrow before you come back to life: players who rose beside the pylon died again within seconds."] = "Pilonun hemen güneyindeki yolun batı kenarı sakin taraftır, arkada hiç Protector olmaz; oradan her seferinde tek bir {npc:252711} çekebilirsin, önce pilonun güney tarafına en yakın olanı. {item:271882}'ın Repair and Recharge Pylon büyüsü dört Coalesced Mana Crystal'ı harcar.\nDikkat: pilonun doğu ve kuzeydoğu tarafından uzak dur. Protectors orada ikişer üçer durur, aralarında bir Corpsefeeder (45. seviye, elit) dolaşır ve hemen ötede Magram Necrokhans (elitler, 45) bekler: bu pilonda kaydedilen ölümlerin neredeyse hepsi doğu tarafında oldu. Magram'lar sana saldırırsa (bir Magram öldürdüysen saldırırlar), çekmeden önce pilonun yanındaki Necrokhan uzaklaşana kadar okun gösterdiği yerde bekle. Pilonun güneyindeki yolda Nascent Pylon Protectors (elitler, 43) dolaşır: geçmelerine izin ver.\nBurada ölürsen, dirilmeden önce hayaletinle okun gösterdiği yere geri yürü: pilonun yanında dirilen oyuncular saniyeler içinde yeniden öldü.",
	["the road just south of the western pylon"] = "batı pilonunun hemen güneyindeki yol",

	-- Step 19: The western pylon: repair it
	["The western pylon: repair it"] = "Batı pilonu: tamir et",
	-- {item:271882} Pile of Pylon Parts
	["Pull a single Protector down to the road, then use the {item:271882} on the pylon's west side."] = "Tek bir Protector'ı yola çek, sonra pilonun batı tarafında {item:271882}'ı kullan.",
	-- {item:271882} Pile of Pylon Parts · {spell:1289727} Repair and Recharge Pylon
	["{item:271882}: {spell:1289727} on the pylon's west side"] = "{item:271882}: pilonun batı tarafında {spell:1289727}",

	-- Step 20: Unstable Mana Rifts: mana for the eastern pylon
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift
	["Unstable Mana Rifts: mana for the eastern pylon"] = "Unstable Mana Rifts: doğu pilonu için mana",
	-- {area:16677} Bristleback Retreat · {item:255662} Mana Sieve
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift · Coalesced Mana Crystals = {item:255667} Coalesced Mana Crystal
	-- was: ["Walk through the blue sparks that spawn from Unstable Mana Rifts to collect Coalesced Mana Crystals. Keep the {item:255662} in your bags. Gather four more for the eastern repair."] = "Coalesced Mana Crystal toplamak için Unstable Mana Rift'lerden çıkan mavi kıvılcımların içinden geç. {item:255662} çantanda kalsın. Doğudaki tamir için dört tane daha topla."
	["Walk through the blue sparks that spawn from Unstable Mana Rifts along the road east toward {area:16677} to collect Coalesced Mana Crystals. Keep the {item:255662} in your bags. Gather four more for the eastern repair."] = "",
	-- {item:255667} Coalesced Mana Crystal · {item:255662} Mana Sieve
	-- plural, as words: Unstable Mana Rifts = {npc:264149} Unstable Mana Rift
	["{item:255667}, from the Unstable Mana Rifts along the valley road with the {item:255662}"] = "",

	-- Step 21: Bristleback Retreat: repair the eastern pylon
	-- {area:16677} Bristleback Retreat
	["{area:16677}: repair the eastern pylon"] = "{area:16677}: doğu pilonunu tamir et",
	-- {item:271882} Pile of Pylon Parts · {npc:252711} Decrepit Pylon Protector · {npc:253527} Kog'thug the Brave
	["East along the valley road to the eastern pylon and repair it the same way with the {item:271882}, coming in from the west and pulling the nearest {npc:252711} away first: {npc:253527} (level 43, elite) and his bodyguards hold the south side of the quilboar camp, and a Corpsefeeder (level 45, elite) walks the road."] = "Vadi yolu boyunca doğuya, doğu pilonuna git ve onu da aynı şekilde {item:271882} ile tamir et; batıdan yaklaş ve önce en yakındaki {npc:252711} yaratığını uzağa çek: {npc:253527} (43. seviye, elit) ve korumaları quilboar kampının güney tarafını tutar, yolda da bir Corpsefeeder (45. seviye, elit) dolaşır.",
	-- {item:271882} Pile of Pylon Parts · {spell:1289727} Repair and Recharge Pylon
	["{item:271882}: {spell:1289727} on the eastern pylon"] = "{item:271882}: doğu pilonunda {spell:1289727}",

	-- Step 22: Evenshade's Overlook
	-- {npc:253471} Mordent Evenshade · {quest:93016} A Brief History Lesson
	["Back west along the valley road and south to {npc:253471}. {quest:93016} asks you to hear him out: talk to him once more, then hand it in."] = "Vadi yolundan batıya dön ve güneye, {npc:253471}'e git. {quest:93016} görevi onu sonuna kadar dinlemeni ister: onunla bir kez daha konuş, sonra görevi teslim et.",
	-- {npc:253471} Mordent Evenshade
	["{npc:253471}: hear him out"] = "{npc:253471}: onu sonuna kadar dinle",

	-- Step 23: Prowlers: Partially Digested Collar
	-- {item:259461} Partially Digested Collar
	-- plural, as words: Prowlers = {npc:255207} Prowler
	["Prowlers: {item:259461}"] = "",
	-- {area:16678} Evenshade's Overlook · {npc:255385} Liranne · {item:259461} Partially Digested Collar
	-- plural, as words: Prowlers = {npc:255207} Prowler · Nascent Pylon Protectors = {npc:276401} Nascent Pylon Protector
	["Optional: Prowlers (levels 41-43) roam the slopes south-east of {area:16678} toward {npc:255385} and usually drop a {item:259461} within one or two kills. Keep clear of the elite Nascent Pylon Protectors that wander the road."] = "",
	-- {item:259461} Partially Digested Collar
	-- plural, as words: Prowlers = {npc:255207} Prowler
	["{item:259461}, from Prowlers"] = "",

	-- Step 24: Liranne
	-- {npc:255385} Liranne · {npc:255207} Prowler
	["{npc:255385}, north of the temple, knows whose collar the {npc:255207} carried."] = "",

	-- Step 25: The temple: Magister Kirandis
	-- {npc:254656} Magister Kirandis
	["The temple: {npc:254656}"] = "Tapınak: {npc:254656}",
	-- {npc:254656} Magister Kirandis · {npc:254578} Mithera · {quest:93341} Forlorn Gardens
	["{npc:254656} waits inside the temple. Then {npc:254578}, on the temple's eastern side, has work in the {quest:93341}."] = "{npc:254656} tapınağın içinde bekliyor. Ardından tapınağın doğu tarafındaki {npc:254578}'nın {quest:93341}'da senin için bir işi var.",

	-- Step 26: The Forlorn Gardens: the pedestal
	-- {quest:93341} Forlorn Gardens
	["The {quest:93341}: the pedestal"] = "{quest:93341}: kaide",
	-- {quest:93341} Forlorn Gardens
	["East of the temple the {quest:93341} have run wild, and their plants attack on sight. Examine the pedestal at the gardens' southern end."] = "Tapınağın doğusundaki {quest:93341} vahşileşmiş ve bitkileri seni görünce saldırıyor. Bahçelerin güney ucundaki kaideyi incele.",

	-- Step 28: The Forlorn Gardens
	-- {quest:93341} Forlorn Gardens
	["The {quest:93341}"] = "{quest:93341}",
	-- {npc:254674} Woodwyrd · {area:2100} Maraudon
	-- plural, as words: Rowdy Roses = {npc:254566} Rowdy Rose · Terrible Tulips = {npc:254567} Terrible Tulip · Malevolent Marigolds = {npc:254572} Malevolent Marigold · Nascent Pylon Protectors = {npc:276401} Nascent Pylon Protector
	["Rowdy Roses and Terrible Tulips grow all over the gardens; the Malevolent Marigolds keep to the northern part. {npc:254674}, the treant in the middle of the gardens, has a request of his own that needs water from {area:2100}, a dungeon: this guide leaves it.\nThe Shen'dralar who wander the gardens are neutral, like the temple's guards: leave them be and pull the flowers away from them. Careful: Nascent Pylon Protectors (elites, 43) wander the zone's middle, the gardens too: keep clear of them."] = "Rowdy Roses ve Terrible Tulips bahçelerin her yerinde yetişir; Malevolent Marigolds kuzey kısımda kalır. Bahçelerin ortasındaki treant {npc:254674}'ün kendine ait bir isteği var ve bunun için bir zindan olan {area:2100}'dan su gerekiyor: bu rehber onu atlıyor.\nBahçelerde dolaşan Shen'dralar, tapınağın muhafızları gibi tarafsızdır: onlara dokunma ve çiçekleri onlardan uzağa çek. Dikkat: Nascent Pylon Protectors (elitler, 43) bölgenin ortasında, bahçelerde de dolaşır: onlardan uzak dur.",

	-- Step 29: Mithera
	-- {npc:255486} Historian Biraxas · {npc:254656} Magister Kirandis · {npc:252711} Decrepit Pylon Protector
	["{npc:255486}, inside the temple, has a task for you now that you have met {npc:254656}: the heart of a {npc:252711} (42-43, not elite), a short ride back up the road north."] = "{npc:254656} ile tanıştığına göre tapınağın içindeki {npc:255486}'ın senin için bir işi var: kuzeye giden yolda biraz geri gidince bulacağın bir {npc:252711}'ın kalbi (42-43, elit değil).",

	-- Step 30: A Heart of Crystal
	["The west face of the western pylon, where it was repaired, is the quiet side. Elite patrols pass on the road, and the Protectors stand in groups around the east side."] = "Batı pilonunun, tamir edildiği batı yüzü sakin taraftır. Yoldan elit devriyeler geçer, Protector'lar da doğu tarafında gruplar hâlinde durur.",

	-- Step 32: Mana Mania
	-- {item:286648} Depleted Crystal Heart · {npc:264149} Unstable Mana Rift · {npc:276401} Nascent Pylon Protector
	["The {item:286648} goes into an {npc:264149} on the road north of the temple. The {npc:276401} that comes out is an elite (level 43) but comes alone: most players in our recordings killed it without a group, from level 41 up."] = "{item:286648}, tapınağın kuzeyindeki yolda bulunan bir {npc:264149}'e atılır. İçinden çıkan {npc:276401} bir elittir (43. seviye) ama yalnız gelir: kayıtlarımızdaki oyuncuların çoğu onu grupsuz, 41. seviyeden itibaren öldürdü.",

	-- Step 33: Shadowprey Village
	-- {zone:2652} Shen'dralas · {area:2657} Valley of Bones · {area:405} Desolace · {area:2408} Shadowprey Village · {area:1637} Orgrimmar · {zone:1444} Feralas · {area:1099} Camp Mojache · {zone:1445} Dustwallow Marsh
	-- was: ["{zone:2652} is done. Ride back north through the {area:2657} and west along {area:405}'s southern edge to {area:2408} and fly to {area:1637}: the next guide picks up there, with the {zone:1444} guide's hand-ins. Keep your hearthstone (bound at {area:1099}): the next guide uses it to get from {area:1637} back to {area:1099}."] = "{zone:2652} tamam. {area:2657} üzerinden kuzeye dön, {area:405} bölgesinin güney kenarı boyunca batıya, {area:2408}'e git ve {area:1637}'a uç: sonraki rehber {zone:1444} rehberinin görev teslimleriyle oradan devam eder. Hearthstone'unu kullanmadan sakla ({area:1099} kampına bağlı): sonraki rehber onu {area:1637}'dan {area:1099} kampına dönmek için kullanır."
	["{zone:2652} is done. Ride back north through the {area:2657} and west along {area:405}'s southern edge to {area:2408} and fly to {area:1637}: the next guide picks up there, with the {zone:1444} guide's hand-ins. Keep your hearthstone (bound at {area:1099}): the next guide uses it to get from {zone:1445} back to {area:1099}."] = "",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "{area:2408} uçuş ustası",

	-- Step 34: Back to your route
	["Back to your route"] = "Rotana geri dön",
	-- {zone:2652} Shen'dralas · {zone:1444} Feralas · {area:2657} Valley of Bones · {area:405} Desolace · {area:1108} Forgotten Coast · {area:1116} Feathermoon Stronghold
	["{zone:2652} is done. Your {zone:1444} guide picks up from here: ride back north through the {area:2657}, west along {area:405}'s southern edge and south into {zone:1444}, to the dock on the {area:1108} where the boat crosses to {area:1116}."] = "{zone:2652} tamam. {zone:1444} rehberin buradan devam eder: {area:2657} üzerinden kuzeye dön, {area:405} bölgesinin güney kenarı boyunca batıya git, sonra güneye, {zone:1444} bölgesine in ve {area:1108}'taki iskeleye git; gemi oradan {area:1116}'a geçer.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["A Prowler gave up a {quest:93568}: {npc:255385}, north of the temple, knows whose it was."] = "Bir Prowler'dan bir {quest:93568} çıktı: tapınağın kuzeyindeki {npc:255385} onun kime ait olduğunu biliyor.",
	-- ["The Unstable Mana Rifts are the floating sparks along the road north, and with the {item:255662} in the bags they give Coalesced Mana Crystals. Each pylon takes four, and the repair uses them up."] = "Unstable Mana Rifts, kuzeye giden yol boyunca süzülen kıvılcımlardır; çantanda {item:255662} varken sana Coalesced Mana Crystal verirler. Her pilon dört tane ister ve tamir onları tüketir.",
	-- ["The western repair used up the crystals, and the {item:271882} needs four more Coalesced Mana Crystals for the next repair."] = "Batıdaki tamir kristalleri bitirdi; bir sonraki tamir için {item:271882} dört Coalesced Mana Crystal daha ister.",
	-- ["Walk through the blue sparks that spawn from Unstable Mana Rifts to collect Coalesced Mana Crystals. Keep the {item:255662} in your bags. Gather four more for the eastern repair."] = "Coalesced Mana Crystal toplamak için Unstable Mana Rift'lerden çıkan mavi kıvılcımların içinden geç. {item:255662} çantanda kalsın. Doğudaki tamir için dört tane daha topla.",
	-- ["{zone:2652} is done. Ride back north through the {area:2657} and west along {area:405}'s southern edge to {area:2408} and fly to {area:1637}: the next guide picks up there, with the {zone:1444} guide's hand-ins. Keep your hearthstone (bound at {area:1099}): the next guide uses it to get from {area:1637} back to {area:1099}."] = "{zone:2652} tamam. {area:2657} üzerinden kuzeye dön, {area:405} bölgesinin güney kenarı boyunca batıya, {area:2408}'e git ve {area:1637}'a uç: sonraki rehber {zone:1444} rehberinin görev teslimleriyle oradan devam eder. Hearthstone'unu kullanmadan sakla ({area:1099} kampına bağlı): sonraki rehber onu {area:1637}'dan {area:1099} kampına dönmek için kullanır.",
}
