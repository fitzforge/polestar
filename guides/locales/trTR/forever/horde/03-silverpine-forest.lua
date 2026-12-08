-- Turkish (trTR): the guide forever/horde/03-silverpine-forest (forever/horde/03-silverpine-forest.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Orgrimmar
	-- {npc:3310} Doras · {object:172982} Valley of Strength · {npc:6929} Innkeeper Gryshka · {npc:268701} Thatog · {zone:1421} Silverpine Forest · {zone:1413} Barrens
	["Walk in by the main gate. {npc:3310}, the wind rider master, stands on the tower in the {object:172982}; {npc:6929} keeps the inn below it, {npc:268701} stands by the bank. Bind here: the Hearthstone brings you back from {zone:1421} beside the zeppelin towers and the road to the {zone:1413}."] = "Ana kapıdan içeri gir. Wind rider ustası {npc:3310}, {object:172982} içindeki kulede durur; {npc:6929} kulenin altındaki hanı işletir, {npc:268701} bankanın yanında durur. Hearthstone'u buraya bağla: Hearthstone seni {zone:1421} bölgesinden zeplin kulelerinin ve {zone:1413} yolunun yanına geri getirir.",

	-- Step 2: Borstan
	-- {object:173016} Borstan's Firepit
	["{object:173016} is a few steps north."] = "{object:173016} birkaç adım kuzeyde.",

	-- Step 3: Neeru Fireblade
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {quest:829} Neeru Fireblade
	["The {object:172960} is the canyon under the {object:172982}; {quest:829} stands at its far end."] = "{object:172960}, {object:172982} altındaki kanyondur; {quest:829} kanyonun en ucunda durur.",
	-- {quest:829} Neeru Fireblade · {quest:809} Ak'Zeloth · {area:379} Far Watch Post
	["{quest:829}: {quest:809} stands at {area:379}, on the next guide's road to the Crossroads"] = "{quest:829}: {quest:809} görevi {area:379} karakolunda, sonraki rehberin Crossroads yolu üzerinde",
	-- {quest:829} Neeru Fireblade · {quest:832} Burning Shadows · {item:4903} Eye of Burning Shadow · {zone:1411} Durotar
	["{quest:829}: {quest:832}, from the {item:4903} in {zone:1411}"] = "{quest:829}: {quest:832}, {zone:1411} bölgesindeki {item:4903} eşyasından",

	-- Step 4: Neeru Fireblade
	-- {quest:829} Neeru Fireblade · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength
	["{quest:829} stands at the far end of the {object:172960}, the canyon under the {object:172982}."] = "{quest:829}, {object:172960} kanyonunun en ucunda durur; bu kanyon {object:172982} altındadır.",

	-- Step 5: The Drag
	-- {npc:3348} Kor'geld · {npc:3347} Yelmak · {npc:11046} Whuut
	["{npc:3348} and {npc:3347} run the alchemy shop in the Drag; {npc:11046} is next door."] = "{npc:3348} ve {npc:3347}, Drag'deki Alchemy dükkânını işletir; {npc:11046} hemen yan tarafta.",

	-- Step 6: Jandi
	-- {npc:3404} Jandi
	["{npc:3404}, the herbalism trainer, keeps her shop in the Drag."] = "Herbalism eğitmeni {npc:3404}'nin dükkânı Drag'dedir.",
	-- {npc:3404} Jandi · {zone:1411} Durotar
	["{npc:3404}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:3404}: Camping 101, {zone:1411} bölgesindeki Brakk'ın kamp ateşinden",

	-- Step 7: Jhag
	-- {npc:11066} Jhag
	["{npc:11066}, the enchanting trainer, works in the Drag."] = "Enchanting eğitmeni {npc:11066}, Drag'de çalışır.",
	-- {npc:11066} Jhag · {zone:1411} Durotar
	["{npc:11066}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:11066}: Camping 101, {zone:1411} bölgesindeki Brakk'ın kamp ateşinden",

	-- Step 8: Valley of Honor
	-- {object:172958} Valley of Honor
	["The cattails and speargrass grow along the water in the {object:172958}, east of the Drag."] = "Cattail ve speargrass, Drag'in doğusundaki {object:172958} içinde suyun kenarında yetişir.",

	-- Step 9: Thuwd
	-- {npc:7088} Thuwd · {object:172958} Valley of Honor
	["{npc:7088}, the skinning trainer, stands in the {object:172958}."] = "Skinning eğitmeni {npc:7088}, {object:172958} içinde durur.",
	-- {npc:7088} Thuwd · {zone:1411} Durotar
	["{npc:7088}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:7088}: Camping 101, {zone:1411} bölgesindeki Brakk'ın kamp ateşinden",

	-- Step 10: Karolek
	-- {npc:3365} Karolek · {object:172958} Valley of Honor
	["{npc:3365}, the leatherworking trainer, works in the {object:172958}."] = "Leatherworking eğitmeni {npc:3365}, {object:172958} içinde çalışır.",
	-- {npc:3365} Karolek · {zone:1411} Durotar
	["{npc:3365}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:3365}: Camping 101, {zone:1411} bölgesindeki Brakk'ın kamp ateşinden",

	-- Step 11: Snang
	-- {npc:2855} Snang · {object:172958} Valley of Honor
	["{npc:2855}, the tailoring trainer, is in the {object:172958}."] = "Tailoring eğitmeni {npc:2855}, {object:172958} içinde.",
	-- {npc:2855} Snang · {zone:1411} Durotar
	["{npc:2855}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:2855}: Camping 101, {zone:1411} bölgesindeki Brakk'ın kamp ateşinden",

	-- Step 12: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",
	-- {npc:6018} Ur'kyo · {object:172961} Valley of Spirits · {quest:5654} Hex of Weakness
	["Train while you are in the city: Druids and Paladins have no trainer here. Troll Priests: train with {npc:6018} in the {object:172961}, who takes {quest:5654}."] = "Şehirdeyken eğitimini al: Druid ve Paladin'lerin burada eğitmeni yok. Troll Priest'ler: {object:172961} içinde {npc:6018} ile eğitim al; {quest:5654} görevini de ona teslim edersin.",

	-- Step 13: Sayoc
	-- {spell:197} Two-Handed Axes · {npc:11868} Sayoc · {object:172958} Valley of Honor
	["While you're here: learn {spell:197} from {npc:11868} ({object:172958}, 10 silver); two-handers level a Warrior fastest."] = "Buradayken {spell:197} becerisini {npc:11868} adlı eğitmenden öğren ({object:172958}, 10 gümüş); Warrior en hızlı iki elli silahla seviye atlar.",

	-- Step 14: Hanashi
	-- {npc:2704} Hanashi · {object:172958} Valley of Honor
	["While you're here: learn Staves from {npc:2704} ({object:172958}, 10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Buradayken Staves becerisini {npc:2704} adlı eğitmenden öğren ({object:172958}, 10 gümüş); Hunter'ın yakın dövüş silahında asıl önemli olan statlarıdır ve en çok statı iki elli silahlar taşır.",

	-- Step 15: Hanashi
	-- {npc:2704} Hanashi · {object:172958} Valley of Honor
	["While you're here: learn Staves from {npc:2704} ({object:172958}, 10 silver); a staff carries more spell stats than a one-hander while you level."] = "Buradayken Staves becerisini {npc:2704} adlı eğitmenden öğren ({object:172958}, 10 gümüş); seviye atlarken bir asa, tek elli bir silahtan daha fazla büyü statı taşır.",

	-- Step 18: Whuut
	-- {npc:11046} Whuut · {npc:3348} Kor'geld
	["{npc:11046}, the alchemy trainer, stands next door to {npc:3348}."] = "Alchemy eğitmeni {npc:11046}, {npc:3348}'in hemen yan tarafında durur.",
	-- {npc:11046} Whuut · {zone:1411} Durotar
	["{npc:11046}: Camping 101, from Brakk's campfire in {zone:1411}"] = "{npc:11046}: Camping 101, {zone:1411} bölgesindeki Brakk'ın kamp ateşinden",

	-- Step 19: Valley of Wisdom
	-- {npc:268684} Thra · {npc:268682} Migi · {object:172957} Valley of Wisdom
	-- plural, as words: Smooth Boulders = {item:277952} Smooth Boulder
	["{npc:268684} and {npc:268682} sit behind Grommash Hold in the {object:172957}; the Smooth Boulders lie around them."] = "{npc:268684} ve {npc:268682}, {object:172957} içinde Grommash Hold'un arkasında oturur; Smooth Boulders etraflarında yerde durur.",

	-- Step 20: Thrall
	-- {npc:4949} Thrall · {quest:98024} Journey to the Crossroads · {quest:93739} Exploring the Horde · {quest:95350} Welcome to Azeroth
	["{npc:4949} stands in Grommash Hold. He offers {quest:98024} and {quest:93739} once {quest:95350} is handed in."] = "{npc:4949} Grommash Hold'da durur. {quest:95350} görevi teslim edildikten sonra {quest:98024} ve {quest:93739} görevlerini verir.",
	-- {npc:4949} Thrall
	["{npc:4949}, inside Grommash Hold"] = "{npc:4949}, Grommash Hold'un içinde",
	-- {npc:4949} Thrall · {zone:1413} Barrens
	["{npc:4949}: keep it, Thork at the Crossroads in the {zone:1413} guide"] = "{npc:4949}: görevi elinde tut; {zone:1413} rehberinde Crossroads'taki Thork'a teslim edersin",
	-- {npc:4949} Thrall · {quest:93739} Exploring the Horde
	["{npc:4949}: {quest:93739}, a tour of the Horde's leaders"] = "{npc:4949}: {quest:93739}, Horde liderlerini tek tek ziyaret ettiğin bir tur",
	-- {npc:3230} Nazgrel
	["Speak with {npc:3230}, in Grommash Hold"] = "Grommash Hold'daki {npc:3230} ile konuş",
	-- {npc:3230} Nazgrel
	["Talk to {npc:3230}"] = "{npc:3230} ile konuş",
	-- {npc:10540} Vol'jin
	["Speak with {npc:10540}, in Grommash Hold"] = "Grommash Hold'daki {npc:10540} ile konuş",
	-- {npc:10540} Vol'jin
	["Talk to {npc:10540}"] = "{npc:10540} ile konuş",

	-- Step 21: Nazgrel
	-- {npc:3230} Nazgrel
	["{npc:3230}, in Grommash Hold"] = "{npc:3230}, Grommash Hold'da",

	-- Step 22: Thrall
	-- {npc:4949} Thrall · {item:14544} Lieutenant's Insignia · {area:817} Skull Rock · {quest:829} Neeru Fireblade · {zone:1454} Orgrimmar
	["{npc:4949}, on his throne in Grommash Hold, takes the {item:14544} from {area:817}. His next errand is only a word with {quest:829}, on this guide's last {zone:1454} walk."] = "Grommash Hold'da tahtında oturan {npc:4949}, {area:817} mağarasından getirdiğin {item:14544} eşyasını alır. Sonraki işi yalnızca {quest:829} ile kısa bir konuşmadır; bu rehberin son {zone:1454} turunda yapılır.",

	-- Step 23: Thrall
	-- {npc:4949} Thrall · {npc:3216} Neeru Fireblade · {zone:1454} Orgrimmar
	["{npc:4949} sits on his throne in Grommash Hold. His next errand is only a word with {npc:3216}, on this guide's last {zone:1454} walk."] = "{npc:4949}, Grommash Hold'da tahtında oturur. Sonraki işi yalnızca {npc:3216} ile kısa bir konuşmadır; bu rehberin son {zone:1454} turunda yapılır.",

	-- Step 24: Zeppelin to Undercity
	-- {zone:1458} Undercity
	["Zeppelin to {zone:1458}"] = "{zone:1458}'ye zeplin",

	-- Step 25: Brill
	-- {area:159} Brill · {npc:1738} Deathguard Terrence · {npc:1518} Apothecary Johaan · {npc:246152} Shari Stilwell
	["{area:159} is a short walk north up the road from the zeppelin towers: {npc:1738} stands by the road into town, {npc:1518} in the apothecary's house on the west side of the square; Paladins: {npc:246152} trains you in town."] = "{area:159}, zeplin kulelerinden kuzeye giden yolda kısa bir yürüyüş mesafesindedir: {npc:1738} kasabaya giren yolun yanında, {npc:1518} meydanın batı tarafındaki eczacı evinde durur; Paladin'ler: {npc:246152} seni kasabada eğitir.",
	-- {npc:1518} Apothecary Johaan
	["{npc:1518}, inside"] = "{npc:1518}, içeride",
	-- {npc:246152} Shari Stilwell · {area:159} Brill
	["{npc:246152}, in {area:159}"] = "{npc:246152}, {area:159}'de",

	-- Step 26: Hadric Harlson
	-- {npc:1495} Deathguard Linnea · {npc:267009} Hadric Harlson
	["Back down the road past the zeppelin towers and east to {npc:1495}'s camp: {npc:267009} stands beside her."] = "Yoldan geri in, zeplin kulelerini geç ve doğuya, {npc:1495}'nın kampına git: {npc:267009} onun yanında durur.",

	-- Step 27: The Cult of the Damned
	-- {npc:267009} Hadric Harlson
	-- plural, as words: Dark Neophytes = {npc:267006} Dark Neophyte · Dark Enforcers = {npc:275437} Dark Enforcer · Necrotic Crystal Fragments = {item:275851} Necrotic Crystal Fragment
	["The cultists camp a short walk south-east of {npc:267009}. Dark Neophytes and Dark Enforcers drop the Necrotic Crystal Fragments; more fragments, black crystals, lie on the ground among the tents."] = "Tarikatçıların kampı {npc:267009}'un güneydoğusunda, kısa bir yürüyüş mesafesindedir. Dark Neophyte ve Dark Enforcer'lar Necrotic Crystal Fragment düşürür; daha fazla parça, yani siyah kristaller, çadırların arasında yerde durur.",

	-- Step 30: The Sepulcher
	-- {area:228} The Sepulcher · {npc:2226} Karos Razok
	["{area:228} is the Forsaken crypt-town in the middle of the forest. Everyone you need stands around the crypt entrance; {npc:2226}, the bat handler, is just east of it."] = "{area:228}, ormanın ortasındaki Forsaken mezar kasabasıdır. İhtiyacın olan herkes mezar girişinin etrafında durur; yarasa bakıcısı {npc:2226} girişin hemen doğusunda.",
	-- {npc:2226} Karos Razok · {npc:4556} Gordon Wendham · {zone:1458} Undercity
	["{npc:2226}: {npc:4556} in the {zone:1458}, at the end of this guide; no need to buy the flight"] = "{npc:2226}: bu rehberin sonunda {zone:1458}'deki {npc:4556}; uçuşu satın almana gerek yok",
	-- {npc:1952} High Executor Hadrec
	["{npc:1952}, below ground"] = "{npc:1952}, yer altında",
	-- {npc:1937} Apothecary Renferrel
	["{npc:1937}: bear hearts from the Grizzled Bears all over the forest, the spiders' blood in the north-west hills later"] = "{npc:1937}: ayı kalpleri ormanın her yerindeki Grizzled Bear'lardan, örümcek kanı daha sonra kuzeybatı tepelerinde",

	-- Step 31: The Sepulcher
	-- {quest:264} Until Death Do Us Part · {object:24776} Yuriv's Tombstone
	["{quest:264} is handed in at {object:24776}, a grave a few steps south of the crypt entrance, not to a person."] = "{quest:264} görevi bir kişiye değil, mezar girişinin birkaç adım güneyindeki bir mezar olan {object:24776} mezar taşına teslim edilir.",

	-- Step 32: Border Crossings
	-- {object:1627} Dalaran Crate
	-- plural, as words: Dalaran Apprentices = {npc:1867} Dalaran Apprentice
	["Follow the road south. The {object:1627} sits beside it, north of Pyrewood. Careful: Dalaran Apprentices (13) stand around the crate: pull them one at a time before you open it."] = "Yolu güneye takip et. {object:1627}, Pyrewood'un kuzeyinde yolun yanında durur. Dikkat: sandığın etrafında Dalaran Apprentice'ler (13) durur: açmadan önce onları teker teker çek.",

	-- Step 33: The Dead Field
	-- {area:228} The Sepulcher · {npc:1983} Nightlash · {area:240} The Dead Field
	["North of the {area:228}. {npc:1983} haunts the {area:240}: kill it, then walk across the field. Careful: {npc:1983} (14) rises once you have killed rot hide gnolls in the field: fight her with full health."] = "{area:228} kasabasının kuzeyi. {npc:1983} {area:240} alanında dolaşır: onu öldür, sonra tarlanın karşısına yürü. Dikkat: {npc:1983} (14), tarlada rot hide gnoll'ları öldürdükten sonra ortaya çıkar: onunla tam canla savaş.",

	-- Step 34: Malden's Orchard
	-- {area:238} Malden's Orchard
	["Follow the road north-east to the Yoricks' house at {area:238}."] = "Yolu kuzeydoğuya takip ederek {area:238} bahçesindeki Yorick'lerin evine git.",

	-- Step 35: Mottled Worgs
	-- plural, as words: Mottled Worgs = {npc:1766} Mottled Worg
	["Mottled Worgs"] = "Mottled Worgs",
	-- plural, as words: Mottled Worgs = {npc:1766} Mottled Worg
	["Mottled Worgs prowl the hills around the house."] = "Mottled Worg'lar evin etrafındaki tepelerde dolaşır.",

	-- Step 36: Escorting Erland
	-- {npc:1978} Deathstalker Erland · {npc:1950} Rane Yorick
	["{npc:1978} waits north-east of the house. Escort him back to {npc:1950}; worgs attack on the way."] = "{npc:1978} evin kuzeydoğusunda bekler. Ona eşlik ederek {npc:1950}'in yanına geri götür; yolda worg'lar saldırır.",
	-- {npc:1978} Deathstalker Erland
	["{npc:1978}, inside"] = "{npc:1978}, içeride",

	-- Step 39: The Sepulcher
	-- {npc:1938} Dalar Dawnweaver · {area:227} Valgan's Field
	["{npc:1938}: his books lie in the {area:227} farmhouse, on the walk north"] = "{npc:1938}: kitapları kuzeye giderken {area:227} çiftlik evinde",
	-- {npc:1937} Apothecary Renferrel · {zone:1458} Undercity
	["{npc:1937}: Zinge in the {zone:1458}, on the way to the zeppelin at the end"] = "{npc:1937}: {zone:1458}'deki Zinge, sondaki zeplin yolu üzerinde",
	["Allister's Ambermill Investigations is for the ride through Silverpine at 22; leave it."] = "Allister's Ambermill Investigations görevi 22. seviyede Silverpine'dan geçerken yapılır; şimdilik bırak.",

	-- Step 40: Valgan's Field farmhouse
	-- {area:227} Valgan's Field
	["{area:227} farmhouse"] = "{area:227} çiftlik evi",
	-- {area:227} Valgan's Field · {object:1571} Dusty Spellbooks · {npc:1770} Moonrage Darkrunner
	["On the road north, the farmhouse at {area:227}: go upstairs, the {object:1571} lie on the floor in the back room. Looting them brings a {npc:1770}."] = "Kuzeye giden yolda {area:227} alanındaki çiftlik evi: üst kata çık, {object:1571} arka odada yerde durur. Onları topladığında bir {npc:1770} gelir.",
	-- {object:1571} Dusty Spellbooks
	["{object:1571}; upstairs"] = "{object:1571}; üst katta",

	-- Step 41: Quinn Yorick
	["North again to the Yoricks' house."] = "Yeniden kuzeye, Yorick'lerin evine.",
	-- {npc:1951} Quinn Yorick
	["{npc:1951}, inside"] = "{npc:1951}, içeride",

	-- Step 42: Vile Fin murlocs
	["Vile Fin murlocs"] = "Vile Fin murloc'ları",
	-- plural, as words: Vile Fin Shredders = {npc:1767} Vile Fin Shredder
	["Follow the lake shore south-east from the Yoricks' house: the Vile Fin Shredders and Tidehunters along it drop the murloc eyes."] = "Yorick'lerin evinden göl kıyısını güneydoğuya takip et: kıyıdaki Vile Fin Shredder ve Tidehunter'lar murloc gözlerini düşürür.",

	-- Step 43: The Decrepit Ferry
	-- {object:1593} Corpse Laden Boat
	["Follow the lake shore south from the murlocs: the {object:1593} lies at the ferry landing."] = "Murloc'lardan göl kıyısını güneye takip et: {object:1593} feribot iskelesinde durur.",

	-- Step 44: The Sepulcher
	-- {area:228} The Sepulcher
	["From the ferry back west up the road to the {area:228}."] = "Feribottan yolu batıya takip ederek {area:228} kasabasına geri dön.",
	-- {npc:1937} Apothecary Renferrel
	["{npc:1937}: for Quinn, on the road north at the end"] = "{npc:1937}: Quinn için, sonda kuzeye giden yolda",
	-- {npc:1938} Dalar Dawnweaver
	["{npc:1938}, just north of Allister"] = "{npc:1938}, Allister'ın hemen kuzeyinde",
	-- {npc:1952} High Executor Hadrec · {npc:1499} Magistrate Sevren · {area:159} Brill
	-- was: ["{npc:1499} in {area:159}, on the way to the zeppelin at the end"] = "{area:159}'deki {npc:1499}, sondaki zeplin yolu üzerinde"
	["{npc:1952}, below ground: for {npc:1499} in {area:159}, on the way to the zeppelin at the end"] = "{npc:1952}, yeraltında: {area:159} kasabasındaki {npc:1499} için, sondaki zeplin yolu üzerinde",

	-- Step 45: North-west hills
	["North-west hills"] = "Kuzeybatı tepeleri",
	-- {area:228} The Sepulcher · {item:3254} Skittering Blood
	-- plural, as words: Moonrage Gluttons = {npc:1779} Moonrage Glutton · Moss Stalkers = {npc:1780} Moss Stalker · Mist Creepers = {npc:1781} Mist Creeper · Giant Grizzled Bears = {npc:1797} Giant Grizzled Bear
	["North-west of the {area:228} the Moonrage Gluttons and Darksouls roam the hills between the road and the lake; their shackles drop from them. Past them, farther north-west, Moss Stalkers and Mist Creepers bleed the {item:3254}, and Giant Grizzled Bears roam among them for the hearts (any Grizzled Bear in the forest drops one)."] = "{area:228} kasabasının kuzeybatısında Moonrage Glutton ve Darksoul'lar yol ile göl arasındaki tepelerde dolaşır; prangalar onlardan düşer. Onları geçince, daha kuzeybatıda Moss Stalker ve Mist Creeper'lardan {item:3254} çıkar; kalpler için aralarında Giant Grizzled Bear'lar dolaşır (ormandaki her Grizzled Bear bir kalp düşürür).",
	-- {item:3156} Glutton Shackle
	-- plural, as words: Moonrage Gluttons = {npc:1779} Moonrage Glutton
	["{item:3156}, from the Moonrage Gluttons"] = "{item:3156}, Moonrage Glutton'lardan",
	-- {item:3157} Darksoul Shackle
	-- plural, as words: Moonrage Darksouls = {npc:1782} Moonrage Darksoul
	["{item:3157}, from the Moonrage Darksouls"] = "{item:3157}, Moonrage Darksoul'lardan",
	-- {item:3254} Skittering Blood
	-- plural, as words: Moss Stalkers = {npc:1780} Moss Stalker · Mist Creepers = {npc:1781} Mist Creeper
	["{item:3254}, from the Moss Stalkers and Mist Creepers"] = "{item:3254}, Moss Stalker ve Mist Creeper'lardan",

	-- Step 46: The Sepulcher
	-- {area:228} The Sepulcher
	["Back south-east to the {area:228}."] = "Güneydoğuya, {area:228} kasabasına geri dön.",

	-- Step 47: The Ivar Patch
	-- {zone:1420} Tirisfal Glades · {area:238} Malden's Orchard · {quest:425} Ivar the Foul
	["Take the road north toward {zone:1420}: the Yoricks' house at {area:238} is on the way. {quest:425} lurks a short walk west of it."] = "{zone:1420} yönünde kuzeye giden yolu tut: {area:238} bahçesindeki Yorick'lerin evi yol üstündedir. {quest:425}, evin kısa bir yürüyüş batısında pusuda bekler.",
	["Inside"] = "İçeride",

	-- Step 49: Magistrate Sevren
	-- {area:159} Brill · {npc:1499} Magistrate Sevren
	["{area:159} is a short walk north up the road from the zeppelin towers; {npc:1499} is in the town hall."] = "{area:159}, zeplin kulelerinden kuzeye giden yolda kısa bir yürüyüş mesafesindedir; {npc:1499} belediye binasında.",

	-- Step 51: The Undercity
	-- {object:1661} The Undercity · {area:153} Ruins of Lordaeron · {npc:2050} Raleigh Andrean · {npc:7683} Alessandro Luca · {npc:11044} Doctor Martin Felben · {npc:5204} Apothecary Zinge · {npc:2055} Master Apothecary Faranell
	["{object:1661} lies under the {area:153}, beside the zeppelin towers. {npc:2050} stands at the inn by the way down; {npc:7683} on the way down to the Apothecarium, where {npc:11044} and {npc:5204} stand beside {npc:2055}."] = "{object:1661}, zeplin kulelerinin yanındaki {area:153} altında yer alır. {npc:2050} aşağı inen yoldaki handa durur; {npc:7683} Apothecarium'a inen yolda, orada {npc:11044} ve {npc:5204}, {npc:2055}'in yanında durur.",
	-- {npc:4556} Gordon Wendham
	["{npc:4556}, the weapon merchant beside the bat handler"] = "Yarasa bakıcısının yanındaki silah satıcısı {npc:4556}",
	-- {npc:4551} Michael Garrett
	["{npc:4551}, the bat handler"] = "Yarasa bakıcısı {npc:4551}",
	-- {npc:4551} Michael Garrett · {item:16210} Gordon's Crate · {area:228} The Sepulcher
	["{npc:4551}: keep {item:16210}, Podrig takes it on the next stop at the {area:228}, at 22"] = "{npc:4551}: {item:16210} eşyasını sakla, Podrig onu 22. seviyede bir sonraki durakta, {area:228} kasabasında alır",
	-- {npc:11044} Doctor Martin Felben
	["{npc:11044}, in the Apothecarium"] = "{npc:11044}, Apothecarium'da",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}, in the Apothecarium"] = "{npc:5204}, Apothecarium'da",
	-- {npc:2055} Master Apothecary Faranell
	["{npc:2055}, beside Zinge"] = "{npc:2055}, Zinge ile yan yana",
	-- {npc:5204} Apothecary Zinge
	["{npc:5204}: Helbrim at the Crossroads, in the next guide"] = "{npc:5204}: Crossroads'taki Helbrim, sonraki rehberde",
	-- {npc:260093} Garen Largo · {area:1497} Undercity
	["{npc:260093}, the {area:1497}'s paladin trainer"] = "{npc:260093}, {area:1497} şehrinin Paladin eğitmeni",

	-- Step 52: Brom Killian
	-- {npc:4598} Brom Killian · {zone:1458} Undercity
	["{npc:4598}, the mining trainer, works in the {zone:1458}."] = "Mining eğitmeni {npc:4598}, {zone:1458}'de çalışır.",
	-- {npc:4598} Brom Killian · {npc:265812} Eleanor Shackleton
	["{npc:4598}: Camping 101, from {npc:265812}'s campfire in Tirisfal"] = "{npc:4598}: Camping 101, Tirisfal'daki {npc:265812}'ın kamp ateşinden",

	-- Step 53: Basil Frye
	-- {npc:4605} Basil Frye · {zone:1458} Undercity
	["{npc:4605}, the blacksmithing trainer, works in the {zone:1458}."] = "Blacksmithing eğitmeni {npc:4605}, {zone:1458}'de çalışır.",
	-- {npc:4605} Basil Frye · {npc:265812} Eleanor Shackleton
	["{npc:4605}: Camping 101, from {npc:265812}'s campfire in Tirisfal"] = "{npc:4605}: Camping 101, Tirisfal'daki {npc:265812}'ın kamp ateşinden",

	-- Step 54: Graham Van Talen
	-- {npc:4586} Graham Van Talen · {zone:1458} Undercity
	["{npc:4586}, the engineering trainer, works in the {zone:1458}."] = "Engineering eğitmeni {npc:4586}, {zone:1458}'de çalışır.",
	-- {npc:4586} Graham Van Talen · {npc:265812} Eleanor Shackleton
	["{npc:4586}: Camping 101, from {npc:265812}'s campfire in Tirisfal"] = "{npc:4586}: Camping 101, Tirisfal'daki {npc:265812}'ın kamp ateşinden",

	-- Step 55: Lady Sylvanas Windrunner
	-- {npc:10181} Lady Sylvanas Windrunner · {object:36126} Royal Quarter
	["{npc:10181} holds court in the {object:36126}."] = "{npc:10181}, {object:36126} içinde tahtında oturur.",
	-- {npc:10181} Lady Sylvanas Windrunner · {object:36126} Royal Quarter · {quest:93739} Exploring the Horde
	["Speak with {npc:10181}, in the {object:36126}: {quest:93739}"] = "{object:36126} içindeki {npc:10181} ile konuş: {quest:93739}",
	-- {npc:10181} Lady Sylvanas Windrunner
	["Talk to {npc:10181}"] = "{npc:10181} ile konuş",

	-- Step 56: Zeppelin to Orgrimmar
	-- {zone:1454} Orgrimmar
	["Zeppelin to {zone:1454}"] = "{zone:1454} zeplini",

	-- Step 57: Orgrimmar
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{zone:1454}, {object:172982}",

	-- Step 58: Valley of Strength
	-- {npc:268701} Thatog · {object:172982} Valley of Strength
	["Walk in through the main gate. {npc:268701} stands in the {object:172982}."] = "Ana kapıdan içeri gir. {npc:268701}, {object:172982} içinde durur.",

	-- Step 61: Neeru Fireblade
	-- {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {npc:3216} Neeru Fireblade · {npc:4949} Thrall
	["The {object:172960} is the canyon under the {object:172982}; {npc:3216} stands at its far end. Tell him what {npc:4949} found."] = "{object:172960}, {object:172982} altındaki kanyondur; {npc:3216} kanyonun en ucunda durur. {npc:4949}'ın bulduklarını ona anlat.",

	-- Step 62: Neeru Fireblade
	-- {area:2437} Ragefire Chasm · {object:172960} Cleft of Shadow · {object:172982} Valley of Strength · {npc:3216} Neeru Fireblade
	["For your {area:2437} run: the {object:172960} is the canyon under the {object:172982}; {npc:3216} stands at its far end, next to the {area:2437} portal."] = "{area:2437} zindanı için: {object:172960}, {object:172982} altındaki kanyondur; {npc:3216} kanyonun en ucunda, {area:2437} portalının yanında durur.",

	-- Step 63: Ragefire Chasm
	-- {area:2437} Ragefire Chasm · {object:172960} Cleft of Shadow · {npc:3216} Neeru Fireblade · {npc:11520} Taragaman the Hungerer · {npc:11518} Jergosh the Invoker · {quest:5726} Hidden Enemies
	["{area:2437} is a dungeon for a group of five, about levels 13 to 18, and a full run takes 30 to 45 minutes. Its portal is in the {object:172960}, beside {npc:3216}.\nInside: past Oggleflint and his troggs, {npc:11520} waits in the lava cave and drops his heart. {npc:11518} and Bazzalan, further in, are for {quest:5726}' Ragefire part, which this route leaves out."] = "{area:2437}, beş kişilik bir grup için, yaklaşık 13-18. seviyelere yönelik bir zindandır; tam bir tur 30 ila 45 dakika sürer. Portalı {object:172960} içinde, {npc:3216}'in yanındadır.\nİçeride: Oggleflint ve trogg'larını geçince {npc:11520} lav mağarasında bekler ve kalbini düşürür. Daha içerideki {npc:11518} ve Bazzalan, {quest:5726} görevinin Ragefire kısmı içindir; bu rota o kısmı dışarıda bırakır.",

	-- Step 64: Neeru Fireblade
	-- {npc:3216} Neeru Fireblade
	["Back out through the portal: {npc:3216} stands beside it."] = "Portaldan geri çık: {npc:3216} portalın yanında durur.",

	-- Step 68: Sayoc
	-- {spell:197} Two-Handed Axes · {npc:11868} Sayoc · {object:172958} Valley of Honor
	["While you're here: learn {spell:197} from {npc:11868} ({object:172958}, 10 silver); two-handers level a Paladin fastest."] = "Buradayken {spell:197} becerisini {npc:11868} adlı eğitmenden öğren ({object:172958}, 10 gümüş); Paladin en hızlı iki elli silahla seviye atlar.",

	-- Step 70: Valley of Wisdom
	-- {npc:268684} Thra · {npc:268682} Migi · {object:172957} Valley of Wisdom · {area:362} Razor Hill · {area:379} Far Watch Post
	-- plural, as words: Smooth Boulders = {item:277952} Smooth Boulder
	["{npc:268684} and {npc:268682} sit behind Grommash Hold in the {object:172957}; the Smooth Boulders lie around them. The next guide walks from here to {area:362}, then {area:379} and the Crossroads."] = "{npc:268684} ve {npc:268682}, {object:172957} içinde Grommash Hold'un arkasında oturur; Smooth Boulders etraflarında yerde durur. Sonraki rehber buradan {area:362} kasabasına, sonra {area:379} karakoluna ve Crossroads'a yürür.",

	-- Step 71: Thrall
	-- {npc:4949} Thrall · {npc:268684} Thra · {npc:268682} Migi
	["{npc:4949} waits in Grommash Hold, beside {npc:268684} and {npc:268682}."] = "{npc:4949} Grommash Hold'da bekler; {npc:268684} ve {npc:268682} hemen yanındadır.",

	-- Step 72: Zor Lonetree
	-- {npc:4047} Zor Lonetree · {npc:4049} Seereth Stonebreak
	["{npc:4047}: {npc:4049}, on the road into Stonetalon in the next guide"] = "{npc:4047}: {npc:4049}, sonraki rehberde Stonetalon'a giden yolda",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["{npc:1499} in {area:159}, on the way to the zeppelin at the end"] = "{area:159}'deki {npc:1499}, sondaki zeplin yolu üzerinde",
}
