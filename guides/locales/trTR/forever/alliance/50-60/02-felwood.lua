-- Turkish (trTR): the guide forever/alliance/50-60/02-felwood (forever/alliance/50-60/02-felwood.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {zone:1457} Darnassus · {zone:1448} Felwood · {area:2255} Everlook · {zone:1444} Feralas
	["Rut'theran and {zone:1457} deliveries first, then southern {zone:1448}, {area:2255} and {zone:1444}."] = "",

	-- Step 1: Fly to Rut'theran Village
	-- {area:702} Rut'theran Village
	["Fly to {area:702}"] = "{area:702}'e uç",
	-- {area:541} Marshal's Refuge · {area:702} Rut'theran Village · {zone:1438} Teldrassil · {zone:1457} Darnassus · {zone:1448} Felwood
	["From {area:541}, fly north to {area:702} to clear your {zone:1438} and {zone:1457} hand-ins before heading into {zone:1448}."] = "",

	-- Step 2: Rut'theran Village
	-- {npc:7916} Erelas Ambersky · {quest:3661} Favored of Elune? · {zone:1425} Hinterlands
	["{npc:7916}: {quest:3661}, the feathers from the {zone:1425}"] = "{npc:7916}: {quest:3661}, {zone:1425} bölgesinden getirdiğin tüyler",

	-- Step 3: Erelas Ambersky: Handle With Care
	-- {npc:7916} Erelas Ambersky · {quest:3022} Handle With Care · {npc:7763} Curgle Cranklehop · {zone:1446} Tanaris
	["{npc:7916}: {quest:3022}, from {npc:7763} in {zone:1446}"] = "",

	-- Step 4: Daryn Lightwind
	-- {npc:7907} Daryn Lightwind · {npc:7916} Erelas Ambersky
	["{npc:7907} stands upstairs, above {npc:7916}: go up inside, the arrow cannot tell the floors apart."] = "{npc:7907} üst katta, {npc:7916}'ın yukarısında duruyor: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {quest:2943} Return to Troyas · {area:1116} Feathermoon Stronghold
	["{quest:2943}: {area:1116}, later on this guide"] = "",

	-- Step 7: Astarii Starseeker
	-- {npc:4090} Astarii Starseeker · {quest:3378} Prayer to Elune · {zone:1427} Searing Gorge
	["{npc:4090}, in the Temple of the Moon: {quest:3378}, from the {zone:1427}"] = "{npc:4090}, Temple of the Moon'da: {quest:3378}, {zone:1427}'dan",

	-- Step 8: Gracina Spiritmight
	-- {npc:7740} Gracina Spiritmight
	["{npc:7740} stands beside Tyrande in the Temple of the Moon."] = "{npc:7740}, Temple of the Moon'da Tyrande'nin yanında duruyor.",
	-- {npc:7740} Gracina Spiritmight · {quest:162} Rise of the Silithid · {area:976} Gadgetzan
	["{npc:7740}: {quest:162}, from {area:976}"] = "{npc:7740}: {quest:162}, {area:976}'dan",
	-- {npc:5594} Alchemist Pestlezugg · {area:976} Gadgetzan
	["For {npc:5594} in {area:976}, on the next guide: keep it"] = "",

	-- Step 9: Jenal
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave
	["{npc:9047} waits in the {area:1658}, west of the druids' building."] = "{npc:9047}, Druid binasının batısındaki {area:1658}'de bekliyor.",
	-- {npc:9047} Jenal · {area:1658} Cenarion Enclave · {quest:3764} Un'Goro Soil
	["{npc:9047}, in the {area:1658}: {quest:3764}"] = "{npc:9047}, {area:1658}'de: {quest:3764}",

	-- Step 11: Arch Druid Fandral Staghelm: Un'Goro Soil
	-- {quest:3764} Un'Goro Soil · {zone:1457} Darnassus
	["Fandral stands at the top of the druids' building: take {quest:3764} now if you didn't have it at 47, collect twenty soil on the Un'Goro loop next guide, and hand it in on the next guide's {zone:1457} stop."] = "",
	-- {npc:3516} Arch Druid Fandral Staghelm
	["{npc:3516}, upstairs"] = "{npc:3516}, üst katta",

	-- Step 12: Arch Druid Fandral Staghelm
	-- {npc:4217} Mathrengyl Bearwalker
	["Fandral stands at the top of the druids' building; {npc:4217}, next, is lower down inside it."] = "Fandral, Druid binasının en tepesinde duruyor; sıradaki {npc:4217} ise binanın içinde, daha aşağıda.",

	-- Step 14: Mathrengyl Bearwalker: Morrowgrain Research
	-- {npc:4217} Mathrengyl Bearwalker
	["{npc:4217}, upstairs"] = "{npc:4217}, üst katta",
	-- {npc:4217} Mathrengyl Bearwalker · {item:11040} Morrowgrain
	["{npc:4217}'s next task grows ten {item:11040} from a pouch over several hours: skip it."] = "{npc:4217}'ın sonraki görevinde bir keseden birkaç saat boyunca on {item:11040} yetiştirirsin: atla.",

	-- Step 16: Mathrengyl Bearwalker
	-- {zone:1455} Ironforge
	["{zone:1455} has no druid trainer"] = "{zone:1455}'da Druid eğitmeni yok",

	-- Step 17: Portal to Teldrassil
	-- {zone:1438} Teldrassil
	["Portal to {zone:1438}"] = "{zone:1438}'e portal",

	-- Step 18: Erelas Ambersky: Moontouched Wildkin
	-- {quest:978} Moontouched Wildkin · {npc:7916} Erelas Ambersky
	["On the way from the portal to the flight master, take {quest:978} (from level 52) from {npc:7916}."] = "",
	-- {npc:7916} Erelas Ambersky · {zone:1452} Winterspring
	["{npc:7916}: the wildkin feathers lie along {zone:1452}'s road, on the next guide; {npc:7916} takes them at the end of 03-winterspring: keep it"] = "",

	-- Step 19: Fly to Astranaar
	-- {area:415} Astranaar
	["Fly to {area:415}"] = "{area:415}'a uç",
	-- {area:702} Rut'theran Village
	["{area:702} flight master"] = "{area:702} uçuş ustası",

	-- Step 20: Felwood
	-- {area:415} Astranaar · {zone:1448} Felwood · {area:2479} Emerald Sanctuary · {zone:1440} Ashenvale
	["From {area:415}, ride east along the road, then north into {zone:1448}: the {area:2479} is the druids' camp on the road just past the {zone:1440} border."] = "",
	-- {area:2479} Emerald Sanctuary
	["The {area:2479}"] = "{area:2479}",

	-- Step 21: The Emerald Sanctuary
	-- {area:2479} Emerald Sanctuary · {zone:1448} Felwood
	["The {area:2479} is the druids' camp by the road in southern {zone:1448}."] = "{area:2479}, {zone:1448}'un güneyinde, yolun kenarındaki Druid kampı.",
	-- {npc:9528} Arathandris Silversky · {npc:11554} Grazle
	["{npc:9528}, in the ruins just east of {npc:11554}"] = "{npc:9528}, {npc:11554}'ın hemen doğusundaki harabelerde",
	-- {npc:9116} Eridan Bluewind
	["{npc:9116}, inside"] = "{npc:9116}, içeride",
	-- {npc:10920} Kelek Skykeeper · {quest:86577} A Sampling of Putrescence · {zone:1448} Felwood
	["{npc:10920}: {quest:86577}, from the bears and wolves you meet in {zone:1448}"] = "{npc:10920}: {quest:86577}, {zone:1448}'da karşılaşacağın ayılardan ve kurtlardan",

	-- Step 22: Grazle
	-- {npc:11554} Grazle · {area:2479} Emerald Sanctuary
	["{npc:11554} the furbolg stands by the road just south of the {area:2479}."] = "Furbolg {npc:11554}, {area:2479}'nin hemen güneyinde, yolun kenarında duruyor.",

	-- Step 23: Deadwood Village
	-- {npc:11554} Grazle · {npc:15395} Nafien
	-- plural, as words: Deadwood Headdress Feathers = {item:21377} Deadwood Headdress Feather
	["The Deadwood furbolgs live in the village just south-west of {npc:11554}; keep the Deadwood Headdress Feathers they drop: {npc:11554} and {npc:15395} each take five."] = "Deadwood furbolg'ları {npc:11554}'ın hemen güneybatısındaki köyde yaşıyor; düşürdükleri Deadwood Headdress Feather'ları sakla: {npc:11554} ve {npc:15395} beşer tane alır.",

	-- Step 24: Grazle
	-- {npc:15395} Nafien · {zone:1448} Felwood
	["{npc:15395} waits at the north end of {zone:1448}"] = "{npc:15395}, {zone:1448}'un kuzey ucunda bekliyor",

	-- Step 25: Jaedenar
	-- {area:1763} Jaedenar · {npc:11141} Spirit of Trey Lightforge
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["{area:1763} is the ruined temple north of the glen, and Tainted Oozes slide around its fel pools. Careful: the {npc:11141} (53, elite) haunts the west end around 35,60."] = "{area:1763}, vadinin kuzeyindeki yıkık tapınaktır; fel havuzlarının çevresinde Tainted Ooze'lar kayar. Dikkat: {npc:11141} (53, elit) batı ucunda, yaklaşık 35,60 civarında dolaşır.",
	-- {item:11949} Filled Tainted Ooze Jar · {area:1763} Jaedenar
	-- plural, as words: Tainted Oozes = {npc:7092} Tainted Ooze
	["{item:11949}: Tainted Oozes slide about {area:1763}'s fel pools"] = "{item:11949}: Tainted Ooze'lar {area:1763}'ın fel havuzlarında kayıp duruyor",

	-- Step 26: Putrescent organs: kill these as you meet them
	["Putrescent organs: kill these as you meet them"] = "Çürümüş organlar: bunları karşına çıktıkça öldür",
	-- {zone:1448} Felwood · {npc:10920} Kelek Skykeeper · {area:1763} Jaedenar
	["{zone:1448}'s Angerclaw bears and Felpaw wolves carry the putrescent organs {npc:10920} wants: the Bears and Wolves (47-48) of the south and the Maulers and Scavengers (49-50) along the road north of {area:1763}. Kill them as you ride between the stops."] = "{npc:10920}'in istediği çürümüş organlar {zone:1448}'un Angerclaw ayılarında ve Felpaw kurtlarında: güneydeki Bear ve Wolf'lar (47-48) ile {area:1763}'ın kuzeyindeki yol boyunca Mauler ve Scavenger'lar (49-50). Duraklar arasında giderken onları öldür.",

	-- Step 27: Cursed Oozes
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze
	["Cursed Oozes"] = "",
	-- {area:1763} Jaedenar
	-- plural, as words: Cursed Oozes = {npc:7086} Cursed Ooze
	["Cursed Oozes roam the streams in the ruins south of {area:1763} on the way back to the Sanctuary: fill the Cursed Ooze Jar here."] = "",

	-- Step 28: The Emerald Sanctuary
	-- {area:1763} Jaedenar · {npc:10920} Kelek Skykeeper
	["Ride back south to the Sanctuary to hand in {area:1763} and {npc:10920}'s organs before dipping back into {area:1763}'s moonwell."] = "",

	-- Step 29: Jaedenar again
	-- {area:1763} Jaedenar
	["{area:1763} again"] = "Yine {area:1763}",
	-- {item:12922} Empty Canteen · {area:1763} Jaedenar
	["Use the {item:12922} at the corrupted moonwell in the middle of {area:1763}."] = "{area:1763}'ın ortasındaki bozulmuş ay kuyusunda {item:12922} kullan.",

	-- Step 30: The Emerald Sanctuary
	-- {area:392} Ratchet
	["Ends in {area:392}, on the next guide: keep it"] = "Sonraki rehberde {area:392}'ta biter: elinde tut",

	-- Step 31: Shatter Scar Vale
	-- {quest:5156} Verifying the Corruption · {area:2479} Emerald Sanctuary · {zone:1448} Felwood · {npc:7136} Infernal Sentry
	-- plural, as words: Entropic Beasts = {npc:9878} Entropic Beast
	["Follow the road north to the cratered vale and walk to each crater, killing the Entropic Beasts and Horrors between them; hand {quest:5156} in at the {area:2479} on the next guide's {zone:1448} stop.\nCareful: an {npc:7136} (53, elite) stands among the craters: walk round it."] = "",
	["First crater"] = "Birinci krater",
	["Second crater"] = "İkinci krater",
	["Third crater"] = "Üçüncü krater",

	-- Step 32: Nafien
	-- {area:1766} Shatter Scar Vale · {area:1769} Timbermaw Hold · {npc:15395} Nafien · {quest:8461} Deadwood of the North · {area:1762} Felpaw Village · {zone:1448} Felwood
	["Continue north up the road from {area:1766} to the cave mouth of {area:1769}; {npc:15395} guards it. Take {quest:8461} now and work {area:1762} on the next guide's {zone:1448} return."] = "",
	-- {zone:1448} Felwood
	["Worked on 03-winterspring's {zone:1448} return: keep it"] = "",

	-- Step 33: Into Winterspring
	-- {zone:1452} Winterspring
	["Into {zone:1452}"] = "{zone:1452}'e giriş",
	-- {area:1769} Timbermaw Hold · {zone:1452} Winterspring
	["Walk through {area:1769}'s tunnel to its {zone:1452} end."] = "{area:1769}'un tünelinden geçerek {zone:1452} tarafındaki ucuna yürü.",

	-- Step 34: Donova Snowden
	-- {npc:9298} Donova Snowden
	["Ride south to {npc:9298}'s camp beside the hot springs."] = "Güneye, kaplıcaların yanındaki {npc:9298}'ın kampına git.",
	-- {npc:7775} Gregan Brewspewer · {zone:1444} Feralas
	-- was: ["Keep it: {npc:7775} in {zone:1444}, later in this guide, brews the elixir"] = "Elinde tut: bu rehberde daha sonra {zone:1444}'taki {npc:7775} iksiri hazırlar"
	["Keep it: {npc:7775} in {zone:1444}, next in this guide, brews the elixir"] = "",

	-- Step 35: Everlook
	-- {area:2255} Everlook · {area:1116} Feathermoon Stronghold
	["Ride east along the road to {area:2255} to learn the flight path and fly south-west to {area:1116}."] = "",

	-- Step 36: Feathermoon Stronghold
	-- {area:2255} Everlook · {area:1116} Feathermoon Stronghold
	["From {area:2255}, fly south-west to {area:1116}."] = "",
	-- {npc:11138} Maethrya
	["{npc:11138}, the Alliance flight master"] = "{npc:11138}, Alliance uçuş ustası",

	-- Step 37: Feathermoon Stronghold
	-- {quest:2879} The Stave of Equinex · {area:1114} Ruins of Ravenwind · {npc:7774} Shay Leafrunner
	["{quest:2879}: the four flames and monolith stand in the {area:1114} beside {npc:7774}"] = "",

	-- Step 38: Feathermoon Stronghold: Jonespyre's Request
	-- {npc:7879} Quintis Jonespyre · {area:1116} Feathermoon Stronghold
	["{npc:7879} stands upstairs in {area:1116}'s keep."] = "",
	-- {npc:7879} Quintis Jonespyre · {area:1116} Feathermoon Stronghold
	["{npc:7879}, upstairs in {area:1116}"] = "",

	-- Step 39: Boat to The Forgotten Coast
	-- {area:1108} The Forgotten Coast
	["Boat to {area:1108}"] = "{area:1108}'a giden gemi",

	-- Step 40: Zorbin Fandazzle
	-- {npc:14637} Zorbin Fandazzle
	["Take the boat to the mainland: {npc:14637} waits on the dock where it lands."] = "Gemiyle ana karaya geç: {npc:14637}, geminin yanaştığı iskelede bekliyor.",

	-- Step 41: The Forgotten Coast: kill these as you meet them
	-- {area:1108} The Forgotten Coast
	["{area:1108}: kill these as you meet them"] = "{area:1108}: bunları karşına çıktıkça öldür",
	-- {item:18904} Zorbin's Ultra-Shrinker · {npc:14637} Zorbin Fandazzle
	-- plural, as words: Sea Sprays = {npc:5462} Sea Spray · Water Elemental Cores = {item:18958} Water Elemental Core · Sea Elementals = {npc:5461} Sea Elemental · Deep Striders = {npc:5360} Deep Strider
	["The Sea Sprays (46-47) wash along the shore just south of the dock: they drop the Water Elemental Cores as well as the Sea Elementals (47) do. The Wave and Deep Striders (47) wade in the water off the same beach: zap them with {item:18904} first, and shrunken they lose their elite strength.\nThe Ultra-Shrinker lasts two hours: hand both quests back to {npc:14637} before you leave the coast."] = "Sea Spray'ler (46-47) iskelenin hemen güneyinde kıyı boyunca dolaşıyor: Water Elemental Core'ları Sea Elemental'ler (47) kadar iyi düşürürler. Wave ve Deep Strider'lar (47) aynı kumsalın açığında suyun içinde yürüyor: önce onları {item:18904} ile vur; küçüldüklerinde elit güçlerini kaybederler.\nUltra-Shrinker iki saat sürer: kıyıdan ayrılmadan iki görevi de {npc:14637}'a teslim et.",
	-- {item:18958} Water Elemental Core
	-- plural, as words: Sea Sprays = {npc:5462} Sea Spray
	["{item:18958}, from the Sea Sprays"] = "{item:18958}, Sea Spray'lerden",
	-- {item:18904} Zorbin's Ultra-Shrinker
	-- plural, as words: Deep Striders = {npc:5360} Deep Strider
	["{item:18904}, on the Wave and Deep Striders in the water"] = "{item:18904}, sudaki Wave ve Deep Strider'lara",

	-- Step 42: Zorbin Fandazzle
	-- {npc:14637} Zorbin Fandazzle
	["Back to {npc:14637} on the dock."] = "İskeledeki {npc:14637}'a geri dön.",

	-- Step 43: Gregan Brewspewer
	-- {area:1119} Twin Colossals · {npc:7775} Gregan Brewspewer · {item:11243} Videre Elixir · {item:11242} Evoroot
	["Ride north-east from the dock past the {area:1119} to {npc:7775}'s camp. He brews the {item:11243} from an {item:11242}: take his errand for one."] = "İskeleden kuzeydoğuya, {area:1119}'ı geçerek {npc:7775}'ın kampına git. Bir {item:11242} karşılığında {item:11243} hazırlıyor: kökü bulmak için verdiği işi al.",

	-- Step 44: Rockbiter
	-- {npc:7765} Rockbiter · {npc:7775} Gregan Brewspewer
	["The giant {npc:7765} sits just north-west of {npc:7775}'s camp."] = "Dev {npc:7765}, {npc:7775}'ın kampının hemen kuzeybatısında oturuyor.",

	-- Step 45: Evoroot
	-- {item:11242} Evoroot · {npc:7765} Rockbiter · {npc:9467} Miblon Snarltooth
	["The {item:11242} grows inside a ruined building north of {npc:7765}: climb in through the break in its wall from the ledge beside it.\nOr the front door: {npc:9467} guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall."] = "{item:11242}, {npc:7765}'ın kuzeyindeki yıkık bir binanın içinde yetişiyor: yanındaki çıkıntıdan, duvardaki gedikten içeri tırman.\nYa da ön kapı: orayı {npc:9467} koruyor; Gregan'ın sattığı Bait'i onun yanında kullanırsan onu oradan uzaklaştırır. Kayıtlarımızdaki oyuncuların yarısı bu yoldan, yarısı duvardan girdi.",

	-- Step 46: The Stave of Equinex
	-- {area:1114} Ruins of Ravenwind · {object:144063} Equinex Monolith · {quest:2942} The Morrow Stone · {npc:7764} Troyas Moonbreeze
	["On the way into the {area:1114}: gather the four Essences from the Flames of Byltan, Lahassa, Imbel and Samha around the ruins, then charge the stave at the {object:144063} in the middle, turn it in, and take {quest:2942} for {npc:7764}."] = "",
	-- {item:9258} Byltan Essence · {object:142185} Flame of Byltan
	["{item:9258}, from {object:142185}"] = "",
	-- {item:9255} Lahassa Essence · {object:142186} Flame of Lahassa
	["{item:9255}, from {object:142186}"] = "",
	-- {item:9256} Imbel Essence · {object:142187} Flame of Imbel
	["{item:9256}, from {object:142187}"] = "",
	-- {item:9257} Samha Essence · {object:142188} Flame of Samha
	["{item:9257}, from {object:142188}"] = "",
	-- {item:9263} Troyas' Stave · {object:144063} Equinex Monolith
	["{item:9263} at the {object:144063}"] = "",
	-- {object:144063} Equinex Monolith · {quest:2942} The Morrow Stone · {npc:7764} Troyas Moonbreeze · {area:1116} Feathermoon Stronghold
	["{object:144063}: {quest:2942}, back to {npc:7764} at {area:1116}"] = "",
	-- {item:9307} A Sparkling Stone · {object:144063} Equinex Monolith
	["{item:9307}, from the {object:144063}"] = "",

	-- Step 47: Shay Leafrunner
	-- {npc:7774} Shay Leafrunner · {item:9189} Shay's Bell
	["Ride west into the Ravenwind Ruins: {npc:7774} hides in the small round building at the back. Open the chest beside her for {item:9189}: it lasts 15 minutes, like the quest."] = "Batıya, Ravenwind Ruins'e git: {npc:7774} arka taraftaki küçük yuvarlak binada saklanıyor. {item:9189} için yanındaki sandığı aç: görev gibi o da 15 dakika sürer.",

	-- Step 48: Wandering Shay
	-- {npc:7774} Shay Leafrunner · {npc:7765} Rockbiter
	["Lead {npc:7774} back to {npc:7765} at walking pace: she wanders off, so ring the bell to call her back (not in combat), and clear the harpies on the way before she reaches them."] = "{npc:7774}'ı yürüyüş hızında {npc:7765}'a geri götür: oyalanıp uzaklaşır, bu yüzden onu geri çağırmak için zili çal (savaştayken olmaz) ve yoldaki harpy'leri o onlara ulaşmadan temizle.",

	-- Step 49: Gregan Brewspewer
	-- {npc:7775} Gregan Brewspewer · {npc:7765} Rockbiter · {item:11242} Evoroot · {npc:9298} Donova Snowden · {area:976} Gadgetzan
	-- plural, as words: Videre Elixirs = {item:11243} Videre Elixir
	["Back to {npc:7775}'s camp, just south-east of {npc:7765}: the {item:11242} buys three Videre Elixirs. Keep them: {npc:9298} takes one at the start of the next guide, and Gaeriyan in {area:976} shows himself only to someone who has drunk one."] = "{npc:7765}'ın hemen güneydoğusundaki {npc:7775}'ın kampına dön: {item:11242} karşılığında üç Videre Elixir alırsın. Onları sakla: sonraki rehberin başında {npc:9298} birini alır ve {area:976}'daki Gaeriyan kendini yalnızca bir tane içmiş olana gösterir.",

	-- Step 50: Vale Screechers: Screecher Spirits
	-- {quest:3520} Screecher Spirits
	-- plural, as words: Vale Screechers = {npc:5307} Vale Screecher
	["Vale Screechers: {quest:3520}"] = "",
	-- {area:1108} The Forgotten Coast · {area:1114} Ruins of Ravenwind · {area:1105} Feral Scar Vale · {npc:8579} Yeh'kinya · {area:977} Steamwheedle Port
	-- plural, as words: Vale Screechers = {npc:5307} Vale Screecher
	["On the ride south back to the {area:1108} dock, Vale Screechers (41-43) glide over the open ground around the {area:1114} and {area:1105}. Kill one, release its spirit before looting, and speak to the friendly spirit that rises — three spirits in all for {npc:8579} in {area:977} on the next guide."] = "",

	-- Step 51: Boat to Feathermoon Stronghold
	-- {area:1116} Feathermoon Stronghold
	["Boat to {area:1116}"] = "{area:1116}'a giden gemi",
	-- {area:1108} The Forgotten Coast · {area:1116} Feathermoon Stronghold · {quest:2942} The Morrow Stone
	["Ride south-west back to the {area:1108} dock and take the boat to {area:1116} to turn in {quest:2942}; the next guide flies straight out from Feathermoon."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Below ground"] = "Yer altında",
	-- ["Careful: {npc:9454} (54) stands at the back of the {area:2481}, at about 32.2,67.1, with Shadowstalkers around him: clear them one at a time, then pull him alone at full health."] = "Dikkat: {npc:9454} (54), {area:2481}'ın arka tarafında, yaklaşık 32.2,67.1 civarında, çevresindeki Shadowstalker'larla duruyor: onları tek tek temizle, sonra canın tamken onu tek başına çek.",
	-- ["Fill {item:11682} at the moonwell inside the Temple of the Moon."] = "{item:11682}'ı Temple of the Moon içindeki ay kuyusunda doldur.",
	-- ["Follow the road north to the cratered vale and walk to each crater, killing the Entropic Beasts and Horrors between them.\nCareful: an {npc:7136} (53, elite) stands among the craters: walk round it."] = "Yolu kuzeye, kraterli vadiye kadar takip et ve aralarındaki Entropic Beast ve Horror'ları öldürerek her kratere yürü.\nDikkat: kraterlerin arasında bir {npc:7136} (53, elit) duruyor: etrafından dolaş.",
	-- ["For {npc:5594} in {area:976}, on the {zone:1446} and {zone:1452} guide: keep it"] = "{zone:1446} ve {zone:1452} rehberinde, {area:976}'daki {npc:5594} için: elinde tut",
	-- ["From {area:3137} ride west along the road past {area:2358}, then north-west into {zone:1448}: the {area:2479} is the druids' camp on the road just past the {zone:1440} border."] = "{area:3137}'ten yol boyunca batıya, {area:2358}'u geçerek git, sonra kuzeybatıya, {zone:1448}'a dön: {area:2479}, {zone:1440} sınırının hemen ötesinde, yol üzerindeki Druid kampı.",
	-- ["From {area:702}, fly to {area:1116}."] = "{area:702}'den {area:1116}'a uç.",
	-- ["Keep it: {npc:7775} in {zone:1444}, later in this guide, brews the elixir"] = "Elinde tut: bu rehberde daha sonra {zone:1444}'taki {npc:7775} iksiri hazırlar",
	-- ["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral she refuses the quest: skip it."] = "Yalnızca Timbermaw sana karşı zaten Neutral ise: Deadwood furbolg'ları yaklaşık otuz öldürmede bir {quest:8470} düşürür ve {area:1769}'un hemen girişindeki {npc:11558} onu alır. Neutral'ın altındaysan görevi reddeder: bunu atla.",
	-- ["Only if the Timbermaw are already Neutral to you: the Deadwood furbolgs drop a {quest:8470} about one kill in thirty, and {npc:11558} just inside {area:1769} takes it. Below Neutral the quest is refused: it needs Neutral with the Timbermaw; the reputation guide gets you there."] = "Yalnızca Timbermaw sana karşı zaten Neutral ise: Deadwood furbolg'ları yaklaşık otuz öldürmede bir {quest:8470} düşürür ve {area:1769}'un hemen girişindeki {npc:11558} onu alır. Neutral'ın altındaysan görev reddedilir: Timbermaw ile Neutral olman gerekir; itibar rehberi seni oraya ulaştırır.",
	-- ["Ride east along the road to {area:2255}."] = "Yol boyunca doğuya, {area:2255}'a git.",
	-- ["Ride east along the road to {area:489}, on the {zone:1441} border: the next guide flies from there."] = "Yol boyunca doğuya, {zone:1441} sınırındaki {area:489}'a git: sonraki rehber oradan uçar.",
	-- ["Ride north up the road from the Sanctuary, all the way to the cave mouth of {area:1769}; {npc:15395} guards it."] = "Sanctuary'den yol boyunca kuzeye, ta {area:1769}'un mağara ağzına kadar git; orayı {npc:15395} koruyor.",
	-- ["Ride south-east from {area:1763} to the {area:2479}, the druids' camp by the road in southern {zone:1448}."] = "{area:1763}'dan güneydoğuya, {zone:1448}'un güneyinde yolun kenarındaki Druid kampı {area:2479}'ye git.",
	-- ["Step into the cave: {npc:11558} stands just inside. She needs Neutral with the Timbermaw; the reputation guide gets you there."] = "Mağaraya gir: {npc:11558} hemen girişte duruyor. Onun için Timbermaw ile Neutral olman gerekir; itibar rehberi seni oraya ulaştırır.",
	-- ["Step into the cave: {npc:11558} stands just inside. She takes the totem only from Neutral with the Timbermaw; otherwise skip it."] = "Mağaraya gir: {npc:11558} hemen girişte duruyor. Totemi yalnızca Timbermaw ile Neutral isen alır; değilsen bunu atla.",
	-- ["The Chillwind horns come on the next guide's {zone:1452} loop: keep it"] = "Chillwind boynuzları sonraki rehberin {zone:1452} turunda: elinde tut",
	-- ["The Deadwood furbolgs of {area:1762} fill the hills west of the cave.\nCareful: Den Watchers are level 53-54 and the Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%."] = "{area:1762}'deki Deadwood furbolg'ları mağaranın batısındaki tepeleri doldurmuş.\nDikkat: Den Watcher'lar 53-54, Avenger'lar 54-55 seviyesinde; canları %50'nin altına düşünce 25 yard içindeki müttefiklerini çağırır, %15'in altında da yardım için kaçarlar.",
	-- ["The Jadefire satyrs hold the glen west of the road, with {npc:9454} at its back, and Cursed Oozes roam its streams. Jadefire Shadowstalkers (level 51-52) are stealthed and use Sneak and {spell:7992}, so they often join fights uninvited."] = "Jadefire satyr'ları yolun batısındaki vadiyi tutar; {npc:9454} vadinin arka tarafındadır, derelerinde de Cursed Ooze'lar dolaşır. Jadefire Shadowstalker'lar (seviye 51-52) gizlidir, Sneak ve {spell:7992} kullanır; bu yüzden sık sık davetsizce savaşlara katılırlar.",
	-- ["The Warpwood treants of {area:1767}, east of {area:2618}, carry the {item:11503}."] = "{area:2618}'ın doğusundaki {area:1767}'daki Warpwood treant'ları {item:11503} taşır.",
	-- ["The vial is filled in {zone:1457}, later in this guide: keep it; inside"] = "Şişe bu rehberde daha sonra {zone:1457}'ta doldurulur: elinde tut; içeride",
	-- ["{area:2618} is the satyr valley in the north-west, with {npc:10648} at its far end. He drops the {quest:939}; every Jadefire satyr can drop {item:11674}.\nCareful: {npc:10648} (55) stands at the valley's far end with Hellcallers (53-54) around him: clear them one at a time before you pull him."] = "{area:2618}, kuzeybatıdaki satyr vadisi; {npc:10648} vadinin en ucunda. {quest:939} ondan düşer; her Jadefire satyr'ı {item:11674} düşürebilir.\nDikkat: {npc:10648} (55) vadinin en ucunda, çevresindeki Hellcaller'larla (53-54) duruyor: onu çekmeden önce onları tek tek temizle.",
	-- ["{area:2618}: kill these as you meet them"] = "{area:2618}: bunları karşına çıktıkça öldür",
	-- ["{npc:11556} stands at the {zone:1452} end of the tunnel"] = "{npc:11556}, tünelin {zone:1452} tarafındaki ucunda duruyor",
	-- ["{npc:11556} stands right at the {zone:1452} exit of {area:1769}'s tunnel, where you come out."] = "{npc:11556}, {area:1769}'un tünelinin {zone:1452} çıkışında, tam çıktığın yerde duruyor.",
	-- ["{npc:11558}: walks around here: look inside the circle on the map"] = "{npc:11558}: burada dolaşıyor: haritadaki dairenin içine bak",
	-- ["{npc:7916}: the wildkin feathers lie along {zone:1452}'s road, on the next guide; {npc:7916} takes them on the Plaguelands guide's way through: keep it"] = "{npc:7916}: wildkin tüyleri sonraki rehberde, {zone:1452}'in yolu boyunca yerde; {npc:7916} onları Plaguelands rehberi oradan geçerken alır: elinde tut",
	-- ["{zone:1448} and a stop in {area:2255}, then {zone:1457} and {zone:1444}."] = "{zone:1448} ve {area:2255}'ta bir durak, sonra {zone:1457} ve {zone:1444}.",
}
