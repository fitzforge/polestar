-- Turkish (trTR): the guide forever/horde/50-60/07-felwood (forever/horde/50-60/07-felwood.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Orgrimmar
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 2: Vehena
	-- {object:172961} Valley of Spirits
	["In the {object:172961}."] = "{object:172961}'te.",
	-- {item:14047} Runecloth
	["sixty {item:14047}"] = "altmış {item:14047}",

	-- Step 4: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "{area:431}'a uç",

	-- Step 5: Felwood
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",

	-- Step 6: The Emerald Sanctuary
	-- {area:431} Splintertree Post · {zone:1440} Ashenvale · {zone:1448} Felwood · {area:2479} Emerald Sanctuary
	["Fly to {area:431} and ride north-west along the road out of {zone:1440} into {zone:1448}. The {area:2479} is the druids' camp just past the border."] = "{area:431}'a uç ve yoldan kuzeybatıya, {zone:1440} bölgesinden {zone:1448} bölgesine git. {area:2479}, sınırın hemen ötesindeki druid kampıdır.",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, içeride",

	-- Step 7: The Emerald Sanctuary
	-- {quest:4084} Silver Heart · {item:11172} Silvery Claws · {item:11173} Irontree Heart · {area:1767} Irontree Woods · {npc:9116} Eridan Bluewind
	["{quest:4084}'s {item:11172} and {item:11173} come from {area:1767} on this guide's ride north; {npc:9116} takes them at the end of the guide, back here."] = "{quest:4084} görevinin {item:11172} ve {item:11173} eşyaları, bu rehberin kuzeye gidişinde {area:1767}'dan çıkar; rehberin sonunda, burada {npc:9116} alır.",

	-- Step 8: Rakaiah
	-- {npc:11019} Jessir Moonbow · {npc:9518} Rakaiah · {item:13140} Blood Red Key · {area:1763} Jaedenar · {area:1770} Shadow Hold
	["Only if {npc:11019} sent you after {npc:9518} (the {item:13140}'s chain): on the ride north, turn west into {area:1763} and go into {area:1770}, the cave at the back of the camp. {npc:9518} (56) and the remains of Trey Lightforge are inside: kill her first, then the remains take her quest and give the next, which goes back to {npc:11019} at the end of this guide."] = "Yalnızca {npc:11019} seni {npc:9518} peşine gönderdiyse ({item:13140} zinciri): kuzeye giderken batıya, {area:1763} kampına dön ve kampın arkasındaki mağara {area:1770}'a gir. {npc:9518} (56) ve Trey Lightforge'un kalıntıları içeride: önce onu öldür, sonra kalıntılar onun görevini alır ve sonrakini verir; o görev de bu rehberin sonunda {npc:11019}'a geri gider.",

	-- Step 10: Trull Failbane
	-- {area:1763} Jaedenar · {area:1997} Bloodvenom Post
	["Ride north along the road, past {area:1763}, to {area:1997}."] = "Yoldan kuzeye, {area:1763}'ı geçerek {area:1997}'a git.",

	-- Step 11: Bloodvenom Post
	-- {npc:10306} Trull Failbane · {quest:4721} Wild Guardians · {area:2255} Everlook · {zone:1452} Winterspring
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["{npc:10306}'s last {quest:4721} are the Berserk Owlbeasts north of {area:2255}, on this guide's {zone:1452} loop; he takes them at the end of the guide, back here."] = "{npc:10306}'in son {quest:4721} hedefi, bu rehberin {zone:1452} turunda {area:2255}'un kuzeyindeki Berserk Owlbeast'lerdir; rehberin sonunda, burada teslim alır.",

	-- Step 12: Toxic Horrors
	-- {zone:1448} Felwood · {area:1767} Irontree Woods · {quest:5086} Toxic Horrors · {npc:14524} Vartrus the Ancient
	-- plural, as words: Ancient Irontree Walkers = {npc:235912} Ancient Irontree Walker
	-- was: ["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet. The Irontree Wanderers and Stompers (52-53) there carry {npc:9116}'s {item:11173}, the Angerclaw bears and Felpaw wolves his {item:11172}.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "{zone:1448} yolundan kuzeye, {area:1767}'a git; {quest:5086} ağaçların arasında süzülür ve çoğu bir damla düşürür. Oradaki Irontree Wanderer'lar ve Stomper'lar (52-53) {npc:9116} için {item:11173} taşır, Angerclaw ayıları ve Felpaw kurtları da onun {item:11172} eşyasını.\nDikkat: 59. seviye elit Ancient Irontree Walker'lar {quest:5086} arasında yürür, {npc:14524} (63, elit) de ormanda dolaşır: Horror'ları {area:1767}'un kuzey ucunda, tek tek avla."
	["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "",

	-- Step 13: Silver Heart
	-- {quest:4084} Silver Heart · {item:11173} Irontree Heart · {item:11172} Silvery Claws
	-- plural, as words: Irontree Wanderers = {npc:7138} Irontree Wanderer
	["Only if you carry {quest:4084}: Irontree Wanderers and Stompers (52-53) carry the {item:11173}, Angerclaw bears and Felpaw wolves the {item:11172}."] = "",

	-- Step 15: Umber
	-- {zone:1450} Moonglade · {npc:11939} Umber · {area:2361} Nighthaven
	["Through the Timbermaw tunnel to {zone:1450}. {npc:11939} reads in a house in {area:2361}."] = "Timbermaw tünelinden {zone:1450} bölgesine geç. {npc:11939}, {area:2361}'daki bir evde kitap okur.",
	-- {npc:11939} Umber · {area:2361} Nighthaven
	["{npc:11939} walks around {area:2361}: look inside the circle on the map"] = "{npc:11939}, {area:2361} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 17: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 18: Rabine Saturna
	-- {npc:11801} Rabine Saturna · {area:2577} Dire Maul
	["{npc:11801}'s Shards of the Felvine needs {area:2577}. Skip it."] = "{npc:11801}'nın Shards of the Felvine görevi için {area:2577} zindanı gerekir. Atla.",

	-- Step 21: Donova Snowden
	-- {zone:1452} Winterspring · {npc:9298} Donova Snowden
	["Back into the Timbermaw tunnel and take the {zone:1452} exit; {npc:9298} camps by the hot springs just outside."] = "Timbermaw tüneline geri gir ve {zone:1452} çıkışını kullan; {npc:9298} hemen dışarıdaki sıcak su kaynaklarının yanında kamp kurmuş.",
	["From Krakle in Un'Goro, if you didn't bring it to her earlier"] = "Un'Goro'daki Krakle'dan, daha önce ona götürmediysen",

	-- Step 22: Winterfall Runners
	-- {area:1769} Timbermaw Hold · {area:2244} Winterfall Village · {npc:9298} Donova Snowden · {spell:5384} Feign Death
	["The runners walk the road from {area:1769} toward {area:2244} in small groups; wait by the road near {npc:9298} and kill them as they pass. Each one carries a crate.\nCareful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384}, and they then gather by the lake so you can take the next quest."] = "Haberciler {area:1769}'dan {area:2244}'e giden yolda küçük gruplar halinde yürür; {npc:9298} yakınında yolun kenarında bekle ve geçerken onları öldür. Her biri bir sandık taşır.\nDikkat: Görevi teslim edince sana saldıran üç dört tane 56-57. seviye Winterfall pusucusu belirir; binekteyken, gizlilikteyken (stealth) ya da {spell:5384} ile onlardan kaçabilirsin, sonra gölün yanında toplanırlar, böylece sonraki görevi alabilirsin.",

	-- Step 23: Salfa
	-- {quest:8464} Winterfall Activity · {area:2255} Everlook · {area:2256} Darkwhisper Gorge
	["{quest:8464}'s village is north-east of {area:2255}, on this guide's way back from {area:2256}."] = "{quest:8464} görevinin köyü {area:2255}'un kuzeydoğusunda, bu rehberin {area:2256}'dan dönüş yolunun üzerinde.",

	-- Step 24: Meilosh
	-- {quest:6031} Runecloth · {area:1769} Timbermaw Hold · {npc:11557} Meilosh
	["With 30 {quest:6031} in your bags: follow the road north to {area:1769}; {npc:11557} trades just inside the entrance."] = "Çantanda 30 {quest:6031} varken: yoldan kuzeye, {area:1769}'a git; {npc:11557} girişin hemen içinde takas yapar.",
	["Below ground"] = "Yer altında",

	-- Step 25: Kernda
	-- {area:1762} Felpaw Village · {npc:11558} Kernda · {area:1769} Timbermaw Hold
	["The Deadwood totem from {area:1762}, if you are Neutral with the Timbermaw now: {npc:11558} waits at the tunnel mouth of {area:1769}."] = "{area:1762}'den Deadwood totemi, artık Timbermaw ile Neutral isen: {npc:11558}, {area:1769}'un tünel ağzında bekler.",
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} burada dolaşır: haritadaki çemberin içine bak",

	-- Step 26: Witch Doctor Mau'ari
	-- {area:2255} Everlook · {npc:11755} Harlo Wigglesworth · {npc:10307} Witch Doctor Mau'ari · {area:2249} Frostwhisper Gorge · {npc:11188} Evie Whirlbrew
	-- was: ["Ride east along the road to {area:2255}: {npc:11755} sends you to {npc:10307}, who stands in the town, on the way to {area:2249}."] = "Yoldan doğuya, {area:2255}'a git: {npc:11755} seni, {area:2249}'a giden yol üzerinde kasabada duran {npc:10307}'ye gönderir."
	["Ride east along the road to {area:2255}: {npc:11755} sends you to {npc:10307}, who stands in the town, on the way to {area:2249}; {npc:11188} inside town wants Chimaera Fur and Owl Feathers."] = "",

	-- Step 28: Darkwhisper Gorge
	-- {area:2249} Frostwhisper Gorge · {area:2256} Darkwhisper Gorge
	["Ride east, then south down {area:2249}. The Frostmaul giants there are elite level 59-60: keep to the middle and keep moving. The strange source is at the mouth of {area:2256}, at the south end."] = "Doğuya, sonra güneye, {area:2249}'ın içine in. Oradaki Frostmaul devleri 59-60. seviye elittir: ortadan git ve durmadan ilerle. Garip kaynak güney uçta, {area:2256}'ın ağzındadır.",

	-- Step 29: Frostmaul Shards
	-- {area:2249} Frostwhisper Gorge · {npc:10198} Kashoch the Reaver
	-- plural, as words: Frostmaul Giants = {npc:7428} Frostmaul Giant
	["The shards lie on the ground along the west side of {area:2249}, among the Frostmaul Giants and Preservers. Careful: the giants are elites of 59-60: pick up the shards that lie clear of them, wait for a patrol to pass, and leave {npc:10198} (60, east side) alone."] = "Parçalar {area:2249}'ın batı yakası boyunca, Frostmaul Giant'ların ve Preserver'ların arasında yerde durur. Dikkat: devler 59-60. seviye elittir: onlardan uzakta duran parçaları topla, devriyenin geçmesini bekle ve {npc:10198}'a (60, doğu yakası) dokunma.",

	-- Step 30: Shroud of the Winter Wilds
	-- {area:2255} Everlook · {npc:11188} Evie Whirlbrew
	-- plural, as words: Chillwind Chimaeras = {npc:7448} Chillwind Chimaera · Winterspring Owls = {npc:7455} Winterspring Owl
	["On the ride north toward {area:2255}, Chillwind Chimaeras and Winterspring Owls roam the snowfields west and south of town for {npc:11188}'s fur and feathers."] = "",

	-- Step 31: Ice Thistle yetis
	["Ice Thistle yetis"] = "Ice Thistle yetileri",
	-- {area:2255} Everlook · {item:258323} Missing Mail
	-- plural, as words: Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti
	["On the ride north to {area:2255}, the Ice Thistle Yetis (55-56) in the hills south-east of the town carry Vizzie's {item:258323}: four pieces."] = "Kuzeye, {area:2255}'a giderken, kasabanın güneydoğusundaki tepelerde dolaşan Ice Thistle Yeti'ler (55-56) Vizzie'nin {item:258323} eşyasını taşır: dört parça.",

	-- Step 32: Are We There, Yeti?
	-- {npc:10978} Legacki · {area:2255} Everlook
	["{npc:10978} is in {area:2255}, to the north."] = "{npc:10978} kuzeydeki {area:2255} kasabasında.",
	-- {npc:10978} Legacki · {item:12928} Umi's Mechanical Yeti
	["Scare {npc:10978} with {item:12928}"] = "{npc:10978}'yi {item:12928} ile korkut",

	-- Step 33: Everlook
	-- {npc:11118} Innkeeper Vizzie · {quest:93406} Unfrozen Deliveries
	["{npc:11118}, in the inn: {quest:93406}"] = "{npc:11118}, handa: {quest:93406}",

	-- Step 35: Winterfall Village
	-- {area:2255} Everlook · {quest:5121} High Chief Winterfall
	["The furbolg village fills the valley north-east of {area:2255}. Kill Shamans first; they heal. {quest:5121} (59, elite) and Xandivious (62) are in the cave at the back: stay out."] = "Furbolg köyü {area:2255}'un kuzeydoğusundaki vadiyi doldurur. Önce Shaman'ları öldür; iyileştirirler. {quest:5121} (59, elit) ve Xandivious (62) en arkadaki mağarada: oraya girme.",

	-- Step 36: Berserk Owlbeasts
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["Berserk Owlbeasts"] = "Berserk Owlbeast'ler",
	-- {area:2241} Frostsaber Rock · {area:2255} Everlook · {item:12558} Blue-feathered Necklace · {quest:4882} Guarding Secrets
	-- plural, as words: Berserk Owlbeasts = {npc:7454} Berserk Owlbeast
	["The Berserk Owlbeasts (58-59) roam the slopes of {area:2241}, north of {area:2255} and west of the furbolg valley. Now and then an owlbeast drops a {item:12558}: use it to start {quest:4882}."] = "Berserk Owlbeast'ler (58-59) {area:2255}'un kuzeyinde, furbolg vadisinin batısında, {area:2241}'un yamaçlarında dolaşır. Owlbeast'ler arada bir {item:12558} düşürür: {quest:4882} görevini başlatmak için onu kullan.",

	-- Step 37: Donova Snowden
	-- {area:2246} Frostfire Hot Springs
	["Ride back west along the road to {area:2246}."] = "Yoldan batıya, {area:2246}'e geri dön.",

	-- Step 38: High Chief Winterfall
	-- {npc:9298} Donova Snowden · {quest:5121} High Chief Winterfall · {area:2244} Winterfall Village · {area:2255} Everlook · {npc:10920} Kelek Skykeeper · {area:2479} Emerald Sanctuary
	["A group choice: {npc:9298} sends you after {quest:5121} (59, elite, with his guards) in the cave at the back of {area:2244}, back east past {area:2255}; Xandivious (62) shares the cave: leave him. The High Chief carries a log for {npc:9298}, and her next errand goes to {npc:10920} at the {area:2479}, this guide's last stop."] = "Grupla yapılır, isteğe bağlı: {npc:9298} seni, muhafızlarıyla birlikte duran {quest:5121} (59, elit) için geri doğuya, {area:2255}'u geçip {area:2244}'in en arkasındaki mağaraya gönderir; Xandivious (62) de aynı mağarada: ona dokunma. High Chief, {npc:9298} için bir günlük taşır; Donova'nın sonraki görevi de bu rehberin son durağı olan {area:2479}'deki {npc:10920}'a gider.",
	-- {quest:5121} High Chief Winterfall
	["{quest:5121}, in the cave"] = "{quest:5121}, mağarada",
	["the log he carries"] = "taşıdığı günlük",
	-- {npc:9298} Donova Snowden
	["{npc:9298}, back west at the hot springs"] = "{npc:9298}, batıda, sıcak su kaynaklarında",
	-- {npc:10920} Kelek Skykeeper · {area:2479} Emerald Sanctuary
	["for {npc:10920} at the {area:2479}"] = "{area:2479}'deki {npc:10920} için",

	-- Step 39: Salfa
	-- {zone:1452} Winterspring
	["North of Donova, at the tunnel's {zone:1452} exit."] = "Donova'nın kuzeyinde, tünelin {zone:1452} çıkışında.",

	-- Step 40: Beads for Salfa
	-- {npc:11556} Salfa · {quest:8464} Winterfall Activity
	["{npc:11556} takes the beads only once {quest:8464} is handed in: any Winterfall furbolg can carry them, and the camps just south of {npc:11556} are the closest."] = "{npc:11556} boncukları ancak {quest:8464} görevi teslim edildikten sonra alır: herhangi bir Winterfall furbolg'u onları taşıyabilir, en yakın kamplar da {npc:11556}'nın hemen güneyindekilerdir.",
	["Frostfire Winterfall camp"] = "Frostfire Winterfall kampı",

	-- Step 42: Trull Failbane
	-- {zone:1448} Felwood · {area:1997} Bloodvenom Post
	["Back through the Timbermaw tunnel and south down the {zone:1448} road to {area:1997}."] = "Timbermaw tünelinden geri geç ve {zone:1448} yolundan güneye, {area:1997}'a in.",

	-- Step 43: Trull Failbane
	-- {quest:4882} Guarding Secrets · {item:12558} Blue-feathered Necklace
	["{quest:4882}, from the {item:12558}"] = "{quest:4882}, {item:12558}'ten",
	-- {quest:4882} Guarding Secrets · {npc:5770} Nara Wildmane · {zone:1456} Thunder Bluff
	["{quest:4882} goes on to {npc:5770} in {zone:1456}, off this route: leave it."] = "{quest:4882} görevi bu rotanın dışında, {zone:1456}'taki {npc:5770}'e devam eder: bırak.",

	-- Step 44: Jessir Moonbow
	-- {area:2479} Emerald Sanctuary · {npc:11019} Jessir Moonbow
	["South along the road to the {area:2479}: {npc:11019}, at its east side, takes Trey Lightforge's remains."] = "Yoldan güneye, {area:2479}'ye git: doğu yakasındaki {npc:11019}, Trey Lightforge'un kalıntılarını alır.",

	-- Step 45: Kelek Skykeeper
	-- {npc:10920} Kelek Skykeeper · {area:2479} Emerald Sanctuary
	["{npc:10920}, at the {area:2479}, takes the High Chief's words."] = "{area:2479}'deki {npc:10920}, High Chief'in sözlerini alır.",

	-- Step 46: Eridan Bluewind
	-- {area:2479} Emerald Sanctuary
	["South along the road to the {area:2479}."] = "Yoldan güneye, {area:2479}'ye git.",
	-- {npc:9116} Eridan Bluewind · {zone:1446} Tanaris
	["{npc:9116}'s Aquementas leads on to {zone:1446} and Un'Goro: leave it."] = "{npc:9116}'in Aquementas görevi {zone:1446} ve Un'Goro'ya devam eder: bırak.",

	-- Step 47: Class trainer
	-- {zone:1454} Orgrimmar · {area:1997} Bloodvenom Post · {area:431} Splintertree Post
	["In {zone:1454}: fly from {area:1997} or {area:431}"] = "",
	-- {zone:1456} Thunder Bluff
	["In {zone:1456}"] = "{zone:1456}'ta",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["In {zone:1454}: fly from {area:431}"] = "{zone:1454}'da: {area:431}'tan uç",
	-- ["Level 59.7"] = "Seviye 59.7",
	-- ["Ride east along the road to {area:2255}: {npc:11755} sends you to {npc:10307}, who stands in the town, on the way to {area:2249}."] = "Yoldan doğuya, {area:2255}'a git: {npc:11755} seni, {area:2249}'a giden yol üzerinde kasabada duran {npc:10307}'ye gönderir.",
	-- ["Ride north up the {zone:1448} road to {area:1767}; the {quest:5086} ooze between the trees, and most of them drop a droplet. The Irontree Wanderers and Stompers (52-53) there carry {npc:9116}'s {item:11173}, the Angerclaw bears and Felpaw wolves his {item:11172}.\nCareful: Ancient Irontree Walkers, level 59 elites, walk among the {quest:5086}, and {npc:14524} (63, elite) roams the woods: work the Horrors at the north tip of {area:1767}, one at a time."] = "{zone:1448} yolundan kuzeye, {area:1767}'a git; {quest:5086} ağaçların arasında süzülür ve çoğu bir damla düşürür. Oradaki Irontree Wanderer'lar ve Stomper'lar (52-53) {npc:9116} için {item:11173} taşır, Angerclaw ayıları ve Felpaw kurtları da onun {item:11172} eşyasını.\nDikkat: 59. seviye elit Ancient Irontree Walker'lar {quest:5086} arasında yürür, {npc:14524} (63, elit) de ormanda dolaşır: Horror'ları {area:1767}'un kuzey ucunda, tek tek avla.",
	-- ["The Deadwood totem from {area:1762}, if you are Neutral with the Timbermaw now (the {area:1769} reputation guide gets you there): {npc:11558} waits at the tunnel mouth of {area:1769}."] = "{area:1762}'den Deadwood totemi, artık Timbermaw ile Neutral isen ({area:1769} itibar rehberi seni oraya getirir): {npc:11558}, {area:1769}'un tünel ağzında bekler.",
	-- ["Top up here to about level 59.7 before the last hand-ins: Umi, Vizzie, Mau'ari, {area:2244}, {npc:9298}, {npc:11556}, {npc:10306} and {npc:9116} take you the rest of the way to 60. The Rabid Shardtooths (59) of {area:2249}, just north of the strange source, give far more experience than the furbolgs by {area:1769}. Or, with a group, run the {area:2057} dungeon or the {area:2279} dungeon instead."] = "Son teslimlerden önce burada seviyeni yaklaşık 59.7'ye çıkar: Umi, Vizzie, Mau'ari, {area:2244}, {npc:9298}, {npc:11556}, {npc:10306} ve {npc:9116} seni 60'a kadar götürür. {area:2249}'daki, garip kaynağın hemen kuzeyindeki Rabid Shardtooth'lar (59), {area:1769} yakınındaki furbolg'lardan çok daha fazla XP verir. Ya da grupla bunun yerine {area:2057} veya {area:2279} zindanını yap.",
	-- ["grind on {npc:7446}"] = "{npc:7446} keserek XP topla",
}
