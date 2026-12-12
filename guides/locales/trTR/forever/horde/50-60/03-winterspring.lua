-- Turkish (trTR): the guide forever/horde/50-60/03-winterspring (forever/horde/50-60/03-winterspring.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1452} Winterspring · {area:1762} Felpaw Village · {zone:1448} Felwood · {area:392} Ratchet · {zone:1444} Feralas · {zone:1456} Thunder Bluff
	["{zone:1452}'s owlbeasts and {area:1762}, {zone:1448} turn-ins, {area:392}, {zone:1444} and {zone:1456}."] = "",

	-- Step 1: Fly to Everlook
	-- {area:2255} Everlook
	["Fly to {area:2255}"] = "{area:2255}'a uç",

	-- Step 2: Raging Owlbeasts
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast
	["Raging Owlbeasts"] = "Raging Owlbeasts",
	-- {area:2255} Everlook · {area:2251} Lake Kel'Theril
	-- plural, as words: Raging Owlbeasts = {npc:7451} Raging Owlbeast
	["Ride west along the road from {area:2255}: Raging Owlbeasts roam the hills north of {area:2251}. Pull them one at a time along the western slope clear of denser packs."] = "",

	-- Step 3: Nafien
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood · {quest:8461} Deadwood of the North · {npc:15395} Nafien
	["Ride through {area:1769} to its {zone:1448} mouth: take {quest:8461} from {npc:15395} right outside the tunnel."] = "",

	-- Step 4: Felpaw Village: Deadwood furbolgs
	-- {area:1762} Felpaw Village
	["{area:1762}: Deadwood furbolgs"] = "",
	-- {area:1762} Felpaw Village · {quest:8470} Deadwood Ritual Totem
	-- plural, as words: Deadwood Gardeners = {npc:7154} Deadwood Gardener
	["Work the Deadwood Gardeners, Warriors and Pathfinders along the western edge of {area:1762} (60.9,8.4 to 61.2,7.8), clear of denser packs. If a {quest:8470} drops, right-click it; don't stay to farm one."] = "",
	-- {quest:8470} Deadwood Ritual Totem
	["{quest:8470}, a rare drop from the Deadwood furbolgs"] = "{quest:8470}, Deadwood furbolg'larından nadiren düşer",

	-- Step 6: Kernda
	-- {npc:11558} Kernda
	["{npc:11558} walks around here: look inside the circle on the map"] = "{npc:11558} burada dolaşır: haritadaki çemberin içine bak",

	-- Step 7: Salfa
	-- {zone:1452} Winterspring · {zone:1448} Felwood
	["Step out the {zone:1452} mouth of the tunnel to hand Salfa Nafien's message before riding back through the tunnel down {zone:1448}."] = "",

	-- Step 8: Bloodvenom Post
	-- {area:1769} Timbermaw Hold · {zone:1448} Felwood · {area:1997} Bloodvenom Post
	["Ride back through {area:1769} and south down the {zone:1448} road to {area:1997}."] = "",
	-- {npc:10306} Trull Failbane · {zone:1452} Winterspring · {zone:1423} Eastern Plaguelands
	-- plural, as words: Moontouched Owlbeasts = {npc:7453} Moontouched Owlbeast
	["{npc:10306}'s Moontouched Owlbeasts are 57-58, in {zone:1452}: keep it for the {zone:1423} guide's {zone:1452} stop."] = "{npc:10306}'in istediği Moontouched Owlbeast'ler 57-58, {zone:1452} bölgesinde: görevi {zone:1423} rehberinin {zone:1452} durağı için elinde tut.",

	-- Step 9: Emerald Sanctuary: Shatter Scar
	-- {area:2479} Emerald Sanctuary
	["{area:2479}: Shatter Scar"] = "",
	-- {area:2479} Emerald Sanctuary · {area:1766} Shatter Scar Vale · {quest:4102} Cleansing Felwood
	["Ride south to the {area:2479} to hand in {area:1766}, Corrupted Waters, {quest:4102} and Putrescent Organs."] = "",

	-- Step 10: Emerald Sanctuary: Greta Mosshoof
	-- {npc:10922} Greta Mosshoof · {quest:5158} Seeking Spiritual Aid · {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:10922}: {quest:5158}, for {npc:5901} by {area:392}"] = "",

	-- Step 11: Emerald Sanctuary: Seeking Spiritual Aid
	-- {npc:10922} Greta Mosshoof
	["{npc:10922}: catch-up if 5157 was handed in earlier"] = "",

	-- Step 12: Emerald Sanctuary: Maybess Riverbreeze
	-- {npc:9529} Maybess Riverbreeze
	["{npc:9529}, on the west side of the Sanctuary"] = "Sanctuary'nin batı tarafında {npc:9529}",
	-- {npc:9529} Maybess Riverbreeze · {item:11511} Cenarion Beacon · {area:1770} Shadow Hold
	-- plural, as words: Corrupted Soul Shards = {item:11515} Corrupted Soul Shard
	["{npc:9529}: take a {item:11511} if you want Corrupted Soul Shards in {area:1770} later"] = "",

	-- Step 14: Overlord Ror
	-- {area:1761} Deadwood Village · {npc:9464} Overlord Ror · {npc:9620} Dreka'Sur · {area:1997} Bloodvenom Post
	["Ride just south of the Sanctuary to the far south end of {area:1761} for {npc:9464}; {npc:9620} takes his tusks at {area:1997} on 50-60/05."] = "",

	-- Step 15: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",
	-- {zone:1448} Felwood · {area:431} Splintertree Post · {area:392} Ratchet · {npc:8496} Liv Rizzlefix · {npc:5901} Islen Waterseer
	["Ride south out of {zone:1448} to {area:431} and fly south to {area:392} for {npc:8496} and {npc:5901}."] = "",
	-- {area:431} Splintertree Post
	["{area:431} flight master"] = "",

	-- Step 16: Liv Rizzlefix
	-- {area:392} Ratchet · {object:149036} Marvon's Chest
	["Liv's workshop is at the north end of {area:392}'s docks; {object:149036} stands inside it."] = "Liv'in atölyesi {area:392} rıhtımının kuzey ucunda; {object:149036} içeride duruyor.",
	["Inside"] = "İçeride",

	-- Step 17: Islen Waterseer
	-- {npc:5901} Islen Waterseer · {area:392} Ratchet
	["{npc:5901} camps on the shore just south of {area:392}, at the water's edge."] = "{npc:5901}, {area:392}'in hemen güneyindeki kıyıda, su kenarında kamp kurmuş.",
	-- {area:2479} Emerald Sanctuary · {zone:1448} Felwood
	["Cleansed Water goes to the {area:2479} in {zone:1448}: keep it for later."] = "Cleansed Water, {zone:1448} bölgesindeki {area:2479}'ye gider: sonrası için elinde tut.",

	-- Step 18: Fly to Camp Mojache
	-- {area:1099} Camp Mojache
	["Fly to {area:1099}"] = "{area:1099} kampına uç",
	-- {area:392} Ratchet
	["{area:392} flight master"] = "{area:392} uçuş ustası",

	-- Step 20: Evoroot
	-- {item:11242} Evoroot · {npc:7775} Gregan Brewspewer · {area:1114} Ruins of Ravenwind · {npc:9467} Miblon Snarltooth
	["The {item:11242} grows inside a ruined building north of {npc:7775}'s camp, east of the harpies' {area:1114}: climb in through the broken part of its wall.\nOr the front door: {npc:9467} guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall."] = "{item:11242}, {npc:7775}'ın kampının kuzeyinde, harpy'lerin {area:1114} harabelerinin doğusundaki yıkık bir binanın içinde yetişir: duvarının kırık kısmından içeri tırman.\nYa da ön kapıdan: kapıyı {npc:9467} korur, ama Gregan'ın sattığı Bait'i onun yanında kullanırsan oradan uzaklaşır. Kayıtlarımızdaki oyuncuların yarısı bu yoldan, yarısı duvardan girdi.",

	-- Step 21: The Videre Elixir
	-- {npc:7775} Gregan Brewspewer · {area:976} Gadgetzan
	["Back south to {npc:7775}. Keep the elixir and don't drink it yet: it kills you, and that is how you meet Gaeriyan by {area:976} later."] = "Güneye, {npc:7775}'a dön. İksiri sakla ve henüz içme: seni öldürür, Gaeriyan'la da daha sonra {area:976} yakınında böyle tanışırsın.",
	-- {item:11243} Videre Elixir · {npc:7775} Gregan Brewspewer
	["{item:11243}, {npc:7775}'s reward"] = "{item:11243}, {npc:7775}'ın ödülü",

	-- Step 23: Fly to Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Fly to {area:1638}"] = "{area:1638}'a uç",
	-- {area:2408} Shadowprey Village
	["{area:2408} flight master"] = "{area:2408} uçuş ustası",

	-- Step 25: Bluff Runner Windstrider
	-- {npc:10881} Bluff Runner Windstrider · {npc:14728} Rumstag Proudstrider · {area:1641} Hunter Rise
	["{npc:10881} and {npc:14728} stand on the central rise, not on {area:1641}. Each of Rumstag's donations takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest."] = "{npc:10881} ve {npc:14728}, {area:1641}'da değil, ortadaki yükseltide duruyor. Rumstag'in her bağışı çantandan altmış Wool, Silk ya da Mageweave alır: üzerinde olanları teslim et, gerisini atla.",

	-- Step 26: Ghede
	-- {npc:9076} Ghede · {area:1639} Elder Rise
	["{npc:9076} stands on {area:1639}."] = "{npc:9076} {area:1639}'da duruyor.",

	-- Step 27: Elder Rise
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {npc:246344} Alodan the Hopeful
	["{npc:3033} on {area:1639}; {npc:246344}"] = "{area:1639}'da {npc:3033}; {npc:246344}",
	-- {quest:1123} Rabine Saturna · {zone:1450} Moonglade
	["{quest:1123} waits in {zone:1450}: keep it for later."] = "{quest:1123} {zone:1450} bölgesinde bekliyor: sonrası için elinde tut.",

	-- Step 28: Nara Wildmane
	-- {npc:5770} Nara Wildmane · {area:1639} Elder Rise
	["{npc:5770} stands on {area:1639} beside Hamuul."] = "",

	-- Step 29: Bashana Runetotem
	-- {npc:9087} Bashana Runetotem · {item:11103} Seed Voucher · {quest:3782} Morrowgrain Research · {item:11020} Evergreen Pouch · {item:11040} Morrowgrain · {quest:3761} Un'Goro Soil
	["{npc:9087} takes the {item:11103} for packets of Tharlendris Seeds. {quest:3782} gives the {item:11020}, which grows a random herb, sometimes {item:11040}, from a seed packet and two {quest:3761} once every ten minutes. Growing ten takes time, so the quest is optional."] = "",

	-- Step 31: Magatha Grimtotem
	-- {npc:4046} Magatha Grimtotem · {area:1639} Elder Rise · {zone:1447} Azshara · {area:1237} Valormok
	["{npc:4046} stands on {area:1639}: take her payment back to Jediga in {zone:1447} (handed in on 50-60/05's {area:1237} stop)."] = "",
	-- {npc:4046} Magatha Grimtotem · {zone:1447} Azshara
	["Delivery to {npc:4046}, from Jediga in {zone:1447}"] = "{zone:1447} bölgesindeki Jediga'dan {npc:4046}'a teslimat",

	-- Step 32: Magatha Grimtotem: Payment
	-- {npc:4046} Magatha Grimtotem
	["{npc:4046}: Payment"] = "",
	-- {quest:3562} Magatha's Payment to Jediga
	["{quest:3562}, if 3518 was handed in earlier"] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Bring the {npc:10042} to {npc:9996} at {area:1997} and click on it to hand it over."] = "{npc:10042}'ı {area:1997}'taki {npc:9996}'a getir ve teslim etmek için ona tıkla.",
	-- ["Chillwind chimaeras"] = "Chillwind chimaera'ları",
	-- ["Fly to {area:431}"] = "{area:431}'a uç",
	-- ["Gregor's quests lead to other zones: keep them."] = "Gregor'un görevleri başka bölgelere götürür: elinde tut.",
	-- ["Ice Thistle yetis"] = "Ice Thistle yetileri",
	-- ["Into {zone:1452}"] = "{zone:1452}'e giriş",
	-- ["Keep {quest:5158}: {npc:5901} is by {area:392}, on the next guide."] = "{quest:5158} görevini elinde tut: {npc:5901} bir sonraki rehberde, {area:392} yakınında.",
	-- ["North to the druids' camp."] = "Kuzeye, Druid'lerin kampına git.",
	-- ["North up the road to {area:1997}."] = "Yol boyunca kuzeye, {area:1997}'a git.",
	-- ["Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every {item:14047} you loot for Meilosh.\nCareful: the Den Watchers are 55-56: pull the 55s, one at a time, and keep clear of the camps' totems."] = "Pathfinder'lar, Den Watcher'lar ve Totemic'ler sıcak su kaynaklarının çevresindeki furbolg kamplarını paylaşır; aralarındaki yamaçlarda Ragged Owlbeast'ler dolaşır. Önce Totemic'leri öldür. Topladığın her {item:14047}'u Meilosh için sakla.\nDikkat: Den Watcher'lar 55-56: 55'leri birer birer çek ve kampların totemlerinden uzak dur.",
	-- ["Ride back west: Raging Owlbeasts roam the hills north of {area:2251}, by the road between {area:2255} and {area:2246}. Careful: the biggest are level 56: pull them one at a time."] = "Batıya geri dön: Raging Owlbeast'ler {area:2251}'in kuzeyindeki tepelerde, {area:2255} ile {area:2246} arasındaki yolun kenarında dolaşır. Dikkat: en büyükleri 56. seviye: onları birer birer çek.",
	-- ["Ride east along the road past {area:2251} to {area:2255} first: its yeti and chimaera errands bring you about a quarter of a level, which the Frostfire furbolg camps want; {npc:9298}'s camps come on the ride back west."] = "Önce yol boyunca doğuya, {area:2251}'i geçip {area:2255}'a git: oradaki yeti ve chimaera işleri sana yaklaşık çeyrek seviye kazandırır, Frostfire furbolg kampları için de bu gerekli; {npc:9298}'ın kampları batıya dönüşte gelir.",
	-- ["Ride north-west along the road into {zone:1448}. Ror stands at the far south end of {area:1761}, just inside the border."] = "Yol boyunca kuzeybatıya, {zone:1448} bölgesine git. Ror, sınırın hemen içinde, {area:1761} köyünün en güney ucunda duruyor.",
	-- ["Ride north-west past {area:1763} to the corrupted moonwell of the Jadefire satyrs and fill {npc:9996}'s flasket there."] = "Kuzeybatıya, {area:1763}'ı geçip Jadefire satyr'larının bozulmuş ay kuyusuna git ve {npc:9996}'ın şişesini orada doldur.",
	-- ["Ride south from the tunnel: {npc:9298} camps among the steaming pools of {area:2246}, in the west of the valley."] = "Tünelden güneye git: {npc:9298}, vadinin batısında, {area:2246}'in buharı tüten havuzlarının arasında kamp kurmuş.",
	-- ["Take the kitten back to the Jadefire moonwell and release it there with {item:12565}; once it has turned into a {npc:10042}, bring it back to {npc:9996} and click on it to hand it over."] = "Yavru kediyi Jadefire ay kuyusuna geri götür ve orada {item:12565} ile serbest bırak; bir {npc:10042}'a dönüşünce onu {npc:9996}'a geri getir ve teslim etmek için ona tıkla.",
	-- ["The Jadefire moonwell"] = "Jadefire ay kuyusu",
	-- ["The Matriarchs and Patriarchs that carry Umi's horns are 56-58: leave them for that later stop."] = "Umi'nin boynuzlarını taşıyan Matriarch ve Patriarch'lar 56-58: onları o sonraki durağa bırak.",
	-- ["The chimaeras roam the snowfields south and west of {area:2255}. Careful: Chillwind Chimaeras are 55-57: take only the 55s, and the Fledgling Chillwinds (53-55) by {area:2251}, which carry the horns too. Stay clear of {area:2245}'s cave: its blue dragonkin are elite."] = "Chimaera'lar {area:2255}'un güneyindeki ve batısındaki kar alanlarında dolaşır. Dikkat: Chillwind Chimaera'lar 55-57: sadece 55'leri ve {area:2251} yanındaki Fledgling Chillwind'leri (53-55) kes; onlar da boynuz taşır. {area:2245} mağarasından uzak dur: oradaki mavi ejderha soyu elit.",
	-- ["The yeti hills start just south-east of {area:2255}. Every yeti drops fur. Careful: the Ice Thistle Yetis are 55-56: take the 55s one at a time, and leave the Matriarchs and Patriarchs (56-58), whose horns come on a later visit."] = "Yeti tepeleri {area:2255}'un hemen güneydoğusunda başlar. Her yeti kürk düşürür. Dikkat: Ice Thistle Yeti'ler 55-56: 55'leri birer birer kes; boynuzları sonraki bir ziyarette alınacak olan Matriarch ve Patriarch'lara (56-58) dokunma.",
	-- ["Umi: keep it, the Pristine Yeti Horns come on the {zone:1423} guide's {area:2255} stop at about 56"] = "Umi: elinde tut, Pristine Yeti Horn'lar yaklaşık 56. seviyede {zone:1423} rehberinin {area:2255} durağında gelir",
	-- ["{area:1997} flight master"] = "{area:1997} uçuş ustası",
	-- ["{area:2246}: kill these as you meet them"] = "{area:2246}: bunları karşına çıktıkça öldür",
	-- ["{area:2255} flight master"] = "{area:2255} uçuş ustası",
	-- ["{area:2255} is the goblin town on the east side of the valley, past the owlbeast hills."] = "{area:2255}, vadinin doğu tarafında, owlbeast tepelerinin ötesindeki goblin kasabası.",
	-- ["{item:12565}, at the Jadefire moonwell"] = "{item:12565}, Jadefire ay kuyusunda",
	-- ["{item:12771}: about one Winterfall furbolg in ten carries one; keep killing them until it drops"] = "{item:12771}: yaklaşık her on Winterfall furbolg'undan biri taşır; düşene kadar öldürmeye devam et",
	-- ["{npc:10431}, inside"] = "İçeride {npc:10431}",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}, {area:1769}'un tünelinin {zone:1452} çıkışında, tam çıktığın yerde duruyor.",
	-- ["{npc:4046} stands on {area:1639}."] = "{npc:4046} {area:1639}'da duruyor.",
	-- ["{npc:4046}'s payment goes back to Jediga in {zone:1447}, which the route doesn't pass again: leave it."] = "{npc:4046}'ın ödemesi, rotanın bir daha uğramadığı {zone:1447} bölgesindeki Jediga'ya gider: bunu bırak.",
	-- ["{npc:9087} takes the {item:11103} for packets of Tharlendris Seeds. {quest:3782} gives the {item:11020}, which grows a random herb, sometimes {item:11040}, from a seed packet and two {quest:3761} once every ten minutes. She wants ten, so the quest is optional: worth it with spare {quest:3761}, growing it over the next guides."] = "{npc:9087}, {item:11103} karşılığında Tharlendris Seeds paketleri verir. {quest:3782} görevi sana {item:11020} verir; bu kese on dakikada bir, bir tohum paketi ve iki {quest:3761} ile rastgele bir bitki, bazen de {item:11040} yetiştirir. Senden on tane istiyor, bu yüzden görev isteğe bağlı: elinde fazladan {quest:3761} varsa, sonraki rehberler boyunca yetiştirmeye değer.",
	-- ["{npc:9529}: a {item:11511}, for Salve via Hunting"] = "{npc:9529}: Salve via Hunting için bir {item:11511}",
	-- ["{npc:9996}'s kitten"] = "{npc:9996}'ın yavru kedisi",
	-- ["{npc:9996}: the {quest:86612}"] = "{npc:9996}: {quest:86612}",
	-- ["{quest:3909} comes from {npc:7775} in {zone:1444}, later in this guide. {npc:9298}'s next errand, Strange Sources, is at the mouth of {area:2256} among level 59-60 elites: it waits for the last guide's {zone:1452} loop."] = "{quest:3909}, bu rehberin ilerisinde {zone:1444} bölgesindeki {npc:7775}'dan gelir. {npc:9298}'ın sonraki işi Strange Sources, {area:2256} ağzında 59-60. seviye elitlerin arasında: son rehberin {zone:1452} turunu bekliyor.",
	-- ["{quest:5084} is turned in at the {object:176091} in {zone:1448}, on a later trip."] = "{quest:5084} görevi daha sonraki bir yolculukta {zone:1448} bölgesindeki {object:176091}'da teslim edilir.",
	-- ["{quest:8471}, a rare drop from the Winterfall furbolgs"] = "{quest:8471}, Winterfall furbolg'larından nadiren düşer",
	-- ["{quest:980}, from Krakle in Un'Goro"] = "{quest:980}, Un'Goro'daki Krakle'dan",
	-- ["{zone:1448}'s southern hand-ins are next: ride back east to {area:2255}'s flight master, fly to {area:431} (by way of {area:1237}) and ride north into {zone:1448}, so the forest is ridden once, south to north."] = "Sırada {zone:1448} bölgesinin güneyindeki teslimler var: doğuya, {area:2255}'un uçuş ustasına dön, {area:431}'a uç ({area:1237} üzerinden) ve kuzeye, {zone:1448} bölgesine git; böylece orman bir kez, güneyden kuzeye geçilir.",
	-- ["{zone:1452} and {zone:1448}, then {zone:1444} and {zone:1456}."] = "{zone:1452} ve {zone:1448}, ardından {zone:1444} ve {zone:1456}.",
}
