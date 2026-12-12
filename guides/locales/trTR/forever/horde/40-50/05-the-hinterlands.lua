-- Turkish (trTR): the guide forever/horde/40-50/05-the-hinterlands (forever/horde/40-50/05-the-hinterlands.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {zone:1425} The Hinterlands · {zone:1434} Stranglethorn Vale
	["{area:16727} and {zone:1427} first, then the {zone:1425} and {zone:1434}."] = "",

	-- Step 1: Boat to Powderfuse Port
	-- {area:16727} Powderfuse Port
	["Boat to {area:16727}"] = "{area:16727}'a gemi",

	-- Step 2: Powderfuse Port: Overseas Delivery
	-- {npc:255897} Friz Frazzlespark · {quest:95144} Overseas Delivery · {npc:7733} Innkeeper Fizzgrimble · {area:976} Gadgetzan
	["{npc:255897}: {quest:95144}, from {npc:7733} in {area:976}"] = "",
	-- {npc:255897} Friz Frazzlespark · {quest:95327} All's Well That Ends Well · {npc:3945} Caravaneer Ruzzgot · {area:35} Booty Bay
	["{npc:255897}: {quest:95327}, from {npc:3945} in {area:35}"] = "",

	-- Step 3: Powderfuse Port: Eastsea pirates
	-- {area:16727} Powderfuse Port
	["{area:16727}: Eastsea pirates"] = "",
	-- {npc:259961} Wharfmaster Whizzbuzz · {npc:257915} Eastsea Raider · {quest:95124} Admiral Lamora
	["{npc:259961} on the north pier has the level 44-45 {npc:257915} and {quest:95124} finale ready now that you are on-level."] = "",

	-- Step 4: The pirates' second wave
	["The pirates' second wave"] = "Korsanların ikinci dalgası",
	-- {npc:259758} Gul'gash
	["North along the coast from the port: the Eastsea raiders (44-45) and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for {npc:259758} on these cliffs."] = "",

	-- Step 5: Powderfuse Port: Admiral Lamora
	-- {npc:259961} Wharfmaster Whizzbuzz
	["Back to {npc:259961} on the north pier."] = "",

	-- Step 6: The pirates' ships
	["The pirates' ships"] = "Korsan gemileri",
	-- {quest:95124} Admiral Lamora
	["Three ships lie moored below the pirates' camp, south to north. {quest:95124} (45) walks the middle ship's top deck; her loot chest is below deck."] = "",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the southern ship"] = "Güneydeki gemiye bir {item:268505} yerleştir",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the middle ship"] = "Ortadaki gemiye bir {item:268505} yerleştir",
	-- {item:268505} Remote Explosive Charge
	["Plant a {item:268505} on the northern ship"] = "Kuzeydeki gemiye bir {item:268505} yerleştir",

	-- Step 8: Into Searing Gorge
	-- {zone:1427} Searing Gorge
	["Into {zone:1427}"] = "{zone:1427}'a giriş",

	-- Step 9: Searing Gorge
	-- {area:247} Grimesilt Dig Site
	["The {area:247}"] = "{area:247}",

	-- Step 10: The Grimesilt Dig Site
	-- {area:16727} Powderfuse Port · {zone:1427} Searing Gorge · {object:173265} Wooden Outhouse · {item:4306} Silk Cloth · {area:976} Gadgetzan
	-- plural, as words: Dark Iron Geologists = {npc:5839} Dark Iron Geologist
	["From {area:16727}, ride into the {zone:1427} by its eastern pass, then west to the dig site. The {object:173265} stands at its southern end; the Dark Iron Geologists dig just north of it. Bring the 15 {item:4306} from {area:976}'s Auction House: the Geologists drop it only now and then."] = "{area:16727}'tan doğu geçidinden {zone:1427} bölgesine gir, sonra batıya, kazı alanına git. {object:173265} alanın güney ucunda duruyor; Dark Iron Geologist'ler hemen kuzeyinde kazı yapar. {area:976} Auction House'undan 15 {item:4306} getir: Geologist'ler onu sadece arada bir düşürür.",
	-- {object:173265} Wooden Outhouse
	["the {object:173265}"] = "{object:173265}",

	-- Step 12: Thorium Point
	-- {area:1446} Thorium Point
	["Ride north-west across the gorge; {area:1446} is the scaffolded camp in the north-west."] = "Kanyonu kuzeybatıya doğru geç; {area:1446} kuzeybatıdaki iskeleli kamp.",
	-- {object:179827} Wanted/Missing/Lost & Found
	["The {object:179827} board"] = "{object:179827} panosu",

	-- Step 13: The Cauldron's slavers
	-- {area:246} The Cauldron
	["{area:246}'s slavers"] = "",
	-- {area:1446} Thorium Point · {npc:228721} Lieutenant Skarresh
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster
	["Ride south from {area:1446} into the Cauldron: stay south of {area:1446}'s ramp to keep clear of {npc:228721} (58-60). The Dark Iron Taskmasters and Slavers drive the slaves on the southern paths."] = "",

	-- Step 14: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {area:1446} Thorium Point
	["{npc:8479} stands alone south of {area:1446}, at the edge of the Cauldron. Listen to his story."] = "{npc:8479}, {area:1446}'in güneyinde, Cauldron'un kenarında tek başına duruyor. Hikâyesini dinle.",

	-- Step 17: Searing Gorge: Heavy War Golems (Cauldron rim)
	-- {zone:1427} Searing Gorge
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["{zone:1427}: Heavy War Golems (Cauldron rim)"] = "",
	-- {npc:8479} Velarok Windblade · {item:10511} Golem Oil · {npc:8283} Slave Master Blackheart · {npc:14621} Overseer Maltorius
	-- plural, as words: Heavy War Golems = {npc:5854} Heavy War Golem
	["Heavy War Golems patrol the upper Cauldron rim below {npc:8479} along this four-point loop and drop {item:10511} too — pull the level 49 golems one at a time and watch for {npc:8283} (rare, 50) patrolling the rim. If the rim is contested, you can optionally ride down the Cauldron ramp for extra golems on the floor, staying clear of {npc:14621}, Dark Iron Sentries, and Scald (rare, 49)."] = "",

	-- Step 18: Searing Gorge: Hearts of Flame
	-- {zone:1427} Searing Gorge
	["{zone:1427}: Hearts of Flame"] = "",
	-- {area:1443} Slag Pit
	-- plural, as words: Blazing Elementals = {npc:5850} Blazing Elemental · Infernus Siege Giants = {npc:228722} Infernus Siege Giant
	["Magma and Blazing Elementals roam the open lava floor east of the Cauldron along this loop and drop Hearts of Flame, staying away from the {area:1443} elites and patrolling Infernus Siege Giants."] = "",

	-- Step 19: Searing Gorge: kill these as you meet them
	-- {zone:1427} Searing Gorge
	["{zone:1427}: kill these as you meet them"] = "{zone:1427}: bunları karşına çıktıkça öldür",
	-- {item:11818} Grimesilt Outhouse Key · {area:1443} Slag Pit
	-- plural, as words: Dark Iron Taskmasters = {npc:5846} Dark Iron Taskmaster · Searing Lava Spiders = {npc:5858} Searing Lava Spider · Incendosaurs = {npc:9318} Incendosaur · Dark Iron Slavers = {npc:5844} Dark Iron Slaver
	-- was: ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Heavy War Golem'ler {npc:8479}'in aşağısındaki Cauldron'da devriye gezer ve yağı düşürür; aralarında süzülen Magma ve Blazing Elemental'ler kalpleri düşürür. Dark Iron Taskmaster'lar ve Slaver'lar patikalarda köleleri çalıştırır; bir Slaver {item:11818} düşürebilir: sakla.\nSearing Lava Spider'lar kanyonun güneybatısındaki platolarda ve lav havuzlarında dolaşır.\n{area:1443}, Cauldron'un kuzeyinde açılır. Incendosaur'lar lav havuzlarında yüzer: onları kenara çek. Gizli planlar çukurun üst çıkıntısında duruyor.\nDikkat: Dark Iron Slaver'lar (45-46. seviye) çekildiklerinde 15 yard içindeki müttefiklerinden yardım çağırır, 15 yarda kadar uzaktan Net atar ve yakın dövüşte Rend kullanır. En büyük Incendosaur'lar ve Lava Spider'lar 49: onları birer birer çek."
	["The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "",
	-- {item:11818} Grimesilt Outhouse Key
	["{item:11818}, a rare drop"] = "{item:11818}, nadiren düşer",
	["Below ground"] = "Yer altında",
	-- {area:1443} Slag Pit
	["Below ground: the plans, on the {area:1443}'s upper ledge"] = "Yeraltında: planlar, {area:1443} çukurunun üst çıkıntısında",

	-- Step 21: Thorium Point
	-- {area:1446} Thorium Point · {npc:8479} Velarok Windblade
	["Ride back north to {area:1446}, just past {npc:8479}."] = "Kuzeye, {npc:8479}'in hemen ötesindeki {area:1446}'e geri dön.",

	-- Step 22: The Steamsmiths' furnaces
	["The Steamsmiths' furnaces"] = "Steamsmith'lerin ocakları",
	-- {area:1446} Thorium Point · {item:10551} Thorium Plated Dagger · {item:18959} Smithing Tuyere
	-- plural, as words: Dark Iron Steamsmiths = {npc:5840} Dark Iron Steamsmith
	["The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron, well south of {area:1446}'s ramp; half of them carry a {item:10551}, one in ten the {item:18959}. Slaves, Slavers and Taskmasters carry daggers too."] = "",

	-- Step 23: Velarok Windblade
	-- {npc:8479} Velarok Windblade · {quest:3452} The Flame's Casing
	["{npc:8479}: {quest:3452}, for your next crossing of the gorge at about 52-54"] = "",
	-- {item:10552} Symbol of Ragnaros
	["His next request needs the {item:10552} from elite cultists: leave it."] = "Sonraki isteği elit tarikatçılardan {item:10552} gerektiriyor: bunu alma.",

	-- Step 24: Dark Iron Lookouts
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["Dark Iron Lookouts"] = "Dark Iron Lookout'lar",
	-- {item:18960} Lookout's Spyglass
	-- plural, as words: Dark Iron Lookouts = {npc:8566} Dark Iron Lookout
	["The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the {item:18960}."] = "Dark Iron Lookout'lar Cauldron'un güneyindeki gözcü kulelerinin çevresindeki sırtlarda duruyor; yaklaşık onda biri {item:18960} taşır.",

	-- Step 25: The Key to Freedom
	-- {item:11818} Grimesilt Outhouse Key · {object:173265} Wooden Outhouse
	["Only with the {item:11818}: back east to the {object:173265} at the dig site."] = "Sadece {item:11818} varsa: doğuya, kazı alanındaki {object:173265}'a dön.",

	-- Step 27: Fly to Tarren Mill
	-- {area:272} Tarren Mill
	["Fly to {area:272}"] = "{area:272} kasabasına uç",

	-- Step 28: Tarren Mill: Alterac errands
	-- {area:272} Tarren Mill
	["{area:272}: Alterac errands"] = "",
	-- {zone:1425} The Hinterlands · {npc:2306} Baron Vardus · {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {zone:1416} Alterac Mountains
	["Before riding east into the {zone:1425}, pick up {npc:2306} from the WANTED poster and {npc:2229}'s follow-up for {quest:507} in northern {zone:1416}."] = "",
	-- {npc:2229} Krusk · {quest:507} Lord Aliden Perenolde · {quest:506} Blackmoore's Legacy
	["{npc:2229}: {quest:507} (when {quest:506} is done)"] = "",

	-- Step 29: Northern Alterac Mountains
	-- {zone:1416} Alterac Mountains
	["Northern {zone:1416}"] = "",
	-- {area:281} Ruins of Alterac · {area:280} Strahnbrad · {quest:507} Lord Aliden Perenolde · {npc:2317} Elysa · {npc:2306} Baron Vardus · {area:272} Tarren Mill
	["Ride north past the {area:281} to the small Syndicate camp at {area:280}'s north-western ridge: kill {quest:507} (41), then talk to {npc:2317} beside him before hunting {npc:2306} (40) across the Syndicate camps to the east on your way back to {area:272}."] = "",
	-- {quest:508} Taretha's Gift · {npc:2229} Krusk · {area:272} Tarren Mill
	["{quest:508}, back to {npc:2229} in {area:272}"] = "",

	-- Step 30: Tarren Mill: hand-ins
	-- {area:272} Tarren Mill
	["{area:272}: hand-ins"] = "",

	-- Step 31: The Hinterlands
	-- {npc:7801} Gilveradin Sunchaser
	["{npc:7801}'s camp"] = "{npc:7801}'ın kampı",

	-- Step 32: Gilveradin Sunchaser's camp
	-- {area:272} Tarren Mill · {zone:1425} The Hinterlands · {npc:7801} Gilveradin Sunchaser · {area:350} Quel'Danil Lodge
	["Ride north-east from {area:272} into the {zone:1425} and east along the road; {npc:7801} camps on the hill south of the elves' {area:350}."] = "{area:272}'den kuzeydoğuya, {zone:1425} bölgesine git, sonra yol boyunca doğuya ilerle; {npc:7801}, elflerin {area:350} köşkünün güneyindeki tepede kamp kurmuş.",

	-- Step 33: Highvale records
	["Highvale records"] = "",
	-- {area:350} Quel'Danil Lodge
	["Burn the report, the notes and the records in the Highvale camps around {area:350}."] = "",

	-- Step 34: Highvale
	["Highvale"] = "Highvale",
	-- {npc:7780} Rin'ji · {area:350} Quel'Danil Lodge
	["{npc:7780} is held inside {area:350}: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "",

	-- Step 35: Violet Tragan
	["East of the village, the violet flower grows in the hills."] = "Köyün doğusundaki tepelerde mor çiçek yetişir.",
	["Underwater"] = "Su altında",

	-- Step 36: Revantusk Village
	-- {zone:1425} The Hinterlands
	["Follow the roads east across the {zone:1425} to the troll village on the eastern coast."] = "Yolları takip ederek {zone:1425} boyunca doğuya, doğu kıyısındaki trol köyüne git.",
	-- {npc:270780} Qujo · {quest:98203} Witch Doctor Ti'ik · {area:1885} Hiri'watha
	["{npc:270780}: {quest:98203}, in the cave south of {area:1885}"] = "",

	-- Step 38: Revantusk Village
	-- {quest:7849} Separation Anxiety · {quest:7845} Kidnapped Elder Torntusk! · {quest:7850} Dark Vessels · {area:354} Jintha'Alor · {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{quest:7849}, {quest:7845} and {quest:7850} are group quests: they send you into {area:354}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back.\n{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{quest:7849}, {quest:7845} ve {quest:7850} grup görevleri: seni trolleri elit (46-50) olan {area:354}'a gönderirler. Üç veya daha fazla kişilik bir grupla al; yalnızsan atla, rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\n{npc:14736}, hanın tepesinde, {npc:14731}'ın üstünde duruyor: yukarı çık, ok katları ayırt edemez.",

	-- Step 39: The Overlook Cliffs: kill these as you meet them
	-- {area:307} The Overlook Cliffs
	["{area:307}: kill these as you meet them"] = "{area:307}: karşına çıktıkça bunları öldür",
	-- {npc:2491} Whiskey Slim · {area:307} The Overlook Cliffs
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["{npc:2491}'s bottles of port lie on the beaches north of the village, up to the {area:307}: pick them up as you go, and leave the Saltwater Snapjaws (49-50) until after your first Revantusk hand-ins."] = "",
	-- {object:2068} Pupellyverbos Port
	["{object:2068}, on the beaches"] = "Sahillerde {object:2068}",
	-- {item:8704} OOX-09/HL Distress Beacon
	["{item:8704}, a rare drop"] = "{item:8704}, nadiren düşer",

	-- Step 40: The Overlook Cliffs: kill these as you meet them
	-- {npc:7977} Gammerita · {area:307} The Overlook Cliffs
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:7977} is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back.\n{npc:7977} walks the shore below the {area:307}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore."] = "Bunlar elit yaratıklar: grup kurman önerilir, birlikte yapacak oyuncular ara. {npc:7977} 48. seviye bir elit: çoğu sınıf onu 50. seviyede tek başına keser ama yardıma ihtiyacın olabilir. Yalnızsan atla: rota bu XP'yi yaratık keserek geri kazanmanı sağlar.\n{npc:7977}, {area:307}'in aşağısındaki kıyıda, oktan güneye yaklaşık 75,66'ya ve kuzeye yaklaşık 82,52'ye kadar dolaşır: okun olduğu yerde değilse kıyıyı takip et.",

	-- Step 41: Rin'ji's Secret
	-- {area:307} The Overlook Cliffs
	["The secret lies on the {area:307}, above the beach."] = "Sır, sahilin yukarısında, {area:307} üzerinde duruyor.",
	-- {npc:7825} Oran Snakewrithe · {zone:1458} Undercity
	["for {npc:7825} in the {zone:1458}, around level 50"] = "{zone:1458}'deki {npc:7825} için, 50. seviye civarında",

	-- Step 43: Shaol'watha: kill these as you meet them
	-- {area:1917} Shaol'watha
	["{area:1917}: kill these as you meet them"] = "{area:1917}: karşına çıktıkça bunları öldür",
	-- {area:1917} Shaol'watha · {area:351} Skulk Rock · {item:9618} Wildkin Muisek Vessel · {npc:14738} Otho Moji'ko · {spell:7367} Infected Bite · {npc:2925} Silvermane Howler
	-- plural, as words: Silvermane Stalkers = {npc:2926} Silvermane Stalker · Savage Owlbeasts = {npc:2929} Savage Owlbeast · Razorbeak Skylords = {npc:2659} Razorbeak Skylord
	-- was: ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples.\nThe Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. The {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "Adanın batısında Vilebranch scalper'lar {area:1884} ve {area:1917} tapınaklarını tutuyor. Slagtree'nin aletleri tapınaklardan birinde duruyor.\nSilvermane Stalker'lar, Savage Owlbeast'ler ve Razorbeak Skylord'lar tapınaklarla {area:351} arasındaki tepeleri paylaşır. {item:9618} owlbeast'ler öldükten sonra üzerlerinde işe yarar; Skylord'ların Long Elegant Feather'ları da {npc:14738}'nun ikinci mesajı (on tane) için sayılır.\nDikkat: Silvermane Stalker'lar 47-48. seviye ve savaş dışındayken gizli kalır. Yakından {spell:7367} kullanırlar. Bir {npc:2925} canı %50 veya altına düşünce 25 yard içindeki her şeyden yardım çağırır."
	["West of the island, the Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between {area:1917} and {area:351}. Slagtree's tools lie at the temple, the {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "",

	-- Step 44: Shaol'watha: Vilebranch trolls
	-- {area:1917} Shaol'watha
	["{area:1917}: Vilebranch trolls"] = "",
	-- {npc:14739} Mystic Yayo'jin · {area:1917} Shaol'watha · {area:351} Skulk Rock · {area:1884} Agol'watha
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["Clear roughly half of {npc:14739}'s Vilebranch Scalpers and Soothsayers at {area:1917} along this temple loop before riding west to {area:351} (you finish the rest at {area:1884})."] = "",

	-- Step 45: Skulk Rock
	-- {item:8684} Hinterlands Honey Ripple · {area:351} Skulk Rock
	["The crates of {item:8684} lie around the abandoned Horde camp at {area:351}, among the oozes."] = "{item:8684} sandıkları, {area:351}'taki terk edilmiş Horde kampının çevresinde, ooze'ların arasında duruyor.",

	-- Step 46: Wildkin Muisek
	-- {area:1883} Valorwind Lake
	["Careful: Stealthed wolves and griffons roam the {area:1883} area."] = "Dikkat: {area:1883} çevresinde gizlenmiş kurtlar ve grifonlar dolaşır.",

	-- Step 47: Agol'watha: finish Vilebranch trolls
	-- {area:1884} Agol'watha
	["{area:1884}: finish Vilebranch trolls"] = "",
	-- {area:351} Skulk Rock · {area:1884} Agol'watha · {area:355} Altar of Zul
	-- plural, as words: Vilebranch Scalpers = {npc:4466} Vilebranch Scalper
	["West past {area:351} to {area:1884}: finish the remaining Vilebranch Scalpers and Soothsayers along this northern temple loop without heading down near the {area:355} elites."] = "",

	-- Step 48: Silvermane Howlers
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	["Silvermane Howlers"] = "",
	-- plural, as words: Silvermane Howlers = {npc:2925} Silvermane Howler
	["South-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "",

	-- Step 49: OOX-09/HL
	["OOX-09/HL"] = "OOX-09/HL",
	-- {area:351} Skulk Rock · {area:307} The Overlook Cliffs · {npc:7406} Oglethorpe Obnoticus · {area:35} Booty Bay
	-- was: ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Sadece imdat işaretin varsa: robot {area:351}'un batısındaki nehrin kaynağında oturuyor. Onu doğuya, {area:307}'in ötesindeki kıyıya kadar eskort et; ödülü {area:35}'de Oglethorpe'un yanında bekliyor.\nDikkat: Eskort sırasında iki pusu çıkar: önce üç wildkin owlbeast, sonra üç trol. Her birinden önce robot durur ve tehlike sezdiğini duyurur. Yol boyunca ooze'lar, gizlenmiş kurtlar ve büyük bir kaplumbağa savaşa katılabilir; önceden temizlesen bile yeniden doğarlar."
	["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with {npc:7406} in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "",

	-- Step 50: Gilveradin Sunchaser's camp
	-- {npc:6986} Dran Droffers · {zone:1454} Orgrimmar
	["for {npc:6986} in {zone:1454}, around level 50"] = "{zone:1454}'daki {npc:6986} için, 50. seviye civarında",

	-- Step 51: Highvale
	-- {area:350} Quel'Danil Lodge
	["Back west to {area:350}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it."] = "Batıya, {area:350} köşküne dön; ranger'lar ve marksman'lar köşkün yakınında, scout'lar ve outrunner'lar ise güneyindeki yamaçlarda durur.",

	-- Step 52: Jintha'Alor
	-- {area:354} Jintha'Alor · {npc:14757} Elder Torntusk
	["Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354}. The Vessels of Tainted Blood sit on the lower terraces, and {npc:14757} is held at the top. The trolls inside are elite: stay with your group and keep to the paths."] = "Huntsman Malkhor'un kafatası Vilebranch harabelerinin aşağısındaki bir yığının üzerinde, kemikleri de {area:354}'un eteğindeki bir yığında duruyor. Vessels of Tainted Blood alt teraslarda, {npc:14757} ise tepede tutuluyor. İçerideki troller elit: grubunla kal ve patikalardan ayrılma.",
	-- {npc:14757} Elder Torntusk · {area:354} Jintha'Alor
	["{npc:14757}, at the top of {area:354}"] = "{area:354}'un tepesinde {npc:14757}",
	-- {area:355} Altar of Zul
	["His next request, going on to the {area:355}, is for a group."] = "{area:355}'a devam eden sonraki isteği grup içindir.",

	-- Step 54: Saltwater Snapjaws and Lard's lunch
	-- {npc:14731} Lard
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Saltwater Snapjaws and {npc:14731}'s lunch"] = "",
	-- {area:3317} Revantusk Village · {npc:14731} Lard · {npc:14748} Vilebranch Kidnapper
	-- plural, as words: Saltwater Snapjaws = {npc:2505} Saltwater Snapjaw
	["Now at about 49, clear the Saltwater Snapjaws (49-50) along the shore north of {area:3317}, then swim out to the small island off the northern coast for {npc:14731}'s picnic basket (guarded by a level 49 {npc:14748})."] = "",
	-- {npc:14731} Lard
	["{npc:14731}, inside"] = "İçeride {npc:14731}",

	-- Step 55: Revantusk Village
	-- {npc:14736} Primal Torntusk · {npc:14731} Lard
	["{npc:14736} stands up on top of the inn, above {npc:14731}: go up, the arrow cannot tell the levels apart."] = "{npc:14736}, hanın tepesinde, {npc:14731}'ın üstünde duruyor: yukarı çık, ok katları ayırt edemez.",

	-- Step 57: The Atal'ai Exile
	-- {area:353} Shadra'Alor
	["South-west again, the exile hides by the ruins of {area:353}."] = "Yine güneybatıda, sürgün {area:353} harabelerinin yanında saklanıyor.",
	-- {npc:1443} Fel'zerul · {area:75} Stonard
	["for {npc:1443} in {area:75}, on the 50-60 Eastern Kingdoms sweep"] = "",

	-- Step 58: Grim Message
	-- {item:15002} Nimboya's Pike
	["South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use {item:15002} to make the Laden Pike, then plant it inside the village."] = "Köşkün güneyinde Witherbark trolleri köylerini tutuyor. Hepsi birer kafatası taşır: yirmi tane olunca {item:15002} kullanarak Laden Pike'ı yap, sonra onu köyün içine dik.",
	-- {area:1885} Hiri'watha
	["inside {area:1885}: it can't be planted outside a village"] = "{area:1885} içinde: köy dışında dikilemez",

	-- Step 59: Venom Bottles
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1425} The Hinterlands
	["Pick up a {object:142702} from the tables in the western Witherbark village for {npc:2216} in {area:272} on your way out of the {zone:1425}."] = "",

	-- Step 60: Witch Doctor Ti'ik
	-- {quest:98203} Witch Doctor Ti'ik
	["South of Hiri'watha, {quest:98203} (49) holds a small cave west of the ruins; kill him for his head."] = "",

	-- Step 61: Aerie Peak
	-- {area:348} Aerie Peak
	["{area:348}, the Wildhammer town, is all the way west, and the message goes by the well in its centre. The town is full of Alliance guards."] = "Wildhammer kasabası {area:348} ta batıda; mesaj kasabanın ortasındaki kuyunun yanına bırakılır. Kasaba Alliance muhafızlarıyla dolu.",
	-- {area:348} Aerie Peak
	["{area:348} well"] = "{area:348} kuyusu",

	-- Step 63: Fly to Tarren Mill
	-- {area:3317} Revantusk Village
	["{area:3317} flight master"] = "{area:3317} uçuş ustası",

	-- Step 64: Apothecary Lydon
	-- {object:142702} Venom Bottle · {npc:2216} Apothecary Lydon · {area:272} Tarren Mill · {zone:1458} Undercity · {object:3202} Grom'gol · {item:9322} Undamaged Venom Sac
	["Hand the {object:142702} to {npc:2216} in {area:272}, then fly to {zone:1458} for the {object:3202} zeppelin. Leave his timed follow-up ({item:9322}) alone."] = "",

	-- Step 65: Fly to Undercity
	-- {area:1497} Undercity
	["Fly to {area:1497}"] = "{area:1497}'ye uç",
	-- {area:272} Tarren Mill
	["{area:272} flight master"] = "{area:272} uçuş ustası",

	-- Step 67: Mirelle Tremayne
	-- {object:36070} War Quarter · {area:16723} Sunnyglade · {npc:5819} Mirelle Tremayne · {object:3202} Grom'gol
	["In the {object:36070}: turn in the blacksmithing book from {area:16723} to {npc:5819} before taking the {object:3202} zeppelin."] = "",

	-- Step 68: Chemist Fuely
	-- {npc:10136} Chemist Fuely · {zone:1449} Un'Goro Crater · {zone:1448} Felwood · {npc:8390} Chemist Cuely · {zone:1447} Azshara · {zone:1458} Undercity
	["In the Apothecarium: {npc:10136} wants slime samples from {zone:1449} and {zone:1448}, and {npc:8390} beside him wants tide-pool samples from {zone:1447} — all gathered on the Kalimdor loop before your next {zone:1458} stop."] = "",
	-- {npc:10136} Chemist Fuely
	["{npc:10136}: ... and a Batch of Ooze (Un'Goro)"] = "",
	-- {npc:8390} Chemist Cuely · {quest:3568} Seeping Corruption · {zone:1447} Azshara
	["{npc:8390}: {quest:3568} ({zone:1447} tide pools)"] = "",

	-- Step 69: Zeppelin to Grom'gol
	-- {object:3202} Grom'gol
	["Zeppelin to {object:3202}"] = "{object:3202}'a zeplin",

	-- Step 70: Grom'gol Base Camp
	-- {area:117} Grom'gol Base Camp · {npc:2497} Nimboya · {object:2076} Bubbling Cauldron
	["The zeppelin lands at {area:117}; {npc:2497} stands by the {object:2076}."] = "",

	-- Step 71: Speaking with Gan'zulah
	-- {object:2076} Bubbling Cauldron · {quest:586} Speaking with Gan'zulah · {npc:1059} Ana'thek the Cruel
	["the {object:2076}: {quest:586} ({npc:1059} 45)"] = "",

	-- Step 72: Zul'Mamwe
	["Zul'Mamwe"] = "Zul'Mamwe",
	-- {npc:1059} Ana'thek the Cruel · {npc:1060} Mogh the Undying
	["Ride east to the Skullsplitter ruins east of the Venture Co. mine. {npc:1059} (45) walks the south-western ruins with two guards; pull the guards first. Watch for {npc:1060} (elite, 44) around 47.7,44.3."] = "",

	-- Step 73: Grom'gol Base Camp: Speaking with Gan'zulah
	-- {object:3202} Grom'gol
	["Back west to {object:3202}."] = "Batıya, {object:3202}'a geri dön.",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}"] = "{object:2076}",
	-- {object:2076} Bubbling Cauldron
	["the {object:2076}: Yenniku's fate"] = "",
	-- {npc:2519} Kin'weelay · {area:35} Booty Bay
	["{npc:2519}: the basilisks bask beside the road south, on the ride to {area:35}"] = "{npc:2519}: baziliskler güneydeki yolun kenarında güneşleniyor, {area:35}'e giderken",

	-- Step 74: Ironjaw Basilisks
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ironjaw Basilisks"] = "Ironjaw Basilisk'ler",
	-- {area:35} Booty Bay
	-- plural, as words: Ironjaw Basilisks = {npc:1551} Ironjaw Basilisk
	["Ride south along the road towards {area:35}; the Ironjaw Basilisks bask on the rocks east of it in the middle of the jungle."] = "",

	-- Step 75: Booty Bay
	-- {area:35} Booty Bay · {npc:7406} Oglethorpe Obnoticus · {npc:2491} Whiskey Slim · {npc:2498} Crank Fizzlebub
	["Continue south into {area:35}. {npc:7406} has his workshop on the upper ring of the bay; {npc:2491} and {npc:2498} sit in the inn."] = "",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}, inside"] = "İçeride {npc:7406}",
	-- {npc:7406} Oglethorpe Obnoticus
	["{npc:7406}: OOX-09/HL"] = "",
	-- {zone:1446} Tanaris
	["\"Sea Wolf\" MacKinley, on the top floor: Stoley's shipment from {zone:1446}"] = "En üst katta \"Sea Wolf\" MacKinley: {zone:1446} bölgesinden Stoley'nin sevkiyatı",
	-- {npc:2487} Fleet Master Seahorn
	["{npc:2487}, on the balcony of the same building"] = "Aynı binanın balkonunda {npc:2487}",
	-- {npc:2491} Whiskey Slim
	["{npc:2491}, in the inn"] = "Handa {npc:2491}",

	-- Step 76: Booty Bay: carried errands
	-- {area:35} Booty Bay
	["{area:35}: carried errands"] = "",
	-- {npc:2498} Crank Fizzlebub · {quest:1118} Back to Booty Bay
	["{npc:2498}, inside the inn: {quest:1118}"] = "",

	-- Step 77: The Bloodsail ships
	["The Bloodsail ships"] = "Bloodsail gemileri",
	-- {area:43} Wild Shore · {npc:2550} Captain Stillwater · {npc:2548} Captain Keelhaul · {npc:2546} Fleet Master Firallon
	["South of Booty Bay, three Bloodsail ships lie off the {area:43}: {npc:2550}, {npc:2548} and {npc:2546} each stand on a deck with their crews. Swim out and work from ship to ship."] = "Booty Bay'in güneyinde, {area:43} açıklarında üç Bloodsail gemisi duruyor: {npc:2550}, {npc:2548} ve {npc:2546} her biri tayfalarıyla birlikte bir güvertede. Yüzerek açıl ve gemiden gemiye ilerle.",

	-- Step 79: Monogrammed Sash
	-- {quest:8552} The Monogrammed Sash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {quest:8552} needs a group of 2. Skip it if you are alone."] = "",

	-- Step 84: King Mukla
	-- {npc:1559} King Mukla · {area:297} Jaguero Isle · {npc:2634} Princess Poobah · {item:4103} Shackle Key
	["{npc:1559} (level 51, elite) sits on {area:297} a short walk south-east of {npc:2634}, with his gorillas around him: grouping up is advised. Clear the gorillas first, then pull him: he carries the {item:4103}."] = "",

	-- Step 85: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}'a uç",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- Step 87: Back to Grom'gol
	-- {object:3202} Grom'gol
	["Back to {object:3202}"] = "{object:3202}'a dön",

	-- Step 88: The Mind's Eye
	-- {npc:818} Mai'Zoth
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:818} (level 47 elite) needs a group of 2. Skip it if you are alone.\nCareful: Two elite caster guards, around level 45, stand with {npc:818} and join the fight together with him."] = "",

	-- Step 90: Saving Yenniku
	["while he is alive: the gem fills; don't kill him"] = "o hayattayken: taş dolar; onu öldürme",
	-- {item:3912} Soul Gem
	["Use the {item:3912} on Yenniku"] = "Yenniku üzerinde {item:3912} kullan",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Fly to {area:75}"] = "{area:75}'a uç",
	-- ["Heavy War Golems patrol the Cauldron below {npc:8479} and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the {item:11818}: keep it.\nThe Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge.\n{area:1443} opens in the north of the Cauldron. Incendosaurs swim in its lava pools: pull them to the edge. The secret plans lie on the pit's upper ledge.\nCareful: Dark Iron Slavers (level 45-46) call for help from allies within 15 yd when pulled, cast Net from up to 15 yd, and use Rend in melee. The biggest Incendosaurs and Lava Spiders are 49: pull them one at a time."] = "Heavy War Golem'ler {npc:8479}'in aşağısındaki Cauldron'da devriye gezer ve yağı düşürür; aralarında süzülen Magma ve Blazing Elemental'ler kalpleri düşürür. Dark Iron Taskmaster'lar ve Slaver'lar patikalarda köleleri çalıştırır; bir Slaver {item:11818} düşürebilir: sakla.\nSearing Lava Spider'lar kanyonun güneybatısındaki platolarda ve lav havuzlarında dolaşır.\n{area:1443}, Cauldron'un kuzeyinde açılır. Incendosaur'lar lav havuzlarında yüzer: onları kenara çek. Gizli planlar çukurun üst çıkıntısında duruyor.\nDikkat: Dark Iron Slaver'lar (45-46. seviye) çekildiklerinde 15 yard içindeki müttefiklerinden yardım çağırır, 15 yarda kadar uzaktan Net atar ve yakın dövüşte Rend kullanır. En büyük Incendosaur'lar ve Lava Spider'lar 49: onları birer birer çek.",
	-- ["If you skipped {quest:7816} or the {area:354} group quests, grind here to level 49.02 to stay on the route's plan."] = "{quest:7816} görevini ya da {area:354} grup görevlerini atladıysan, rotanın planında kalmak için burada 49.02. seviyeye kadar yaratık kes.",
	-- ["Level 49.02"] = "Seviye 49.02",
	-- ["No flight path to {area:75} yet: the arrow takes the quickest way there (by the {object:3202} flight and the road through {zone:1431} and {zone:1430}). Learn {area:75}'s flight path when you arrive."] = "{area:75}'a henüz uçuş noktan yok: ok seni oraya en hızlı yoldan götürür ({object:3202} uçuşu ve {zone:1431} ile {zone:1430} üzerinden geçen yol). Varınca {area:75}'ın uçuş noktasını öğren.",
	-- ["North along the coast, {npc:14731}'s picnic basket is on the small island; a {npc:14748} guards it."] = "Kıyı boyunca kuzeyde, {npc:14731}'ın piknik sepeti küçük adada; onu bir {npc:14748} koruyor.",
	-- ["On the top floor"] = "En üst katta",
	-- ["Only with the distress beacon: the robot sits at the head of the river west of {area:351}. Escort it east to the shore beyond the {area:307}; its reward waits with Oglethorpe in {area:35}.\nCareful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger. Oozes, stealthed wolves and a large turtle along the path can join fights, and they respawn even if cleared beforehand."] = "Sadece imdat işaretin varsa: robot {area:351}'un batısındaki nehrin kaynağında oturuyor. Onu doğuya, {area:307}'in ötesindeki kıyıya kadar eskort et; ödülü {area:35}'de Oglethorpe'un yanında bekliyor.\nDikkat: Eskort sırasında iki pusu çıkar: önce üç wildkin owlbeast, sonra üç trol. Her birinden önce robot durur ve tehlike sezdiğini duyurur. Yol boyunca ooze'lar, gizlenmiş kurtlar ve büyük bir kaplumbağa savaşa katılabilir; önceden temizlesen bile yeniden doğarlar.",
	-- ["Ride back north through the canyon to {area:75}."] = "Kanyondan kuzeye, {area:75}'a geri dön.",
	-- ["Ride back north to the bloodmages."] = "Kuzeye, bloodmage'lere geri dön.",
	-- ["Ride west out of {area:75} and south through the canyon into the {zone:1419}; the two bloodmages stand by the road just inside."] = "{area:75}'dan batıya çık ve kanyondan güneye, {zone:1419} bölgesine git; iki bloodmage girişin hemen içinde, yolun kenarında duruyor.",
	-- ["South-west of the lake, the Vilebranch soothsayers hold the {area:355}, the troll temple south of the central hills. Qiaga and {npc:8636} (elite, 50) stand at its top: take the soothsayers on the lower steps.\nSouth-west, the Silvermane Howlers roam the hills east of the Witherbark villages."] = "Gölün güneybatısında Vilebranch soothsayer'lar, orta tepelerin güneyindeki trol tapınağı {area:355}'u tutuyor. Qiaga ve {npc:8636} (elit, 50) tepesinde duruyor: alt basamaklardaki soothsayer'ları kes.\nGüneybatıda Silvermane Howler'lar Witherbark köylerinin doğusundaki tepelerde dolaşır.",
	-- ["The Highvale elves camp around {area:350}. Burn the report, the notes and the records in their camps. {npc:7780} is held inside the lodge: lead him out and fight off the ambush on the way.\nCareful: Groups of about three elves ambush the escort, usually twice."] = "Highvale elfleri {area:350} köşkünün çevresinde kamp kurmuş. Kamplarındaki raporu, notları ve kayıtları yak. {npc:7780} köşkün içinde tutuluyor: onu dışarı çıkar ve yoldaki pusuyu püskürt.\nDikkat: Eskorta yaklaşık üçer elften oluşan gruplar, genelde iki kez pusu kurar.",
	-- ["The big turtles crawl along the beaches north of the village, and {npc:2491}'s bottles of port lie on the same beaches, from the village up to the {area:307}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it.\nCareful: the biggest Saltwater Snapjaws are 50: pull them one at a time."] = "Büyük kaplumbağalar köyün kuzeyindeki sahillerde sürünür; {npc:2491}'in porto şarabı şişeleri de aynı sahillerde, köyden {area:307}'e kadar dağılmış: geçerken topla. Bir snapjaw nadiren OOX-09/HL imdat işaretini düşürebilir: sakla.\nDikkat: en büyük Saltwater Snapjaw'lar 50: onları birer birer çek.",
	-- ["The bloodmages"] = "Bloodmage'ler",
	-- ["The five quests share the same parts: gather them all in one sweep. West of the road the {npc:5982} vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills.\nEast of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south.\nCareful: Scorpok Stingers (50-51) use {spell:5416}; {npc:8301} adds Knockdown. Pull the Stingers one at a time."] = "Beş görev aynı parçaları ister: hepsini tek turda topla. Yolun batısında {npc:5982} akbabaları, Starving Snickerfang'ler, Scorpok Stinger'lar ve Deatheye baziliskleri tepeleri paylaşır.\nYolun doğusunda Ashmane yaban domuzları ve Grunter'lar Redstone bazilisklerinin yanındaki yamaçlarda eşelenir. Daha güneydeki 52. seviye Helboar'lardan uzak dur.\nDikkat: Scorpok Stinger'lar (50-51) {spell:5416} kullanır; {npc:8301} buna Knockdown'ı da ekler. Stinger'ları birer birer çek.",
	-- ["The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419}. Listen to his story."] = "Hayalet ork, bataklığın {zone:1419} bölgesine açılan kanyonla birleştiği yerde, yolun kenarında duruyor. Hikâyesini dinle.",
	-- ["Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them."] = "Devam görevleri bir buff eşyası için aynı parçaları yeniden ister ve XP vermez: bunları alma.",
	-- ["To {area:75}"] = "{area:75}'a",
	-- ["West of the island, the Vilebranch scalpers hold the temples of {area:1884} and {area:1917}. Slagtree's tools lie at one of the temples.\nThe Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351}. The {item:9618} works on owlbeasts once they die, and the Skylords' Long Elegant Feathers count for {npc:14738}'s second message (ten).\nCareful: Silvermane Stalkers are level 47-48 and stay stealthed while out of combat. Up close they use {spell:7367}. When a {npc:2925} falls to 50% health or lower, it calls for help from anything within 25 yd."] = "Adanın batısında Vilebranch scalper'lar {area:1884} ve {area:1917} tapınaklarını tutuyor. Slagtree'nin aletleri tapınaklardan birinde duruyor.\nSilvermane Stalker'lar, Savage Owlbeast'ler ve Razorbeak Skylord'lar tapınaklarla {area:351} arasındaki tepeleri paylaşır. {item:9618} owlbeast'ler öldükten sonra üzerlerinde işe yarar; Skylord'ların Long Elegant Feather'ları da {npc:14738}'nun ikinci mesajı (on tane) için sayılır.\nDikkat: Silvermane Stalker'lar 47-48. seviye ve savaş dışındayken gizli kalır. Yakından {spell:7367} kullanırlar. Bir {npc:2925} canı %50 veya altına düşünce 25 yard içindeki her şeyden yardım çağırır.",
	-- ["for {npc:7623} in {area:75}, after the {zone:1419}"] = "{area:75}'daki {npc:7623} için, {zone:1419} sonrasında",
	-- ["grind on {npc:2505}"] = "{npc:2505} keserek XP topla",
	-- ["{area:1440}: kill these as you meet them"] = "{area:1440}: karşına çıktıkça bunları öldür",
	-- ["{area:246}'s slavers and golems"] = "{area:246} içindeki köle tacirleri ve golemler",
	-- ["{area:355}: kill these as you meet them"] = "{area:355}: karşına çıktıkça bunları öldür",
	-- ["{npc:14731}'s lunch"] = "{npc:14731}'ın öğle yemeği",
	-- ["{npc:7643}'s The {npc:950} is a level 55 quest: leave it."] = "{npc:7643}'un verdiği The {npc:950} görevi 55. seviye: alma.",
	-- ["{zone:1425} first, then {area:75} and the {zone:1419}."] = "Önce {zone:1425}, sonra {area:75} ve {zone:1419}.",
}
