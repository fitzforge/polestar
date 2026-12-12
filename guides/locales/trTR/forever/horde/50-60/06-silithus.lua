-- Turkish (trTR): the guide forever/horde/50-60/06-silithus (forever/horde/50-60/06-silithus.guide).
-- Written by `forge i18n guides sync trTR`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Turkish (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Turkish words instead.
-- The comments are rewritten by sync.
return {
	-- Guide
	-- {area:976} Gadgetzan · {zone:1451} Silithus · {zone:1446} Tanaris · {zone:1454} Orgrimmar
	-- was: ["{area:976} first, then {zone:1451}, Un'Goro and back to {zone:1446}."] = "Önce {area:976}, ardından {zone:1451}, Un'Goro ve {zone:1446}'e dönüş."
	["{area:976} first, then {zone:1451}, Un'Goro and back to {zone:1446} and {zone:1454}."] = "",

	-- Step 1: Back from Mount Hyjal
	-- {zone:2482} Mount Hyjal
	["Back from {zone:2482}"] = "{zone:2482}'dan dönüş",
	-- {zone:2482} Mount Hyjal · {area:2255} Everlook · {area:976} Gadgetzan · {npc:9299} Gaeriyan · {npc:7583} Sprinkle · {area:541} Marshal's Refuge · {zone:1451} Silithus
	-- was: ["Back from {zone:2482}: fly from {area:2255} to {area:976} for {npc:9299}, {npc:7583} and Pestlezugg, then on to {area:541} and {zone:1451}."] = "{zone:2482}'dan dönüşte: {npc:9299}, {npc:7583} ve Pestlezugg için {area:2255}'tan {area:976}'a uç, ardından {area:541}'a ve {zone:1451} bölgesine devam et."
	["If you came straight from {zone:2482}: fly from {area:2255} to {area:976} for {npc:9299}, {npc:7583} and Pestlezugg, then on to {area:541} and {zone:1451}."] = "",
	["Yugrek, the Horde flight master"] = "Yugrek, Horde uçuş ustası",

	-- Step 2: Gaeriyan
	-- {item:11243} Videre Elixir · {area:976} Gadgetzan · {npc:9299} Gaeriyan
	["Drink the {item:11243} at the graveyard just east of {area:976}: it kills you, and only as a ghost can you see {npc:9299}, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard."] = "{area:976}'ın hemen doğusundaki mezarlıkta {item:11243} iksirini iç: seni öldürür ve {npc:9299}'ı yalnızca hayaletken, mezarlığın tam kuzeyindeki tepelerde bir kaya yarığında görebilirsin. Orada onunla konuş, sonra bedenine koş ve diril: seni gönderdiği Conspicuous Gravestone o mezarlıkta durur.",

	-- Step 3: Gaeriyan
	-- {npc:9299} Gaeriyan · {item:11243} Videre Elixir · {area:976} Gadgetzan
	["{npc:9299} has already met you. He is seen only as a ghost, after the {item:11243}, in the rocky crevice due north of the graveyard just east of {area:976}."] = "{npc:9299} seninle zaten tanıştı. Yalnızca {item:11243} içtikten sonra, hayalet olarak görülür; {area:976}'ın hemen doğusundaki mezarlığın tam kuzeyindeki kayalık yarıkta.",

	-- Step 4: Sprinkle
	-- {npc:7583} Sprinkle · {area:976} Gadgetzan
	["Only if you carry Umi's third prank: {npc:7583} stands in {area:976}."] = "",
	-- {npc:7583} Sprinkle · {item:12928} Umi's Mechanical Yeti
	["Scare {npc:7583} with {item:12928}"] = "{npc:7583}'ı {item:12928} ile korkut",

	-- Step 5: Alchemist Pestlezugg
	-- {quest:4493} March of the Silithid · {zone:1454} Orgrimmar · {zone:1447} Azshara
	["Inside: {quest:4493}, if you took it in {zone:1454} on the {zone:1447} guide"] = "İçeride: {quest:4493} görevi, {zone:1447} rehberinde {zone:1454}'da aldıysan",

	-- Step 6: Alchemist Pestlezugg
	["Inside"] = "İçeride",

	-- Step 8: Gaeriyan
	-- {object:148504} A Conspicuous Gravestone · {area:976} Gadgetzan · {npc:8737} Linken
	["Alive again, go to {object:148504} in the graveyard just east of {area:976} and use it: it takes the quest. {npc:8737}'s sword goes back to {npc:8737} in Un'Goro: keep it."] = "Yeniden canlanınca {area:976}'ın hemen doğusundaki mezarlıkta bulunan {object:148504}'a git ve onu kullan: görevi o alır. {npc:8737}'in kılıcı Un'Goro'da {npc:8737}'e geri gider: elinde tut.",
	-- {quest:3914} Linken's Sword · {npc:8737} Linken
	["{quest:3914} goes back to {npc:8737} in Un'Goro: keep it."] = "{quest:3914} görevi Un'Goro'daki {npc:8737}'e geri gider: elinde tut.",

	-- Step 9: Marvon Rivetseeker
	-- {npc:7771} Marvon Rivetseeker · {area:1336} Lost Rigger Cove · {area:976} Gadgetzan
	["{npc:7771} camps by the {area:1336} road, south of {area:976}."] = "{npc:7771}, {area:976}'ın güneyinde, {area:1336} yolunun kenarında kamp kurmuş.",

	-- Step 10: Fly to Marshal's Refuge
	-- {area:541} Marshal's Refuge
	["Fly to {area:541}"] = "{area:541}'e uç",
	-- {area:976} Gadgetzan
	["{area:976} flight master"] = "{area:976} uçuş ustası",

	-- Step 11: Marshal's Refuge
	-- {area:541} Marshal's Refuge · {npc:8737} Linken · {npc:9117} J.D. Collie
	["The flight lands at {area:541}. {npc:8737} stands by the cave a few steps from the flight master, and {npc:9117} is inside it."] = "Uçuş {area:541}'a iner. {npc:8737} uçuş ustasından birkaç adım ötedeki mağaranın yanında, {npc:9117} ise mağaranın içinde durur.",
	-- {npc:9117} J.D. Collie
	["{npc:9117}, below ground"] = "{npc:9117}, yerin altında",
	-- {npc:8737} Linken · {npc:9116} Eridan Bluewind · {zone:1448} Felwood
	["{npc:8737}'s next errand goes north to {npc:9116} in {zone:1448}, off this final southern route: leave it."] = "",

	-- Step 12: Quixxil
	-- {npc:10977} Quixxil · {item:12928} Umi's Mechanical Yeti
	["Only if you carry Umi's third prank: scare {npc:10977} with {item:12928}."] = "",
	-- {item:12928} Umi's Mechanical Yeti · {npc:10977} Quixxil
	["Use {item:12928} on {npc:10977}"] = "{npc:10977} üzerinde {item:12928}'yi kullan",
	-- {npc:10977} Quixxil · {item:12928} Umi's Mechanical Yeti
	["Scare {npc:10977} with {item:12928}"] = "{npc:10977}'i {item:12928} ile korkut",

	-- Step 13: Layo Starstrike
	-- {area:3077} Valor's Rest · {zone:1451} Silithus · {npc:13220} Layo Starstrike
	["The pass from Un'Goro comes out at {area:3077}, the graveyard in north-east {zone:1451}. {npc:13220} stands among the graves."] = "Un'Goro'dan gelen geçit, {zone:1451} bölgesinin kuzeydoğusundaki mezarlık olan {area:3077}'e çıkar. {npc:13220} mezarların arasında durur.",

	-- Step 14: The Spirits of Southwind
	-- {area:2738} Southwind Village · {object:179565} Dusty Reliquary · {npc:11801} Rabine Saturna
	["Ride south-west to the ruins of {area:2738}. The {object:179565} for {npc:11801} sits inside one of the ruined houses."] = "Güneybatıya, {area:2738} harabelerine git. {npc:11801} için {object:179565} yıkık evlerden birinin içinde durur.",

	-- Step 16: Cenarion Hold
	-- {area:3077} Valor's Rest · {npc:15189} Beetix Ficklespragg
	["Ride west from {area:3077} to the walled hold in the middle of the desert. {npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{area:3077}'ten batıya, çölün ortasındaki surlarla çevrili kaleye git. {npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 17: Calandrath
	-- {skill:185} Cooking · {npc:15174} Calandrath
	["Cooks with 285 {skill:185} or more: {npc:15174}, the innkeeper you just bound with, wants word of the Twilight's Hammer's sandworm recipe; the cookbook lies in the outpost west of the Hold, where this guide goes later."] = "{skill:185} beceri seviyesi 285 veya üstü olan aşçılar: az önce Hearthstone'unu bağladığın hancı {npc:15174}, Twilight's Hammer'ın kum solucanı tarifi hakkında haber istiyor; yemek kitabı Hold'un batısındaki karakolda, bu rehberin daha sonra gideceği yerde.",

	-- Step 18: Silithus: kill these as you meet them
	-- {zone:1451} Silithus
	["{zone:1451}: kill these as you meet them"] = "{zone:1451}: karşına çıktıkça bunları öldür",
	-- plural, as words: Dredge Strikers = {npc:11740} Dredge Striker · Stonelash Scorpids = {npc:11735} Stonelash Scorpid · Sand Skitterers = {npc:11738} Sand Skitterer
	["Dredge Strikers, Stonelash Scorpids and Sand Skitterers share the sands just north of the hold."] = "Dredge Striker'lar, Stonelash Scorpid'ler ve Sand Skitterer'lar kalenin hemen kuzeyindeki kumlarda birlikte dolaşır.",

	-- Step 19: Twilight Base Camp
	-- plural, as words: Dust Stormers = {npc:11744} Dust Stormer · Desert Rumblers = {npc:11746} Desert Rumbler · Whirling Invaders = {npc:14455} Whirling Invader
	["The glowing tablet fragments lie on the ground around the Twilight camp in the far north-west: pick them up. The Dust Stormers and Desert Rumblers there may carry them too. Careful: the biggest Rumblers and the Whirling Invaders are 58: pull them one at a time."] = "Parlayan tablet parçaları en kuzeybatıdaki Twilight kampının çevresinde yerde durur: topla. Oradaki Dust Stormer'lar ve Desert Rumbler'lar da onları taşıyabilir. Dikkat: en büyük Rumbler'lar ve Whirling Invader'lar 58: onları tek tek çek.",

	-- Step 20: Cenarion Hold
	-- {npc:15189} Beetix Ficklespragg
	["{npc:15189} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15189} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",

	-- Step 21: Hive in the Tower
	-- {item:17346} Encrusted Silithid Object
	-- plural, as words: Hive'Ashi Ambushers = {npc:13301} Hive'Ashi Ambusher
	["Back to Southwind and climb the tower. Stirring the hive at the top brings out Hive'Ashi Ambushers; one carries the {item:17346}."] = "Southwind'e geri dön ve kuleye tırman. Tepedeki kovanı kurcalarsan Hive'Ashi Ambusher'lar ortaya çıkar; biri {item:17346} taşır.",
	-- {quest:8308} Brann Bronzebeard's Lost Letter · {area:2742} Hive'Ashi
	["{quest:8308}: now and then a {area:2742} silithid carries one; right-click it if it drops"] = "{quest:8308}: arada bir {area:2742} silithid'leri bir tane taşır; düşerse sağ tıkla",
	-- {npc:15170} Rutgar Glyphshaper
	["for {npc:15170} at Bronzebeard's Encampment, later in this guide"] = "Bronzebeard's Encampment'taki {npc:15170} için, bu rehberin ilerisinde",

	-- Step 23: Hermit Ortell
	-- {area:3447} Ortell's Hideout
	["Ride south-east to {area:3447} under the Un'Goro cliffs."] = "Güneydoğuya, Un'Goro uçurumlarının altındaki {area:3447}'a git.",
	["Below ground"] = "Yer altında",
	-- {item:20377} Rock Stalker Fang · {npc:11739} Rock Stalker
	["{item:20377} from {npc:11739}, 130 yd south-west"] = "130 yd güneybatıdaki {npc:11739}'lardan {item:20377}",

	-- Step 24: Dredge Crushers and Pincers
	-- plural, as words: Dredge Crushers = {npc:11741} Dredge Crusher
	["Dredge Crushers and Pincers"] = "Dredge Crusher'lar ve Pincer'lar",
	-- plural, as words: Dredge Crushers = {npc:11741} Dredge Crusher · Stonelash Pincers = {npc:11736} Stonelash Pincer
	["Head north along the western dunes; Dredge Crushers and Stonelash Pincers range from here back toward the hold."] = "Batı kumulları boyunca kuzeye git; Dredge Crusher'lar ve Stonelash Pincer'lar buradan kaleye kadar olan alanda bulunur.",
	-- {npc:11741} Dredge Crusher · {area:2738} Southwind Village
	["{npc:11741} walks around {area:2738}: look inside the circle on the map"] = "{npc:11741}, {area:2738} çevresinde dolaşır: haritadaki çemberin içine bak",

	-- Step 25: Flayers and Rock Stalkers
	-- plural, as words: Rock Stalkers = {npc:11739} Rock Stalker
	["Flayers and Rock Stalkers"] = "Flayer'lar ve Rock Stalker'lar",
	-- {area:2744} Hive'Regal · {zone:1451} Silithus
	-- plural, as words: Stonelash Flayers = {npc:11737} Stonelash Flayer · Rock Stalkers = {npc:11739} Rock Stalker
	["Stonelash Flayers and Rock Stalkers roam the dunes north of {area:2744}, in the south-east of {zone:1451}."] = "Stonelash Flayer'lar ve Rock Stalker'lar {zone:1451} bölgesinin güneydoğusunda, {area:2744}'ın kuzeyindeki kumullarda dolaşır.",

	-- Step 26: Twilight Vanguard
	["Twilight Vanguard"] = "Twilight Vanguard",
	-- {npc:11803} Twilight Keeper Exeter · {item:20404} Encrypted Twilight Text · {npc:15306} Bor Wildmane
	["{npc:11803} walks the Vanguard camp in the far south-west. Keep every {item:20404} the cultists drop: {npc:15306} and Ortell want ten each later."] = "{npc:11803}, en güneybatıdaki Vanguard kampında dolaşır. Tarikatçıların düşürdüğü her {item:20404}'i sakla: {npc:15306} ve Ortell daha sonra onar tane ister.",

	-- Step 28: Twilight Post
	-- {npc:15200} Twilight Keeper Mayna
	["{npc:15200} holds the camp in the west."] = "{npc:15200} batıdaki kampı tutar.",

	-- Step 29: Twilight Outpost
	-- {npc:11804} Twilight Keeper Havunth · {area:3425} Cenarion Hold
	-- plural, as words: Encrypted Twilight Texts = {item:20404} Encrypted Twilight Text
	["{npc:11804} stands in the outpost west of {area:3425}. Keep any Encrypted Twilight Texts that drop here too."] = "{npc:11804}, {area:3425}'un batısındaki karakolda durur. Burada düşen Encrypted Twilight Text'leri de sakla.",

	-- Step 30: Sandy Cookbook
	-- {object:180503} Sandy Cookbook · {npc:15174} Calandrath
	["The {object:180503} lies in the outpost, and its torn page goes back to {npc:15174}."] = "{object:180503} karakolda durur; yırtık sayfası {npc:15174}'a geri gider.",

	-- Step 31: Cenarion Hold
	-- {npc:15189} Beetix Ficklespragg · {npc:15190} Noggle Ficklespragg
	["{npc:15189} and {npc:15190} stand upstairs in their building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15189} ve {npc:15190} binalarının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {npc:15306} Bor Wildmane
	["{npc:15306}, on the west side of the Hold"] = "{npc:15306}, Hold'un batı yakasında",

	-- Step 32: Calandrath
	-- {npc:15174} Calandrath · {object:180503} Sandy Cookbook
	["{npc:15174}, the innkeeper, takes the {object:180503}'s torn page."] = "Hancı {npc:15174}, {object:180503}'un yırtık sayfasını alır.",

	-- Step 33: Wanted: Deathclasp
	-- {npc:15196} Deathclasp
	["Wanted: {npc:15196}"] = "Aranıyor: {npc:15196}",
	-- {npc:15196} Deathclasp · {npc:15190} Noggle Ficklespragg · {npc:15182} Vish Kozus
	["{npc:15196}, Terror of the Sands, is a level 59 elite scorpid patrolling the mountains by {npc:15190}'s satchel, at your level: a group choice. The wanted poster stands in the middle of the Hold; {npc:15182} pays out."] = "Terror of the Sands {npc:15196}, {npc:15190}'ın çantasının yakınındaki dağlarda devriye gezen 59. seviye elit bir scorpid, senin seviyende: grupla yapılacak, isteğe bağlı. Aranıyor ilanı Hold'un ortasında durur; ödülü {npc:15182} verir.",

	-- Step 34: Hermit Ortell
	-- {area:3447} Ortell's Hideout · {area:2738} Southwind Village
	["Ride south-east to {area:3447}, in the mountains south of {area:2738}."] = "Güneydoğuya, {area:2738} köyünün güneyindeki dağlarda bulunan {area:3447}'a git.",

	-- Step 35: Noggle's Lost Satchel
	-- {npc:15196} Deathclasp
	["The satchel lies in the mountains of the far south, past Bronzebeard's Encampment. {npc:15196}, an elite scorpid, patrols near it: grab it while he is away."] = "Çanta, Bronzebeard's Encampment'ın ötesinde, en güneydeki dağlarda durur. Elit bir scorpid olan {npc:15196} yakınında devriye gezer: o uzaktayken çantayı kap.",

	-- Step 36: Deathclasp
	-- {npc:15196} Deathclasp
	["With your group: {npc:15196} walks the mountains around the satchel. Pull him away from the other scorpids."] = "Grubunla: {npc:15196} çantanın çevresindeki dağlarda dolaşır. Onu diğer scorpid'lerden uzağa çek.",

	-- Step 37: Dearest Natalia
	-- {npc:15171} Frankal Stonebridge · {npc:15170} Rutgar Glyphshaper
	["{npc:15171} and {npc:15170} camp at Bronzebeard's Encampment, just north of the satchel's mountains. Question them: go through each one's whole conversation; there is no need to fight them."] = "{npc:15171} ve {npc:15170}, çantanın bulunduğu dağların hemen kuzeyindeki Bronzebeard's Encampment'ta kamp kurmuş. Onları sorgula: her birinin konuşmasını sonuna kadar götür; onlarla savaşmana gerek yok.",
	-- {npc:15170} Rutgar Glyphshaper
	["{npc:15170}, if Brann's letter dropped for you"] = "{npc:15170}, Brann'ın mektubu sana düştüyse",

	-- Step 38: Twilight Base Camp
	-- {npc:15306} Bor Wildmane · {area:2739} Twilight Base Camp · {area:3425} Cenarion Hold
	-- plural, as words: Encrypted Twilight Texts = {item:20404} Encrypted Twilight Text · Twilight Avengers = {npc:11880} Twilight Avenger
	["Collect twenty Encrypted Twilight Texts, ten for {npc:15306} and ten for Ortell. The {area:2739} holds only elementals: the texts drop from the Twilight's Hammer cultists of the Vanguard in the far south-west, the Post in the west and the Outpost west of {area:3425}. Take them from the Twilight Avengers and Geolords; leave the Flamereavers and Stonecallers (59-60)."] = "Yirmi Encrypted Twilight Text topla: on tanesi {npc:15306}, on tanesi Ortell için. {area:2739} kampında yalnızca elementaller var: metinler uzak güneybatıdaki Vanguard'ın, batıdaki Post'un ve {area:3425}'un batısındaki Outpost'un Twilight's Hammer kültistlerinden düşer. Onları Twilight Avenger'lardan ve Geolord'lardan al; Flamereaver'ları ve Stonecaller'ları (59-60) bırak.",
	-- {npc:15306} Bor Wildmane
	["ten for each quest: {npc:15306} takes his ten before Ortell"] = "her görev için on tane: {npc:15306} kendi on tanesini Ortell'den önce alır",

	-- Step 39: Twilight Base Camp
	["The spare texts from the cultists"] = "Tarikatçılardan kalan fazla metinler",

	-- Step 40: Back to Cenarion Hold
	-- {area:3425} Cenarion Hold
	["Back to {area:3425}"] = "{area:3425}'a dön",
	-- {npc:15190} Noggle Ficklespragg
	["{npc:15190} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "{npc:15190} binasının üst katında durur: içeriden yukarı çık, ok katları ayırt edemez.",
	-- {area:2744} Hive'Regal
	["Mar'alith's next errand, Into the Maw of Madness, leads into {area:2744} among elites. Skip it."] = "Mar'alith'in sonraki görevi Into the Maw of Madness, elitlerin arasından {area:2744}'ın içine götürür. Atla.",

	-- Step 41: Vish Kozus
	-- {npc:15182} Vish Kozus · {npc:15196} Deathclasp
	["{npc:15182}, Captain of the Guard, pays out for {npc:15196}'s pincer."] = "Muhafız Kaptanı {npc:15182}, {npc:15196}'ın kıskacı için ödül verir.",

	-- Step 43: Layo Starstrike
	-- {area:3077} Valor's Rest · {zone:1451} Silithus
	["Ride north-east to {area:3077}; you leave {zone:1451} through the pass beside it."] = "Kuzeydoğuya, {area:3077}'e git; {zone:1451} bölgesinden yanındaki geçitten çıkarsın.",
	-- {npc:13220} Layo Starstrike · {area:493} Moonglade
	["{npc:13220}'s next errand sends you north to Umber in {area:493}, off this final southern route: leave it."] = "",

	-- Step 45: Marshal's Refuge
	-- {area:541} Marshal's Refuge · {npc:9997} Spraggle Frock
	["You missed this on the Un'Goro guide's loop: through the pass and east along the northern cliffs to {area:541}. {npc:9997} stands beside the flight master."] = "Bunu Un'Goro rehberinin turunda kaçırdın: geçitten geç ve kuzey uçurumları boyunca doğuya, {area:541}'a git. {npc:9997} uçuş ustasının yanında durur.",

	-- Step 46: Krakle
	-- {npc:10302} Krakle · {area:543} Golakka Hot Springs
	["You missed this on the Un'Goro guide's loop: {npc:10302} the goblin sits at {area:543}, just east of the pylon."] = "Bunu Un'Goro rehberinin turunda kaçırdın: goblin {npc:10302}, pylon'un hemen doğusunda, {area:543}'de oturur.",

	-- Step 47: Krakle's Thermometer
	-- {area:537} Fire Plume Ridge · {npc:10302} Krakle
	["The lava vent is near the top of {area:537}, east of {npc:10302}."] = "Lav bacası {area:537}'in tepesine yakın, {npc:10302}'ın doğusunda.",

	-- Step 49: Bungle in the Jungle
	-- {quest:4496} Bungle in the Jungle · {area:976} Gadgetzan · {area:540} Slithering Scar · {area:537} Fire Plume Ridge · {item:11018} Un'Goro Soil
	["Only if you took {quest:4496} in {area:976} on the way here: the Gorishi of the {area:540}, south of {area:537}, drop the Scent Gland, and most of the crater's beasts and plants drop {item:11018}."] = "Yalnızca buraya gelirken {area:976}'da {quest:4496} görevini aldıysan: {area:537}'in güneyindeki {area:540}'daki Gorishi'ler Scent Gland düşürür, kraterin hayvanlarının ve bitkilerinin çoğu da {item:11018} düşürür.",

	-- Step 50: Pawn Captures Queen
	-- {item:11833} Gorishi Queen Lure · {area:540} Slithering Scar · {npc:10041} Gorishi Hive Queen
	["Use the {item:11833} where the arrow points, inside the Gorishi hive of the {area:540}, to call the {npc:10041} (level 56)."] = "{npc:10041}'i (56. seviye) çağırmak için {area:540}'daki Gorishi kovanının içinde, okun gösterdiği yerde {item:11833}'u kullan.",

	-- Step 51: Torwa Pathfinder
	-- {quest:4301} The Mighty U'cha · {area:541} Marshal's Refuge
	["{quest:4301}: his north-east cave is on your way back here from {area:541}"] = "{quest:4301}: kuzeydoğudaki mağarası, {area:541}'dan buraya dönüş yolunun üzerinde",
	-- {npc:9684} Lar'korwi
	["Keep the bait for {npc:9684}'s lair, next (he is level 56)."] = "Yemi sıradaki {npc:9684} ininde kullanmak için sakla (56. seviye).",

	-- Step 52: Lar'korwi
	-- {item:11568} Torwa's Pouch · {npc:9684} Lar'korwi
	["{item:11568} holds the meat and the pheromone mixture. {npc:9684} is level 56 and hits hard."] = "Et ve feromon karışımı {item:11568} içinde. {npc:9684} 56. seviyedir ve sert vurur.",

	-- Step 53: Ringo
	-- {npc:9999} Ringo
	["{npc:9999} sits on the ridge, lost and exhausted."] = "{npc:9999} kayalıkta, kaybolmuş ve bitkin halde oturuyor.",

	-- Step 54: Escort Ringo
	-- {npc:9999} Ringo
	["Escort {npc:9999}"] = "{npc:9999}'ya eskortluk et",
	-- {npc:9999} Ringo · {area:541} Marshal's Refuge · {item:11804} Spraggle's Canteen
	["{npc:9999} faints along the way to {area:541}, and {item:11804} wakes him."] = "{npc:9999}, {area:541}'e giderken yolda bayılır; {item:11804} onu uyandırır.",

	-- Step 56: The Mighty U'cha
	-- {area:541} Marshal's Refuge · {npc:9622} U'cha · {npc:9619} Torwa Pathfinder
	["From {area:541} ride east to the cave in the crater's north-east corner: {npc:9622} (55) sits at its back among his gorillas, well under you now. Then south down the crater's east side to {npc:9619}."] = "{area:541}'dan doğuya, kraterin kuzeydoğu köşesindeki mağaraya git: {npc:9622} (55) mağaranın dibinde gorillerinin arasında oturur, artık senden epey düşük seviyede. Sonra kraterin doğu yakasından güneye, {npc:9619}'ın yanına in.",

	-- Step 58: Tanaris
	-- {npc:9619} Torwa Pathfinder · {area:541} Marshal's Refuge · {area:976} Gadgetzan
	["{npc:9619}'s corner has no flight master: ride north to {area:541} and fly to {area:976}."] = "{npc:9619}'ın bulunduğu köşede uçuş ustası yok: kuzeye, {area:541}'a git ve {area:976}'a uç.",

	-- Step 59: Gadgetzan
	-- {quest:2741} The Super Egg-O-Matic · {area:976} Gadgetzan
	["Still carrying {quest:2741}? The machine stands in the middle of {area:976}."] = "{quest:2741} görevi hâlâ yanında mı? Makine {area:976}'ın ortasında durur.",

	-- Step 62: Fly to Orgrimmar
	-- {area:1637} Orgrimmar
	["Fly to {area:1637}"] = "{area:1637}'a uç",

	-- Step 63: Class trainer
	["Class trainer"] = "Sınıf eğitmeni",

	-- Step 64: Paladin trainer
	["Paladin trainer"] = "Paladin eğitmeni",
	-- {npc:246344} Alodan the Hopeful · {zone:1456} Thunder Bluff · {zone:1454} Orgrimmar
	["{npc:246344} in {zone:1456}; {zone:1454} has no paladin trainer"] = "{zone:1456}'ta {npc:246344}; {zone:1454}'da Paladin eğitmeni yok",

	-- Step 67: Fly to Everlook: Are We There, Yeti?
	-- {area:2255} Everlook · {quest:5163} Are We There, Yeti?
	["Fly to {area:2255}: {quest:5163}"] = "",
	-- {zone:1451} Silithus · {area:2255} Everlook · {npc:10305} Umi Rumplesnicker
	["Only if you carried Umi's third prank through {zone:1451}: fly north to {area:2255} to hand it in to {npc:10305}."] = "",

	-- Step 69: Fly to Moonglade: A Reliquary of Purity
	-- {area:493} Moonglade · {quest:5527} A Reliquary of Purity
	["Fly to {area:493}: {quest:5527}"] = "",
	-- {quest:5527} A Reliquary of Purity · {area:2577} Dire Maul · {area:493} Moonglade · {npc:11801} Rabine Saturna
	["Only if you picked up {quest:5527} after visiting {area:2577}: fly north to {area:493} to return the reliquary to {npc:11801}."] = "",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back from {zone:2482}: fly from {area:2255} to {area:976} for {npc:9299}, {npc:7583} and Pestlezugg, then on to {area:541} and {zone:1451}."] = "{zone:2482}'dan dönüşte: {npc:9299}, {npc:7583} ve Pestlezugg için {area:2255}'tan {area:976}'a uç, ardından {area:541}'a ve {zone:1451} bölgesine devam et.",
	-- ["Keep {quest:3942}: {npc:9116} is at the {area:2479}, on the last guide's way through {zone:1448}."] = "{quest:3942} görevini elinde tut: {npc:9116}, {area:2479}'de, son rehberin {zone:1448} geçişinde.",
	-- ["Use {item:12928} on {npc:7583}, the goblin girl in {area:976}. {npc:10977} and {npc:10978} are scared later in the route."] = "{area:976}'daki goblin kız {npc:7583} üzerinde {item:12928}'yi kullan. {npc:10977} ve {npc:10978} rotanın ilerisinde korkutulacak.",
	-- ["{area:976} first, then {zone:1451}, Un'Goro and back to {zone:1446}."] = "Önce {area:976}, ardından {zone:1451}, Un'Goro ve {zone:1446}'e dönüş.",
	-- ["{npc:10302} sends you to {npc:9298} in {zone:1452}: keep it."] = "{npc:10302} seni {zone:1452} bölgesindeki {npc:9298}'a gönderir: elinde tut.",
	-- ["{npc:11118}, in {area:2255}'s inn, has more mail for you: the Ice Thistle Yetis in the hills south-east of town carry it. Keep it for the last guide, whose ride back north from {area:2249} crosses those hills."] = "{area:2255} hanındaki {npc:11118}'de senin için daha fazla posta var: kasabanın güneydoğusundaki tepelerde dolaşan Ice Thistle Yeti'ler onu taşır. Son rehber için elinde tut; o rehberin {area:2249}'dan kuzeye dönüş yolu bu tepelerden geçer.",
}
