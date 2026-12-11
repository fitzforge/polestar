-- Turkish (trTR): the guide forever/horde/50-60/03-winterspring (forever/horde/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1452} Winterspring · {zone:1448} Felwood · {zone:1444} Feralas · {zone:1456} Thunder Bluff
	["{zone:1452} and {zone:1448}, then {zone:1444} and {zone:1456}."] = "{zone:1452} ve {zone:1448}, ardından {zone:1444} ve {zone:1456}.",

	-- Step 1: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "{zone:1452}'e giriş",

	-- Step 2: Salfa
	-- {npc:11556} Salfa · {zone:1452} Winterspring · {area:1769} Timbermaw Hold
	["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}, {area:1769}'un tünelinin {zone:1452} çıkışında, tam çıktığın yerde duruyor.",

	-- Step 3: Donova Snowden
	-- {npc:9298} Donova Snowden · {area:2246} Frostfire Hot Springs
	["Ride south from the tunnel: {npc:9298} camps among the steaming pools of {area:2246}, in the west of the valley."] = "Tünelden güneye git: {npc:9298}, vadinin batısında, {area:2246}'in buharı tüten havuzlarının arasında kamp kurmuş.",
	-- {quest:3909} The Videre Elixir · {npc:7775} Gregan Brewspewer · {zone:1444} Feralas
	["{quest:3909}: {npc:7775} in {zone:1444} at the end of this guide"] = "",
	-- {quest:980} The New Springs
	["{quest:980}, from Krakle in Un'Goro"] = "{quest:980}, Un'Goro'daki Krakle'dan",
	-- {npc:9298} Donova Snowden · {area:2256} Darkwhisper Gorge · {zone:1452} Winterspring
	["{npc:9298}'s next errand, Strange Sources, is at the mouth of {area:2256} among level 59-60 elites: it waits for the last guide's {zone:1452} loop."] = "",

	-- Step 4: Winterspring
	-- {area:2251} Lake Kel'Theril · {area:2255} Everlook · {npc:9298} Donova Snowden
	["Ride east along the road past {area:2251} to {area:2255} first: its yeti and chimaera errands bring you about a quarter of a level, which the Frostfire furbolg camps want; {npc:9298}'s camps come on the ride back west."] = "Önce yol boyunca doğuya, {area:2251}'i geçip {area:2255}'a git: oradaki yeti ve chimaera işleri sana yaklaşık çeyrek seviye kazandırır, Frostfire furbolg kampları için de bu gerekli; {npc:9298}'ın kampları batıya dönüşte gelir.",

	-- Step 5: Everlook
	-- {area:2255} Everlook
	["{area:2255} is the goblin town on the east side of the valley, past the owlbeast hills."] = "{area:2255}, vadinin doğu tarafında, owlbeast tepelerinin ötesindeki goblin kasabası.",
	["Gregor's quests lead to other zones: keep them."] = "Gregor'un görevleri başka bölgelere götürür: elinde tut.",
	-- {npc:10431} Gregor Greystone
	["{npc:10431}, inside"] = "İçeride {npc:10431}",

	-- Step 6: Ice Thistle yetis
	["Ice Thistle yetis"] = "Ice Thistle yetileri",
	-- {area:2251} Lake Kel'Theril · {area:2255} Everlook
	-- plural, as words: Rogue Ice Thistles = {npc:7457} Rogue Ice Thistle · Ice Thistle Yetis = {npc:7458} Ice Thistle Yeti
	["Ride west toward {area:2251}: the Rogue Ice Thistles (53-55) in the hills west of the lake and the Ice Thistle Yetis (55-56) west of {area:2255} drop fur cleanly, avoiding the level 56-58 Matriarchs and Patriarchs east of town."] = "",

	-- Step 7: Chillwind chimaeras
	["Chillwind chimaeras"] = "Chillwind chimaera'ları",
	-- {area:2251} Lake Kel'Theril · {area:2245} Mazthoril
	-- plural, as words: Fledgling Chillwinds = {npc:7447} Fledgling Chillwind · Chillwind Chimaeras = {npc:7448} Chillwind Chimaera
	["The Fledgling Chillwinds (53-55) roam the hills right beside {area:2251} and carry the horns safely without pulling the level 55-57 Chillwind Chimaeras further east. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "",

	-- Step 8: Everlook
	-- {zone:1423} Eastern Plaguelands · {area:2255} Everlook
	-- plural, as words: Pristine Yeti Horns = {item:12367} Pristine Yeti Horn
	["Umi: keep it, the Pristine Yeti Horns come on the {zone:1423} guide's {area:2255} stop at about 56"] = "Umi: elinde tut, Pristine Yeti Horn'lar yaklaşık 56. seviyede {zone:1423} rehberinin {area:2255} durağında gelir",
	["The Matriarchs and Patriarchs that carry Umi's horns are 56-58: leave them for that later stop."] = "Umi'nin boynuzlarını taşıyan Matriarch ve Patriarch'lar 56-58: onları o sonraki durağa bırak.",

	-- Step 9: Raging Owlbeasts
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast
	["Raging Owlbeasts"] = "Raging Owlbeasts",
	-- {area:2251} Lake Kel'Theril · {area:2255} Everlook · {area:2246} Frostfire Hot Springs
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast
	["Ride back west: Raging Owlbeasts roam the hills north of {area:2251}, by the road between {area:2255} and {area:2246}. Careful: the biggest are level 56: pull them one at a time."] = "Batıya geri dön: Raging Owlbeast'ler {area:2251}'in kuzeyindeki tepelerde, {area:2255} ile {area:2246} arasındaki yolun kenarında dolaşır. Dikkat: en büyükleri 56. seviye: onları birer birer çek.",

	-- Step 10: Frostfire Hot Springs: kill these as you meet them
	-- {area:2246} Frostfire Hot Springs
	["{area:2246}: kill these as you meet them"] = "{area:2246}: bunları karşına çıktıkça öldür",
	-- {item:14047} Runecloth
	-- plural, as words: Ragged Owlbeasts = {npc:7450} Ragged Owlbeast
	["Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every {item:14047} you loot for Meilosh.\nCareful: the Den Watchers are 55-56: pull the 55s, one at a time, and keep clear of the camps' totems."] = "Pathfinder'lar, Den Watcher'lar ve Totemic'ler sıcak su kaynaklarının çevresindeki furbolg kamplarını paylaşır; aralarındaki yamaçlarda Ragged Owlbeast'ler dolaşır. Önce Totemic'leri öldür. Topladığın her {item:14047}'u Meilosh için sakla.\nDikkat: Den Watcher'lar 55-56: 55'leri birer birer çek ve kampların totemlerinden uzak dur.",
	-- {item:12771} Empty Firewater Flask
	["{item:12771}: about one Winterfall furbolg in ten carries one; keep killing them until it drops"] = "{item:12771}: yaklaşık her on Winterfall furbolg'undan biri taşır; düşene kadar öldürmeye devam et",
	-- {quest:8471} Winterfall Ritual Totem
	["{quest:8471}, a rare drop from the Winterfall furbolgs"] = "{quest:8471}, Winterfall furbolg'larından nadiren düşer",

	-- Step 11: Donova Snowden
	-- {quest:5084} Falling to Corruption · {object:176091} Deadwood Cauldron · {zone:1448} Felwood
	["{quest:5084} is turned in at the {object:176091} in {zone:1448}, on a later trip."] = "{quest:5084} görevi daha sonraki bir yolculukta {zone:1448} bölgesindeki {object:176091}'da teslim edilir.",

	-- Step 12: Fly to Splintertree Post
	-- {area:431} Splintertree Post
	["Fly to {area:431}"] = "{area:431}'a uç",
	-- {zone:1448} Felwood · {area:2255} Everlook · {area:431} Splintertree Post · {area:1237} Valormok
	["{zone:1448}'s southern hand-ins are next: ride back east to {area:2255}'s flight master, fly to {area:431} (by way of {area:1237}) and ride north into {zone:1448}, so the forest is ridden once, south to north."] = "Sırada {zone:1448} bölgesinin güneyindeki teslimler var: doğuya, {area:2255}'un uçuş ustasına dön, {area:431}'a uç ({area:1237} üzerinden) ve kuzeye, {zone:1448} bölgesine git; böylece orman bir kez, güneyden kuzeye geçilir.",
	-- {area:2255} Everlook
	["{area:2255} flight master"] = "{area:2255} uçuş ustası",

	-- Step 13: Overlord Ror
	-- {zone:1448} Felwood · {area:1761} Deadwood Village
	["Ride north-west along the road into {zone:1448}. Ror stands at the far south end of {area:1761}, just inside the border."] = "Yol boyunca kuzeybatıya, {zone:1448} bölgesine git. Ror, sınırın hemen içinde, {area:1761} köyünün en güney ucunda duruyor.",

	-- Step 14: Taronn Redfeather
	["North to the druids' camp."] = "Kuzeye, Druid'lerin kampına git.",

	-- Step 16: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	["{npc:9529}, on the west side of the Sanctuary"] = "Sanctuary'nin batı tarafında {npc:9529}",
	-- {npc:9529} Maybess Riverbreeze · {item:11511} Cenarion Beacon · {area:1770} Shadow Hold
	["{npc:9529}: take a {item:11511} for Salve via Hunting in {area:1770} later"] = "",

	-- Step 18: Emerald Sanctuary
	-- {quest:5158} Seeking Spiritual Aid · {npc:5901} Islen Waterseer · {area:392} Ratchet
	["Keep {quest:5158}: {npc:5901} is by {area:392}, on the next guide."] = "{quest:5158} görevini elinde tut: {npc:5901} bir sonraki rehberde, {area:392} yakınında.",

	-- Step 19: The Jadefire moonwell
	["The Jadefire moonwell"] = "Jadefire ay kuyusu",
	-- {area:1763} Jaedenar · {npc:9996} Winna Hazzard
	["Ride north-west past {area:1763} to the corrupted moonwell of the Jadefire satyrs and fill {npc:9996}'s flasket there."] = "Kuzeybatıya, {area:1763}'ı geçip Jadefire satyr'larının bozulmuş ay kuyusuna git ve {npc:9996}'ın şişesini orada doldur.",

	-- Step 20: Bloodvenom Post
	-- {area:1997} Bloodvenom Post
	["North up the road to {area:1997}."] = "Yol boyunca kuzeye, {area:1997}'a git.",
	-- {npc:9996} Winna Hazzard · {quest:86612} Stag Lord's Bauble
	["{npc:9996}: the {quest:86612}"] = "{npc:9996}: {quest:86612}",
	-- {npc:10306} Trull Failbane · {zone:1452} Winterspring · {zone:1423} Eastern Plaguelands
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["{npc:10306}'s Moontouched Owlbeasts are 57-58, in {zone:1452}: keep it for the {zone:1423} guide's {zone:1452} stop."] = "{npc:10306}'in istediği Moontouched Owlbeast'ler 57-58, {zone:1452} bölgesinde: görevi {zone:1423} rehberinin {zone:1452} durağı için elinde tut.",

	-- Step 21: Winna Hazzard's kitten
	-- {npc:9996} Winna Hazzard
	["{npc:9996}'s kitten"] = "{npc:9996}'ın yavru kedisi",
	-- {item:12565} Winna's Kitten Carrier · {npc:10042} Corrupted Saber · {npc:9996} Winna Hazzard
	["Take the kitten back to the Jadefire moonwell and release it there with {item:12565}; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "Yavru kediyi Jadefire ay kuyusuna geri götür ve orada {item:12565} ile serbest bırak; bir {npc:10042}'a dönüşünce onu {npc:9996}'a geri getir ve teslim etmek için ona tıkla.",
	-- {item:12565} Winna's Kitten Carrier
	["{item:12565}, at the Jadefire moonwell"] = "{item:12565}, Jadefire ay kuyusunda",
	-- {npc:10042} Corrupted Saber · {npc:9996} Winna Hazzard · {area:1997} Bloodvenom Post
	["Bring the {npc:10042} to {npc:9996} at {area:1997} and click on it to hand it over."] = "{npc:10042}'ı {area:1997}'taki {npc:9996}'a getir ve teslim etmek için ona tıkla.",

	-- Step 23: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",
	-- {area:1997} Bloodvenom Post · {area:392} Ratchet · {npc:8496} Liv Rizzlefix · {npc:5901} Islen Waterseer · {area:1099} Camp Mojache · {npc:7776} Talo Thornhoof · {npc:7775} Gregan Brewspewer
	["Fly from {area:1997} to {area:392} for {npc:8496} and {npc:5901}, then south-west to {area:1099} for {npc:7776} and {npc:7775}."] = "",
	-- {area:1997} Bloodvenom Post
	["{area:1997} flight master"] = "{area:1997} uçuş ustası",

	-- Step 24: Liv Rizzlefix
	-- {area:392} Ratchet · {object:149036} Marvon's Chest
	["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "Liv'in atölyesi {area:392} rıhtımının kuzey ucunda; {object:149036} içeride duruyor.",
	["Inside"] = "İçeride",

	-- Step 25: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} camps on the shore just south of {area:392}, at the water's edge."] = "{npc:5901}, {area:392}'in hemen güneyindeki kıyıda, su kenarında kamp kurmuş.",
	-- {area:2479} Emerald Sanctuary · {zone:1448} Felwood
	["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "Cleansed Water, {zone:1448} bölgesindeki {area:2479}'ye gider: sonrası için elinde tut.",

	-- Step 26: Fly to Camp Mojache
	-- {area:1099} Camp Mojache
	["Fly to {area:1099}"] = "{area:1099} kampına uç",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

	-- Step 28: Evoroot
	-- {item:11242} Evoroot · {npc:7775} Gregan Brewspewer · {area:1114} Ruins of Ravenwind · {npc:9467} Miblon Snarltooth
	["The {item:11242} grows inside a ruined building north of {npc:7775}'s camp, east of the harpies' {area:1114}: climb in through the broken part of its wall.\nOr the front door: {npc:9467} guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall."] = "{item:11242}, {npc:7775}'ın kampının kuzeyinde, harpy'lerin {area:1114} harabelerinin doğusundaki yıkık bir binanın içinde yetişir: duvarının kırık kısmından içeri tırman.\nYa da ön kapıdan: kapıyı {npc:9467} korur, ama Gregan'ın sattığı Bait'i onun yanında kullanırsan oradan uzaklaşır. Kayıtlarımızdaki oyuncuların yarısı bu yoldan, yarısı duvardan girdi.",

	-- Step 29: The Videre Elixir
	-- {npc:7775} Gregan Brewspewer · {area:976} Gadgetzan
	["Back south to {npc:7775}. Keep the elixir and don't drink it yet: it kills you, and that is how you meet Gaeriyan by {area:976} later."] = "Güneye, {npc:7775}'a dön. İksiri sakla ve henüz içme: seni öldürür, Gaeriyan'la da daha sonra {area:976} yakınında böyle tanışırsın.",
	-- {item:11243} Videre Elixir · {npc:7775} Gregan Brewspewer
	["{item:11243}, {npc:7775}'s reward"] = "{item:11243}, {npc:7775}'ın ödülü",

	-- Step 31: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "{area:2408} uçuş ustası",

	-- Step 32: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {npc:14728} Rumstag Proudstrider · {area:1641} Hunter Rise
	["{npc:10881} and {npc:14728} stand on the central rise, not on {area:1641}. Each of Rumstag's donations takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{npc:10881} ve {npc:14728}, {area:1641}'da değil, ortadaki yükseltide duruyor. Rumstag'in her bağışı çantandan altmış Wool, Silk ya da Mageweave alır: üzerinde olanları teslim et, gerisini atla.",

	-- Step 33: Ghede
	-- {npc:9076} Ghede · {area:1639} Elder Rise
	["{npc:9076} stands on {area:1639}."] = "{npc:9076} {area:1639}'da duruyor.",

	-- Step 34: Elder Rise
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{area:1639}'da {npc:3033}; {npc:246344}",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} waits in {zone:1450}: keep it for later."] = "{quest:1123} {zone:1450} bölgesinde bekliyor: sonrası için elinde tut.",

	-- Step 35: Bashana Runetotem
	-- {npc:9087} Bashana Runetotem · {item:11103} Seed Voucher · {quest:3782} Morrowgrain Research · {item:11020} Evergreen Pouch · {item:11040} Morrowgrain · {quest:3761} Un'Goro Soil
	["{npc:9087} takes the {item:11103} for packets of Tharlendris Seeds. {quest:3782} gives the {item:11020}, which grows a random herb, sometimes {item:11040}, from a seed packet and two {quest:3761} once every ten minutes. She wants ten, so the quest is optional: worth it with spare {quest:3761}, growing it over the next guides."] = "{npc:9087}, {item:11103} karşılığında Tharlendris Seeds paketleri verir. {quest:3782} görevi sana {item:11020} verir; bu kese on dakikada bir, bir tohum paketi ve iki {quest:3761} ile rastgele bir bitki, bazen de {item:11040} yetiştirir. Senden on tane istiyor, bu yüzden görev isteğe bağlı: elinde fazladan {quest:3761} varsa, sonraki rehberler boyunca yetiştirmeye değer.",

	-- Step 37: Magatha Grimtotem
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise
	["{npc:4046} stands on {area:1639}."] = "{npc:4046} {area:1639}'da duruyor.",
	-- {npc:4046} Magatha Grimtotem · {zone:1447} Azshara
	["Delivery to {npc:4046}, from Jediga in {zone:1447}"] = "{zone:1447} bölgesindeki Jediga'dan {npc:4046}'a teslimat",
	-- {npc:4046} Magatha Grimtotem · {zone:1447} Azshara
	["{npc:4046}'s payment goes back to Jediga in {zone:1447}, which the route doesn't pass again: leave it."] = "{npc:4046}'ın ödemesi, rotanın bir daha uğramadığı {zone:1447} bölgesindeki Jediga'ya gider: bunu bırak.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["The chimaeras roam the snowfields south and west of {area:2255}. Careful: Chillwind Chimaeras are 55-57: take only the 55s, and the Fledgling Chillwinds (53-55) by {area:2251}, which carry the horns too. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "Chimaera'lar {area:2255}'un güneyindeki ve batısındaki kar alanlarında dolaşır. Dikkat: Chillwind Chimaera'lar 55-57: sadece 55'leri ve {area:2251} yanındaki Fledgling Chillwind'leri (53-55) kes; onlar da boynuz taşır. {area:2245} mağarasından uzak dur: oradaki mavi ejderha soyu elit.",
	-- ["The yeti hills start just south-east of {area:2255}. Every yeti drops fur. Careful: the Ice Thistle Yetis are 55-56: take the 55s one at a time, and leave the Matriarchs and Patriarchs (56-58), whose horns come on a later visit."] = "Yeti tepeleri {area:2255}'un hemen güneydoğusunda başlar. Her yeti kürk düşürür. Dikkat: Ice Thistle Yeti'ler 55-56: 55'leri birer birer kes; boynuzları sonraki bir ziyarette alınacak olan Matriarch ve Patriarch'lara (56-58) dokunma.",
	-- ["{npc:9529}: a {item:11511}, for Salve via Hunting"] = "{npc:9529}: Salve via Hunting için bir {item:11511}",
	-- ["{quest:3909} comes from {npc:7775} in {zone:1444}, later in this guide. {npc:9298}'s next errand, Strange Sources, is at the mouth of {area:2256} among level 59-60 elites: it waits for the last guide's {zone:1452} loop."] = "{quest:3909}, bu rehberin ilerisinde {zone:1444} bölgesindeki {npc:7775}'dan gelir. {npc:9298}'ın sonraki işi Strange Sources, {area:2256} ağzında 59-60. seviye elitlerin arasında: son rehberin {zone:1452} turunu bekliyor.",
}
