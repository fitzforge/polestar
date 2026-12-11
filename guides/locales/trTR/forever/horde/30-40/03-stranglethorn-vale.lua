-- Turkish (trTR): the guide forever/horde/30-40/03-stranglethorn-vale (forever/horde/30-40/03-stranglethorn-vale.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",
	-- {area:2408} Shadowprey Village · {area:1637} Orgrimmar
	["Fly from {area:2408} to {area:1637}."] = "",

	-- Step 2: Thunder Bluff
	-- {area:2408} Shadowprey Village · {area:1638} Thunder Bluff · {npc:3033} Turak Runetotem · {area:1639} Elder Rise · {zone:1454} Orgrimmar
	["Fly from {area:2408} to {area:1638} and train with {npc:3033} on {area:1639}; fly on to {zone:1454} from there."] = "{area:2408} köyünden {area:1638}'a uç ve {area:1639}'da {npc:3033} ile eğitim al; oradan {zone:1454}'a uçmaya devam et.",

	-- Step 3: Back to Orgrimmar
	-- {area:1637} Orgrimmar
	["Back to {area:1637}"] = "{area:1637}'a dönüş",
	-- {zone:1456} Thunder Bluff
	["{zone:1456} flight master"] = "{zone:1456} uçuş ustası",

	-- Step 4: Keldran
	-- {npc:5640} Keldran · {object:172961} Valley of Spirits
	["{npc:5640} stands in the {object:172961} on the west side of the city."] = "{npc:5640}, şehrin batı tarafındaki {object:172961} kesiminde duruyor.",

	-- Step 5: Orgrimmar trainers
	-- {zone:1454} Orgrimmar
	["{zone:1454} trainers"] = "{zone:1454} eğitmenleri",
	["Train while you are in the city."] = "Şehirdeyken eğitim al.",

	-- Step 6: Fly to Ratchet
	-- {area:392} Ratchet
	["Fly to {area:392}"] = "{area:392}'e uç",
	-- {area:35} Booty Bay · {area:392} Ratchet
	["{area:35} first: the goblins' boat sails there from {area:392}, and every {area:35} quest is for the north of the vale, which you then walk up into."] = "Önce {area:35}: goblinlerin gemisi {area:392}'ten oraya gidiyor ve {area:35}'in bütün görevleri vadinin kuzeyinde geçiyor; oraya da sonra yürüyerek çıkıyorsun.",
	-- {zone:1454} Orgrimmar
	["{zone:1454} flight master"] = "{zone:1454} uçuş ustası",

	-- Step 7: Ratchet
	-- {npc:3391} Gazlowe · {quest:1111} Wharfmaster Dizzywig
	["{npc:3391} waits upstairs in the house by the flight master; {quest:1111} stands on the docks, beside the boat."] = "{npc:3391}, uçuş ustasının yanındaki evin üst katında bekliyor; {quest:1111} görevini teslim edeceğin kişi rıhtımda, geminin yanında duruyor.",
	-- {npc:3391} Gazlowe
	["{npc:3391}, upstairs"] = "{npc:3391}, üst katta",
	-- {npc:3391} Gazlowe · {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	["{npc:3391}: for {npc:4631} in {area:35}, where the boat goes"] = "{npc:3391}: geminin gittiği {area:35}'deki {npc:4631} için",
	-- {quest:1111} Wharfmaster Dizzywig
	["{quest:1111}, on the docks"] = "{quest:1111} görevi, rıhtımda",
	-- {area:439} Shimmering Flats
	["Dizzywig's parts go back to Kravel in the {area:439}, off the route: leave them."] = "Dizzywig'in parçaları {area:439} bölgesindeki Kravel'e götürülüyor, orası rotanın dışında: bu görevi alma.",

	-- Step 8: Boat to Booty Bay
	-- {area:35} Booty Bay
	["Boat to {area:35}"] = "{area:35}'e giden gemi",

	-- Step 9: Tokal
	-- {npc:215643} Tokal · {object:56910} Salty Sailor Tavern · {item:4600} Cherry Grog · {npc:2832} Nixxrax Fillamug
	["{npc:215643}, whom Bibbly sent you to find, waits by the {object:56910}. He asks for a {item:4600}: {npc:2832} sells it inside the tavern, a few steps away."] = "",
	-- {item:4600} Cherry Grog · {npc:2832} Nixxrax Fillamug
	["{item:4600}, from {npc:2832}"] = "{item:4600}, {npc:2832}'dan",
	-- {npc:215643} Tokal · {quest:79242} No Honor Among Thieves · {zone:1417} Arathi Highlands
	["{npc:215643}: {quest:79242}, on the eastern coast of {zone:1417} in 30-40/05"] = "",

	-- Step 10: Booty Bay
	-- {npc:4631} Wharfmaster Lozgil · {npc:2495} Drizzlik · {npc:2498} Crank Fizzlebub · {npc:2496} Baron Revilgaz · {npc:737} Kebok · {npc:773} Krazek · {npc:2858} Gringer
	["{npc:4631} stands on the pier where the boat docks. {npc:2495}'s shop is in the building east of the inn; {npc:2498} is on the inn's bottom floor, {npc:2496}, {npc:737} and {npc:773} upstairs, {npc:2858} the flight master on the upper deck."] = "{npc:4631}, geminin yanaştığı iskelede duruyor. {npc:2495} adlı satıcının dükkânı hanın doğusundaki binada; {npc:2498} hanın alt katında, {npc:2496}, {npc:737} ve {npc:773} üst katta, uçuş ustası {npc:2858} ise üst güvertede.",
	-- {npc:4631} Wharfmaster Lozgil
	["{npc:4631}, on the pier"] = "{npc:4631}, iskelede",
	-- {npc:2495} Drizzlik
	["{npc:2495}, inside"] = "{npc:2495}, içeride",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside, on the bottom floor"] = "{npc:2498}, içeride, alt katta",
	-- {npc:2496} Baron Revilgaz
	["{npc:2496}, upstairs"] = "{npc:2496}, üst katta",
	-- {npc:737} Kebok
	["{npc:737}, upstairs"] = "{npc:737}, üst katta",
	-- {npc:773} Krazek
	["{npc:773}, upstairs"] = "{npc:773}, üst katta",

	-- Step 11: Grom'gol
	-- {area:35} Booty Bay · {object:3202} Grom'gol
	["Leave {area:35} through the tunnel and follow the road north to {object:3202}, the orc camp on the west side of the vale. Stay on the road: the jungle beside it is above your level."] = "Tünelden geçerek {area:35}'den çık ve yolu kuzeye, vadinin batı tarafındaki ork kampı {object:3202}'a kadar takip et. Yoldan ayrılma: yanındaki orman senin seviyenin üstünde.",
	-- {npc:2497} Nimboya
	["{npc:2497}: for Arathi, later on the route"] = "{npc:2497}: Arathi için, rotanın ilerisinde",
	-- {npc:5814} Innkeeper Thulbek
	["{npc:5814}, by the flight master"] = "",

	-- Step 12: Nesingwary's camp
	["Nesingwary's camp"] = "Nesingwary'nin kampı",
	-- {object:3202} Grom'gol · {npc:773} Krazek · {item:2755} Green Hills of Stranglethorn · {npc:716} Barnil Stonepot
	["Follow the road north out of {object:3202}; Nesingwary's hunting camp sits on the hill north-east of the river. {npc:773} wants it investigated: walk among its tents. From here on, keep every page of The {item:2755} you loot: {npc:716} takes them on your next Stranglethorn visit."] = "{object:3202}'dan çıkan yolu kuzeye takip et; Nesingwary'nin av kampı nehrin kuzeydoğusundaki tepede. {npc:773} kampın araştırılmasını istiyor: çadırların arasında dolaş. Bundan sonra topladığın her The {item:2755} sayfasını sakla: bir sonraki Stranglethorn ziyaretinde {npc:716} hepsini alıyor.",

	-- Step 13: Nesingwary's Expedition: kill these as you meet them
	-- {area:100} Nesingwary's Expedition
	["{area:100}: kill these as you meet them"] = "{area:100}: bunları karşına çıktıkça öldür",
	-- {item:4614} Pendant of Myzrael
	-- plural, as words: River Crocolisks = {npc:1150} River Crocolisk · Young Stranglethorn Tigers = {npc:681} Young Stranglethorn Tiger · Young Panthers = {npc:683} Young Panther · Stranglethorn Raptors = {npc:685} Stranglethorn Raptor
	-- was: ["River Crocolisks lie along the river below the camp. Young Stranglethorn Tigers prowl west of the camp, Young Panthers east of it. Head west past the camp. Stranglethorn Raptors (33-34) hunt the clearings, and the Bloodscalp trolls hold the ruins on the coast: every Bloodscalp can drop a tusk. A {item:4614} is a very rare drop from them: if one drops, read it. Careful: The troll camps have many patrolling mobs, so other trolls often join a fight."] = "River Crocolisk'ler kampın aşağısında nehir boyunca yatıyor. Young Stranglethorn Tiger'lar kampın batısında, Young Panther'lar doğusunda dolaşıyor. Kampı geçip batıya git. Stranglethorn Raptor'lar (33-34) açıklıklarda avlanıyor, Bloodscalp trolleri de kıyıdaki harabeleri tutuyor: her Bloodscalp diş (tusk) düşürebilir. {item:4614} onlardan çok nadir düşer: düşerse oku. Dikkat: Trol kamplarında devriye gezen çok yaratık var, bu yüzden savaşa sık sık başka troller de katılır."
	["River Crocolisks lie along the river below the camp. Young Stranglethorn Tigers prowl west of the camp, Young Panthers east of it. Stranglethorn Raptors (33-34) hunt the clearings south-west of the camp, and the Bloodscalp trolls hold the ruins on the coast: every Bloodscalp can drop a tusk. A {item:4614} is a very rare drop from them: if one drops, read it. Careful: The troll camps have many patrolling mobs, and the raptor nest has young raptors that join the fight when you attack the adults."] = "",

	-- Step 15: Stranglethorn Tigers and Panthers
	-- plural, as words: Stranglethorn Tigers = {npc:682} Stranglethorn Tiger
	["Stranglethorn Tigers and Panthers"] = "",
	-- {area:37} Lake Nazferiti
	-- plural, as words: Stranglethorn Tigers = {npc:682} Stranglethorn Tiger
	["Stranglethorn Tigers (32) roam the hills west of the camp and toward {area:37}; Panthers (32) roam the clearings west and south-west of the camp."] = "",

	-- Step 16: Nesingwary's camp
	-- {object:3202} Grom'gol
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["The Shadowmaw Panthers come much later, by {object:3202}"] = "Shadowmaw Panther'lar çok sonra, {object:3202} yakınında geliyor",

	-- Step 17: Elder Tigers and Lake Nazferiti
	-- {area:37} Lake Nazferiti
	["Elder Tigers and {area:37}"] = "",
	-- {area:37} Lake Nazferiti
	-- plural, as words: Elder Stranglethorn Tigers = {npc:1085} Elder Stranglethorn Tiger · Venture Co. Geologists = {npc:1096} Venture Co. Geologist · Tumbled Crystals = {item:4106} Tumbled Crystal · Venture Co. Agents = {npc:260429} Venture Co. Agent
	["The Elder Stranglethorn Tigers (34-35) roam the hills south-west of the camp, and the Venture Co. Geologists (34-36), who carry the Tumbled Crystals, work the camps on the eastern shore of {area:37}, south-east of the camp. Careful: Venture Co. Agents (39) stand among the geologists in the western camps by the Venture Co. house: work the eastern camps, away from them."] = "",
	-- plural, as words: Tumbled Crystals = {item:4106} Tumbled Crystal
	["Tumbled Crystals, from the geologists of the eastern camps"] = "Tumbled Crystal'lar, doğu kamplarındaki jeologlardan",

	-- Step 18: Nesingwary's camp
	["Back north to the camp."] = "Kuzeye, kampa geri dön.",
	-- {npc:717} Ajeck Rouack · {npc:729} Sin'Dall
	-- was: ["{npc:717}: {npc:729} (37) comes at the end of this guide, from level 36"] = "{npc:717}: {npc:729} (37) bu rehberin sonunda, 36. seviyeden itibaren geliyor"
	["{npc:717}: {npc:729} (37) comes at the end of this guide"] = "",

	-- Step 19: Thoroughly Scavenged Supplies
	-- {object:661516} Thoroughly Scavenged Supplies · {quest:97328} Anything of Value · {area:102} Ruins of Zul'Kunda
	-- plural, as words: Stolen Shipments = {item:277953} Stolen Shipment
	["On the walk west from Nesingwary's camp, a pile of {object:661516} lies by the path: it starts {quest:97328}, whose Stolen Shipments lie in the {area:102} on the coast ahead."] = "Nesingwary'nin kampından batıya yürürken patikanın yanında bir {object:661516} yığını var: {quest:97328} görevini başlatıyor; görevin Stolen Shipment'ları ileride kıyıdaki {area:102} harabelerinde.",

	-- Step 20: The Savage Coast: kill these as you meet them
	-- {area:301} The Savage Coast
	["{area:301}: kill these as you meet them"] = "{area:301}: bunları karşına çıktıkça öldür",
	-- {npc:729} Sin'Dall
	-- plural, as words: Crystal Spine Basilisks = {npc:689} Crystal Spine Basilisk
	["West past the camp, Crystal Spine Basilisks (34-35) sit on the rocks; every Bloodscalp in the village beyond can drop an ear.\nLeave {npc:729}, the level 37 tiger on the hilltop south-west of the camp, for now: this guide comes back to him at its end."] = "",

	-- Step 21: Zimmix Sputterspark
	-- {npc:268992} Zimmix Sputterspark · {area:102} Ruins of Zul'Kunda · {item:277957} Primitive Key · {npc:4631} Wharfmaster Lozgil · {area:35} Booty Bay
	-- plural, as words: Stolen Shipments = {item:277953} Stolen Shipment · Bloodscalp Scouts = {npc:588} Bloodscalp Scout · Bloodscalp Berserkers = {npc:597} Bloodscalp Berserker
	["{npc:268992} is held at the east edge of the {area:102}; the Stolen Shipments lie among the ruins around him. The Bloodscalp Scouts, Hunters and Mystics (34-35) there carry his {item:277957}: {npc:4631} in {area:35} takes the shipments.\nCareful: Bloodscalp Berserkers and Headhunters (36-37) and Witch Doctors (37, casters) hold the ruins north and west of {npc:268992}, close to the northern shipments (around 24.9,9.6): pick the shipments in the southern ruins by {npc:268992} first, and pull one at a time if you go north."] = "{npc:268992}, {area:102} harabelerinin doğu kenarında tutsak; Stolen Shipment'lar onun çevresindeki harabelerin arasında. Oradaki Bloodscalp Scout, Hunter ve Mystic'ler (34-35) onun {item:277957} eşyasını taşıyor: sevkiyatları {area:35}'deki {npc:4631} alıyor.\nDikkat: Bloodscalp Berserker ve Headhunter'lar (36-37) ile Witch Doctor'lar (37, büyücü) {npc:268992}'ın kuzeyindeki ve batısındaki harabeleri tutuyor; bunlar kuzeydeki sevkiyatlara (yaklaşık 24.9,9.6) yakın: önce {npc:268992}'ın yanındaki güney harabelerindeki sevkiyatları topla, kuzeye gidersen yaratıkları tek tek çek.",
	-- plural, as words: Stolen Shipments = {item:277953} Stolen Shipment
	["Stolen Shipments, in the ruins"] = "Stolen Shipment'lar, harabelerde",
	-- {item:277957} Primitive Key · {npc:268992} Zimmix Sputterspark
	-- plural, as words: Bloodscalp Beastmasters = {npc:699} Bloodscalp Beastmaster
	["{item:277957}, from the Bloodscalp Beastmasters and Scouts east of {npc:268992}"] = "",

	-- Step 22: Escort Zimmix Sputterspark
	-- {npc:268992} Zimmix Sputterspark
	["Escort {npc:268992}"] = "{npc:268992}'a eskortluk et",
	-- {npc:268992} Zimmix Sputterspark
	["Lead {npc:268992} out of the ruins and keep him alive: Lozgil takes the news once he is safe."] = "{npc:268992} ile harabelerden çık ve onu hayatta tut: güvende olduğunda haberi Lozgil alıyor.",
	-- {npc:268992} Zimmix Sputterspark
	["Escort {npc:268992} out of the ruins and keep him alive: Lozgil takes the news once he is safe."] = "{npc:268992} adlı goblini harabelerden dışarı eskort et ve hayatta tut: güvende olduğunda haberi Lozgil alıyor.",

	-- Step 23: Lashtail Raptors
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["Lashtail Raptors"] = "Lashtail Raptor'lar",
	-- {object:3202} Grom'gol · {npc:2464} Commander Aggro'gosh
	-- plural, as words: Lashtail Raptors = {npc:686} Lashtail Raptor
	["On your way back south to {object:3202}, the Lashtail Raptors (35-36) hunt the jungle north of {object:3202}: they count for Hemet and for {npc:2464}."] = "",

	-- Step 24: Grom'gol
	-- {npc:2464} Commander Aggro'gosh · {object:3202} Grom'gol · {npc:2497} Nimboya · {npc:2465} Far Seer Mok'thardin · {npc:269166} Gemmil
	-- was: ["{npc:2464} stands in the middle of {object:3202}, {npc:2497} near the zeppelin tower, {npc:2465} beside the flight master."] = "{npc:2464}, {object:3202}'un ortasında, {npc:2497} zeplin kulesinin yakınında, {npc:2465} uçuş ustasının yanında duruyor."
	["{npc:2464} stands in the middle of {object:3202}, {npc:2497} near the zeppelin tower, {npc:2465} beside the flight master, and {npc:269166} on the camp's east side."] = "",
	-- {npc:2465} Far Seer Mok'thardin
	-- was: ["{npc:2465}: the Shadowmaw claws and the tigress fang come at the end of this guide"] = "{npc:2465}: Shadowmaw pençeleri ve dişi kaplan dişi bu rehberin sonunda geliyor"
	["{npc:2465}: the Shadowmaw claws and the tigress fang come near the end of this guide"] = "",
	-- {npc:269166} Gemmil · {object:3202} Grom'gol
	-- plural, as words: Carnivorous Weeds = {npc:269175} Carnivorous Weed
	["{npc:269166}: six Carnivorous Weeds just south of {object:3202}"] = "",

	-- Step 25: Fly to Booty Bay
	-- {area:35} Booty Bay
	["Fly to {area:35}"] = "{area:35}'e uç",
	-- {object:3202} Grom'gol
	["{object:3202} flight master"] = "{object:3202} uçuş ustası",

	-- Step 26: Booty Bay
	-- {npc:2495} Drizzlik · {npc:2498} Crank Fizzlebub · {npc:2496} Baron Revilgaz · {npc:737} Kebok · {npc:773} Krazek · {npc:4631} Wharfmaster Lozgil
	["{npc:2495}'s shop is in the building east of the inn; {npc:2498} is on the inn's bottom floor, {npc:2496}, {npc:737} and {npc:773} upstairs beside the flight master. {npc:4631} stands on the pier."] = "{npc:2495} adlı satıcının dükkânı hanın doğusundaki binada; {npc:2498} hanın alt katında, {npc:2496}, {npc:737} ve {npc:773} üst katta uçuş ustasının yanında. {npc:4631} iskelede duruyor.",
	-- {npc:2498} Crank Fizzlebub
	["{npc:2498}, inside"] = "{npc:2498}, içeride",
	-- {npc:4631} Wharfmaster Lozgil
	-- plural, as words: Stolen Shipments = {item:277953} Stolen Shipment
	["{npc:4631}, on the pier: the Stolen Shipments"] = "{npc:4631}, iskelede: Stolen Shipment'lar",
	-- {npc:4631} Wharfmaster Lozgil · {npc:268992} Zimmix Sputterspark
	["{npc:4631}: {npc:268992} is safe"] = "{npc:4631}: {npc:268992} güvende",

	-- Step 27: Fly to Grom'gol
	-- {object:3202} Grom'gol
	["Fly to {object:3202}"] = "{object:3202}'a uç",
	-- {area:35} Booty Bay
	["{area:35} flight master"] = "{area:35} uçuş ustası",

	-- Step 28: The Vile Reef
	-- {area:104} Vile Reef · {item:4094} Tablet Shard
	["North-west of Grom'gol the {area:104} lies under the water off the coast. The {item:4094} rests on the sea floor by the sunken ruins; watch your breath and the murlocs."] = "Grom'gol'un kuzeybatısında, kıyının açığında {area:104} suyun altında yatıyor. {item:4094}, batık harabelerin yanında deniz tabanında duruyor; nefesine ve murloklara dikkat et.",
	["Underwater"] = "Su altında",

	-- Step 29: Snapjaw Crocolisks
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["Snapjaw Crocolisks"] = "Snapjaw Crocolisks",
	-- {npc:2495} Drizzlik
	-- plural, as words: Snapjaw Crocolisks = {npc:1152} Snapjaw Crocolisk
	["East of Grom'gol, Snapjaw Crocolisks (35-36) line the river below the Mosh'Ogg hills; keep their skins for {npc:2495}."] = "",

	-- Step 30: Grom'gol
	-- {object:3202} Grom'gol · {area:104} Vile Reef
	["Back to {object:3202} for the {area:104} hand-in before heading north to Zul'Kunda."] = "",

	-- Step 31: Level 35
	["Level 35"] = "35. seviye",
	-- {area:104} Vile Reef · {object:3202} Grom'gol
	-- plural, as words: Bloodscalp Headhunters = {npc:671} Bloodscalp Headhunter · Elder Stranglethorn Tigers = {npc:1085} Elder Stranglethorn Tiger
	["Zul'Kunda's Bloodscalp Headhunters and the Mosh'Ogg ogres ahead are 36-37. Still below 35 after the {area:104} hand-in? Kill Elder Stranglethorn Tigers (34-35) north of {object:3202} until level 35."] = "",
	-- plural, as words: Elder Stranglethorn Tigers = {npc:1085} Elder Stranglethorn Tiger
	["Elder Stranglethorn Tigers"] = "Elder Stranglethorn Tiger'lar",
	-- {npc:1085} Elder Stranglethorn Tiger
	["grind on {npc:1085}"] = "{npc:1085} keserek XP topla",

	-- Step 32: Ruins of Zul'Kunda: kill these as you meet them
	-- {area:102} Ruins of Zul'Kunda
	["{area:102}: kill these as you meet them"] = "{area:102}: bunları karşına çıktıkça öldür",
	-- {area:102} Ruins of Zul'Kunda · {quest:596} Bloody Bone Necklaces · {npc:1061} Gan'zulah · {item:2755} Green Hills of Stranglethorn
	-- plural, as words: Bloodscalp Headhunters = {npc:671} Bloodscalp Headhunter · Shrunken Heads = {item:1532} Shrunken Head
	["North along the coast to the southern edge of the {area:102}. Work the Bloodscalp Headhunters (36-37) along the southern shore for Shrunken Heads and {quest:596}: pull them one at a time and stay south of the central temple, where Nezzliok (40), {npc:1061} (41) and packs of Witch Doctors patrol. Keep looting pages of The {item:2755}."] = "",

	-- Step 33: Grom'gol
	-- {npc:2497} Nimboya · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["{npc:2497}: for the {zone:1434} & {zone:1435} guide, at about 40"] = "{npc:2497}: {zone:1434} ve {zone:1435} rehberi için, yaklaşık 40. seviyede",

	-- Step 34: Mosh'Ogg camp and Carnivorous Weeds
	-- plural, as words: Carnivorous Weeds = {npc:269175} Carnivorous Weed
	["Mosh'Ogg camp and Carnivorous Weeds"] = "",
	-- plural, as words: Carnivorous Weeds = {npc:269175} Carnivorous Weed
	["East of Grom'gol, the Mosh'Ogg ogres (35-37) hold the eastern camp: pull Brutes and Witch Doctors one at a time from the north-eastern edge, away from Roloch (38, rare) further south-west. Carnivorous Weeds (36-38) grow in the jungle clearing just west of the camp, clear of the coastal elite crocolisk."] = "",

	-- Step 35: Shadowmaw Panthers and Tigresses
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther
	["Shadowmaw Panthers and Tigresses"] = "",
	-- plural, as words: Shadowmaw Panthers = {npc:684} Shadowmaw Panther · Elder Shadowmaw Panthers = {npc:1713} Elder Shadowmaw Panther
	["South-east of Grom'gol, Shadowmaw Panthers (37-38) stalk the jungle south of the Mosh'Ogg hills; Stranglethorn Tigresses roam the same ground and drop the pristine fang. Careful: Shadowmaw Panthers (37-38) and Elder Shadowmaw Panthers (42-43) use Sneak while out of combat: pull one at a time along the western edge and leave the Elders alone."] = "",

	-- Step 36: Grom'gol
	-- {object:3202} Grom'gol
	["Back to {object:3202}."] = "{object:3202}'a geri dön.",
	-- {npc:1148} Nerrist
	["{npc:1148}, near the camp entrance"] = "",
	-- {npc:2465} Far Seer Mok'thardin · {zone:1434} Stranglethorn Vale · {zone:1435} Swamp of Sorrows
	["{npc:2465}: for the {zone:1434} & {zone:1435} guide, at about 40"] = "{npc:2465}: {zone:1434} ve {zone:1435} rehberi için, yaklaşık 40. seviyede",
	-- {npc:729} Sin'Dall · {zone:1454} Orgrimmar
	["After {npc:729}, back here: the next guide takes the zeppelin to {zone:1454} from the tower on the west side of the camp."] = "{npc:729}'dan sonra buraya dön: sonraki rehberde, kampın batı tarafındaki kuleden {zone:1454} zeplinine biniyorsun.",

	-- Step 37: Sin'Dall
	-- {object:3202} Grom'gol · {npc:729} Sin'Dall
	-- plural, as words: Elder Stranglethorn Tigers = {npc:1085} Elder Stranglethorn Tiger
	-- was: ["North from {object:3202} to the hilltop just south-west of Nesingwary's camp: {npc:729} prowls there alone.\nCareful: {npc:729} (37) is a level over you: pull him at full health, clear of the Elder Stranglethorn Tigers (34-35) on the hill's slopes."] = "{object:3202}'dan kuzeye, Nesingwary'nin kampının hemen güneybatısındaki tepenin üstüne git: {npc:729} orada tek başına dolaşıyor.\nDikkat: {npc:729} (37) senden bir seviye yukarıda: onu canın tamken, tepenin yamaçlarındaki Elder Stranglethorn Tiger'lardan (34-35) uzakta çek."
	["North from {object:3202} to the hilltop just south-west of Nesingwary's camp: {npc:729} (37) prowls there alone. Pull him at full health, clear of the Elder Stranglethorn Tigers (34-35) on the hill's slopes."] = "",

	-- Step 38: Nesingwary's camp
	-- {npc:717} Ajeck Rouack · {object:3202} Grom'gol
	["North to {npc:717} in Nesingwary's camp, then back south to {object:3202}'s zeppelin tower."] = "Kuzeye, Nesingwary'nin kampındaki {npc:717} ile konuş, sonra güneye, {object:3202}'un zeplin kulesine dön.",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Dustwallow's quests are 35-38, and {npc:729} (37) is next. Still below 36 after {object:3202}'s hand-ins? The Snapjaw Crocolisks (35-36) line the river just east of the camp, below the Mosh'Ogg hills: kill them until level 36. Leave the Mosh'Ogg ogres (36-37) above them alone."] = "Dustwallow'un görevleri 35-38. seviye ve sırada {npc:729} (37) var. {object:3202}'daki teslimlerden sonra hâlâ 36'nın altında mısın? Snapjaw Crocolisk'ler (35-36) kampın hemen doğusunda, Mosh'Ogg tepelerinin aşağısında nehir boyunca diziliyor: 36. seviyeye kadar onları öldür. Üstlerindeki Mosh'Ogg ogrelerine (36-37) dokunma.",
	-- ["East of the Mosh'Ogg hills, Shadowmaw Panthers (37-38) stalk the jungle towards the lake; the Stranglethorn Tigresses roam the same ground and now and then drop a pristine fang. Snapjaw Crocolisks line the river just west of the jungle; keep their skins for {npc:2495}. Careful: Shadowmaw Panthers (level 37-38) and Elder Shadowmaw Panthers (level 42-43) use Sneak while out of combat, so they remain hidden until you get near them; the 38s can be two over you: pull them one at a time and leave the Elders alone."] = "Mosh'Ogg tepelerinin doğusunda Shadowmaw Panther'lar (37-38) göle doğru ormanda sinsice dolaşıyor; Stranglethorn Tigress'ler de aynı arazide geziyor ve arada bir kusursuz (pristine) diş düşürüyor. Snapjaw Crocolisk'ler ormanın hemen batısında nehir boyunca diziliyor; derilerini {npc:2495} için sakla. Dikkat: Shadowmaw Panther'lar (37-38. seviye) ve Elder Shadowmaw Panther'lar (42-43. seviye) savaş dışındayken Sneak kullanır, bu yüzden yanlarına gelene kadar görünmezler; 38'ler senden iki seviye yukarıda olabilir: onları tek tek çek, Elder'lara dokunma.",
	-- ["Level 36"] = "36. seviye",
	-- ["Mosh'Ogg camp"] = "Mosh'Ogg kampı",
	-- ["North from {object:3202} to the hilltop just south-west of Nesingwary's camp: {npc:729} prowls there alone.\nCareful: {npc:729} (37) is a level over you: pull him at full health, clear of the Elder Stranglethorn Tigers (34-35) on the hill's slopes."] = "{object:3202}'dan kuzeye, Nesingwary'nin kampının hemen güneybatısındaki tepenin üstüne git: {npc:729} orada tek başına dolaşıyor.\nDikkat: {npc:729} (37) senden bir seviye yukarıda: onu canın tamken, tepenin yamaçlarındaki Elder Stranglethorn Tiger'lardan (34-35) uzakta çek.",
	-- ["On your way back south to {object:3202}, the Lashtail Raptors (35-36) hunt the jungle between the camp and {object:3202}: they count for Hemet and for {npc:2464}. Careful: the 36s can be two over you: pull them one at a time. Carnivorous Weeds (36-38) are rooted in the jungle south of the raptors: walk around them."] = "Güneye, {object:3202}'a dönerken Lashtail Raptor'lar (35-36) kamp ile {object:3202} arasındaki ormanda avlanıyor: hem Hemet hem {npc:2464} için sayılıyorlar. Dikkat: 36'lar senden iki seviye yukarıda olabilir: onları tek tek çek. Carnivorous Weed'ler (36-38) raptorların güneyindeki ormanda kök salmış: etraflarından dolaş.",
	-- ["River Crocolisks lie along the river below the camp. Young Stranglethorn Tigers prowl west of the camp, Young Panthers east of it. Head west past the camp. Stranglethorn Raptors (33-34) hunt the clearings, and the Bloodscalp trolls hold the ruins on the coast: every Bloodscalp can drop a tusk. A {item:4614} is a very rare drop from them: if one drops, read it. Careful: The troll camps have many patrolling mobs, so other trolls often join a fight."] = "River Crocolisk'ler kampın aşağısında nehir boyunca yatıyor. Young Stranglethorn Tiger'lar kampın batısında, Young Panther'lar doğusunda dolaşıyor. Kampı geçip batıya git. Stranglethorn Raptor'lar (33-34) açıklıklarda avlanıyor, Bloodscalp trolleri de kıyıdaki harabeleri tutuyor: her Bloodscalp diş (tusk) düşürebilir. {item:4614} onlardan çok nadir düşer: düşerse oku. Dikkat: Trol kamplarında devriye gezen çok yaratık var, bu yüzden savaşa sık sık başka troller de katılır.",
	-- ["Stranglethorn Tigers (32) roam the hills west of the camp and east of it toward the lake: the arrow takes the eastern ones, on your way to the geologists. Panthers (32) roam the clearings west and south-west of the camp. The Venture Co. Geologists (34-36), who carry the Tumbled Crystals, work the camps by {area:37}, south-east of the camp. Careful: Venture Co. Agents (39) stand among the geologists in the western camps by the Venture Co. house: work the eastern camps, away from them."] = "Stranglethorn Tiger'lar (32) kampın batısındaki tepelerde ve doğusunda göle doğru dolaşıyor: ok, jeologlara giderken doğudakileri gösteriyor. Panther'lar (32) kampın batısındaki ve güneybatısındaki açıklıklarda dolaşıyor. Tumbled Crystal'ları taşıyan Venture Co. Geologist'ler (34-36), kampın güneydoğusunda {area:37} kıyısındaki kamplarda çalışıyor. Dikkat: Venture Co. evinin yanındaki batı kamplarında jeologların arasında Venture Co. Agent'lar (39) duruyor: onlardan uzakta, doğu kamplarında çalış.",
	-- ["The Bloodscalp Headhunters (36-37) in the village on the coast carry the shrunken heads. Careful: the 37s can be two over you: pull them one at a time from the village's edge, never into the middle with the Witch Doctors.\nThe Bloodscalp trolls hold the ruins up the coast north of the reef and the village beyond; every one can drop a {item:3915}. Keep looting pages of The {item:2755}."] = "Kıyıdaki köyde Bloodscalp Headhunter'lar (36-37) küçültülmüş kafaları taşıyor. Dikkat: 37'ler senden iki seviye yukarıda olabilir: onları köyün kenarından tek tek çek, asla Witch Doctor'ların bulunduğu ortaya dalma.\nBloodscalp trolleri resifin kuzeyinde kıyı boyunca uzanan harabeleri ve ötedeki köyü tutuyor; her biri {item:3915} düşürebilir. The {item:2755} sayfalarını toplamaya devam et.",
	-- ["The Elder Stranglethorn Tigers (34-35) roam the hills south-west of the camp. Careful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly."] = "Elder Stranglethorn Tiger'lar (34-35) kampın güneybatısındaki tepelerde dolaşıyor. Dikkat: Trol kampları kaplan alanına yakın; dikkatsiz çekersen troller savaşa katılabilir.",
	-- ["The Mosh'Ogg ogres camp in the hills just east of {object:3202}, on your way back. Kill 10 Brutes and 5 Witch Doctors (36-37); pull them one at a time. Careful: the 37s can be two over you: take them from the camp's western edge, never two together."] = "Mosh'Ogg ogreleri, dönüş yolunda {object:3202}'un hemen doğusundaki tepelerde kamp kurmuş. 10 Brute ve 5 Witch Doctor (36-37) öldür; onları tek tek çek. Dikkat: 37'ler senden iki seviye yukarıda olabilir: onları kampın batı kenarından al, asla ikisini birden çekme.",
	-- ["West past the camp, Crystal Spine Basilisks (34-35) sit on the rocks; every Bloodscalp in the village beyond can drop an ear.\nLeave {npc:729}, the level 37 tiger on the hilltop south-west of the camp, for now: he is two over you here, and this guide comes back to him at its end, from level 36.\nCareful: The raptor nest has young raptors that join the fight when you attack the adults."] = "Kampın ötesinde, batıda Crystal Spine Basilisk'ler (34-35) kayaların üstünde duruyor; daha ötedeki köyde her Bloodscalp kulak düşürebilir.\nKampın güneybatısındaki tepenin üstündeki 37. seviye kaplan {npc:729}'ı şimdilik bırak: burada senden iki seviye yukarıda; rehberin sonunda, 36. seviyeye ulaşınca ona geri dönüyorsun.\nDikkat: Raptor yuvasında, yetişkinlere saldırdığında savaşa katılan genç raptorlar var.",
	-- ["grind on {npc:1152}"] = "{npc:1152} keserek XP topla",
	-- ["{item:277957}, from the Bloodscalp Scouts, Hunters and Mystics"] = "{item:277957}, Bloodscalp Scout, Hunter ve Mystic'lerden",
	-- ["{npc:2464} stands in the middle of {object:3202}, {npc:2497} near the zeppelin tower, {npc:2465} beside the flight master."] = "{npc:2464}, {object:3202}'un ortasında, {npc:2497} zeplin kulesinin yakınında, {npc:2465} uçuş ustasının yanında duruyor.",
	-- ["{npc:2465}: the Shadowmaw claws and the tigress fang come at the end of this guide"] = "{npc:2465}: Shadowmaw pençeleri ve dişi kaplan dişi bu rehberin sonunda geliyor",
	-- ["{npc:717}: {npc:729} (37) comes at the end of this guide, from level 36"] = "{npc:717}: {npc:729} (37) bu rehberin sonunda, 36. seviyeden itibaren geliyor",
	-- ["{quest:629}'s and Zul'Kunda's quests are next, with Bloodscalp Headhunters of 36-37. Still below 35 after {area:35}'s hand-ins? The Elder Stranglethorn Tigers (34-35) roam the hills north of {object:3202}, below Nesingwary's camp: kill them until level 35. The Lashtail Raptors (35-36) beside them are a level higher."] = "Sırada {quest:629} görevi ve Zul'Kunda'nın görevleri var; buralarda 36-37. seviye Bloodscalp Headhunter'lar bulunuyor. {area:35}'deki teslimlerden sonra hâlâ 35'in altında mısın? Elder Stranglethorn Tiger'lar (34-35) {object:3202}'un kuzeyindeki tepelerde, Nesingwary'nin kampının aşağısında dolaşıyor: 35. seviyeye kadar onları öldür. Yanlarındaki Lashtail Raptor'lar (35-36) bir seviye daha yüksek.",
	-- ["{zone:1434}: kill these as you meet them"] = "{zone:1434}: karşına çıktıkça bunları öldür",
}
