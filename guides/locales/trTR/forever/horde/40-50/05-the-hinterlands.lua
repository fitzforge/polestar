-- Turkish (trTR): the guide forever/horde/40-50/05-the-hinterlands (forever/horde/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1425} The Hinterlands · {area:75} Stonard · {zone:1419} Blasted Lands
	["{zone:1425} first, then {area:75} and the {zone:1419}."] = "Önce {zone:1425}, sonra {area:75} ve {zone:1419}.",

	-- Step 1: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "{area:272} kasabasına uç",

	-- Step 2: The Hinterlands
	-- {npc:7801} Gilveradin Sunchaser
	["{npc:7801}'s camp"] = "{npc:7801}'ın kampı",

	-- Step 3: Gilveradin Sunchaser's camp
	-- {area:272} Tarren Mill · {zone:1425} The Hinterlands · {npc:7801} Gilveradin Sunchaser · {area:350} Quel'Danil Lodge
	["Ride north-east from {area:272} into the {zone:1425} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "{area:272}'den kuzeydoğuya, {zone:1425} bölgesine git, sonra yol boyunca doğuya ilerle; {npc:7801}, elflerin {area:350} köşkünün güneyindeki tepede kamp kurmuş.",

	-- Step 4: Highvale records
	["Highvale records"] = "",
	-- {area:350} Quel'Danil Lodge
	["Burn the report, the notes and the records in the Highvale camps around {area:350}."] = "",

	-- Step 5: Highvale
	["Highvale"] = "Highvale",
	-- {npc:7780} Rin'ji · {area:350} Quel'Danil Lodge
	["{npc:7780} is held inside {area:350}: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "",

	-- Step 6: Violet Tragan
	["East of the village, the violet flower grows in the hills."] = "Köyün doğusundaki tepelerde mor çiçek yetişir.",
	["Underwater"] = "Su altında",

	-- Step 7: Revantusk Village
	-- {zone:1425} The Hinterlands
	["Follow the roads east across the {zone:1425} to the troll village on the eastern coast."] = "Yolları takip ederek {zone:1425} boyunca doğuya, doğu kıyısındaki trol köyüne git.",
	-- {npc:270780} Qujo · {quest:98203} Witch Doctor Ti'ik · {area:1885} Hiri'watha
	["{npc:270780}: {quest:98203}, in the cave south of {area:1885}"] = "",

	-- Step 9: Revantusk Village
	-- {quest:7849} Separation Anxiety · {quest:7845} Kidnapped Elder Torntusk! · {quest:7850} Dark Vessels · {area:354} Jintha'Alor · {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{quest:7849}, {quest:7845} and {quest:7850} are group quests: they send you into {area:354}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back.\n{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{quest:7849}, {quest:7845} ve {quest:7850} grup görevleri: seni trolleri elit (46-50) olan {area:354}'a gönderirler. Üç veya daha fazla kişilik bir grupla al; yalnızsan atla, rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\n{npc:14736}, hanın tepesinde, {npc:14731}'ın üstünde duruyor: yukarı çık, ok katları ayırt edemez.",

	-- Step 10: The Overlook Cliffs: kill these as you meet them
	-- {area:307} The Overlook Cliffs
	["{area:307}: kill these as you meet them"] = "{area:307}: karşına çıktıkça bunları öldür",
	-- {npc:2491} Whiskey Slim · {area:307} The Overlook Cliffs
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["{npc:2491}'s bottles of port lie on the beaches north of the village, up to the {area:307}: pick them up as you go, and leave the Saltwater Snapjaws (49-50) until after your first Revantusk hand-ins."] = "",
	-- {object:2068} Pupellyverbos Port
	["{object:2068}, on the beaches"] = "Sahillerde {object:2068}",
	-- {item:8704} OOX-09/HL Distress Beacon
	["{item:8704}, a rare drop"] = "{item:8704}, nadiren düşer",

	-- Step 11: The Overlook Cliffs: kill these as you meet them
	-- {npc:7977} Gammerita · {area:307} The Overlook Cliffs
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:7977} 48. seviye bir elit: çoğu sınıf onu 50. seviyede tek başına keser ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\n{npc:7977}, {area:307}'in aşağısındaki kıyıda, oktan güneye yaklaşık 75,66'ya ve kuzeye yaklaşık 82,52'ye kadar dolaşır: okun olduğu yerde değilse kıyıyı takip et.",

	-- Step 12: Rin'ji's Secret
	-- {area:307} The Overlook Cliffs
	["The secret lies on the {area:307}, above the beach."] = "Sır, sahilin yukarısında, {area:307} üzerinde duruyor.",
	-- {npc:7825} Oran Snakewrithe · {zone:1458} Undercity
	["for {npc:7825} in the {zone:1458}, around level 50"] = "{zone:1458}'deki {npc:7825} için, 50. seviye civarında",

	-- Step 13: Lard's lunch
	-- {npc:14731} Lard
	["{npc:14731}'s lunch"] = "{npc:14731}'ın öğle yemeği",
	-- {npc:14731} Lard · {npc:14748} Vilebranch Kidnapper
	["North along the coast, {npc:14731}'s picnic basket is on the small island; a {npc:14748} guards it."] = "Kıyı boyunca kuzeyde, {npc:14731}'ın piknik sepeti küçük adada; onu bir {npc:14748} koruyor.",

	-- Step 15: Shaol'watha: kill these as you meet them
	-- {area:1917} Shaol'watha
	["{area:1917}: kill these as you meet them"] = "{area:1917}: karşına çıktıkça bunları öldür",
	-- {area:1884} Agol'watha · {area:1917} Shaol'watha · {area:351} Skulk Rock · {item:9618} Wildkin Muisek Vessel · {npc:14738} Otho Moji'ko · {spell:7367} Infected Bite · {npc:2925} Silvermane Howler
	-- plural, as words: Silvermane Stalkers = {npc:2926} Silvermane Stalker · Savage Owlbeasts = {npc:2929} Savage Owlbeast · Razorbeak Skylords = {npc:2659} Razorbeak Skylord
	["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples.\nThe Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. The {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "Adanın batısında Vilebranch scalper'lar {area:1884} ve {area:1917} tapınaklarını tutuyor. Slagtree'nin aletleri tapınaklardan birinde duruyor.\nSilvermane Stalker'lar, Savage Owlbeast'ler ve Razorbeak Skylord'lar tapınaklarla {area:351} arasındaki tepeleri paylaşır. {item:9618} owlbeast'ler öldükten sonra üzerlerinde işe yarar; Skylord'ların Long Elegant Feather'ları da {npc:14738}'nun ikinci mesajı (on tane) için sayılır.\nDikkat: Silvermane Stalker'lar 47-48. seviye ve savaş dışındayken gizli kalır. Yakından {spell:7367} kullanırlar. Bir {npc:2925} canı %50 veya altına düşünce 25 yard içindeki her şeyden yardım çağırır.",

	-- Step 16: Skulk Rock
	-- {item:8684} Hinterlands Honey Ripple · {area:351} Skulk Rock
	["The crates of {item:8684} lie around the abandoned Horde camp at {area:351}, among the oozes."] = "{item:8684} sandıkları, {area:351}'taki terk edilmiş Horde kampının çevresinde, ooze'ların arasında duruyor.",

	-- Step 17: Wildkin Muisek
	-- {area:1883} Valorwind Lake
	["Careful: Stealthed wolves and griffons roam the {area:1883} area."] = "Dikkat: {area:1883} çevresinde gizlenmiş kurtlar ve grifonlar dolaşır.",

	-- Step 18: The Altar of Zul: kill these as you meet them
	-- {area:355} The Altar of Zul
	["{area:355}: kill these as you meet them"] = "{area:355}: karşına çıktıkça bunları öldür",
	-- {area:355} The Altar of Zul · {npc:8636} Morta'gya the Keeper
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	["South-west of the lake, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps.\nSouth-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "Gölün güneybatısında Vilebranch soothsayer'lar, orta tepelerin güneyindeki trol tapınağı {area:355}'u tutuyor. Qiaga ve {npc:8636} (elit, 50) tepesinde duruyor: alt basamaklardaki soothsayer'ları kes.\nGüneybatıda Silvermane Howler'lar Witherbark köylerinin doğusundaki tepelerde dolaşır.",

	-- Step 19: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} The Overlook Cliffs · {area:35} Booty Bay
	["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Sadece imdat işaretin varsa: robot {area:351}'un batısındaki nehrin kaynağında oturuyor. Onu doğuya, {area:307}'in ötesindeki kıyıya kadar eskort et; ödülü {area:35}'de Oglethorpe'un yanında bekliyor.\nDikkat: Eskort sırasında iki pusu çıkar: önce üç wildkin owlbeast, sonra üç trol. Her birinden önce robot durur ve tehlike sezdiğini duyurur. Yol boyunca ooze'lar, gizlenmiş kurtlar ve büyük bir kaplumbağa savaşa katılabilir; önceden temizlesen bile yeniden doğarlar.",

	-- Step 20: Gilveradin Sunchaser's camp
	-- {npc:6986} Dran Droffers · {zone:1454} Orgrimmar
	["for {npc:6986} in {zone:1454}, around level 50"] = "{zone:1454}'daki {npc:6986} için, 50. seviye civarında",

	-- Step 21: Highvale
	-- {area:350} Quel'Danil Lodge
	["Back west to {area:350}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it."] = "Batıya, {area:350} köşküne dön; ranger'lar ve marksman'lar köşkün yakınında, scout'lar ve outrunner'lar ise güneyindeki yamaçlarda durur.",

	-- Step 22: Jintha'Alor
	-- {area:354} Jintha'Alor · {npc:14757} Elder Torntusk
	["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of Tainted Blood sit on the lower terraces, and {npc:14757} is held at the top. The trolls inside are elite: stay with your group and keep to the paths."] = "Huntsman Malkhor'un kafatası Vilebranch harabelerinin aşağısındaki bir yığının üzerinde, kemikleri de {area:354}'un eteğindeki bir yığında duruyor. Vessels of Tainted Blood alt teraslarda, {npc:14757} ise tepede tutuluyor. İçerideki troller elit: grubunla kal ve patikalardan ayrılma.",
	-- {npc:14757} Elder Torntusk · {area:354} Jintha'Alor
	["{npc:14757}, at the top of {area:354}"] = "{area:354}'un tepesinde {npc:14757}",
	-- {area:355} The Altar of Zul
	["His next request, going on to the {area:355}, is for a group."] = "{area:355}'a devam eden sonraki isteği grup içindir.",

	-- Step 23: Revantusk Village
	-- {npc:14731} Lard
	["{npc:14731}, inside"] = "İçeride {npc:14731}",

	-- Step 24: Saltwater Snapjaws
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Saltwater Snapjaws"] = "",
	-- {area:3317} Revantusk Village · {npc:14740} Katoom the Angler
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Now at about 49, clear the Saltwater Snapjaws (49-50) along the shore just outside {area:3317} and turn them in to {npc:14740}."] = "",

	-- Step 25: Revantusk Village
	-- {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{npc:14736}, hanın tepesinde, {npc:14731}'ın üstünde duruyor: yukarı çık, ok katları ayırt edemez.",

	-- Step 27: Level 49.02
	["Level 49.02"] = "Seviye 49.02",
	-- {quest:7816} Gammerita, Mon! · {area:354} Jintha'Alor
	["If you skipped {quest:7816} or the {area:354} group quests, grind here to level 49.02 to stay on the route's plan."] = "{quest:7816} görevini ya da {area:354} grup görevlerini atladıysan, rotanın planında kalmak için burada 49.02. seviyeye kadar yaratık kes.",
	-- {npc:2505} Saltwater Snapjaw
	["grind on {npc:2505}"] = "{npc:2505} keserek XP topla",

	-- Step 28: The Atal'ai Exile
	-- {area:353} Shadra'Alor
	["South-west again, the exile hides by the ruins of {area:353}."] = "Yine güneybatıda, sürgün {area:353} harabelerinin yanında saklanıyor.",

	-- Step 29: Grim Message
	-- {item:15002} Nimboya's Pike
	["South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use {item:15002} to make the Laden Pike, then plant it inside the village."] = "Köşkün güneyinde Witherbark trolleri köylerini tutuyor. Hepsi birer kafatası taşır: yirmi tane olunca {item:15002} kullanarak Laden Pike'ı yap, sonra onu köyün içine dik.",
	-- {area:1885} Hiri'watha
	["inside {area:1885}: it can't be planted outside a village"] = "{area:1885} içinde: köy dışında dikilemez",

	-- Step 30: Witch Doctor Ti'ik
	-- {quest:98203} Witch Doctor Ti'ik
	["South of Hiri'watha, {quest:98203} (49) holds a small cave west of the ruins; kill him for his head."] = "",

	-- Step 31: Aerie Peak
	-- {area:348} Aerie Peak
	["{area:348}, the Wildhammer town, is all the way west, and the message goes by the well in its centre. The town is full of Alliance guards."] = "Wildhammer kasabası {area:348} ta batıda; mesaj kasabanın ortasındaki kuyunun yanına bırakılır. Kasaba Alliance muhafızlarıyla dolu.",
	-- {area:348} Aerie Peak
	["{area:348} well"] = "{area:348} kuyusu",

	-- Step 33: Fly to Stonard
	-- {area:75} Stonard
	["Fly to {area:75}"] = "{area:75}'a uç",
	-- {area:3317} Revantusk Village
	["{area:3317} flight master"] = "{area:3317} uçuş ustası",

	-- Step 34: To Stonard
	-- {area:75} Stonard
	["To {area:75}"] = "{area:75}'a",
	-- {area:75} Stonard · {object:3202} Grom'gol · {zone:1431} Duskwood · {zone:1430} Deadwind Pass
	["No flight path to {area:75} yet: the arrow takes the quickest way there (by the {object:3202} flight and the road through {zone:1431} and {zone:1430}). Learn {area:75}'s flight path when you arrive."] = "{area:75}'a henüz uçuş noktan yok: ok seni oraya en hızlı yoldan götürür ({object:3202} uçuşu ve {zone:1431} ile {zone:1430} üzerinden geçen yol). Varınca {area:75}'ın uçuş noktasını öğren.",

	-- Step 35: Fel'zerul
	["On the top floor"] = "En üst katta",

	-- Step 36: Fallen Hero of the Horde
	-- {zone:1419} Blasted Lands
	["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "Hayalet ork, bataklığın {zone:1419} bölgesine açılan kanyonla birleştiği yerde, yolun kenarında duruyor. Hikâyesini dinle.",

	-- Step 38: Fallen Hero of the Horde
	-- {npc:7623} Dispatch Commander Ruag · {area:75} Stonard
	["for {npc:7623} in {area:75}"] = "",

	-- Step 39: Stonard
	-- {area:75} Stonard · {npc:7643} Bengor · {quest:2623} The Swamp Talker · {zone:1419} Blasted Lands
	["Ride back east to {area:75}: Ruag and {npc:7643} open {quest:2623} (level 50, non-elite) in the south-eastern swamp, worth 5,650 XP before you enter the {zone:1419}."] = "",

	-- Step 40: The Swamp Talker
	-- {npc:950} Swamp Talker · {item:8463} Warchief's Orders
	["Ride south-east into the swamp to find {npc:950} (level 50, non-elite) and take back the {item:8463}."] = "",

	-- Step 41: Fallen Hero of the Horde
	-- {npc:10996} Fallen Hero · {zone:1419} Blasted Lands
	["Ride back west to the {npc:10996} by the {zone:1419} canyon."] = "",

	-- Step 42: The bloodmages
	["The bloodmages"] = "Bloodmage'ler",
	-- {area:75} Stonard · {zone:1419} Blasted Lands
	["Ride west out of {area:75} and south through the canyon into the {zone:1419}; the two bloodmages stand by the road just inside."] = "{area:75}'dan batıya çık ve kanyondan güneye, {zone:1419} bölgesine git; iki bloodmage girişin hemen içinde, yolun kenarında duruyor.",

	-- Step 43: Serpent's Coil: kill these as you meet them
	-- {area:1440} Serpent's Coil
	["{area:1440}: kill these as you meet them"] = "{area:1440}: karşına çıktıkça bunları öldür",
	-- {npc:5982} Black Slayer · {spell:5416} Venom Sting · {npc:8301} Clack the Reaver
	-- plural, as words: Starving Snickerfangs = {npc:5984} Starving Snickerfang · Scorpok Stingers = {npc:5988} Scorpok Stinger
	["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers (50-51) use {spell:5416}; {npc:8301} adds Knockdown. Pull the Stingers one at a time."] = "Beş görev aynı parçaları ister: hepsini tek turda topla. Yolun batısında {npc:5982} akbabaları, Starving Snickerfang'ler, Scorpok Stinger'lar ve Deatheye baziliskleri tepeleri paylaşır.\nYolun doğusunda Ashmane yaban domuzları ve Grunter'lar Redstone bazilisklerinin yanındaki yamaçlarda eşelenir. Daha güneydeki 52. seviye Helboar'lardan uzak dur.\nDikkat: Scorpok Stinger'lar (50-51) {spell:5416} kullanır; {npc:8301} buna Knockdown'ı da ekler. Stinger'ları birer birer çek.",

	-- Step 44: The bloodmages
	["Ride back north to the bloodmages."] = "Kuzeye, bloodmage'lere geri dön.",
	["Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them."] = "Devam görevleri bir buff eşyası için aynı parçaları yeniden ister ve XP vermez: bunları alma.",

	-- Step 45: Stonard
	-- {area:75} Stonard · {area:35} Booty Bay
	["Ride back north through the canyon to {area:75}, where the next guide flies to {area:35}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Ride back north through the canyon to {area:75}."] = "Kanyondan kuzeye, {area:75}'a geri dön.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "Highvale elfleri {area:350} köşkünün çevresinde kamp kurmuş. Kamplarındaki raporu, notları ve kayıtları yak. {npc:7780} köşkün içinde tutuluyor: onu dışarı çıkar ve yoldaki pusuyu püskürt.\nDikkat: Eskorta yaklaşık üçer elften oluşan gruplar, genelde iki kez pusu kurar.",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it.\nCareful: the biggest Saltwater Snapjaws are 50: pull them one at a time."] = "Büyük kaplumbağalar köyün kuzeyindeki sahillerde sürünür; {npc:2491}'in porto şarabı şişeleri de aynı sahillerde, köyden {area:307}'e kadar dağılmış: geçerken topla. Bir snapjaw nadiren OOX-09/HL imdat işaretini düşürebilir: sakla.\nDikkat: en büyük Saltwater Snapjaw'lar 50: onları birer birer çek.",
	-- ["for {npc:7623} in {area:75}, after the {zone:1419}"] = "{area:75}'daki {npc:7623} için, {zone:1419} sonrasında",
	-- ["{npc:7643}'s The {npc:950} is a level 55 quest: leave it."] = "{npc:7643}'un verdiği The {npc:950} görevi 55. seviye: alma.",
}
