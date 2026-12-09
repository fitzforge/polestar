-- Turkish (trTR): the guide forever/horde/05-stonetalon-mountains (forever/horde/05-stonetalon-mountains.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Taskmaster Fizzule
	-- {area:382} Sludge Fen · {item:8051} Flare Gun
	["On the way north from Seereth's camp, the Venture Co. tower is north of the {area:382}, east of the road. Fizzule attacks anyone who comes near without the signal: two flares from {item:8051}, then a /salute."] = "Seereth'in kampından kuzeye giderken Venture Co. kulesi {area:382}'in kuzeyinde, yolun doğusunda. Fizzule, işaret vermeden yaklaşan herkese saldırır: işaret, {item:8051} ile iki fişek, ardından bir /salute.",
	["/salute at Fizzule"] = "Fizzule'a /salute yap",
	-- {quest:2478} Mission: Possible But Not Probable
	["{quest:2478} is for level 23 or more: the tower's drones are 25 and Gallywix a 23 elite. Do it when you can, with a group, from the Class guide Poisons (Horde)."] = "{quest:2478} görevi 23. seviye ve üstü içindir: kulenin drone'ları 25, Gallywix ise 23 elit. Yapabildiğinde, bir grupla, Poisons (Horde) sınıf rehberinden yap.",

	-- Step 2: Kadrak
	-- {zone:1413} Barrens · {npc:8582} Kadrak · {area:1703} Mor'shan Rampart · {zone:1440} Ashenvale
	["From Seereth's camp head north-east across the {zone:1413} to the road north of the Crossroads; Rogues coming from Fizzule's tower head west to it. {npc:8582} stands on the watch tower of the {area:1703} where the road enters {zone:1440}."] = "Seereth'in kampından {zone:1413} bölgesini kuzeydoğuya geçerek Crossroads'un kuzeyindeki yola git; Fizzule'ün kulesinden gelen Rogue'lar batıya, yola gider. {npc:8582}, yolun {zone:1440} bölgesine girdiği yerde, {area:1703} surundaki gözetleme kulesinde durur.",

	-- Step 3: Into Ashenvale
	-- {zone:1440} Ashenvale
	["Into {zone:1440}"] = "{zone:1440} bölgesine",
	-- {area:431} Splintertree Post
	["The road north to {area:431}"] = "Kuzeye, {area:431} karakoluna giden yol",

	-- Step 4: Splintertree Post
	-- {area:431} Splintertree Post · {npc:12696} Senani Thunderheart · {area:428} Night Run · {npc:12867} Kuray'bin · {quest:6503} Ashenvale Outrunners · {zone:1440} Ashenvale
	["{area:431} is just north up the road. Coming in from the south, the flight master and {npc:12696}'s hunt board at {area:428} come first, then the vendors. {npc:12867} at the lumber camp offers {quest:6503}: leave it for the next {zone:1440} visit, at 26."] = "{area:431}, yolun hemen kuzeyinde. Güneyden gelirken önce uçuş ustası ve {area:428} alanındaki {npc:12696}'ın av panosu, sonra satıcılar gelir. Kereste kampındaki {npc:12867}, {quest:6503} görevini verir: 26. seviyedeki bir sonraki {zone:1440} ziyaretine bırak.",
	-- {npc:12696} Senani Thunderheart · {zone:1440} Ashenvale
	["{npc:12696}'s hunt targets Ursangous and Shadumbra are for the next {zone:1440} visit, at 26; Sharptalon (31) only from level 30."] = "{npc:12696}'ın av hedefleri Ursangous ve Shadumbra, 26. seviyedeki bir sonraki {zone:1440} ziyareti içindir; Sharptalon (31) ise ancak 30. seviyeden itibaren.",

	-- Step 5: Ashenvale Outrunners
	-- {quest:6503} Ashenvale Outrunners
	["The night elf {quest:6503} (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them."] = "Gece elfi {quest:6503} (23-24) kereste kampının güneyindeki ve güneydoğusundaki ormanda sinsice dolaşır; gizlilik kullanırlar, gözünü dört aç.",

	-- Step 6: Warsong lumber camp
	["Warsong lumber camp"] = "Warsong kereste kampı",
	-- {npc:12867} Kuray'bin
	["Back to {npc:12867} at the lumber camp, on the road north to Splintertree."] = "Splintertree'ye giden yolda, kereste kampındaki {npc:12867}'in yanına dön.",

	-- Step 7: Va'xug Firefure
	-- {npc:267214} Va'xug Firefure · {area:415} Astranaar
	-- plural, as words: Shadowhorn Stags = {npc:3817} Shadowhorn Stag · Ashenvale Bears = {npc:3809} Ashenvale Bear
	["On the way west, {npc:267214} is stuck in a ravine south of the main road, south-east of {area:415}. Shadowhorn Stags and Ashenvale Bears roam the woods all around it."] = "Batıya giderken {npc:267214}, ana yolun güneyinde, {area:415}'ın güneydoğusundaki dar bir vadide sıkışıp kalmış. Çevresindeki ormanda Shadowhorn Stag ve Ashenvale Bear'lar dolaşır.",

	-- Step 8: A Void Path
	-- {npc:267214} Va'xug Firefure · {npc:271181} Eye of Kilrogg
	["Steer {npc:267214}'s {npc:271181} out of the ravine to the main road within four minutes; if the channel breaks, ask {npc:267214} again."] = "{npc:267214} sana {npc:271181} kontrolünü verir: onu dört dakika içinde dar vadiden ana yola yönlendir; kanal kesilirse {npc:267214} ile tekrar konuş.",
	-- {npc:271181} Eye of Kilrogg
	["{npc:271181}, on the road"] = "{npc:271181}, yolda",

	-- Step 9: Zoram'gar Outpost
	-- {zone:1440} Ashenvale · {area:415} Astranaar · {area:2897} Zoram'gar Outpost · {area:414} Zoram Strand · {npc:12719} Marukai · {npc:12717} Muglash · {npc:12863} Warsong Runner
	["Head west along the main road across {zone:1440}, past {area:415} (Alliance: keep to the road), to the coast. {area:2897} is on the {area:414} in the north-west: {npc:12719} and {npc:12717} stand around it, the {npc:12863} beside the flight master. Its other quests, Thistlefur's among them, are for the next visit, at 26."] = "Ana yol boyunca batıya {zone:1440} bölgesini geç, {area:415}'ı geride bırak (Alliance kasabası: yoldan ayrılma) ve kıyıya var. {area:2897}, kuzeybatıdaki {area:414} kıyısında: {npc:12719} ve {npc:12717} karakolun çevresinde, {npc:12863} uçuş ustasının yanında durur. Oradaki diğer görevler, Thistlefur'unkiler de dahil, 26. seviyedeki bir sonraki ziyaret içindir.",
	-- {npc:12717} Muglash
	["{npc:12717}: take it last, his escort starts at once"] = "{npc:12717}: bunu en son al, eskortu hemen başlar",

	-- Step 10: Vorsha the Lasher
	-- {npc:12717} Muglash · {npc:12940} Vorsha the Lasher · {npc:12719} Marukai
	["{npc:12717} walks north up the strand to a naga brazier. Put the brazier out, then guard him through the naga waves until {npc:12940} is dead; the Wrathtail naga drop the heads {npc:12719} wants."] = "{npc:12717}, kıyı boyunca kuzeye, bir naga mangalına yürür. Mangalı söndür, sonra {npc:12940} ölene kadar naga dalgalarına karşı onu koru; {npc:12719} için gereken kafaları Wrathtail nagaları düşürür.",
	["Naga brazier"] = "Naga mangalı",

	-- Step 11: Naga heads
	["Naga heads"] = "Naga kafaları",
	["Every Wrathtail naga along the strand north of the outpost drops heads."] = "Karakolun kuzeyindeki kıyı boyunca her Wrathtail nagası kafa düşürür.",

	-- Step 12: Zoram'gar Outpost
	["Back to the outpost."] = "Karakola geri dön.",

	-- Step 13: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {quest:1063} The Elder Crone · {area:1638} Thunder Bluff · {area:2897} Zoram'gar Outpost · {npc:4046} Magatha Grimtotem · {npc:3419} Apothecary Zamah · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1454} Orgrimmar
	["{quest:1063} first: fly to {area:1638} from the {area:2897} flight master. {npc:4046} and {npc:3419} send you to {npc:2216} in {area:272}, the next guide's base, and {area:1638}'s flight path takes you on to {zone:1454}."] = "Önce {quest:1063}: {area:2897} uçuş ustasından {area:1638}'a uç. {npc:4046} ve {npc:3419} seni sonraki rehberin üssü olan {area:272} kasabasındaki {npc:2216}'a gönderir; {area:1638}'ın uçuş noktası da seni {zone:1454}'a götürür.",
	-- {area:2897} Zoram'gar Outpost
	["{area:2897} flight master"] = "{area:2897} uçuş ustası",

	-- Step 14: Fly to Camp Taurajo
	-- {area:378} Camp Taurajo
	["Fly to {area:378}"] = "{area:378}'ya uç",
	-- {quest:1063} The Elder Crone · {area:378} Camp Taurajo · {area:2897} Zoram'gar Outpost · {zone:1456} Thunder Bluff · {npc:4046} Magatha Grimtotem · {npc:3419} Apothecary Zamah · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1454} Orgrimmar
	["{quest:1063} first: fly to {area:378} from the {area:2897} flight master and walk on to {zone:1456}. {npc:4046} and {npc:3419} send you to {npc:2216} in {area:272}, the next guide's base, and {zone:1456}'s flight path takes you on to {zone:1454}."] = "Önce {quest:1063}: {area:2897} uçuş ustasından {area:378} kampına uç ve {zone:1456}'a yürü. {npc:4046} ve {npc:3419} seni sonraki rehberin üssü olan {area:272} kasabasındaki {npc:2216}'a gönderir; {zone:1456}'ın uçuş noktası da seni {zone:1454}'a götürür.",

	-- Step 15: To Thunder Bluff
	-- {zone:1456} Thunder Bluff
	["To {zone:1456}"] = "{zone:1456}'a",
	-- {area:378} Camp Taurajo · {zone:1412} Mulgore · {area:222} Bloodhoof Village · {zone:1456} Thunder Bluff
	["From {area:378} follow the road west through the gate into {zone:1412}, then north past {area:222} to {zone:1456}; a lift at the foot of the bluffs takes you up."] = "{area:378} kampından batıya giden yolu takip ederek kapıdan {zone:1412} bölgesine gir, sonra kuzeye, {area:222} köyünü geçerek {zone:1456}'a git; yamaçların eteğindeki bir asansör seni yukarı çıkarır.",
	-- {zone:1456} Thunder Bluff
	["{zone:1456}'s central rise"] = "{zone:1456}'ın ortadaki yükseltisi",

	-- Step 16: Thunder Bluff
	-- {npc:2995} Tal · {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:2995}, the wind rider master, stands on the central rise: take his flight path if you don't have it. {npc:4046} stands on {area:1639} to the east; {npc:3419} in the {area:2197}, the caves under {area:1640} to the west."] = "Wind rider ustası {npc:2995} ortadaki yükseltide durur: uçuş noktası sende yoksa al. {npc:4046} doğudaki {area:1639} üzerinde; {npc:3419} ise batıdaki {area:1640} altında kalan mağaralar olan {area:2197} içinde.",
	-- {npc:3419} Apothecary Zamah · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill
	["{npc:3419}: her note is for {npc:2216} in {area:272}, next guide"] = "{npc:3419}: notu sonraki rehberde {area:272} kasabasındaki {npc:2216} için",

	-- Step 17: Magatha Grimtotem
	-- {quest:1063} The Elder Crone · {npc:4046} Magatha Grimtotem · {quest:1064} Forsaken Aid · {area:1639} Elder Rise · {npc:3419} Apothecary Zamah · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{quest:1063}'s errand is already with {npc:4046}: take {quest:1064} from her on {area:1639}, for {npc:3419} in the {area:2197}, under {area:1640}."] = "{quest:1063} görevini {npc:4046}'e zaten teslim ettin: {area:1639} üzerinde ondan {quest:1064} görevini al; görev {area:1640} altındaki {area:2197} içinde bulunan {npc:3419} için.",

	-- Step 18: Apothecary Zamah
	-- {quest:1064} Forsaken Aid · {npc:3419} Apothecary Zamah · {area:272} Tarren Mill · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{quest:1064} is already with {npc:3419}: take her note for {area:272} in the {area:2197}, under {area:1640}."] = "{quest:1064} görevini {npc:3419}'a zaten teslim ettin: {area:1640} altındaki {area:2197} içinde ondan {area:272} için notunu al.",

	-- Step 19: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",
	-- {npc:2995} Tal · {area:1637} Orgrimmar
	["Back up to {npc:2995} on the central rise and fly to {area:1637}."] = "Ortadaki yükseltide {npc:2995}'ın yanına çık ve {area:1637}'a uç.",

	-- Step 20: Fly to Orgrimmar
	-- {area:1637} Orgrimmar · {area:2897} Zoram'gar Outpost
	["Fly to {area:1637} from the {area:2897} flight master."] = "{area:2897} uçuş ustasından {area:1637}'a uç.",

	-- Step 21: Druid trainer
	["Druid trainer"] = "Druid eğitmeni",
	-- {npc:3034} Sheal Runetotem · {zone:1412} Mulgore · {zone:1454} Orgrimmar
	["{npc:3034} in {zone:1412}; {zone:1454} has no druid trainer"] = "{npc:3034}, {zone:1412} bölgesinde; {zone:1454}'da Druid eğitmeni yok",

	-- Step 23: The Binding
	-- {npc:5875} Gan'rul Bloodeye · {object:172960} Cleft of Shadow · {item:6626} Dogran's Pendant
	["{npc:5875} stands in the {object:172960}. Use {item:6626} on the summoning circle there and defeat the succubus to bind her."] = "{npc:5875}, {object:172960} içinde durur. Oradaki çağırma dairesinde {item:6626} eşyasını kullan ve succubus'ı yenerek onu kendine bağla.",

	-- Step 24: Shenthul
	-- {quest:2478} Mission: Possible But Not Probable · {npc:3401} Shenthul · {object:172960} Cleft of Shadow
	["If you did {quest:2478} with a group, {npc:3401} in the {object:172960} takes it now."] = "{quest:2478} görevini bir grupla yaptıysan {object:172960} içindeki {npc:3401} onu şimdi teslim alır.",
	-- {npc:2391} Serge Hinott · {area:272} Tarren Mill
	["{npc:2391} in {area:272} teaches Poisons: keep it"] = "{npc:2391}, {area:272} kasabasında Poisons öğretir: elinde tut",

	-- Step 25: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",

	-- Step 26: Brill
	-- {npc:246152} Shari Stilwell · {area:159} Brill
	["{npc:246152} trains Paladins in {area:159}, a short walk north up the road from the zeppelin towers. Come back down the same road for Silverpine."] = "{npc:246152}, Paladin'leri {area:159}'de eğitir; kasaba zeplin kulelerinden kuzeye giden yolda kısa bir yürüyüş mesafesindedir. Silverpine için aynı yoldan geri in.",

	-- Step 27: Morbin Lightbane
	-- {area:153} Ruins of Lordaeron · {zone:1458} Undercity · {object:36126} Royal Quarter · {npc:266484} Morbin Lightbane · {npc:10181} Lady Sylvanas Windrunner
	["For your {area:153} run: the zeppelin lands beside the ruins. Walk into the {zone:1458} through them and down to the {object:36126}: {npc:266484} stands there, near {npc:10181}."] = "{area:153} zindanı için: zeplin harabelerin yanına iner. Harabelerin içinden {zone:1458}'ye yürü ve {object:36126} alanına in: {npc:266484} orada, {npc:10181} yakınında durur.",

	-- Step 28: Ruins of Lordaeron
	-- {area:153} Ruins of Lordaeron · {zone:1458} Undercity · {item:268580} Intact Limbs · {npc:266484} Morbin Lightbane · {npc:250660} The Baron · {item:280438} Abominable Head · {npc:2055} Master Apothecary Faranell · {npc:256102} Crest of Lordaeron · {npc:7825} Oran Snakewrithe
	["The {area:153} is a dungeon for a group of five, about levels 15 to 22, in the ruined city above the {zone:1458}: its portal is in the ruins you walked through.\nInside: every undead can drop {item:268580} for {npc:266484}, so clear as you go. {npc:250660} can drop an {item:280438}, which starts a quest for {npc:2055}, and a {npc:256102} found inside starts one for {npc:7825}: both are in the {zone:1458}, on this route's next stop there."] = "{area:153}, beş kişilik bir grup için, yaklaşık 15-22. seviyelere yönelik bir zindandır ve {zone:1458}'nin üstündeki yıkık şehirdedir: portalı içinden geçtiğin harabelerdedir.\nİçeride: her undead {npc:266484} için {item:268580} düşürebilir, bu yüzden ilerlerken temizle. {npc:250660} bir {item:280438} düşürebilir, bu eşya {npc:2055} için bir görev başlatır; içeride bulunan bir {npc:256102} da {npc:7825} için bir görev başlatır: ikisi de {zone:1458}'de, bu rotanın oradaki sonraki durağında.",
	-- {quest:92421} Light's Justice · {item:268580} Intact Limbs
	["{quest:92421}: the {item:268580}, inside"] = "{quest:92421}: {item:268580}, içeride",

	-- Step 29: The Sepulcher
	-- {zone:1421} Silverpine Forest · {area:228} The Sepulcher
	["Out of the ruins, take the road south through Tirisfal into {zone:1421} and on to the {area:228}."] = "Harabelerden çık, Tirisfal'dan güneye giden yolu tutarak {zone:1421} bölgesine ve oradan {area:228} kasabasına devam et.",

	-- Step 30: Strange Lockbox
	-- {area:240} Dead Field · {object:177844} Strange Lockbox · {item:15882} Half Pendant of Aquatic Endurance · {area:228} The Sepulcher
	["From the zeppelin towers, run south into Silverpine and west past the {area:240} to the coast: the {object:177844} lies at the bottom of very deep water there, beside an air fissure where you can breathe. Watch your breath on the way down. It holds the {item:15882} for Trial of the Sea Lion. Then on to the {area:228}."] = "Zeplin kulelerinden güneye, Silverpine'a koş ve batıya {area:240} alanını geçerek kıyıya git: {object:177844} orada çok derin suyun dibinde, nefes alabileceğin bir hava çatlağının yanında durur. Aşağı inerken nefesine dikkat et. Trial of the Sea Lion için gereken {item:15882} onun içindedir. Sonra {area:228} kasabasına devam et.",
	-- {item:15882} Half Pendant of Aquatic Endurance · {object:177844} Strange Lockbox
	["{item:15882}, from the {object:177844}"] = "{item:15882}, {object:177844}'tan",

	-- Step 31: The Sepulcher
	-- {area:228} The Sepulcher · {object:177844} Strange Lockbox · {npc:2121} Shadow Priest Allister · {npc:1937} Apothecary Renferrel
	["Down the road through Silverpine to the {area:228}: from the zeppelin towers, south through Tirisfal; from the {object:177844}, south-east from the coast to the road. {npc:2121} and {npc:1937} stand by the crypt entrance."] = "Silverpine boyunca yoldan {area:228} kasabasına in: zeplin kulelerinden, Tirisfal'dan güneye; {object:177844} kutusunun olduğu yerden, kıyıdan güneydoğuya, yola. {npc:2121} ve {npc:1937} mezar girişinin yanında durur.",
	-- {npc:1937} Apothecary Renferrel · {area:272} Tarren Mill
	["{npc:1937}: Lydon in {area:272}, next guide"] = "{npc:1937}: {area:272} kasabasındaki Lydon, sonraki rehberde",
	-- {npc:2121} Shadow Priest Allister · {quest:516} Beren's Peril · {area:233} Ambermill
	["{npc:2121}: {quest:516}, south-east of {area:233}"] = "{npc:2121}: {quest:516}, {area:233} kasabasının güneydoğusunda",
	-- {npc:2121} Shadow Priest Allister · {area:233} Ambermill
	["{npc:2121}: {area:233}'s pendants, on the same roads"] = "{npc:2121}: {area:233} kasabasının kolyeleri, aynı yollarda",

	-- Step 32: Deathguard Podrig
	-- {npc:6389} Deathguard Podrig · {item:16210} Gordon's Crate · {zone:1458} Undercity
	["{npc:6389} stands just west of the crypt entrance: hand him {item:16210} from the {zone:1458}."] = "{npc:6389} mezar girişinin hemen batısında durur: {zone:1458}'den getirdiğin {item:16210} eşyasını ona ver.",

	-- Step 33: High Executor Hadrec
	-- {area:236} Shadowfang Keep · {area:287} Hillsbrad · {npc:1952} High Executor Hadrec
	["For your {area:236} run, at the end of the {area:287} guide: {npc:1952} stands below ground in the crypt."] = "{area:287} rehberinin sonundaki {area:236} zindanı için: {npc:1952} mezarın içinde, yer altında durur.",
	-- {npc:1952} High Executor Hadrec
	["{npc:1952}, below ground"] = "{npc:1952}, yer altında",

	-- Step 34: Silverpine Forest: kill these as you meet them
	-- {zone:1421} Silverpine Forest
	["{zone:1421}: kill these as you meet them"] = "{zone:1421}: karşılaştıkça bunları öldür",
	-- {area:233} Ambermill · {quest:516} Beren's Peril
	-- plural, as words: Dalaran Watchers = {npc:1888} Dalaran Watcher · Ravenclaw Drudgers = {npc:1974} Ravenclaw Drudger · High Order Mages = {npc:254294} High Order Mage
	["South down the road past Pyrewood: Dalaran Watchers and Wizards patrol the roads around {area:233}, and south-west of the town the Ravenclaw Drudgers and Guardians haunt the ruins of {quest:516} in the south-east of the forest. Careful: High Order Mages (30) walk the same roads among the Watchers and Wizards: leave them."] = "Yoldan güneye, Pyrewood'u geç: Dalaran Watcher ve Wizard'lar {area:233} çevresindeki yollarda devriye gezer, kasabanın güneybatısında da Ravenclaw Drudger ve Guardian'lar ormanın güneydoğusundaki {quest:516} harabelerinde dolaşır. Dikkat: High Order Mage'ler (30) aynı yollarda Watcher ve Wizard'ların arasında yürür: onlara bulaşma.",
	["Below ground"] = "Yer altında",

	-- Step 35: Ambermill
	-- {area:233} Ambermill · {npc:2540} Dalaran Serpent · {npc:2120} Archmage Ataeric
	["On the roads around {area:233}, step into the town's outskirts: Protectors guard them and Mages the town; both drop pendants. Careful: each Mage (15) fights with a {npc:2540} (15) beside it: pull one Mage at a time from the outskirts. Stay out of the middle, where {npc:2120} (22) stands."] = "{area:233} çevresindeki yollarda kasabanın dış kısmına adım at: dış kısmı Protector'lar, kasabayı Mage'ler korur; ikisi de kolye düşürür. Dikkat: her Mage (15) yanındaki bir {npc:2540} (15) ile birlikte savaşır: dış kısımdan her seferinde bir Mage çek. {npc:2120} (22) ortada durur: ortaya girme.",

	-- Step 36: Beren's Peril
	-- {quest:516} Beren's Peril · {npc:1973} Ravenclaw Guardian · {item:271343} Note Scrap · {object:645153} Offering Stone
	["The Ravenclaw undead haunt the ruins of {quest:516}, east of the road in the south-east of the forest; a {npc:1973} drops the {item:271343} that leads to the {object:645153}.\nAn elite spirit (20) often stands beside the {object:645153}: pull the Ravenclaws away from the stone before you fight them."] = "Ravenclaw undead'leri, ormanın güneydoğusunda yolun doğusundaki {quest:516} harabelerinde dolaşır; bir {npc:1973}, seni {object:645153} taşına yönlendiren {item:271343} eşyasını düşürür.\n{object:645153} yanında çoğu zaman elit bir ruh (20) durur: Ravenclaw'larla savaşmadan önce onları taştan uzağa çek.",
	-- {item:271343} Note Scrap · {npc:1973} Ravenclaw Guardian
	["{item:271343}, from a {npc:1973}"] = "{item:271343}, bir {npc:1973}'dan",
	-- {object:645153} Offering Stone · {quest:95883} The Tortured Soul · {item:271343} Note Scrap
	["the {object:645153} offers {quest:95883} once the {item:271343} is in; below ground"] = "{item:271343} teslim edildiğinde {object:645153} {quest:95883} görevini verir; yer altında",
	-- {item:271350} Tortured Soul
	-- plural, as words: Tortured Souls = {item:271350} Tortured Soul
	["{item:271350}, from the Tortured Souls among the ruins; below ground"] = "{item:271350}, harabelerdeki Tortured Soul'lardan; yer altında",

	-- Step 37: The Offering of Blood
	-- {item:210713} Tortured Soul · {object:645153} Offering Stone · {quest:95883} The Tortured Soul
	["The quest hands you a {item:210713}: use it beside the {object:645153} to offer your blood, then kill the elite spirit that answers.\n{quest:95883} is elite: grouping up is advised."] = "Görev sana bir {item:210713} verir: kanını sunmak için onu {object:645153} yanında kullan, sonra çağrına cevap veren elit ruhu öldür.\n{quest:95883} elittir: grup kurman önerilir.",
	-- {item:210713} Tortured Soul · {object:645153} Offering Stone
	["{item:210713}, beside the {object:645153}: summons the elite spirit"] = "{item:210713}, {object:645153} yanında: elit ruhu çağırır",

	-- Step 38: Into Hillsbrad
	-- {area:287} Hillsbrad
	["Into {area:287}"] = "{area:287} bölgesine",
	-- {area:285} Southpoint Tower
	["The road east to {area:285}"] = "Doğuya, {area:285} kulesine giden yol",

	-- Step 39: Southpoint Tower
	-- {area:287} Hillsbrad · {npc:2214} Deathstalker Lesh · {area:285} Southpoint Tower
	["Back on the road south. Where it turns east into {area:287}, {npc:2214} waits at {area:285}."] = "Güneye giden yola geri dön. Yolun doğuya, {area:287} bölgesine döndüğü yerde {npc:2214}, {area:285} kulesinde bekler.",
	-- {npc:2214} Deathstalker Lesh · {area:272} Tarren Mill
	["{npc:2214}: Darthalia in {area:272}"] = "{npc:2214}: {area:272} kasabasındaki Darthalia",
}
