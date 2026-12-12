-- Spanish (Latin America) (esMX): the guide forever/horde/tauren/01-mulgore (forever/horde/tauren/01-mulgore.guide).
-- Written by `forge i18n guides sync esMX`, which keeps every translation (docs/TRANSLATING.md, "Guide texts").
-- Translate the right-hand sides; "" shows the English. Keep each {kind:id} as it is: the game shows its
-- name there in Spanish (Latin America) (the English is listed above the line). A name the English has in the plural, as words,
-- may be written with the singular's token from its "plural, as words" line: "Bandidos ({npc:251918})", "{npc:251918} ×8".
-- A token marked "no name in this language" would show in English: write that name in Spanish (Latin America) words instead.
-- The comments are rewritten by sync.
return {
	-- Step 1: Camp Narache
	-- {area:221} Camp Narache · {npc:2980} Grull Hawkwind
	["You start on the mesa of {area:221}. {npc:2980} and the chief stand by the big tent in the middle."] = "Empiezas en la meseta de {area:221}. {npc:2980} y el jefe están junto a la gran tienda del centro.",
	-- {npc:2981} Chief Hawkwind
	["{npc:2981}, inside"] = "{npc:2981}, adentro",

	-- Step 2: Greatmother Hawkwind
	-- {npc:2991} Greatmother Hawkwind · {object:2907} Water Pitcher
	["{npc:2991} sits by the tent on the camp's eastern edge; the {object:2907} stands next to her."] = "{npc:2991} está sentada junto a la tienda del borde este del campamento; {object:2907} está a su lado.",

	-- Step 3: Camp Narache: kill these as you meet them
	-- {area:221} Camp Narache
	["{area:221}: kill these as you meet them"] = "{area:221}: mata a estos según te los encuentres",
	-- {npc:2980} Grull Hawkwind
	["Plainstriders roam the mesa all around the camp: take their meat and feathers on the way back to {npc:2980}."] = "Los zancudos de llanura recorren la meseta alrededor del campamento: consigue su carne y sus plumas de camino de vuelta con {npc:2980}.",

	-- Step 4: Grull Hawkwind
	-- {npc:3059} Harutt Thunderhorn
	["{npc:3059}, the warrior trainer; inside"] = "{npc:3059}, el instructor de guerreros; adentro",
	-- {npc:3061} Lanka Farshot
	["{npc:3061}, the hunter trainer"] = "{npc:3061}, la instructora de cazadores",
	-- {npc:3062} Meela Dawnstrider
	["{npc:3062}, the shaman trainer in camp"] = "{npc:3062}, la instructora de chamanes del campamento",
	-- {npc:3060} Gart Mistrunner
	["{npc:3060}, the druid trainer beside him"] = "{npc:3060}, el instructor de druidas a su lado",
	["Inside"] = "Adentro",

	-- Step 5: The Hunt Continues
	-- {npc:6775} Antur Fallow
	-- plural, as words: Mountain Cougars = {npc:2961} Mountain Cougar
	["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, then hunt the cougars south through the hills towards the Seer's tent at their foot."] = "{npc:6775} está en el extremo oeste del campamento, en la esquina noroeste de las colinas donde merodean los Pumas monteses ({npc:2961}): toma su misión y luego caza los pumas hacia el sur por las colinas, rumbo a la tienda del Vidente, al pie de ellas.",

	-- Step 6: Seer Graytongue
	["The Seer's tent stands at the foot of the cougars' hills."] = "La tienda del Vidente está al pie de las colinas de los pumas.",

	-- Step 7: The shrine of An'she and Mu'sha
	["The shrine of An'she and Mu'sha"] = "El santuario de An'she y Mu'sha",
	-- {object:660739} Ritual Fire (no name in this language: may be words)
	["The incense burns out in ten minutes: run straight east along the southern hills to the {object:660739}."] = "El incienso se consume en diez minutos: corre directo al este por las colinas del sur hasta {object:660739}.",

	-- Step 8: Grull Hawkwind
	-- {area:221} Camp Narache
	["Back north-west up to {area:221}."] = "Regresa al noroeste, subiendo hasta {area:221}.",
	-- {npc:3209} Brave Windfeather · {npc:2980} Grull Hawkwind · {area:221} Camp Narache
	["{npc:3209}, next to {npc:2980}; walks around {area:221}: look inside the circle on the map"] = "{npc:3209}, junto a {npc:2980}; da vueltas por {area:221}: búscalo dentro del círculo del mapa",

	-- Step 9: Red Cloud Mesa: kill these as you meet them
	-- {area:220} Red Cloud Mesa
	["{area:220}: kill these as you meet them"] = "{area:220}: mata a estos según te los encuentres",
	-- {npc:8554} Chief Sharptusk Thornmantle · {object:3076} Dirt-stained Map
	-- plural, as words: Battleboars = {npc:2966} Battleboar
	["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {object:3076} lies on the ground in the camp."] = "Los jabaguerreros pastan al norte del santuario; los jabaespines Erizapúas ocupan el barranco al noreste. {npc:8554} está en su extremo este y {object:3076} está en el suelo del campamento.",
	["Below ground"] = "Bajo tierra",

	-- Step 10: Deathskip to Red Cloud Mesa
	-- {area:220} Red Cloud Mesa
	["Deathskip to {area:220}"] = "Muere para volver rápido a {area:220}",
	-- {npc:2954} Bristleback Battleboar · {npc:6491} Spirit Healer
	["Die to the mobs at 63.7,78.4 ({npc:2954}): a death there sends you to this graveyard. Release your spirit and take the {npc:6491}'s resurrection."] = "Muere ante los enemigos en 63.7,78.4 ({npc:2954}): morir ahí te manda a este cementerio. Libera tu espíritu y acepta la resurrección del {npc:6491}.",

	-- Step 11: Camp Narache
	["Back west to the camp."] = "De vuelta al oeste al campamento.",
	-- {npc:3209} Brave Windfeather · {area:221} Camp Narache
	["{npc:3209} walks around {area:221}: look inside the circle on the map"] = "{npc:3209} da vueltas por {area:221}: búscalo dentro del círculo del mapa",

	-- Step 12: Seer Ravenfeather
	-- {npc:5888} Seer Ravenfeather · {area:221} Camp Narache · {quest:1519} Call of Earth
	["{npc:5888} stands in {area:221}. {quest:1519} needs level 4, which you reach with the turn-ins here."] = "{npc:5888} está en {area:221}. {quest:1519} necesita nivel 4, que alcanzas con las entregas de aquí.",

	-- Step 13: Ritual Salve
	-- {area:358} Brambleblade Ravine
	-- plural, as words: Bristleback Shamans = {npc:2953} Bristleback Shaman
	["Back east to {area:358}: the Bristleback Shamans stand among the quilboar there."] = "De vuelta al este a {area:358}: los Chamanes Erizapúas ({npc:2953}) están entre los jabaespines de allí.",

	-- Step 14: Call of Earth
	-- {item:6635} Earth Sapta · {npc:5891} Minor Manifestation of Earth
	["Only the {item:6635} shows the {npc:5891}, on the mesa east of the camp."] = "Solo {item:6635} muestra al {npc:5891}, en la meseta al este del campamento.",
	-- {npc:5888} Seer Ravenfeather · {npc:5873} Stoneskin Totem · {item:5175} Earth Totem
	["{npc:5888}: {npc:5873} and your {item:5175}"] = "{npc:5888}: {npc:5873} y tu {item:5175}",

	-- Step 15: Kaga Wildhoof
	-- {npc:265810} Kaga Wildhoof · {area:222} Bloodhoof Village · {area:220} Red Cloud Mesa · {spell:1229451} Boosted Rest · {zone:1456} Thunder Bluff · {zone:1413} Barrens
	["{npc:265810} waits on the road just south of {area:222}, north out of {area:220}, and sitting by her campfire gives {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "{npc:265810} espera en el camino justo al sur de {area:222}, al norte saliendo de {area:220}, y sentarte junto a su hoguera da {spell:1229451}. Con una profesión aprendida, Kaga también ofrece su Campamento 101, que retoma su instructor: en Pezuña de Sangre, en la parada de {zone:1456}, o en el oeste de {zone:1413} para ingeniería.",
	-- {spell:1229451} Boosted Rest
	["/sit by Kaga's campfire until you get {spell:1229451}"] = "Usa /sentarse junto a la fogata de Kaga hasta obtener {spell:1229451}",

	-- Step 16: Camping 101: Skinning
	-- {npc:6290} Yonn Deepcut · {skill:393} Skinning
	["{npc:6290} takes it once your {skill:393} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:6290} la recibe cuando tu habilidad de {skill:393} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:6290} Yonn Deepcut
	["{npc:265810}: for {npc:6290}"] = "{npc:265810}: para {npc:6290}",

	-- Step 17: Camping 101: Leatherworking
	-- {npc:3069} Chaw Stronghide · {skill:165} Leatherworking
	["{npc:3069} takes it once your {skill:165} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3069} la recibe cuando tu habilidad de {skill:165} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:3069} Chaw Stronghide
	["{npc:265810}: for {npc:3069}"] = "{npc:265810}: para {npc:3069}",

	-- Step 18: Camping 101: First Aid
	-- {npc:5939} Vira Younghoof · {skill:129} First Aid
	["{npc:5939} takes it once your {skill:129} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5939} la recibe cuando tu habilidad de {skill:129} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:5939} Vira Younghoof
	["{npc:265810}: for {npc:5939}"] = "{npc:265810}: para {npc:5939}",

	-- Step 19: Camping 101: Fishing
	-- {npc:5938} Uthan Stillwater · {skill:356} Fishing
	["{npc:5938} takes it once your {skill:356} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:5938} la recibe cuando tu habilidad de {skill:356} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:5938} Uthan Stillwater
	["{npc:265810}: for {npc:5938}"] = "{npc:265810}: para {npc:5938}",

	-- Step 20: Camping 101: Herbalism
	-- {npc:3013} Komin Winterhoof · {skill:182} Herbalism
	["{npc:3013} takes it once your {skill:182} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3013} la recibe cuando tu habilidad de {skill:182} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:3013} Komin Winterhoof
	["{npc:265810}: for {npc:3013}"] = "{npc:265810}: para {npc:3013}",

	-- Step 21: Camping 101: Mining
	-- {npc:3001} Brek Stonehoof · {skill:186} Mining
	["{npc:3001} takes it once your {skill:186} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:3001} la recibe cuando tu habilidad de {skill:186} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:3001} Brek Stonehoof
	["{npc:265810}: for {npc:3001}"] = "{npc:265810}: para {npc:3001}",

	-- Step 22: Camping 101: Alchemy
	-- {npc:11047} Kray · {skill:171} Alchemy
	["{npc:11047} takes it once your {skill:171} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11047} la recibe cuando tu habilidad de {skill:171} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:11047} Kray
	["{npc:265810}: for {npc:11047}"] = "{npc:265810}: para {npc:11047}",

	-- Step 23: Camping 101: Blacksmithing
	-- {npc:10278} Thrag Stonehoof · {skill:164} Blacksmithing
	["{npc:10278} takes it once your {skill:164} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:10278} la recibe cuando tu habilidad de {skill:164} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:10278} Thrag Stonehoof
	["{npc:265810}: for {npc:10278}"] = "{npc:265810}: para {npc:10278}",

	-- Step 24: Camping 101: Enchanting
	-- {npc:11071} Mot Dawnstrider · {skill:333} Enchanting
	["{npc:11071} takes it once your {skill:333} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11071} la recibe cuando tu habilidad de {skill:333} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:11071} Mot Dawnstrider
	["{npc:265810}: for {npc:11071}"] = "{npc:265810}: para {npc:11071}",

	-- Step 25: Camping 101: Tailoring
	-- {npc:11051} Vhan · {skill:197} Tailoring
	["{npc:11051} takes it once your {skill:197} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:11051} la recibe cuando tu habilidad de {skill:197} llegue a 20: recolecta o fabrica hasta entonces; mientras tanto, la guía sigue.",
	-- {npc:265810} Kaga Wildhoof · {npc:11051} Vhan
	["{npc:265810}: for {npc:11051}"] = "{npc:265810}: para {npc:11051}",

	-- Step 26: Camping 101: Engineering
	-- {npc:10993} Twizwick Sprocketgrind · {skill:202} Engineering
	["{npc:10993} takes it once your {skill:202} skill is 20: gather or craft until then, the guide carries on meanwhile."] = "{npc:10993} la retoma cuando tu habilidad de {skill:202} llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.",
	-- {npc:265810} Kaga Wildhoof · {npc:10993} Twizwick Sprocketgrind · {zone:1413} Barrens
	["{npc:265810}: for {npc:10993}, in the western {zone:1413}"] = "{npc:265810}: para {npc:10993}, en el oeste de {zone:1413}",

	-- Step 27: Bloodhoof Village
	-- {npc:3063} Krang Stonehoof
	-- plural, as words: Novice Warriors = {npc:10721} Novice Warrior
	["{npc:3063}'s quest: beat three Novice Warriors (or players in duels) next to him."] = "Misión de {npc:3063}: vence a tres Guerreros novicios ({npc:10721}) (o a jugadores en duelos) a su lado.",
	-- {npc:3222} Brave Wildrunner · {area:222} Bloodhoof Village
	["{npc:3222} walks around {area:222}: look inside the circle on the map"] = "{npc:3222} da vueltas por {area:222}: búscalo dentro del círculo del mapa",

	-- Step 28: Bloodhoof Village
	-- {npc:3067} Pyall Silentstride
	["{npc:3067}: Camping 101 asks you to learn it"] = "{npc:3067}: Campamento 101 te pide aprenderla",

	-- Step 29: Yonn Deepcut
	-- {npc:6290} Yonn Deepcut · {npc:3067} Pyall Silentstride · {quest:97936} Camping 101: Skinning
	["{npc:6290}, beside {npc:3067}: {quest:97936}"] = "{npc:6290}, junto a {npc:3067}: {quest:97936}",

	-- Step 30: Chaw Stronghide
	-- {npc:3069} Chaw Stronghide · {npc:3067} Pyall Silentstride · {quest:97934} Camping 101: Leatherworking
	["{npc:3069}, beside {npc:3067}: {quest:97934}"] = "{npc:3069}, junto a {npc:3067}: {quest:97934}",

	-- Step 33: Poison Water
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop · Adult Plainstriders = {npc:2956} Adult Plainstrider · Elder Plainstriders = {npc:2957} Elder Plainstrider · Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["Prairie Wolves, Wiry Swoops and Adult Plainstriders roam the plains around the village; the plains just south of it, toward the well, hold them without the Elder Plainstriders (8-9) and Prairie Wolf Alphas (9-10) that roam farther out."] = "Los lobos de pradera, los Aguilones nervudos y los Zancudos de llanura adultos recorren las llanuras alrededor de la aldea; las llanuras justo al sur, hacia el pozo, los tienen sin los Zancudos de llanura viejos (8-9) ni los Lobos alfa de pradera (9-10) que recorren más lejos.",
	-- plural, as words: Wiry Swoops = {npc:2969} Wiry Swoop
	["Wiry Swoops south-east of the village"] = "",
	-- {object:2910} Well Stone
	["{object:2910}, 170 yd east"] = "{object:2910}, a 170 m al este",

	-- Step 35: Winterhoof Water Well
	-- {npc:2988} Morin Cloudstalker · {quest:99079} Longwalker Malah · {area:821} Rolling Plains
	["The well lies south-east of the village. {npc:2988} camps beside it, and {quest:99079} stands on the {area:821} a little east."] = "El pozo está al sureste de la aldea. {npc:2988} acampa a su lado, y {quest:99079} está en {area:821}, un poco al este.",
	-- {npc:2988} Morin Cloudstalker
	["{npc:2988} walks around here: look inside the circle on the map"] = "{npc:2988} da vueltas por aquí: búscalo dentro del círculo del mapa",

	-- Step 37: Mulgore: kill these as you meet them
	-- {zone:1412} Mulgore
	["{zone:1412}: kill these as you meet them"] = "{zone:1412}: mata a estos según te los encuentres",
	-- {quest:96130} Chakuyak · {npc:3056} Ghost Howl
	-- plural, as words: Prairie Stalkers = {npc:2959} Prairie Stalker · Flatland Cougars = {npc:3035} Flatland Cougar
	["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it.\nCareful: {npc:3056} (12, a rare white wolf) roams the plains too: leave it be."] = "{quest:96130}, un lobo solitario, merodea las llanuras al oeste del poblado. Los acechadores de pradera y los pumas de las estepas recorren las llanuras al norte y al oeste.\nCuidado: {npc:3056} (12, un lobo blanco raro) también recorre las llanuras: déjalo tranquilo.",

	-- Step 38: Bloodhoof Village
	-- {npc:277182} Ahab Wheathoof · {item:287505} Tender Strider Meat
	["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182} está en el borde norte del poblado. Kyle quiere {item:287505} de los zancudos de llanura.",

	-- Step 39: Thunderhorn Water Well
	-- {item:287505} Tender Strider Meat
	-- plural, as words: Adult Plainstriders = {npc:2956} Adult Plainstrider
	["The well lies north of the village. Adult Plainstriders graze around it: they drop the {item:287505} for Kyle."] = "El pozo está al norte de la aldea. Los zancudos de llanura adultos pastan a su alrededor: sueltan {item:287505} para Kyle.",

	-- Step 40: Bloodhoof Village
	-- {npc:277154} Kyle the Frenzied · {item:287505} Tender Strider Meat
	["{npc:277154} runs around the village: give him the {item:287505}"] = "{npc:277154} corre por la aldea: dale {item:287505}",
	-- {npc:277182} Ahab Wheathoof
	["{npc:277182}, at the north end of the village"] = "{npc:277182}, en el extremo norte del poblado",

	-- Step 41: Dwarven Digging
	-- {area:222} Bloodhoof Village · {area:404} Bael'dun Digsite
	-- plural, as words: Prospector's Picks = {item:4702} Prospector's Pick
	["Head west from {area:222} to the {area:404}: the dwarves (level 7-9) carry the Prospector's Picks."] = "",
	-- {item:4703} Broken Tools
	["{item:4703}, at the digsite forge"] = "{item:4703}, en la forja de la excavación",

	-- Step 42: Sharing the Land
	-- {area:818} Palemane Rock · {npc:272203} Perith Stormhoof
	["South of the digsite, the Palemane gnolls (level 5-8) hold {area:818}. {npc:272203} is held in their camp: lead him out."] = "",
	-- {npc:2950} Palemane Skinner · {area:16677} Bristleback Retreat
	["{npc:2950} walks around {area:16677}: look inside the circle on the map"] = "{npc:2950} da vueltas por {area:16677}: búscalo dentro del círculo del mapa",
	-- {npc:2951} Palemane Poacher
	["{npc:2951}, below ground"] = "{npc:2951}, bajo tierra",

	-- Step 44: The Ravaged Caravan
	-- {zone:1456} Thunder Bluff
	["The wrecked caravan lies north-east of the village, east of the road to {zone:1456}."] = "La caravana destrozada está al noreste del poblado, al este del camino a {zone:1456}.",

	-- Step 45: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["South to the {area:396}, south-east of the village."] = "Al sur hasta {area:396}, al sureste del poblado.",

	-- Step 46: Venture Co. Workers
	-- plural, as words: Venture Co. Workers = {npc:2978} Venture Co. Worker
	["Venture Co. Workers"] = "Trabajadores de Ventura y Cía.",
	-- {quest:764} The Venture Co. · {npc:3051} Supervisor Fizsprocket
	-- plural, as words: Prairie Wolf Alphas = {npc:2960} Prairie Wolf Alpha
	["The goblins work the hills north-east of the well, around the mine's mouth: the Workers and Supervisors outside are all {quest:764} needs. Prairie Wolf Alphas roam among the wolves on the plains on the way.\nCareful: stay out of the mine itself, where the goblins stand close together and {npc:3051} is level 12."] = "Los goblins trabajan en las colinas al noreste del pozo, alrededor de la entrada de la mina: los trabajadores y controladores de afuera son todo lo que necesita {quest:764}. Los lobos alfa de pradera recorren las llanuras entre los lobos, de camino.\nCuidado: no entres en la mina, donde los goblins están muy juntos y {npc:3051} es de nivel 12.",

	-- Step 47: Galak centaurs
	["Galak centaurs"] = "Centauros Galak",
	-- {npc:275767} Herak the Pillager
	["South-east to the Galak camp on the plains east of the well; Herak leads them.\nCareful: {npc:275767} is level 11: clear the centaurs around him first and fight him alone."] = "Al sureste hasta el campamento Galak en las llanuras al este del pozo; Herak los dirige.\nCuidado: {npc:275767} es de nivel 11: despeja primero a los centauros a su alrededor y pelea con él a solas.",

	-- Step 48: Morin Cloudstalker
	-- {area:396} Winterhoof Water Well
	["Back west to the {area:396}."] = "De vuelta al oeste hasta {area:396}.",

	-- Step 49: Bloodhoof Village
	-- {npc:2993} Baine Bloodhoof · {npc:3057} Cairne Bloodhoof · {zone:1456} Thunder Bluff
	["{npc:2993}, for {npc:3057} in {zone:1456}"] = "{npc:2993}, para {npc:3057} en {zone:1456}",

	-- Step 50: Wildmane Water Well
	-- {zone:1456} Thunder Bluff · {area:398} Wildmane Water Well · {zone:1412} Mulgore
	["Cross north-west past {zone:1456} to the {area:398} in the far north of {zone:1412}."] = "Cruza al noroeste pasando {zone:1456} hasta {area:398}, en el extremo norte de {zone:1412}.",

	-- Step 51: Seer Wiserunner
	-- {npc:2984} Seer Wiserunner · {area:404} Bael'dun Digsite
	["{npc:2984} stands at the edge of the {area:404}, south of the well."] = "{npc:2984} está al borde de {area:404}, al sur del pozo.",

	-- Step 52: Dangers of the Windfury
	-- {area:819} Windfury Ridge
	["The Windfury harpies hold {area:819}, north and west of the well."] = "Las arpías Viento Furioso ocupan {area:819}, al norte y al oeste del pozo.",

	-- Step 53: Bloodhoof Village
	-- {npc:2948} Mull Thunderhorn · {zone:1456} Thunder Bluff
	["{npc:2948}, for Hamuul in {zone:1456}"] = "{npc:2948}, para Hamuul en {zone:1456}",

	-- Step 54: Yaw Sharpmane
	-- {npc:3065} Yaw Sharpmane · {area:222} Bloodhoof Village · {item:15908} Taming Rod · {npc:2956} Adult Plainstrider · {npc:2959} Prairie Stalker · {npc:2970} Swoop
	["{npc:3065} stands at the north end of {area:222}. Tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a {npc:2970} to the north-west."] = "{npc:3065} está en el extremo norte de {area:222}. Doma con {item:15908}: un {npc:2956} en las llanuras, un {npc:2959} al norte de la aldea y un {npc:2970} al noroeste.",
	-- {item:15908} Taming Rod
	["Tame it with the {item:15908}"] = "Domestícalo con {item:15908}",

	-- Step 55: Red Rocks
	-- {area:225} Red Rocks · {zone:1456} Thunder Bluff · {npc:3233} Lorekeeper Raintotem · {npc:2994} Ancestral Spirit
	-- plural, as words: Bristleback Interlopers = {npc:3232} Bristleback Interloper
	["Head north to {area:225}, east of {zone:1456}. {npc:3233} stands at the foot of the rocks; the Bristleback Interlopers dig at the burial ground and the {npc:2994} waits on top."] = "Ve al norte hasta {area:225}, al este de {zone:1456}. {npc:3233} está al pie de las rocas; los Intrusos Erizapúas ({npc:3232}) excavan en el cementerio y el {npc:2994} espera en la cima.",
	-- {item:5203} Flatland Prowler Claw · {area:225} Red Rocks
	-- plural, as words: Flatland Prowlers = {npc:3566} Flatland Prowler
	["{item:5203}: Flatland Prowlers roam the plains around {area:225}"] = "{item:5203}: los merodeadores de las estepas recorren las llanuras alrededor de {area:225}",

	-- Step 56: Thunder Bluff
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}'s tent"] = "La tienda de {npc:3057}",

	-- Step 57: Thunder Bluff
	-- {npc:2995} Tal · {npc:3057} Cairne Bloodhoof
	["Ride a lift up to the mesas. {npc:2995} keeps the wind riders on the central rise; {npc:3057} stands in the great tent there."] = "Sube en un elevador a las mesetas. {npc:2995} cuida a los jinetes del viento en la elevación central; {npc:3057} está en la gran tienda de allí.",
	-- {npc:3057} Cairne Bloodhoof · {npc:3058} Arra'chea · {zone:1456} Thunder Bluff
	["{npc:3057}: {npc:3058} roams the plains east of {zone:1456}"] = "",

	-- Step 58: Traditions of the Bluff
	-- {npc:269068} Eylah Sunhorn · {npc:3014} Nida Winterhoof · {npc:3012} Nata Dawnstrider · {npc:3005} Mahu · {npc:3027} Naal Mistrunner
	["{npc:269068} wants tauren incense, made from four parts that {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier sell."] = "{npc:269068} quiere incienso tauren, hecho con cuatro partes que venden {npc:3014}, la herborista; {npc:3012}, proveedora de encantamiento; {npc:3005}, proveedor de peletería, y {npc:3027}, proveedor de cocina.",
	-- {npc:2987} Eyahn Eagletalon · {npc:269068} Eylah Sunhorn
	["{npc:2987}, beside {npc:269068}"] = "{npc:2987}, junto a {npc:269068}",
	-- {item:278079} Bundle of Herbs · {npc:3014} Nida Winterhoof
	["{item:278079}, from {npc:3014}"] = "{item:278079}, de {npc:3014}",
	-- {item:278080} Bundle of Dried Cedar Twigs · {npc:3012} Nata Dawnstrider
	["{item:278080}, from {npc:3012}"] = "{item:278080}, de {npc:3012}",
	-- {item:278081} Sinew Thread · {npc:3005} Mahu
	["{item:278081}, from {npc:3005}"] = "{item:278081}, de {npc:3005}",
	-- {item:278083} Ceremonial Flint and Tinder · {npc:3027} Naal Mistrunner
	["{item:278083}, from {npc:3027}"] = "{item:278083}, de {npc:3027}",
	-- {npc:6746} Innkeeper Pala · {quest:5922} Moonglade
	["{npc:6746}, at the south end of the central rise: the hearth from {quest:5922} brings you back here"] = "{npc:6746}, en el extremo sur de la elevación central: la piedra de hogar de {quest:5922} te trae de vuelta aquí",
	-- {npc:6746} Innkeeper Pala · {quest:5926} Heeding the Call · {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:6746}: {quest:5926}, for {npc:3033} on {area:1639}"] = "{npc:6746}: {quest:5926}, para {npc:3033} en {area:1639}",

	-- Step 65: Hunter Rise
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Use the {item:278078} at the ceremonial mat and burner on the south-facing cliff of {area:1641}."] = "Usa {item:278078} en la estera ceremonial y el quemador del acantilado sur de {area:1641}.",
	-- {item:278078} Prepared Incense · {area:1641} Hunter Rise
	["Spread the {item:278078} off {area:1641}"] = "Esparce {item:278078} desde {area:1641}",
	-- {npc:3441} Melor Stonehoof · {quest:860} Sergra Darkthorn
	["{npc:3441}: for {quest:860} at the Crossroads"] = "{npc:3441}: para {quest:860} en el Cruce",
	-- {npc:3039} Holt Thunderhorn · {npc:3041} Torm Ragetotem
	["{npc:3039}, beside {npc:3041}"] = "{npc:3039}, junto a {npc:3041}",

	-- Step 67: Ansekhwa
	-- {spell:199} Two-Handed Maces · {npc:11869} Ansekhwa
	["While you're here: learn {spell:199} from {npc:11869} (10 silver); two-handers level a Warrior fastest."] = "Ya que estás aquí: aprende {spell:199} con {npc:11869} (10 de plata); las armas de dos manos hacen subir de nivel más rápido a un guerrero.",

	-- Step 68: Ansekhwa
	-- {npc:11869} Ansekhwa
	["While you're here: learn Staves from {npc:11869} (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most."] = "Ya que estás aquí: aprende Bastones con {npc:11869} (10 de plata); el arma cuerpo a cuerpo de un cazador vale sobre todo por sus estadísticas, y las de dos manos son las que más tienen.",

	-- Step 69: Class trainer
	["Class trainer"] = "Instructor de clase",

	-- Step 70: Rogue trainer
	["Rogue trainer"] = "Instructor de pícaros",
	-- {npc:3155} Rwag · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3155} in {zone:1411}; {zone:1412} has no rogue trainer"] = "{npc:3155} en {zone:1411}; {zone:1412} no tiene instructor de pícaros",

	-- Step 71: Warlock trainer
	["Warlock trainer"] = "Instructor de brujos",
	-- {npc:3156} Nartok · {zone:1411} Durotar · {zone:1412} Mulgore
	["{npc:3156} in {zone:1411}; {zone:1412} has no warlock trainer"] = "{npc:3156} en {zone:1411}; {zone:1412} no tiene instructor de brujos",

	-- Step 73: Arra'chea
	-- {npc:3058} Arra'chea · {zone:1456} Thunder Bluff · {area:225} Red Rocks
	["{npc:3058} (level 11), a black kodo, roams the plains east of {zone:1456} between {area:225} and the cliffs: kill him for his horn before heading back up the lift."] = "",

	-- Step 74: Clarice Foster
	-- {npc:5543} Clarice Foster · {area:2197} Pools of Vision · {area:1640} Spirit Rise
	["{npc:5543} stands in the {area:2197}, the cave under {area:1640}: go down inside, the arrow cannot tell the floors apart."] = "{npc:5543} está en {area:2197}, la cueva debajo de {area:1640}: baja por dentro, la flecha no distingue los pisos.",
	-- {npc:5906} Xanis Flameweaver · {npc:5543} Clarice Foster · {area:1640} Spirit Rise
	["{npc:5906}, a few steps from {npc:5543} on {area:1640}"] = "{npc:5906}, a pocos pasos de {npc:5543} en {area:1640}",

	-- Step 75: Eyahn Eagletalon
	-- {npc:3057} Cairne Bloodhoof
	["{npc:3057}, in the great tent nearby"] = "",

	-- Step 76: Elder Rise
	-- {npc:5769} Arch Druid Hamuul Runetotem · {npc:3448} Tonga Runetotem
	["{npc:5769}: for {npc:3448} at the Crossroads"] = "{npc:5769}: para {npc:3448} en el Cruce",

	-- Step 77: Turak Runetotem
	-- {npc:3033} Turak Runetotem · {area:1639} Elder Rise
	["{npc:3033} trains druids in the Cenarion Circle's tent on {area:1639}."] = "{npc:3033} entrena a los druidas en la tienda del Círculo Cenarion en {area:1639}.",

	-- Step 78: Moonglade
	-- {spell:18960} Teleport: Moonglade · {npc:11802} Dendrite Starblaze · {area:2361} Nighthaven · {quest:5930} Great Bear Spirit
	["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the north-western woods. {npc:11802} stands upstairs in his building: go up inside, the arrow cannot tell the floors apart."] = "Lanza {spell:18960}. {npc:11802} está en {area:2361}; {quest:5930} está en el bosque del noroeste. {npc:11802} está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.",

	-- Step 79: Back to Thunder Bluff
	-- {area:1639} Elder Rise
	["Cross to {area:1639}."] = "Cruza a {area:1639}.",

	-- Step 80: The Moonkin Stone
	-- {object:177525} Moonkin Stone
	["The {object:177525}"] = "{object:177525}",
	-- {zone:1412} Mulgore · {item:15710} Cenarion Lunardust
	["The stone stands in the pass out of {zone:1412}, on your way east. Use the {item:15710} there and defeat Lunaclaw."] = "La piedra está en el paso que sale de {zone:1412}, de camino al este. Usa {item:15710} allí y derrota a Garraluna.",

	-- Step 81: Into Mulgore
	-- {zone:1412} Mulgore
	["Into {zone:1412}"] = "Hacia {zone:1412}",
	-- {area:1639} Elder Rise · {zone:1456} Thunder Bluff · {zone:1412} Mulgore · {zone:1413} Barrens
	["From {area:1639}, take {zone:1456}'s north lift down: at its foot the way runs east along the ledge, then south-east across {zone:1412} to the {zone:1413}."] = "Desde {area:1639}, baja por el elevador norte de {zone:1456}: al pie, el camino va al este por la cornisa y luego al sureste a través de {zone:1412} hasta {zone:1413}.",

	-- Step 83: Into Barrens
	-- {zone:1413} Barrens
	["Into {zone:1413}"] = "Hacia {zone:1413}",

	-- Step 84: Kirge Sternhorn
	-- {npc:3418} Kirge Sternhorn · {area:378} Camp Taurajo · {zone:1412} Mulgore · {area:458} Gold Road
	["{npc:3418} stands at {area:378}, where the road from {zone:1412} meets the {area:458} north to the Crossroads."] = "{npc:3418} está en {area:378}, donde el camino de {zone:1412} se une a {area:458}, que va al norte hacia El Cruce.",
	-- {npc:3418} Kirge Sternhorn · {npc:3429} Thork
	["{npc:3418}: for {npc:3429} at the Crossroads"] = "{npc:3418}: para {npc:3429} en El Cruce",
	-- {npc:10378} Omusa Thunderhorn · {npc:3418} Kirge Sternhorn
	["{npc:10378}, beside {npc:3418}"] = "{npc:10378}, junto a {npc:3418}",

	-- Step 86: The Crossroads
	-- {zone:1412} Mulgore · {npc:3448} Tonga Runetotem · {quest:860} Sergra Darkthorn · {npc:3615} Devrak · {area:380} The Crossroads · {zone:1421} Silverpine Forest · {zone:1413} Barrens
	["Leave {zone:1412} by the south-eastern pass and follow the road to the Crossroads. {npc:3448} stands at the south gate, {quest:860} by the inn, {npc:3615} on the tower platform. {area:380}' own quests come after {zone:1421}, in the {zone:1413} guide."] = "Sal de {zone:1412} por el paso del sureste y sigue el camino hasta el Cruce. {npc:3448} está en la puerta sur, {quest:860} junto a la posada y {npc:3615} en la plataforma de la torre. Las misiones propias de {area:380} vienen después de {zone:1421}, en la guía de {zone:1413}.",
	-- {npc:3429} Thork
	["{npc:3429}, by the wind rider tower"] = "{npc:3429}, junto a la torre de jinetes del viento",
	-- {npc:3615} Devrak
	["{npc:3615}, the wind rider master"] = "{npc:3615}, el maestro de jinetes del viento",

	-- Step 87: Jahan Hawkwing
	-- {npc:3483} Jahan Hawkwing · {npc:3615} Devrak · {zone:1456} Thunder Bluff · {npc:3033} Turak Runetotem
	["{npc:3483} sells armor on the north side of the Crossroads. His bundle goes to {npc:3615}, who sends it with you on the flight to {zone:1456} you take for {npc:3033} anyway."] = "{npc:3483} vende armaduras en el lado norte del Cruce. Su paquete va para {npc:3615}, que te lo manda en el vuelo a {zone:1456} que igual tomas para ir con {npc:3033}.",

	-- Step 88: Class turn-in in Thunder Bluff
	-- {area:1638} Thunder Bluff
	["Class turn-in in {area:1638}"] = "Entrega de clase en {area:1638}",
	-- {npc:8359} Ahanu
	["{npc:8359}, by the wind riders on the central rise"] = "{npc:8359}, junto a los jinetes del viento en la elevación central",

	-- Step 93: Kranal Fiss
	-- {npc:5907} Kranal Fiss · {area:379} Far Watch Post
	["{npc:5907} stands alone on the ridge above the Razormane camp, north-east of the Crossroads on the road to {area:379}."] = "{npc:5907} está solo en la loma encima del campamento Crines de Acero, al noreste del Cruce, en el camino a {area:379}.",

	-- Step 94: Uzzek
	-- {area:379} Far Watch Post · {area:814} Southfury River · {zone:1454} Orgrimmar · {npc:5810} Uzzek · {npc:3337} Kargal Battlescar
	["{area:379} sits above the {area:814} bridge on the road to {zone:1454}: {npc:5810} stands beside {npc:3337}."] = "{area:379} está encima del puente de {area:814}, en el camino a {zone:1454}: {npc:5810} está junto a {npc:3337}.",

	-- Step 95: Telf Joolam
	-- {area:379} Far Watch Post · {zone:1411} Durotar · {npc:5900} Telf Joolam
	["Over the bridge below {area:379} and south along the {zone:1411} bank of the river to where a narrow trail climbs the mountain: {npc:5900} keeps the shrine at the top. Mind the edges on the way up, and come back down the same trail."] = "Cruza el puente bajo {area:379} y ve al sur por la orilla del río del lado de {zone:1411} hasta donde un sendero estrecho sube la montaña: {npc:5900} cuida el santuario en la cima. Cuidado con los bordes al subir, y baja por el mismo sendero.",

	-- Step 96: Thunder lizards on the way north
	["Thunder lizards on the way north"] = "Truenagartos de camino al norte",
	-- {area:369} Thunder Ridge · {zone:1454} Orgrimmar · {item:6486} Singed Scale · {npc:5810} Uzzek · {area:379} Far Watch Post
	-- plural, as words: Thunder Lizards = {npc:3130} Thunder Lizard · Lightning Hides = {npc:3131} Lightning Hide
	["Thunder Lizards and Lightning Hides graze on {area:369}, beside the road north to {zone:1454}; any of them can drop a {item:6486}. {npc:5810} takes them when the next guide passes {area:379}.\nCareful: Halikor, a level 12 elite, roams {area:369} among the lizards: watch for him before you pull."] = "Los truenagartos y lomorrayos pastan en {area:369}, junto al camino al norte hacia {zone:1454}; cualquiera puede soltar una {item:6486}. {npc:5810} las recibe cuando la siguiente guía pasa por {area:379}.\nCuidado: Halikor, un élite de nivel 12, recorre {area:369} entre los lagartos: ubícalo antes de atraer.",

	-- Step 97: Rezlak
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {area:370} Drygulch Ravine
	["{npc:3293} camps beside the road north to {zone:1454}, below {area:370}. The stolen sacks lie along the road just east of him."] = "{npc:3293} acampa junto al camino al norte hacia {zone:1454}, debajo de {area:370}. Los sacos robados están a lo largo del camino, justo al este de él.",

	-- Step 98: Drygulch Ravine
	-- {area:370} Drygulch Ravine · {npc:3293} Rezlak · {item:277661} Dull Storm Orb · {quest:97281} A Simmering Storm · {area:371} Dustwind Cave · {item:6652} Reagent Pouch · {item:5026} Fire Tar
	-- plural, as words: Burning Blade Cultists = {npc:3199} Burning Blade Cultist
	["Savages and Storm Witches nest in {area:370}, east of {npc:3293}. A Storm Witch drops the {item:277661}, which starts {quest:97281}.\nShamans: the Burning Blade Cultists by {area:371}, at the ravine's south end, drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "Los salvajes y las brujas de la tormenta Viento Seco anidan en {area:370}, al este de {npc:3293}. Una bruja de la tormenta suelta el {item:277661}, que inicia {quest:97281}.\nChamanes: los cultores Filo Ardiente junto a {area:371}, en el extremo sur del barranco, sueltan la {item:6652}. El {item:5026} viene de los Razormane en la primera visita de la siguiente guía a su campamento.",

	-- Step 99: Rezlak
	-- {npc:3293} Rezlak
	["Back to {npc:3293} by the road."] = "De vuelta con {npc:3293}, junto al camino.",

	-- Step 100: To Orgrimmar
	-- {zone:1454} Orgrimmar
	["To {zone:1454}"] = "A {zone:1454}",
	-- {npc:3293} Rezlak · {zone:1454} Orgrimmar · {zone:1420} Tirisfal Glades · {zone:1421} Silverpine Forest
	["From {npc:3293}'s camp, go on to {zone:1454}'s main gate, a few hundred yards away. The next guide starts in {zone:1454} and takes the zeppelin to {zone:1420} and {zone:1421}."] = "Desde el campamento de {npc:3293}, sigue hasta la puerta principal de {zone:1454}, a unos cientos de metros. La siguiente guía empieza en {zone:1454} y toma el zepelín a {zone:1420} y {zone:1421}.",
	-- {zone:1454} Orgrimmar · {object:172982} Valley of Strength
	["{zone:1454}'s {object:172982}"] = "{object:172982} de {zone:1454}",

	-- No longer in the guide (its English changed or it went away): reuse or delete.
	-- ["Back south to the {area:396}."] = "De vuelta al sur a {area:396}.",
	-- ["Back south-east to the {area:396}."] = "De vuelta al sureste a {area:396}.",
	-- ["Back to Bloodhoof"] = "De vuelta a Poblado Pezuña de Sangre",
	-- ["Back to {npc:5888} in the camp. The {npc:5891} waits on the mesa east of the camp: drink the {item:6635} there to see it, then take the {item:6656} back to the Seer."] = "De vuelta con {npc:5888} en el campamento. La {npc:5891} espera en la meseta al este del campamento: bebe {item:6635} allí para verla y luego llévale {item:6656} al Vidente.",
	-- ["Battleboars graze north of the shrine; the Bristleback quilboar hold the ravine to the north-east. {npc:8554} stands at its eastern end, and the {item:4851} lies on the ground in the camp."] = "Los jabaguerreros pastan al norte del santuario; los jabaespines Erizapúas ocupan el barranco al noreste. {npc:8554} está en su extremo este y {item:4851} está en el suelo del campamento.",
	-- ["Burning Blade Cultists hold {area:1898}, east of the road north to {zone:1454}; they drop the {item:6652}. The {item:5026} comes from the Razormane on the next guide's first visit to their camp."] = "Los cultores Filo Ardiente ocupan {area:1898}, al este del camino al norte hacia {zone:1454}; sueltan {item:6652}. {item:5026} lo sueltan los Crines de Acero en la primera visita de la siguiente guía a su campamento.",
	-- ["Cast {spell:18960}. {npc:11802} is in {area:2361}; the {quest:5930} sits in the north-western woods."] = "Lanza {spell:18960}. {npc:11802} está en {area:2361}; {quest:5930} está en el bosque del noroeste.",
	-- ["Class turn-ins in {area:1638}"] = "Entregas de clase en {area:1638}",
	-- ["Finish the wolf heart, cougar femur, plainstrider scale and swoop gizzard on the plains around the village."] = "Termina el corazón de lobo, el fémur de puma, la escama de zancudo y la molleja de aguilón en las llanuras alrededor del poblado.",
	-- ["Flatland Prowlers roam the plains around {area:225}"] = "Merodeadores de las estepas ({npc:3566}) recorren las llanuras alrededor de {area:225}",
	-- ["Follow the path south out of camp to the Seer's tent at the foot of the hills."] = "Sigue el sendero al sur fuera del campamento hasta la tienda del Vidente, al pie de las colinas.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}."] = "Sigue el camino al norte fuera de {area:220}. {npc:265810} espera en el camino justo al sur de {area:222}; usa /sentarse junto a su fogata hasta obtener {spell:1229451}.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof or on the {zone:1456} stop."] = "Sigue el camino al norte fuera de {area:220}. {npc:265810} espera en el camino justo al sur de {area:222}; usa /sentarse junto a su fogata hasta obtener {spell:1229451}. Con una profesión aprendida, Kaga también ofrece su Campamento 101, que recibe su instructor: en Poblado Pezuña de Sangre o en la parada de {zone:1456}.",
	-- ["Follow the road north out of {area:220}. {npc:265810} waits on the road just south of {area:222}; /sit by her campfire until you get {spell:1229451}. With a profession learned, Kaga also offers its Camping 101, which its trainer takes: in Bloodhoof, on the {zone:1456} stop, or in the western {zone:1413} for engineering."] = "Sigue el camino al norte saliendo de {area:220}. {npc:265810} espera en el camino justo al sur de {area:222}; /sit junto a su hoguera hasta obtener {spell:1229451}. Con una profesión aprendida, Kaga también ofrece su Campamento 101, que retoma su instructor: en Pezuña de Sangre, en la parada de {zone:1456}, o en el oeste de {zone:1413} para ingeniería.",
	-- ["From the Crossroads follow the road north-east to {area:379}, cross the {area:814} into {zone:1411} and keep north to {zone:1454}'s main gate. The next guide starts in {zone:1454} and takes the zeppelin to {zone:1420} and {zone:1421}."] = "Desde el Cruce sigue el camino al noreste hasta {area:379}, cruza {area:814} hacia {zone:1411} y sigue al norte hasta la puerta principal de {zone:1454}. La siguiente guía empieza en {zone:1454} y toma el zepelín a {zone:1420} y {zone:1421}.",
	-- ["Galak centaurs and Prairie Wolf Alphas"] = "Centauros Galak y Lobos alfa de pradera ({npc:2960})",
	-- ["Hearth to {area:222} and ride north to {area:1639}."] = "Usa tu piedra de hogar para ir a {area:222} y cabalga al norte hasta {area:1639}.",
	-- ["Leave {zone:1412} by the south-eastern pass and follow the road to the {area:380}. {quest:860} stands by the inn, {npc:3448} at the south gate. {zone:1413} guide starts here."] = "Sal de {zone:1412} por el paso del sureste y sigue el camino hasta {area:380}. {quest:860} está junto a la posada y {npc:3448}, en la puerta sur. La guía de {zone:1413} empieza aquí.",
	-- ["Level 11"] = "Nivel 11",
	-- ["Plainstriders roam the grass all around the camp."] = "Los zancudos de llanura deambulan por el pasto alrededor del campamento.",
	-- ["Prairie Wolf Alphas"] = "Lobos alfa de pradera",
	-- ["Prairie Wolf Alphas roam among the wolves on the plains around {npc:275789} and the Galak camp to the east."] = "Los Lobos alfa de pradera recorren la zona entre los lobos de las llanuras alrededor de {npc:275789} y del campamento Galak al este.",
	-- ["Prairie Wolves and Adult Plainstriders roam the plains around the village."] = "Los lobos de pradera y los Zancudos de llanura adultos ({npc:2956}) deambulan por las llanuras alrededor del poblado.",
	-- ["Ride down to {area:222} and tame with the {item:15908}: an {npc:2956} on the plains, a {npc:2959} north of the village, a Swoop to the north-west."] = "Baja cabalgando a {area:222} y domestica con {item:15908}: un {npc:2956} en las llanuras, un {npc:2959} al norte del poblado y un aguilón al noroeste.",
	-- ["South-east to the {area:396}."] = "Al sureste a {area:396}.",
	-- ["Speak with {npc:3067}"] = "Habla con {npc:3067}",
	-- ["Swoops glide over the plains all around Bloodhoof."] = "Los aguilones planean sobre las llanuras alrededor de Poblado Pezuña de Sangre.",
	-- ["The Galak centaurs camp on the plains east of the well; Herak leads them."] = "Los centauros Galak acampan en las llanuras al este del pozo; Herak los dirige.",
	-- ["The Galak centaurs camp on the plains east of the well; {npc:275767} leads them."] = "Los centauros Galak acampan en las llanuras al este del pozo; {npc:275767} los dirige.",
	-- ["The Galak centaurs camp on the plains north of the {area:821}; Herak leads them. Prairie Wolf Alphas roam among the wolves."] = "Los centauros Galak acampan en las llanuras al norte de {area:821}; Herak los dirige. Los Lobos alfa de pradera ({npc:2960}) recorren la zona entre los lobos.",
	-- ["The Palemane gnolls hold {area:818}, south of the digsite and west of Bloodhoof. {npc:272203} is held in their camp: lead him out."] = "Los gnolls Crines Pálidas ocupan {area:818}, al sur de la excavación y al oeste de Poblado Pezuña de Sangre. {npc:272203} está cautivo en su campamento: guíalo afuera.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks."] = "Los enanos de {area:404} llevan los picos de prospector.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks. Smash them at the dwarves' forge in the digsite."] = "Los enanos de {area:404} llevan los Picos de prospector. Destrúyelos en la forja de los enanos de la excavación.",
	-- ["The dwarves of the {area:404} carry the Prospector's Picks. Smash them at the forge in {area:222}."] = "Los enanos de {area:404} llevan los Picos de prospector ({item:4702}). Destrúyelos en la forja de {area:222}.",
	-- ["The goblins work the mine in the hills north-east of the well. {quest:765} stands in the back of the mine; his {item:281031} start {quest:98424}, and the other pages lie inside the mine."] = "Los goblins trabajan la mina en las colinas al noreste del pozo. {quest:765} está al fondo de la mina; sus {item:281031} inician {quest:98424}, y las otras páginas están dentro de la mina.",
	-- ["The goblins work the mine in the hills north-east of the well. {quest:765} stands in the back of the mine; his {item:281031} start {quest:98424}, and the other pages lie inside the mine.\nCareful: the goblins stand close together in the tunnels and {quest:765} is level 12: clear the way one pull at a time."] = "Los goblins trabajan la mina en las colinas al noreste del pozo. {quest:765} está al fondo de la mina; sus {item:281031} inician {quest:98424}, y las otras páginas están dentro de la mina.\nCuidado: los goblins están muy juntos en los túneles y {quest:765} es de nivel 12: despeja el camino atrayendo de uno en uno.",
	-- ["The well lies north of the village. Well Stones sit around the well, {item:4809} lies under the trees nearby. Kill wolves, cougars, plainstriders and swoops on the way for {quest:766} and {quest:761}."] = "El pozo está al norte del poblado. Las Piedras de pozo ({item:4808}) están alrededor del pozo y {item:4809} está bajo los árboles cercanos. Mata lobos, pumas, zancudos y aguilones en el camino para {quest:766} y {quest:761}.",
	-- ["The well lies north of the village. Well Stones sit around the well, {object:2912} lies under the trees nearby. Kill wolves, cougars, plainstriders and swoops on the way for {quest:766} and {quest:761}."] = "El pozo está al norte del poblado. Las Piedras de pozo están alrededor del pozo y {object:2912} está bajo los árboles cercanos. Mata lobos, pumas, zancudos y aguilones en el camino para {quest:766} y {quest:761}.",
	-- ["The well lies south-east of the village."] = "El pozo está al sureste del poblado.",
	-- ["The wrecked caravan lies north-west of the centaurs, east of the road to {zone:1456}."] = "La caravana destrozada está al noroeste de los centauros, al este del camino a {zone:1456}.",
	-- ["The {area:380}"] = "{area:380}",
	-- ["Top up here to level 11 before the mine: {quest:765} is 12. The Venture Co. Workers (8-9) in the hills outside it count for {quest:764} too."] = "Sube aquí hasta nivel 11 antes de la mina: {quest:765} es de nivel 12. Los Trabajadores de Ventura y Cía. (8-9) en las colinas afuera también cuentan para {quest:764}.",
	-- ["With {skill:129} learned, Kaga also offers its Camping 101: {npc:5939} in Bloodhoof takes it."] = "Con {skill:129} aprendidos, Kaga también ofrece su Campamento 101: {npc:5939}, en Poblado Pezuña de Sangre, la recibe.",
	-- ["With {skill:164} learned, Kaga also offers its Camping 101: {npc:10278} in {zone:1456} takes it."] = "Con {skill:164} aprendida, Kaga también ofrece su Campamento 101: {npc:10278}, en {zone:1456}, la recibe.",
	-- ["With {skill:165} learned, Kaga also offers its Camping 101: {npc:3069} in Bloodhoof takes it."] = "Con {skill:165} aprendida, Kaga también ofrece su Campamento 101: {npc:3069}, en Poblado Pezuña de Sangre, la recibe.",
	-- ["With {skill:171} learned, Kaga also offers its Camping 101: {npc:11047} in {zone:1456} takes it."] = "Con {skill:171} aprendida, Kaga también ofrece su Campamento 101: {npc:11047}, en {zone:1456}, la recibe.",
	-- ["With {skill:182} learned, Kaga also offers its Camping 101: {npc:3013} in {zone:1456} takes it."] = "Con {skill:182} aprendida, Kaga también ofrece su Campamento 101: {npc:3013}, en {zone:1456}, la recibe.",
	-- ["With {skill:186} learned, Kaga also offers its Camping 101: {npc:3001} in {zone:1456} takes it."] = "Con {skill:186} aprendida, Kaga también ofrece su Campamento 101: {npc:3001}, en {zone:1456}, la recibe.",
	-- ["With {skill:197} learned, Kaga also offers its Camping 101: {npc:11051} in {zone:1456} takes it."] = "Con {skill:197} aprendida, Kaga también ofrece su Campamento 101: {npc:11051}, en {zone:1456}, la recibe.",
	-- ["With {skill:333} learned, Kaga also offers its Camping 101: {npc:11071} in {zone:1456} takes it."] = "Con {skill:333} aprendido, Kaga también ofrece su Campamento 101: {npc:11071}, en {zone:1456}, la recibe.",
	-- ["With {skill:356} learned, Kaga also offers its Camping 101: {npc:5938} in Bloodhoof takes it."] = "Con {skill:356} aprendida, Kaga también ofrece su Campamento 101: {npc:5938}, en Poblado Pezuña de Sangre, la recibe.",
	-- ["With {skill:393} learned, Kaga also offers its Camping 101: {npc:6290} in Bloodhoof takes it."] = "Con {skill:393} aprendido, Kaga también ofrece su Campamento 101: {npc:6290}, en Poblado Pezuña de Sangre, la recibe.",
	-- ["grind on {npc:2978}"] = "farmea {npc:2978}",
	-- ["{area:1898} cultists"] = "Cultores de {area:1898}",
	-- ["{area:474}: kill these as you meet them"] = "{area:474}: mata a estos según te los encuentres",
	-- ["{npc:269068} wants tauren incense: buy its four parts from {npc:3014} the herbalist, {npc:3012} the enchanting supplier, {npc:3005} the leatherworking supplier and {npc:3027} the cooking supplier, then combine them into {item:278078}."] = "{npc:269068} quiere incienso tauren: compra sus cuatro partes a {npc:3014} la herbolaria, a {npc:3012} la proveedora de encantamiento, a {npc:3005} la proveedora de peletería y a {npc:3027} el proveedor de cocina; luego combínalas en {item:278078}.",
	-- ["{npc:275789} stands on the {area:821} a little east of the well."] = "{npc:275789} está en {area:821}, un poco al este del pozo.",
	-- ["{npc:277182} stands at the north edge of the village. Kyle wants {item:287505} from plainstriders."] = "{npc:277182} está en el borde norte del poblado. Kyle quiere {item:287505} de los zancudos de llanura.",
	-- ["{npc:2988} camps by the {area:396} south-east of Bloodhoof."] = "{npc:2988} acampa junto a {area:396}, al sureste de Poblado Pezuña de Sangre.",
	-- ["{npc:2991} sits by the tent on the camp's eastern edge; the {item:4755} stands next to her."] = "{npc:2991} está sentada junto a la tienda del borde este del campamento; {item:4755} está a su lado.",
	-- ["{npc:3059}, the warrior trainer"] = "{npc:3059}, el instructor de guerreros",
	-- ["{npc:3209}, next to {npc:2980}"] = "{npc:3209}, junto a {npc:2980}",
	-- ["{npc:3441}: for {quest:860} at the {area:380}"] = "{npc:3441}: para {quest:860} en {area:380}",
	-- ["{npc:5769}: for {npc:3448} at the {area:380}"] = "{npc:5769}: para {npc:3448} en {area:380}",
	-- ["{npc:5888} stands in {area:221}. {quest:1516} needs level 4, which you reach with the turn-ins here."] = "{npc:5888} está en {area:221}. {quest:1516} necesita nivel 4, que alcanzas con las entregas de aquí.",
	-- ["{npc:6746} on the central rise sends you to {npc:3033} on {area:1639}."] = "{npc:6746}, en la elevación central, te manda con {npc:3033} en {area:1639}.",
	-- ["{npc:6775} stands at the west end of the camp, at the north-west corner of the hills where the Mountain Cougars prowl: take his quest, hunt the cougars from there south and east, then come back up to {npc:2980}."] = "{npc:6775} está en el extremo oeste del campamento, en la esquina noroeste de las colinas donde merodean los Pumas monteses ({npc:2961}): acepta su misión, caza los pumas desde allí hacia el sur y el este, y luego regresa con {npc:2980}.",
	-- ["{quest:96130} and {quest:756}"] = "{quest:96130} y {quest:756}",
	-- ["{quest:96130}, a lone wolf, prowls the plains west of the village. Prairie Stalkers and Flatland Cougars roam the plains north and west of it."] = "{quest:96130}, un lobo solitario, merodea las llanuras al oeste del poblado. Los Acechadores de pradera ({npc:2959}) y los Pumas de las estepas ({npc:3035}) recorren las llanuras al norte y al oeste.",
}
