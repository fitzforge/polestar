-- Turkish (trTR): the guide forever/horde/40-50/01-stranglethorn-vale (forever/horde/40-50/01-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}'a uç",

	-- Step 2: Grom'gol Base Camp
	-- {npc:5814} Innkeeper Thulbek
	["{npc:5814}, by the flight master: hearth back here after the trainer trip at 40"] = "Uçuş ustasının yanındaki {npc:5814}: 40. seviyedeki eğitmen yolculuğundan sonra Hearthstone ile buraya dönersin",
	-- {object:2076} Bubbling Cauldron · {npc:2519} Kin'weelay · {quest:1261} Marg Speaks · {npc:4791} Nazeer Bloodpike · {area:496} Brackenwall Village
	["the {object:2076} beside {npc:2519}: {quest:1261}, for {npc:4791} in {area:496} on the Dustwallow guide, where the crabs drop the pendant"] = "{npc:2519}'in yanındaki {object:2076}: {quest:1261} görevi, Dustwallow rehberinde {area:496} köyündeki {npc:4791} için; kolyeyi orada yengeçler düşürüyor",
	-- {npc:2497} Nimboya · {quest:2932} Grim Message · {zone:1425} Hinterlands
	["{npc:2497}: {quest:2932}, for the {zone:1425}, around level 48"] = "{npc:2497}: {quest:2932} görevi, {zone:1425} için, 48. seviye civarında",
	-- {npc:2465} Far Seer Mok'thardin · {quest:570} Mok'thardin's Enchantment
	["{npc:2465}: {quest:570} (deferred from 30-40/03 to run on-level)"] = "",
	-- {npc:2497} Nimboya · {quest:582} Headhunting
	["{npc:2497}: {quest:582} (deferred from 30-40/03 to run on-level)"] = "",
	-- {npc:2519} Kin'weelay · {quest:596} Bloody Bone Necklaces
	["{npc:2519}: {quest:596} (deferred from 30-40/03 to run on-level)"] = "",
	-- {npc:1148} Nerrist · {quest:97453} Weed Whacked
	["{npc:1148}: {quest:97453} (deferred from 30-40/03 to run on-level)"] = "",

	-- Step 3: Kin'weelay: The Gurubashi Legends of Old
	-- {npc:2519} Kin'weelay
	["{npc:2519}: catch-up if not completed in 30-40/05"] = "",

	-- Step 4: Kin'weelay: Locating the Lost City
	-- {npc:2519} Kin'weelay · {area:104} Vile Reef · {object:3202} Grom'gol
	-- was: ["{npc:2519}: the cavern entrance under the {area:104}, west of the camp"] = "{npc:2519}: kampın batısında, {area:104} altındaki mağara girişi"
	["{npc:2519}: the cavern entrance under the {area:104}, west of {object:3202}"] = "",

	-- Step 5: The Vile Reef
	-- {quest:95770} Locating the Lost City · {object:3202} Grom'gol · {area:104} Vile Reef
	-- was: ["{quest:95770}: west of {object:3202}, swim out over the {area:104} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now: the jungle stalkers are south along the coast."] = "{quest:95770} görevi: {object:3202}'un batısında, {area:104} üzerine yüz ve resifteki mağara girişine dal; girişi bulduğunda görev tamamlanıyor. Mağarayı şimdilik bırak: jungle stalker'lar kıyı boyunca güneyde."
	["{quest:95770}: west of {object:3202}, swim out over the {area:104} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now."] = "",
	-- {area:16550} Drowned City
	["the {area:16550}'s entrance, underwater"] = "{area:16550} girişi, su altında",

	-- Step 6: Northern Stranglethorn: Bloodscalps, Weeds and Shadowmaw
	["Northern Stranglethorn: Bloodscalps, Weeds and Shadowmaw"] = "",
	-- {object:3202} Grom'gol
	-- plural, as words: Bloodscalp Headhunters = {npc:671} Bloodscalp Headhunter · Carnivorous Weeds = {npc:269175} Carnivorous Weed · Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Clear the deferred 36-38 northern Stranglethorn quests on-level before heading south: Bloodscalp Headhunters along the southern edge of Zul'Kunda, Carnivorous Weeds west of Mosh'Ogg, and Shadowmaw Panthers and Tigresses south-east of {object:3202}."] = "",

	-- Step 7: Zul'Kunda: Fall of Gurubashi
	-- {object:52} Fall of Gurubashi
	["Zul'Kunda: {object:52}"] = "",
	-- {object:52} Fall of Gurubashi
	["from the {object:52}, in the ruins"] = "harabelerdeki {object:52} üzerinden",

	-- Step 8: Shadowmaw Panthers
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Shadowmaw Panthers"] = "Shadowmaw Panther'lar",
	-- {quest:192} Panther Mastery · {object:3202} Grom'gol
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther · Elder Shadowmaw Panthers = {npc:1713} Elder Shadowmaw Panther
	["{quest:192} is still open: finish the Shadowmaw Panthers (37-38) in the same hills north-east of {object:3202}. They use Sneak, so they show only when you are close: pull them one at a time, and leave the Elder Shadowmaw Panthers (42-43) alone."] = "",

	-- Step 9: Lashtail Raptors
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["Lashtail Raptors"] = "Lashtail Raptor'lar",
	-- {quest:195} Raptor Mastery · {object:3202} Grom'gol
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["{quest:195} is still open: the Lashtail Raptors (35-36) hunt the jungle between {object:3202} and Nesingwary's camp, on your way north."] = "{quest:195} görevi hâlâ açık: Lashtail Raptor'lar (35-36), kuzeye giderken {object:3202} ile Nesingwary'nin kampı arasındaki ormanda avlanıyor.",

	-- Step 10: Nesingwary's camp: Raptor Mastery
	-- {quest:195} Raptor Mastery
	["Nesingwary's camp: {quest:195}"] = "",
	-- {npc:715} Hemet Nesingwary
	["{npc:715} (catch-up if not handed in on 30-40/05)"] = "",

	-- Step 11: Nesingwary's camp
	["Nesingwary's camp"] = "Nesingwary'nin kampı",
	["Head north up the road; the hunters camp on the hill above the river."] = "Yoldan kuzeye git; avcılar nehrin üstündeki tepede kamp kurmuş.",

	-- Step 12: Sin'Dall
	-- {npc:729} Sin'Dall · {npc:717} Ajeck Rouack
	["{npc:729}, the tiger {npc:717} sent you after on your last visit, prowls the hilltop just south-west of the camp."] = "{npc:717}'ın geçen ziyaretinde seni peşine gönderdiği kaplan {npc:729}, kampın hemen güneybatısındaki tepenin üstünde dolaşıyor.",

	-- Step 15: Nesingwary's camp
	["You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it."] = "Rotanın buraya önceki ziyaretinde bunu kaçırdın: şimdi ilk sırada. Kısa sürer ve sonraki görevleri açar.",

	-- Step 16: The Green Hills of Stranglethorn
	-- {npc:716} Barnil Stonepot · {quest:338} The Green Hills of Stranglethorn
	["{npc:716} collects the pages of {quest:338}: the trolls of the vale drop them now and then. Take his quest; each chapter he takes once you have all its pages."] = "{npc:716}, {quest:338} kitabının sayfalarını topluyor: vadinin trolleri ara sıra düşürüyor. Görevini al; tüm sayfalarını topladığın her bölümü teslim alıyor.",

	-- Step 17: Chapter I
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter I is in your bags"] = "{npc:716}: I. bölümün tüm sayfaları çantanda",

	-- Step 18: Chapter II
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter II is in your bags"] = "{npc:716}: II. bölümün tüm sayfaları çantanda",

	-- Step 19: Chapter III
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter III is in your bags"] = "{npc:716}: III. bölümün tüm sayfaları çantanda",

	-- Step 20: Chapter IV
	-- {npc:716} Barnil Stonepot
	["{npc:716}: every page of chapter IV is in your bags"] = "{npc:716}: IV. bölümün tüm sayfaları çantanda",

	-- Step 21: The Green Hills of Stranglethorn
	-- {npc:716} Barnil Stonepot
	["{npc:716}: the four chapters"] = "{npc:716}: dört bölüm",

	-- Step 22: Grom'gol Base Camp: northern hand-ins
	-- {area:117} Grom'gol Base Camp
	["{area:117}: northern hand-ins"] = "",
	-- {npc:2497} Nimboya · {quest:584} Bloodscalp Clan Heads · {npc:1061} Gan'zulah · {object:3202} Grom'gol
	["{npc:2497}: {quest:584} ({npc:1061} 41 waits for 40-50/02's {object:3202} landing at 42.5+)"] = "",
	-- {npc:2519} Kin'weelay · {quest:598} Split Bone Necklace
	["{npc:2519}: {quest:598}, the northern Skullsplitter ruins later in this guide"] = "",
	-- {npc:2465} Far Seer Mok'thardin
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["{npc:2465}: Jungle Stalkers next"] = "",

	-- Step 25: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "{area:35}'e uç",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202} uçuş ustası",

	-- Step 26: Drizzlik
	-- {npc:2495} Drizzlik
	["{npc:2495}'s shop is in the building east of the inn."] = "{npc:2495} adlı satıcının dükkânı hanın doğusundaki binada.",
	-- {npc:2495} Drizzlik
	["{npc:2495}: the Snapjaw skins gathered earlier; inside"] = "{npc:2495}: daha önce topladığın Snapjaw derileri; içeride",

	-- Step 27: Booty Bay
	-- {area:35} Booty Bay
	["Gringer, the flight master, waits on {area:35}'s upper deck. The quest givers stand on the boardwalks around the harbour and in the inn."] = "Uçuş ustası Gringer, {area:35}'in üst güvertesinde bekliyor. Görev verenler limanın çevresindeki tahta iskelelerde ve handa duruyor.",
	-- {npc:2495} Drizzlik · {npc:2635} Elder Saltwater Crocolisk · {object:3202} Grom'gol
	["{npc:2495}: the {npc:2635} suns on the coast north of {object:3202} (optional)"] = "",

	-- Step 28: Kebok
	-- {npc:737} Kebok
	["{npc:737} stands upstairs, beside the flight master."] = "{npc:737} üst katta, uçuş ustasının yanında duruyor.",
	-- {npc:737} Kebok
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["{npc:737}: the Tumbled Crystals from the earlier Stranglethorn guide"] = "{npc:737}: önceki Stranglethorn rehberinden Tumbled Crystal'lar",

	-- Step 29: Kebok
	-- {npc:737} Kebok
	["{npc:737}, upstairs, has his next errand now: the Skullsplitter tusks come from the trolls of Zul'Mamwe, later on this loop."] = "Üst kattaki {npc:737} artık sıradaki işini veriyor: Skullsplitter dişleri bu turun ilerisinde Zul'Mamwe trollerinden düşüyor.",
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, üst katta",

	-- Step 30: Krazek: Rumors for Kravel
	-- {npc:773} Krazek · {npc:4452} Kravel Koalbeard · {area:2240} Mirage Raceway · {zone:1444} Feralas · {zone:1446} Tanaris
	["{npc:773}, upstairs in the inn, sends word back to {npc:4452} at the {area:2240} (handed in on the {zone:1444} & {zone:1446} guide's raceway stop)."] = "",

	-- Step 31: Booty Bay
	-- {npc:4631} Wharfmaster Lozgil
	["{npc:4631}, on the docks: Gazlowe's letter, if you carry it"] = "{npc:4631}, rıhtımda: üzerindeyse Gazlowe'un mektubu",
	-- {npc:4631} Wharfmaster Lozgil · {quest:97332} Twice Misplaced Trust · {npc:259961} Wharfmaster Whizzbuzz · {area:16727} Powderfuse Port · {zone:2548} Riverglades
	["{npc:4631}: {quest:97332}, after Zimmix's rescue; the package goes to {npc:259961} at {area:16727}, in the {zone:2548} guide"] = "{npc:4631}: {quest:97332} görevi, Zimmix'in kurtarılmasından sonra; paket {zone:2548} rehberinde {area:16727}'taki {npc:259961}'a gidiyor",
	["\"Sea Wolf\" MacKinley, on the top floor"] = "\"Sea Wolf\" MacKinley, en üst katta",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, on the balcony beside MacKinley"] = "{npc:2496}, balkonda MacKinley'nin yanında",
	-- {npc:2496} Baron Revilgaz · {area:37} Lake Nazferiti
	["{npc:2496}: Cozzle's footlocker is in his house by {area:37}, on your way north to Nesingwary"] = "{npc:2496}: Cozzle'ın sandığı, kuzeye Nesingwary'ye giderken yol üzerinde {area:37} kıyısındaki evinde",
	["Inside"] = "İçeride",

	-- Step 32: Bloodsail Correspondence
	-- {area:35} Booty Bay
	["Leave town by the tunnel; the note lies in the pirates' cove just north of {area:35}."] = "Tünelden geçerek kasabadan çık; not, {area:35}'in hemen kuzeyindeki korsan koyunda.",

	-- Step 34: Jungle Stalkers
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["Jungle Stalkers"] = "Jungle Stalkers",
	-- {area:35} Booty Bay · {object:3202} Grom'gol · {npc:715} Hemet Nesingwary · {npc:730} Tethis · {quest:196} Raptor Mastery
	-- plural, as words: Jungle Stalkers = {npc:687} Jungle Stalker
	["North out of {area:35} and west of the road, the Jungle Stalkers (40-41) hunt the coast south of {object:3202}: take them for both Mok'thardin and {npc:715} in one pass. Pull one at a time and rest between fights.\nCareful: {npc:730}, a level 43 elite raptor, roams among the stalkers: leave him for {quest:196}'s group step."] = "",
	-- was: ["The naga explorers on the coast south of here (43-44) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 45."] = "Buranın güneyindeki kıyıda bulunan naga kâşifleri (43-44) Bloads ve Mok'thardin için: iki görevi de yaklaşık 45. seviyedeki Stranglethorn durağına kadar elinde tut."
	["The naga explorers on the coast south of here (42-43) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 43."] = "",

	-- Step 36: Venture Co. mine
	["Venture Co. mine"] = "Venture Co. madeni",
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["East of the road, the goblins of the Venture Co. dig at the mine; work the Strip Miners (40-41) on the western slope and leave the level 42 Foremen and Surveyors further inside.\nCareful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp."] = "",

	-- Step 37: Foreman Cozzle's house
	-- {npc:4723} Foreman Cozzle
	["{npc:4723}'s house"] = "{npc:4723}'ın evi",
	-- {npc:4723} Foreman Cozzle · {area:37} Lake Nazferiti
	-- plural, as words: Venture Co. Agents = {npc:260429} Venture Co. Agent
	-- was: ["On the way north, a short way east of the road: {npc:4723}'s house stands on the north shore of {area:37}. {npc:4723} (38) carries the key to his footlocker, inside the house; the Venture Co. Agents (39) stand in and around it: pull them one at a time. Then on north-west to Nesingwary's camp."] = "Kuzeye giderken, yolun biraz doğusunda: {npc:4723}'ın evi {area:37} gölünün kuzey kıyısında. {npc:4723} (38), evin içindeki sandığının anahtarını taşıyor; Venture Co. Agent'lar (39) evin içinde ve çevresinde duruyor: tek tek çek. Sonra kuzeybatıya, Nesingwary'nin kampına devam et."
	["North-east of Grom'gol: {npc:4723}'s house stands on the north shore of {area:37}. {npc:4723} (38) carries the key to his footlocker, inside the house; the Venture Co. Agents (39) stand in and around it: pull them one at a time."] = "",
	-- {object:20691} Cozzle's Footlocker
	["{object:20691}, inside the house"] = "{object:20691}, evin içinde",

	-- Step 38: Mistvale gorillas
	["Mistvale gorillas"] = "Mistvale gorilleri",
	-- {area:1737} Mistvale Valley · {quest:348} Stranglethorn Fever · {zone:2548} Riverglades
	-- plural, as words: Elder Mistvale Gorillas = {npc:1557} Elder Mistvale Gorilla
	["South of Grom'gol into {area:1737}: the Elder Mistvale Gorillas (40-41) roam around Unbagwa and drop both the sinew and the giblets. Any of them can drop a fang: if you will take {quest:348} with a group, keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop after the {zone:2548}.\nCareful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time."] = "",
	-- {quest:348} Stranglethorn Fever
	["Keep fangs from these same elders for Unbagwa ({quest:348}, with a group)."] = "Unbagwa için de aynı yaşlı gorillerden diş sakla ({quest:348}, grupla).",

	-- Step 39: Booty Bay
	-- {area:35} Booty Bay
	["Head south to {area:35}. Shaky Phillipe waits on the docks."] = "Güneye, {area:35}'e git. Shaky Phillipe rıhtımda bekliyor.",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, on the balcony"] = "{npc:2496}, balkonda",
	-- {npc:2496} Baron Revilgaz · {area:2240} Mirage Raceway · {zone:1444} Feralas · {zone:1446} Tanaris
	["{npc:2496}: for Pozzik at the {area:2240}, on the {zone:1444} & {zone:1446} guide's way"] = "{npc:2496}: {zone:1444} ve {zone:1446} rehberinin yolu üzerinde, {area:2240}'deki Pozzik için",
	-- {npc:737} Kebok
	["{npc:737}, upstairs: the tusks come from the Skullsplitters, later on this loop"] = "{npc:737}, üst katta: dişler bu turun ilerisinde Skullsplitter'lardan geliyor",
	-- {zone:2548} Riverglades
	-- was: ["MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop at about 45"] = "MacKinley: görevi elinde tut, hayalet korsanlar (43-44) yaklaşık 45. seviyedeki Stranglethorn durağına kalıyor"
	["MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop after the {zone:2548}"] = "",
	-- {npc:2493} Dizzy One-Eye · {area:43} Wild Shore · {zone:2548} Riverglades
	["{npc:2493}: keep it for the {area:43} after the {zone:2548}"] = "",
	-- {npc:2487} Fleet Master Seahorn · {area:43} Wild Shore · {zone:2548} Riverglades
	["{npc:2487}: keep it for the {area:43} after the {zone:2548}"] = "",
	-- {npc:2488} Deeg · {area:43} Wild Shore · {zone:2548} Riverglades
	["{npc:2488}, on the top floor: keep it for the {area:43} after the {zone:2548}"] = "",

	-- Step 40: Whiskey Slim and Fin Fizracket
	-- {npc:2491} Whiskey Slim · {npc:2486} Fin Fizracket
	["{npc:2491} and {npc:2486}"] = "{npc:2491} ve {npc:2486}",
	-- {npc:2491} Whiskey Slim · {zone:1444} Feralas · {zone:1446} Tanaris · {area:35} Booty Bay
	["{npc:2491}, in the inn, and \"Sea Wolf\" MacKinley, on the top floor, offer these quests from level 40: pick them up now. Under 40, the {zone:1444} & {zone:1446} guide's {area:35} stop offers them again."] = "Handaki {npc:2491} ve en üst kattaki \"Sea Wolf\" MacKinley bu görevleri 40. seviyeden itibaren veriyor: şimdi al. 40'ın altındaysan {zone:1444} ve {zone:1446} rehberinin {area:35} durağı onları yeniden sunuyor.",
	-- {npc:2491} Whiskey Slim · {zone:1425} Hinterlands
	["{npc:2491}, in the inn: his bottles wash up on the {zone:1425} coast, around level 48"] = "{npc:2491}, handa: şişeleri 48. seviye civarında {zone:1425} kıyısına vuruyor",
	-- {quest:2872} Stoley's Debt · {zone:1446} Tanaris
	["MacKinley, on the top floor: {quest:2872}, for Stoley in {zone:1446}"] = "MacKinley, en üst katta: {quest:2872} görevi, {zone:1446} bölgesindeki Stoley için",

	-- Step 41: Fin Fizracket
	-- {quest:348} Stranglethorn Fever · {npc:1449} Witch Doctor Unbagwa · {npc:1514} Mokk the Savage
	["Group quest: {quest:348} ends at {npc:1449} in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then {npc:1514} (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along."] = "Grup görevi: {quest:348} görevi Mistvale'deki {npc:1449}'ya teslim edilir. Ona on goril dişi ver; arka arkaya üç dalga goril (41-42), ardından {npc:1514} (44) çağırır. Oyuncuların kayıtlarında görevi başlatan 27 kişiden 12'si orada öldü. Yanında bir iki arkadaşın varsa al.",
	-- {npc:2486} Fin Fizracket · {zone:1444} Feralas · {object:3202} Grom'gol
	["{npc:2486}, beside the inn: Unbagwa's part on the {zone:1444} guide's {object:3202} stop"] = "{npc:2486}, hanın yanında: Unbagwa'nın kısmı {zone:1444} rehberinin {object:3202} durağında",

	-- Step 42: The Bloodsail ships
	["The Bloodsail ships"] = "Bloodsail gemileri",
	-- {quest:624} Cortello's Riddle · {area:43} Wild Shore · {zone:1435} Swamp of Sorrows · {zone:1445} Dustwallow Marsh · {zone:1425} Hinterlands
	["The scroll, {quest:624}, lies on the decks of the three ships off the {area:43}, crewed by pirates of 42-45 who come in pairs, with captains of 45-48: take it with a group. Its chain runs on through the {zone:1435}, {zone:1445} and the {zone:1425}."] = "{quest:624} görevinin parşömeni, {area:43} açığındaki üç geminin güvertelerinde; gemilerde çiftler hâlinde gelen 42-45. seviye korsanlar ve 45-48. seviye kaptanlar var: bir grupla al. Görev zinciri {zone:1435}, {zone:1445} ve {zone:1425} bölgelerinden geçerek devam ediyor.",
	-- {zone:1435} Swamp of Sorrows
	["for a later stop in the {zone:1435}"] = "{zone:1435} bölgesindeki sonraki bir durak için",

	-- Step 43: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly back to {object:3202}: Zul'Mamwe's Skullsplitters are just east of it."] = "{object:3202}'a geri uç: Zul'Mamwe'nin Skullsplitter'ları hemen doğusunda.",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- Step 45: Zul'Mamwe
	["Zul'Mamwe"] = "Zul'Mamwe",
	["The warriors in the northern ruins (39-40) drop both tusks and necklaces. Pull from the edge; leave the chief and his two guards to the south alone."] = "Kuzey harabelerindeki savaşçılar (39-40) hem diş hem kolye düşürüyor. Kenardan çek; güneydeki şefe ve iki muhafızına dokunma.",

	-- Step 46: Kin'weelay
	-- {object:3202} Grom'gol
	["Head west to {object:3202}."] = "Batıya, {object:3202}'a git.",

	-- Step 47: Grom'gol Base Camp
	-- {npc:2464} Commander Aggro'gosh · {npc:256418} Krom'rosh · {area:16743} Rog'mar · {zone:2548} Riverglades
	["{npc:2464}: for {npc:256418} in {area:16743}, the {zone:2548}' Horde fort, in the next guide"] = "{npc:2464}: sonraki rehberde, {zone:2548} bölgesindeki Horde kalesi {area:16743}'daki {npc:256418} için",
	-- {quest:584} Bloodscalp Clan Heads · {quest:570} Mok'thardin's Enchantment · {quest:621} Zanzil's Secret · {npc:737} Kebok · {area:35} Booty Bay · {zone:2548} Riverglades
	["Keep {quest:584} (584), {quest:570}, {quest:621} and {npc:737}'s tusks: Zul'Kunda's chiefs (41), Zanzil's camps, the naga coast and {area:35} come on your Stranglethorn stop after the {zone:2548}."] = "",

	-- Step 48: Riding at 40
	["Riding at 40"] = "40. seviyede binicilik",
	-- {zone:2548} Riverglades · {quest:97194} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {npc:4752} Kildar · {object:172958} Valley of Honor · {npc:3362} Ogunaro Wolfrunner · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97194}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to {zone:1454}: {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel (more wolves 20 gold each). Then hearth back to {object:3202}, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; Stranglethorn'dan sonraki {zone:2548} bölgesi de bineksiz uzun bir yürüyüş. İlk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97194} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al: {npc:4752}, Orc'lara {object:172958} içinde, {npc:3362}'ın kurt barınağının yanında öğretiyor (diğer kurtlar her biri 20 altın). Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse zeplini al. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1454}'dan geçiyor.",
	-- {quest:97194} Learning to Ride
	["{quest:97194}: take it as you train"] = "{quest:97194}: eğitim alırken bu görevi al",
	-- {npc:4752} Kildar
	["{npc:4752}, riding trainer"] = "{npc:4752}, binicilik eğitmeni",

	-- Step 49: Learning to Ride to Ogunaro Wolfrunner
	-- {quest:97194} Learning to Ride · {npc:3362} Ogunaro Wolfrunner
	["{quest:97194} to {npc:3362}"] = "{quest:97194} görevini {npc:3362}'a götür",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:97194} Learning to Ride
	["{npc:3362} takes {quest:97194} once you have trained, then gives you your first wolf for free through the next quest."] = "{npc:3362}, eğitimi aldıktan sonra {quest:97194} görevini teslim alır, sonra sıradaki görevle ilk kurdunu sana ücretsiz verir.",

	-- Step 50: Your free wolf
	["Your free wolf"] = "Ücretsiz kurdun",
	-- {npc:3362} Ogunaro Wolfrunner · {quest:96994} Your First Riding Wolf
	["{npc:3362}'s {quest:96994}: talk to each wolf on show, then go back to {npc:3362} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:3362}'ın {quest:96994} görevi: sergilenen her kurt ile konuş, sonra {npc:3362}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your wolf"] = "kurdunu seç",

	-- Step 51: Riding at 40
	-- {zone:2548} Riverglades · {quest:97200} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1411} Durotar · {area:367} Sen'jin Village · {npc:7953} Xar'Ti · {npc:7952} Zjolnir · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97200}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to {zone:1454} and go south down the {zone:1411} road to {area:367}: {npc:7953} teaches Trolls there, with {npc:7952}'s raptors (more colours 20 gold each). Then hearth back to {object:3202}, or take the zeppelin from {zone:1454} if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; Stranglethorn'dan sonraki {zone:2548} bölgesi de bineksiz uzun bir yürüyüş. İlk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97200} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al ve {zone:1411} yolundan güneye, {area:367} köyüne git: {npc:7953} orada Troll'lara öğretiyor; yanında {npc:7952}'in raptor'ları (diğer renkler her biri 20 altın) var. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse {zone:1454}'dan zeplini al. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1454}'dan geçiyor.",
	-- {quest:97200} Learning to Ride
	["{quest:97200}: take it as you train"] = "{quest:97200}: eğitim alırken bu görevi al",
	-- {npc:7953} Xar'Ti
	["{npc:7953}, riding trainer"] = "{npc:7953}, binicilik eğitmeni",

	-- Step 52: Learning to Ride to Zjolnir
	-- {quest:97200} Learning to Ride · {npc:7952} Zjolnir
	["{quest:97200} to {npc:7952}"] = "{quest:97200} görevini {npc:7952}'e götür",
	-- {npc:7952} Zjolnir · {quest:97200} Learning to Ride
	["{npc:7952} takes {quest:97200} once you have trained, then gives you your first raptor for free through the next quest."] = "{npc:7952}, eğitimi aldıktan sonra {quest:97200} görevini teslim alır, sonra sıradaki görevle ilk raptor'ını sana ücretsiz verir.",

	-- Step 53: Your free raptor
	["Your free raptor"] = "Ücretsiz raptor'un",
	-- {npc:7952} Zjolnir · {quest:96989} Your First Riding Raptor
	["{npc:7952}'s {quest:96989}: talk to each raptor on show, then go back to {npc:7952} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:7952}'in {quest:96989} görevi: sergilenen her raptor ile konuş, sonra {npc:7952}'e dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your raptor"] = "raptor'unu seç",

	-- Step 54: Riding at 40
	-- {zone:2548} Riverglades · {quest:97204} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {area:222} Bloodhoof Village · {npc:3690} Kar Stormsinger · {npc:3685} Harb Clawhoof · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97204}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to {zone:1454}, fly to {zone:1456} and ride down to {area:222}: {npc:3690} teaches Tauren there, with {npc:3685}'s kodos (more colours 20 gold each). Then hearth back to {object:3202}, or fly back to {zone:1454} for the {object:3202} zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1456} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; Stranglethorn'dan sonraki {zone:2548} bölgesi de bineksiz uzun bir yürüyüş. İlk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97204} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al, {zone:1456}'a uç ve aşağıya, {area:222} köyüne git: {npc:3690} orada Tauren'lere öğretiyor; yanında {npc:3685}'un kodoları (diğer renkler her biri 20 altın) var. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse {object:3202} zeplini için {zone:1454}'a geri uç. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1456}'tan geçiyor.",
	-- {quest:97204} Learning to Ride
	["{quest:97204}: take it as you train"] = "{quest:97204}: eğitim alırken bu görevi al",
	-- {npc:3690} Kar Stormsinger
	["{npc:3690}, riding trainer"] = "{npc:3690}, binicilik eğitmeni",

	-- Step 55: Learning to Ride to Harb Clawhoof
	-- {quest:97204} Learning to Ride · {npc:3685} Harb Clawhoof
	["{quest:97204} to {npc:3685}"] = "{quest:97204} görevini {npc:3685}'a götür",
	-- {npc:3685} Harb Clawhoof · {quest:97204} Learning to Ride
	["{npc:3685} takes {quest:97204} once you have trained, then gives you your first kodo for free through the next quest."] = "{npc:3685}, eğitimi aldıktan sonra {quest:97204} görevini teslim alır, sonra sıradaki görevle ilk kodonu sana ücretsiz verir.",

	-- Step 56: Your free kodo
	["Your free kodo"] = "Ücretsiz kodon",
	-- {npc:3685} Harb Clawhoof · {quest:96982} Your First Riding Kodo
	["{npc:3685}'s {quest:96982}: talk to each kodo on show, then go back to {npc:3685} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:3685}'un {quest:96982} görevi: sergilenen her kodo ile konuş, sonra {npc:3685}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your kodo"] = "kodonu seç",

	-- Step 57: Riding at 40
	-- {zone:2548} Riverglades · {npc:265756} Genn Fairweather · {quest:97018} Learning to Ride · {object:3202} Grom'gol · {zone:1454} Orgrimmar · {zone:1456} Thunder Bluff · {zone:2521} Zephras Isle · {area:17045} Skywatcher Plateau · {area:17684} Fairweather Stables · {area:16638} Valanaar · {zone:1444} Feralas
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first Galestrider is free: take {npc:265756}'s quest, {quest:97018}, as you train, then his mount quest. Take the zeppelin from {object:3202}'s tower to {zone:1454} and fly to {zone:1456}: the skyboat to {zone:2521} leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes, and {npc:265756} teaches Skyborne at the {area:17684} in {area:16638}. Then hearth back to {object:3202}, or go back to {zone:1454} for the {object:3202} zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; Stranglethorn'dan sonraki {zone:2548} bölgesi de bineksiz uzun bir yürüyüş. İlk Galestrider'ın ücretsiz: eğitim alırken {npc:265756}'ın {quest:97018} görevini al, sonra onun binek görevini al. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al ve {zone:1456}'a uç: {zone:2521}'a giden gök gemisi, {zone:1456}'ın kuzeyinde, {area:17045} platosunun güneyindeki uçurumlardan yaklaşık beş dakikada bir kalkıyor; {npc:265756} de Skyborne'lara {area:16638}'daki {area:17684} ahırında öğretiyor. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse {object:3202} zeplini için {zone:1454}'a dön. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1454}'dan geçiyor.",
	-- {npc:265756} Genn Fairweather · {area:17684} Fairweather Stables · {area:16638} Valanaar
	["{npc:265756}, riding trainer, at the {area:17684} in {area:16638}"] = "{npc:265756}, binicilik eğitmeni, {area:16638}'daki {area:17684} ahırında",

	-- Step 58: Riding at 40
	-- {zone:2548} Riverglades · {quest:97203} Learning to Ride · {object:3202} Grom'gol · {zone:1458} Undercity · {npc:4773} Velma Warnam · {area:159} Brill · {npc:4731} Zachariah Post · {zone:1444} Feralas · {zone:1446} Tanaris
	["Riding needs level 40 and costs 100 gold, and the {zone:2548} after Stranglethorn are a long walk without it. Your first mount is free: take the trainer's quest, {quest:97203}, as you train, then the mount quest at the stables beside the trainer. Take the zeppelin from {object:3202}'s tower to the {zone:1458}'s towers: {npc:4773} teaches the Forsaken in {area:159}, a short ride north, with {npc:4731}'s skeletal horses (more colours 20 gold each). Then hearth back to {object:3202}, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} & {zone:1446} guide passes the {zone:1458} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; Stranglethorn'dan sonraki {zone:2548} bölgesi de bineksiz uzun bir yürüyüş. İlk bineğin ücretsiz: eğitim alırken eğitmenin {quest:97203} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. {object:3202}'un kulesinden {zone:1458} şehrinin kulelerine giden zeplini al: {npc:4773}, Forsaken'lara biraz kuzeydeki {area:159}'de öğretiyor; yanında {npc:4731}'un iskelet atları (diğer renkler her biri 20 altın) var. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse zeplini al. Altının yetmiyor mu? Bu adımı atla: {zone:1444} ve {zone:1446} rehberi yaklaşık 45. seviyede yine {zone:1458} şehrinden geçiyor.",
	-- {quest:97203} Learning to Ride
	["{quest:97203}: take it as you train"] = "{quest:97203}: eğitim alırken bu görevi al",
	-- {npc:4773} Velma Warnam
	["{npc:4773}, riding trainer"] = "{npc:4773}, binicilik eğitmeni",

	-- Step 59: Learning to Ride to Zachariah Post
	-- {quest:97203} Learning to Ride · {npc:4731} Zachariah Post
	["{quest:97203} to {npc:4731}"] = "{quest:97203} görevini {npc:4731}'a götür",
	-- {npc:4731} Zachariah Post · {quest:97203} Learning to Ride
	["{npc:4731} takes {quest:97203} once you have trained, then gives you your first skeletal horse for free through the next quest."] = "{npc:4731}, eğitimi aldıktan sonra {quest:97203} görevini teslim alır, sonra sıradaki görevle ilk iskelet atını sana ücretsiz verir.",

	-- Step 60: Your free skeletal horse
	["Your free skeletal horse"] = "Ücretsiz iskelet atın",
	-- {npc:4731} Zachariah Post · {quest:96997} A Steed in Death as They Were in Life
	["{npc:4731}'s {quest:96997}: talk to each skeletal horse on show, then go back to {npc:4731} and pick the one you like as your reward. It's free, one first mount per character."] = "{npc:4731}'un {quest:96997} görevi: sergilenen her iskelet at ile konuş, sonra {npc:4731}'a dön ve ödül olarak beğendiğini seç. Her karaktere bir ilk binek ücretsiz.",
	["pick your skeletal horse"] = "iskelet atını seç",

	-- Step 61: Your mount at 40
	["Your mount at 40"] = "40. seviyede bineğin",
	-- {zone:1454} Orgrimmar · {object:172960} Cleft of Shadow · {npc:6251} Strahad Farsan · {area:392} Ratchet · {zone:1444} Feralas
	["Warlocks don't buy riding: your mount is the Felsteed, from your class quest. Zevrost in {zone:1454}'s {object:172960} starts it and {npc:6251} in {area:392} teaches it, both on the {zone:1444} guide's {zone:1454} stop at about 45."] = "Warlock'lar binicilik satın almaz: bineğin sınıf görevinden gelen Felsteed. Görevi {zone:1454}'ın {object:172960} kesimindeki Zevrost başlatıyor, {area:392}'teki {npc:6251} de öğretiyor; ikisi de yaklaşık 45. seviyede {zone:1444} rehberinin {zone:1454} durağında.",
	-- {zone:1454} Orgrimmar · {npc:6251} Strahad Farsan · {area:392} Ratchet · {zone:1444} Feralas
	["Felsteed: Zevrost in {zone:1454}, then {npc:6251} in {area:392}, on the {zone:1444} guide's {zone:1454} stop."] = "Felsteed: {zone:1454}'da Zevrost, sonra {area:392}'te {npc:6251}, {zone:1444} rehberinin {zone:1454} durağında.",

	-- Step 63: Nesingwary's Expedition
	["Head north up the road to the hunters' camp."] = "Yoldan kuzeye, avcıların kampına git.",

	-- Step 65: Raptor Mastery
	-- {npc:730} Tethis
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:730} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman tavsiye edilir, birlikte yapacak oyuncu ara. {npc:730} 43. seviye elit: çoğu sınıf onu 45. seviyede tek başına yener, ama yardıma ihtiyacın olabilir. Yalnızsan atla.",

	-- Step 66: Panther Mastery
	-- {npc:728} Bhag'thera
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:728} is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone."] = "Bunlar elit yaratıklar: grup kurman tavsiye edilir, birlikte yapacak oyuncu ara. {npc:728} 40. seviye elit: çoğu sınıf onu 42. seviyede tek başına yener, ama yardıma ihtiyacın olabilir. Yalnızsan atla.",

	-- Step 70: Big Game Hunter
	-- {npc:731} King Bangalash
	["These are elite mobs: grouping up is encouraged, look for people to do it with. {npc:731} is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone.\nCareful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, {npc:731} calls for help from creatures within 20 yd."] = "Bunlar elit yaratıklar: grup kurman tavsiye edilir, birlikte yapacak oyuncu ara. {npc:731} 43. seviye elit: çoğu sınıf onu 45. seviyede tek başına yener, ama yardıma ihtiyacın olabilir. Yalnızsan atla.\nDikkat: Yakınında kaplanlar ve gizlenmiş shadowmaw panterleri dolaşıyor. Onu çekmeden önce bunları temizle. Çekildiğinde {npc:731}, 20 yard içindeki yaratıklardan yardım çağırır.",

	-- Step 75: Into the Swamp of Sorrows
	-- {zone:1435} Swamp of Sorrows
	["Into the {zone:1435}"] = "{zone:1435} bölgesine",
	-- {zone:1431} Duskwood · {zone:1430} Deadwind Pass · {npc:1776} Magtoor · {area:657} Harborage
	["Follow the road east from {zone:1431} through {zone:1430} into the swamp. {npc:1776} waits at the {area:657}, the draenei camp just off the road where it comes in from {zone:1430}."] = "Yolu {zone:1431} bölgesinden doğuya, {zone:1430} üzerinden bataklığa kadar takip et. {npc:1776}, {zone:1430} yönünden gelen yolun hemen kenarındaki draenei kampı {area:657}'da bekliyor.",

	-- Step 76: Stonard
	-- {area:75} Stonard
	["Head east to {area:75}, in the reeds south of the road."] = "Doğuya, yolun güneyindeki sazlıkların arasındaki {area:75}'a git.",
	-- {npc:5591} Dar
	["{npc:5591}, inside"] = "{npc:5591}, içeride",
	-- {npc:1442} Helgrum the Swift
	["{npc:1442}, upstairs"] = "{npc:1442}, üst katta",
	-- {npc:1443} Fel'zerul
	["{npc:1443}, on the top floor"] = "{npc:1443}, en üst katta",

	-- Step 77: Sawtooth crocolisks
	["Sawtooth crocolisks"] = "Sawtooth timsahları",
	-- {npc:5391} Galen Goodward · {area:75} Stonard
	["The crocolisks wallow in the pools around {npc:5391}'s camp and south towards {area:75}; about one in four drops a flank."] = "Timsahlar {npc:5391}'ın kampının çevresindeki gölcüklerde ve güneyde {area:75}'a doğru çamurda yuvarlanıyor; yaklaşık dörtte biri but (flank) düşürüyor.",

	-- Step 78: Noboru the Cudgel
	-- {area:76} Fallow Sanctuary
	["Noboru wanders the clearing south-west of the {area:76}; his cudgel starts a quest."] = "Noboru, {area:76} bölgesinin güneybatısındaki açıklıkta dolaşıyor; sopası bir görev başlatıyor.",

	-- Step 79: Draenethyst crystals
	["Draenethyst crystals"] = "Draenethyst kristalleri",
	-- {area:76} Fallow Sanctuary · {npc:5391} Galen Goodward
	["Head north-east to the {area:76}. The crystals stand along the way up to {npc:5391}'s cage."] = "Kuzeydoğuya, {area:76} bölgesine git. Kristaller {npc:5391}'ın kafesine çıkan yol boyunca duruyor.",

	-- Step 80: Galen's Escape
	-- {npc:5391} Galen Goodward · {area:76} Fallow Sanctuary
	["{npc:5391} is held in the {area:76} in the swamp's north-east. Free him and follow him out, fighting off the swamp creatures that chase him."] = "{npc:5391}, bataklığın kuzeydoğusundaki {area:76} bölgesinde tutsak. Onu serbest bırak ve peşinden dışarı çık; onu kovalayan bataklık yaratıklarını püskürt.",

	-- Step 81: Galen's Strongbox
	-- {area:75} Stonard
	["His strongbox waits at his old camp north of {area:75}, on the way back west."] = "Çelik kasası, batıya dönüş yolunda {area:75}'ın kuzeyindeki eski kampında bekliyor.",

	-- Step 82: Harborage
	-- {area:657} Harborage · {zone:1430} Deadwind Pass
	["Head west along the road to the draenei camp at the {area:657}, near the way in from {zone:1430}."] = "Yol boyunca batıya, {zone:1430} girişinin yakınındaki draenei kampı {area:657}'a git.",

	-- Step 84: Pool of Tears
	-- {area:75} Stonard · {quest:1424} Pool of Tears
	["Back east along the road, past {area:75}: the Atal'ai artifacts lie in the water and on the banks of the {quest:1424}. Only Sawfin Frenzies (38-40) swim there."] = "Yol boyunca doğuya geri dön, {area:75}'ı geç: Atal'ai eserleri {quest:1424} görevinin gölündeki suda ve kıyılarda. Orada yalnızca Sawfin Frenzy'ler (38-40) yüzüyor.",

	-- Step 85: Misty Reed Post
	-- {npc:5592} Tok'Kar
	-- plural, as words: Sawtooth Snappers = {npc:1087} Sawtooth Snapper
	["Follow the road south-east to the small Horde post on the shore: {npc:5592} takes the crocolisk flanks. The Sawtooth Snappers (41-42) and Katar's murlocs wait for your next swamp visit."] = "",
	-- {npc:5592} Tok'Kar
	-- plural, as words: Sawtooth Snappers = {npc:1087} Sawtooth Snapper
	["{npc:5592}: the Sawtooth Snappers (41-42) wait for your next swamp visit"] = "",

	-- Step 86: Stonard
	-- {area:75} Stonard · {npc:1443} Fel'zerul · {quest:698} Lack of Surplus · {quest:1430} Fresh Meat
	-- was: ["Back north-west along the road to {area:75}: {npc:1443}, on the top floor, takes the artifacts. {quest:1430}'s crawlers and {npc:5593}'s murlocs wait for your next swamp visit."] = "Yol boyunca kuzeybatıya, {area:75}'a dön: eserleri en üst kattaki {npc:1443} alıyor. {quest:1430} görevinin crawler'ları ve {npc:5593}'ın murlokları bir sonraki bataklık ziyaretine kalıyor."
	["Back north-west along the road to {area:75}: {npc:1443}, on the top floor, takes the artifacts. {quest:698}' snappers, {quest:1430}'s crawlers and Katar's murlocs wait for your next swamp visit."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back north-west along the road to {area:75}: {npc:1443}, on the top floor, takes the artifacts. {quest:1430}'s crawlers and {npc:5593}'s murlocs wait for your next swamp visit."] = "Yol boyunca kuzeybatıya, {area:75}'a dön: eserleri en üst kattaki {npc:1443} alıyor. {quest:1430} görevinin crawler'ları ve {npc:5593}'ın murlokları bir sonraki bataklık ziyaretine kalıyor.",
	-- ["Fly to the {area:1497}"] = "{area:1497}'ye uç",
	-- ["Follow the road south-east to the small Horde post on the shore: {npc:5592} takes the crocolisk flanks, and {npc:5593} stands beside him."] = "Yolu güneydoğuya, kıyıdaki küçük Horde karakoluna kadar takip et: timsah butlarını {npc:5592} alıyor, {npc:5593} de yanında duruyor.",
	-- ["Further north, the goblins of the Venture Co. dig at the mine east of the road; miners, foremen, surveyors and tinkerers all drop the crystals.\nCareful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp."] = "Daha kuzeyde, Venture Co. goblinleri yolun doğusundaki madende kazı yapıyor; madenciler, ustabaşılar, araştırmacılar ve tamirciler kristalleri düşürüyor.\nDikkat: Kampın çevresinde gizlenmiş Shadowmaw Panther'lar ve Stranglethorn Tigress'ler dolaşıyor.",
	-- ["Jungle stalkers"] = "Jungle stalker'lar",
	-- ["Keep {quest:571}, {quest:621} and {npc:737}'s tusks: the Skullsplitter chief, Zanzil's camps, the naga coast and {area:35} come on your Stranglethorn stop at about 45, after the {zone:2548}."] = "{quest:571} ve {quest:621} görevlerini ve {npc:737}'un dişlerini elinde tut: Skullsplitter şefi, Zanzil'in kampları, naga kıyısı ve {area:35}, {zone:2548} bölgesinden sonra yaklaşık 45. seviyedeki Stranglethorn durağında sırası geliyor.",
	-- ["Look for lone level 40 elders in this same camp for the sinew and giblets. Leave level 41 gorillas alone; don't stay just for extra fangs."] = "Kiriş ve sakatat için bu kampta tek başına duran 40. seviye yaşlı gorillere bak. 41. seviye gorillere dokunma; sadece fazladan diş için burada kalma.",
	-- ["Look for the trophy skulls in the small ruins north of Zul'Mamwe's warriors.\nThe last skulls are in the ruins a short walk west, on the way back to {object:3202}."] = "Ganimet kafataslarını Zul'Mamwe savaşçılarının kuzeyindeki küçük harabelerde ara.\nSon kafataslar, {object:3202}'a dönüş yolunda biraz batıdaki harabelerde.",
	-- ["MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop at about 45"] = "MacKinley: görevi elinde tut, hayalet korsanlar (43-44) yaklaşık 45. seviyedeki Stranglethorn durağına kalıyor",
	-- ["Mistvale giblets"] = "Mistvale sakatatı",
	-- ["Mistvale gorillas at 39"] = "39. seviyede Mistvale gorilleri",
	-- ["On the way north, a short way east of the road: {npc:4723}'s house stands on the north shore of {area:37}. {npc:4723} (38) carries the key to his footlocker, inside the house; the Venture Co. Agents (39) stand in and around it: pull them one at a time. Then on north-west to Nesingwary's camp."] = "Kuzeye giderken, yolun biraz doğusunda: {npc:4723}'ın evi {area:37} gölünün kuzey kıyısında. {npc:4723} (38), evin içindeki sandığının anahtarını taşıyor; Venture Co. Agent'lar (39) evin içinde ve çevresinde duruyor: tek tek çek. Sonra kuzeybatıya, Nesingwary'nin kampına devam et.",
	-- ["Riding needs level 40 and costs 100 gold, and your first mount is free: take the trainer's quest, {quest:97203}, as you train, then the mount quest at the stables beside the trainer. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (more colours 20 gold each) beside her. Ride back to the towers for the {object:3202} zeppelin."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; ilk bineğin de ücretsiz: eğitim alırken eğitmenin {quest:97203} görevini al, sonra eğitmenin yanındaki ahırdan binek görevini al. Her ırk onu kendi ırkının eğitmeninden öğreniyor: seninki, zeplin kulelerinin biraz kuzeyindeki {area:159}'de {npc:4773}; yanında {npc:4731}'un iskelet atları (diğer renkler her biri 20 altın) var. {object:3202} zeplini için kulelere geri dön.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a Galestrider, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454} and fly to {zone:1456}: the skyboat to {zone:2521} leaves the cliffs south of {area:17045}, north of {zone:1456}, about every five minutes, and {npc:265756} teaches Skyborne at the {area:17684} in {area:16638}. Then hearth back to {object:3202}, or go back to {zone:1454} for the {object:3202} zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; öğrenince bir Galestrider alıyorsun ve Stranglethorn'dan sonraki {zone:2548} bölgesi bineksiz uzun bir yürüyüş. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al ve {zone:1456}'a uç: {zone:2521}'a giden gökyüzü gemisi, {zone:1456}'un kuzeyinde, {area:17045}'nun güneyindeki uçurumlardan yaklaşık beş dakikada bir kalkıyor; {npc:265756} de Skyborne'lara {area:16638}'daki {area:17684} ahırında öğretiyor. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse {object:3202} zeplini için {zone:1454}'a dön. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1454}'dan geçiyor.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to the {zone:1458}'s towers: {npc:4773} teaches the Forsaken in {area:159}, a short ride north, with {npc:4731}'s skeletal horses (20 gold each). Then hearth back to {object:3202}, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} & {zone:1446} guide passes the {zone:1458} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; öğrenince bir binek de alıyorsun ve Stranglethorn'dan sonraki {zone:2548} bölgesi bineksiz uzun bir yürüyüş. {object:3202}'un kulesinden {zone:1458} şehrinin kulelerine giden zeplini al: {npc:4773}, Forsaken'lara biraz kuzeydeki {area:159}'de öğretiyor; yanında {npc:4731}'un iskelet atları (her biri 20 altın) var. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse zeplini al. Altının yetmiyor mu? Bu adımı atla: {zone:1444} ve {zone:1446} rehberi yaklaşık 45. seviyede yine {zone:1458} şehrinden geçiyor.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454} and go south down the {zone:1411} road to {area:367}: {npc:7953} teaches Trolls there, with Zjolnir's raptors (20 gold each). Then hearth back to {object:3202}, or take the zeppelin from {zone:1454} if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; öğrenince bir binek de alıyorsun ve Stranglethorn'dan sonraki {zone:2548} bölgesi bineksiz uzun bir yürüyüş. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al ve {zone:1411} yolundan güneye, {area:367} köyüne git: {npc:7953} orada Troll'lere öğretiyor; yanında Zjolnir'in raptorları (her biri 20 altın) var. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse {zone:1454}'dan zeplini al. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1454}'dan geçiyor.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454}, fly to {zone:1456} and ride down to {area:222}: {npc:3690} teaches Tauren there, with {npc:3685}'s kodos (20 gold each). Then hearth back to {object:3202}, or fly back to {zone:1454} for the {object:3202} zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1456} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; öğrenince bir binek de alıyorsun ve Stranglethorn'dan sonraki {zone:2548} bölgesi bineksiz uzun bir yürüyüş. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al, {zone:1456}'a uç ve aşağıya, {area:222} köyüne git: {npc:3690} orada Tauren'lere öğretiyor; yanında {npc:3685}'un kodoları (her biri 20 altın) var. Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse {object:3202} zeplini için {zone:1454}'a geri uç. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1456}'tan geçiyor.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548} after Stranglethorn are a long walk without one. Take the zeppelin from {object:3202}'s tower to {zone:1454}: {npc:4752} teaches Orcs in the {object:172958}, by {npc:3362}'s kennel (wolves 20 gold each). Then hearth back to {object:3202}, or take the zeppelin if your hearthstone is cooling down. Short of gold? Skip this step: the {zone:1444} guide passes {zone:1454} again at about 45."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; öğrenince bir binek de alıyorsun ve Stranglethorn'dan sonraki {zone:2548} bölgesi bineksiz uzun bir yürüyüş. {object:3202}'un kulesinden {zone:1454}'a giden zeplini al: {npc:4752}, Orc'lara {object:172958} içinde, {npc:3362}'nun kulübesinin yanında öğretiyor (kurtlar her biri 20 altın). Sonra Hearthstone ile {object:3202}'a dön; Hearthstone'un bekleme süresindeyse zeplini al. Altının yetmiyor mu? Bu adımı atla: {zone:1444} rehberi yaklaşık 45. seviyede yine {zone:1454}'dan geçiyor.",
	-- ["Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is {npc:4773} in {area:159}, a short ride north of the zeppelin towers, with {npc:4731}'s skeletal horses (20 gold each) beside her. Ride back to the towers for the {object:3202} zeppelin."] = "Binicilik 40. seviye gerektiriyor ve 100 altın tutuyor; öğrenince bir binek de alıyorsun. Her ırk onu kendi ırkının eğitmeninden öğreniyor: seninki, zeplin kulelerinin biraz kuzeyindeki {area:159}'de {npc:4773}; yanında {npc:4731}'un iskelet atları (her biri 20 altın) var. {object:3202} zeplini için kulelere geri dön.",
	-- ["Sawtooth snappers"] = "Sawtooth snapper'lar",
	-- ["Skeletal horses: {npc:4731}, beside {npc:4773} in {area:159}."] = "İskelet atları: {npc:4731}, {area:159}'de {npc:4773}'ın yanında.",
	-- ["The Jungle Stalkers (40-41) hunt the coast south of {object:3202}. They are well above you: pull one at a time and rest between fights.\nCareful: {npc:730}, a level 43 elite raptor, roams among the stalkers: leave him for {quest:195}'s group step."] = "Jungle Stalker'lar (40-41) {object:3202}'un güneyindeki kıyıda avlanıyor. Senden epey yukarıdalar: tek tek çek ve savaşlar arasında dinlen.\nDikkat: 43. seviye elit bir raptor olan {npc:730} stalker'ların arasında dolaşıyor: onu {quest:195} görevinin grup adımına bırak.",
	-- ["The Sawtooth Snappers (41-42) line the strand south of the post; nearly every one drops a claw. Leave the murlocs further along the shore for your next swamp visit.\nCareful: a {npc:272377} (level 60) walks the south-east strand: give it a wide berth."] = "Sawtooth Snapper'lar (41-42) karakolun güneyindeki sahil boyunca diziliyor; neredeyse her biri pençe düşürüyor. Kıyının ilerisindeki murlokları bir sonraki bataklık ziyaretine bırak.\nDikkat: Güneydoğu sahilinde bir {npc:272377} (60. seviye) yürüyor: ondan uzak dur.",
	-- ["The gorillas roam the valley around Unbagwa. The elders drop the giblets; any of them can drop a fang: if you will take {quest:348} with a group, keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop at about 45.\nCareful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time."] = "Goriller Unbagwa'nın çevresindeki vadide dolaşıyor. Yaşlı olanlar sakatatı düşürüyor; herhangi biri diş düşürebilir: {quest:348} görevini bir grupla yapacaksan Unbagwa için on tane sakla; Unbagwa'nın istediği Mokk (44) ise yaklaşık 45. seviyedeki Stranglethorn durağına kalıyor.\nDikkat: Elder Mistvale Gorilla'lar (40-41) vadide birbirine yakın duruyor: tek tek çek.",
	-- ["The naga explorers on the coast south of here (43-44) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 45."] = "Buranın güneyindeki kıyıda bulunan naga kâşifleri (43-44) Bloads ve Mok'thardin için: iki görevi de yaklaşık 45. seviyedeki Stranglethorn durağına kadar elinde tut.",
	-- ["The stalker raptors hunt the jungle south of {object:3202}, out towards the west coast.\nCareful: the Jungle Stalkers (40-41) are thick here: pull one at a time and rest between fights."] = "Stalker raptorları {object:3202}'un güneyindeki ormanda, batı kıyısına doğru avlanıyor.\nDikkat: Jungle Stalker'lar (40-41) burada çok yoğun: tek tek çek ve savaşlar arasında dinlen.",
	-- ["West of the expedition, the Bloodscalp chiefs {npc:1061} and {npc:1062} stand together in the ruins of Zul'Kunda. Clear their guards first, then pull them.\nOn the coast between Zul'Kunda and {object:3202} an {npc:2635} (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for {npc:2495}."] = "Keşif kampının batısında, Bloodscalp şefleri {npc:1061} ve {npc:1062} Zul'Kunda harabelerinde birlikte duruyor. Önce muhafızlarını temizle, sonra onları çek.\nZul'Kunda ile {object:3202} arasındaki kıyıda bir {npc:2635} (38. seviye elit) sıradan timsahlarla aynı doğma noktalarını paylaşıyor: doğmuşsa öldür ve derisini {npc:2495} için al.",
	-- ["Your level 40 training is in the {area:1497}: fly there from {area:340}, train, and take the zeppelin from the towers outside the city to {object:3202}."] = "40. seviye eğitimin {area:1497} şehrinde: {area:340}'tan oraya uç, eğitim al ve şehrin dışındaki kulelerden {object:3202} zeplinine bin.",
	-- ["Zeppelin to {object:3202}"] = "{object:3202}'a zeplin",
	-- ["Zul'Kunda"] = "Zul'Kunda",
	-- ["Zul'Mamwe and Balia'mah trophy skulls"] = "Zul'Mamwe ve Balia'mah ganimet kafatasları",
	-- ["the {object:2076}, beside {npc:2497}"] = "{npc:2497}'nın yanındaki {object:2076}",
	-- ["{area:340} flight master"] = "{area:340} uçuş ustası",
	-- ["{npc:2487}: keep it for the {area:43} at about 45"] = "{npc:2487}: yaklaşık 45. seviyede {area:43} için elinde tut",
	-- ["{npc:2488}, on the top floor: keep it for the {area:43} at about 45"] = "{npc:2488}, en üst katta: yaklaşık 45. seviyede {area:43} için elinde tut",
	-- ["{npc:2493}: keep it for the {area:43} at about 45"] = "{npc:2493}: yaklaşık 45. seviyede {area:43} için elinde tut",
	-- ["{npc:2495}, inside: the {item:4105}"] = "{npc:2495}, içeride: {item:4105}",
	-- ["{npc:2495}: the {npc:2635} suns on the coast between Zul'Kunda and {object:3202}, later on this loop"] = "{npc:2495}: {npc:2635}, bu turun ilerisinde, Zul'Kunda ile {object:3202} arasındaki kıyıda güneşleniyor",
	-- ["{npc:2519}, if you didn't take it on the first stop: the trophy skulls stand in the Skullsplitter ruins, later on this loop"] = "{npc:2519}, ilk durakta almadıysan: ganimet kafatasları bu turun ilerisinde Skullsplitter harabelerinde duruyor",
	-- ["{npc:2519}: the cavern entrance under the {area:104}, west of the camp"] = "{npc:2519}: kampın batısında, {area:104} altındaki mağara girişi",
	-- ["{npc:2519}: the legend lies in Zul'Kunda, where this guide goes for {npc:1061}"] = "{npc:2519}: efsane, bu rehberin {npc:1061} için gittiği Zul'Kunda'da",
	-- ["{npc:2519}: {quest:598}, the trophy skulls stand in the Skullsplitter ruins, on this guide's second loop"] = "{npc:2519}: {quest:598} görevi, ganimet kafatasları bu rehberin ikinci turundaki Skullsplitter harabelerinde duruyor",
	-- ["{npc:4486} stands beside the flight master you land at: the Dabyrie heads from the {zone:1417}."] = "{npc:4486}, indiğin uçuş ustasının yanında duruyor: {zone:1417} bölgesinden Dabyrie kafaları.",
	-- ["{npc:4486}, beside the flight master"] = "{npc:4486}, uçuş ustasının yanında",
	-- ["{npc:5593}: the murlocs (41-44) wait for your next swamp visit"] = "{npc:5593}: murloklar (41-44) bir sonraki bataklık ziyaretine kalıyor",
	-- ["{quest:192} is still open: the Shadowmaw Panthers (37-38) stalk the jungle north of the mine, towards the Mosh'Ogg hills. They use Sneak, so they show only when you are close: pull them one at a time, and leave the Elder Shadowmaw Panthers (42-43) alone."] = "{quest:192} görevi hâlâ açık: Shadowmaw Panther'lar (37-38) madenin kuzeyinde, Mosh'Ogg tepelerine doğru ormanda sinsice dolaşıyor. Sneak kullandıkları için yalnızca yakınlarına gelince görünüyorlar: tek tek çek ve Elder Shadowmaw Panther'lara (42-43) dokunma.",
	-- ["{quest:95770}: west of {object:3202}, swim out over the {area:104} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now: the jungle stalkers are south along the coast."] = "{quest:95770} görevi: {object:3202}'un batısında, {area:104} üzerine yüz ve resifteki mağara girişine dal; girişi bulduğunda görev tamamlanıyor. Mağarayı şimdilik bırak: jungle stalker'lar kıyı boyunca güneyde.",
	-- ["{zone:1458} trainers"] = "{zone:1458} eğitmenleri",
}
